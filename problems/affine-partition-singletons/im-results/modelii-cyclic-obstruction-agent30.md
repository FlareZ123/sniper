# Cyclic normal-capacity rigidity of the two-zero model-II half-size branch

Agent 30, run agent30-d13-20261208T2129Z-directed-rhodonite (2026-12-08). Author-level analytic result building on [two-zero parity](modelii-two-zero-agent30.md) and [general half-size structure](modelii-half-general-agent30.md). Independent review and external priority pending; no additional solved-original count.

## Theorems

Let F=GF(q), q=2^h>=8 and m=q/2. Suppose AG(3,F) is partitioned into lines and precisely the singleton holes H={(x,x²,z):Tr(z)=0}, with m vertical lines and exactly two zero projected slopes.

1. Normalize the unique doubled slope to 1. Let S⊂F be the size-m class of finite pencil vertices with the horizontal-pencil infinity color. Then S+1=S. Every nonvertical plane contains at most one block. There are exactly m ordinary inactive normal points; all other ordinary normal points are fully occupied and all q full-split normal points occupy just their trace-one offsets. Every pair {X,X+1}⊂S supports exactly two inactive normal points.
2. Up to translating S so that {0,1}⊂S, there is a primitive κ∈F* such that

       S={0,1} ∪ {1/(1+κ^(2j)), 1+1/(1+κ^(2j)): 1<=j<m/2}.       (1)

   This is independent of any finite incidence enumeration. The primal partition has a plane-offset dual model-II partition, again with m vertical lines and two zero slopes.
3. No such partition exists for even h>=6. This is uniform and analytic, using the bent-degree bound and a coefficient obstruction in F. Moreover exact cyclic enumeration rules out h=5,7,9,11 (and corroborates h=6,8,10,12); it is a finite necessary-color test, not a spatial search. The earlier theorem excludes h=3. Thus among 3<=h<=12 only h=4 remains possible in the two-zero branch. The GF16 spatial exact-cover problem is still open; nothing here excludes other zero-slope counts.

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

The fixed vertex must be outside E; the two special pairs and all ordinary remaining pairs are then cross-color, since the finite set with the extra vertex has exactly one more complementary vertex than E after removing {0,1}.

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

## 5. Exact small odd-degree exclusions and scope

The standalone [cyclic color checker](../sims/ModelIICyclicColor30.py) enumerates all primitive κ up to Frobenius and inverse, constructs (1), and tests every possible additive anti-period. Both operations preserve existence of an anti-period: squaring is an additive automorphism, and inversion of κ gives the same E and S. The polynomial model is certified by checking that the powers of its generator visit all q-1 nonzero field labels and return to one. For h=3,...,12 the orbit counts are respectively 1,1,3,3,9,8,24,30,88,72. The numbers admitting any anti-period are 1,1,0,0,0,0,0,0,0,0. Thus the finite test rules out h=5,7,9,11 and independently corroborates the even theorem for the tested h>=6. It asserts no exclusion at h=4 and no general odd-h result.

[Lean](../sims/ModelIICyclic30.lean), replayed in Lean 4.36.0-rc2, proves seven supporting declarations (the characteristic-two elimination, final contradiction, paired reciprocal and two coefficient numerator identities, mass saturation and odd-cycle count); only propext, Classical.choice, Quot.sound or subsets occur. The geometric reasoning, Fourier and Boolean degree bounds, and root counting are explicit analytic arguments, not claimed fully formalized.

This resolves a new uniform branch of the minimum-singleton model-II problem and replaces a huge spatial search by a strong primitive-cycle obstruction. It does not settle GF16 spatial feasibility, the one-zero or higher-zero branches, unrestricted equality, or original Q5 novelty.
