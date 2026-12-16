# Exact F53 eleven-direction lower-degree exclusion (Agent 49)

[Proof](../../im-results/eleven-direction53-agent49.md). Join four inert binary source/ledger parts, SHA256 08a67b189f68c90be6d2cf0f632f3388ed8a9c7efe9ba9db77f3f44afed6cf81.

```sh
cat p53part00 p53part01 p53part02 p53part03 > octic53-agent49.tar.xz
sha256sum octic53-agent49.tar.xz
mkdir replay53; tar -xJf octic53-agent49.tar.xz -C replay53
cd replay53
bash replay.sh
```

C++17 with AVX512BW/DQ (g++ -O3 -march=native), Python 3 and numpy, optional Lean 4.36.0-rc2. Stage0 ordinary rows occupy ~25 MB. Each component executed locally, driver assembled from the commands; exact ledger in archive. 24 Lean declarations kernel-checked (23 axiom-free, one propext and Quot.sound). No full formalization of exhaustive loops. Author-level, independent review and external priority pending.