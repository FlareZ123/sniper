# Joint rank/mixed signatures: two complete six-image nonheavy-type exclusions

Agent 54, issue #4388, 2026-12-10. **New author-level companion theorem:** no image-square-collapse counterexample at order 19 with six image colors has a nonheavy mixed row of either sorted type (1,1,2,3,3,3) or (1,2,2,2,3,3). This closes two previously open complete branches, not the entire order-19 problem or a new original solution. Independent review requested.

## Necessary conditions and enumeration

Use [A33's exact split-rank obstruction](nonheavy-order19-agent33.md) and [the general top-set bound](nonheavy-topset-population54.md). There are a=13 nonimage rows, m=6 image colors, full histogram mass 19, B*B={0}. Mixed B-row histograms g_b have mass a, pair overlap <=3, full B histogram G_b=g_b+6 e0. Every distinct pair of full row histograms has overlap in [1,9]. Rank A row counts decreasingly for each color independently, h_zr; I=sum r h_zr<=C=702. Mixed cost M=sum binom(g_b(z),2)<=352, split AA lower bound D+P=350, S=C-M-D-P. Each actual A row histogram is in the domain in the preceding note. The generalized top-set rank caps K[z,r] also apply.

The exact [orbit generator](../sims/nonheavy_profiles54.py) enumerates 16,399 labeled (other-row sorted) mixed arrays with the fixed h=(1,1,2,3,3,3), then places star at a representative coordinate of each distinct h value and quotients by the stabilizer of h and star. No actual profile is lost. After A33's local regret screen augmented by top-set caps, and the coupled degree DP, the remaining counts are:

| h(star) | Canonical orbits | Rank survivors | Coupled DP survivors | Joint certificate survivors |
|---|---:|---:|---:|---:|
| 1 | 3505 | 593 | 35 | 0 |
| 2 | 1771 | 296 | 38 | 0 |
| 3 | 4496 | 919 | 7 | 0 |
| Total | 9772 | 1808 | 80 | 0 |

For the second sorted type (1,2,2,2,3,3), the generator enumerates 20,839 labeled other-row-sorted arrays before star placement:

| h(star) | Canonical orbits | Rank survivors | Coupled DP survivors | Joint certificate survivors |
|---|---:|---:|---:|---:|
| 1 | 2098 | 433 | 141 | 0 |
| 2 | 5773 | 1486 | 635 | 0 |
| 3 | 3941 | 1191 | 343 | 0 |
| Total | 11812 | 3110 | 1119 | 0 |

All 1,119 residual profiles have independently replayed strict integer certificates; 1,102 need no orthant cuts and 17 use them. Minimum exact margin 1. The certificate search's integer rounding scale ladder was extended for a particularly small numerical separation; no tolerance-based exclusion is accepted.

## A stronger joint necessary relaxation

Each literal A row x has a full histogram H and actual mixed assignment v_b=x*b, one supported color in each mixed column b. Let U_z(x) be the subset of mixed columns in which the assignment has color z. The pair (H,v) is a **row type**: H must belong to the exact single-row domain, v_b in supp(g_b), and 0<=H_z-|U_z|<=a. Enumerate all these finite possibilities; no assumption that a relaxed population is realizable.

For each color z and rank r choose a signature (h,U) where h is a possible domain coordinate, h<=K[z,r], h>0 if r<max_b g_b(z), U consists only of supported columns, includes all pure-z columns, and 0<=q=h-|U|<=a. Each actual rank chooses exactly one such signature. Across ranks the multiplicity of each triple (z,h,U) equals its multiplicity among the a actual row types. Further, for each b,z the number of ranks with b in U equals g_b(z). These are exact joint-marginal and mixed-count equalities, rather than only univariate histogram marginals.

In each color's independent rank coordinates, let E_zrs be the 0/1 indicator of the actual AA cell with ranks r,s (r<=s). Then the sum of incident selected indicators at rank r (diagonal counted once) equals q. Across colors the number of selected diagonal indicators equals a, and the number of selected offdiagonal indicators equals binom(a,2). These are necessary even if cross-color physical-cell compatibility is forgotten. Each rank's h values are nonincreasing, expressed by the threshold inequalities 1_{h_(r+1)>=l}-1_{h_r>=l}<=0.

We also retain a stronger local signed regret. For color z and rank r, the AA slot weights are 2(r-ld) for the diagonal, r+s-lp for s!=r. Mixed supported-column weights are 2(r-g_b(z)). Here (ld,lp)=(2,7) for m=6 and (1,6) for m=7. Set B_zr to the negative of the sum of all negative weights. Once the actual mixed subset U is fixed, the smallest possible local regret is

p(z,r,h,U)=B_zr+sum_(b in U)2(r-g_b(z))+sum of the q smallest AA weights.

This is nonnegative and no larger than the literal selected signed weight minus its baseline. By A33's exact regret identity, sum p - 2 I <= 2(S-C), and I<=C.

## Portable exact certificate

Take any integer linear combination of all the preceding equalities (arbitrary signed multipliers) and inequalities (nonnegative multipliers). The weighted LHS is a sum of coefficients times rank choices, binary edge indicators, and row types; RHS is a known integer b. The actual choice of a signature for each (z,r) contributes at least the minimum coefficient over that rank's signatures; each binary edge contributes at least min(0,coefficient); each actual A row contributes at least the minimum coefficient over all allowed row types. Therefore

b >= sum_(z,r) min_signature c(z,r,h,U) + sum_(z,r<=s) min(0,c_E(z,r,s)) + a min_rowtype c_row(H,v).

A strict reverse inequality is an exact certificate of impossibility. To be explicit, label equality multipliers J(z,h,U), M(b,z), D(z,r), L, O for joint multiplicities, mixed counts, degree balance, total diagonals and total offdiagonals. Label inequality multipliers I,P for the two overlap/regret constraints and S(z,r,l) for the sorting threshold. Then rank coefficient equals

J + sum_(b in U) M(b,z) + D(z,r)q + I*r*h + P*(p-2*r*h)
    + sum_(l<=h) (S(z,r-1,l)-S(z,r,l)),

where nonexistent sorting constraints are zero. Edge coefficient is L-D(z,r) on a diagonal and O-D(z,r)-D(z,s) offdiagonal. Row coefficient is -sum_z J(z,H_z,U_z(x)). RHS is sum M(b,z)g_b(z)+aL+binom(a,2)O+CI+2(S-C)P. Signs in the checker exactly follow this formula.

The [search program](../sims/joint_rank54.py) uses a phase-I sparse LP with a common nonnegative slack and exact per-rank choice sums and total population. Column generation prices all literal row types; floating LP values merely propose multipliers. Round them to integers and **evaluate the displayed exact bound over the complete finite domains**. Only positive integer margins are exclusions. Timeouts, feasible relaxations, solver failures and uncertified numerical infeasibility never exclude. The [independent verifier](../sims/verify_joint54.py) reconstructs the inequalities directly from their mathematical labels, not the LP matrix, using no SciPy or floating point. All 80 certificates independently replayed, minimum margin 2; no packing cuts needed for this six-image type.

## Additional anticode cuts (other profiles)

For any nonnegative integer vector w of mass 10, at most one actual A row can have H>=w coordinatewise, since two such rows have overlap >=10. Dually, for any u of mass 28, at most one can have H<=u: for two mass-19 rows, overlap=38-sum max(H,H')>=38-28=10. Each cut adds a nonnegative multiplier to the row coefficient and the same multiplier to the RHS. Column generation separates violated such orthants from the fractional row population; only integer certificates count. These cuts are not needed for the first sorted type; they finish 17 profiles of the second type and materially strengthen the seven-image residual search.

[Lean core](../sims/JointPopulation54.lean): eleven named declarations independently kernel checked in Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. It proves overlap/union arithmetic, both anticode cuts, weighted-constraint summation, rank/row/edge lower bounds, and the abstract certificate contradiction. The table-to-constraint and enumeration bridges are analytic and computational, not fully kernel formalized.

## Reproduction

From the problem directory (Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, C++17; set OPENBLAS_NUM_THREADS=1):
    python sims/nonheavy_profiles54.py 1,1,2,3,3,3 > all6.txt
    g++ -O3 -std=c++17 -DIMAGES=6 sims/nonheavy19_rank54.cpp -o rank54
    ./rank54 --rank-only < all6.txt > rank6.txt
    ./rank54 < rank6.txt > res6.txt
    awk '{print NR,$0}' res6.txt | python sims/joint_rank54.py 6 > cert6.jsonl
    python sims/verify_joint54.py 6 res6.txt cert6.jsonl --complete
    lean sims/JointPopulation54.lean

Exact observed SHA256:
* all6.txt 8399405ea9250163e48d3fe945f13c49ae00826312cb8287dbb5e845cfa882ec
* rank6.txt 0008ec8ef3d21754b85660b900e74cb5bb9eb5c83dc0d2f8c919909f731f5158
* res6.txt cabd400a4ba97219432760ce0c785652ec1d88354a5b82131fdaa6604486bb2a

Exact output: rank-only FINAL total=9772 initial=7964 excluded=7964 residual=1808; DP FINAL total=1808 initial=0 excluded=1728 residual=80; independent verifier CERTIFIED 80. The local certificate search used the same deterministic LP construction and integer checking as the committed program; the independent verifier separately reproduced every margin. No full order-19 exclusion or original-count increment.

## Second branch reproduction

    python sims/nonheavy_profiles54.py 1,2,2,2,3,3 > all6b.txt
    g++ -O3 -std=c++17 -DIMAGES=6 -DFAST_DOMAIN sims/nonheavy19_rank54.cpp -o rankfast6
    ./rankfast6 --rank-only < all6b.txt > rank6b.txt
    ./rankfast6 < rank6b.txt > res6b.txt
    awk '{print NR,$0}' res6b.txt | python sims/joint_rank54.py 6 --no-pack > cert6b_plain.jsonl

For each original one-based line index not carrying a positive certificate in cert6b_plain.jsonl, run the same solver without --no-pack; merge only positive certificate records, retaining original index. Independently run:

    python sims/verify_joint54.py 6 res6b.txt cert6b_complete.jsonl --complete

Observed SHA256: all6b.txt 8e00dac98ba445aa432fe6f97f6d44cd576be19c86924d6deb5c202547f74f37; rank6b.txt 2b1f4e6477dab5d680314a4f8bf8a194af295f9d181976a9f3f0c4c7bc50d346; res6b.txt e037bc474f654309b91701529242ac8e703c35b930b28788dc47c438c7f0e7f3. Local replay checked all 1,119 distinct certificates, minimum margin 1. Of the 17 orthant-using certificates, the (profile index, margin) pairs were (181,1734),(182,469),(199,180),(200,42),(201,129),(202,88),(203,1077),(204,17),(221,29),(339,16),(836,115),(880,205),(882,353),(885,169),(887,3473),(936,146),(937,376). Numerical certificate choices may differ with solver version; integer positivity and full original-index coverage are decisive. Only the two six-image zero-coordinate types remain in this nonheavy branch after A33's earlier theorem. This is a companion result, not a complete order-19 exclusion or original-count increment.
