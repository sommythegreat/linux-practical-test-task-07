# Linux Practice Test 02 | Task 7

This repository documents my practice with Linux commands across ten activities, from navigating directories to checking processes, networking, archives and logs. It includes a step-by-step guide, Bash helpers, a GitHub Actions validation workflow and spaces for my **real evidence and screenshots**.

## Start here
1. Extract this ZIP into a **Linux lab VM**, and open the extracted folder in the terminal.
2. Follow `docs/ACTIVITY-GUIDE.md` in order. The source assignment is in `reference/`.
3. From the project root, optionally run `bash scripts/prepare-practice.sh` once. This creates `/tmp/practice_dir` and a small exercise file set without overwriting an existing directory. Then complete the **manual** Nano/Vim and permission steps yourself.
4. Run `bash scripts/capture-evidence.sh` to save read-only observations in `evidence/`. Save genuine terminal screenshots in the ten numbered folders under `screenshots/`.
5. Fill in `docs/ANSWERS.md` and `docs/COMMANDS-USED.md` with what you actually did, and check outputs for personal details before uploading to GitHub.

## Activity overview
1. File and directory navigation: `pwd`, `ls -la`, `/tmp/practice_dir`, home.
2. File creation and editing: `touch`, `echo`, Nano/Vim, `cat`.
3. Permissions: `script.sh`, owner-only execution, verification.
4. File operations: copy, move, rename, delete.
5. User and group management: `whoami`, `w`/`who`, create `student1`, sudo group.
6. Process management: `sleep 500 &`, `jobs`, `fg`, PID, `kill`, `ps`.
7. Disk and search: `df -h`, `free -h`, `find`, `grep`.
8. Archiving: `backup_test`, `tar`, `gzip`, extract.
9. Networking: `ip a`, `ping -c 3`, `ss -tulnp`, `hostname`.
10. Monitoring: `/var/log/dmesg`, `tail -f`, `uptime`, `top`.

## Repository contents
- `.github/workflows/validate.yml`: checks repository structure and Bash syntax on GitHub.
- `scripts/`: safe starter setup, read-only evidence capture and validation.
- `docs/`: activity guide, checklist, editable answers and command history template.
- `evidence/`: outputs captured from your Linux VM, **not fabricated**.
- `screenshots/01-navigation/` to `screenshots/10-monitoring/`: screenshot folders.
- `reference/`: the uploaded assignment PDF.

## Important notes
- Use **your own disposable VM** for `sudo useradd` and `usermod`. Check whether `student1` already exists before creating it. Do not alter existing shared accounts.
- Terminate only the `sleep 500` process **you started**. Use its actual PID, never a sample PID.
- `/var/log/dmesg` may not exist or be readable on your distribution. Record the result honestly; `dmesg` or `journalctl -k` may be useful alternatives if authorised.
- GitHub Actions only checks the files and scripts. It **does not perform or certify the Linux exercises**.

## Upload to GitHub
Create an **empty** repository (do not auto-add a second README). Open Git Bash **inside this extracted folder**, confirm with `pwd`, then:

```bash
git init -b main
git add .
git commit -m "Add Linux practice test task 7"
git remote add origin YOUR_GITHUB_REPOSITORY_HTTPS_URL
git push -u origin main
```

Replace the URL with your real repository URL. If the remote already contains commits, clone it and add the project files to that clone instead.
