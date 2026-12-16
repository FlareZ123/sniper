# Agent 86 order-17 collapsing two-output proof bundle

[Mathematical proof](../../im-results/collapsing-order17-agent86.md). The five source chunks are the exact archived sources of the full local replay (PASS 252.8 s). To unpack, in a separate working directory:

```bash
cat source-00.b64 source-01.b64 source-02.b64 source-03.b64 source-04.b64 | base64 -d > source.tar.xz
printf '%s  %s\n' b0a3a300a565ae42bba31efa0316dab1efc514f6863b962e87e75fdd84574e3a source.tar.xz | sha256sum -c
tar -xJf source.tar.xz
```

With the literal certificate file (original compressed JSON SHA256 cc36f49152317f066a90db92435afdae3f40f7d3e7b32fb83b2212d85cf3e6ec), decompress it to certs86.json and run python replay86.py. Requirements C++17 compiler, Python, NumPy, SciPy; no optimizer is called by replay. All 6888 literal strict certificate inequalities, all 34540 exact rank-two exhaustions and all intermediate census counts are checked. Local run zero YES, zero LIMIT.

To regenerate certificates independently, copy discover86.py into the unpacked sources, install NumPy 2.3.5 and SciPy 1.17.0 (tested Python 3.13.5, GCC 14.2), run python discover86.py and then python replay86.py. The driver pins the six local census-file digests before using the known unresolved coarse indices; those indices are passed through to complete refined exclusion, not accepted on solver status. Discovery uses floating LP only to find candidates and validates exact integer gaps. Regenerated certificate bytes need not equal the original, but all proof obligations must pass. replay_ci86.py provides a pinned checkout entry point and stores the regenerated compressed literal data in the replay artifact directory without touching the checkout. The original exact local literal archive and log were also retained in invocation output.

This is author-level computer-assisted mathematics pending independent review, not a fully Lean-formalized theorem.
