# Capstone Submission Checklist

Complete these items on your own Linux computer and personal accounts before uploading the final PDF submission.

## Q1 — Linux commands and system documentation
- [ ] Fill every system specification in `Linux/system_profile.md` using `lscpu`, `free -h`, `lsblk`, `cat /etc/os-release` and `uname -a`.
- [ ] Confirm the decimal 75 and binary 110101 conversions are present.
- [ ] Run `ls -la ~`, `ps aux | head -10`, `df -h` and `free -h`; save the real outputs in `Linux/commands_output.txt`.
- [ ] Add a genuine Linux terminal screenshot to `Screenshots/`.

## Q2 — Shell scripting
- [ ] Replace `ADD_YOUR_ROLL_NUMBER` in `ShellScripts/sysinfo.sh` with your actual roll number.
- [ ] Run `chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh ShellScripts/test_capstone.sh`.
- [ ] Run `./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt` and check the report.
- [ ] Run `./ShellScripts/backup.sh .` and confirm the archive and log in `~/DeveloperPortfolio_Backups/`.
- [ ] Run `./ShellScripts/test_capstone.sh` and confirm it passes.
- [ ] Add `Screenshots/backup_demo.png` showing the successful backup.

## Q3 — GitHub and API
- [ ] Confirm the repository is public and named `DeveloperPortfolio`.
- [ ] Confirm at least 8 conventional commits with `git log --oneline`.
- [ ] Install `curl` and `jq`; run all four commands in `API/api_summary.md`.
- [ ] Commit the actual `API/github_profile.json` and full `API/sample_posts.json` response.
- [ ] Confirm the jq output includes name, public repositories, followers and joined date.

## Q4 — Portfolio and roadmap
- [ ] Add your one-page `Portfolio/resume.pdf`.
- [ ] Choose one specialisation track and update the roadmap with your plan.
- [ ] Complete GitHub profile photo, bio, skills, profile README and pinned repository.
- [ ] Complete LinkedIn photo, headline, education and DeveloperPortfolio project.
- [ ] Add `Screenshots/github_profile.png` and `Screenshots/linkedin_profile.png`.
- [ ] Add your official batch to `index.html`.
- [ ] Enable GitHub Pages from main / root and verify the live site.

## Final check
- [ ] Make sure every screenshot and system output is genuine and belongs to your own computer/accounts.
- [ ] Keep your terminal and browser open for the live faculty evaluation.
- [ ] Export/upload the final capstone submission as a PDF, as instructed.
