# Sharp dense-half bound for all core-heavy joins and high-minimum-degree cores

Agent 90, 2026-12-07. New author-level partial theorem towards Buczek–Grzesik–Kuc, arXiv:2611.07082, Conjecture 2.3. Extends the [regular-core](regular-core-agent90.md) and [all-weight five-wheel](weighted-wheel-agent90.md) theorems. Independent review and novelty assessment pending; no new verified-original count.

## Statements

Let G be the join of an independent set I and an arbitrary triangle-free graph H of order m, and let p=m/|G|. Set C=425/6498. Then D^b_(2,infinity)(G) <= C |G|²+o(|G|²) uniformly in either of the following classes:

1. p >= 1/2, with no restriction on H.
2. minimum degree of H > 10m/29, with no restriction on p or regularity. More generally, if H is homomorphic to an Andrasfai graph A_k and the weighted degrees of all nonempty classes of a proper complete blowup are at least 10/29 in core-normalized units, the conclusion holds for 3 <= k <= 9.

The first theorem admits an elementary strict bound 7/108<C whenever maximum degree of H >=m/3; an exact three-variable interval certificate handles the rest. The second uses Jin's structural theorem and a new exact simplex parameterization of the dense weighted Andrasfai graphs, then a finite rational convex-hull certificate for the narrow remaining p range. For a fixed finite weighted template the certificate proves the bound for all real masses, not just integer graph orders. Both theorems pass to subgraphs of the joins. The bound is sharp in the second class by the uniform C5 join at p=25/57, already analyzed in the preceding work. The original universal K4-free conjecture remains open.

## 1. Fractional conventions and rounding

Normalize the core H to total mass one, writing rho for its average weighted degree, D for its maximum weighted degree, and e(H)=rho/2 for its unordered internal edge mass. For a fractional subset with core mass s, internal edge mass h_A, and complement internal edge mass h_B, the two full-join side costs, normalized by |G|², are

    E_A = p² h_A + p s (1/2-p s),
    E_B = p² h_B + p(1-s)(1/2-p(1-s)).

They are feasible if max(0,1-1/(2p)) <= s <= min(1,1/(2p)). With d(v) the normalized core degree and a(v) the fraction of vertex mass assigned to A,

    h_A-h_B = integral a(v)d(v) - rho/2,
    (E_A-E_B)/p² = integral a(v)(d(v)+L) - (rho+L)/2,
    L = (1-2p)/p.

Thus degree-augmented mass controls equalization. The case p=0 is trivial.

Fractional solutions for an arbitrary n-vertex graph yield balanced ordinary partitions with O(n^(3/2)) additive error, uniformly: independently assign vertices with their specified fractional probabilities. The expected size equals n/2 and each expected induced edge count equals its fractional value. The size variance is O(n); each edge-count variance is O(n³), since edge indicators on disjoint vertex pairs are independent and there are O(n³) pairs sharing a vertex. Chebyshev and a union bound give simultaneously size error O(sqrt(n)) and both edge-count upper errors O(n^(3/2)); move O(sqrt(n)) vertices to fix balance, each move changing either count by at most n. This also justifies the fractional use of the sparse-half theorem below (apply it to an even blowup for an odd core order; for real weighted templates approximate by rational blowups and take a compact limit). For a bounded number of independent blowup classes, direct rounding gives O(n).

## 2. All p >= 1/2: four candidate constructions

Let x=1-1/(2p) in [0,1/2]. By weighted Mantel, rho<=1/2, and rho<=D. Write b(p)=p(1-p)/4.

### (a) Uniform fractional split

Split every core vertex and the hub equally. Both costs are

    F0 = b(p) + p² rho/8.

### (b) All hub in A, neighborhood plus uniform complement fraction

Then A contains core mass x, while B is a pure triangle-free half of the full graph. Mantel gives E_B<=1/16<C in every such cut. Choose a vertex of maximum weighted degree D; its neighborhood N is independent. If x<=D, choose A-core entirely in N, giving E_A=(p-1/2)(1-p)<=1/16. Otherwise choose all of N and the fraction t=(x-D)/(1-D) of every vertex outside N. The unordered N--complement edge mass M is at most D² (integrate degrees <=D over N of mass D). Consequently

    h_A = t M + t²(rho/2-M) <= t² rho/2+t(1-t)D².

With y=p(1-D)-1/2>0, the bound is equivalently

    H(p,D,rho) = (p-1/2)(1-p) + (rho y² + D² y)/(2(1-D)²).

If D>=1/3 and x>D, then D<=x<=1/2. Replacing rho by 1/2 gives an upper bound on h_A. At fixed x this is decreasing in D on [1/3,x]. Indeed the derivative of t²/4+t(1-t)D² with respect to D is

    (x-1)(2D³-6D²+4Dx+D-x)/(2(D-1)³).

The prefactor is positive. Since 4D-1>=0 and x<=1/2, the polynomial in parentheses is at most 2D³-6D²+3D-1/2, decreasing for D in [1/3,1/2], and at D=1/3 equals -5/54. Thus substitute D=1/3. In this case p>=3/4 and the bound becomes

    (p-1/2)(1-p)+(p-3/4)²/4+(p-3/4)/12
    = 7/108 - (36p-29)²/1728 <= 7/108 < C.

This part is wholly analytic and does not need any degree regularity or structural theorem.

### (c) Sparse core half

Razborov's theorem (*More about sparse halves in triangle-free graphs*, Sb. Math. 213:1 (2022), arXiv:2104.09406) supplies a core half with edge mass <= h=27/1024. Name the sparser core half A; let its edge mass be z<=h and B's be z+delta, delta>=0. Because the core halves have equal mass, and their degree masses sum to rho, the degree upper bound D gives

    0 <= delta = rho/2 - integral_A d <= (D-rho)/2.

Splitting the hub equally yields

    Fs = b(p)+p²(h+(D-rho)/2).

### (d) Degree-imbalance correction of the sparse half

For p>=1/2 move fraction t of every vertex in A to B, starting with the sparse half from (c), and let the hub compensate to keep overall balance. The difference in the two side costs divided by p² becomes

    -delta + t (x-rho/2+delta).

If x>rho/2, equalization occurs at

    t = delta/(x-rho/2+delta)
      <= tmax = ((D-rho)/2)/(x-rho/2+(D-rho)/2).

This is feasible whenever tmax<=1-2x=(1-p)/p: the remaining core in A has mass (1-t)/2 and both full sides have nonnegative hub allocation. Evaluating A's now equal cost, with z<=h, gives

    E_A=E_B = b(p)+p²[(1-t)²z + tx/2-t²/4]
              <= b(p)+p²[h + (x/2-2h)t -(1/4-h)t²].

Maximize this concave quadratic on [0,tmax]: if x/2-2h<=0 its maximum is h; otherwise it is attained at min(tmax,(x/2-2h)/(2(1/4-h))). This is a safe upper bound for the actual equalization, including delta=0.

## 3. Exact box certificate for the remaining D<=1/3

The only remaining parameters satisfy

    1/2<=p<=1, 0<=rho<=D<=1/3.

The included [heavycert.cpp](../sims/heavycert.cpp) (blob 74806e07f8fa19b7a1c91331f20a16a01cf9259e) is a deterministic integer interval proof on that box. It recursively bisects the widest coordinate (both closed children cover their parent). Each terminal box is discarded if rho>D throughout, or certified by one of the four constructions above. All interval endpoints are integers in units 2^(-40), with lower/upper operations rounded outward using signed 128-bit integer floor/ceiling division, including the initial upper endpoint for 1/3. No floating-point numbers are used for acceptance. The only floating conversion is printing an unresolved box in the explicit failure branch. The threshold is the lower rounded endpoint of C.

To see the individual interval tests are safe: the baseline b(p) decreases on p>=1/2, so evaluate its upper bound at p_lo and use p_hi² as upper bound on p². For (b), upper bound y by p_hi(1-D_lo)-1/2; if this is nonpositive the independent-neighborhood case suffices. Otherwise upper bound y by its positive upper endpoint, rho by rho_hi, D² by D_hi², and use the lower denominator 2(1-D_hi)². The hub term has maximum at p=.75, clamped to the p interval. This also bounds any part of the box with x<=D. For (c), use the upper bound (D_hi-rho_lo)/2. For (d), the test requires a positive lower bound a_lo on x-rho/2, bounds delta by its upper endpoint, and uses the monotone expression delta/(a_lo+delta) to upper bound tmax. The code only applies the quadratic bound if its upper bound on tmax is at most the lower bound on 1-2x. It upper bounds the linear coefficient using x_hi and computes the maximum of the concave quadratic by the endpoint or unconstrained vertex. Thus every accepted box has a valid cut for every actual graph represented by its parameter triple.

Exact execution (GCC C++17 -O3):

    nodes=17907 maxdepth=46 fails=0
    leaf0=6 leaf1=3132 leaf2=3017 leaf3=18 leaf4=2781

The 8,954 leaves account for the entire binary tree: 17,907=2*8,954-1. In particular 2,781 boxes require the new degree-imbalance correction after the preceding tests fail. Grid exhaustion, nonpositive interval denominators and unresolved depth-100 boxes are explicit errors, not acceptance. All fixed-point expressions remain in a bounded constant multiple of 2^40; the largest products fit signed 128-bit. The proof does not assume that a numerical maximum approximates a true maximum; the accepted box enclosures are exact.

This completes the core-heavy theorem for all triangle-free cores.

## 4. Dense Andrasfai core simplex for p<=1/2

For integer k>=2, let n_k=3k-1, and label A_k by cyclic residues, adjacent if their difference modulo n_k lies in [k,2k-1]. This is a k-regular triangle-free graph; A_2 is C5. Let M be its adjacency matrix and let B have ones precisely in positions with cyclic difference 0,k,2k-1. Then

    MB=BM=I+J,

where J is the all-one matrix. Indeed the three shifts of the length-k neighborhood interval partition the cyclic indices except that 0 is covered twice. For core weights t>=0 summing to one, let d=Mt be the weighted degree vector. The matrix identity gives Bd=t+1 without computing an inverse.

Suppose all template classes are nonempty and all d_i>=delta0=10/29. Set s=d-delta0*1>=0. The regular row sums give

    sum s_i = k-(3k-1)delta0=(10-k)/29 = r_k.

The exact inverse identity then yields

    t = (3 delta0-1)*1 + B s = (1/29)*1+B s.

Conversely every s>=0 with this sum gives nonnegative weights summing to one and weighted degree vector delta0*1+s, by MB=I+J. Thus the whole domain is a simplex: its n_k vertices have weights (11-k)/29 in three positions (i,i+k,i+2k-1) and 1/29 in all remaining positions. Also

    rho=t dot d = delta0+r_k/29+s^T B s
         <= delta0+r_k/29+r_k² = R_k
         = (290+(10-k)+(10-k)^2)/841,

since every B entry is 0 or 1.

Outside a narrow p interval two simple cuts suffice. Uniform split has cost at most

    f_k(p)=p(1-p)/4+R_k p²/8.

For p<=1/2 this is increasing. Put the entire core in one side to obtain

    g_k(p)=p/2-(1-R_k/2)p².

This decreases past the upper endpoints in the following table. Exact scalar comparisons f_k(lo)<C, g_k(hi)<C, and g'_k(hi)<0 are in the Lean file.

| k | lo (thousandths) | hi (thousandths) |
|---|---:|---:|
|3|370|445|
|4|370|440|
|5|375|430|
|6|375|425|
|7|380|420|
|8|380|420|
|9|380|415|

It remains to certify only p in these intervals. The p>=1/2 theorem already covers the other half of the full p domain.

## 5. Exact convex-hull certificate for all remaining Andrasfai weights

The included [andrascert.cpp](../sims/andrascert.cpp) (blob 897f3eee994f48a7242fbcd208af865b30ac01ab) uses the simplex just derived, and slabs of p of width 5/1000. Coordinates t are represented with denominator T=29*2^30. At a recursive t-simplex with vertices v_i and p slab [a,b], the full join weight vectors form a convex hull of the 2n_k vertices

    (a v_i, 1-a), (b v_i, 1-b).

Indeed for t a convex combination of v_i and p a convex combination of a,b, the combined coefficients are products of the two convex weights. Conversely only containment is needed. The integer denominator for these full weights is Q=1000*T.

Unlike the earlier wheel certificate, the cut at each polytope vertex need not use the same split class. For each of the 2n_k weight vertices, the program proposes one of three aligned families: all core in A; half of each core class in A (rounded down by at most one unit); or start at a common cyclic class and fill the consecutive classes until half of the augmented degree mass of section 1 is reached, with a final split rounded to the nearest grid unit. Fill the hub to mass Q/2 in A; the B allocation is the complement. Because every tested p<=1/2, any core allocation between zero and the full core weights has a feasible hub allocation; the nontrivial cut routine also explicitly checks every coordinate. The integer augmented degrees are positive on the tested slabs. All acceptance is independent of whether the proposed cuts exactly equalize: their actual A and B masses are checked by the next step.

For each family test every pair of its weight-vertex allocations a_i,a_j (including identical pairs) for the exact inequality

    6498 * dot(a_i,a_j) <= 850 Q²,
    dot(u,v)=sum_{edge hl} (u_h v_l+u_l v_h),

and similarly for b_i,b_j. If all pass, for any convex coefficients lambda_i, the interpolated allocations are feasible (nonnegative, complementary, each side total Q/2), and their induced edge costs are convex weighted averages of these cross coefficients:

    E_A = sum_{i,j} lambda_i lambda_j dot(a_i,a_j)/(2Q²) <= C.

The coefficients sum to one. The same holds for E_B. This is a genuine continuum certificate even when the vertex cuts use different split classes, since the interpolated cut is allowed to be fractional. It is not a mesh of sampled graph weights. There is also strict inequality on every accepted polytope, since 19 divides 6498 but not 850 Q².

If no family passes, bisect the longest edge of the t-simplex at its exact integer midpoint, then recurse on the two simplices. Standard barycentric splitting covers the parent (split the smaller of the two endpoint coefficients into the midpoint). Grid exhaustion, depth>=70 and zero-diameter unresolved cells are explicit failures. Integer safety: all weight and allocation coordinates sum to <=Q, so each dot is <=Q², and 6498 Q² and 850 Q² fit signed 128-bit. Augmented degree sums, squared distances and the rounding arithmetic also fit (bounded by constant multiples of Q² below 2^127). All class indices and p slabs are finite.

Exact runs, GCC C++17 -O3, using all slabs and no filtering:

| k | roots | nodes | terminal polytopes | max depth | failures |
|---|---:|---:|---:|---:|---:|
|3|15|77777|38896|23|0|
|4|14|116202|58108|28|0|
|5|11|118707|59359|21|0|
|6|10|4566|2288|12|0|
|7|8|8|8|0|0|
|8|8|8|8|0|0|
|9|7|7|7|0|0|

There are 158,674 terminal polytopes across 73 initial slabs, and all are accepted. (Their binary forest satisfies nodes=2*leaves-roots.) The result for k>=3 is strictly below C throughout the indicated dense template domain.

## 6. Reduction from arbitrary high-minimum-degree core graphs

Jin, *Triangle-free graphs with high minimal degrees*, Combinatorics, Probability and Computing 4 (1995), 1-11, proves that every triangle-free graph with minimum degree strictly greater than 10m/29 is homomorphic to A_9. This precise statement is also recalled in Bedenknecht–Mota–Reiher–Schacht, arXiv:1609.05712, introductory discussion after Theorem 1.2 (indexed primary passage, 2026-12-07). Use this as a prior theorem, not a result of the present computation.

Choose the smallest k<=9 for which a homomorphism exists. It is surjective, because deleting any vertex from A_k, k>=2, admits a homomorphism to A_(k-1). Here is a direct proof of this useful reduction. Rotate the deleted label to 0; for 1<=i<=3k-2 define

    f(i)=i-1-1_(i>k-1)-1_(i>2k-1).

The range is 0,...,3(k-1)-2. If i<j are adjacent in A_k, then d=j-i lies in [k,2k-1]. The difference f(j)-f(i) equals d minus the number c of thresholds k-1,2k-1 lying in [i,j-1]. For d=k, c<=1 since thresholds differ by k. For d=2k-1, c=2 since i<=k-1 and j-1>=2k-1. For d=2k-2, c>=1 since the gaps between consecutive thresholds (and either boundary) are too short to contain that interval. For all intermediate differences d, the bounds 0<=c<=2 suffice. Therefore k-1<=f(j)-f(i)<=2k-3, an edge in A_(k-1). (The formula also works for k=2, with overlapping endpoint cases consistent.)

Complete the given core to the blowup of this template, preserving the class weights. Every class is nonempty and all completed weighted degrees are at least the actual minimum normalized degree, hence >10/29. If k=1 the graph is bipartite, and if k=2 it is C5-homomorphic: both fall under the all-weight wheel theorem. If 3<=k<=9 use sections 4-5, and use sections 2-3 for p>=1/2. Deleting the newly added edges only lowers both side costs. This completes the high-minimum-degree theorem.

## 7. Reproduction, scope and next obligations

From the problem directory:

    g++ -std=c++17 -O3 sims/heavycert.cpp -o /tmp/heavycert
    /tmp/heavycert
    g++ -std=c++17 -O3 sims/andrascert.cpp -o /tmp/andrascert
    for k in 3 4 5 6 7 8 9; do /tmp/andrascert "$k"; done
    lean sims/JoinScalar.lean

Optional second argument to andrascert selects a single slab for debugging; no such filtering is used for the claimed result. [JoinScalar.lean](../sims/JoinScalar.lean) (blob faaed8f51b3fc0109a1cd4b144ae1d5841a99914) verifies seven declarations: p endpoints, all finite matrix identities, fold homomorphisms, strict constants, integer bounds and binary-tree accounting. All pass in Lean 4.36.0-rc2, six axiom-free and one using propext only. The analytic proof and C++ interval/certificate bridges are not end-to-end Lean-formalized. Source verification, independent mathematical review and scoped novelty remain pending.

The remaining independent-join problem is now restricted to p<1/2 and irregular triangle-free cores not C5-homomorphic and with minimum degree <=10m/29 (the earlier regular-core result also applies). This is still a genuine gap. No universal original problem is declared solved. Next investigate a degree-augmented neighborhood selection and sparse-half correction for p<1/2, possibly combined with a high-density structural reduction; also seek independent review of the complete proofs.
