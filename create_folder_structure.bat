@echo off
REM Create base folder
mkdir cs16
cd cs16

REM Root files
type nul > README.md
type nul > schedule.md

REM docs
mkdir docs
type nul > docs\session-structure.md
type nul > docs\tools-setup-linux.md
type nul > docs\fp-pitfalls-checklist.md

REM templates
mkdir templates
type nul > templates\study-log.md
type nul > templates\backlog-board.md
type nul > templates\anki-plan.md
type nul > templates\lab-report.md
type nul > templates\security-review.md

REM assessments
mkdir assessments
type nul > assessments\rubric.md
type nul > assessments\oral-defense.md

REM capstone
mkdir capstone
mkdir capstone\compiler-vm
type nul > capstone\compiler-vm\README.md
type nul > capstone\compiler-vm\milestones.md

REM weeks
mkdir weeks
for /L %%W in (1,1,16) do (
    setlocal enabledelayedexpansion
    set "week=0%%W"
    set "week=!week:~-2!"
    mkdir weeks\week!week!
    type nul > weeks\week!week!\README.md
    type nul > weeks\week!week!\Mon.md
    type nul > weeks\week!week!\Tue.md
    type nul > weeks\week!week!\Wed.md
    type nul > weeks\week!week!\Thu.md
    type nul > weeks\week!week!\Fri.md
    endlocal
)

echo Folder structure created successfully!
pause