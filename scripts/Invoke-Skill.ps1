<#
.SYNOPSIS
PowerShell runner for standalone skill repository res-spaced-repetition-flashcard-maker.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/res-spaced-repetition-flashcard-maker'
)

$ErrorActionPreference = 'Stop'
$SkillId = '460'
$SkillSlug = 'res-spaced-repetition-flashcard-maker'
$RepoUrl = 'https://github.com/vbc-official/res-spaced-repetition-flashcard-maker.git'

$RequiredInputs = @(
    @{ Field = 'Source Material'; Detail = 'Text, lecture notes, documentation, or concept list to convert into cards.' },
    @{ Field = 'Target Platform'; Detail = 'Deck format such as Anki (Basic/Cloze), CSV/TSV, Markdown, or Quizlet.' },
    @{ Field = 'Learner Level'; Detail = 'Prior background so cards skip trivial basics and focus on high-value knowledge.' },
    @{ Field = 'Card Type Preference'; Detail = 'Mix of Q&A Basic cards, Cloze deletions, and scenario/application cards.' }
)
$Checklist = @(
    'Atomic flashcard set in requested export format (CSV/TSV, Anki-ready, or Markdown).',
    'Topic and difficulty tags attached to every card.',
    'Discrimination cards for high-confusion concept pairs.',
    'Quality check confirming zero mega-cards and zero binary yes/no prompts.'
)

$WorkflowSteps = @(
    @{ Step = 'Distill Core Knowledge Units'; Actions = @('Read the source material and filter out fluff, keeping only facts, mechanisms, formulas, and edge cases worth remembering long-term.', 'Group related concepts so dependencies (definitions before applications) are clear.') },
    @{ Step = 'Decompose into Atomic Prompts'; Actions = @('Split multi-part lists or paragraphs into single-fact questions or targeted cloze deletions.', 'Ensure each answer can be recalled and graded in under 5-8 seconds.') },
    @{ Step = 'Enforce Retrieval Cues and Contrast'; Actions = @('Rewrite vague prompts (''What about X?'') into specific, unambiguous questions (''What is the time complexity of X in the worst case?'').', 'Create paired discrimination cards for similar terms that learners commonly confuse.') },
    @{ Step = 'Add Mnemonics and Source Context'; Actions = @('Include brief ''Extra/Notes'' context, memory hooks, or ''why'' explanations on the back of the card.', 'Tag cards by topic, difficulty, and source reference for filtered study.') },
    @{ Step = 'Export and Quality-Audit the Deck'; Actions = @('Format into clean import-ready CSV/TSV or Markdown blocks.', 'Audit for orphan cards, yes/no binary guesses, and overly long answers.') }
)
$Rules = @(
    'Answer Length Limit: Keep standard card answers <= 15 words (or 1-2 short clauses) to preserve atomicity.',
    'No Yes/No Rule: Avoid binary yes/no questions; reframe as ''What happens when...'' or ''Why does...''.',
    'Cloze Restraint: Use at most 1-2 cloze deletions per sentence so surrounding context remains intact.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Generating Atomic Active-Recall Flashcards for Long-Term Retention'
            Category = 'Research, Learning & Critical Thinking'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
