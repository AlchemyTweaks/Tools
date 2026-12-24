# Tools

The programs and guides that I use in my videos. For programs made by other people, take the latest version from the author. The copies in this repo are old and stay here only because older video links point to them.

## Programs

| Tool | What it does | Get it from the author | Copy here | Video |
|---|---|---|---|---|
| Display Driver Uninstaller | Removes a graphics driver completely before a clean install | [wagnardsoft.com](https://www.wagnardsoft.com/DDU/download) | old version | |
| GPU-Z | Shows what your graphics card is and what it is doing | [techpowerup.com](https://www.techpowerup.com/download/techpowerup-gpu-z/) | 2.53, old | |
| RadeonSoftwareSlimmer | Removes parts of the AMD driver package | [GitHub releases](https://github.com/GSDragoon/RadeonSoftwareSlimmer/releases) | 1.8.0, old | [watch](https://youtu.be/aybUagPwWNw) |
| MorePowerTool | Edits power limits of AMD cards. For experienced users | [igorslab.de](https://www.igorslab.de/en/the-morepowertool-is-now-also-compatible-with-windows-11-download-released/) | 1.3.8 | |
| MouseTester | Plots the movement data of your mouse | [GitHub, dobragab](https://github.com/dobragab/MouseTester) | 1.5.3 | [watch](https://youtu.be/LrmlHVZnw-A) |
| Interrupt Affinity Policy Tool | Chooses which CPU core handles a device. Made by Microsoft | [techpowerup.com](https://www.techpowerup.com/download/microsoft-interrupt-affinity-tool/) | yes | [watch](https://youtu.be/tXD7p1CEFPk), [GPU and USB](https://youtu.be/BJW7acfUjMM) |
| MSI Utility v3 | Switches a device to message signaled interrupts | I found no official page | yes | [watch](https://youtu.be/DCbeey5v_T4) |

> [!WARNING]
> MorePowerTool, MSI Utility and the affinity tool change how your hardware and drivers work. Create a restore point first, and write down the original value of everything you change.

## My own files

| File | What it is | Video |
|---|---|---|
| `xperf dpc-isr captures.bat` | Takes 20 DPC and ISR captures of 10 seconds each and writes a report for each one. Needs the Windows Performance Toolkit | [watch](https://youtu.be/GIuHZarx9SQ) |
| `Personal Guides.zip` | Guides for the Windows Performance Toolkit, interrupt affinity and LatencyMon | [LatencyMon](https://youtu.be/bKnX1bgoD_U) |
| `GIGABYTE - INTEL BIOS -SETTINGS.zip` | Screenshots of the BIOS settings in the video | [watch](https://youtu.be/MJ_getR7cq8) |

**How to use the xperf script.** Install the Windows Performance Toolkit from the [Windows ADK](https://learn.microsoft.com/windows-hardware/get-started/adk-install). Put the script in an empty folder, because it replaces old `drivers1.etl` to `drivers20.etl` and `report1.txt` to `report20.txt` there. Right-click it and choose **Run as administrator**. It counts down 6 seconds, so you can switch to your game.

New to DPC and ISR? Start with the [DPC latency guide](https://alchemytweaks.com/guides/dpc-latency). If the reports do not tell you which driver is at fault, reading them is part of my [System Check](https://alchemytweaks.com/services).

## My other repos

- [Verified-Tweaks](https://github.com/AlchemyTweaks/Verified-Tweaks): tweaks that I tested, with results and undo files
- [timer-resolution](https://github.com/AlchemyTweaks/timer-resolution) and [power-plans](https://github.com/AlchemyTweaks/power-plans): full data of my newer tests
