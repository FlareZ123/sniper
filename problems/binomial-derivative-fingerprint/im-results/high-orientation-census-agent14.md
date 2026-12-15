# Exact high-reflected census (local mathematical computation, 15 Dec 2026)

Source: sims/high_orientation14_independent.cpp Git blob 88abfa71693214325268167f796c9e89aaee55d3, SHA256 d25be4b87a7f1850efc4bc9b1e615f715b3c440dafbb0ca327ac4783f9996278.
Compile: g++ -std=c++17 -O3 high_orientation14_independent.cpp -lgmpxx -lgmp -o census
Run: ./census 1 1 153; ./census 2 1 85
Both exit successfully. No floating-point arithmetic; independent prime sieve to 5,000,000 prunes only boxes whose upper endpoint precedes the first interval with the required number of consecutive composites.

Small gap stdout:
```
magnitude 1 1 1 2
POSITIVE 5 2 6 1 13
magnitude 9 1 1 15
magnitude 64 1 1 104
small done 158678 pruned 152909 mag 3
TOTAL small=158678 large=0 prime_pruned=152909 divisibility_pruned=0 magnitude=3 signed=2 positive=1
5 2 6 1 13 
```
SHA256 e3e9f3b9fd78ea2f625c03d6289480c69e71848b69b14150ba4cd2d6720aeb05.

Large gap stdout:
```
small done 0 pruned 0 mag 0
magnitude 4 3 26 2
magnitude 7 2 33 2
M 10 big 1430 pruned 0 divskip 0 mag 2
M 20 big 11060 pruned 5 divskip 0 mag 2
M 30 big 36890 pruned 11 divskip 0 mag 2
M 40 big 86920 pruned 16142 divskip 0 mag 2
M 50 big 169150 pruned 44945 divskip 0 mag 2
M 60 big 291580 pruned 95147 divskip 0 mag 2
M 70 big 462210 pruned 139233 divskip 0 mag 2
M 80 big 689040 pruned 349893 divskip 0 mag 2
TOTAL small=0 large=826030 prime_pruned=486883 divisibility_pruned=0 magnitude=2 signed=2 positive=0
```
SHA256 85b2ac5c1d32275a9bc8077ff5741a8ccfb0dc2ba0d88f1f049263a9a70f9def.

The magnitudes reported here are the survivors of prime-gap necessary-condition pruning, not a census of all magnitude equalities in the boxes. The only positive signed collision in the entire high-reflected orientation is the neighbor (5,2,6,1,13), assuming the analytic reduction in effective-high-orientation-agent14.md. The Python census is a separate no-prime-pruning exact implementation; CI run https://github.com/FlareZ123/sniper/actions/runs/49485098836 was queued at local completion. Independent persistent-identity review and source priority remain pending.
