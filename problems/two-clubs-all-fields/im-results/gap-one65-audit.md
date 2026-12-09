# Gap-one exact computation and kernel audit (A65, 2026-12-07)

## Exact C++ census
Source check_gap_one65.cpp blob d439e5bbced712d0557e50ddccc92aff506eeca1, compiled g++ -std=c++17 -O3. Runs ./check_gap_one65 7, 8, 9, 10. Normalized V counts 651,2667,10795,43435; V scalar orbits 93,381,1543,6205. T normalized 1395,11811,97155 and the full m10 enumeration; T orbits 93,791,6477 and full m10 orbits. All compatible T orbits checked when no witness. Results high/low 93/0,381/0,1255/288,1980/4225. Ratio-compatible pair counts examined 463,3396,53449,658038. First low m9 representative (1,2,8). Exact output witness dimension histograms: m7 dim6=5,dim7=88; m8 dim6=7,dim7=352,dim8=22; m9 dim6=4,dim7=997,dim8=254; m10 dim5=5,dim6=12,dim7=1414,dim8=549. The histogram records the first found witness, not minimum product dimension.

## Lean degree seven
Lean 4.36.0-rc2 ordinary kernel decide, exact source NearSquare65.lean blob 2bdf703525d940c3862ac08d482fcd16adc6f62e. Exit code 0. Output:
    'NearSquare65.fieldCertificate' depends on axioms: [propext]
    'NearSquare65.allPairs' depends on axioms: [propext]
    'NearSquare65.allGood' depends on axioms: [propext]
All 651 normalized V checked, every A+B rank>=2. No native_decide or sorry.

## Lean degree nine
Initial intersection-list certificate was killed under local memory constraints (exit 137). Resource-optimized rank-of-eight-vectors certificate GapOneCounter65.lean blob ddd7bc9fd70ddd5e4bed69869125c56d3f904817 now running. No PASS claimed at this checkpoint. The exact C++ census and independent normalized T enumeration (2667 candidates, 81 compatible) already establish the finite counterexample computationally; the optimization does not change mathematical criterion. Full finite-field/rank-metric bridge remains analytic.
