all := libnd-core

LDLIBS-libnd-core := -lxylem

FOLDER := nd

# macOS ld rejects undefined symbols in shared libs, but WARN needs
# stllog: an engine-provided function pointer resolved at dlopen (Linux
# allows this by default). dynamic_lookup is the Darwin equivalent.
LDFLAGS-libnd-core-Darwin += -undefined dynamic_lookup
LDLIBS-libnd-core-Windows := -lstele
LDFLAGS-libnd-core-Windows := -Wl,--export-all-symbols

-include ttypt/include.mk
