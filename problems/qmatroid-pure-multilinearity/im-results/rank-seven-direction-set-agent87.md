# Direction-set rigidity for scalar-bottom axes

Agent 87, 2026-12-10, issue [#4353](https://github.com/FlareZ123/sniper/issues/4353). Author-level partial theorem. Independent review and scoped priority pending; no original-question count.

## 1. Statements and necessary local criterion

Use the normalized scalar-bottom form in [sparse Frobenius](rank-seven-sparse-frobenius-agent87.md): K=GF(256), bottom P a binary four-space containing 1, W the scalar bottom shortening, top free coordinates u,v. On either fixed axis write A for the top dependent evaluation, F_p for the mixed evaluations, F_1=0. All maps are binary-linear and p->F_p additive. For distinct nonzero p,q, r=p/q, V_r=span_2(1,r), all operators

    F_p + r F_q + w A + v I,    w,v in V_r

must be invertible. This follows by using the other free top basis vector and arbitrary shifts of p,q by the two remaining top directions, eliminating the bottom parameter. Also A and A+I are invertible. No assumption on the other axis is made.

**Theorem A.** If all mixed F_p are scalar, A must be scalar, even if originally an arbitrary binary-linear operator.

**Theorem B.** If A is scalar and the image of p->F_p in End_F2(K)/(K I) has binary dimension at most one, all F_p must be scalar, except possibly when P is a scalar copy of GF16. That orbit already cannot occur in a representation by [invariant transport](rank-seven-width-eight-invariant-agent42.md) and [common-GF16 arbitrary lifts](rank-seven-gf16-binary-lifts-agent87.md).

Thus neither axis class can occur in a width-eight scalar-bottom AU(3,7) representation, conditional on the [completed field exclusion](rank-seven-width-eight-complete-agent87.md). One fully scalar axis and W give a K-linear rank-two subcode, and A42's field-subcode extension lemma then gives same-width field representability.

## 2. External direction theorem and its precise use

For a binary-linear L:K->K, its graph determines precisely the directions D(L)={L(t)/t:t in K*}. Apply S. Ball, *The number of directions determined by a function over a finite field*, J. Combin. Theory A 104 (2003), 341–350, Theorem 1.1, [DOI](https://doi.org/10.1016/j.jcta.2003.09.006). Let s be the largest power of the characteristic dividing each nonempty intersection of a graph secant direction with an affine line of that direction. Apart from the one-direction case, s is a subfield size and Q/s+1<=|D|<=(Q-1)/(s-1) when s>1; s=1 gives |D|>Q/2. For s>2 and L(0)=0, the graph itself is GF(s)-linear. For additive L the direction intersections are cosets of kernels of L-aI, so the hypotheses hold.

Here Q=256. If |D|<129, a nonscalar L is GF4-linear or GF16-linear. If |D|<65, only GF16-linearity is possible. Every GF16-linear endomorphism is uniquely aI+c sigma with sigma(t)=t^16, by dimension and linear independence of those two K-coefficient operators. For c!=0 its direction set is a+cH, H=norm-one subgroup of order 17. Norm is N(t)=t^17. These are all possible 17-direction sets, and a GF4-linear endomorphism may also be GF16-linear. This theorem is a cited prior result, not a new proof of Ball.

## 3. Scalar mixed lifts and arbitrary top

Write F_p=f(p)I, f(1)=0. For a fixed t!=0 put alpha=A(t)/t. The local criterion says that with x=f(p)+r f(q),

    x notin V_r, and alpha notin (x+V_r)/w for every w in V_r*.

Hence the entire D(A) is contained in the set S(f,P) of scalar values alpha satisfying these exclusions over all binary two-spaces of P. S excludes 0,1 and is invariant under addition of 1. Construct it by an intersection of 128-bit masks on K/<1>; if x in V_r its mask is empty. Enumerating all additive f is feasible after the following exact gauges. Ground shifts by the free top direction add arbitrary binary-valued linear functions vanishing at 1, so each free f(p_i) is chosen modulo <1>. The shear f(p)->f(p)+p+ell(p), ell(1)=1, preserves F_1=0 and S and allows the first lift modulo <1,p_1>. No shift by nonscalar A is used.

The bottom space can be reduced under scalar multiplication and common Frobenius, because there is no fixed top operator in this stage. All normalized P containing 1 arise from the 11811 three-spaces of K/<1>. Marking their normalized scalar and Frobenius images gives exactly 109 orbits. For each basis (1,p1,p2,p3), at each extension of a d-dimensional prefix Q, every new two-space has basis (s,p_new+t), s nonzero in Q and t representing Q/<s>. Their counts are 1,6,28. Additivity determines the old values; for each trial f(p_new), intersect the precomputed masks using x=f(p_new)+f(t)+r f(s). Nonempty prefixes only are recursed upon. Thus every normalized f with nonempty S is represented.

[Exact scalar-lift enumeration](../sims/rank7_scalar_mixed_directions87.cpp): 109 P-orbits, 63,902,343 leaves with nonempty S, maximum |S|=80. Only 590 leaves have |S|>=65 (since even, >=66), of which 428 masks are distinct. Sizes 66,68,70,72,74,80 have counts 383,136,54,13,1,3 respectively.

### GF4-linear exclusion for large masks

The [exact extension checker](../sims/rank7_f4_direction_dfs87.cpp) uses the GF4-basis (1,2,4,8) of K, checking that all 256 combinations are distinct. In an extension of a d-dimensional GF4 prefix with new basis vector b, choose any allowed slope x in S, set L(b)=bx, and test L(b+u)/(b+u) in S for every u of the prefix. These are exactly all new projective directions of the domain, because the coefficient of b can be normalized to 1 using GF4-linearity. Then extend the values additively and GF4-linearly. The first slope is chosen modulo the additive shift group preserving S (here <1>), by replacing L by L+eI; this preserves nonscalarity. All later slopes are unrestricted. A complete map is nonscalar precisely when its basis slopes are not all equal. This exhausts every GF4-linear candidate up to that harmless shift.

On the 590 large masks, 428 unique, the successive extension tests are 14318,958516,1966656,958516; passes 14318,29333,14318,14318. All complete maps are scalar. In particular no non-scalar map with at least 65 directions is possible.

### GF16-linear exclusion including small masks

Use A=aI+c sigma, c!=0. A,A+I invertible iff N(a),N(a+1) both differ from N(c). Scalar conjugation normalizes c within its H-coset without changing any scalar F_p. Top shift A->A+I and simultaneous Frobenius give 239 nonzero-c orbits (3600 pairs before these latter operations, including scalar c=0). **Do not use inversion of A here**, since it would not necessarily preserve scalar mixed maps. Bottom scalar orbits, all 791, suffice after fixing these top representatives.

For a pair ratio r, the exact test is N(x+a w+v)!=N(cw) for all w,v in V_r, including the zero coefficient case. The [separate norm checker](../sims/rank7_scalar_mixed_quad87.cpp) forms the 128-bit allowed x mask modulo <1>, precomputes its XOR translates, and enumerates f with the same two-space extension and scalar-only gauges as above. All 189049 top/bottom pairs, 5101769 first lifts and 2984126 second lifts pass their respective prefix tests; **zero** third lifts. This eliminates every nonscalar GF16-linear A, including possible direction sets smaller than 65. Together with Ball's theorem and the large-mask test, it proves Theorem A.

## 4. Scalar top and one-dimensional non-scalar ground image

Suppose A=aI, E=span_2(1,a). If p->F_p modulo scalar maps has rank one, then

    F_p=f(p)I+ell(p)R,

where ell:P->F2 is a nonzero binary functional, R arbitrary nonscalar, f additive, f(1)=ell(1)=0. Write H=ker ell (dimension three, contains 1). Choose r outside H. By absorbing f(r)I into R assume f(r)=0. Only the two other free values of f on H remain. The local tests inside H are scalar: f(p)+k f(q) notin E+kE, k=p/q.

For each new two-space of P, choose its basis (s,r+h) with s in H* and h representing H/<s>. Since ell(s)=0, ell(r+h)=1, its exact criterion for every t!=0 is

    R(t)/t notin f(h)+k f(s)+E+kE,   k=(r+h)/s.

Thus D(R) lies in a single set S, the complement of the union of 28 affine spaces. S is invariant under addition of E. This is the key reduction: the mixed nonscalar operator itself is unrestricted, but all its projective directions must fit in this small set.

There are eight scalar top classes under a->a+1, a->1/a, and Frobenius (the top inverse preserves the stated class since A is scalar). Bottom flags H<=P can be normalized by taking one of 381 scalar three-space H orbits, and then one of the 31 nonzero cosets of H in K. The scalar stabilizer of a binary three-space is trivial, as the degree of any stabilizing scalar divides 3 and 8; hence this enumerates all flag orbits. The one GF16 P flag orbit is omitted using the dependency in Theorem B. Normalize f(1)=0; each other scalar lift on H is modulo E by top shifts. A shear by p e0 with e0 in E, compensated at 1, further reduces the first lift modulo E+p1 E; changes in f(r) can be absorbed into R, only shifting D(R). All these transformations preserve nonscalarity.

The [exact ground-image checker](../sims/rank7_ground_one_directions87.cpp) precomputes the 64-bit masks of E+kE in K/E and their additive translates. It enumerates the scalar H lifts and tests all seven internal planes, then intersects the 28 complement masks for each extension. Its 8 top-orbit counts are:

| a | H prefixes | nonempty S | max size | large S (>=65) |
|---:|---:|---:|---:|---:|
|2|286021|8865870|84|1940|
|6|277453|8600242|88|1802|
|8|271503|8415776|80|1801|
|12|265585|8231559|92|1850|
|24|251727|7802755|96|1624|
|32|248368|7698634|88|1534|
|46|245732|7616916|80|1661|
|188|245085|7596900|80|1122|
|total|2091474|64828652|96|13334|

For every S of size at least 17 the same checker tests containment of each projected norm-one translate z+cH_17 in K/E (one c per norm class, one z per E-coset). Zero S contains such a direction set, for every top orbit including the F4 plane a=188. Thus all nonscalar GF16-linear R are excluded, independently of any larger quadratic Frobenius census.

The 13334 large masks, all unique when paired with a, go to the exact GF4 extension checker described above, with shift group E. Successive tests 230138,15905384,35550532,15905384; passes 230138,512794,230138,230138. Every complete map is scalar. Since |S|<=96<129, Ball's theorem excludes all other nonscalar maps R. This proves Theorem B.

## 5. Reproduction and scope

From the sims directory, compile all four standalone C++17 programs with g++ -O3 -march=native -std=c++17 (assertions enabled). Run:

    ./rank7_scalar_mixed_directions87 0 109 > scalar.log
    ./rank7_scalar_mixed_quad87 > norm.log
    ./rank7_ground_one_directions87 0 8 > ground.log
    ./rank7_f4_direction_dfs87 0 scalar.log
    ./rank7_f4_direction_dfs87 1 ground.log

The LARGE records are the full input to the last two checks; do not omit any. Require 109 scalar DONE rows, 239 nonscalar norm TOP rows, eight ground DONE rows, the exact totals above, and no WITNESS. The code uses literal polynomial basis GF256 modulo 283 and checks inverses for all nonzero elements. The computational proof is exact C++ plus the analytic normal-form and orbit coverage and Ball's published theorem; not a full Lean certificate. The scalar-mixed result applies to arbitrary A and includes all P. The ground-image result assumes scalar A and rank<=1 of the mixed span modulo K I. It does not exclude arbitrary two- or three-dimensional nonscalar ground images or an arbitrary joint top/mixed operator span. The field exclusion and core extension are pinned prior project results; no unrestricted width-eight result or new original-question count.
