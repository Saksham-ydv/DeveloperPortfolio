# CS Fundamentals Capstone — Developer Portfolio

This is my first-semester CS Fundamentals capstone. It brings together practical work from the four sections of the assignment: Linux commands, Bash scripting, GitHub API interaction and a developer portfolio.

**Student:** Saksham Yadav  
**Course:** B.Tech Computer Science and Engineering  
**University:** K.R. Mangalam University  
**GitHub:** https://github.com/Saksham-ydv  
**LinkedIn:** https://www.linkedin.com/in/saksham-yadav-0a0970419/

## Capstone sections

| Question | Section | Folder |
|---|---|---|
| Q1 — CO1 | Linux commands and system documentation | [Linux](Linux/) |
| Q2 — CO2 | Shell scripting and automation | [ShellScripts](ShellScripts/) |
| Q3 — CO3 | GitHub repository and API interaction | [API](API/) |
| Q4 — CO4 | Developer portfolio and career roadmap | [Portfolio](Portfolio/) |

## Repository structure

```text
DeveloperPortfolio/
├── Linux/
│   ├── system_profile.md
│   └── commands_output.txt
├── ShellScripts/
│   ├── sysinfo.sh
│   ├── backup.sh
│   ├── test_capstone.sh
│   └── sysinfo_output.txt
├── API/
│   ├── api_summary.md
│   ├── fetch_api_data.py
│   ├── github_profile.json
│   └── sample_posts.json
├── Portfolio/
│   ├── resume.pdf
│   └── learning_roadmap.md
├── Screenshots/
├── .gitignore
├── README.md
└── index.html
```

## Running the shell scripts

From the repository root on Linux or WSL:

```bash
chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh ShellScripts/test_capstone.sh
./ShellScripts/sysinfo.sh
./ShellScripts/backup.sh .
./ShellScripts/test_capstone.sh
```

The backup script creates a timestamped archive and log in `~/DeveloperPortfolio_Backups/`.

## API commands required for Q3

Install `curl` and `jq` if needed:

```bash
sudo apt update
sudo apt install curl jq -y
```

Then run:

```bash
curl https://api.github.com/users/Saksham-ydv > API/github_profile.json
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
curl https://jsonplaceholder.typicode.com/posts > API/sample_posts.json
cat API/sample_posts.json | jq length
```

See [API/api_summary.md](API/api_summary.md) for the explanation.

## Screenshots and final evidence

Add genuine screenshots from your own computer and accounts. The assignment requires these files:

- `Screenshots/backup_demo.png`
- `Screenshots/github_profile.png`
- `Screenshots/linkedin_profile.png`

Also add your completed one-page resume at `Portfolio/resume.pdf`. Replace the system-information placeholders with the output from your own Linux environment. The screenshots and personal system readings must not be fabricated or copied from another student.

## GitHub Pages

The portfolio website is in `index.html`. Enable GitHub Pages from **Settings → Pages → Deploy from a branch → main → /(root)**, save, then open and verify:

https://Saksham-ydv.github.io/DeveloperPortfolio

## Submission reminder

Run every script on your own Linux environment, check the output, capture the required screenshots, complete the resume and profile requirements, and keep the terminal and browser ready for the live faculty evaluation.
