# MuseDesk

**Windows x64 · MIT · Experimental**  |  [العربية](AR.md)  |  [Download](https://github.com/upsilun/MuseDesk/releases/latest)

Use a folder as a request and reply channel from regular Meta Muse. A small tray helper handles Windows actions. No separate chat, network server, browser dashboard, Meta credentials or developer account.

**Compatibility is conditional.** This independent project has no affiliation with Meta. Verified a round trip on Muse for Windows 7.16 using a fresh random ping reply. Also verified Calculator opened from a Muse request. Mobile access is unverified. There is no official connector or MCP registration here. Muse must be able to create plain text files and read new replies on the PC.

## Connect in one session

1. Extract the release outside shared folders. Run the unsigned MuseDesk.exe as a standard user on Windows 10/11 x64 with .NET Framework 4.8. Review the source or build locally if preferred.
2. Choose Yes to copy a test message. Requires existing file access. Check Settings → File system access. In Windows 7.16, Add folder under Blocked folders DENIES access. Do not add the exchange folder there. File access can cover more than this folder. Review each write and choose Allow for this task only when expected.
3. Paste the message into your main Muse conversation. Check for a fresh reply containing the matching ID and **pong** in the shared folder. The tray menu can copy a new test message.
4. Try “Use MuseDesk to check disk space” or “Open Calculator using MuseDesk”. From mobile, repeat the test with a new ID and check the PC history. This requires the same agent to reach that PC while awake and signed in. No relay is bundled.

## Actions

| Access | Examples |
| --- | --- |
| Automatic status | ping, status, battery, memory, cpu, displays, drives, uptime, codex-status |
| Automatic launch, 10 seconds apart | calc, notepad, mspaint, taskmgr, settings-sound, settings-display |
| Automatic monitor | watch updates monitor.txt every 30 seconds for one hour. unwatch stops it. No push notifications. |
| Local approval each time | screenshot, windows, codex, minimize, restore, media keys, lock, restart, shutdown, cancel-shutdown |

Read generated GUIDE.txt for every action. Availability depends on installed Windows components. Launch replies mean a request was sent. Codex launch targets the Store package only. No Codex task submission, arbitrary shell, general keyboard or mouse control, streaming or unattended approvals.

## Verify and troubleshoot

With the helper active, manually create a file named check-8712.ask containing only ping inside the shared folder. Expect check-8712.reply.txt within a few seconds. Use a fresh ID per request. Both .ask and .ask.txt are accepted. If this works but Muse fails, check its folder permissions, extension support and whether it can refresh local files. Never retry a sensitive action until you check its outcome.

Requests must be under two minutes old and created after startup or resume. An approval prompt blocks the queue. Pause discards pending requests on resume and stops monitoring. It cannot undo completed actions or cancel a pending Windows shutdown. Windows may force apps closed after the 60-second countdown. Save first.

## Privacy and removal

Any writer in the folder can request actions. There is no sender authentication. Use a private local folder, avoid sync and untrusted software, and keep Muse away from the binary and history. A screen capture includes the whole primary display. Titles, images and replies may be processed by Meta when read. Review before approving. Files remain until you remove them. Never allow automated approval of prompts.

Exit via the tray. Revoke Muse access, remove the extracted files, then review and remove the dedicated folders under %USERPROFILE%\MuseDesk and %LOCALAPPDATA%\MuseDesk (history). No service or startup registration is installed.

## Build and test

Run build.cmd in a Windows checkout. In PowerShell run the following. Exit code zero indicates success. The test uses a temporary folder and blocks control operations.

```powershell
(Start-Process .\MuseDesk.exe -ArgumentList '--test' -Wait -PassThru).ExitCode
```
