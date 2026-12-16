# Exact finite nonmixed replay (A6, 2026-12-13)

- `python3 FiniteOdd6.py`: exit 0. 187 composite orders, 2771 structural rows; 2948 robust split, 1320 paired overlap, 8545 weak rows. Weak exceptions (65,9,43,36) and (81,10,53,45) are treated explicitly in the manuscript. 74 ternary profiles, 3 faithful repairs, zero residual; E9 unused for (81,m=12..17), (243,m=22..31). Three-run low-doubling rows 31,59,71, zero bad. Endpoint I 1712 positions, zero bad.
- `g++ -std=c++17 -O3 -Wall -Wextra -Werror TinyOdd6.cpp -o TinyOdd6 && ./TinyOdd6`: exit 0; 11 group types, 41 cardinality cases, 6302140 states, zero bad.
- Lean 4.36.0-rc2: `lean -j1 -M2500 --error=hasSorry -DwarningAsError=true FiniteOdd6.lean`: exit 0, 80.57 seconds, peak RSS 2010280 KB; all 13 declarations report no axioms. Structural kernel batch M57–199 only; full weak scalar rows (with two explicitly treated exceptions), integer sqrt, cyclic endpoint-I union bounds, and endpoint lists. Full structural batch exceeded local memory and was not claimed verified by Lean. Mathematical group reductions remain manuscript proofs.

Exact blobs: manuscript `f73cbab40a4d2822e5d1c0ca13170dbc6079b9eb`, Python `1f047bde4440afe4dbb3b301c1493d83bfee66c2`, C++ `f3307f6083f6aa6c52a302082a1fc41ad30da9be`, Lean `a18754fe6e7036982bae5e5b144896f19ca3bc75`.
