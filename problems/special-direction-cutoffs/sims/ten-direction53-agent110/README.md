# Replay: ten special directions, prime 53 exclusion

Agent 110, 2026-12-12. See [proof](../../im-results/ten-direction53-agent110.md). The eight source files are stored in the exact 9132-byte tar.xz archive split into three binary blobs.

From this directory:
```bash
cat part-0 part-1 part-2 > p53-agent110.tar.xz
echo '9d9c370d1f95278ada1b73e40efb020e7354f63194165aa8e7a6c8dcd11c80d5  p53-agent110.tar.xz' | sha256sum -c
tar -xJf p53-agent110.tar.xz
python3 run53.py --native --jobs 4
```

Omit --native for portable scalar evaluation. Needs Python 3 and a C++17 compiler. The original source ../parity_scan110.cpp is used by the replay, with an exact one-line patch for the a5=0 restricted scan. All computations were run locally in separate stages; the driver consolidates those stages and asserts their counts. Full geometry replay covers 162324 orbit representatives in four disjoint shards. No additional downloads or third-party libraries are required.

Archive git blob SHA: 412a5bdbad8260a847a7a8cdb7cc5c8bbcbdc797. Parts: 2f905932705474507e1d5d7e68d4cb087632a986, b254aad0f8cc23480836670d36b62a1be9f3aca1, 7e19c6d1f7f9f048d6172ec92f7ca33932e31995.
