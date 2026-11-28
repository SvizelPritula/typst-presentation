# Presentation about Typst

This repository contains the notes, code snippets and server used for the lecture about [Typst](https://typst.app/)
at [Smršť 2025](https://ksp.mff.cuni.cz/akce/smrst/2025/).

Not all notes are finished, some code snippets are missing, malformed or in the wrong order.

## Setup

To run the app, use:

```py
sanic server:app --host 0.0.0.0
```

If you want to change the slide using a keyboard shortcut,
use the OS settings to configure a custom shortcut that runs: 

```sh
curl -X POST http://localhost:8000/api/next
```

## Licensing

The `template/stops.json` file has been provided by ROPID
as part of their [opendata platform](https://pid.cz/en/opendata/)
under the [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) license.

The `template/typst.svg` file contains the logo of the Typst language.
Its usage is restricted by the [Typst brand guidelines](https://typst.app/legal/brand/).
