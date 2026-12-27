# docx-xpc-lib

Docx XProc 3.0 Library for DOCX file(s) info and processing.

The library uses [meta-xpc-lib](https://github.com/daliboris/meta-xpc-lib) as a submodule in `src/includes`; clone and update with submodules:

```
git clone --recurse-submodules <url>
git submodule update --init --recursive
```

After a change of the `p:xslt` steps in `dxd:clean-runs` run `src/run/transform-chains.xpl` (with `check=true` it only checks the generated `_docx-chains.xpl`).
