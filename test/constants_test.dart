/// FilePod - tests for the application constants.
///
/// Copyright (C) 2026, Software Innovation Institute, ANU.
///
/// Licensed under the GNU General Public License, Version 3 (the "License");
///
/// License: https://www.gnu.org/licenses/gpl-3.0.html
//
// This program is free software: you can redistribute it and/or modify it under
// the terms of the GNU General Public License as published by the Free Software
// Foundation, either version 3 of the License, or (at your option) any later
// version.
//
// This program is distributed in the hope that it will be useful, but WITHOUT
// ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
// FOR A PARTICULAR PURPOSE. See the GNU General Public License for more
// details.
//
// You should have received a copy of the GNU General Public License along with
// this program. If not, see <https://www.gnu.org/licenses/gpl-3.0.html>.
///
/// Authors: Graham Williams

library;

import 'package:flutter_test/flutter_test.dart';

import 'package:filepod/constants/app.dart';

void main() {
  test('App name is the part of the title before the dash', () {
    expect(appTitle.split(' - ')[0], 'FilePod');
  });

  test('Uploads are limited to Markdown and plain text', () {
    expect(filepodUploadConfig.allowedExtensions, ['md', 'txt']);
  });

  test('Invite Others links to the hosted app', () {
    expect(inviteOthersConfig.appUrl, appUrl);
    expect(inviteOthersConfig.applicationName, 'FilePod');
  });
}
