# Cyclic normal-capacity rigidity of the two-zero model-II half-size branch

Agent 30, run agent30-d13-20261208T2129Z-directed-rhodonite (2026-12-08). Author-level analytic result building on [two-zero parity](modelii-two-zero-agent30.md) and [general half-size structure](modelii-half-general-agent30.md). Independent review and external priority pending; no additional solved-original count.

## Theorems

Let F=GF(q), q=2^h>=8 and m=q/2. Suppose AG(3,F) is partitioned into lines and precisely the singleton holes H={(x,x²,z):Tr(z)=0}, with m vertical lines and exactly two zero projected slopes.

1. Normalize the unique doubled slope to 1. Let S⊂F be the size-m class of finite pencil vertices with the horizontal-pencil infinity color. Then S+1=S. Every nonvertical plane contains at most one block. There are exactly m ordinary inactive normal points; all other ordinary normal points are fully occupied and all q full-split normal points occupy just their trace-one offsets. Every pair {X,X+1}⊂S supports exactly two inactive normal points.
2. Up to translating S so that {0,1}⊂S, there is a primitive κ∈F* such that

       S={0,1} ∪ {1/(1+κ^(2j)), 1+1/(1+κ^(2j)): 1<=j<m/2}.       (1)

   This is independent of any finite incidence enumeration. The primal partition has a plane-offset dual model-II partition, again with m vertical lines and two zero slopes.
3. **No such partition exists for any h≥3 other than h=4.** For even h≥6 the bent-degree bound yields a conjugate coefficient obstruction; for odd h≥7 dual type multiplicities force an extra period, reducing the coloring to a smaller bent quotient and a root-count contradiction. The remaining h=5 case follows from two low Hasse coefficients, and h=3 was excluded by the earlier theorem. The period subgroup has order 2 for even h and 4 for odd h. The GF16 spatial exact-cover problem is still open; nothing here excludes other zero-slope counts.

## 1. Plane mass and the inactive normal points

Use the prior two-zero parity theorem: both tangent parameters are one, the unique doubled slope d has reciprocal 1/d=r1+r2 where r1,r2 are the zero reciprocals. By replacing (x,y,z) by (x/d,y/d²,z), normalize d=1. There are m vertical blocks and q²-q nonvertical blocks. For finite slope a a direction is (1,a,c); for infinity it is (0,1,c). Write its parity as f(a,c). The finite pencil vertices T∈F parameterize c=T+aT², and the horizontal infinity pencil is a=0. The set S of vertices with its color has size m, period 1 and anti-period r1 (and r2). In ordinary finite nonzero rows an odd direction corresponds to a same-color isotropic pair {T,T+1/a}; at the doubled row 1 precisely the anisotropic directions are odd, each occurring in a weight-three odd bundle. All odd bundles have distinct directions within their row.

For plane normal (A,B) use z=Ax+By+C. Let t_(A,B) count the nonvertical blocks parallel to these planes. Each plane contains m+t_(A,B)-H_C points' worth of whole blocks after subtracting the transverse blocks: its number of contained blocks is (m+t_(A,B)-H_C)/q. Here H_C=m for B≠A², because Tr(Ax+Bx²+C)=Tr((A+sqrt B)x+C) is nonconstant, while H_C is q or 0 according as Tr C is 0 or 1 for B=A². Thus

       t_(A,B)=q j_(A,B)+m[B=A²],    j_(A,B)>=0.

Each nonvertical block contributes to q normals, so sum_(A,B) j_(A,B)=q²-q-m=q²-3m.

There are exactly m horizontal blocks (rho_0=1), and the m odd directions (1,0,A) for A∈S each occur globally once. For A∈S the full-split normal (A,A²) has t_A=m: its plane through the unique horizontal line is trace-one (the line meets the hole parabola in its base but must avoid the holes), and cannot contain any other block, since intersecting nonparallel lines in an affine plane cannot both be blocks and the horizontal direction occurs only once.

At such A the finite odd contributions parallel to that normal have parity m-1, indeed exactly m-1 odd directions: one horizontal and m-2 same-color chords, with the doubled-row isotropic chord omitted. Hence the number of infinity-row blocks parallel to it is odd. There are exactly m infinity-row blocks (rho_infinity=1), each parallel to precisely one full-split normal. They therefore occur exactly once for each A∈S, with directions (0,1,A²), and nowhere else. This proves both tangent sets of globally unique odd directions.

Call an ordinary normal point p=(A,B), B≠A², inactive if there is no odd direction parallel to its plane class. At any such point A and sqrt B are outside S by the two tangent rows. Put δ=B+A². The parabola chord through finite distinct parameters t,t' passes through p iff

       (t+A)(t'+A)=δ.

The projective involution t' = A+δ/(t+A) pairs A with infinity, fixes sqrt B, and pairs the remaining q-2 finite vertices in distinct pairs. Interpret the fixed vertex as paired with a second extra vertex (the nucleus). Give both infinity and this extra vertex the S color, so the two special pairs are cross-color. This description is simply the displayed fractional-linear involution; no projective classification is needed.

At p every ordinary nonzero row isotropic direction is even, so every corresponding pair must be cross-color. This also holds for the two zero slopes by anti-periodicity. At doubled slope 1, an anisotropic direction would be odd, so p lies on an isotropic chord {X,X+1}. Such a pair has the same color. Since the q-2 ordinary finite vertices still include all m elements of S and only m-2 of its complement, at least one pair is S-S. Only the single doubled chord may be same-color, so it must be S-S and every other pair crosses colors. Thus p belongs to a unique doubled chord indexed by an unordered pair {X,X+1}⊂S.

## 2. At most two inactive points per selected chord

Translate the finite parameter by X and normals by (X,X²), so the selected chord becomes {0,1}. Its normal points are (a,a), a∉{0,1}; these are precisely ordinary points on it. The involution on projective parameters is t' = a(t+1)/(t+a). Put s=t/(t+1) and κ=a/(a+1). In this coordinate the involution is s'=κ/s; the removed pair {0,1} maps to {0,infinity}. Let E be the s-image of (S∪{infinity}) minus {0,1}, so E⊂F*, |E|=m-1, 1∈E, E^{-1}=E because S+1=S. The normal is inactive exactly when no pair of remaining S-color vertices is matched (including the fixed vertex), equivalently

       E ∩ κE = ∅.                                               (2)

The fixed vertex must be outside E. The q−1 projective parameters remaining after removing {0,1} contain m−1 elements of E and m complementary vertices. Thus all other nonfixed pairs cross colors, and the complementary fixed vertex is paired with the S-colored extra vertex.

Multiplication by κ decomposes F* into cycles of odd length ℓ=ord κ. An independent set on one such cycle has size at most (ℓ-1)/2. Since 2|E|+1=q-1, (2) forces exactly one cycle: κ primitive. Equality on this odd cycle forces all gaps between consecutive chosen exponents to have length 2 except one gap of length 3. Therefore E is an arithmetic progression in κ-exponents with step 2 and length m-1. Its quotient set E/E has exactly 2m-3=q-3 elements (exponents 2j for |j|<=m-2), omitting precisely κ and κ^{-1}. Consequently at most two values of a on the chord can give (2). Inversion symmetry forces the midpoint exponent to be zero: inversion reverses the uniquely distinguished length-three gap, hence fixes the central element of the odd-length chosen progression. Thus

       E={κ^(2j): -(m/2-1)<=j<=m/2-1}.

Undo the fractional-linear transformation (the element 1 represents infinity) to obtain (1). Also E∪κE=F*\{κ^m}, where κ^m=sqrt κ.

There are m/2 S-chords, so at most m inactive normals. Each of the q²-q ordinary normals with an odd direction must have j>=1. Their number is at least q²-q-m, which equals the entire sum of j. All inequalities are equalities: exactly m inactive normals have j=0, all other ordinary normals have j=1, and all full-split normals have j=0. Every S-chord attains two inactive normals. This proves statement 1, without assuming that even bundles have distinct directions.

For the dual partition, the nonvertical primal line (t,at+b,ct+e) corresponds to the line (A,B,C)=(c+aB,B,e+bB), and (b,t,ct+e) corresponds to (A,c,e+bA). Each ordinary active normal fiber has all q offsets covered once, each full-split fiber precisely its trace-one offsets once, inactive fibers have none. Add one vertical line over each of the m inactive normals, and the same model-II singleton set H in the dual coordinates. This is a partition of the dual affine space. Its projected slopes correspond to reciprocal primal slopes (the tangents interchange), so it again has exactly two zero slopes and unique doubled slope 1. No assertion about irreducibility of either partition is needed.

## 3. Bent-degree and a multiplicative coefficient identity

Suppose h=2k>=6, M=2^k, q=M², N=q-1, and v=sqrt κ primitive. The prior theorem gives a bent sign function on the binary quotient by span{1,r1}, of dimension 2k-2. Its Boolean exponent, and hence the indicator f(t) of S on F, has binary algebraic degree <=k-1. Here is the degree argument for completeness: if a bent Boolean function on 2d bits has Walsh coefficients ±2^d and d>=2, its signed sum on any affine (d+1)-flat is 2 times a sum of 2^(d-1) signs (Fourier inversion on the annihilator of the flat). This is divisible by 4, so the number of ones on each such flat is even. The (d+1)-fold coordinate differences vanish, proving degree <=d. Lifting the quotient function and adding the linear anti-period character does not increase this bound.

Write the reduced polynomial f(t)=sum_(i=0)^N a_i t^i. Each binary linear coordinate is a sum of powers t^(2^e) with field coefficients (trace pairing); products of at most k-1 such coordinates, reduced modulo t^q=t, have binary exponent weight <=k-1 by cyclic carries. Thus a_i=0 for bitweight(i)>k-1, particularly a_N=0. Homogenize to degree N and apply t=s/(1+s): the polynomial sum_j c_j s^j is obtained from F_t(X,Y)=sum_i a_i X^i Y^(N-i) by substituting (s,1+s). Lucas's binomial identity (N has all bits one) gives

       c_j=sum_{i whose bit set is contained in j} a_i.

Hence c_j, as a function of the h binary index bits of j, has degree <=k-1 over F.

For s∈F*, this transformed polynomial equals the indicator of E plus the indicator s=1: at s=1 its value is a_N=0, whereas 1∈E, and elsewhere it is f(s/(1+s)). For 1<=j<=N-1, power sums extract c_j, because the two endpoint exponents 0,N do not contribute. The disjoint union E∪κE=F*\{v} then yields

       c_j=1+1/(v^j+v^(-j)).                                     (3)

Indeed (1+κ^(-j)) sum_(s∈E) s^(-j)=v^(-j), giving the formula. All denominators are nonzero.

## 4. A coefficient contradiction for all even h>=6

For t=1,...,M-2, vary the low k bits of j=tM+i, 0<=i<M. These are all interior indices. By the degree bound their c_j sum vanishes. Put x=v^(tM),

       L(x)=sum_(i=0)^(M-1) 1/(1+v^i x),
       P(x)=prod_(i=0)^(M-1)(1+v^i x).

Using (3) and u/(1+u)^2=1/(1+u)+1/(1+u)^2 gives L(x)+L(x)^2=0 for these t. Since M is even, L=xP'/P. The polynomial

       C(x)=P'(x)(P(x)+xP'(x))

vanishes at each x=v^(tM). It also vanishes at x0=v^(M(M-1)/2): x0²=v^(1-M), so the summands in L(x0) pair via i↔M-1-i, each pair summing to one, and M/2 is even. No pole occurs there: its exponent plus any i∈[0,M-1] lies strictly between 0 and N. The additional exponent is not divisible by M, so the M-1 roots are distinct. The polynomial is even (a square over F), degree <=2M-2, with constant P'(0)=(1+v^M)/(1+v)≠0. It follows that all roots have multiplicity exactly two, and these are all its roots.

Let w=v^M; then w^M=v. Write P=1+p1 x+p2 x²+p3 x³+... . From the telescoping identity P(vx)(1+x)=P(x)(1+w x),

       (1+v^j)p_j=(w+v^(j-1))p_(j-1).

The coefficient of x² in C divided by its constant is p2+p3/p1. Substituting j=1,2,3 gives

       p2+p3/p1=(v+w)(1+vw)/((1+v)^2(1+v+v²)).

But the same ratio from the double roots equals the square of the sum of their inverses:

       (sum_(t=1)^(M-2) w^(-t) + x0^(-1))²
       = ((v+w²)/(v(1+w)))²+w/v
       = (v+w)(v+w³)/(v²(1+w)^2).

Here the geometric sum uses w^M=v and x0^(-2)=w/v. All denominators and v+w are nonzero by primitivity and M>=8. Cross-multiplication implies

       F(v,w)=(1+vw)v²(1+w)^2+(v+w³)(1+v)^2(1+v+v²)=0.

Raising to the M-th power also gives F(w,v)=0. Direct polynomial expansion in characteristic two yields

       w F(v,w)+v F(w,v)=(v+w)^4(1+vw).

Therefore vw=1, and F(v,w)=0 then forces v=w³. These imply w^4=1, impossible for a primitive element of the odd-order group F*. This contradiction proves statement 3 for every even h>=6. The h=4 exception is essential to this argument: the two-bit bent function need not have degree one.

## 5. Period fibers and the remaining odd extensions

The cyclic formula (1) determines the translated set S+X for each X∈S purely from the common type of the two inactive normals on the chord {X,X+1}. In fact these normals have form (X+a,X²+a) and (X+a+1,X²+a+1), with κ=a/(a+1) and the other multiplier κ^(-1). Their common type is

       u_X=a+sqrt(a)=1/(v+v^(-1)),  v=sqrt κ.

The map a↦a+sqrt(a) has kernel {0,1}; thus u_X determines {a,a+1}, hence {κ,κ^(-1)} and then S+X by (1). Conversely S+X determines this pair by its two missing quotient shifts. Therefore for X,Y∈S,

       u_X=u_Y  iff  S+X=S+Y  iff  X+Y∈P,

where P={r∈F:S+r=S} is the additive period subgroup. Each period coset in S has size |P|. The inactive normal set is the vertical base of the dual two-zero half-size partition from Section 2; every S-chord gives exactly two dual points of type u_X, and every dual point arises this way. Thus each nonzero dual type multiplicity equals |P|. Applying the general half-size theorem to this dual partition shows that |P|=2 for even h and |P|=4 for odd h (the sole doubled reciprocal is 1, so the inverse span is precisely {0,1}).

For odd h=2k+1, the prior square relation gives |s_u|=2M or 0 for each nonzero u, where M=2^k and s_u=sum_(x∈S)(-1)^Tr(ux). Its nonzero support consists of exactly q/8 characters. Since the sign function (-1)^f is P-periodic and anti-periodic under r1, its Walsh support lies in the affine space of characters trivial on P and negative on r1. This space also has q/8 elements, so it is exactly the support. Absorbing one such linear character and passing to a binary complement of P+span{r1}, the normalized sign function has constant Walsh magnitude (4M)/8=M/2. It is bent on dimension h-3=2k-2. Consequently for k>=3 the degree proof of Section 3 applies unchanged: f has degree <=k-1, and its transformed coefficients c_j have binary-index degree <=k-1. Formula (3) also holds unchanged.

Now q=2M², so each of t=1,...,2M-2 supplies an entire interior k-bit block j=tM+i with zero coefficient sum. With the same primitive v and polynomial P(x) of degree M used in Section 4 (here P(x) denotes the product, not the period group), the same rational identity forces C(x)=P'(x)(P(x)+xP'(x)) to vanish at the 2M-2 distinct points v^(tM). Yet C is a nonzero even polynomial of degree at most 2M-2: its constant is (1+v^M)/(1+v)≠0, and each root has multiplicity at least two. There can be at most M-1 distinct roots. This contradiction excludes every odd h>=7, without a finite search.

It remains to exclude h=5 analytically. The quotient then has dimension two, so f has binary degree at most two (the two-bit bent bound permits degree two). For any X∈S write the reduced polynomial f(X+t)=sum a_i(X)t^i. By the bitweight bound, a_3(X)=A and a_5(X)=B are independent of X: for a binary-weight-two index j, every index i with j's bits contained in i and weight<=2 must equal j, and Lucas's identity shows the translated coefficient is unchanged. For the translated cyclic representation use its primitive v, and write u=1/(v+v^(-1))=u_X. Formula (3) at indices 1,2,4 yields a_1=u, a_2=u², a_4=u⁴, since a_0=1. The identities

       v³+v^(-3)=(v+v^(-1))³+(v+v^(-1)),
       v⁵+v^(-5)=(v+v^(-1))⁵+(v+v^(-1))³+(v+v^(-1))

then give, at indices 3 and 5,

       A=u+u²+u³/(1+u²),
       B=u+u⁴+u⁵/(1+u²+u⁴).

All denominators are nonzero by primitivity. Every u_X therefore satisfies

       P0(u)=u⁴+(1+A)u²+u+A=0,
       Q0(u)=(u+u⁴+B)(1+u²+u⁴)+u⁵=0.

There are exactly |S|/|P|=4 distinct nonzero values u_X. Dividing Q0 by P0 leaves remainder

       (A³+AB+A)u²+(A²+A+B)u+(A³+AB+A+B).

It vanishes at four distinct roots, hence all three coefficients vanish. Subtract the constant and quadratic coefficients to get B=0, then A²+A=0. If A=0, P0 has 0 as an additional root besides the four nonzero u_X, impossible. If A=1, every u_X satisfies u⁴=u+1. This gives u^16=u, while the GF32 identity u^32=u implies u²=u and then u⁴=u, a contradiction. Thus h=5 is excluded analytically as well. The same calculation in the GF16 case (f then has degree two and four dual types) forces A=1, B=0, and the dual types to be precisely the four roots of u⁴+u+1.

The earlier theorem excludes h=3, completing the uniform analytic exclusion for every h≠4 in the two-zero branch. The GF16 case remains a spatial question, not decided by this argument. [Additional Lean scalar checks](../sims/ModelIICyclicOdd30.lean) prove the exact remainder identity, coefficient implications, GF32 root contradiction, and the root-count inequality (four kernel declarations PASS, standard axioms only).

## 6. Exact small-field corroboration and scope

The standalone [cyclic color checker](../sims/ModelIICyclicColor30.py) enumerates all primitive κ up to Frobenius and inverse, constructs (1), and tests every possible additive anti-period. Both operations preserve existence of an anti-period: squaring is an additive automorphism, and inversion of κ gives the same E and S. The polynomial model is certified by checking that the powers of its generator visit all q-1 nonzero field labels and return to one. For h=3,...,12 the orbit counts are respectively 1,1,3,3,9,8,24,30,88,72. The numbers admitting any anti-period are 1,1,0,0,0,0,0,0,0,0. Thus the finite test corroborates the uniform analytic theorem for all tested h>=5; it asserts no exclusion at h=4.

[Lean](../sims/ModelIICyclic30.lean), replayed in Lean 4.36.0-rc2, proves seven supporting declarations (the characteristic-two elimination, final contradiction, paired reciprocal and two coefficient numerator identities, mass saturation and odd-cycle count); only propext, Classical.choice, Quot.sound or subsets occur. The geometric reasoning, Fourier and Boolean degree bounds, and root counting are explicit analytic arguments, not claimed fully formalized.

This resolves the full infinite two-zero half-size branch outside GF16 and replaces a huge spatial search by a strong primitive-cycle obstruction. It does not settle GF16 spatial feasibility, the one-zero or higher-zero branches, unrestricted equality, or original Q5 novelty.

## GF16 follow-up

The [new exact residual check and unrestricted pure-tangent theorem](modelii-pure-tangent-agent30.md) closes the GF16 full multiplier exception: all 20 proper cross-span pairs have zero compatible mixed representative for either possible crossing-set coset. Full multiplier symmetry is excluded for all q>=16. In GF16, both proper prime-order subgroups are now excluded by the C5 exact cover and [C3 tangent-bundle theorem](modelii-c3-tangents-agent30.md). Proper subgroups in larger fields and unrestricted lifts remain open.
