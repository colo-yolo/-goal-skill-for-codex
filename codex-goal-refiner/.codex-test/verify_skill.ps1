$ErrorActionPreference = "Stop"

$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$skillPath = Join-Path $root "SKILL.md"
$evalPath = Join-Path $root "evals/evals.json"

if (-not (Test-Path -LiteralPath $skillPath)) {
    throw "Missing SKILL.md"
}
if (-not (Test-Path -LiteralPath $evalPath)) {
    throw "Missing evals/evals.json"
}

$skill = Get-Content -LiteralPath $skillPath -Encoding UTF8 -Raw
$requiredText = @(
    "name: codex-goal-refiner",
    "description: Use when",
    "Goal-Ready Template",
    "Objective:",
    "Context:",
    "Deliverables:",
    "Requirements:",
    "Verification:",
    "Stop Conditions:",
    "Do not start implementing the refined goal unless the user explicitly asks you to proceed",
    "Ask at most three short questions",
    "Respond in the user's language"
)

foreach ($text in $requiredText) {
    if ($skill -notlike "*$text*") {
        throw "SKILL.md missing required text: $text"
    }
}

$frontmatter = [regex]::Match($skill, "(?s)^---\r?\n(.*?)\r?\n---")
if (-not $frontmatter.Success) {
    throw "SKILL.md missing YAML frontmatter"
}
if ($frontmatter.Groups[1].Value.Length -gt 1024) {
    throw "YAML frontmatter exceeds 1024 characters"
}

$evals = Get-Content -LiteralPath $evalPath -Encoding UTF8 -Raw | ConvertFrom-Json
if ($evals.skill_name -ne "codex-goal-refiner") {
    throw "evals.json skill_name mismatch"
}
if ($evals.evals.Count -lt 3) {
    throw "evals.json must include at least 3 evals"
}

foreach ($eval in $evals.evals) {
    if (-not $eval.prompt -or -not $eval.expected_output) {
        throw "Each eval needs prompt and expected_output"
    }
}

"codex-goal-refiner verification passed"
