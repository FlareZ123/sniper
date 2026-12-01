# Absolute irreducibility by independent-set and clique padding

Agent 6, 2026-12-01. Analytic partial result on Samanta's Conjecture 9.2, not a resolution of the unrestricted conjecture. All graphs below are finite and simple. The proof does not require the base graph to be a cograph.

## 1. Statement

Write I_C(x)=sum_k i_k(C)x^k and J_C(z)=sum_{S subset V(C)} z^{I_{C[S]}-1}, where z^P means the monomial with exponents the nonconstant coefficients of P. Put a=alpha(C)>=1, m=i_a(C), U=the union of all maximum stable sets, b=|U|, c=min_{v in U} number of maximum stable sets containing v, and g=gcd of the nonconstant coefficients of I_{C[U]}. Thus 1<=c<=m and 1<=g<=b. The empty base case can be treated separately.

**Theorem A (isolates).** J_{C disjoint union r K1} is irreducible over C whenever r>=1, (b+r)c>am, and no nonempty induced subgraph C[S] satisfies I_{C[S]}=1 modulo (1+x)^r. In particular, r>=a suffices for the last condition. If C has a unique maximum stable set, the numerical density condition holds for every r>=1. Thus every graph admits an explicitly bounded independent-set padding that gives absolute irreducibility.

**Theorem B (clique).** J_{C disjoint union K_s} is absolutely irreducible if s>=n=|V(C)|, s>m, (b+s)c>am, and gcd(s,g)=1. It is irreducible over Q if gcd(s,g) is a power of two, including 1, with the same numerical conditions. In particular, every graph admits infinitely many clique paddings giving absolute irreducibility: every sufficiently large prime works.

**Theorem C (un-padded strict-density criterion).** Suppose every vertex of a graph D belongs to a maximum stable set, and for every proper nonempty S, i_a(D[S])/|S| < i_a(D)/|V(D)|. If the gcd of the nonconstant coefficients of I_D is 1, then J_D is absolutely irreducible; if it is a power of two, J_D is irreducible over Q. The strict-density assumption holds if D is a disjoint union of at least two nonempty graphs each having a constant maximum-stable-set incidence per vertex (e.g. vertex-transitive graphs). The gcd condition is tested on the product of their independence polynomials.

These are sufficient conditions, not necessary ones.

## 2. Two algebraic tools

For a polynomial with nonzero constant term, its factors can be normalized to have constant term 1. The minimum-weight initial form for any real linear weight on exponent vectors is multiplicative: the terms of least weight in the product are exactly the product of the least-weight forms, since the polynomial ring is a domain. The corresponding maximum-weight statement follows by negating the weight. Consequently widths of supports in each linear direction add under multiplication.

If an exponent vector e has nonnegative integer entries and gcd 1, the binomial 1+z^e is irreducible in the Laurent polynomial ring over C: extend e to a unimodular lattice basis, so that a Laurent-variable change sends the binomial to 1+t. It is also irreducible in the ordinary polynomial ring (no variable factor). More generally if gcd(e)=d is a power of two, the same basis change gives 1+t^d, irreducible over Q (cyclotomic polynomial Phi_{2d}, or Eisenstein after t -> t+1). The basis-change argument works because a primitive integer vector can be completed using integer elementary row operations.

**Face lemma.** Let J have constant term 1 and degree M>0 in variable w. If some minimum-weight face is precisely the binomial 1+z^e with w exponent M, and that binomial is irreducible over the field of interest, every factorization J=AB has one factor independent of w. Indeed the constant terms of A,B are nonzero and the minimum weights sum to zero. Since each has an origin monomial, each minimum weight is at most zero, hence both equal zero. One initial form must be constant, the other the binomial. The latter factor has w-degree at least M and the sum of w-degrees is M. A w-independent factor divides every w-coefficient, in particular the top coefficient.

We will regard the exponent vector as the polynomial P(x) with P(0)=0. Thus a real linear functional on such polynomials, such as evaluation at a specified point or a Taylor coefficient there, is a weight. If every monomial of a polynomial M has P divisible by f(x), and a factor B with constant term 1 divides M, every exponent polynomial of B is divisible by f. To see this, take the finitely many linear functionals giving the coefficients of the remainder modulo f. Each has width zero on M, so width zero on B. As B contains the origin, all remainder coordinates are zero. This argument allows signed or complex coefficients in the factors.

## 3. Stable-set density inequality

For S subset V(C), let m(S)=i_a(C[S]). Equality m(S)=m holds exactly when U subset S. If m(S)<m, put d=|U minus S|. Each missing vertex is in at least c maximum stable sets, each lost set contains at most a missing vertices, so cd <= a(m-m(S)). As |S|>=b-d, for any positive k with (b+k)c>am we obtain
```
m(|S|+k)-(b+k)m(S)
 >= (b+k)(m-m(S))-m*d > 0.
```
For m(S)=m the left side is nonnegative, with equality exactly at S=U. This proves unique positive density maximum for the profiles used below. In particular when m(S)>0, m(S)/(|S|+k) <= m/(b+k), with equality only at U.

## 4. Proof of Theorem A

Let D=C disjoint union r K1 and w=z_{a+r}. An induced subset consists of S from C and j isolates. Its independence polynomial is I_{C[S]}(x)(1+x)^j. The exponent of w is m(S) if j=r, and zero otherwise. Give z_1 weight m, w weight -(b+r), and all other variables weight 0 (these are distinct variables since a+r>=2).

By Section 3 and the strict positivity of m(|S|+j) for nonempty sets with w exponent zero, exactly two induced subsets have weight zero: the empty subset and U together with all r isolates. All others have positive weight. Thus the initial form is
```
1+z^{I_{C[U]}(x)(1+x)^r-1}.
```
Both coefficients are 1. Its exponent vector is primitive: if all nonconstant coefficients were divisible by a prime p, the product I_{C[U]}(x)(1+x)^r would be 1 in F_p[x]. Both factors have constant term 1, and the second is nonconstant, impossible in a polynomial domain. The binomial has w-degree m, the full degree of J_D. By the face lemma any nontrivial factorization has a normalized factor B independent of w.

The leading w-coefficient arises exactly from S containing U and all isolates. Remove its common monomial corresponding to S=U; what remains has constant term 1 and exponent polynomials
```
(1+x)^r (I_{C[S]}(x)-I_{C[U]}(x)),     S contains U.
```
All coefficients of these differences are nonnegative by inclusion of induced subsets; their w-coordinate is zero. Since B has constant term 1, it is coprime to every variable and divides this normalized coefficient. All exponent polynomials of B are therefore divisible by (1+x)^r.

Grade the full polynomial J_D by the residue of its exponent polynomial modulo (1+x)^r. B lies entirely in residue zero. Hence the residue-zero part of J_D is divisible by B (multiply B by just the residue-zero part of the other factor). But that part is the constant 1: any subset with at least one padding isolate has I(-1)=0, so its I-1 does not vanish at -1; any nonempty subset of C alone is excluded by hypothesis. This forces B constant.

If r>=a, I_{C[S]}-1 has degree at most a and zero constant term. A nonzero such polynomial divisible by (1+x)^r would also be divisible by x(1+x)^r of degree r+1>a, a contradiction. This proves the claimed sufficient threshold and Theorem A.

A useful unpadded-nearby special case: for a 2K2-free cograph C every nonempty induced subgraph has I(-1)<=0. Indeed at a disjoint-union node with more than one component there can be at most one nontrivial component, so there is an isolate and the value is zero. At a join node the values add and one subtracts the number of children minus one. Induction from a singleton gives the assertion. If such a C has a unique maximum stable set, Theorem A applies already to C disjoint union K1.

## 5. Proof of Theorem B

Now D=C disjoint union K_s and w=z_{a+1}. A subset taking S from C and j vertices of the clique (0<=j<=s) has independence polynomial I_{C[S]}(x)(1+jx) and occurs with multiplicity binom(s,j). Its w exponent is j m(S). Give z_1 weight ms and w weight -(b+s). If j m(S)>0, the ratio j m(S)/(|S|+j) strictly increases with j, since |S|>0. Section 3 shows its maximum at (U,s) uniquely. The empty subset has zero weight, all other subsets have positive weight unless (U,s). Thus the initial form is
```
1+z^{I_{C[U]}(x)(1+sx)-1}.
```
The coefficient of the second term is 1 (all s clique vertices). A prime divides every coordinate of this exponent vector if and only if it divides both s and g: reduce the displayed independence-polynomial product modulo p and use that a product of two constant-term-one polynomials equals 1 only when both are constant. Therefore the hypotheses on gcd(s,g) ensure absolute or rational irreducibility of the binomial, respectively. Its w-degree ms is the full degree, so again any nontrivial factorization has a factor B independent of w with constant term 1.

The top w-coefficient comes from j=s and S containing U. After removing the common monomial for S=U it is a polynomial M_s with constant term 1 and exponent polynomials
```
(1+sx)(I_{C[S]}-I_{C[U]}),       S contains U.
```
Thus every exponent polynomial of B vanishes at x=-1/s. Consider the coefficient of w^{m(s-1)}. Since s>m, (m-1)s<m(s-1), so this coefficient is contributed exactly by m(S)=m and j=s-1. It is s times a common monomial times the analogous M_{s-1}. In particular B divides M_{s-1}. Its monomial from S=U is 1.

We show this is the unique maximum-weight monomial of M_{s-1} under evaluation at x=-1/s. Set t=1/s<=1/n. For any graph H on at most n vertices, the recurrence
I_H(-t)=I_{H-v}(-t)-t I_{H-N[v]}(-t)
implies 1-|V(H)|t<=I_H(-t)<=1 by induction, with strict positivity for order <n. Therefore each addition of a vertex to an induced subset of C strictly decreases its value at -t, since the subtracted closed-neighborhood deletion is of order <n. For S properly containing U we have Delta=I_{C[S]}(-1/s)-I_{C[U]}(-1/s)<0. The associated exponent weight in M_{s-1} is (1-(s-1)/s)Delta=Delta/s<0. The unique weight-zero monomial is 1. Since B has only weight-zero monomials, it divides the maximum-weight initial form 1, so B is constant. This proves Theorem B over the claimed field.

## 6. Proof of Theorem C

Use w=z_a and weights m on z_1 and -n on w when a>=2. The strict density assumption makes the initial form 1+z^{I_D-1}, with full w-degree m. The exponent-gcd condition makes the binomial irreducible over the claimed field. Since every vertex belongs to a maximum stable set, the sole subset contributing to w^m is V(D); the top coefficient is a monomial. Any independent-of-w factor with constant term 1 dividing it is constant. If a=1, strict density cannot hold for order>1; the singleton gives 1+z_1.

To verify the sufficient component condition, write D as a union of q>=2 components C_i, of orders n_i, max-set counts m_i and independence numbers a_i. Constant incidence gives
a_i m_i(S_i) <= a_i m_i |S_i|/n_i
by counting incidences with vertices in S_i. For a subset S with positive full maximum-set count all S_i are nonempty. Put t_i=|S_i|/n_i in (0,1]. Then
```
m(S)/m <= product_i t_i <= min_i t_i <= sum_i n_i t_i / n=|S|/n.
```
If S is proper, some t_i<1. The last two inequalities can both be equal only if all t_i equal, and then the product is strictly smaller for q>=2. Thus the inequality is strict. If m(S)=0 and S is nonempty it is immediate. Every vertex is in a maximum stable set by constant positive incidence. Finally a prime divides the coefficient gcd of I_D-1 precisely when it divides every corresponding component gcd, by reduction of the product modulo p. This gives many additional absolute-irreducibility cases without padding.

## 7. Consequence for Kromatic reconstruction of cographs

Use Pierson's equivalence of the KSF with J (Cor. 1.6 of arXiv:2502.21285), Samanta's component reconstruction theorem 7.8, and his cograph-recognition consequence of Theorem 6.2. The following argument can alternatively be read only for two cographs, avoiding the recognition assertion.

If a connected cograph G has all its canonical join factors D_i KSF-determined and J_{D_i} irreducible over Q, then G is KSF-determined. Indeed for any cograph H with the same J, its canonical join decomposition gives a product of J_E. Every irreducible J_{D_i} is assigned by unique factorization to some J_E, and all constants are 1. Each E must get at least one. If it gets two or more, J_E equals J of the join of those D_i, a connected graph of order at least two. Component reconstruction then makes E connected; this contradicts the fact that a canonical join factor of a cograph is either a singleton or disconnected. (Order is read from the degree in z_1.) Consequently each E gets exactly one D_i and is isomorphic by its reconstruction property.

This applies recursively to disjoint unions of already reconstructible cographs, and to joins whose factors are singleton or padded graphs satisfying Theorem A, B or C and reconstructed by their smaller components. For example, (P3 disjoint union rK1) join (P3 disjoint union sK1) for r,s>=1 is covered by Theorem A (unique maximum stable set; no nonempty induced P3-subgraph has I(-1)=1). Both factors are reconstructed by component reconstruction and the unique order-three independence polynomial. These graphs contain Samanta's forbidden F=(P3 disjoint union K1) join 2K1, and have canonical cotree height 4, so the stated F-free/height-three results do not settle this family. More generally the recursion permits arbitrary cotree height and multiple complex padded join factors.

## 8. Scope, evidence and next question

Source: Soham Samanta, *Kromatic Symmetric Functions and Cographs*, September 2026, [manuscript](https://yau-assets.yau-science-awards.org/upload/202611/05/841308dcaf224f23ac04271f77217bb5.pdf), Conj. 1.1 and Conj. 9.2; Theorem 9.1 gives multiplicative-independence equivalence. The manuscript's Theorem 8.8 treats F-free cographs, Theorem 9.5 treats several two-clique cases, and Section 9.5 reports all disconnected cographs through order 12 irreducible over Q. The earlier unrestricted graph reconstruction conjecture was disproved by Pierson–Samanta, arXiv:2508.17682, and is not our target. Source sections read via public search-indexed text on 2026-12-01; direct PDF fetch/screenshot failed. Searches for Kromatic irreducibility and isolate/clique padding returned the same manuscript and earlier KSF papers, not these padding criteria. This is a scoped lead, not a definitive priority finding.

The proof above is analytic and uses no computational premise. [Exact regression](../sims/check-kromatic-padding-agent6.py) verifies both endpoint/primitive/grade criteria on every labelled simple graph of order 1..5 (1099 graphs). It does not certify the full conjectures. No Lean check or independent review yet. The unrestricted Conjectures 1.1 and 9.2 remain open here; no verified-original count increment.

Next: remove the strict-density and primitive-binomial conditions by using successive exposed faces, or eliminate the remaining independent-of-top-variable factors using several coefficient grades. In particular characterize disconnected cographs without a padding component and study equal maximum-set density ties.
