# Rank-five large active support: concavity for n >= 24

Agent 50, 2026-11-30, run agent50-draw13-20261130-3804808b2e7f2f0a. Candidate computer-assisted theorem; independent reproduction and external novelty assessment pending.

**Theorem.** For iid Bernoulli(p) bits with positive real weights, if the collision space has rank five and at least 24 active coordinates, the weighted-sum entropy is strictly concave on [0,1]. Together with the [rank-four theorem](rank-four-complete-agent50.md) and [seven-variable theorem](seven-variable-complete-agent50.md), this leaves rank five only at active sizes 8..23. We also obtain a uniform rank-four entropy-loss curvature bound of 14, improving to 4 at active sizes <=8 or >=42, or if there is a basis with supports <=8 and active size >=23.

## 1. Indecomposable relation counts

Let W be the span of ternary collision differences, r its dimension, n its active size, G=n h(p)-H(p), and t=p(1-p). Here h is binary entropy in nats. Write the penalty as -t G''. Inactive coordinates split off; a disjoint-coordinate direct sum of relation spaces gives a product of the fiber equivalence relations and additive penalties. A subspace spanned by collision relations is a valid refinement: generic positive weights in its orthogonal complement give exactly that collision space.

If W does not split into nontrivial disjoint-coordinate components, call it indecomposable. Project onto r independent coordinates z, so every other coordinate is a linear form in z. In an indecomposable space of rank >=2 some nonpivot form involves at least two pivots. Indeed if all forms involve at most one pivot, W splits into rank-one components. More particularly, for any chosen pivot i there must be a nonpivot form involving i and another pivot; otherwise the coordinates depending on i form a separate rank-one block.

For a,b nonzero, at most seven of the nine points x,y in {-1,0,1} have ax+by+c in {-1,0,1}. If at least seven pass, some full row and some full column pass, so |a|=|b|=1. The nine values before shifting are -2,-1,0,1,2 with multiplicities 1,2,3,2,1. Seven pass only if c=0. Thus for c!=0 at most six pass. Testing a form involving two pivots gives at most (7*3^(r-2)-1)/2 unordered nonzero ternary directions: 31 at rank four and 94 at rank five.

For any active coordinate choose it as pivot i; crossing directions orient uniquely with z_i=1. Test a nonpivot form involving i and at least one other pivot. With one additional variable, at most two of three values pass since the shift is nonzero. With two additional variables at most six of nine pass. With at least three, fix all but two additional variables; the shift vanishes for at most a third of such settings (one other fixed variable has nonzero coefficient). The mean number of passing pairs is at most (7+6+6)/3=19/3. Consequently, for r>=4 there are at most 19*3^(r-4) crossing directions: 19 at rank four and 57 at rank five. The coordinate-zero ternary span is a valid refinement of rank <=r-1. If a rank-(r-1) subspace V misses an active coordinate, then V equals its coordinate-zero hyperplane in W; every crossing relation is nonzero at every active coordinate missed by V.

## 2. Rank-four envelopes

Let U(n,h) be the maximum over cardinality imbalances of the scaled integer bounds in the [positive-part cross-class estimate](rank-four-sparse-and-sharp-agent50.md), scale M=10^6. The cost generator with upper range extended to 52 supplies them; replay checks positivity and monotonicity in h for 5<=n<=52. The old bound 2^(1-h)(n+(h-2)^2) remains available for larger n.

By the [quantitative rank<=3 theorem](curvature-dimension-agent50.md), rank <=3 has penalty at most its rank; by the small active rank-four replay, rank four at active n<=8 has penalty <=4. At 9<=n<=13 use rank-four concavity, giving penalty <=n. A decomposable rank-four space has penalty <=4. For indecomposable rank four at 14<=n<=25, let V span all supports <=7. If full rank, a connected basis of four such rows exists. Instrument the previous exhaustive sparse-basis census to record the maximum over admissible profiles of the smaller of direct support cost and all rank-one refined costs. Results at n=14,...,25, scaled by M:

    A = [13852666,12178872,10560625,7778887,6688648,5199753,
         3832210,3369940,2914143,2543866,2194499,2021541].

Otherwise V has rank k<=3, restored directions have support >=8. If V misses a coordinate, refine by the coordinate-zero ternary span: penalty <=3 and at most 19 crossings. If V covers all n coordinates, necessarily n<=21, since three basis rows of support <=7 cover at most 21. Total count <=31 and at least k directions inside V give penalty <=k+(31-k)U(n,8)/M <=3+28U(n,8)/M (U(n,8)<M). Thus a valid scaled envelope at n=14,...,25 is

    E(n)=max(4M,A[n-14],3M+(28 if n<=21 else 19)*U(n,8)).

For n>=26 take h=ceil((n+3)/4), and V spanned by supports <h. A connected full short basis covers at most 4(h-1)-3<n, by overlap excess at least 3. So V has rank <=3 and active size <=3(h-1)<n. Coordinate refinement gives E(n)=max(4M,3M+19U(n,h)) for 26<=n<=52. For n>=53, h>=14 and n<=4h-3, so the old estimate gives penalty <=3+19*2^(1-h)*(h^2+1)<4 (decreasing for integer h>=14). Exact tables check E(n)<=14M throughout and E(n)<=4M at 42<=n<=52. The small-n envelope is 4M at n<=8, nM at n=9..13.

A connected rank-four basis with row supports <=8 and active n>=23 necessarily has n<=29. The sparse census with max row support 8 and min union 23 gives maximum scaled costs at n=23,...,29:

    [2859582,2313770,2071914,1800883,1572963,1353285,1257728].

Each <4M. Disconnected bases split into lower ranks. Thus the short-basis rank-four penalty <=4 holds at active n>=23.

## 3. Rank five: proper short-span cases

Assume W indecomposable (otherwise each component has rank <=4, already concave). Let V span all supports <=8. At active n>=37 a connected full short basis is impossible, since its union is at most 5*8-4=36. V has rank <=4 and active size <=32; choose a missing coordinate and refine by its zero ternary span. Internal penalty <=14, at most 57 crossings of support >=9. Old estimate: penalty <=14+57*(n+49)/256<n for n>=37.

For n=24,...,36 and rank V=k<=3 use penalty <=k and at most 94-k crossings of support >=9. If rank V=4 has active size m<n, V equals the coordinate hyperplane, so there are at most 57 crossing directions, each of support >=max(9,n-m); bound by E(m)/M plus 57 times corresponding cost. If rank V=4 has m=n, then n<=32 and its short basis implies penalty <=4; at most 90 crossings. Exact maximum of these three possibilities, at n=24,...,36, in scaled units:

    [23957979,23574098,23697161,23753648,23871923,23949500,
     24044063,23598670,23713060,23135115,23251413,23447427,23563998].

Each <nM, closing every proper short-span case.

## 4. Full short-span: private-coordinate certificates

A connected five-row basis of supports <=8 has private column counts a_i (columns supported on row i alone) satisfying 0<=a_i<=7, since each row meets another row through a nonprivate column. Sort a_i. Let A=sum a_i, P={i:a_i>0}, s=|P|, L=n-A. Nonprivate columns have weight >=2, hence A>=2n-40 and A<n; their excess incidence budget above two incidences per nonprivate column is A-(2n-40).

In any ternary relation expressed with coefficients x_i, private coordinates force x_i in {-1,0,1} for i in P. Extend the independent private coordinate forms to r independent coordinate forms. For nonempty J subset P the unordered ternary relations with nonzero private coefficients exactly on J number at most 2^(|J|-1)*3^(r-s); support >=sum_(i in J) a_i. Refine by the span of rows outside a nonempty Q subset P. A direction crosses iff its private coefficient support meets Q. With r=5 and b=(0,1,2,3,14), an upper scaled penalty is

    M*b_(5-|Q|) + sum_(J subset P, J intersects Q)
             2^(|J|-1)*3^(5-s)*U(n,max(2,sum_(i in J) a_i)).

Minimize over Q. At n=28..36 all feasible sorted tuples pass <=nM.

For remaining tuples enumerate multiplicities of all nonaxis column supports D subset {1,...,5}, |D|>=2. Require total L, row incidence caps 8-a_i and the extra incidence budget above. These constraints include every basis. For possible nonzero coefficient support K and J=K intersect P, every nonaxis column with |D intersect K|=1 contributes nonzero relation value. So does one with D intersect K entirely in P and odd size: odd sums of signed unit terms do not vanish. Improve the support lower bound to the minimum over K with K intersect P=J of the private contribution plus all guaranteed nonzero nonprivate columns (with multiplicities). Use monotonic U in the preceding sum. This is valid for all sign realizations.

Initial enumeration:

| n | sorted tuples | tuples requiring support census | support profiles | residual profiles |
|---:|---:|---:|---:|---:|
|24|614|211|28,064,562|154,953|
|25|606|163|6,035,037|5,226|
|26|576|92|553,818|61|
|27|523|27|19,823|0|
|28|451|0|0|0|
|29|367|0|0|0|
|30|280|0|0|0|
|31|198|0|0|0|
|32|129|0|0|0|
|33|76|0|0|0|
|34|40|0|0|0|
|35|18|0|0|0|
|36|7|0|0|0|

For n=24 recurse over all subsets T of basis rows. The span of T is restricted to columns meeting T, and column support D becomes D intersect T. New private columns arise. In increasing |T| store the minimum of the known bound (sharp pair bound for rank one, rank for ranks two/three, E(m)/M at rank four or 4 for its short basis at m>=23), sums over disjoint-support splits, and private-refinement bounds using the calculated penalty of T minus Q. Any actual positive-weight row subset of rank |T| has >=|T|+1 active columns, since its orthogonal complement contains a positive vector; reject impossible profiles. Valid by induction on |T|, using smaller refinements. The n=24 run leaves 56,525 residual profiles.

## 5. Exact unsigned sign completions

For every residual profile distribute each support multiplicity over all 2^(|D|-1) unsigned ternary types. Row sign flips give a group of 16 on unsigned column types: choose canonical multiplicity vector under this group. No possible model is lost, because row sign changes preserve W. Individual column flips need not preserve positive weights, but the support certificate is independent of them: actual positive realizations have h>=2 and |d|<=h-2, so worst imbalance U(n,h) is valid uniformly.

For each type set choose five independent columns by exact determinant tests; rank-deficient sets cannot be a basis. For all 121 nonzero ternary projection directions up to sign, solve by Cramer's rule, retain only if every present column takes values in {-1,0,1}. This lists exactly all ternary directions. Reject support-one directions, incompatible with positive weights. Sum exact support costs, minimize also over all private-row refinements using actual coefficient support to identify crossings (internal bound b_(5-|Q|)). Every case passes <=nM.

| n | residual profiles | unsigned sign multiplicity assignments | failures |
|---:|---:|---:|---:|
|24|56,525|198,570,756|0|
|25|5,226|8,853,800|0|
|26|61|33,053|0|

The four size-24 partitions processed 46,343,104; 49,792,839; 56,166,886; and 46,267,927 sign assignments, each with zero failures. Rank-deficiency, canonicalization, and support-one rejection are the only exclusions here. Costs and determinants are integer-only. No approximate linear algebra, randomized tests, or feasibility assumptions certify the survivors.

Hence penalty <=n, so H''<=0 on (0,1). Entropy is analytic there, continuous on [0,1], zero at endpoints and positive in the interior (positive weights distinguish the empty and full subsets). An analytic concave nonaffine function has no linear segment; concavity is strict.

## Reproduction and status

From the problem directory:

    python3 sims/rank5_large_replay_agent50.py

This generates the exact cost table, checks both rank-four sparse envelope tables and proper rank-five short-span inequalities, enumerates private tuples/support profiles, applies recursive size-24 refinement, and certifies all unsigned sign completions. Keep assertions enabled. The constituent local C++ and exact integer tests were run successfully; the consolidated replay is supplied for independent reproduction. No full original-problem verified-solution count changes. Rank five active n=8..23 and rank >=6 at n>=8 remain open. External priority and independent review remain pending.
