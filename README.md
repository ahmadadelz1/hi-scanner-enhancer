<p align="center"><img src="pictures/icon.png" width="110" alt=""></p>
<h1 align="center">Hi Scanner Enhancer</h1>
<p align="center">Extra features for the Hi Scanner dental scanning software on Windows.<br>
Dark mode, one-click export, Arabic health reports, and more.</p>
<p align="center"><b><a href="https://github.com/ahmadadelz1/hi-scanner-enhancer/releases/latest">Download the latest version</a></b></p>

![The case page before and after, with dark mode and a purple accent color](pictures/before-after.png)

## What is it?

Hi Scanner Enhancer is a small add-on. You keep using the same scanner software, with more options inside it.

- It does **not** change the scanner software's own files.
- You can uninstall it at any time. The original desktop shortcut comes back.
- You choose what is on. Open the settings with the gear and colored plus at the top of the start page.

![The gear with the colored plus on the start page](pictures/start-page-gear.png)

## What can it do?

This tour is also inside the app:

![A tour of the features](pictures/tour.gif)

### Make it look the way you like

<img src="pictures/settings-look.png" width="480" alt="The Look tab"> <img src="pictures/color-wheel.png" width="200" alt="The color wheel">

- Dark mode, also on the scan page, the tooth chart and the trim tool
- Any accent color, from the color wheel or picked from your screen
- Hide the icons you don't use at the top of the main window
- A splash screen and icon of its own, or yours. The scanner software's icon stays as Old Scanner Launcher
- Larger or smaller windows, whatever scale Windows uses
- The scan page tools on the left or on the right
- The whole software in Arabic (Fusha or Egyptian), or the main software in English, German or Russian

### Export with one click

![The new buttons on the case page](pictures/case-page-buttons.png)

**Quick export** repeats the export options you used last time. Your files get clear names by themselves, for example `Jane-Example_10025_Dr-Smith_20261223.zip`.

<img src="pictures/settings-export.png" width="480" alt="The Export tab">

### Send a case to the lab on WhatsApp

Add your labs once, then press the WhatsApp button on a case. The Enhancer exports the case, opens the chat with the lab, and sends the order list and your comments, followed by the file. It works with the WhatsApp program and with WhatsApp Web.

Each tooth has its own lines with the type, material, shade and implant. In the **Labs** tab you choose whether the order is written in Arabic or English.

<img src="pictures/order-message.png" width="600" alt="The same made-up order in English and in Arabic">

WhatsApp gives other programs no way to attach a file, so the Enhancer pastes and sends it for you. Leave the mouse and keyboard alone until it says the file is sent.

### Health reports in 18 languages, with your own design

![Two pages of a report in English and Arabic](pictures/health-report.png)

- English, Formal Arabic, Egyptian Arabic, Gulf Arabic, Shami Arabic, Lebanese Arabic, German, Russian, Spanish, French, Portuguese, Italian, Turkish, Indonesian, Chinese, Japanese, Korean and Hindi, one or several in the same report
- Check boxes on the report page change the languages for one report
- The finding cards inside the app have their own language: pick one of your chosen languages above the cards
- Simple wording that patients understand. You can edit every line
- The patient's age and gender are left out on the report page, unless you want them
- Your own color, clinic logo, and a picture or a color gradient at the top, with examples that suit your color
- A clear color of its own for each finding, and a tooth with several findings shows all of them
- Permanent teeth only in the tooth chart (baby teeth come back if a finding is already on one)
- The same languages in the report you share with a link (that web page's own headings stay in English)

<img src="pictures/settings-health-report.png" width="480" alt="The Health report tab">

### Change a case after you started it

<img src="pictures/change-case-type.png" width="400" alt="The Change case type window">

- Change the type of a case, for example from health report to restoration, even after scanning
- Add a prescan or a scan body step later
- The old scan is kept in a backup folder, and you can put it back

### More options for your cases

<img src="pictures/settings-cases.png" width="480" alt="The Cases tab">

- Export health report cases
- Keep the scan files of health report cases. The software normally deletes them after 7 days.
- Compare plaque between two visits
- Start an implant scan without selecting teeth
- Open earlier scans without the scanner connected

### Laptop and storage

<img src="pictures/settings-laptop.png" width="480" alt="The Laptop tab">

- Scan with less than 20 GB free on drive C. If the drive fills up during a scan, that scan can be lost.
- Move the scanner data to another drive, and back. Every file is checked before the old copy is deleted.
- Start a scan on battery, without the charger warning.
- Show made-up laptop specs on the scan page and in the Diagnose Center, and scan with a graphics card that has less memory than the software asks for. The scan page still works with your real NVIDIA card, so a weak one can be slow or stop.
- Turn on Virtual Laptop Charger and Virtual Specs together with the software, if you have installed them. They show other values to the programs on your laptop, but add no real power or memory.

On a new installation, scanning with little free space, scanning on battery and the made-up laptop specs are already on. Look at the Laptop tab first, and turn off what you don't want.

## Free for 14 days, then with a code

The free trial starts the first time you open it on a laptop. The days left are shown beside the gear.

To keep using it after the trial:

1. Open it. It shows a **device code**.
2. Send that code to the person who told you about Hi Scanner Enhancer.
3. Copy the **approval code** you get back and press **Paste and unlock**.

A code belongs to one laptop, is stored encrypted, and stays after updates. Without a code, your original scanner software opens as always, and its desktop icon comes back.

To count the days, it asks google.com, microsoft.com or github.com for the date when there is internet. Nothing about you or your patients is sent.

<img src="pictures/approval.png" width="480" alt="The approval screen with a device code">

## How to install

**The quick way:** save your work in the scanner software, open **PowerShell** or **Terminal** from the Start menu, paste this line and press Enter.

```powershell
irm https://tinyurl.com/hi-enhancer | iex
```

It downloads the newest version from this page, checks that the file is complete, and starts the setup program. The same line also updates an older version. The short link opens [this script](install.ps1), which you can read first. If the short link ever stops working, use `irm https://github.com/ahmadadelz1/hi-scanner-enhancer/raw/main/install.ps1 | iex`.

**Or by hand:**

1. Download the setup program from the [latest release](https://github.com/ahmadadelz1/hi-scanner-enhancer/releases/latest).
2. Save your work in the scanner software. If it is still open, the setup asks you before it closes it.
3. Run the setup program. Windows may warn you about an unknown publisher, because the program is not signed.
4. Start the scanner software with the new desktop shortcut.

## Updates

From version 1.0.35, new versions download in the background while you work. Press **Install** when it suits you, and the software closes, updates and opens again. After each update, **What's new** shows what you get, with pictures and in 15 languages.

<img src="pictures/whats-new.png" width="560" alt="The What's new window">

## How to remove it

Uninstall **Hi Scanner Enhancer** from the Windows settings. If you changed the type of a case or moved your data, read [README.txt](README.txt) first. It explains how to undo that.

## Does it fit my software?

This version was tested with scanner software **2.1.26.1021** and **2.1.26.1201**. It starts with other versions too, and leaves out a feature that doesn't fit. The Version tab tells you if yours was tested, and looks for updates.

<img src="pictures/settings-version.png" width="480" alt="The Version tab">

## Please read before you use it

- **Try it on a test case first.** Most of it was tested in a simulation, not with every scanner and every type of case.
- Back up your cases before you move the scanner data.
- Health report scans are meant for diagnosis. Check the fit before you make a crown or an appliance from one.
- This is an independent add-on. The maker of the scanner software did not make or approve it.

The pictures on this page show made-up patients.

## Rights

Hi Scanner Enhancer is not open source. All rights reserved: please don't copy, change or share it without the owner's permission.

It uses [Harmony](https://github.com/pardeike/Harmony) (MIT license, [text](licenses/0Harmony-LICENSE.txt)), [Noto Sans Arabic](https://fonts.google.com/noto/specimen/Noto+Sans+Arabic) (SIL Open Font License, [text](licenses/NotoSansArabic-LICENSE.txt)) and Roemer's UIAutomation-Interop (MIT license, text in [README.txt](README.txt)). Those parts keep their own licenses.
