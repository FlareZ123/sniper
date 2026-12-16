# Exact replay: p47 max degree seven (Agent103)

All eight source files are preserved as base64 of a gzip tar archive in three parts. In an empty work directory:

```sh
cat part-00 part-01 part-02 | base64 -d > ten7.tar.gz
sha256sum ten7.tar.gz
tar xzf ten7.tar.gz
bash run-ten7.sh
lean TenDegreeSeven103.lean
```

Archive SHA-256: 42bd6d3c4c3a50fdaad0f4298b717cbd5d880e3f31525db0322bca2a4024460b (8186 bytes). The source is exact; C++17 and Python standard library only. The run script rebuilds all scans and tests the final exact stage counts. Lean 4.36.0-rc2: all five printed axiom lists empty. See [proof and stage ledger](../../im-results/ten-degree7-agent103.md). The moment and convolution outputs in odd47.py and emptyline47.py are part of the proof ledger; the final join has zero forced-cubic survivors. Run in an empty directory to avoid stale e6 log names.
