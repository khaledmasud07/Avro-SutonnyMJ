# Avro Keyboard for SutonnyMJ · Win64 RC2

This independent MPL-2.0 fork of [Avro Keyboard](https://github.com/mugli/Avro-Keyboard/tree/6766d27fd2c7b41d0ce77fe872f90d2f6348c3b1) adjusts legacy Bengali output for SutonnyMJ. It enables portable mode, uses a process-private preview font and leaves the Windows keyboard hook timeout unchanged.

## Build and test

1. Use a fresh checkout with Delphi 13 Community Edition on Windows. Copy assets/docs, fonts, icons and images into build. Copy assets/keyboard-layouts into build/Keyboard Layouts and assets/skins into build/Skin. Copy assets/autodict.dct, assets/Database.db3 and LICENSE.txt into build. Copy assets/fonts/Siyamrupali.ttf into build/Virtual Font.
2. Start build-ce.bat. Open WholeProject.groupproj, select Release and Windows 64-bit for all six projects, then choose Project > Build All. The batch file renames the outputs.
3. Run Avro Keyboard.exe from the writable build folder. Enable Bangla phonetic input. Select ANSI/Bijoy output and choose a separately installed SutonnyMJ font in the editor.
4. Compare TUnicodeToBijoy2000.Convert with the Expected column in converter-tests.tsv using exact string equality. All 330 cases matched in an isolated Delphi test. Physical keyboard input and Word rendering still need confirmation.

## Signing status and proposed policy

RC2 is unsigned. No signing provider has approved this fork. Before requesting production signatures, maintainers must document the reviewers and release approvers, enable MFA, review source and build changes, and verify an automated build from a public release commit. Only the five executables and AvroSpell.dll produced by that build are candidates for signing. Validate timestamps and signatures before packaging.

## Upstream documentation

# Avro Keyboard

Unicode compliant open source Bangla typing software (IME).
Visit: [https://www.omicronlab.com](https://www.omicronlab.com "OmicronLab") for latest version.

## Required Delphi Version

Was tested with **Delphi 12 community edition**

The community edition can be download from here:
https://www.embarcadero.com/products/delphi/starter/free-download

## Development/Contributing

- Please use project specific code formatting profile

  - Go to `Tools > Options > Language > Formatter` in Delphi IDE
  - Load `Formatter_Profile.config` from the root of this project
  - Please make sure to format the sources using this profile before creating a PR

- Debug logs can be viewed using [DebugView](https://learn.microsoft.com/en-us/sysinternals/downloads/debugview) when `{$Define DebugLog}` compiler directive is set in the `ProjectDefines.inc` file from the root of this project.

## Building Standard and Portable editions

### Compiler Directives

Open `ProjectDefines.inc` file in the root folder of the source.

For building portable edition, add the following line in this file and compile:

    {$Define PortableOn}

For building standard edition, remove the above line from the
file or make it a comment like the following and then compile:

    {.$Define PortableOn}

or,

    //{$Define PortableOn}

### Building Projects

Delphi community edition doesn't come with command line compiler. In order to build projects:

- Run `build-ce.bat`
- Open `WholeProject.groupproj` in Delphi IDE and run `Build All` from the project group
- Built and renamed files will be under `build` directory

## Notable contributions

- [@JayedAhsan](https://github.com/JayedAhsan) (PR [#32](https://github.com/mugli/Avro-Keyboard/pull/32)) - 3rd party dependencies are no longer necessary to compile the source, can be compiled with the latest free Community Edition of Delphi, and perf improvements.

## License

Avro Keyboard is licensed under **MOZILLA PUBLIC LICENSE Version 2.0**. You should receive a copy of the license in LICENSE.txt file with both binaries and source. An online version of the license can be found at: [https://www.mozilla.org/en-US/MPL/2.0/](https://www.mozilla.org/en-US/MPL/2.0/ "https://www.mozilla.org/en-US/MPL/2.0/")
