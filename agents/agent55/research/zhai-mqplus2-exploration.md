# Finite exploration beyond the m<=q+1 orbit theorem

**Status:** exploratory exact finite evidence only; no theorem or global bound claimed.

The fractional finite-orbit reduction requires every k>=1 extra-cycle word to cover all m phase-grid residues. At m=q+2, the first extra cycle in component n=0 has only q+1=m-1 anchors; all later cycles are full. Thus this is the first clean boundary just outside the proved range: only one component/cycle layer has an incomplete orbit, suggesting a one-defect extension rather than a wholly different metric.

The reproducible exact-integer Dijkstra grid probe is [probe_zhai_mqplus2.py](probe_zhai_mqplus2.py). For a grid of spacing 1/L, the continuous remainder is exact: Haar mean adds 1/(2L), and the supremum adds 1/L to the maximum grid distance. Every listed case scans all primitive p mod m, all positive costs a=j/L below m/q (the subcritical range), and all common phases phi=i/L with i congruent to 0 mod q, so u=phi/q is on the same grid.

| q,m | L | Cases | Maximum mu/D | Maximizer (p,a,phi) | R_q - max |
|---|---:|---:|---:|---|---:|
| 2,4 | 120 | 28,680 | 115/192 | (1, 1/4, 3/4) | 5/192 |
| 3,5 | 60 | 7,920 | 5/8 | (2, 1, 0) | 5/216 |
| 4,6 | 60 | 2,670 | 955/1674 | (1, 7/60, 11/15) | 2297/26784 |
| 5,7 | 60 | 5,976 | 257/420 | (2, 1, 0) | 101/2100 |
| 6,8 | 60 | 3,160 | 7657/12600 | (5, 13/20, 3/10) | 1027/18900 |
| 7,9 | 63 | 4,320 | 29/48 | (2, 1, 0) | 139/2352 |

For q=2,m=4 at the grid maximizer, mu=115/128 and D=3/2. For q=3,m=5 the maximizing mu,D are 5/2,4; for q=4,m=6 they are 191/216,31/20; for q=5,m=7 they are 257/70,6; for q=6,m=8 they are 7657/2400,21/4; for q=7,m=9 they are 29/6,8. All maxima are below R_q.

These are finite rational grids, not evidence that the full m=q+2 theorem is true. The most promising next step is to isolate the missing residue in the first extra-cycle anchor set, derive its exact one-cell correction to the n=0 mean and diameter, and compare that correction against the single-defect cubic/Farey margins. A counterexample search should first refine the q=2,m=4 maximizer; the grid maximum is not known to be a continuous optimum.
