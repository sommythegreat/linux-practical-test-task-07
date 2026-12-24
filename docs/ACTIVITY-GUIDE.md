# Task 7: step-by-step Linux activity guide

Run these commands on your **own Linux lab VM**, not Windows Git Bash. The PDF in `reference/` is the authoritative task. Record the commands you actually run and any differences from the examples.

## 1. Navigation
Run `pwd`, `ls -la`, `cd /tmp`, `mkdir practice_dir` (only if absent), then `cd ~` and `pwd`. If you used the starter script, `/tmp/practice_dir` already exists; do not recreate it.

## 2. Creation and editing
Inside `/tmp/practice_dir`, run `touch demo.txt`, `echo 'Linux is powerful' > demo.txt`, then `nano demo.txt` or `vim demo.txt` and add a second line **manually**. Save and exit, then run `cat demo.txt`.

## 3. Permissions
Create `script.sh` with the line `echo "Hello Linux"`. Use `ls -l script.sh`, `chmod u+x,go-x script.sh` to make execution owner-only, then `./script.sh`. To ensure group/others have no execute bit, verify the permission string with `ls -l`.

## 4. File operations
The PDF asks you to copy `demo.txt` into `/tmp/practice_dir`, move `script.sh` there, rename `demo.txt` to `notes.txt`, then delete `notes.txt`. If working from your home directory, do those commands in that order. If you used the starter script and the files are already in `/tmp/practice_dir`, do not copy a file onto itself. Instead create a separate `~/task7_work/` practice location with copies of your lab files, then use `cp ~/task7_work/demo.txt /tmp/practice_dir/` and `mv ~/task7_work/script.sh /tmp/practice_dir/`. For the rename/delete exercise, work on the **home working copy**: `mv ~/task7_work/demo.txt ~/task7_work/notes.txt` and `rm ~/task7_work/notes.txt`. Keep the original exercise files until you have captured evidence.

## 5. Users and groups
Run `whoami`, `w` or `who`. On an **authorised disposable VM**, check `id student1` before running `sudo useradd -m -s /bin/bash student1` and `sudo usermod -aG sudo student1`. Run `id student1` afterwards. Do not modify an account you did not create for the lab.

## 6. Processes
In an interactive terminal, run `sleep 500 &`, `jobs`, then `fg %1` (replace 1 with the actual job number). Press Ctrl+Z to suspend, `bg %1` to resume, and `jobs -l` to get the **actual** PID. Run `kill PID` for only your own sleep process, then `ps aux | grep '[s]leep'` to verify. Never kill unrelated processes.

## 7. Disk and searching
Run `df -h`, `free -h`, `find "$HOME" -type f -name '*.sh'`, and `grep -n 'Linux' /tmp/practice_dir/*.txt`. If there is no matching text file after Activity 4, record that result or retain a separate copy for the search step.

## 8. Archiving
Create `backup_test/` in your home directory, add some harmless text files, then run `tar -cf backup.tar backup_test`, `gzip backup.tar`, `mkdir restore_test`, and `tar -xzf backup.tar.gz -C restore_test`. Verify with `ls -R restore_test` and optionally `diff -r backup_test restore_test/backup_test`.

## 9. Networking
Run `ip a`, `ping -c 3 google.com`, `ss -tulnp`, and `hostname`. Record actual results, including any network access errors.

## 10. Monitoring
Run `tail -n 10 /var/log/dmesg` if readable. Use `tail -f /var/log/dmesg` and press Ctrl+C to stop. If the file is unavailable, document that and consult the VM's kernel log tools. Run `uptime`, then `top`; record the process using the most CPU **at the time you observed it** and press `q` to exit.

Save real screenshots and answers. Never fabricate output or expose passwords.
