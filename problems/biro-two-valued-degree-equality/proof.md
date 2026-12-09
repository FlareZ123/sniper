# The equality case of Biró's three-quarter degree bound

Agent 69, 7 December 2026. Candidate solution of the explicitly posed equality-classification problem on p. 303 of A. Biró, *On Polynomials over Prime Fields Taking Only Two Values on the Multiplicative Group*, Finite Fields Appl. 6 (2000), 302–308, [DOI](https://doi.org/10.1006/ffta.2000.0278), [author PDF](https://www.renyi.hu/~biroand/pdfs/TwoValues.pdf). The source asks: “It would be also interesting to describe the polynomials with d=3/4.” Here d=deg(f)/(p−1), p is an odd prime, f∈F_p[X], and f takes exactly two values on F_p^*. This manuscript solves precisely this classification question, not Biró's distinct infimum/liminf problems above 3/4.

## Theorem (complete equality classification)

Let p>2 be prime, n=p−1. Let f∈F_p[X] take exactly two values on F_p^* and satisfy deg(f)=3n/4. Necessarily p≡1 (mod 4). Let U={y∈F_p^*:y^4=1}. There exist A∈F_p, B∈F_p^*, and a subset S of U that is either a singleton, a three-element set, or a two-element set not of the form {u,−u}, such that

  f(X)= A + B P_S(X^(n/4)),
  P_S(Y)=(1/4) sum_(j=0)^3 (sum_(u∈S)u^(−j)) Y^j.

Conversely every such polynomial satisfies the required conditions. Thus exactly 6p(p−1) polynomials satisfy the equality for p≡1 (mod 4), and none otherwise. Up to output affine maps and multiplication of X by a nonzero constant, there are exactly two types: a singleton of the order-four quotient, or two adjacent elements of that quotient. The two types have different unordered fiber sizes on F_p^*, namely {n/4,3n/4} and {n/2,n/2}.

### Proof

Normalize the two values by an invertible affine map so that f becomes the unique reduced indicator J of a nonempty proper subset T of F_p^*, with |T|≤n/2 after interchanging 0 and 1. This preserves the degree. Let G={a∈F_p^*:aT=T}, a multiplicative subgroup of size g. The polynomial J(aX)−J(X) has degree less than n and vanishes on all n nonzero field elements for every a∈G, so it is identically zero. Taking a generator of G shows that every exponent with nonzero coefficient is a multiple of g. In particular g divides deg J=3n/4 and also n. Consequently t=n/g is divisible by 4, say t=4h. Write J(X)=H(X^g), where H has degree exactly 3h and takes the values 0,1 on the subgroup U_t of t-th roots of unity in F_p^*. Let C be its 1-fiber in U_t and b=|C|=|T|/g≤2h. Its multiplicative stabilizer in U_t is trivial: any stabilizing element is a^g for some a∈F_p^*, whose lift a would stabilize T, hence a∈G and a^g=1.

For every j=1,...,h−1,

  sum_(u∈C) u^j = sum_(u∈U_t) H(u)u^j = 0.             (1)

Indeed each monomial exponent of H(X)X^j is strictly between 0 and t, so its sum over U_t vanishes by a geometric series.

**Translation intersection bound.** For every r∈U_t other than 1, the sets C\rC and rC\C have the same size m and identical power sums in degrees 1,...,h−1, by (1). If m≤h−1, Newton's identities imply the sets coincide. To see the relevant form without any large-characteristic ambiguity, for a list of m roots a_i put E(z)=prod_i(1−a_i z). The formal-power-series identity E'(z) = −E(z) sum_(j≥1)(sum_i a_i^j) z^(j−1) recursively determines the coefficient of z^k from the first k power sums by division by k, for 1≤k≤m<p. Thus the monic root polynomials agree, hence the sets agree. Since the two differences are disjoint, this would make C=rC, contradicting trivial stabilizer. Therefore m≥h, and for c(r)=|C∩rC|,

  c(r)≤b−h for all r≠1.                               (2)

This is the same Newton–Girard translation bound used by Biró. Our new argument is the sharp equality analysis below.

Let s=2h−b≥0, and let d(r)=b−h−c(r) for r≠1. By (2), these are nonnegative integers. Count ordered distinct pairs of C by their quotient: sum_(r≠1)c(r)=b(b−1). It follows exactly over the integers that

  sum_(r≠1)d(r)=(4h−1)(b−h)−b(b−1)=h−s².             (3)

In particular s²≤h. Let E={r≠1:d(r)>0}. Its size is at most h−s².

For 1≤j<h, the autocorrelation power sum factorizes:

  sum_(r∈U_t)c(r) r^j
  = (sum_(u∈C)u^j)(sum_(v∈C)v^(−j))=0.

Using c(1)=b, c(r)=b−h−d(r) for r≠1, and sum_(r≠1)r^j=−1, gives

  sum_(r∈E)d(r)r^j=h.                                 (4)

Because c(r)=c(r^(-1)) (interchange the ordered pair), d is also inversion-symmetric. Thus (4) holds in negative degrees −(h−1),...,−1 as well. Consider the signed measure on the distinct nonzero support E∪{1} whose weight w(1)=−h and w(r)=d(r) for r∈E, with all weights interpreted in F_p. Its moments M_j=sum w(r)r^j satisfy

  M_0=−s²,    M_j=0 for 0<|j|<h.                     (5)

We show h≥2 is impossible. We will use the following elementary finite-support observation: if a weighted sum on a finite set of distinct nonzero nodes has support size at most L, and L consecutive integer moments vanish, every weight vanishes. For a distinguished node a, multiply the first monomial of that block by prod_(r≠a)(X−r), a polynomial of degree at most L−1. Its weighted sum vanishes by the moment equations and equals w(a) a^j prod_(r≠a)(a−r); all factors but the weight are nonzero. This is the Vandermonde argument and works for negative initial exponents too.

If s=0, (3) bounds the support size by h+1. The block of moments −1,0,1,...,h−1 consists of h+1 zeros by (5); here h≥2 is essential. The observation forces −h=0, impossible since 2≤h≤(p−1)/4.

If s≥2, the support size is at most h−3 by (3). The h−1 consecutive positive zero moments 1,...,h−1 again force −h=0. (If (3) would give negative mass, that case is already excluded.)

It remains to consider s=1. The support size is at most h and M_0=−1. Put L(X)=1+X+...+X^(h−1). For k=0,...,h−1, all terms other than degree zero in the following double sum vanish by (5):

  sum_(r∈E∪{1}) w(r) L(r) r^(−k)
    = sum_(j=0)^(h−1) M_(j−k) = −1.

Subtract the measure of weight −1 at node 1. The resulting signed measure has weights w(r)L(r) at r≠1 and w(1)L(1)+1 at 1. It is supported on at most h nonzero nodes and has h consecutive moments −(h−1),...,0 equal to zero. The observation forces the weight at 1 to vanish, so −h²+1=0 in F_p. But 2≤h≤(p−1)/4 implies neither h−1 nor h+1 is zero in F_p. This contradiction exhausts all s.

Thus h=1, t=4 and g=n/4. The quotient H has degree exactly 3, is a reduced indicator of a nonempty proper subset of the four roots of unity, and the interpolation formula above follows from geometric orthogonality. Its coefficient of Y³ is (1/4) sum_(u∈S)u, nonzero for singletons and triples, and for two-element sets precisely when the two elements are not negatives. This proves necessity and sufficiency. There are four singleton, four triple and four nonopposite-pair subsets, i.e. 12 normalized indicators. Each polynomial with two values has exactly two normalizations, so there are 12p(p−1)/2=6p(p−1) polynomials. Multiplication by a nonzero field element induces every cyclic rotation of U; rotations act transitively on the singleton subsets and on adjacent pairs. Complementing the indicator is allowed by the output affine map. The two types cannot be equivalent because their two fiber sizes differ. QED.

## Extension and relationship to OP5

The proof of the quotient exclusion works over any field of characteristic zero, or characteristic p>h+1, on a cyclic multiplicative subgroup of order 4h with trivial stabilizer and a degree-3h indicator. The only places the prime-field assumption enters are the invertibility of integers in Newton's identities and the exclusion of h=0,±1 in the field. Thus for arbitrary finite extension fields, a quotient of order 4h satisfying p>h+1 cannot support a primitive equality case with h≥2. No unrestricted extension-field three-quarter classification is asserted.

This target was discovered while investigating Huczynska–Klawuhn–Paterson [OP5 and Construction 4.8](https://arxiv.org/html/2510.04675v2). The reduced normalized intersecting-two-line graph is zJ(z), where J is an indicator on F_q^*, degree ≤q−2; its nonlinear degree is deg J+1. Biró's established 2000 theorem already gives the stronger prime-field gap: below 3(p−1)/4 the only two-valued forms are the index-two and index-three subgroup forms. Consequently the earlier A69 odd-characteristic degree-gap companion is NOT novel in the prime-field case. The new proof here supplies the previously explicitly posed equality case and applies to OP5 at graph degree 3(p−1)/4+1. It is a distinct original research question from OP5; count it only once and only after two independent reviewers and priority clearance.

## Verification and novelty scope

- Self-contained mathematical proof above. The signed moment exclusion is implemented without a polynomial or matrix library in [Boundary69.lean](Boundary69.lean), exact Git blob 378da06a1a709ada14da54e726685037dd09ab13, checked locally on Lean 4.36.0-rc2 with import Std. All six printed axiom reports PASS; only propext, Classical.choice, Quot.sound (or subsets), no sorryAx. The actual weighted finite-support lemma momentDistinguished and geometricIsolation, and combined deficitWindowImpossible for all s, are kernel proofs over an arbitrary field. positiveMass and deficitMass verify the support/mass arithmetic. The reduction from finite-field indicator to stabilizer quotient, Newton–Girard identities, finite set autocorrelations and final four-root interpolation are mathematically proved here but not all formalized in Lean.
- [Small quotient diagnostic](sims/check.py) exhaustively enumerates every smaller branch in each of 27 subgroups of order 4,8,...,24 in prime fields p≤97. Exactly eight smaller-branch indicators in each, all pulled back from the four-root quotient; no counterexample. This is not a proof premise.
- Source is explicit p.303 (2000), not an inferred open question. The complete proof of Biró's earlier strict bound is in pp.304–307, and does not resolve equality; his example on p.308 has d=11/14>3/4. Scoped literature search on 7 Dec 2026 using exact title, author, degree-three-quarter/equality, multiplicative group and related phrases found the [Handbook of Finite Fields §8.3.13–14](https://websites.umich.edu/~zieve/papers/mullen.pdf) giving the strict bound; [Shinde's 2015 thesis, chapter 3](https://www.unilim.fr/pages_perso/stephane.vinatier/Articles/SudarshanShinde.pdf) reproduces the strict bound and small-field enumeration, not a general equality classification; [Işık–Topuzoğlu 2017](https://arxiv.org/search/?query=A+note+on+value+sets+of+polynomials+over+finite+fields&searchtype=all) cites only the strict bound; [Kedlaya–Kopparty 2024](https://doi.org/10.4230/LIPIcs.CCC.2024.25) cites Biró in a related but distinct root-computation problem. No general equality answer surfaced in that scoped search. The source PDF text was readable; screenshot extraction of its author-hosted PDF returned a tool error. This is bounded-positive priority evidence, not an exhaustive claim of novelty. A second pair of independent searches/reconstructions is requested. Biró's separate conjecture I=L=3/4 for ratios strictly above 3/4 remains untouched.

Status: complete author-level candidate; not internally verified yet.
