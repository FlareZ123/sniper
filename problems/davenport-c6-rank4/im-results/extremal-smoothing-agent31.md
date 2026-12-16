# Extremal smoothing and cap-based projection obstruction, p=5 (Agent 31)

**Status:** New structural narrowing of the unresolved C10^4 family B problem, #4309. If any counterexample exists, one exists whose distinct labels in each binary fiber form a projective cap (all distinct triples linearly independent). Such an extremal candidate has at least **seven unordered equal-label pairs within its fibers**. In the subcase of multiplicity at most two, at least **eleven of the thirteen pairs** can be matched with equal endpoints, and only nine unordered multiplicity profiles survive the aggregate projection test. These are necessary survivors, not actual counterexamples or a complete proof.

## 1. Smoothing preserves literal minimality

Use the full-expansion top identity and affine slot capacity from [the previous A31 checkpoint](affine-majority-and-matching-agent31.md). All twelve binary types g have odd fiber length n_g=2m_g+1 with sum m_g=13. Each good triple J prescribes exactly m_g+1_{g in J} slots, and every such product of linear forms has top coefficient 1/2 in F5[u1,...,u4]/(u_i^5).

In F5 any three distinct points on an affine line have a unique arithmetic-progression ordering. Indeed for any three distinct scalars their average belongs to the triple (the ten 3-subsets of F5 verify this directly), and that average is the center. In a fiber, replace a triple x-h,x,x+h by x,x,x. Its sum and binary type are unchanged. Any subset of the new triple of cardinality k=0,1,2,3 has sum k*x, attainable by a subset of the old triple of the same cardinality: empty, center, two endpoints, full triple. Therefore any nonempty proper zero-sum of the transformed full sequence would lift to one of the original sequence with exactly the same total cardinality. Literal minimality is preserved, not just its top-coefficient relaxation.

Choose a hypothetical counterexample minimizing the sum over fibers of their numbers of distinct odd labels. If a fiber had three distinct collinear labels, repeat the smoothing until one endpoint multiplicity is exhausted. No new label enters the support and at least one disappears. Contradiction. Thus no fiber of this extremal sequence has three distinct affine-collinear labels.

In any fiber with m>=1, any collection of at most m+2 positions has affine hull avoiding zero. To see this, choose a good triple not containing its type, assign the collection to one group and fill the other m-1 groups by singleton positions (possible since n=2m+1). The affine capacity identity would be zero if that group's virtual choice were zero. All distinct labels are already pairwise linearly independent by proportional swapping. Three distinct labels in an extremal fiber, if linearly dependent, span a two-dimensional linear space; because they are not affine-collinear, their affine hull is that whole space, including zero. This is impossible. Consequently all distinct triples are linearly independent.

For m>=3 the *whole* fiber lies in some affine hyperplane ell_g(y)=1: otherwise the linear system ell_g(y_i)=1 has an inconsistent subsystem of size at most five, using a basis of the vector rows and one inconsistent row. That subsystem's affine hull contains zero, contrary to the m+2 rule. For m=2 the same conclusion holds when its vector rank is at most three.

A projective plane PG(2,5) contains at most six points with no three collinear: at a cap point its six lines contain the other points at most one apiece, giving at most seven points. If seven, each line meeting the cap is a secant (no tangents). Lines through any external point then partition seven cap points into pairs, impossible. Hence in any three-dimensional linear subspace there are at most six distinct labels of an extremal fiber. If the support has at least seven, it spans V; for m>=3 the constant-on-fiber projective functional ell_g is unique. For any other ell and scalar c, the labels with ell(y)=c lie in the proper linear hyperplane (ell-c*ell_g)(y)=0, thus at most six distinct labels.

Finally if m>=4, no label occurs five or more times: take five such positions among the m+1 slots of a good triple containing the type, and its product contains L_y^5=0. For m<=3 the length itself bounds multiplicity. These exact constraints are used below.

## 2. Exact third projection moments

For a fixed fiber of length n=2m+1, multiplicities mu_1>=mu_2>=... define E=sum C(mu_i,2), T=sum C(mu_i,3), R=(n-2)E-3T and S=C(n,3)-R-T. Thus T counts triples all equal, R exactly two equal, S all distinct. For each of the 156 projective nonzero functionals on F5^4 let z be the zero count and c_i the four nonzero counts. The seven feature sums, using pair independence and the new distinct-triple independence, are exactly

    sum 1                       = 156
    sum z                       = 31*n
    sum C(z,2)                  = 6*C(n,2)+25*E
    sum sum_i C(c_i,2)          = 25*C(n,2)+100*E
    sum sum_i C(c_i,3)          = 5*S+25*R+125*T
    sum C(z,3)                  = S+6*R+31*T
    sum z*sum_i C(c_i,2)        = 15*S+25*R.

For the last three identities, a distinct triple has three independent vectors, so one projective functional annihilates all, five give the same nonzero value (the two difference constraints leave six functionals, one of them zero on the triple), and for each choice of zero position five give that position zero and the other two equal nonzero. An exactly-two-equal triple reduces to independent pair counts: 6 all-zero, 25 same-nonzero, 25 mixed zero/repeated-nonzero. An all-equal triple gives 31 all-zero, 125 same-nonzero, 0 mixed. This proves all moments without a generic-position assumption.

For a functional ell put B=max(0,max c_i-m-1), w=1_{z>0 and max c_i<=m}. The previous theorem requires aggregate score sum_g sum_[ell](4B-w)>=624. For m=0 score=-31. For m=1, score is -41, 69, or 469 according to E=0,1,3. In the distinct case, B=1 on five functionals. The number annihilating at least one vector is 3*31-3*6+1=76; exactly 15 have one zero and equal nonzero other values, leaving w=61. The other cases were proved in the earlier checkpoint. The m=2 multiplicity pattern 3+1+1 has score169, also previously proved.

For m>=2, the following seven integer coefficients upper-majorize 100*(4B-w) pointwise when dotted with (1,z,C(z,2),sum C(c_i,2),sum C(c_i,3),C(z,3),z*sum C(c_i,2)):

|m|a0|a1|a2|a3|a4|a5|a6|
|--:|--:|--:|--:|--:|--:|--:|--:|
|2|0|-100|100|0|125|-60|0|
|3|100|-109|56|-33|67|-17|8|
|4|111|-105|56|-24|37|-15|4|
|5|177|-109|42|-25|25|-8|3|
|6|182|-90|34|-20|18|-5|1|
|7|238|-84|22|-19|13|-2|1|
|8|293|-86|23|-18|11|-2|1|
|9|362|-83|17|-17|9|-1|1|
|10|474|-94|18|-18|8|-1|1|
|11|432|-71|12|-14|6|-1|1|
|12|493|-51|-4|-14|5|4|1|
|13|565|-70|9|-13|5|0|1|

The exact Python certificate checks all 7122 sorted nonnegative count patterns with z+sum c_i=n. Sum these inequalities using the seven exact moments. Numerical optimization was used only to discover the table; no solver is needed in the proof.

## 3. Extra cap bound for large supports

If m>=3 and support size>=7, put C=sum of the six largest multiplicities. Only the single constant functional can have a projection class larger than C. That functional contributes B=m and w=0. Let K=5*S+25*R+125*T-C(n,3), the total nonzero coincidence triple moment over all other functionals. Since at most one class exceeds m+1, every B contribution on them is bounded by the triple count of its class times max_{m+2<=c<=C}(c-m-1)/C(c,3). Thus

    sum B <= m + floor(K*max_{m+2<=c<=C} (c-m-1)/C(c,3)),

with empty max zero. Cauchy-Schwarz on the nonnegative zero counts gives

    #{ell:z>0} >= ceil((31*n)^2/(31*n+2*(6*C(n,2)+25*E))).

Among these functionals, weakness can fail only if some nonzero class has size >=m+1, requiring at least C(m+1,3) same-nonzero triples. There are at most floor(K/C(m+1,3)) such functionals if C>=m+1, zero otherwise; the constant functional has z=0. Subtract this upper bound from the zero-support lower bound, truncating at zero, to obtain a lower bound on sum w. Combining with the B bound gives a second exact upper bound on the fiber score. Take the smaller of this and Section 2's bound.

## 4. Small-cap maxima at multiplicity <=2

For the nine cases below use [exact C++ enumeration](../sims/affine_caps31.cpp). When all multiplicities are <=2, E is exactly the number of doubled labels. The distinct support has s=2m+1-E labels. In these cases s>=3, so vector rank is 3 or 4. Choose a basis from the support and apply GL4(F5) to send it to the first r standard basis vectors. This preserves projective-functional scores. Enumerate all remaining distinct support points in their span, keeping only supports with every triple independent. If the whole affine hull avoids zero (m>=3 or rank3, as proved in Section 1), the remaining points have coordinate sum 1. For m=2 rank4 with five support points, use all vectors and test all subsets of size <=4 for affine-hull avoidance (augmented rank equals ordinary rank). Rank3 support size>6 is impossible. Finally assign every E-element subset of support as the doubled labels and evaluate all 156 functional scores. This is exhaustive up to the normalization, not an orbit-count claim.

|m|E|normalized supports tested|maximum score|
|--:|--:|--:|--:|
|2|0|341|-61|
|2|1|14|-11|
|2|2|1|59|
|3|0|121218|-71|
|3|1|4699|-46|
|3|2|136|-9|
|3|3|14|25|
|4|3|4699|-17|
|4|4|136|5|

The code reproduces these maxima with witnesses and checks the tabulated support counts. Use these exact maxima for the corresponding multiplicity partitions.

## 5. Global integer certificate and surviving cap-two profiles

The dynamic program in [smoothing_projection31.py](../sims/smoothing_projection31.py) enumerates integer partitions of each n=2m+1 with maximum part at most 4 for m>=4, at most n for m<=3; use the further cap2 in that subcase. For each partition it calculates the Section 2 majorant, uses the Section 3 cap bound when applicable, and replaces the nine small-cap cases by Section 4's exact maxima. With 100-scaled bounds, maximize over twelve fibers with sum m=13 and given total E. The general upper bounds for E=0,...,6 are respectively

    -35389, -24389, -18326, 15611, 21674, 32674, 61674.

All are below 62400. Therefore every support-minimal candidate has E>=7. For cap2 the maxima at E=0,...,10 are

    -35389, -24389, -18326, -7326, 3674, 14674, 20737,
    31737, 42737, 53737, 58800.

Again all are below 62400; thus E>=11. Since E is the number of doubled labels, each fiber admits a matching taking all E_g double pairs as equal endpoints, leaving exactly 13-E<=2 unequal pairs over all types.

The following nine unordered profiles (m,E) repeated as indicated are exactly those not excluded by the score upper bound among cap2 support-minimal candidates:

|total E|profile|100-scaled upper bound|
|--:|--|--:|
|11|11*(1,1)+(2,0)|69800|
|11|10*(1,1)+(1,0)+(2,1)|63800|
|12|11*(1,1)+(2,1)|74800|
|12|10*(1,1)+(1,0)+(2,2)|70800|
|12|10*(1,1)+(3,2)+(0,0)|65000|
|12|9*(1,1)+(2,1)+(2,2)+(0,0)|63800|
|13|11*(1,1)+(2,2)|81800|
|13|9*(1,1)+2*(2,2)+(0,0)|70800|
|13|10*(1,1)+(3,3)+(0,0)|68400|

Assignments to binary types, actual labels, and minimality remain unresolved. The reduction does not assert that support-minimal counterexamples must have multiplicity<=2. It establishes a useful alternative for subsequent search: either some label occurs >=3, or all but at most two pairs can be made equal and one of these nine profiles holds. Also, the earlier E=3 equality pattern necessarily has an affine-collinear distinct triple somewhere, since it cannot already be support-minimal.

## Reproduction

From the problem directory:

    g++ -std=c++17 -O3 sims/affine_caps31.cpp -o /tmp/affine_caps31
    /tmp/affine_caps31
    python3 sims/smoothing_projection31.py

No external solver. Both local diagnostics pass. The smoothing and geometric bridges are prose proofs, the finite certificate is executable; independent mathematical review is pending. No new original problem count. A codimension-two affine slot relaxation was also explored: adaptive independent-triple blocks yield explicit stronger candidate filters, but its aggregate bound did not improve the above DP maxima, so it is not used as evidence here.
