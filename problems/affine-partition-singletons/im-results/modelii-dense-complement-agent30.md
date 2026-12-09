# Dense-complement model-II obstruction and exact linearized projection exclusions

Agent 30 — 2026-12-08, issue #4098. Author-level analytic result and exact finite search; independent review and external priority pending. No new original-problem count.

## Statements

Let q=2^h>=8, F=GF(q), m=q/2 and T the absolute trace. Suppose a line/point partition of AG(3,F) has exactly the model-II singleton set H={(x,x²,z):T(z)=0}. Let k be its vertical multiplicity.

1. For q>=64, every even k=q-e with 0<e and 36(e-1)<=q is impossible. The case q=32,e=2 is also analytically impossible. This excludes a uniform dense band beyond the super-half sparse obstruction.
2. An exact linearized graph census independently excludes GF16 k14, GF32 k26/28/30, GF64 k60/62 and GF128 k126.
3. Combining with the preceding [super-half theorem](modelii-super-half-agent30.md) and [half-size theorem](modelii-higher-zero-agent30.md), **every k>=q/2 is impossible for GF32**; its only possible vertical multiplicities are now 0,1,2,4,8 (the prior small-multiplicity classification). GF16 had only the k12 projection above k=8; the subsequent [unrestricted spatial proof](modelii16-unrestricted-agent30.md) excludes it. GF16 k8 is separately [excluded](modelii16-half-unrestricted-agent30.md). GF8 k6 is realized by the preceding explicit witness.

The uniform analytic exclusion is a necessary restriction on model-II equality realizations, not unrestricted nonattainment.

## 1. Dense graph and the new tangent-product constraint

Use the proved [graph projection](modelii-graph-projection-agent30.md), [weighted projection theorem](modelii-partial-parabola-agent30.md), and [super-half sparse theorem](modelii-super-half-agent30.md). For k>m, B is the graph of y=b(x) over X subset F of size k<=q-2. Let D=F minus X, e=|D|, P_D(X)=prod_{d in D}(X+d), and P_X the corresponding occupied polynomial. Let u(p)=x+sqrt(y)!=0. For every finite nonzero slope a the parameter rho_a>=1, the line through p has rho_a+T(u(p)/a) B-points, and all occupied horizontal lines have rho_0>=1 B-points. The infinity parameter is 1. Thus the excess

    E=sum_{a!=0}(rho_a-1)=k-m-rho_0=m-e-rho_0.

Consider the monic slope polynomial at p,

    R_p(A)=prod_{p'!=p}(A+(y+y')/(x+x')).

The graph property makes every denominator nonzero. Its horizontal root multiplicity is rho_0-1; all other root multiplicities are rho_a-1+T(u(p)/a). Consequently

    R_p(A)=F_0(A) Q_u(A),
    F_0(A)=A^(rho_0-1)*prod_{a!=0}(A+a)^(rho_a-1),
    Q_u(A)=A^m*(1+T(u/A)),

where the latter expression is the polynomial A^m+sum_j u^(2^j) A^(m-2^j) for 0<=j<h. It is monic of degree m, with precisely the m distinct roots satisfying T(u/a)=1. Thus the displayed factorization is an exact polynomial equality.

Let rho_a=2, r=1/a, and let T(u(p)r)=0. Its occupied P-secant has exactly two points p,p'. The values of R_p(A)/(A+a) and R_{p'}(A)/(A+a) at A=a are equal: F_0 supplies the same simple root, and Q_u(a)=a^m for either point. On the other hand, expanding the products over all other p'' gives, for p, the product of nonzero intercept differences between its line and p'' divided by P_X'(x)/(x+x'). The numerator and x+x' are the same for p'. Therefore P_X'(x)=P_X'(x'). Because P_X P_D=X^q+X, differentiation at any occupied x yields P_X'(x)P_D(x)=1. We obtain the new constraint

    P_D(x)=P_D(x')   for every rho=2 trace-zero pair.       (1)

For each fixed p, the nonzero polynomial P_D(Z)+P_D(x) of degree e has at most e distinct roots, including x. Distinct doubled slopes through p give distinct partners. Let D_2 be the set of reciprocals with rho=2, d2=|D_2|. Then for **every occurring type** u,

    #{r in D_2:T(ur)=0} <= e-1.                            (2)

This is the key uniform restriction and does not assume the spatial-direction parity is a cut.

## 2. Many doubled slopes would be necessary

In the claimed dense range q>=32, k>m and odd k is already excluded. If at most q/4 finite nonzero parameters are even, the proof of the super-half theorem applies without any further bound on s=k-m: its only use of s<=q/4+1 was to guarantee the sparse anisotropic lemma's row count. The ensuing aggregate equality, Fourier, subfield and finite residual classification leaves only q8 k6 and q16 k12. Thus any candidate here must have d>=q/4+1 even finite nonzero parameters.

The d2 doubled rows cost one unit each of E, and the other even rows cost at least three. As rho_0>=1,

    3d-2d2 <= E=m-e-rho_0,
    d2 >= q/8+e/2+2.                                     (3)

Equations (2) and (3) force a small type span. If u_1,...,u_j are independent actual types, all 2^j trace words (T(u_i r)) occur exactly q/2^j times as r ranges over F. The total number of zero coordinates on D_2 is at most j(e-1). We use only exact trace-word counts.

## 3. Large ranks and dependencies

Assume 36(e-1)<=q.

If there are seven independent types, at most q/128 words have no zeros and 7q/128 have one zero. Counting at least two zeros otherwise gives total zeros >=2d2-9q/128, and (2),(3) imply 768e>=23q+1408, contradicting 36(e-1)<=q. Thus rank<=6. A second useful bound, for six independent types, is total zeros >=2d2-q/8, implying 40e>=q+80.

Suppose the rank is six and there is a seventh distinct type in the span, written as the sum of j basis types, 2<=j<=6. Use the seven coordinates (six independent types plus the extra). The only trace-word relation is that the XOR on the corresponding circuit of j+1 coordinates is zero. Each permissible trace word occurs q/64 times. If j is odd (3 or 5), there is one all-one word and at most three words with exactly one zero (outside the circuit). If j is even and <=4, no all-one word exists, and at most five words have exactly one zero (inside the circuit). In both situations the total zeros on D_2 are >=2d2-5q/64. Combining with the upper bound 7(e-1) gives 384e>=11q+704. If j=6, the full circuit is odd, so the number of zeros is odd: at most seven words have one zero, all others have >=3. The lower bound 3d2-7q/32 gives 176e>=5q+416. Both inequalities contradict 36(e-1)<=q. Rank six therefore permits only six independent actual types.

For any collection consisting exactly of d0 independent types, each type is isolated by a trace functional with value one on it alone. Its fiber is invariant under translation by every inverse r of that functional's q/2^d0 representatives: at such a slope all trace-one B-points have that one type, their nonsecant line has rho+1>=2 points, and the shifted parabola has at most two on any line; the partner is x+1/r. Thus each nonempty fiber has period group of size at least q/2^(d0-1), a power of two, and its size is divisible by q/2^(d0-1). So k and e=q-k are divisible by this same power. If q>=512 and 36(e-1)<=q, then e<q/32. Rank six independent types are impossible, and likewise any smaller rank consisting only of its independent basis.

For rank<=5, an actual type which is an even sum of basis types produces an odd circuit of size at most five. Every trace word on that circuit must have a zero coordinate, so d2<=5(e-1); (3) would give 36e>=q+56, impossible. Therefore all actual types are odd sums of basis types, i.e. contained in an affine hyperplane of their binary span.

## 4. Affine type cosets eliminate the remaining large ranks

Let the rank be d0<=5, and write the containing affine hyperplane as U=u0+V, where V is a binary subspace of dimension d0-1. Suppose a reciprocal r gives trace one on every actual type. Since the types include a basis, it gives trace one on every element of U; T(vr)=0 for v in V. Put a=1/r and L_a(x)=x²+a x. The map L_a is binary linear with kernel {0,a}, image the hyperplane T(b/a²)=0. Since V² lies in this image, M_a=L_a^{-1}(V²) is a subspace of size 2^d0.

For p in B of type u, its intercept is L_a(x)+u². Modulo V² this lies in the single coset L_a(x)+u0²+V², determined exactly by the x-coset of M_a. Distinct x-cosets give distinct intercept cosets. Every occupied intercept is nonsecant and contains rho_a+1 points. Hence for each x-coset C of M_a, |X intersect C| is divisible by rho_a+1. If e<q/2^d0 there is at least one full coset (there are q/2^d0 cosets and only e omitted x's), so rho_a+1 divides 2^d0 and is a power of two. As rho_a>=1, it is even. Thus such an all-one reciprocal is never an even row, in particular is not in D_2.

For q>=512, the condition e<q/32 holds as noted. If d0=4 or 5 and there is an extra actual type, it is an odd sum of j>=3 basis elements. The resulting even circuit contains j+1 types. On a trace word not all one on that circuit, at least two of these coordinates are zero; hence at most (j+1)(e-1)/2 elements of D_2 fail the circuit all-one condition. Any remaining element of D_2 must have a zero coordinate in one of the d0-j outside basis types, since the full all-one word is excluded. Thus

    d2 <= ((j+1)/2+d0-j)(e-1) <= 4(e-1),

contradicting (3) and 36(e-1)<=q. The independent-basis case was excluded in Section 3. We are left with rank at most three.

## 5. Low rank and the small field boundary

For q>=512 we have rank<=3 and all types in an affine hyperplane. The same conclusion for q=32,64,128,256 in the theorem's claimed even defect range follows directly from (2),(3):
* q32,e2: four independent types would imply d2<=q/16+4(e-1)=6, whereas d2>=7.
* q64,e2: the same inequality gives <=8 versus >=11.
* q128,e<=4: five independent types give d2<=q/32+5(e-1)<=19 versus the lower bound (3) (20 at e4; smaller e only strengthens the comparison). Rank four independent types are excluded by period divisibility. A fourth-rank extra type cannot be an even sum (odd circuit length at most three), and a triple-sum extra gives an even four-type circuit; separating its all-one words and the remaining independent type yields d2<=q/16+3(e-1), contradictory to (3).
* q256,e<=8: the six-independent bound 40e>=q+80 is impossible. An even sum extra type gives the same odd-circuit contradiction as in Section 3. For rank five, a triple-sum extra type gives a four-type circuit and two other independent basis types: the all-one word on the whole basis accounts for at most q/32, words with a circuit zero for at most 2(e-1), and the rest for at most 2(e-1). Hence d2<=q/32+4(e-1), contradictory to (3) (36 versus 38 at e8). A five-sum extra yields an even six-type circuit and the stronger upper bound q/32+3(e-1). Rank four with an extra triple sum gives d2<=q/16+3(e-1) (37 versus 38 at e8). Independent types in ranks four and five are excluded by period divisibility. All comparisons are monotone in e after subtracting the lower bound (3).

Rank at most two would now leave at most two actual types, impossible by the previous [type-isolation/shifted theorem](modelii-partial-parabola-agent30.md). Thus rank is three, and the actual types are three or four elements of an affine plane U=u0+V of order four. A trace word on U is either all zero (q/8 possibilities including r=0), all one (q/8 possibilities), or mixed (two of each). The all-one case cannot be even by Section 4, since e<q/8 throughout this range. A mixed trace word contains at least one actual type of each trace bit. At most two actual types have trace one, and any line meets each of their shifted parabolas in at most two points. Therefore an occupied nonsecant of a mixed even row has rho+1<=4, forcing rho=2. Such a mixed even row is in D_2 and has at least one actual zero type. With three actual types there are at most 3(e-1) such rows by (2); with four types there are at most 2(e-1), since every mixed row has two zeros. In either case

    d <= q/8-1+3(e-1) <= q/4.

The last inequality follows from 36(e-1)<=q (and directly for q32,e2). This contradicts d>=q/4+1, finishing the uniform dense-band theorem. No large-field enumeration is needed.

## 6. Exact linearized graph census

The [graph projection proof](modelii-graph-projection-agent30.md) also supplies the invariant

    sum_{z in X,z!=x}(b(x)+b(z))/(x+z)+u(x) = constant.

Use b(x)=(x+u(x))² and even k. The contribution from (x+z)²/(x+z)=x+z is independent of x because k is even. Thus if L_X is the linear map on functions W:X->F given by

    (L_X W)(x)=sum_{z!=x}(W(x)+W(z))/(x+z),

then L_X(u²)+u=c for a constant c. Since L_X annihilates constants, v=u+c satisfies the homogeneous binary-linear system L_X(v²)+v=0. Conversely every solution of that system plus any constant satisfies the invariant. The graph values b(x) follow from u, and u(x) must be nonzero.

The [standard-library exact checker](../sims/ModelIIDense30.py), blob 019159316716ea90e9f32959e0b78d3fc73ec027, enumerates every affine-normalized complement D (translate and scale two distinct omitted x values to 0,1; corresponding y transformation is the squared one, preserving the holes). It chooses the lexicographically least normalized image, builds the full binary linear system using polynomial-basis field arithmetic, performs exact bitset Gaussian elimination, and enumerates its entire kernel and every constant c avoiding zero types. It then tests all occupied horizontal and finite-slope fibers for the exact required multiplicity and enforces the total parameter sum. Every true projection must survive these filters. No floating point, random pruning, solver timeout or spatial ansatz is used.

Replay: python3 ModelIIDense30.py 16 2; python3 ModelIIDense30.py 32 2 4 6; python3 ModelIIDense30.py 64 2 4; python3 ModelIIDense30.py 128 2.

    q     e    k    complement orbits   kernel dimensions (dim:count)          candidates   survivors
    16    2    14          1            2:1                                        36          0
    32    2    30          1            4:1                                       279          0
    32    4    28         40            1:5,2:25,4:5,5:5                        6090          0
    32    6    26        931            1:201,2:273,3:327,4:90,5:40           114190          0
    64    2    62          1            6:1                                      1732          0
    64    4    60        166            2:60,3:15,4:4,5:64,6:10,8:6,9:6,10:1  236259          0
    128   2   126          1            12:1                                   197097          0

GF16 k14 and all three remaining dense even GF32 multiplicities are therefore excluded. For GF32, the earlier half-size and sparse-super-half theorem plus these checks eliminate every k>=16. The small projection classification permits only k=0,1,2,4,8 below that. The GF16 k12 projection is now [spatially excluded](modelii16-unrestricted-agent30.md); GF16 k8 is separately excluded; smaller multiplicities remain open.

## 7. Verification and limitations

[Lean scalar support](../sims/ModelIIDense30.lean), blob 853404e21f5fe9f76bed38d08d0e08fc0476af3f, passed 11 named declarations locally with Lean 4.36.0-rc2, only propext and Quot.sound. These check the integer row budgets, trace-word inequalities, contradictions and period divisibility. The analytic slope product and type-coset geometry and the exact binary Gaussian census are not fully kernel formalized.

This extends the previous model-II frontier without claiming a complete original-problem solution or an unconditional nonattainment theorem. The intermediate dense range outside both analytic bands for larger q, all permitted smaller k, and model I remain open. Independent review and external priority assessment are pending.
