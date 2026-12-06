# ============================================
# IBN5100 WORLD LINE OBSERVER
# Future Gadget Laboratory
# Version 1.8 (World Line Shards & IBN5100 Boot)
# ============================================

Set-StrictMode -Version Latest

try {
    $Host.UI.RawUI.WindowTitle = "IBN5100 - WORLD LINE OBSERVER v1.8"
}
catch {
    # Ignore on unsupported host environments
}

# ---- Configuration -------------------------

# Key STEINS;GATE dates (MM-dd -> initial divergence on first boot)
$SpecialDates = @{
    "07-28" = "1.130426"   # Radio Kaikan satellite crash (PROLOGUE)
    "08-13" = "0.571024"   # Beginning of the Alpha time-leap loop (FIRST D-MAIL)
    "08-21" = "1.048596"   # Steins Gate reached
}

# Observation probability distribution (Total = 10000 = 100.0%)
#   Alpha 23.0% / Beta 23.0% / Gamma 15.0% / Unknown 5.0% / World Line Shards 4.0%
#   Canonical Routes 18.2% / Phenogram 10.7% / Hiyoku Renri 1.0% / Steins;Gate 0.1%
$MaxHistoryCount = 1000

# ---- World Line Master Data ----------------
# Edit the arrays below to customize or expand world lines and event logs.

$CanonicalRoutes = @(
    [PSCustomObject]@{ Name = "WORLD LINE Beta";  Divergence = "1.130426";  Tag = "PROLOGUE";            Note = "RADI-KAN SATELLITE CRASH. THE STORY BEGINS." }
    [PSCustomObject]@{ Name = "WORLD LINE Alpha"; Divergence = "0.571024";  Tag = "FIRST D-MAIL";        Note = "CROSSED INTO ALPHA ATTRACTOR FIELD." }
    [PSCustomObject]@{ Name = "WORLD LINE Alpha"; Divergence = "0.337187";  Tag = "IRREVERSIBLE REBOOT"; Note = "SUZUHA END: TRAPPED IN AN ENDLESS TIME LOOP." }
    [PSCustomObject]@{ Name = "WORLD LINE Omega"; Divergence = "-0.275349"; Tag = "ISOLATED JAMAIS VU";    Note = "FARIS END: MEMORIES OF AKIHABARA ERASED." }
    [PSCustomObject]@{ Name = "WORLD LINE Alpha"; Divergence = "0.456903";  Tag = "LINK OF CORRUPTION";  Note = "LUKA END: A SIN THAT CANNOT BE UNDONE." }
    [PSCustomObject]@{ Name = "WORLD LINE Beta";  Divergence = "1.130238";  Tag = "STARDUST SKY";        Note = "MAYURI END: A PAINFUL GOODBYE, WALKING FORWARD TOGETHER." }
    [PSCustomObject]@{ Name = "WORLD LINE Beta";  Divergence = "1.130205";  Tag = "PARADOX MELTDOWN";    Note = "KURISU END: THE COST OF SAVING ONE LIFE." }
    [PSCustomObject]@{ Name = "WORLD LINE Gamma"; Divergence = "2.615074";  Tag = "DARK DIMENSION";      Note = "HYDE OF THE DARK DIMENSION. ROUNDER OKABE." }
    [PSCustomObject]@{ Name = "WORLD LINE Beta";  Divergence = "1.129848";  Tag = "ZERO: MISSING LINK";  Note = "THE WORLD LINE WHERE SHE COULD NOT BE SAVED." }
)

$PhenogramRoutes = @(
    [PSCustomObject]@{ Name = "PHENOGRAM (Alpha)"; Divergence = "0.337199";  Observer = "OKABE RINTARO";   Tag = "PHENOGRAM: OKABE";     Note = "JEKYLL ON THE SCANLINE." }
    [PSCustomObject]@{ Name = "PHENOGRAM (Alpha)"; Divergence = "0.328403";  Observer = "MAKISE KURISU";   Tag = "PHENOGRAM: KURISU";    Note = "THOUGHTS OF THE ASSISTANT." }
    [PSCustomObject]@{ Name = "PHENOGRAM (Alpha)"; Divergence = "0.337337";  Observer = "AMANE SUZUHA";    Tag = "PHENOGRAM: SUZUHA";    Note = "A WARRIOR'S QUIET DETERMINATION." }
    [PSCustomObject]@{ Name = "PHENOGRAM (Alpha)"; Divergence = "0.337161";  Observer = "TENNOJI NAE";     Tag = "PHENOGRAM: NAE";       Note = "A SMALL PROMISE IN AKIHABARA." }
    [PSCustomObject]@{ Name = "PHENOGRAM (Alpha)"; Divergence = "0.456923";  Observer = "URUSHIBARA LUKA"; Tag = "PHENOGRAM: LUKA";      Note = "MEMORIES HELD IN THE SHRINE." }
    [PSCustomObject]@{ Name = "PHENOGRAM (Alpha)"; Divergence = "0.509736";  Observer = "KIRYU MOEKA";     Tag = "PHENOGRAM: MOEKA";     Note = "SHINING FINGER'S RESOLVE." }
    [PSCustomObject]@{ Name = "PHENOGRAM (Omega)"; Divergence = "-0.195284"; Observer = "SHIINA MAYURI";   Tag = "PHENOGRAM: MAYURI";    Note = "REACHING OUT TO THE STARDUST." }
    [PSCustomObject]@{ Name = "PHENOGRAM (Delta)"; Divergence = "3.019430";  Observer = "HASHIDA ITARU";   Tag = "PHENOGRAM: DARU";      Note = "THE SUPER HACKER'S SECRET MISSION." }
    [PSCustomObject]@{ Name = "PHENOGRAM (Delta)"; Divergence = "3.030493";  Observer = "FARIS NYANNYAN";  Tag = "PHENOGRAM: FARIS";     Note = "MELANCHOLY OF THE QUEEN OF AKIHABARA." }
    [PSCustomObject]@{ Name = "PHENOGRAM (Delta)"; Divergence = "3.386019";  Observer = "TENNOJI YUGO";    Tag = "PHENOGRAM: MR. BRAUN"; Note = "THE WEIGHT OF A FATHER'S PAST." }
)

$HiyokuRoutes = @(
    [PSCustomObject]@{
        Divergence = "3.406288"
        Tag        = "HIYOKU: KURISU"
        Note       = "LAB LIFE. STILL ARGUING AS USUAL."
        Message    = "So, what's your hypothesis this time, Hououin Kyouma?"
    }
    [PSCustomObject]@{
        Divergence = "3.130238"
        Tag        = "HIYOKU: MAYURI"
        Note       = "A STAR IN HER HAND. NO LONGER A HOSTAGE."
        Message    = "My one and only Hikoboshi..."
    }
    [PSCustomObject]@{
        Divergence = "3.182879"
        Tag        = "HIYOKU: FARIS"
        Note       = "TOGETHER WITH HER FRIENDS."
        Message    = "Kyouma! What's the plan for today, nya?"
    }
    [PSCustomObject]@{
        Divergence = "3.372329"
        Tag        = "HIYOKU: SUZUHA"
        Note       = "NO FUTURE TO FIX. NO MISSION TO CARRY."
        Message    = "Just a normal morning, with my family."
    }
    [PSCustomObject]@{
        Divergence = "3.600104"
        Tag        = "HIYOKU: MOEKA"
        Note       = "THE BUSTLE, AND THE SOUND OF KEYPADS."
        Message    = "[New Mail] Dropping by the lab later, so don't you dare go home!! (>_<)"
    }
    [PSCustomObject]@{
        Divergence = "3.667293"
        Tag        = "HIYOKU: LUKA"
        Note       = "A WISH GRANTED JUST AS HE IS."
        Message    = "...But, he's a guy."
    }
)

# Memes and iconic shards from the main story & Steins;Gate 0.
# Injected onto non-reserved random Alpha/Beta divergences without modifying canonical numbers.
$ShardEvents = @(
    [PSCustomObject]@{ Majors = @(0);    Tag = "SHARD: NULLPO";         Tone = "Normal";  Effect = "None";         Note = '> "Nullpo."  >> "Gah!" ...Wait, forget I said that.' }
    [PSCustomObject]@{ Majors = @(0);    Tag = "SHARD: STOPPED WATCH";  Tone = "Ominous"; Effect = "None";         Note = '"Huh? Mayushii''s watch has stopped... That''s weird, I just wound it..."' }
    [PSCustomObject]@{ Majors = @(0);    Tag = "SHARD: LETTER";         Tone = "Ominous"; Effect = "SuzuhaFailed"; Note = "I failed. I failedfailedfailedfailedfailed..." }
    [PSCustomObject]@{ Majors = @(0, 1); Tag = "SHARD: KETCHUP ART";    Tone = "Normal";  Effect = "None";         Note = 'WRITING "THE WORLD IS DANGEROUS!" IN KETCHUP WITHOUT BREAKING EYE CONTACT.' }
    [PSCustomObject]@{ Majors = @(1);    Tag = "SHARD: BETA ROOMMATES"; Tone = "Normal";  Effect = "None";         Note = "NO MISSIONS. NO FB. JUST TWO MESSY ROOMMATES LIVING IN PEACE." }
    [PSCustomObject]@{ Majors = @(1);    Tag = "SHARD: SERGEANT CLEAN"; Tone = "Normal";  Effect = "None";         Note = "SERGEANT CLEAN ON DUTY. NO MESS SHALL SURVIVE." }
    [PSCustomObject]@{ Majors = @(1);    Tag = "SHARD: VICTORY POSE";   Tone = "Normal";  Effect = "None";         Note = "THE POSE OF PROMISED VICTORY. THE LAB FINALLY FEELS ALIVE AGAIN." }
    [PSCustomObject]@{ Majors = @(0, 1); Tag = "SHARD: LANDLORD";       Tone = "Normal";  Effect = "None";         Note = '"If anything happens to Nae... you''re dead."' }
    [PSCustomObject]@{ Majors = @(0, 1); Tag = "SHARD: DaSH";           Tone = "Normal";  Effect = "None";         Note = '"I''m not a pervert! I''m a perverted gentleman!"' }
    [PSCustomObject]@{ Majors = @(0, 1); Tag = "SHARD: KYOUMA";         Tone = "Normal";  Effect = "None";         Note = '"Fuhahahaha! This must be the choice of Steins Gate!"' }
)

# Build reserved divergence list automatically to prevent random rolls from colliding with canonical values
$ReservedDivergences = @(
    "1.048596"
) + ($CanonicalRoutes | ForEach-Object { $_.Divergence }) `
  + ($PhenogramRoutes | ForEach-Object { $_.Divergence }) `
  + ($HiyokuRoutes    | ForEach-Object { $_.Divergence })

# In-memory O(1) FIFO queue for volatile session history & total observation counter
$script:History = [System.Collections.Generic.Queue[object]]::new()
$script:CurrentWorldLine = $null
$script:TotalObservations = 0

# ---- Utility --------------------------------

function Write-Terminal {
    param(
        [string]$Text,
        [ConsoleColor]$Color = [ConsoleColor]::Green,
        [int]$Delay = 0
    )

    Write-Host $Text -ForegroundColor $Color

    if ($Delay -gt 0) {
        Start-Sleep -Milliseconds $Delay
    }
}

function Get-AttractorField {
    param([string]$Divergence)

    if ($Divergence.StartsWith("-")) { return "Omega" }

    $major = ($Divergence -split '\.')[0]
    switch ($major) {
        "0"     { return "Alpha" }
        "1"     { return "Beta" }
        "2"     { return "Gamma" }
        "3"     { return "Delta" }
        default { return "Unknown" }
    }
}

function Get-Divergence {
    param(
        [int]$Major,
        [int]$Min = 0,
        [int]$Max = 999999
    )

    do {
        $fraction = Get-Random -Minimum $Min -Maximum ($Max + 1)
        $result = "{0}.{1:D6}" -f $Major, $fraction
    } while ($ReservedDivergences -contains $result)

    return $result
}

function New-WorldLineObject {
    param(
        [string]$Name,
        [string]$Divergence,
        [string]$Category,
        [string]$Tag = "",
        [string]$Note = "",
        [string]$Message = "",
        [string]$Observer = "OKABE RINTARO",
        [string]$Tone = "Normal",
        [string]$Effect = "None",
        [bool]$Special = $false
    )

    return [PSCustomObject]@{
        Name       = $Name
        Divergence = $Divergence
        Category   = $Category
        Tag        = $Tag
        Note       = $Note
        Message    = $Message
        Observer   = $Observer
        Tone       = $Tone
        Effect     = $Effect
        Special    = $Special
    }
}

function Add-ObservationHistory {
    param([PSCustomObject]$WorldLine)

    $script:TotalObservations++
    $script:History.Enqueue($WorldLine)
    while ($script:History.Count -gt $MaxHistoryCount) {
        $null = $script:History.Dequeue()
    }
}

# ---- World Line Observation -----------------

# Resolve a specific divergence value (used by Silent Direct Jump and Calendar Sync)
function Resolve-WorldLineByDivergence {
    param([string]$TargetDivergence)

    $div = $TargetDivergence.Trim()

    if ($div -eq "1.048596") {
        return New-WorldLineObject -Name "STEINS;GATE" -Divergence "1.048596" -Category "STEINS_GATE" `
            -Tag "STEINS;GATE" -Note "THE PROMISED WORLD LINE. DECEIVE THE WORLD." -Special $true
    }

    $canonical = $CanonicalRoutes | Where-Object { $_.Divergence -eq $div } | Select-Object -First 1
    if ($null -ne $canonical) {
        return New-WorldLineObject -Name $canonical.Name -Divergence $canonical.Divergence -Category "CANONICAL" `
            -Tag $canonical.Tag -Note $canonical.Note -Special $true
    }

    $phenogram = $PhenogramRoutes | Where-Object { $_.Divergence -eq $div } | Select-Object -First 1
    if ($null -ne $phenogram) {
        return New-WorldLineObject -Name $phenogram.Name -Divergence $phenogram.Divergence -Category "PHENOGRAM" `
            -Tag $phenogram.Tag -Note $phenogram.Note -Observer $phenogram.Observer -Special $true
    }

    $hiyoku = $HiyokuRoutes | Where-Object { $_.Divergence -eq $div } | Select-Object -First 1
    if ($null -ne $hiyoku) {
        return New-WorldLineObject -Name "HIYOKU RENRI" -Divergence $hiyoku.Divergence -Category "HIYOKU_RENRI" `
            -Tag $hiyoku.Tag -Note $hiyoku.Note -Message $hiyoku.Message -Special $true
    }

    # Resolve any valid non-reserved divergence format as a standard world line
    if ($div -match '^-?\d+\.\d{6}$') {
        $field = Get-AttractorField -Divergence $div
        $name  = if ($field -eq "Unknown") { "UNKNOWN WORLD LINE" } else { "WORLD LINE $field" }
        return New-WorldLineObject -Name $name -Divergence $div -Category "NORMAL"
    }

    return $null
}

function Get-WorldLine {
    param([switch]$IsInitial)

    # On initial boot, check if today matches a key STEINS;GATE date
    if ($IsInitial) {
        $today = Get-Date -Format "MM-dd"
        if ($SpecialDates.ContainsKey($today)) {
            return Resolve-WorldLineByDivergence -TargetDivergence $SpecialDates[$today]
        }
    }

    $roll = Get-Random -Minimum 0 -Maximum 10000

    if ($roll -lt 2300) {
        # Alpha (23.0%)
        return New-WorldLineObject -Name "WORLD LINE Alpha" -Divergence (Get-Divergence -Major 0) -Category "NORMAL"
    }
    elseif ($roll -lt 4600) {
        # Beta (23.0%)
        return New-WorldLineObject -Name "WORLD LINE Beta" -Divergence (Get-Divergence -Major 1) -Category "NORMAL"
    }
    elseif ($roll -lt 6100) {
        # Gamma (15.0%)
        return New-WorldLineObject -Name "WORLD LINE Gamma" -Divergence (Get-Divergence -Major 2) -Category "NORMAL"
    }
    elseif ($roll -lt 6600) {
        # Unknown (5.0% : 4.xxxxxx - 9.xxxxxx)
        $unknownMajor = Get-Random -Minimum 4 -Maximum 10
        return New-WorldLineObject -Name "UNKNOWN WORLD LINE" -Divergence (Get-Divergence -Major $unknownMajor) -Category "NORMAL"
    }
    elseif ($roll -lt 7000) {
        # World Line Shards (4.0% : Main story & Steins;Gate 0 fragments)
        $pick  = Get-Random -InputObject $ShardEvents
        $major = if ($pick.Majors.Count -eq 1) { $pick.Majors[0] } else { Get-Random -InputObject $pick.Majors }
        $name  = if ($major -eq 0) { "WORLD LINE Alpha" } else { "WORLD LINE Beta" }
        return New-WorldLineObject -Name $name -Divergence (Get-Divergence -Major $major) -Category "SHARD" `
            -Tag $pick.Tag -Note $pick.Note -Tone $pick.Tone -Effect $pick.Effect -Special $true
    }
    elseif ($roll -lt 8820) {
        # Canonical Routes (18.2%)
        $pick = Get-Random -InputObject $CanonicalRoutes
        return New-WorldLineObject -Name $pick.Name -Divergence $pick.Divergence -Category "CANONICAL" `
            -Tag $pick.Tag -Note $pick.Note -Special $true
    }
    elseif ($roll -lt 9890) {
        # Linear Bounded Phenogram (10.7%)
        $pick = Get-Random -InputObject $PhenogramRoutes
        return New-WorldLineObject -Name $pick.Name -Divergence $pick.Divergence -Category "PHENOGRAM" `
            -Tag $pick.Tag -Note $pick.Note -Observer $pick.Observer -Special $true
    }
    elseif ($roll -lt 9990) {
        # My Darling's Embrace / Hiyoku Renri (1.0% : Delta field 3.xxxxxx)
        $pick = Get-Random -InputObject $HiyokuRoutes
        return New-WorldLineObject -Name "HIYOKU RENRI" -Divergence $pick.Divergence -Category "HIYOKU_RENRI" `
            -Tag $pick.Tag -Note $pick.Note -Message $pick.Message -Special $true
    }
    else {
        # STEINS;GATE (0.1%)
        return New-WorldLineObject -Name "STEINS;GATE" -Divergence "1.048596" -Category "STEINS_GATE" `
            -Tag "STEINS;GATE" -Note "THE PROMISED WORLD LINE. DECEIVE THE WORLD." -Special $true
    }
}

# ---- Display --------------------------------

function Show-WorldLine {
    param(
        [PSCustomObject]$WorldLine,
        [string]$Status = "STABLE"
    )

    Write-Host ""
    Write-Terminal "========================================" "DarkGreen"
    Write-Terminal "       WORLD LINE OBSERVATION" "Green"
    Write-Terminal "========================================" "DarkGreen"
    Write-Host ""

    Write-Terminal "CURRENT WORLD LINE :" "DarkGreen"

    $titleLine = if ($WorldLine.Tag -ne "") {
        "{0} [{1}]" -f $WorldLine.Name, $WorldLine.Tag
    } else {
        $WorldLine.Name
    }

    switch ($WorldLine.Category) {
        "STEINS_GATE" {
            Write-Terminal $titleLine "Cyan"
            Write-Terminal "THE PROMISED WORLD LINE" "Cyan"
        }
        "HIYOKU_RENRI" {
            Write-Terminal $titleLine "Magenta"
            Write-Terminal "PEACEFUL DELTA WORLD LINE DETECTED" "Magenta"
        }
        "CANONICAL" {
            $color = if ($WorldLine.Divergence.StartsWith("-")) { "Red" } else { "Yellow" }
            Write-Terminal $titleLine $color
            if ($WorldLine.Divergence.StartsWith("-")) {
                Write-Terminal "NEGATIVE DIVERGENCE (OMEGA FIELD) DETECTED" "Red"
            }
        }
        "PHENOGRAM" {
            Write-Terminal $titleLine "DarkYellow"
            Write-Terminal ("OBSERVER SHIFT : " + $WorldLine.Observer) "White"
        }
        "SHARD" {
            if ($WorldLine.Tone -eq "Ominous") {
                Write-Terminal $titleLine "Red"
                Write-Terminal "WORLD LINE SHARD ANOMALY DETECTED" "DarkRed"
            } else {
                Write-Terminal $titleLine "DarkCyan"
                Write-Terminal "WORLD LINE SHARD CAPTURED" "White"
            }
        }
        default {
            if ($WorldLine.Divergence.StartsWith("-")) {
                Write-Terminal $titleLine "Red"
                Write-Terminal "NEGATIVE DIVERGENCE (OMEGA FIELD) DETECTED" "Red"
            } else {
                Write-Terminal $titleLine "Green"
            }
        }
    }

    Write-Host ""
    Write-Terminal ("DIVERGENCE : " + $WorldLine.Divergence) "Green"

    # Skip EVENT LOG for HIYOKU_RENRI since ROUTE LOG is displayed in its ending sequence
    if ($WorldLine.Note -ne "" -and $WorldLine.Category -ne "HIYOKU_RENRI") {
        if ($WorldLine.Effect -eq "SuzuhaFailed") {
            Write-Terminal "EVENT LOG  : I failed." "Red" 350
            Write-Terminal "             I failedfailedfailedfailedfailed" "Red" 180
            Write-Terminal "             failedfailedfailedfailedfailedfailed" "DarkRed" 120
            Write-Terminal "             failedfailedfailedfailedfailed..." "DarkRed" 250
        }
        else {
            $noteColor = switch ($WorldLine.Category) {
                "STEINS_GATE"  { "Cyan" }
                "PHENOGRAM"    { "DarkYellow" }
                "SHARD"        { if ($WorldLine.Tone -eq "Ominous") { "Red" } else { "DarkCyan" } }
                default        { "White" }
            }
            Write-Terminal ("EVENT LOG  : " + $WorldLine.Note) $noteColor
        }
    }

    $statusColor = switch ($Status) {
        "STABLE"            { "DarkGreen" }
        "WORLD LINE LOCKED" { "Cyan" }
        default             { "Yellow" }
    }
    Write-Terminal ("OBSERVATION STATUS : " + $Status) $statusColor
    Write-Host ""
}

# ---- Special Ending Sequences ---------------

function Invoke-SteinsGateEnding {
    param([int]$ObservationCount)

    Start-Sleep -Milliseconds 600
    Write-Terminal ">>> WARNING: ATTRACTOR FIELD CONVERGENCE BROKEN <<<" "Yellow" 800
    Write-Terminal ">>> ENTERING UNOBSERVED WORLD LINE... <<<" "Cyan" 900
    Write-Host ""

    Write-Terminal "========================================" "Cyan" 300
    Write-Terminal "        STEINS;GATE REACHED" "White" 600
    Write-Terminal "        DIVERGENCE : 1.048596" "Cyan" 600
    Write-Terminal "========================================" "Cyan" 400
    Write-Host ""

    Write-Terminal ("TOTAL OBSERVATIONS : {0}" -f $ObservationCount) "Green" 600
    Write-Terminal "FUTURE IS NO LONGER PREDETERMINED." "DarkGreen" 700
    Write-Terminal "WORLD LINE LOCKED. NO FURTHER SHIFTS REQUIRED." "DarkGreen" 800
    Write-Host ""

    Write-Terminal "MISSION COMPLETE." "Yellow" 1000
    Write-Terminal "DECEIVE THE WORLD." "Cyan" 800
    Write-Terminal "EL PSY KONGROO." "Green" 900

    Write-Host ""
    Write-Host "PRESS ANY KEY TO CLOSE..." -ForegroundColor DarkGreen
    $null = [Console]::ReadKey($true)
}

function Invoke-HiyokuRenriEnding {
    param(
        [PSCustomObject]$WorldLine,
        [int]$ObservationCount
    )

    Start-Sleep -Milliseconds 600
    Write-Terminal ">>> NOTICE: ATTRACTOR FIELD TENSION DROPPED TO ZERO <<<" "Magenta" 800
    Write-Terminal ">>> SERN ACTIVITY: NOT DETECTED / LAB BUDGET: CRITICAL <<<" "DarkMagenta" 900
    Write-Host ""

    Write-Terminal "========================================" "Magenta" 300
    Write-Terminal ("        {0} REACHED" -f $WorldLine.Tag) "White" 600
    Write-Terminal ("        DIVERGENCE : {0}" -f $WorldLine.Divergence) "Magenta" 600
    Write-Terminal "========================================" "Magenta" 400
    Write-Host ""

    Write-Terminal ("TOTAL OBSERVATIONS : {0}" -f $ObservationCount) "Green" 600
    Write-Terminal "NO CONSPIRACY. NO TIMELINE TRAGEDY." "Magenta" 700
    Write-Terminal ("ROUTE LOG  : " + $WorldLine.Note) "White" 800
    Write-Host ""

    Write-Terminal ('SYSTEM MESSAGE : "{0}"' -f $WorldLine.Message) "Magenta" 1000
    Write-Terminal "STATUS         : STAYING IN THIS WORLD LINE RECOMMENDED." "Cyan" 800
    Write-Host ""

    Write-Host "[S] STAY HERE (EXIT)  /  [C] CONTINUE OBSERVING" -ForegroundColor Magenta
    while ($true) {
        $choice = [Console]::ReadKey($true).Key
        if ($choice -eq [ConsoleKey]::S) {
            Write-Host ""
            Write-Terminal "WORLD LINE LOCKED TO PEACEFUL DAILY LIFE." "Magenta" 600
            Write-Terminal "EL PSY KONGROO." "Green" 600
            Write-Host ""
            Write-Host "PRESS ANY KEY TO CLOSE..." -ForegroundColor DarkGreen
            $null = [Console]::ReadKey($true)
            return $true
        }
        elseif ($choice -eq [ConsoleKey]::C) {
            Write-Host ""
            Write-Terminal "RESUMING OBSERVATION... (SERIOUSLY?)" "DarkMagenta" 500
            return $false
        }
    }
}

# Shared transition handler for normal observations and silent jumps (returns $true if app should exit)
function Invoke-ObservationTransition {
    param([PSCustomObject]$NextWorldLine)

    Write-Host ""
    Write-Terminal "OBSERVATION STARTED..." "Green" 400

    $previous      = $script:CurrentWorldLine
    $previousField = Get-AttractorField -Divergence $previous.Divergence
    $nextField     = Get-AttractorField -Divergence $NextWorldLine.Divergence
    $status        = "STABLE"

    if ($NextWorldLine.Category -eq "STEINS_GATE") {
        Write-Terminal "READING STEINER DETECTED..." "Yellow" 500
        Write-Terminal "CRITICAL DIVERGENCE SHIFT DETECTED!" "Cyan" 500
        Write-Terminal ("PREVIOUS : {0} ({1})" -f $previous.Name, $previous.Divergence) "DarkGreen"
        Write-Terminal ("CURRENT  : {0} ({1})" -f $NextWorldLine.Name, $NextWorldLine.Divergence) "Cyan"
        $status = "WORLD LINE LOCKED"
    }
    elseif ($NextWorldLine.Category -eq "PHENOGRAM") {
        Write-Terminal ">>> OBSERVER SHIFT DETECTED! <<<" "DarkYellow" 500
        Write-Terminal ("VIEWPOINT CHANGED : {0}" -f $NextWorldLine.Observer) "White" 400
        $status = "OBSERVER SHIFTED"
    }
    elseif ($previousField -ne $nextField) {
        Write-Terminal "READING STEINER DETECTED..." "Yellow" 400
        Write-Terminal "ATTRACTOR FIELD SHIFT DETECTED!" "Yellow" 350
        Write-Terminal ("PREVIOUS : {0} ({1})" -f $previous.Name, $previous.Divergence) "DarkGreen"
        Write-Terminal ("CURRENT  : {0} ({1})" -f $NextWorldLine.Name, $NextWorldLine.Divergence) "Green"
        $status = "MAJOR SHIFT DETECTED"
    }
    elseif ($previous.Divergence -ne $NextWorldLine.Divergence) {
        Write-Terminal "DIVERGENCE FLUCTUATION DETECTED..." "Yellow" 350
        Write-Terminal ("PREVIOUS : " + $previous.Divergence) "DarkGreen"
        Write-Terminal ("CURRENT  : " + $NextWorldLine.Divergence) "Green"
        $status = "MINOR SHIFT DETECTED"
    }
    else {
        Write-Terminal "WORLD LINE REMAINS STABLE." "DarkGreen" 250
    }

    $script:CurrentWorldLine = $NextWorldLine
    Add-ObservationHistory -WorldLine $NextWorldLine
    Show-WorldLine -WorldLine $NextWorldLine -Status $status

    if ($NextWorldLine.Category -eq "STEINS_GATE") {
        Invoke-SteinsGateEnding -ObservationCount $script:TotalObservations
        return $true
    }
    elseif ($NextWorldLine.Category -eq "HIYOKU_RENRI") {
        if (Invoke-HiyokuRenriEnding -WorldLine $NextWorldLine -ObservationCount $script:TotalObservations) {
            return $true
        }
    }

    return $false
}

# ---- Boot Sequence ---------------------------

function Show-BootSequence {
    $banner = @(
        ' ___  ____   _   _    _____  _   ___    ___ '
        '|_ _|| __ ) | \ | |  | ____|/ | / _ \  / _ \'
        ' | | |  _ \ |  \| |  |___ \ | || | | || | | |'
        ' | | | |_) || |\  |   ___) || || |_| || |_| |'
        '|___||____/ |_| \_|  |____/ |_| \___/  \___/'
    )

    Clear-Host
    foreach ($line in $banner) {
        Write-Terminal $line "Green" 60
    }

    Write-Terminal "" "Green" 150
    Write-Terminal "IBN5100 PORTABLE COMPUTER - SYSTEM BOOT (1975)" "Green" 200
    Write-Terminal "----------------------------------------------" "DarkGreen" 100
    Write-Terminal "[OK] PROCESSOR CHECK" "Green" 150
    Write-Host -NoNewline "[..] MEMORY CHECK" -ForegroundColor DarkGreen
    for ($i = 1; $i -le 5; $i++) {
        Start-Sleep -Milliseconds 220
        Write-Host -NoNewline "." -ForegroundColor DarkGreen
    }
    Start-Sleep -Milliseconds 200
    Write-Host "`r[OK] MEMORY CHECK : 64KB RAM" -ForegroundColor Green
    Start-Sleep -Milliseconds 150
    Write-Terminal "[OK] APL / BASIC ROM READY" "Green" 150
    Write-Terminal "[OK] PROPRIETARY DECODE MODE : STANDBY" "Green" 250

    Write-Terminal "" "Green" 150
    Write-Terminal "MOUNTING EXTERNAL MODULE..." "Yellow" 300
    Write-Terminal '> LOAD "FG204_OBS.BAS"' "White" 250
    Write-Terminal "> RUN" "White" 350

    Write-Terminal "" "Green" 100
    Write-Terminal "==============================================" "Cyan" 80
    Write-Terminal "          FUTURE GADGET LABORATORY" "Cyan" 80
    Write-Terminal "         WORLD LINE OBSERVER  v1.8" "Cyan" 80
    Write-Terminal "----------------------------------------------" "DarkCyan" 80
    Write-Terminal "  AUTHOR   : DaSH" "Cyan" 80
    Write-Terminal "  OBSERVER : EXTERNAL (NON-INTERFERENCE)" "Cyan" 80
    Write-Terminal "==============================================" "Cyan" 200
    Write-Terminal "[OK] WORLD LINE MASTER DB LOADED" "Green" 150
    Write-Terminal "[OK] DIVERGENCE METER LINKED" "Green" 200
    Write-Terminal "" "Green" 100
    Write-Terminal "SYSTEM ONLINE." "Green" 400
}

Show-BootSequence

# ---- First Observation -----------------------

$script:CurrentWorldLine = Get-WorldLine -IsInitial
Add-ObservationHistory -WorldLine $script:CurrentWorldLine

if ($script:CurrentWorldLine.Category -eq "STEINS_GATE") {
    Show-WorldLine -WorldLine $script:CurrentWorldLine -Status "WORLD LINE LOCKED"
    Invoke-SteinsGateEnding -ObservationCount $script:TotalObservations
    return
}
elseif ($script:CurrentWorldLine.Category -eq "HIYOKU_RENRI") {
    Show-WorldLine -WorldLine $script:CurrentWorldLine -Status "STABLE"
    if (Invoke-HiyokuRenriEnding -WorldLine $script:CurrentWorldLine -ObservationCount $script:TotalObservations) {
        return
    }
}
else {
    Show-WorldLine -WorldLine $script:CurrentWorldLine -Status "STABLE"
}

# ---- Main Loop -------------------------------

:MainLoop while ($true) {

    Write-Terminal "[O] OBSERVE  [H] HISTORY  [Q] QUIT" "DarkGreen"

    $keyInfo = [Console]::ReadKey($true)
    $key     = $keyInfo.Key
    $char    = $keyInfo.KeyChar

    # Silent Direct Jump (start typing a digit or '-' -> Enter to execute / Esc to cancel)
    if ($char -match '^[0-9\-]$') {
        $buffer = [string]$char
        while ($true) {
            $nextKey = [Console]::ReadKey($true)
            if ($nextKey.Key -eq [ConsoleKey]::Enter) {
                $target = Resolve-WorldLineByDivergence -TargetDivergence $buffer
                if ($null -ne $target) {
                    if (Invoke-ObservationTransition -NextWorldLine $target) {
                        break MainLoop
                    }
                }
                break
            }
            elseif ($nextKey.Key -eq [ConsoleKey]::Escape) {
                break
            }
            elseif ($nextKey.Key -eq [ConsoleKey]::Backspace) {
                if ($buffer.Length -gt 0) {
                    $buffer = $buffer.Substring(0, $buffer.Length - 1)
                }
            }
            elseif ($nextKey.KeyChar -match '^[0-9\.\-]$') {
                $buffer += $nextKey.KeyChar
            }
        }
        continue
    }

    switch ($key) {

        ([ConsoleKey]::O) {
            $next = Get-WorldLine
            if (Invoke-ObservationTransition -NextWorldLine $next) {
                break MainLoop
            }
        }

        ([ConsoleKey]::H) {
            Write-Host ""
            Write-Terminal "===== OBSERVATION HISTORY =====" "Cyan"

            $i = 0
            foreach ($item in $script:History) {
                $i++
                $color = switch ($item.Category) {
                    "STEINS_GATE"  { "Cyan" }
                    "HIYOKU_RENRI" { "Magenta" }
                    "PHENOGRAM"    { "DarkYellow" }
                    "SHARD"        { if ($item.Tone -eq "Ominous") { "Red" } else { "DarkCyan" } }
                    "CANONICAL"    { if ($item.Divergence.StartsWith("-")) { "Red" } else { "Yellow" } }
                    default        { if ($item.Divergence.StartsWith("-")) { "Red" } else { "Green" } }
                }
                $tagText = if ($item.Tag -ne "") { " [{0}]" -f $item.Tag } else { "" }
                Write-Host (
                    "{0:D4} : {1,-18} / {2,-9}{3}" -f
                    $i,
                    $item.Name,
                    $item.Divergence,
                    $tagText
                ) -ForegroundColor $color
            }

            Write-Host ""
        }

        ([ConsoleKey]::Q) {
            Write-Host ""
            Write-Terminal "UNMOUNTING FG204_OBS.BAS..." "DarkGreen" 400
            Write-Terminal "PURGING VOLATILE MEMORY (64KB RAM)..." "DarkGreen" 600

            $event = Get-Random -Minimum 1 -Maximum 101

            if ($event -le 5) {
                Write-Terminal "WARNING : RESIDUAL WORLD LINE SHIFT DETECTED." "Yellow" 700
                Write-Terminal "MEMORY INTEGRITY CANNOT BE VERIFIED." "Yellow" 700
            }
            else {
                Write-Terminal "MEMORY CLEARED. [OK]" "Green" 400
            }

            Write-Terminal "DISCONNECTING EXTERNAL OBSERVER LINK..." "DarkGreen" 400
            Write-Terminal "IBN5100 POWERING DOWN." "DarkGreen" 500
            Write-Terminal "EL PSY KONGROO." "Green"
            Write-Host ""
            Write-Host "PRESS ANY KEY TO CLOSE..." -ForegroundColor DarkGreen
            $null = [Console]::ReadKey($true)

            break MainLoop
        }
    }
}
