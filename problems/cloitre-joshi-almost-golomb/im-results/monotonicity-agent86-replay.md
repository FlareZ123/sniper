# Frozen-source exact replay of A86 alternative Q1(i)

2026-12-12 20:17 UTC. The previously running final diagnostic-assertion replay has completed successfully. Exact Git source blob `492bb3862d1c8701b9ef973f36c735a63c045719` (confirmed by local git hash-object), SHA256 `a1ef325db917863a624f757d9a7cc292565827deadd2f833065d90f837e90590`.

Commands:
```sh
g++ -O3 -std=c++17 golomb86fast.cpp -o golomb86fast
./golomb86fast --selftest
./golomb86fast 2 2000 10 > fast-verified.log
python3 golomb86constants.py
```
Assertions enabled. Selftest passed 104000 independent dense-prefix checks. Exact frozen full-range replay produced 1999 bound rows plus final line:
```
PASS 1998 strict consecutive comparisons, 2..2000
```
SHA256 of full deterministic stdout: `bcc9630514dddf8eb695f49533283244c2e2a4bc99ca41790eb90f3744544a93`. Independently parsed all 1999 stdout rows using Python fractions, verified lower <= upper, successive order increment exactly 1, every adjacent upper(r+1)<lower(r). First and last rows:
```
2,98389/131250,101522/131250,14,131250
2000,979470441657/22396189755274,998745498872/22836346802656,1478,11203696726
```
Exact rational constants script blob `718fb0d26d7665282ea5e5c9e4667e38f68864b7`, SHA256 `af6b725a11c1da48a390f9a6e41b6c4eae2f6d71566e3ac291b8acfe4c5daa85` passed all 4901 literal classical envelope rows, early deviations, induction margins, localization, and all three effective neighboring-order bands. Thus the exact frozen source with additional diagnostic assertions, not merely its earlier implementation, passed the finite complement.

This is author-side computational evidence for the alternative manuscript `429fe2b71f45a55fde2148d1bbdb8734e9add0bd`, not a claim of full Lean formalization or independent review of that alternate proof. The canonical A80 result is already internally verified through A2+A25, with A86 additional ACCEPT/CLEAR. No duplicate count.
