## Mattermost Autotranslation Plugin (Beta)

[![Build Status](https://img.shields.io/circleci/project/github/mattermost/mattermost-plugin-autotranslate/master)](https://circleci.com/gh/mattermost/mattermost-plugin-autotranslate)
[![Code Coverage](https://img.shields.io/codecov/c/github/mattermost/mattermost-plugin-autotranslate/master)](https://codecov.io/gh/mattermost/mattermost-plugin-autotranslate)
[![Release](https://img.shields.io/github/v/release/mattermost/mattermost-plugin-autotranslate)](https://github.com/mattermost/mattermost-plugin-autotranslate/releases/latest)
[![HW](https://img.shields.io/github/issues/mattermost/mattermost-plugin-autotranslate/Up%20For%20Grabs?color=dark%20green&label=Help%20Wanted)](https://github.com/mattermost/mattermost-plugin-autotranslate/issues?q=is%3Aissue+is%3Aopen+sort%3Aupdated-desc+label%3A%22Up+For+Grabs%22+label%3A%22Help+Wanted%22)

**Maintainer:** [@saturninoabril](https://github.com/saturninoabril)

### Autotranslation plugin for Mattermost.

Message autotranslation is powered by Amazon Translate which is a text translation service that uses advanced machine learning technologies to provide high-quality translation on demand. Amazon Translate can translate text between the languages listed in its [website](https://docs.aws.amazon.com/translate/latest/dg/what-is.html).

### Features

#### 🚀 Automatic Translation (NEW!)
* __Automatic message translation__ - Once enabled, all incoming messages are automatically translated without manual action
* __Ephemeral posts__ - Translations appear only to the user who enabled auto-translation
* __Intelligent filtering__ - Skips your own messages, system messages, and bot messages
* __Per-user configuration__ - Each user can set their own target language

#### Manual Translation (Legacy)
* __Translate__ option available at dropdown menu of each regular post

#### Configuration
* __Slash commands__ to change user settings using `/autotranslate` slash command
    * __Check user info__ by issuing `/autotranslate info` to see current user setting
    * __Turn on/off__ automatic translation by issuing `/autotranslate [on|off]`
    * __Change source language__ translation by initiating `/autotranslate source [language code]`
    * __Change target language__ translation by initiating `/autotranslate target [language code]`
* __Supported Languages and its codes__ can be found at [Amazon Translate website](https://docs.aws.amazon.com/translate/latest/dg/what-is.html).

### Quick Start

Enable automatic translation in 2 simple steps:

```bash
/autotranslate on
/autotranslate target de    # Replace 'de' with your desired language code
```

That's it! All incoming messages will now be automatically translated. 

### Installation

__Requires Mattermost 5.22 or higher__

1. Install the plugin
    1. Download the latest version of the plugin from the GitHub releases page
    2. In Mattermost, go to the System Console -> Plugins -> Management
    3. Upload the plugin
2. Spin up Amazon Translate https://aws.amazon.com/translate/
3. In Mattermost, go to System Console -> Plugins -> Autotranslate
        * Fill in the AWS Access Key ID, Secret Access Key and Region
4. Enable the plugin
    * Go to System Console -> Plugins -> Management and click "Enable" underneath the Autotranslate plugin
5. Test it out
    * In Mattermost, run the slash command `/autotranslate on` and see if `Translate` option becomes available at dropdown menu of a post.

## Building

### Quick Build

Use the provided build script for an easy build process:

```bash
./build-plugin.sh
```

### Manual Build

This plugin contains both a server and web app portion.

```bash
# Build plugin distribution
make dist

# Check code style
make check-style

# Run tests
make test

# Deploy to local server
make localdeploy
```

For detailed build and deployment instructions, see [BUILD.md](BUILD.md).
