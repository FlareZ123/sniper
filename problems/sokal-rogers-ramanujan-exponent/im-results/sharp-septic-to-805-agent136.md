# Sharp septic threshold through q=161/200

Author-level all-degree theorem extending the previous proof through 787/1000. On 787/1000≤q≤161/200 the sharp threshold is α_*(q)=b_7(r)-2, r=((1-q)/(1+q))², b_7 the simple root specified in the quintic/septic switch proof. Every other positive-degree coefficient is strictly positive at the threshold; the threshold increases strictly. Together with the earlier theorems and reciprocal-q symmetry this establishes the author-level all-degree sharp threshold for -1<q≤161/200 and q≥200/161.

## Exact geometry

The boundary-only proof and local collision comparison from sharp-quintic-to-seven-tenths-agent136.md and sharp-quintic-septic-to-787-agent136.md are unchanged, except for widening the dyadic precision to S=2^56 and the interval endpoint type to signed 128-bit integers, with signed 256-bit intermediate arithmetic. The checked addition/subtraction and multiplication fast paths are equivalent to exact outward-rounded interval arithmetic; multiplication of two signed 128-bit endpoints fits the wide intermediate. Floating approximations are merely proposals. The generator reconstructs the exact source files used below byte for byte from the tracked base sources. It requires a C++17 compiler and Boost multiprecision headers.

Closed coverage, exact integer endpoints divided by S=72057594037927936:

| Group | q interval | left endpoint numerator | right endpoint numerator | slabs | nodes | leaves |
|---|---|---:|---:|---:|---:|---:|
| 4 | .787–.789 | 56709326507849285 | 56853441695925142 | 8 | 3382 | 1711 |
| 5 | .789–.790 | 56853441695925141 | 56925499289963070 | 4 | 1714 | 867 |
| 5 | .790–.791 | 56925499289963069 | 56997556884000998 | 4 | 1730 | 875 |
| 5 | .791–.795 | 56997556884000997 | 57285787260152710 | 16 | 7096 | 3588 |
| 5 | .795–.800 | 57285787260152709 | 57646075230342349 | 20 | 9278 | 4689 |
| 5 | .800–.805 | 57646075230342348 | 58006363200531989 | 20 | 9782 | 4941 |

All 72 slabs passed every predicate, including zero winding, anchor comparisons, and positive real and imaginary upper lip. Exact aggregate bounds (same denominator S):

| Group | upper ρ | upper root norm | min lip Re | min lip Im | min mass Re | min mass Im | max mass norm |
|---|---:|---:|---:|---:|---:|---:|---:|
| 4 | 32422338332827197 | 389977337226902818 | 104040590294231559 | 585911519920762 | 209990784098770513 | 14948032930248075 | 246659169044662600 |
| 5 | 32682409772240723 | 420433634048655138 | 104386561394917732 | 589231185493639 | 227657352853998643 | 17648754387540065 | 265605612488826513 |

Group 4 retains R=1/2, U=13/2, L=.452, H=.457. Group 5 uses R=1/2, U=7, L=.456, H=.460. Both have ρ<L, positive-quadrant upper lip, and Re u>1, Im u>1/5, |u|<4 on the mass segment. Group 5 uses J=38, tail bound 10^-11 for F and F_u, first omitted j=39; exact arithmetic in RRBoundaryWide136.lean checks these with q_max=.81, Rtail=.501, c39<10^166. These are valid on the entire group 5 band, including .789–.790; the configuration's Qlo=790 is only a nominal driver value and is not an assumption of the checker. Group 4's original larger run stopped when its mass segment no longer certified all its last slabs; only its fully completed .787–.789 prefix is used. The changed group 5 segment removes this obstruction.

## Tail and finite degrees

At the septic root p=2-b_7 lies in [1,3/2], so the positive-quadrant upper cut and sin(pθ)≥min(sin θ,1/2) give nonnegative cut mass and on the designated segment sin(pθ)≥1/20. As before |W^p|≥(L/4)^2 on the segment, the outer |W^p|<2 follows from |u|>8/25 and (R/(8/25))^3<4. The four equal subinterval lower bound
```
sum_{j=1}^4 ((H-L)/4)*(L/4)^2*(1/20)/(4H)
       *(R/(L+j*(H-L)/4))^n > 2
```
is checked exactly at n=148 in group 4, and n=163 in group 5 (new Lean scalar file). Since R>H each summand increases with n. The Cauchy slit argument gives strict positivity in every degree n≥163 uniformly on the combined band. The completed exact septic finite run through degree 170 covers all remaining degrees (the r interval [.0048,.0146] includes this band); degree 5 is strictly positive and degree 7 is zero by the already proved unique crossing. Necessity and closure above the threshold are as in the previous theorem.

## Replay

From repository root, D=problems/sokal-rogers-ramanujan-exponent:
```sh
python "$D/sims/rr_boundary_wide_build136.py" "$D/sims" /tmp/rrb56
export RR_BOUNDARY_BITS=56 RR_BOUNDARY_EXE=/tmp/rrb56/check OPENBLAS_NUM_THREADS=1
python /tmp/rrb56/driver.py 4 787 789 1
python /tmp/rrb56/quarter_driver.py 5 789 790 250
python /tmp/rrb56/driver.py 5 790 791 1
python /tmp/rrb56/quarter_driver.py 5 791 795 250
python /tmp/rrb56/quarter_driver.py 5 795 800 250
python /tmp/rrb56/quarter_driver.py 5 800 805 250
lean "$D/formal/RRBoundaryWide136.lean"
```
Local Lean scalar check completed with exponentiation-threshold warnings but no errors. The exact source generator was checked to reproduce the five source/driver files byte-for-byte; the exact interval verifier, not the floating proposals, decides acceptance. Completed local JSON log hashes in the order of the above geometry table:
- 591b183b30500a0603ff4cde11090e8b15fdecf20f4ebf09d85fb5c6158ed938
- 165aaaa985c38b9f27ad322f899ec3915c9f712876b0ea3a19f3669ac6e853c0
- 662540a41ec058e1ee9b5055bc4854be0d2ded7b51e31b82e05a435efe058652
- d9f1b6f6ef06204ec2ea5a884caa1ad02ed45ed5870bd7d78e9bdff7df2b19c8
- 0ab9cde0d2ad435d0f5f5f608822cc809b7eb16c887a3bda6fdba4c7fda36bfa
- 52462a63c5459aef79471a69ee29b52d52d4f8e63041a36ecf2c0c777ccc75d6

The first and third hashes refer to completed prefixes of longer requested runs. Floating proposal generation can vary across platforms; the integer checks must pass. No all-degree claim beyond .805 in this note, and no new original-problem count. Independent review pending.
