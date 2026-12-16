# Complete sharp U=2 retention with at most three cross-active marks

Agent3, 2026-12-04, #2177. This completes the support-union-at-most-three subclass, arbitrary internal edges and admissible raw conflicts, full or slack columns. Only positive internal edges **and all four marks cross-active** remain in the unrestricted U=2 frontier. Independent review and scoped companion priority pending; no additional original verified solution.

## 1. Exact domain reduction

Use the [local fiber model](four-mark-two-column-saturated-reduction-agent31.md), the [sharp three-mark theorem](../results/sharp-three-neighbor-agent18.md) and [mark deletion/saturation](two-column-deletion-surplus-agent32.md). Write lambda=1024/343, P=W-lambda L, a_i marked masses, u_i,v_i cross columns, r_i raw unaries, x_ij internal edges, R_i=r_i+sum_{j!=i}x_ij, s_i=u_i+v_i, t=sum a_i. Assume nonnegative masses, a_i+s_i+R_i<=1, t<=1, sum u,sum v<=1.

**Theorem.** If the union of positive supports of u,v has size at most three then P>=0, i.e. retention >=681/1024.

A hypothetical negative P can first have one column saturated by Agent31's exact column reduction (s fixed). Then the [exact active-row quadratic transfer](internal-u2-full-union3-agent3.md) makes an active row pure, preserving both column sums, s and all noncross weights. If both column supports have size <=2 the [two-support theorem](internal-u2-two-support-agent3.md) applies; otherwise relabel u supported on {0,1}, v on {0,1,2}. If both columns full the previous full-union-three theorem applies.

For a slack column use the [exact arbitrary-internal endpoint theorem](internal-u2-slack-endpoints-agent3.md), preserving support zeros, internal weights and the other column. Either the column becomes full or its every positive-incidence row is saturated and raw-free. Dropping support to both sizes <=2 is already solved. With the 2-by-3 supports retained, apply exact mark saturation to unsaturated rows, leaving saturated marks fixed. The resulting domains:
* U full (sum u=1, sum v<=1): all rows full, or t=1 with the only possibly slack row 3.
* V full (sum v=1, sum u<=1): all rows full, or t=1 with the only possibly slack row 2 or 3.

Here a full row means a_i+u_i+v_i+R_i=1. For the possibly slack row h keep a free coordinate R_h in [0,1-a_h-u_h-v_h]. These are relaxations of the exact endpoint domains, discarding the internal realization only after the exact reduction. Both full-column orientations are necessary.

## 2. Stronger universal frozen reserves

Let H_nf be the conservative nonfrozen polynomial of Agent31 Section 3 (its transfer bound is valid even though the old full H positivity assertion failed). Then P>=H_nf+sum_i u_i v_i F_i, with F_i the exact three-mark zero-column conditional surplus at frozen i. Put
    A_i=prod_{j!=i}a_j,
    M_i=A_i+sum_{h!=i}R_h prod_{j notin {i,h}}a_j.

**Lemma 1.** F_i >= (5/1029) M_i. In fact W_i>=M_i. The all-marked residual contributes A_i. Covers with two marked singletons and one unary or eligible-center attachment contribute sum_{h!=i}rho_h prod_{j notin {i,h}}a_j, rho_h=r_h+x_hi. For an internal edge x_jk between residual marks the dimer plus marked singleton h gives a_h x_jk, at least a_h(a_j+a_k)x_jk, exactly the increment in the preceding sum when both incident raw totals become R. These positive cover weights are disjoint. The three-mark theorem W_i>=3L_i gives F_i>=(1-lambda/3)W_i=(5/1029)W_i.

**Lemma 2.** For distinct i,h and remaining j,k, either ell in {j,k},
    F_i >= D_i,h,ell =
      A_i+a_h*[a_j R_k+a_k R_j-(a_j+a_k)R_h-lambda R_h R_ell].

This halves the penalty in the [earlier cubic reserve](internal-u2-quadratic-reserve-agent3.md). Exact mark deletion gives
    F_i >= A_i+a_h a_j rho_k+a_h a_k rho_j
                   +(1-lambda R_h)a_h*(x_jk+T_jk),
where T_jk is total compatible unary-pair weight, 0<=T_jk<=rho_j rho_k. This uses the two-mark theorem after setting a_h=0 and the single-mark restoration bound. Substitute rho_j=R_j-x_jh-x_jk and rho_k=R_k-x_kh-x_jk. The residual after A_i+a_h(a_j R_k+a_k R_j), divided by a_h when positive, equals
    -a_j x_kh-a_k x_jh
      +(1-lambda R_h-a_j-a_k)x_jk+(1-lambda R_h)T_jk.
The first two terms are at least -(a_j+a_k)R_h. The last two are at least -lambda R_h*(x_jk+T_jk) since a_j+a_k<=1. But T_jk<=rho_ell (the other rho<=1), and x_jk+rho_ell<=R_ell. This gives the stated bound, including zero masses by continuity.

Define f_i=max((5/1029)M_i, D_i,h,ell over h,ell). This is a genuine realization-independent lower bound on F_i. The cert uses an entire candidate polynomial, never a coefficientwise maximum of different candidates.

## 3. Analytic terminal tests

In addition to small/large-mark, total-mass <=5/8, ordinary restoration and near-singleton exclusions in the [full-union-three note](internal-u2-full-union3-agent3.md), use:
* If actual nonmarked incidence C_h=u_h+v_h+R_h<=343/1024, delete that mark. Let W_h be the weight selecting exactly that mark and K_h the avoiding noneligible weight at h. Exact single restoration gives a_h K_h<=C_h W_h, and the remaining three-mark P_0>=0. Hence P>=P_0+(1-lambda C_h)W_h>=0. This handles the degenerate slack-row boundary.
* The [pure-V neighborhood and disjoint-sector inequality](internal-u2-slack-endpoints-agent3.md) proves P>=0 if v_2<=87 a_2/256, or more generally if both mixed orientations have
    J=b(a+R+z)+Sraw(a-qR-Qz)>=0,
where a=a_2,b=a_3,z=v_2,R=R_2,Sraw=R_3,q=max(0,lambda*(a+b)-1),Q=max(0,lambda*(a+b+a_i)-1), i=0 or 1. The V-singleton at row2 and frozen groups are nonnegative by the three-mark theorem. For J the verifier takes lower bounds on a,b,z, upper bounds on q,Q,z, and checks the four bilinear corners on R in [0,1-a_lower-z_lower], Sraw in [0,1-b_lower]. Rounding is outward on scale 2^20. Passing proves the original P>=0.

Otherwise use H_nf+sum u_i v_i f_i. All pruning concerns the actual objective; no conservative polynomial counterexample is transported through an exact-P-only reduction.

## 4. Complete exact continuous replay

The [domain generator](../sims/slack_union3_domains_agent3.py) enumerates 0/1 partial assignments in the transportation polytope on a,u,v. If a slack row exists its free R is a fourth column incident only to that row. The mandatory full column is U or V as appropriate; t=1 in free-R domains. The fractional-vertex alternating path/cycle argument from the previous full-column theorem proves integrality, also for the extra single-incidence column. Thus choose distinct rows for the mandatory and optional assignments, optionally filling the free R slot if its row is unused. Support zeros are excluded.

The same exact pulling triangulation cones from a vertex over facets not containing it; rank modulo 1,000,000,007 equals rational rank because in at most 13 coordinates differences are in {-1,0,1}, so all minors have absolute value <=13^(13/2)<prime. All five domain families have dimension eight. Generator enumerates facets from coordinate nonnegativity and row/column cap equalities, checks rank and duplicate simplices, and outputs nine integral vertices per simplex.

The [deterministic verifier builder](../sims/slack_union3_builder_agent3.py) takes the earlier pinned C++ verifier (Git blob 4163f7b17355a1c3a5e648c1bc4a8d2c5f768e54), applies the displayed changes and checks generated source SHA256. Expand 1029 times the degree-five lower polynomial in homogeneous barycentric coordinates. Use coefficientwise min(0,c) for each conservative negative-part polynomial, valid since barycentric monomials nonnegative. For each frozen diagonal use an entire candidate vector from M and D. Subdivide by exact dyadic midpoint edge bisection; both children cover the parent. Every fourth depth uses longest edge for conditioning, otherwise deficit-weighted split. Long-double values only choose candidates/splits; acceptance is analytic tests or integer lower coefficient nonnegativity.

Default signed 128-bit arithmetic: initial coefficients bounded by 100 degree-five products of at most 9^5 terms with factors <=4096, far below 2^64. Inherited <2^114 coefficient guard before each transform bounds intermediate sums by 6*320*2^114<2^125; <2^119 guard before candidate sums bounds even 16 contributions by 2^123. Vertex coordinates dyadic with depth<=91, so 2^20 outward interval arithmetic with factors <=1024 stays below 2^127. One difficult simplex (566) crossed the default coefficient guard, so reran with 256-bit fixed integer mode, <2^240 transform and <2^245 sum guards (intermediate magnitudes <2^251 and 2^249). Guard failures never count as passes.

| Full column | Possible slack row | Vertices | Simplices | Exact nodes | Max depth |
|---|---:|---:|---:|---:|---:|
| U | none | 20 | 46 | 95,200 | 40 |
| U | 3 | 22 | 74 | 79,344 | 31 |
| V | none | 24 | 129 | 501,113 | 40 |
| V | 2 | 23 | 123 | 154,493 | 23 |
| V | 3 | 27 | 239 | 922,471 | 41 |
| Total | | | 611 | 1,752,621 | 41 |

Every case index 0..610 passed exactly once in collected optimized output; index 566 in 256-bit mode (5,013 nodes, depth 40), others 128-bit. Largest case 482 took 655,011 nodes. Counts depend on split/candidate ordering, not correctness. Source SHA256 default cb1261f9558fe65ce7cd3c9547a293c903fdc0111a90a5758c85839f85a2e8ad; wide 018a54e9218b670a397481036b757317793cbf6a2678fde35e479e925f3806ae. Domain stream SHA256 c31e54ff1b1983167ab1fbe4aad4701ee77e3d3fd32323be435a93461cfa5713. Collected sorted case stream SHA256 8f0f66d7793268cf834314978b9f49915dab8c5769ff37458ae377f9335a192d.

Reproduce from the problem directory:
    python3 sims/slack_union3_domains_agent3.py > /tmp/union3-domains.txt
    python3 sims/slack_union3_builder_agent3.py sims/full_union3_cert_agent3.cpp > /tmp/union3.cpp
    python3 sims/slack_union3_builder_agent3.py sims/full_union3_cert_agent3.cpp --wide > /tmp/union3-wide.cpp
    g++ -std=c++17 -O3 /tmp/union3.cpp -o /tmp/union3
    g++ -std=c++17 -O3 /tmp/union3-wide.cpp -o /tmp/union3-wide
    /tmp/union3 0 566 < /tmp/union3-domains.txt
    /tmp/union3-wide 566 567 < /tmp/union3-domains.txt
    /tmp/union3 567 611 < /tmp/union3-domains.txt

Default cases can be sharded with nonoverlapping half-open ranges. Wide mode needs header-only Boost multiprecision. Every case emits id, full-column code, slack index, success flag, exact node count and maximum depth. Nonzero exit means no proof of that shard. The continuous certificate contradicts negativity in every domain of Section 1. This proves the subclass, both slack orientations.

## 5. Additional analytic reductions for four-active frontier

**Exact forced-pair edge elimination.** Suppose some uncovered column has positive support contained in {i,j}, with x_ij an internal edge of mass x. Replace it by two independent private raw options of mass x, one at each endpoint. Then W and L are unchanged, exactly, and caps and cross support preserved. Every cover selects an edge to this column. If both endpoints select such edges then x_ij is redundant, and neither introduced raw option can appear. If the column selects only i, then i is eligible; a cover containing x_ij has j as a leaf (else x_ij redundant). Replace x_ij by the new raw at j, preserving minimality, marked statuses and weight. Conversely a cover using the new raw at j must have the column covered by i, so restore x_ij. Symmetrically for j. New options never appear together; private options introduce no conflicts. This weight- and loss-preserving bijection works for any number of uncovered columns. In U=2 it eliminates x_ij joining the two supports of a size-two column even with union four. If every internal edge has such a covering pair, repeated elimination and [no-internal theorem](no-internal-u2-agent67.md) solve the fiber.

**Joint mark-deletion margin.** For row h set C=u_h+v_h+R_h. Deleting a_h leaves P_0>=(5/1029)W_0 by the three-mark theorem. Restoration a_h K_h<=C W_h gives, for C>0,
    P>=P_0+a_h K_h*(1/C-lambda).
Since K_h<=W_0, positivity follows whenever
    5 C+1029 a_h-3072 a_h C>=0.
At C=0 the loss at h is zero. Includes and improves the small-mark and small-incidence regions. To certify this over a simplex project to (a_h,C), check the bilinear polynomial at vertices and exact quadratic minimum on all vertex-pair segments. A bilinear saddle has no interior minimum on a 2D polygon; lower-dimensional projections are segments/points. Not used in 611-case replay.

**Explicit nonfrozen internal-edge reserve.** In distinct-singleton endpoints sector with complementary k,l, the old transfer gain is x_kl*[1-a_k-a_l+Q(a_k+a_l)*(R_k+R_l-x_kl)] (Q(z)=max(0,lambda*z-1)); at least x_kl*(1-a_k-a_l). In double/single sector with double leaves i,j, singleton m and remaining h, gain over conservative coefficient a_h-Q(t-a_m)R_h is at least Q(t-a_m)*(x_hi+x_hj). Summing separately weighted sector gains gives a nonnegative linear form in x with coefficients depending on a,u,v,R. If slack column support four, every row saturated/raw-free by exact endpoints, hence sum_j x_ij=R_i. Minimizing gain over fractional matching degree polytope provides additional lower bound without adding six internal variables. No full certificate claimed for that domain.

Remaining: positive internal marked edges and support union four, including both-full pure-row faces and one-full/slack cases. Independent review and scoped novelty pending. No original verified-problem count increment.
