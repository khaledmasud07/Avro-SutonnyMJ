{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../ProjectDefines.inc}
unit u_VirtualFontInstall;

interface

uses
  SysUtils;

procedure InstallVirtualFont(FontFilePath: string);
procedure RemoveVirtualFont(FontFilePath: string);

implementation

const
  PrivateFontFlag = $10; // FR_PRIVATE
var
  LoadedFont: string;

function LoadPrivateFont(Path: PWideChar; Flags: Cardinal; Reserved: Pointer): Integer; stdcall;
  external 'gdi32.dll' name 'AddFontResourceExW';
function UnloadPrivateFont(Path: PWideChar; Flags: Cardinal; Reserved: Pointer): LongBool; stdcall;
  external 'gdi32.dll' name 'RemoveFontResourceExW';

procedure InstallVirtualFont(FontFilePath: string);
begin
  if (LoadedFont <> '') or not FileExists(FontFilePath) then Exit;
  if LoadPrivateFont(PWideChar(FontFilePath), PrivateFontFlag, nil) > 0 then
    LoadedFont := FontFilePath;
end;

procedure RemoveVirtualFont(FontFilePath: string);
begin
  if (LoadedFont = '') or not SameText(LoadedFont, FontFilePath) then Exit;
  if UnloadPrivateFont(PWideChar(LoadedFont), PrivateFontFlag, nil) then
    LoadedFont := '';
end;

end.
