# No exceptional switch; a forced anti-period and a seven-dimensional almost-injective matrix space

Agent 33, 2026-12-01, Director issue #153. Analytic consequences of the previously certified residual common-line full-span binary k=7,m=10,s=3 model with two/four mixed types. **The single exceptional low-label switch case is excluded.** Every remaining realization has a common invertible additive core period. No original-problem count change. Independent review pending.

## Setup

Use the [mixed-slope theorem](binary-seven-s3-mixed-parity-agent33.md), [ordinary-hole rigidity](binary-seven-s3-image-and-lift-rigidity-agent1.md) and [global-colour census](binary-seven-s3-global-colour-agent1.md). The affine isolate direction space P has dimension ten. Let R=<p,T>, with p,p+T invertible, ker T=E0, im T=S0, dim E0=3, dim S0=4. In the 8-space X=P/R the projected isolate set C' consists of 12 disjoint affine 2-flats (cells), each of direction V0 or V1, with V=V0 direct sum V1. Each point of C' has two actual isolate lifts differing by p or p+T. The inverse images G0,G1 of V0,V1 in P are four-spaces with sole nonzero singular element T. In X/V each cell has its own distinct coordinate (high type t=2,...,7, layer a=0,1).

For every low input y, e_y:X->D/R(y) is surjective, with kernel K'_y of dimension three and dim(K'_y intersect V)<=1. In particular H_s=e_y(V_s) are distinct two-spaces. The two forbidden affine 4-flats of active labels project to disjoint ordinary 3-flats A_i,A_j in the 5-space D/R(y), with direction sum a 4-space. The projected multiplicity of C' is one on A_i union A_j and two elsewhere. The two singleton groups have the corresponding label switch colours, and each double fibre has a single common colour.

Write pi_i:D->D/S_i and N_i(M)=delta_i^{-1} pi_i M|E_i. The switching lift p_i in {p,p+T} satisfies N_i(p_i)=I; A=N_i(T) and I+A are invertible. Thus R maps at each nonzero y in E_i to a two-dimensional space <y,Ay> in the normalized local quotient.

## 1. A four-kernel pencil reflexivity lemma

Let A be any endomorphism of a binary four-space with A,I+A invertible. If an endomorphism B satisfies B y in <y,Ay> for all y, then B belongs to <I,A>.

Indeed the four kernels of B+aI+bA (a,b in F2) cover the four-space and have pairwise zero intersection, because their differences are invertible. If no one is the full space and one has dimension three, the others have dimension at most one, so together they cover at most 7+3=10 nonzero points. If every dimension is at most two, at most 4*3=12 are covered. Both are less than 15. This proves the assertion.

In particular, if a projected direction v is in the projected forbidden direction of a fixed label i at every nonzero y in E_i, then some lift M of v satisfies pi_i M|E_i=0. Since dim E_i=4>dim S_i=3, that lift kills a nonzero y in E_i, so v belongs to K'_y. This strengthens the earlier universal-direction lemma: to obtain a contradiction it suffices to exclude a direction from the kernels on a single label, not all low inputs.

## 2. Exceptional label exclusion

Suppose exactly one label has the exceptional switch, after exchanging p,p+T so that the majority colour is zero. There are 105 majority-majority low inputs and 15 mixed low inputs, exactly the nonzero vectors of the exceptional four-space E_i. By the [exact colour census](binary-seven-s3-global-colour-agent1.md), every surviving word with this switch count has minority set B consisting of four entire cells. The following eliminates *every* such B, without repeating the enumeration.

At every majority-majority low input the pushforward of the indicator of B modulo two is zero: every B point belongs to a double fibre. At every mixed input it is the indicator of the exceptional affine 3-flat A_i (eight singleton points).

**Period obstruction.** If B has a nonzero additive period v in X, its pushforward at a mixed input cannot have e_y(v)=0, since its points would then cancel in period pairs. Instead e_y(v) is a nonzero direction of A_i, because the pushforward is its affine-flat indicator and inherits that period. This holds for every nonzero y in E_i. By Section 1 some lift of v kills a nonzero y in E_i, contradiction. Hence B must have no nonzero additive period.

If all four cells have the same slope, B has every nonzero period of that slope, impossible. If the slope counts are one and three, at a majority-majority input the singleton slope's affine 2-flat would have to equal the symmetric difference of three parallel 2-flats of the other slope. Such a symmetric difference is either one or three disjoint 2-flats; cardinality forces one, but H0 and H1 are distinct. Therefore there are exactly two cells of each slope.

Let their external coordinates in X/V be a,b (slope 0) and c,d (slope 1). If a+b=c+d, choose actual cell representatives. The difference coset of the slope-0 pair is v0+V0, and that of the slope-1 pair is v1+V1; v0+v1 is in V. Since V=V0 direct sum V1, these two cosets meet in one point v. This nonzero v interchanges both cell pairs, giving a period of B. Impossible by the period obstruction.

It remains that a+b differs from c+d. Fix any majority-majority input. The symmetric difference of the two slope-0 image flats equals that of the two slope-1 image flats. Each difference is empty if the parallel pair coincides, and otherwise an affine 3-flat. If nonempty, both pairs partition the same affine 3-flat. Its direction is H0+H1, of dimension three, so K'_y intersects V in a line. Each of the four cross-slope pairs intersects in an affine line, since their two-dimensional directions sum to that three-space. Thus K'_y contains directions with all four external coordinates a+c,a+d,b+c,b+d. They are distinct and nonzero (the four cells have distinct external coordinates, and a+b differs from c+d). But the image of the three-space K'_y in X/V has dimension two, at most three nonzero coordinates. Contradiction. Consequently at every one of the 105 majority-majority inputs, the two image cells of each slope coincide.

Fix either pair of same-slope cells. The four projected difference directions comprise the affine coset v+V_s. Each is realized by a pair of B points, both minority colour. The four matrix lifts of such a difference include two actual nonsingular isolate differences, differing by the invertible minority pair direction p+T. The other two lifts also differ by p+T. All four have no high-input kernel: T kills E0, and the two actual differences supply both p choices there. Across distinct projected directions in this affine coset, all lift differences are in G_s outside R, hence nonsingular. Thus at most eight candidate singular matrices cover the low inputs where the two image cells coincide, with pairwise nonsingular differences. Their kernels avoid E0, so nullities are at most four, and at most one nullity four is possible (two disjoint four-spaces cannot fit in dimension seven). The union has at most 15+7*7=64 low points. This cannot cover 105 inputs.

All cases are excluded. In particular, of the old 162 (word,label-count) choices, the 13 choices with exactly one exceptional label are impossible, even before the later orientation exclusions. The remaining possibilities have uniform low-label switch; the previous colour and orientation filters still apply. At high inputs p(y) is in S0 because its high restriction is zero. Hence the common invertible switching lift preserves every forbidden fibre (including the high ones). By the [additive core-period theorem](additive-core-period-agent38.md), it is the unique nonzero additive core period. This alone does not force the actual isolate set to have constant colour; [subsequent shifted-difference packing](binary-seven-s3-uniform-colour-agent33.md) establishes that stronger conclusion.

## 3. A forced anti-period of the projected holes

The five residual slope masks 23,53,86,275,277 have four cells of one slope, eight of the other. Let d_s be the XOR of one representative from each cell of slope s. Its coset modulo V_s is independent of representatives. The XOR of all twelve external coordinates is zero, so d0+d1 lies in V. There is therefore a unique point

    v_* in (d0+V0) intersect (d1+V1).

Its external coordinate is the XOR of the four minority-slope cell coordinates. In the published encoding t+8a the values are respectively 15,9,8,10,3 for the five masks, all nonzero.

Fix a low y; write W=D/R(y), z=e_y(v_*), and h the indicator of the union of the two projected ordinary forbidden 3-flats in W. The projected multiplicity function is m=2-h. For a nonzero linear functional f on W, its integer Walsh sum on C' is

    W_m(f)=4 sum_{cells whose slope is killed by f e_y} (-1)^{f(e_y(cell representative))}.

Also W_h(f) is the sum of two signed terms, each either zero or 8, supported on the annihilators of the two forbidden directions. These annihilators are distinct two-spaces meeting in the common hyperplane annihilator lambda. Their signs at lambda are opposite because the two affine flats lie in opposite cosets of their direction sum. Thus W_m(f) is zero except at exactly four covectors, the two exclusive nonzero elements of each annihilator, where it is +8 or -8.

Reduce W_m(f)/8 modulo two. For each killed slope the constant half of its cell count (2 or 4) is even; the remaining parity is the evaluation of f e_y on d_s, equal to f(z) because that slope is killed. Thus

    W_m(f)/8 mod 2 = f(z) * (1_{f kills H0}+1_{f kills H1})  over F2.

In particular f(z)=1 whenever W_h(f) is nonzero and f is nonzero. The constant Walsh coefficient of h is 16. Fourier inversion now gives the exact identity

    h(w+z)=1-h(w)  for every w in W.

So z is nonzero, belongs to the direction sum of the two holes (each exclusive pair sums to lambda and both evaluate to one), and is outside each constituent direction (an exclusive annihilating functional evaluates to one on z).

Choose any lift Z of v_* in P. For every low label i and nonzero y in E_i, N_i(Z)y is outside <y,Ay>, since e_y(v_*) is outside the projected forbidden direction. It follows that **N_i(<R,Z>) is a three-dimensional binary matrix space all of whose nonzero matrices are invertible**, for every low label. Moreover lambda_y(Z y)=0 for the common edge annihilator lambda_y. This holds independently of the isolate colours.

All four lifts of v_* have no low zero. Their external coordinate is nonzero; if its high type is nonzero, the high quotient restriction is a nonsingular Singer map, and if it is layer one with high type zero then the mixed-block differences give high safety. Thus <R,Z> is a three-space with sole nonzero singular element T, and has the stronger local nonsingularity just proved.

A useful further pointwise consequence: if H0+H1 has dimension four, then z belongs to exactly one H_s. Indeed H_s^perp has dimension three and their intersection dimension one. The support of the displayed parity formula has size four. If z is outside H0+H1 its size would be 8-2=6; if z is in the sum but outside both slopes it would be 8; if in their intersection it would be zero. Exactly one slope remains. In this case the *other* slope is the common projected forbidden direction, because the four nonzero Walsh covectors span that other slope's annihilator, also the sum of the two forbidden annihilators.

## 4. A seven-dimensional matrix space with at most one kernel direction at every input

Let L be the linear direction of the affine span of the four minority-slope cells in X. Their four external coordinates are distinct and have nonzero XOR, hence are affinely independent (affine span dimension three); L has dimension five and L intersect V equals the minority slope. The vector v_* belongs to L, since the XOR of the four representatives belongs to their affine direction, and v_* differs from that XOR by a minority-slope vector.

Project X further by <v_*>. The four minority cells become exactly one affine 4-flat: modulo their common slope the four distinct representatives now have zero XOR, hence form an affine plane. Distinctness follows because the external XOR of all four distinct coordinates cannot equal any pair difference. At every low y, the anti-period identity in Section 3 gives total multiplicity exactly three on every point of W/<z>, of dimension four. The image of the minority affine 4-flat therefore has rank at least three, since an image of rank at most two would contribute at least four per occupied point.

Let F be the full inverse image of L in P, a seven-dimensional matrix space. At each low input, R and Z evaluate to three independent vectors, and the minority 4-flat image rank is at least three after their quotient. Hence rank(ev_y|F)>=6. At high x all high kernels are in G=G0+G1, and F intersect G is precisely the minority-slope four-space G_s; hence ker(ev_x|F)=<T> and rank=6.

The same applies on the dual side. The aligned image/ker of T and the two switching maps transpose, so dual low forbidden flats project ordinarily and disjointly: T^t is locally invertible modulo the dual S_i, and p^t,T^t are in the common dual edge hyperplane (the primal relation lambda_y(R y)=0). Every dual high kernel lies in G: nonzero high type is high-safe, and all layer-one directions are high-safe by mixed-block differences, now using T^t vanishing on the dual high space. The transposed minority projected set has the same cells and v_*. Applying the same argument gives rank of the dual evaluation on F at least six everywhere, exactly six with kernel <T> at high covectors.

Consequently any distinct nonzero M,N in F have disjoint right kernels, and disjoint left kernels. Every nonzero M in F other than T has no high-input zero on either side. This replaces independent per-input constraints by a global seven-dimensional matrix subspace with an almost-injective evaluation tensor, suitable for coupled rank-cover and determinant methods.

## 5. Refined capacity for nonzero high type

For any M with nonzero high type (nonsingular high quotient restriction), X_M=ker(pi_0 M) is a four-space complementary to E0. T restricts to an isomorphism X_M->S0. Thus the kernels of M and M+T lie in X_M and are the zero and one eigenspaces of T^{-1}M|X_M. Their nullities sum to at most four. The same holds for the other p-coset. Opposite-p lifts have nonsingular differences, so if one lift has nullity four, both opposite-p lifts have nullity at most three. It follows that the sum of low incidences of the four lifts is at most 23: if a nullity-four lift occurs, its T-partner has nullity zero and the other pair contributes at most 7+1=8, giving 15+8. Otherwise each pair contributes at most eight. This improves the generic 36 bound for nonzero high-type projected directions not already covered by sharper isolate-difference bounds. Actual rectangular fibre packing also needs disjoint affine cosets in E0, not just incidence sizes: two such cosets with direction spaces whose sum is E0 necessarily meet. This is a safe stronger constraint for future coupled covers.

## Scope and next step

No additional computational census is asserted here. The exact exceptional-colour count and the five masks are inputs from prior certified work. The new exclusions, anti-period, and rank-space theorem are analytic. The 159-configuration residual count at this stage is subsequently reduced to 135 by the constant-colour theorem linked above; all realizable members of that residual now have a uniform label switch, a three-dimensional nonsingular local pencil, and the seven-dimensional almost-injective matrix space F above. [Complete two/four-mixed common-line exclusion (Agent 33)](binary-seven-s3-special-coset-agent33.md) closes this entire restricted branch: new simultaneous rank bounds and an eight-input affine-coset consistency test leave at most 39 orientations; 31 have the excluded uniform-u=2 shape, and the final eight admit exact integer hitting bounds 95, 119 or 103 < 120. **Zero of the original 3,024 normalized configurations remain.** Independent review pending. Six mixed blocks and other high-kernel shapes remain open.
