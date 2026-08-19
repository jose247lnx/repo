# Plugin OCS Inventory NG - Kaspersky Endpoint Security DB Status

$xml = ""

$base = "${env:ProgramFiles(x86)}\Kaspersky Lab"
$avp  = Get-ChildItem "$base\KES.*\avp.com" -ErrorAction SilentlyContinue |
        Sort-Object FullName -Descending |
        Select-Object -First 1

if ($avp) {
    $raw        = & $avp.FullName STATISTICS updater 2>&1
    $kesver     = Split-Path (Split-Path $avp.FullName -Parent) -Leaf
    $curtime    = ($raw | Select-String "Current time:")    -replace ".*Current time:\s*",    ""
    $tstart     = ($raw | Select-String "Time Start:")      -replace ".*Time Start:\s*",      ""
    $tfinish    = ($raw | Select-String "Time Finish:")     -replace ".*Time Finish:\s*",     ""
    $failed     = ($raw | Select-String "Update failed:")   -replace ".*Update failed:\s*",   ""
    $completion = ($raw | Select-String "Completion:")      -replace ".*Completion:\s*",      ""
    $dlsize     = ($raw | Select-String "Downloaded size:") -replace ".*Downloaded size:\s*", ""

    $xml += "<KESDBSTATUS>`n"
    $xml += "<KESVERSION>"   + $kesver     + "</KESVERSION>`n"
    $xml += "<CURRENTTIME>"  + $curtime    + "</CURRENTTIME>`n"
    $xml += "<TIMESTART>"    + $tstart     + "</TIMESTART>`n"
    $xml += "<TIMEFINISH>"   + $tfinish    + "</TIMEFINISH>`n"
    $xml += "<UPDATEFAILED>" + $failed     + "</UPDATEFAILED>`n"
    $xml += "<COMPLETION>"   + $completion + "</COMPLETION>`n"
    $xml += "<DLSIZE>"       + $dlsize     + "</DLSIZE>`n"
    $xml += "</KESDBSTATUS>`n"
} else {
    $xml += "<KESDBSTATUS>`n"
    $xml += "<KESVERSION>NOT_FOUND</KESVERSION>`n"
    $xml += "<CURRENTTIME></CURRENTTIME>`n"
    $xml += "<TIMESTART></TIMESTART>`n"
    $xml += "<TIMEFINISH></TIMEFINISH>`n"
    $xml += "<UPDATEFAILED>avp.com not found</UPDATEFAILED>`n"
    $xml += "<COMPLETION></COMPLETION>`n"
    $xml += "<DLSIZE></DLSIZE>`n"
    $xml += "</KESDBSTATUS>`n"
}

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::WriteLine($xml)
