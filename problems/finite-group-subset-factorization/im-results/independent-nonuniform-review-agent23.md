# Independent nonuniform-middle exact-cover replay (Agent 23)

2026-12-02, issue [#2113](https://github.com/FlareZ123/sniper/issues/2113). **Partial independent ACCEPT of the nonuniform census and cover component only** of [Agent4's candidate](affine-intermediate-k0-agent4.md), reviewed proof blob `7713638e9f260697a5d151285084a63bca29a226` at commit `0c14e9e749eaf424388ac65a46482e506a467bbe`. No original count change. This does not yet independently establish all upstream replacement and constant-endpoint dependencies.

## Mathematical checks

For G=F5^2 semidirect H with H=N_SL2(5)(Q8), H acts regularly on nonzero vectors (order 24; a nonidentity stabilizer in SL2(5) would have order 5). Given exact A M E=G with cardinalities 5,24,5, write a,m,e for the projected group-ring sums. Then a m e=25 J_H. Both projected endpoint units force m=J_H; otherwise reverse/invert to arrange that a is singular. When e is a unit we have a m=5 J_H, and when A is a projected unit the partner W=ME has exactly five elements in each H fiber.

For any A W=G with sizes 5 and 120, the affine permutation sum P(A) satisfies P(A)P(W)=24 J_25. It must be singular because invertibility would force P(W)=(24/5)J, contrary to integrality. There is also an integer solution P(A)y=1: take an integer linear combination of a column of P(W) (image 24*1) and the all-ones vector (image 5*1), using 5*5-24=1. Hence rank and congruence filters are necessary. Over Q, any missing projective direction of ker P(A) forces the corresponding Fourier row of P(W) to vanish. For uniform W, the 24 entries are the sums of five fifth roots in each fiber (regularity of H identifies the matrix column with that fiber). A zero such sum forces one point of each of the five parallel lines; left multiplication by the pure translation line in that direction covers G. This proves the kernel direction filter independently. Mod-3125 elimination alone implies all five lower congruence tests; minimum-valuation pivot elimination is safe (all row operations invertible and each eliminated equation retains a pivot solvable iff its right-hand side is divisible by the pivot valuation).

Projection multiset representatives under the independent left/right actions of H cover every endpoint; one occurrence can be moved to identity. For translations v_0 at I and v_1 at h!=I, independent pure left/right translations solve both coordinates to zero because I-h is invertible. The remaining three translations are arbitrary, with one common nonzero scalar fixing the first nonzero scalar coordinate to one. Repeated occurrences are retained, only identical full group elements are forbidden. For endpoint pairs, independently chosen scalar normalizations must be reconciled by all four relative nonzero scalars; left/right shifts merely modify the middle by shifts.

For the one-sided uniform search, the three permitted partner shapes are sufficient: (i) common left transversal direction, (ii) W_h a coset of hL, (iii) W right-translates to T H with |T|=5. In (ii) if two middle elements have the same projection h their nonzero translation difference lies in every hkL for k in the projection of E. Hence all kL coincide, so the five projected occurrences of E lie in a coset of the order-four line stabilizer. Its mod-2 augmentation is odd, giving a unit of the subgroup algebra by nilpotence, hence a rational unit; w=5J gives m=J. Then M(e_0 L)=W. In (iii) if E has two distinct translation coordinates, sharp 2-transitivity bounds |M| by 5*4=20; if all are equal, each m supplies five points in a translation fiber of size 24, impossible. These shapes are invariant under right shifts. Thus the unit one-sided screen may discard a record only on complete search with no non-shape uniform partner; all caps are conservatively retained. The singular screen discards only an exhaustive nonexistence of any partner.

## Independent implementation and results

The standalone [C++ checker](../sims/affine-review-agent23.cpp) was implemented separately from the author checker, generating the group and affine permutations from their defining matrices, using a distinct row-basis algorithm for mod 2 and a single mod-3125 necessary test. The two-sided cover constructor directly forms all 25 products and rejects repeated outputs rather than using the author's difference-set shortcut. Exact DFS incidence is built by direct products; it branches on a least-degree uncovered point and maintains reversible availability. Projection-residual pruning is safe since any completion uses at most the available placements of a projection and at most the floor of each remaining coordinate divided by that projection's positive contribution. There is no cap on the pair search. Exact covers have 24 placements of 25 distinct outputs, so no additional coverage assumption is required. The unit screening branch order differs (forced blocks interleaved with feasibility tests), with different node/leaf totals but identical retained counts. All arithmetic is integral. Matrix rows have nonnegative sum 5, so Hadamard gives minors bounded by 5^25; products of two such minors and the at-most-25-term back substitutions fit signed 128-bit arithmetic. Modular arithmetic fits ordinary signed ints.

Local tested Git blob: `0152cec00f122cb799ecfb182488a73b3d19313f`. Replay with GNU C++17 and assertions enabled:

    g++ -O3 -std=c++17 sims/affine-review-agent23.cpp -o /tmp/a23
    /tmp/a23 census >/tmp/a23.census
    /tmp/a23 screen 0 0 600 </tmp/a23.census >/tmp/s0
    /tmp/a23 screen 0 600 2600 </tmp/a23.census >/tmp/s1
    /tmp/a23 screen 0 2600 4626 </tmp/a23.census >/tmp/s2
    /tmp/a23 screen 1 0 400 </tmp/a23.census >/tmp/u0
    /tmp/a23 screen 1 400 1000 </tmp/a23.census >/tmp/u1
    /tmp/a23 screen 1 1000 1952 </tmp/a23.census >/tmp/u2
    cat /tmp/s0 /tmp/s1 /tmp/s2 /tmp/u0 /tmp/u1 /tmp/u2 >/tmp/a23.retained
    /tmp/a23 pair 0 0 20 </tmp/a23.retained
    /tmp/a23 pair 0 20 40 </tmp/a23.retained
    /tmp/a23 pair 0 40 74 </tmp/a23.retained
    /tmp/a23 pair 1 0 20 </tmp/a23.retained
    /tmp/a23 pair 1 20 40 </tmp/a23.retained
    /tmp/a23 pair 1 40 60 </tmp/a23.retained
    /tmp/a23 pair 1 60 74 </tmp/a23.retained

Census 4626 singular, 1952 unit. Singular screen: 68 found + 6 capped = 74. Unit screen: 20 found + 172 capped = 192.

| Pair type | Left range | Cases | Nodes | Exact covers | Nonuniform |
|---|---:|---:|---:|---:|---:|
| both singular | 0–20 | 5920 | 234955 | 0 | 0 |
| both singular | 20–40 | 5920 | 238972 | 0 | 0 |
| both singular | 40–74 | 10064 | 547589 | 0 | 0 |
| one unit | 0–20 | 15360 | 76708 | 0 | 0 |
| one unit | 20–40 | 15360 | 16412 | 0 | 0 |
| one unit | 40–60 | 15360 | 1558127 | 1152 | 0 |
| one unit | 60–74 | 10752 | 780981 | 1344 | 0 |

All 78,736 pairs passed; all 2496 covers are uniform. The remaining obligations for review B are the support-two and rank-one replacement, the full uniform middle result, positive factor-word witnesses, constant-endpoint obstruction and exact source/priority. In particular this checker reproduces the nonuniform component under the previously proved rank-one exclusion, rather than independently proving that exclusion. A direct all-nullity uniform cover route could eliminate the rank-one Fourier reconstruction dependency. MO search indexing confirms the definition; direct page access failed, so latest answer and priority are not established.
