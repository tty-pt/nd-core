## [1.1.3] - 2026-12-02

### Changed
- Updated README for 9/9 platforms, backfilled v1.1.1 in CHANGELOG, and published updated software docs.

## [1.1.2] - 2026-12-02

### Changed
- **Standalone CI Verification (`.github/workflows/ci.yml`)**:
  - Set `test_command: "true"` for standalone module packaging builds (runtime integration assertions run in `axil-nd`).

## [1.1.1] - 2026-12-02

### Added
- **Cross-Platform 9/9 Packaging (`Makefile`, `.github/workflows/ci.yml`)**:
  - Added Windows MinGW64 link flags (`-lstele`, `-Wl,--export-all-symbols`) and enabled Arch Linux (`pacman`), Windows (`winget` + Scoop), Android (`android-lib`), and iOS (`ios-lib` + SwiftPM XCFramework) packaging alongside `deb`, `apk`, `rpm`, `brew`, and `openbsd`.

## [1.1.0] - 2026-12-02

### Added
- **Art Variant Decorator Chain (`include/nd/core-types.h`, `include/nd/core.h`, `src/libnd-core.c`, `Makefile`)**: Added `core_art_fn`, `core_art_decorate()`, and `core_art_resolve()` allowing tenant modules to register deterministic art-variant resolvers alongside `core_icon_decorate()`, and installed `<nd/core-types.h>` alongside `<nd/core.h>`.

### Changed
- **Portable `libstele/mk` Build Modernization (`Makefile`, `Doxyfile`, `.github/workflows/ci.yml`)**: Migrated to `include ttypt/include.mk` via Make search paths, dropped legacy `../mk` fallback, adopted `CFLAGS-LIB`/`CFLAGS-BIN` in `objects-set.mk`, updated `Doxyfile` `@INCLUDE` to `../libstele/mk/Doxyfile`, and added explicit `libstele` packaging dependencies in CI (`faed80d`, `8b50002`, `d73ef55`, `ece6324`, `d9cb539`).
- Refactored stllog logging comments, removed add-prefix paths, and cleaned dependencies.

## [1.0.3]

- **Two-Header Architecture (`<nd/core-types.h>`)**:
  - Extracted `<nd/core-types.h>` defining shared core object types and bitmasks.
  - Removed `CORE_IMPL` preprocessor guards.
- **Documentation**:
  - Standardized README with man-src, art, and modder guide.

## [1.0.2]

- **macOS: link with `-undefined dynamic_lookup`.** macOS `ld` rejects
  undefined symbols in a shared library, but `WARN` needs `stllog` — an
  engine-provided function pointer resolved at `dlopen` time (Linux allows
  this by default). `-undefined dynamic_lookup` is the Darwin equivalent, set
  as `LDFLAGS-libnd-core-Darwin` so no other platform is affected.
- **The public header is now `<nd/core.h>`.** `include/ttypt/nd-core.h` moved
  to `include/nd/core.h`, so it installs beside the other `nd/` headers the
  modules already include (`<nd/attr.h>`, `<nd/drink.h>`, …) instead of in a
  `ttypt/` directory nothing reaches by default; `libnd-core.c` and every
  README example follow (`#include <nd/core.h>`).
- **Packaging brought in line with the other nd modules**: the Makefile takes
  mk's `FOLDER := nd` layout, the explicit `SONAME-libnd-core` and the
  `-lstele` link dependency are dropped (`LDLIBS := -lxylem`), and the axil-nd
  sibling `-I` stays a dev-build convenience.

## [1.0.0]

- **nd-core is now an installable library rather than a build artifact of the
  engine.** It builds and installs one file, `lib/libnd-core.so`, plus the public
  header as `include/ttypt/nd-core.h`, following the same layout as `axil-tty`
  and `axil-auth`. Previously `make` produced a `core.so` named by the engine's
  `mods.load` and installed nothing. There is no `lib/nd-core.so` symlink: the
  engine's `mods.load` names this module `libnd-core`, and a symlink would in any
  case have been dropped from the OpenBSD package, whose packing list is built
  from `find usr -type f`.

- **The link line is libxylem alone.** `LDLIBS := -lxylem`; the engine is not
  linked. nd-core only *provides* `on_icon`, and libxylem keys a module by
  (resolved path, region id), so an `xy_load("libaxil-nd")` from inside a module
  is a different key and would re-run the engine's `xy_install` in a child
  region. `NEEDED` is `libxylem.so` and `libc.so.6`, matching `axil-tty`.

- **`core.h` moved to `include/ttypt/nd-core.h`** and is now included as
  `<ttypt/nd-core.h>`. `mk/portable.mk` puts `$(pwd)/include` ahead of
  `$(PREFIX)/include`, so one spelling resolves to this checkout in a dev build
  and to the installed header otherwise.

- **The game's service API is included as `<nd/xy.h>`**, from the engine's
  `$(PREFIX)/include/nd/` — the same include root as `<ttypt/xy.h>`, so this
  library needs no private `-I` for the game headers at all, against either an
  installed engine or a checkout beside it.

- **Dropped the `nd-mod.mk` dependency.** nd-core resolves the game's headers
  itself, the way every other house library does. `nd-mod.mk` is the SIC-era
  engine module build contract and goes away with SIC; it is still installed by
  the engine for the remaining module repos and is deleted separately.

- **`mods.load` names the stem, not a path.** The line is now `nd-core` instead
  of `../axil-nd-core/core`. A bare name with no in-tree module resolves to an
  installed library by soname, which is what makes "installable" true. As before,
  the stem carries no `.so` — `xy_load()` appends the suffix itself.
