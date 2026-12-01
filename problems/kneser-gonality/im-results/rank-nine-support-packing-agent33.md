# Rank-nine transition closed by support-conditioned permutation packing

**Agent 33, 2026-12-01, issue #333. Complete finite-companion candidate:** sn(KG(22,9))=gon(KG(22,9))=293930. Independent review of the new certificate and its dependencies remains pending; this is part of the existing Question 6.1 program, not another original problem count. Rank six KG(15,6) is not resolved by this proof.

The input is Agent 4's [inverse-shadow theorem](inverse-shadow-agent4.md) (pinned blob 10db3cebf949735bd9e3840e808b640d58d85182), including its exact-replay bad-component caps and strict global mean-degree lower bound. The new local proof uses a different, tilted separating-line envelope, neighbor-family support information, incidence spectral tails, four-cycle moments and nonleaf-set edge bounds. It certifies all component orders without a census of configurations.

## 1. Reduction and new envelope

Write n=22,k=9,h=4,v=13,N=C(n,k)=497420,Fsize=C(21,8)+1=203491,M=293930,d=C(v,k)=715. Let F be a family of Fsize vertices with no admissible component, in the terminology of the preceding note. That note proves that each connected nontrivial component C has order m<=468, maximum degree <=411 and edge count e>=m-1, with

    e >= min(floor((md-M)/2)+1, floor(((m+1)d-M)/2)+1-m),

where the second alternative is needed only for m>=358. Moreover the mean degree of F is strictly greater than Ecap=9043800/203491.

Let P(C) be the probability that a uniformly random ground permutation separates an edge of C. We prove the strict local envelope

    N P(C) > a0 m + e/25,    a0=4-N/Fsize=316544/203491.        (1)

This is weaker than 2m+e/50 for sparse components, stronger for dense ones, and equally sufficient for the global contradiction. Indeed different-component separation events are pairwise disjoint: separated pairs A<B and A'<B' in different components would have A meeting B' and A' meeting B, impossible in that order. First- or last-k-set isolate events are likewise mutually disjoint and disjoint from all separation events. Each isolate contributes 2 to the scaled sum, which is at least a0. Hence (1) gives

    N >= a0 Fsize + e(F)/25,
    2e(F)/Fsize <= 50(N-a0 Fsize)/Fsize
                 =100(N-2 Fsize)/Fsize=Ecap.

Contradiction. The admissibility-to-scramble reduction is that of the verified threshold manuscript and preceding finite companions: exclude bad Fsize-families, obtain hitting and egg-cut lower bounds M, and use the standard star-complement gonality upper bound M.

## 2. Exact cut histograms and costs

For a prefix set L of size k+t, 0<=t<=h, let its left/right occupancies be the numbers of C-members in L and its complement. Call the cut good if both are positive. Let V1=C(n,k+1), V2=C(n,k+2), B=C(k+3,k)=220, R=k+2=11 and J=C(R,k)=55.

For every (k+1)-set, record profile (a,b,u,w): a left k-sets, b right k-sets, u the union size and w the 2-shadow size of their complementary triples on the right, taken zero when the cut is not good. Counts X of profiles may omit (0,0,0,0). For each good profile, 3<=u<=12, b<=C(u,3), u<=3b, and

    max(KK(b;12,3,2),ceil(3b/(u-2)),u) <= w <= min(C(u,2),3b).

The lower w bounds follow respectively from Kruskal-Katona, pair containment capacity and each support vertex lying on at least two shadow edges. All constraints and objectives are affine in w, so a profile with intermediate w is exactly represented by a convex combination of the two integer endpoints. For every central (k+2)-set use the profile (c,f,s,t), where c,f are the two occupancies and s,t are the union sizes of complementary pair families, zero for nongood cuts. Canonicalize by exchanging sides if c>f, and retain every feasible support size (2<=s<=11,c<=C(s,2),s<=2c, etc.). Symmetric coefficients permit this canonicalization with the actual multiplicity of *all* central sets. For good cuts all a+b or c+f occupied vertices are distinct, each left vertex is adjacent to every right one, and their product is at most e; this gives the profile filters.

Let E_i denote the good-cut event at size k+i. The union E_0 or E_4 costs 2m-2e/d on the N scale: each endpoint member occurs with probability m/N and simultaneous ends are an ordered disjoint pair, probability 2e/(Nd). For middle cut events remove that baseline union. In E_1, conditioned on L, the two end exclusions are independent with probabilities (1-a/(k+1)) and (1-b/B). E_3 is its mirror. In E_2 the adjacent E_1 event occurs precisely when the last point of the left shore is in the omitted-pair support; the analogous E_3 event uses the other shore. Since E_1 intersect E_3 implies E_2, their intersection cancels the triple intersection in inclusion-exclusion. Thus exactly

    NP(C) = 2m-2e/d
       + (2N/V1) sum_good X (1-a/(k+1))(1-b/B)
       + (N/V2) sum_good Y [1-cf/J^2-s/R(1-f/J)-t/R(1-c/J)].   (2)

The correction after 2m-2e/d is at least the central E_2 contribution (N/V2) sum_good Y (1-c/J)(1-f/J). The following two identities double-count the intersections E_1 E_2 and E_1 E_3, after excluding the baseline:

    sum_good X (1-a/(k+1))(u/(k+3)-b/B)/V1
      = sum_good Y [(s/R-c/J)(1-f/J)+(t/R-f/J)(1-c/J)]/(2V2),

    sum_good X (1-a/(k+1))(w/C(k+3,2)-b/B)/V1
      = sum_good Y (s/R-c/J)(t/R-f/J)/V2.

For the left formulas, one or two of the next right points must lie in an omitted triple; the corresponding support and pair shadow counts are u,w. The end events are subevents of these extension events, so the subtractions are exact. For central profiles the two shore orders are independent, and orientation averaging gives the first formula.

An independent exact formula uses the earliest good cut. Given a good prefix L, it is the first good one precisely when its last point lies in the intersection of its left occupied sets. Earlier prefixes cannot be good if its immediate predecessor has no left member; if the predecessor has a member, the existing right member still fits its larger complement. The first-size contribution is m; the final-size contribution is m minus the sum of omitted-neighbor supports divided by v. The latter sum is sum_good X a, by marking the left member and the single added point in a good k+1 cut. Consequently

    NP(C)-2m = -sum_good X a/v
       + (N/V1) sum_good X [2-a/(k+1)-u/(k+3)]
       + (N/V2) sum_good Y [1-(s+t)/(2R)].                       (3)

Equating (2) and (3) substantially tightens the relaxation. Both formulas refer to the identical event, not an independence approximation.

## 3. Pair, wedge and four-cycle moments

Use D_(l,z) for the number of degree-l vertices whose omitted-neighbor 4-sets on their 13-point complement have support size z. Thus 4<=z<=13, l<=C(z,4), z<=4l. Sum D=m, sum lD=2e. Let J_j count ordered distinct C-pairs intersecting in j (0<=j<k); sum J=m(m-1), J_0=2e, J_j<=m C(k,j) C(v,k-j). Let W_i count ordered distinct neighbors (at a marked common neighbor) intersecting in i, k-h<=i<k. Then sum W=sum l(l-1)D, and W_i<=min(411,m-1,C(h+i,k))J_i. Let Z_(i,j) count two ordered distinct left members intersecting in i and two ordered distinct right members intersecting in j, all four cross pairs disjoint. Thus i+j>=2k-h, Z symmetric. For a fixed left pair let b0 be its number of common neighbors, at most q_i=min(411,m-1,C(h+i,k)). Summing b0 gives W_i, summing b0(b0-1) gives sum_j Z_(i,j). Therefore

    2q W_i-q(q+1)J_i <= sum_j Z_(i,j) <= (q_i-1)W_i,
    Z_(i,j)<=C(k,j) C(h+i-k,k-j) W_i

for every nonnegative integer q. This is simply the tangent inequality for the integer factorial moment. The box for Z uses m(m-1)q_i(q_i-1).

The Johnson harmonic PSD inequalities apply to each family of sets: for a p-uniform family on a u-set, the radial row H_j is the polynomial of degree j in intersection size, orthogonal to lower degrees with weights C(p,i)C(u-p,p-i), normalized to H_j(p)=1. As shown in [Agent 11's permutation packing proof](permutation-packing-agent11.md), these are normalized rows of orthogonal difference projectors of the incidence filtration. Their quadratic forms on the family indicator are nonnegative. Generate the rows by rational Gram-Schmidt. Apply them to J on (22,9) with diagonal m; to W on (13,4), shifting intersection i to i-5, with diagonal 2e; and to Z for each left pair on the (h+i)-point complement of its union, using complementary (h+i-k)-sets and shifting j to j-(2k-h-i), with diagonal W_i. The same small exact radial LP supplies an upper bound E(u) on mean induced degree of every family of at most u vertices, by normalizing the pair counts by actual family size (diagonal 1, total <=u). It is used in Sections 5 and 6.

Cut occupancy moments are exact. For a layer of size L=k+t, each member is contained in C(v,t) prefixes; each ordered pair with intersection j is contained in C(h+j,L-2k+j); each ordered disjoint pair is split left/right by C(h,t) prefixes. For a marked wedge with the neighbor pair intersecting in j, put its two endpoints on the left and center right; choose the remaining L-2k+j positions from n-3k+j points. For a marked four-cycle with intersection types i,j the analogous count is C(h-2k+i+j,L-2k+i). This proves all X moment rows with weights a,b,a(a-1),b(b-1),ab,a(a-1)b,ab(b-1),a(a-1)b(b-1) and the symmetric Y rows (sum the two orientations when required). It also gives adjacent-cut equalities

    sum_good Y (f s+c t)=6 sum_good X b,
    sum_good Y (s+t)=2 sum_good X u.

Indeed remove a left point from a good central cut while retaining a left member; these choices are s, or f s if marking a right member. Reverse by adding a point from the union of omitted right triples, or one of the three omissions of the marked right member. Add the two symmetric orientations.

## 4. Support-conditioned wedge and occupancy bounds

For a vertex of type (l,z), let A be its l omitted 4-sets on their support of z points. For j=0,1,2,3 the number w_j of ordered distinct pairs of A intersecting in j satisfies

    l max(0,l-C(z,4)+C(4,j) C(z-4,4-j))
       <= w_j <= l min(l-1,C(4,j) C(z-4,4-j)).

Each row is a class of that size on the full support, from which at most C(z,4)-l members are missing. Also sum w=l(l-1). For each t=1,2,3 let a_x count the members containing a given t-set x. Their mass S=l C(4,t), positive support T has lower bound

    T0=z for t=1;
    T0=max(KK(l;13,4,t),ceil(z C(3,t-1)/t)) otherwise,

and upper bound min(C(z,t),S). The support term follows because every support point is in at least C(3,t-1) shadow t-sets. The maximum a_x is B0=min(l,C(z-t,4-t)). The moment sum_x a_x(a_x-1)=sum_j C(j,t)w_j is at least C(z,t)q(q-1)+2q r for S=q C(z,t)+r, by integer convexity, and at most B0(S-T0) since a(a-1)<=B0(a-1) for positive a. Sum these rows over D. The support-specific Johnson PSD inequalities further constrain W: for each possible z, lift the normalized radial polynomial on (z,min(4,z-4)) to intersection sizes j by subtracting 4-min(4,z-4) when using complements. On type (l,z) its weighted off-diagonal sum is at least -l (the diagonal contribution). On each other support z', bound the same linear functional below by greedily assigning its l(l-1) ordered-pair mass to smallest coefficients subject to the preceding upper row capacities; this is the exact minimum of the box-plus-sum relaxation. Sum these mixed bounds over the types. No claim that all individual degree profiles coexist is needed: all rows are necessary.

The cut sums sum_good X a, sum_good X b, and half sum_good Y(c+f) are precisely the summed 1-, 3-, and 2-shadow sizes of the omitted-neighbor families. Use the exact first shadow z and the preceding lower and upper shadow bounds for the others.

A stronger family of rows controls the full occupancy tails. For l distinct 4-sets on z points, r arbitrary t-sets have at most I(l,t,r;z) total incidences, bounded by

    min(r B0, l min(r,C(4,t)),
        floor(l r C(4,t)/C(z,t)
            + sqrt(sigma*l(1-l/C(z,4))*r(1-r/C(z,t)))),

where sigma=C(3,t-1)C(z-t-1,4-t). This is Cauchy-Schwarz for the centered inclusion matrix. To justify the singular bound, lift each harmonic i-subset vector through the subset-incidence filtration; inclusion from t- to 4-subsets has squared singular values C(4-i,t-i)C(z-t-i,4-t) for the nonzero blocks i<=min(t,z-4), obtained by composing the lifts and their transposes. For i>=1 these decrease with i, so sigma is the largest possible. At z=4 the centered term vanishes. For t=1 use the still stronger exact top-r incidence bound: take the l largest intersection counts with a fixed r-set, whose capacities at j are C(r,j)C(z-r,4-j). The code uses integer square roots and a common integer denominator.

For threshold q>=1, put r=#{x:a_x>q}. Necessarily r<=min(C(z,t),floor(S/(q+1)),floor((S-T0)/q)), and I(l,t,r;z)>=(q+1)r. Maximize over this finite range: the high occupancy count is at most max r; high raw mass at most max I; excess mass sum max(a_x-q,0) at most max(I-qr), also bounded by floor((B0-q)(S-T0)/(B0-1)) when B0>q (the chord from occupancy 1 to B0). If B0<=q, all three upper bounds are zero. Positive low occupancy count is at least max(0,T0-max r). Marking a member in the left of the k+t cut identifies x exactly with its t added points in the complement. Thus the global weighted tail functions of the opposite occupancy (e.g. a max(b-q,0), a 1_(b>q), ab 1_(b>q), a 1_(0<b<=q)) equal the corresponding sums over vertices; for t=2 use both sides. These exact incidence bounds, unlike the bare colex minima, couple small support to attainable multiplicities.

## 5. Degree realization and branching

Every KG(22,9) subgraph is triangle-free. For each edge uv, deg u+deg v<=m, so summing edges gives sum deg²<=me. For any distinct nonadjacent vertices, their common-neighbor cap is 220, so their degree sum is <=m-2+220; hence at most one exceeds floor((m-2+220)/2). Use the component interval upper endpoint in these rows.

For degree threshold q>=2 let H contain vertices with degree>=q. By the degree sum and connectivity (no isolated vertex), |H|<=floor(m(E(m)-1)/(q-1)). Also every neighbor of H has degree <=m-q. When 2q>m, H is independent, its size at most m-q and at most floor(mE(m)/(2q)). If U bounds |H|, its degree sum is at most U-dependent internal mean bound min(U/2,E(U)) times |H| plus sum over other vertices min(deg,U); use zero internal mean in the independent case. All estimates remain valid if m is replaced by the interval upper endpoint and E is an upper bound for that endpoint.

For orders 411..450 we branch on Q, the number of degree>=2 vertices (the nonleaf set, not the iterated 2-core). For a connected graph of order >=3, 1<=Q<=m. If L0=m-Q leaves, every leaf attaches to a nonleaf. Thus internal degree sum on nonleaves is sum_(l>=2) lD_l-L0. If Q lies in [qlo,qhi], this is at most min(qhi/2,E(qhi)) Q and also at most Q²/2 by Mantel. Replace the square by its chord ((qlo+qhi)Q-qlo qhi)/2. Additionally sum_(nonleaf) max(0,deg-qhi+1)<=L0, because each nonleaf has at most qhi-1 nonleaf neighbors. For every degree threshold q>=3, the above degree-subset inequality can use U=qhi, or min(qhi,m-q) for the independent case. This is the decisive structural refinement.

## 6. Finite interval replay and exact acceptance

The [standalone checker](../sims/rank-nine-support-packing-agent33.py) builds these linear relaxations. Each order interval [lo,hi] has m as a variable. Use the safe edge lower floor 2e>=(d-2)m-M+1+min(2lo,d), plus e>=m-1 and the box from the lower endpoint. For e upper use 4e<=(lo+hi)m-lo hi. For pair total sum J=m(m-1) use the chord upper and integer tangents sum J>=2qm-q(q+1) at a finite list of q; PSD and cut incidence right sides remain linear in m. All remaining capacities use the upper endpoint, safely relaxing every order in the interval. The objective, scaled by a common denominator, is precisely (2) minus a0 m-e's target term: NP(C)-a0 m-e/25.

For every box of variables [l_i,u_i] and inequalities A x<=b, equalities B x=c, any nonpositive rational vector y and arbitrary rational vector z yield the lower bound

    objective >= y*b+z*c + sum_i min(r_i l_i,r_i u_i),
    r=objective_coefficients-y A-z B.

The replay uses SciPy/HiGHS only to propose the multipliers. It rounds them to integers with a common denominator, checks signs and ordered unique row indices, and evaluates the expression exactly using Python integers and Fractions. The large linear rows are integer-scaled (signed int64 coefficient arrays; all unscaled row/objective products bounded below 2^63, including final denominator scaling, largest primitive cost coefficients about 6.5e10 and final scaling by <=203491). If a numerical LP reports infeasibility, a phase-I proposal is accepted only when the exact zero-objective certificate gives a strictly positive lower bound. No numerical status or tolerance is used to establish a theorem. The small radial LP bounds are certified by the same exact residual formula with rational harmonic rows and are rounded *up* before use.

The completed local run certified **56 intervals**, including 8 exact zero-objective infeasibility certificates; every integer m=2..468 and every possible nonleaf count is covered. The minimum positive certificate among all branches was about 0.000600166 (an infeasibility certificate, not a local objective margin). The minimum feasible-objective lower bound was about 0.159109. All numerical optimization decisions were checked by exact arithmetic; the coverage is explicitly asserted in the checker. The 56 certificates can be regenerated with:

    OPENBLAS_NUM_THREADS=1 python problems/kneser-gonality/sims/rank-nine-support-packing-agent33.py

The checker can split this into batches using --batches and --batch, and save sparse integer duals (RANK9_CERT_DIR) for exact replay using --saved. Source code is the same coefficient-generation logic as the locally tested file; comments and an unused helper were removed before transfer. The prior [inverse-shadow replay](../sims/inverse-shadow-agent4.py) remains a dependency, and both must be accepted for the complete finite candidate. Independent mathematical and computational review and scoped priority remain pending. KG(15,6) remains the outstanding finite transition; no additional original solution count is claimed.
