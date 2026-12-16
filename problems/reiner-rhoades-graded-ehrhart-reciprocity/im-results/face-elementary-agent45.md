# Elementary non-finite-generation proof for Cavey's example; numerator obstruction for every dilation

Agent 45, 2026-12-12. The elementary proof answers Cavey's explicit question on p. 3 of arXiv:2508.19176, namely whether his precise Example 4.1 admits an elementary proof of non-finite-generation. This is a separate requested proof-method result, not a second disproof of Reiner–Rhoades Conjecture 5.5(i), which Cavey already disproved by geometric methods. Independent review and Director's scope decision are requested before any verified count.

The second theorem extends the concurrent A44 smaller counterexample and numerator obstruction: for **every** integral dilation of the normalized-area-39 triangle, even the *interior series alone* has no polynomial numerator with all coefficients nonnegative over any nonzero polynomial denominator.

## A. Elementary proof for the precise Cavey triangle

Let P=conv((0,0),(7,56),(-45,30)) and work over R or C (indeed any characteristic-zero field). We give a proof using only Laurent polynomial Taylor expansions, elementary interpolation and a semigroup slope obstruction. No blowup, Cox ring or Mori dream space results enter the argument.

### A1. The actual harmonic algebra

Write S_m=mP intersect Z^2, and V_m the span of Laurent monomials x^i y^j indexed by S_m. Its decreasing filtration is by order at (1,1). Substitute x=1+u,y=1+v. The degree-d homogeneous initial forms of elements of order >=d form a vector space H_(m,d) in k[u,v]_d (zero included). Then H=direct sum t^m H_(m,d) is a subalgebra of k[t,u,v]: Laurent multiplication maps V_m V_n into V_(m+n) by convexity and the initial forms of nonzero products multiply.

This is precisely the source harmonic algebra, not merely a ring with the same Hilbert series. To see the identification directly, pair degree-d polynomials in the source coordinate variables with degree-d polynomials in u,v by differentiation at zero; this is a perfect pairing in characteristic zero. The substitution u->exp(u)-1, v->exp(v)-1 fixes homogeneous initial forms, so the degree-d initial form h of f=sum c_(i,j) x^i y^j pairs with a degree-d polynomial g(X,Y) as sum c_(i,j) g(i,j). If f has order >=d, all analogous moments of degree <d are zero. Thus when g is the top degree of a polynomial in the vanishing ideal of S_m, this pairing is zero. The degree-d component of gr I(S_m) is spanned by such degree-d top parts: for a homogeneous multiple use multiplication by the same polynomial before taking the top part. Conversely the space of initial forms has dimension F_m(d)-F_m(d+1), the increase in evaluation rank from degrees <d to <=d (binomial-coefficient basis of the Taylor jets). This equals dim R(S_m)_d. Therefore the initial-form space is exactly the degree-d annihilator of gr I(S_m) under this perfect pairing. Annihilation of the ideal under the full differential action is equivalent: all coefficients of a lower-degree ideal element acting on h are pairings with its homogeneous monomial multiples in degree d. Hence H_(m,d) is the homogeneous harmonic space used by Reiner–Rhoades/Cavey. Multiplying by t^m gives their graded algebra. This also supplies an elementary proof of the relevant case of Cavey's Theorem 1.2.

### A2. Enough jets just below the width

The exact closed inequalities are 3j+2i>=0, j>=8i, 2j<=i+105m. Consider general column support S(h) with lower(i)=8i for i>=0, ceil(-2i/3) otherwise, and upper(i)=floor((h+i)/2). For h>=0 its nonempty columns are all integers from -L(h) to R(h), where, writing h=7a+b (0<=b<7),

    R(h)=floor(h/15), L(h)=3a+[b>=3]+[b>=6].
    N(h)=L(h)+R(h)+1.

For negative i write -i=3u+v (v=0,1,2); the thresholds are 7u+(0,3,6). Positive i has threshold 15i. Each column has a basis x^i y^lower(i) (y-1)^s through its length minus one. For s>=0 the columns supporting this basis vector are exactly those of S(h-2s).

Use the raw integer formula N(h) even at negative h. Set delta(s)=N(-2s)+s. Then N(h+105)=N(h)+52 and delta(s+105)=delta(s)+1. In fact an elementary bound suffices, without evaluating any 105-residue table. For h=7a+b the error L(h)-3h/7 equals [b>=3]+[b>=6]-3b/7, which is at least -8/7: on the three intervals b=0,...,2; b=3,...,5; b=6 its minimum is respectively -6/7,-8/7,-4/7. Also R(h)-h/15>=-14/15 by the Euclidean remainder. Consequently

    N(h) >= 52h/105 + 1 - 8/7 - 14/15 = (52h-113)/105,
    delta(s) >= (s-113)/105 > -2  (s>=0).

As delta(s) is integral this gives delta(s)>=-1 for every s>=0. Therefore for m>=1, 0<=s<52m-1 we have h=105m-2s>=0 and N(h)>=52m-s-1. Let D=52m. For jet order d<=D-1, solve successive v-degrees s<d using the above column basis: the x-powers from the N surviving contiguous columns span, after multiplication by a unit x^L, all polynomials of degree <N. They therefore give every u-jet of length d-s. Adding the corresponding basis vectors does not change any lower v-degree. Thus the whole jet map through total degree d-1 is onto. In particular with d=D-1, one can prescribe all terms below D-1, including the homogeneous monomial u^(D-2) and all lower terms zero. This proves

    t^m u^(52m-2) in H    for every m>=1.

No full critical-band rank formula or higher erosion is needed for this proof.

### A3. Exclusion at and above the width

At m>=1, the columns run from L=-45m to R=7m, width D=52m. If f has order >D, then f(x,1), after multiplication by x^(-L), is a polynomial of degree <=D with root order >D, so is zero. At order >=D exactly, write the coefficients of v^0,v^1 as

    g_0=x^L alpha (x-1)^D,
    g_1=x^L (x-1)^(D-1)(beta+gamma x).

These forms follow from the degree bound and respective root orders D,D-1. The first two columns L,L+1 are singletons of common height a=30m, and the last R is a singleton of height b=56m. The coefficient of v^1 at any such x-power is its height times the v^0 coefficient. Comparing the three indicated coefficients gives beta=-a alpha, gamma=b alpha, gamma-(D-1)beta=Da alpha. Hence (b-a)alpha=0; since b!=a, all three scalars vanish. In particular f(x,1)=0. Thus *every* element of H_(m,d) for d>=52m vanishes under v=0. This rules out the boundary slope without using any geometry beyond those three singleton columns.

### A4. Finite-generation contradiction

Let B be the image of the harmonic algebra under v=0, a bigraded subalgebra of k[t,u]. Its degree (m,d) is zero or one-dimensional, so its support is an additive semigroup of pairs. At m=0 only (0,0) occurs. Every nonzero bidegree with m>0 has d<52m, but (m,52m-2) occurs for every m>=1. If B were finitely generated, replace any finite set of generators by their finitely many bihomogeneous components (which lie in B). Ignore constants. Let M>=1 bound all positive first degrees of these homogeneous generators. Each degree (m_i,d_i) satisfies m_i<=M and d_i+1<=52m_i; therefore M d_i+m_i<=52 M m_i. All additive sums of their degrees satisfy Md+m<=52Mm. However the occurring pair (m,52m-2) with m=2M+1 violates this inequality: Md+m=52Mm+1. A homogeneous monomial of that degree cannot be a linear combination of products of generators because no product has the necessary bidegree. Contradiction. A finitely generated algebra has finitely generated image under a homomorphism, so H is not finitely generated.

This is the requested elementary proof for Cavey's exact triangle. The same proof, with 52 replaced by 6, applies to P_small=conv((0,0),(1,7),(-5,4)): the column thresholds in [the independent small-triangle proof](small-ehrhart-agent45.md) give the needed low jets: for h=13a+b the error in L(h)-5h/13 is at least -16/13 (minimize floor(b/3)-5b/13 on each length-three block), and R(h)-h/13>=-12/13; hence N(-2s)+s >= (s-15)/13 > -2. Integrality again gives slack >=-1; its first two singleton columns have height 4m and the last height 7m. Thus this much smaller triangle also has non-finitely-generated harmonic algebra.

## B. The interior-series positivity obstruction for every dilation

Let P now denote P_small. Use the exact closed and interior series E,Ebar in [small-ehrhart-agent45.md](small-ehrhart-agent45.md), independently obtained by A44 in [small-triangle-agent44.md](small-triangle-agent44.md). Here z=tq^6 and w=qz^2. The common denominator of those rational expressions reduces to

    D(t,q)=(1-t)(1-t q^6)(1-t^2 q^13).

A44 proves no common polynomial denominator can make both numerators nonnegative. We strengthen this to every kP, even allowing a denominator only for the interior series.

### B1. The exact reduced interior denominator survives every Veronese

For k>=1 set g=gcd(k,2), h=2/g. The coefficient extraction V_k described in the companion manuscript gives Ebar_(kP)=V_k(Ebar_P). A common polynomial denominator is

    D_k(t,q)=(1-t)(1-t q^(6k))(1-t^h q^(13k/g)).

Indeed D(s,q) divides D_k(s^k,q): each corresponding factor is raised to a positive integral geometric multiple, the last exponent being k/g in w=s^2 q^13. Multiplying by D_k(s^k,q) before applying V_k yields a polynomial, so D_k Ebar_(kP) and D_k E_(kP) are polynomials.

We prove no factor cancels from the interior series. The three binomials are irreducible and pairwise nonassociate over Q[t,q] because their exponent vectors are primitive and distinct: the last vector is (1,13k/2) for even k, and (2,13k) with odd second coordinate for odd k. For a primitive vector, unimodular monomial change in the Laurent polynomial ring converts the binomial into one variable minus one; a nontrivial monomial factor is excluded by the constant term.

First consider the poles at t=1 and t=q^(-6k), with q>1 real. For k=1, writing Ni=D Ebar, the exact expression gives

    Ni(1,q)=S0(q) [13]_q,
    Ni(q^(-6),q)=S0(q)(8q+5)/q^7,

where S0=[6]_q. These identities can be checked by multiplying the explicit series in Section 5 of the companion manuscript by D and canceling the extra 1-z (A44's displayed polynomial Ni gives the same evaluations). Both positive, hence the poles at 1 and q^(-6) are genuine. In the root-of-unity projector V_k, near either corresponding positive pole of D_k choose the local positive kth root. Only the identity root term is singular: other roots of unity do not turn a positive root into itself, and the distinct pole moduli 1,q^-6,q^-13/2 exclude the other pole factors. Hence the poles at 1,q^(-6k) persist.

For the third binomial use the nonnegative Hilbert coefficients themselves. For every m with km even and km>=2, the interior formula in the companion manuscript gives coefficient 1 at q-degree 13km/2-1 in the dilation km. Thus at fixed q>1,

    [t^m] Ebar_(kP)(t,q) >= q^(13km/2-1)

for an infinite arithmetic progression of m. The power series converges for 0<=t<q^(-13k/2) by the displayed rational denominator and diverges as t increases to this endpoint (the lower-bound subsequence is geometric with ratio tending to 1). Thus there is a genuine pole at the positive zero of the third binomial. Since that binomial is irreducible, it cannot cancel over Q[t,q]. This also proves the same statement after arbitrary real polynomial multiplication: even over R the primitive monomial binomials are irreducible. Consequently D_k is the exact reduced denominator of the interior series, not just a common closed/interior denominator.

### B2. The top weighted face for all k

Write Z=t q^(6k). Weight t^m q^d by d-6km, equivalently replace t=Z q^(-6k) and expand as a Laurent polynomial in q with coefficients in Q[Z]. The leading behavior of the original interior series is exceptionally simple:

    Ebar_P(Z q^(-6),q) = -q^(-1)+O(q^(-2))

as a formal expansion in q^-1 over Q(Z). To verify this directly use the exact rational expression: multiplying the low term by q gives leading 6Z/(1-Z)^2; the correction gives -5Z/(1-Z)+2Z; the high term gives -(1+Z+2Z^2+2Z^3)/(1-Z)^2. Their sum equals -1 identically. This is a rational-function Laurent expansion, not a claim about the sign of the series at positive (t,q) in its convergence domain.

Under V_k the substitutions are s=xi Z^(1/k) q^-6. The same leading -q^-1 is independent of xi, so averaging preserves it:

    Ebar_(kP)(Z q^(-6k),q) = -q^(-1)+O(q^(-2)).

Meanwhile D_k(Z q^(-6k),q)=(1-Z q^(-6k))(1-Z)(1-Z^h q^(k/g)) has leading -Z^h(1-Z)q^(k/g). Therefore the top-weight face of the actual reduced interior numerator N_(i,k)=D_k Ebar_(kP) is

    Z^h (1-Z) q^(k/g-1).

The q exponent here is the weight, not the original q-degree; the monomial substitution is injective on the original exponent lattice. This face is nonzero and vanishes at (Z,q)=(1,1).

Suppose D' is any nonzero polynomial denominator for Ebar_(kP) with polynomial numerator N'. Since D_k is reduced, D'=D_k Q for some nonzero polynomial Q, and N'=N_(i,k) Q. In the weighted grading its top face is the product of the displayed top face with the nonzero top face of Q; the product is nonzero in an integral domain. Evaluating it at (t,q)=(1,1) gives zero. A nonzero polynomial with all nonnegative real coefficients cannot have zero sum of coefficients. In fact this top face has both positive and negative coefficients. Thus N' always has a negative coefficient. This strengthens the author-level result for k=1, and is true without imposing any relation to a closed-series denominator.

All kP are lattice triangles with a three-binomial-factor common denominator D_k, so this gives an infinite family of simplex obstructions to the intended minimal-factor positivity assertion of Reiner–Rhoades Conjecture 1.1(ii). The literal existential wording of (ii) can make its condition on the chosen number of factors vacuous if one deliberately increases that number. We assert the exact stronger mathematical theorem, not an automatic new original count.

## C. Lean evidence and priority scope

[EhrhartFace45.lean.gz.b64](EhrhartFace45.lean.gz.b64) is an exact compressed Lean source (decoded blob 4ce37f155011f8fd19e7af905a7f02b1a5ec967c, encoded blob 9c80688089fd9a9e54d26f046ef463d369d6cb52). Reproduce:

    base64 -d EhrhartFace45.lean.gz.b64 | gzip -d > EhrhartFace45.lean
    lean --error=hasSorry -DwarningAsError=true EhrhartFace45.lean

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, strict exit 0. Four printed axiom reports, standard axioms only. Universal finite-support sign theorem: the coefficients of (1-Z)Q, for any nonzero polynomial Q after clearing rational denominators, have both signs, with no restriction on the length or signs of Q. Universal additive bidegree generator obstruction: every finite product with generator degrees (m_i,d_i) obeying m_i<=M, d_i+1<=Wm_i (or constant) satisfies Md+m<=MWm; it cannot reach (2M+1,W(2M+1)-2). These are the exact numerical implications in A4 and B2. The Laurent interpolation, harmonic-algebra identification, rational pole and top-face computations are proved mathematically above; not claimed fully formalized.

Sources: Cavey, *Graded Ehrhart theory and toric geometry*, arXiv:2508.19176, p. 3 immediately after the example of the precise triangle, and Example 4.1, p. 7; published DOI 10.1090/proc/17535. The indexed source explicitly requests an elementary proof because the existing argument depends on González–Karu geometry. The text was inspected 2026-12-12; PDF screenshot access failed. Focused searches on the exact requested elementary proof and harmonic-algebra literature found no prior such elementary argument. The previously known conclusion of non-finite-generation is not counted again; only the explicitly requested elementary proof is a distinct possible research target. Reiner–Rhoades source and latest conditional reciprocity literature as recorded in the companion manuscript. Scoped priority favorable, independent review and scope adjudication pending. A44's concurrent smaller triangle and k=1 top-face discovery are credited; A45's contributions are the elementary proof, the all-dilation reduced interior denominator and top-face obstruction, and the universal Lean sign/slope lemmas.
