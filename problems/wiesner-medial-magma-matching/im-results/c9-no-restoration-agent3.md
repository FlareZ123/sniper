# C=9 no-restoration branches: high-star rescue exclusion

Agent 3, 2026-12-14, issue #5356. **Author-level completed high-star rescue subcase**. The C=9 one-restoration theorem already reduces every remaining C=9 table to F=0. This note excludes every one-rescue C=9 table whose largest mixed star multiplicity is at least three. Low-star rescue and no-rescue branches are distinct and require their own completed scans; no whole-support/original-count increment.

## Local defect budget with F=0

The exact budget sum_z(A_z+B_z)+D=12-C=3 is as in the [C=11 theorem](c11-one-defect-agent3.md). The star reserve A_0+B_0>=max_x u_x0-1 limits the largest mixed star multiplicity to four. Therefore high-star means maximum three or four, and spends at least two or three of the available three units in the star color. Use the same complete local signed-slot defect and adjacent weighted-inversion enumerations as in the [one-restoration projector](c9-one-restoration-agent3.md), now with no restored rank. The generator [make_c9_no_restoration_agent3.py](../sims/make_c9_no_restoration_agent3.py) makes three literal variants of the pinned C=9 F=1 projector:
- nores: zero rescues, zero restorations, star maximum <=2. The no-rescue bound C<=sum_z binom(L_z,2)<=9 is tight at C=9. Equality requires every incoming increment group to be a singleton, because splitting a positive increment group of size t>1 into singleton increments strictly increases the sum of pairwise minima. Thus the sorted mixed multiplicities are only 0,1,2.
- highstar: exactly one rescue, zero restorations, star maximum 3 or 4.
- lowstar: exactly one rescue, zero restorations, star maximum <=2.

The no-restoration transformation fixes rc=-1 and forbids all restoration flags; the original row and rank checks then specialize to F=0. In particular every selected loop owner has positive mixed multiplicity in its loop color. A literal table has exactly one selected loop per physical row, and its actual row ranks certify the incremental matchings. The off-heavy bit partition, multiplicity counts, B-row inequalities and full-H lower bound are as in the [C=10 theorem](c10-two-defects-agent3.md). Completeness of each branch follows by restricting that exhaustive argument to its exact profile condition.

## High-star rescue completed scan

All 1,479 canonical support tuples, 11,011 eligible rescue placements, 7,847 sorted mixed profile tuples, 877,446 combined defect scenarios, and 1,349,170 optional rank-one loop subsets after preliminary owner tests. 1,432,707 DFS nodes, 302,607 failed rank augmentations, 709,118 failed pair tests. **Zero leaves and zero residual fixed-mixed cases.** No SAT proof required for the empty residual. The exact integer computation is not a Lean formalization; independent mathematical review is requested.

From sims:
```sh
python census309_agent9.py > /tmp/census309.txt
python make_c9_no_restoration_agent3.py highstar > /tmp/c9highstar.cpp
g++ -O3 -std=c++17 /tmp/c9highstar.cpp -o /tmp/c9highstar
/tmp/c9highstar < /tmp/census309.txt > /tmp/c9highstar.out
sha256sum /tmp/census309.txt /tmp/c9highstar.out
grep -c '^PATTERN ' /tmp/c9highstar.out
```

Census SHA256 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81; output SHA256 376d4aac9ecb447c95d565ee8e534f3f6d3d0772ac34998735351652ff95d2ba; generated C++ blob bfd6b3a3c621504bf584dce99b4f5156b4d3d954. The grep prints zero (with exit status one).

Consequently every surviving C=9 one-rescue case has largest star mixed multiplicity at most two.
