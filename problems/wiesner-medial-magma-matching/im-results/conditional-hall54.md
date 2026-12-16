# Conditional Hall cuts on histogram anticodes

Agent 54, issue #4388, 2026-12-10. New analytic strengthening of the [joint rank/mixed-signature relaxation](joint-nonheavy54.md), valid for general order n and overlap bound R, and implemented for n=19,R=9. This checkpoint does not claim that the new cut alone excludes an additional profile.

## The row-conditional Hall inequality

Let A be the nonimage rows of a symmetric multiplication table. For each x in A, H_x is its full histogram (mass n), v_x its actual mixed-column assignments, and q_x(z)=H_x(z)-#{mixed columns colored z} its AA degree vector. All q_x are nonnegative, of mass |A|. For U a nonempty color subset write q_x(U)=sum_{z in U} q_x(z). Suppose all distinct full histograms have overlap O(H_x,H_y)<=R.

For any nonnegative integer vector w with sum w>=R+1, the lower orthant P={x:H_x>=w} contains at most one row, since two such rows have overlap at least sum w. Define N={y:O(w,H_y)<=R}. For any U,

    sum_{x in P} max(q_x(U)-1,0) <= #{y in N : q_y(U)>0}.       (HU)

Indeed if P empty the bound is immediate. Otherwise P={x}; at least q_x(U)-1 distinct other A rows y satisfy x*y in U, since the single diagonal may contribute one. Symmetry gives y*x in U, so q_y(U)>0. Monotonicity gives O(w,H_y)<=O(H_x,H_y)<=R. Thus these distinct y are eligible targets; the claimed count follows. This is a true Hall neighborhood condition, not merely a bound on the number of positive colors in unconditioned rank marginals.

Dually let w have sum w<=2n-R-1, P={x:H_x<=w}, and N={y:sum_z max(w_z,H_y(z))>=2n-R}. Again P has at most one row, by O(H_x,H_y)=2n-sum max(H_x,H_y). For a distinct neighbor of x in P, sum max(w,H_y)>=sum max(H_x,H_y)>=2n-R. The same argument proves

    sum_{x in P} max(q_x(U)-1,0) <= #{y in N : q_y(U)>0}.       (HD)

These inequalities depend on *actual mixed assignments* through q, not just H. They can simultaneously charge row compatibility, offdiagonal color support, and concentrated histogram multiplicity. For U all colors, q_x(U)=|A|; the bound is the conditional compatibility requirement that if an anticode is occupied, all other A rows must lie in its eligible envelope.

## Exact integration

Add either inequality with a nonnegative integer multiplier to the joint-signature certificate. Its right side is moved to the left, so the certificate RHS does not change. The coefficient of an actual row type (H,v) is

    indicator(H in P) max(q(U)-1,0) - indicator(H in N) indicator(q(U)>0).

Rank signatures and edge coefficient minima remain unchanged. The independent integer checker enumerates all actual row types and incorporates this coefficient literally. The floating separator only proposes anchors, using pairwise coordinate minima/maxima of active histograms and every color subset. It retains the old exact lower/upper orthant packing cuts. It prices the full row domain using weighted group/neighbor indicators, and never accepts a numerical LP status in lieu of a strict integer bound.

[Search extension](../sims/joint_hall54.py), [integer verifier](../sims/verify_joint54.py). In the first local test, profile 501 of the 830-profile m7 DP residual produced a strict gap 381 with two HU multipliers and an ordinary lower-orthant multiplier, independently replayed. That profile was already excluded by ordinary orthants, so the test adds no exclusion count. The [Lean core](../sims/ConditionalHall54.lean) kernel-checks seven declarations (finite filter counting, singleton and general conditional Hall, monotone overlap/envelope), only standard axioms. The table-to-filter bridge is written above, not end-to-end formalized.

## Faster exact rank census and next branches

[Bitset projector](../sims/fastdom54.hpp) replaces repeated row histogram scans in [the rank-DP checker](../sims/nonheavy19_rank54.cpp) when compiled with -DFAST_DOMAIN. Every bitset is precisely the set satisfying one coordinate cap, one B-row overlap test, or one mixed Hall capacity; intersection computes the exact same domain, and coordinate projection tests nonempty intersection. No heuristic or approximate filter is introduced. On the earlier (1,1,2,3,3,3) case all 1,808 rank survivors were bit-for-bit identical to the scalar implementation.

The exact orbit generator and accelerated initial rank screen give the remaining six-image nonheavy census:
| Sorted nonheavy row | Labeled arrays before star placement | Canonical orbits | Rank survivors | Coupled-DP survivors |
|---|---:|---:|---:|---:|
| (0,1,3,3,3,3) | 544412 | 157969 | 142995 | not exhausted |
| (0,2,2,3,3,3) | 738468 | 397247 | 365791 | not exhausted |
| (1,2,2,2,3,3) | 20839 | 11812 | 3110 | 1119 |

Replay for any row type H:
    python sims/nonheavy_profiles54.py H > all6.txt
    g++ -O3 -std=c++17 -DIMAGES=6 -DFAST_DOMAIN sims/nonheavy19_rank54.cpp -o rankfast6
    ./rankfast6 --rank-only < all6.txt > rank6.txt

The coupled DP has fully run on the 3,110 latter rank survivors (1,991 exclusions; 1,119 residual). It has not yet been exhausted on the two zero-coordinate types. These counts establish precise reduced tasks, not complete exclusions of those types. All 1,119 latter profiles have now been excluded by exact joint integer certificates (see [the complete two-branch theorem](joint-nonheavy54.md)). The two zero-coordinate types remain open.

The seven-image branch has 260 additional distinct joint integer exclusions independently replayed (219 without anticode cuts, 41 with); these come from the 807-profile residual after the earlier 23 separable certificates. Thus 547 remain at this independently replayed checkpoint. Further local computations are ongoing, and only completed positive exact bounds will enter the counts. No complete order-19 exclusion or new original count.
