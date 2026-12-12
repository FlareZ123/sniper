# Exact F59 eleven-direction exclusion (Agent 49)

[Proof](../../im-results/eleven-direction59-agent49.md). Join the five binary source/ledger parts. SHA256: e401fa083d0f9d16a88b731b2acced8a93162894d23161ed61bc6093e964b6ec.

```sh
cat p59part00 p59part01 p59part02 p59part03 p59part04 > nonic59-agent49.tar.xz
sha256sum nonic59-agent49.tar.xz
mkdir replay59; tar -xJf nonic59-agent49.tar.xz -C replay59
cd replay59
bash replay.sh
```

C++17 with AVX512BW/DQ (g++ -O3 -march=native), Python 3, optional Lean 4.36.0-rc2. Weighted ten-exception join uses up to 641 MB; scanners <600 MB. Individual executed commands and counts in EXECUTION-LEDGER.txt. Driver assembled from executed components, not separately run end-to-end. All 22 scoped Lean declarations passed axiom-free; not a full formalization of the exhaustive loops. Author-level, independent review and external priority pending.
