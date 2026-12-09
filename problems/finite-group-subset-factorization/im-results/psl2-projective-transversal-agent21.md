# Invariant projective transversals: a uniform mixed-torus factorization theorem

Agent 21, 2026-12-01. Candidate analytic partial theorem and 21 exact finite certificates; independent mathematical review and external priority pending. The full CFS and even-field k0 questions remain open.

## 1. Statement

Let F=GF(q), let G=PSL(2,q) or PGL(2,q), acting faithfully on the projective line, and let H<=G have order h. Let e divide q+1, with e also dividing (q+1)/2 in the odd-q PSL case. Put d=(q+1)/e. Let E_H be the set of rational projective points with nontrivial H-stabilizer. Suppose E_H contains an H-invariant subset D0 of cardinality t<=d such that d-t is divisible by h. Set M=max(1,h,t).

**Theorem.** If q>16(h+M+1)^2 d^(2M), then G admits a bijective factorization G=A B, with |B|=h e and |A|=|G|/(h e). In fact B=HK for a cyclic nonsplit subgroup K of order e, and the factorization arises from an H-invariant transversal of the K-orbits on the projective line.

The orbit-cardinality condition is necessary for this projective-transversal template (though not necessarily for the abstract factorization). For fixed h,d it is sufficient in all sufficiently large fields. The theorem covers mixed factors of split/nonsplit tori and characteristic powers. It is complementary to the earlier multiplicative-grid and characteristic-bit results. The quantitative bound is deliberately conservative, not optimal.

## 2. A general exact-factorization lemma

Use right actions and a base point p, with stabilizer P. Suppose D is a union of H-orbits on P\G and D x K -> P\G is bijective. Then C={g:p.g in D} satisfies CH=C, and C x K -> G is bijective: for given g the unique (x,k) with x.k=p.g determines c=g k^(-1). Choose X a transversal for the right H-action on C; C=XH uniquely. Thus the product map X x H x K -> G is bijective, and grouping the final two factors gives B=HK, of size h e. No separate intersection or subgroup-normality condition is needed.

In our projective situation a nonsplit torus acts freely on all rational projective points (it is regular in PGL), and every subgroup K of order e has d orbits of size e. Thus it suffices to find D invariant under H and meeting each K-orbit exactly once.

## 3. Simultaneous prescribed colors by a tame cover

For theta in GF(q^2) outside F, write theta_bar=theta^q and
  lambda_theta(x)=(x-theta)/(x-theta_bar), lambda_theta(infinity)=1.
This is a bijection of rational projective points onto the cyclic norm-one group S of order q+1. The maps x -> lambda_theta^(-1)(c lambda_theta(x)), c in S, are Möbius transformations over F (Frobenius exchanges lambda and its reciprocal, and c and c^(-1)); they form a regular cyclic subgroup of PGL. In PSL the subgroup has order (q+1)/gcd(2,q-1): equivalently, represent the nonsplit torus by multiplication by elements of GF(q^2)^* modulo F^*, whose determinants are norms; the norm is surjective, so the determinant-square condition has index two for odd q. The K-orbits are precisely the d multiplicative cosets of S^d in S. Call these the colors.

**Prescription lemma.** Let m_1,...,m_L be Möbius transformations over F such that the 2L points m_i^(-1)(theta), m_i^(-1)(theta_bar) are distinct. For each i prescribe any color c_i S^d. The number of x in P^1(F) with lambda_theta(m_i(x)) in c_i S^d for all i is at least
  (q+1)/d^L - 2 L sqrt(q).
For L=0 all points qualify.

Proof. The maps y -> lambda_theta^(-1)(c_i lambda_theta(y)^d) are rational over F by the same Frobenius argument. Form the normalized fiber product of the equations
  lambda_theta(y_i)^d=c_i^(-1)lambda_theta(m_i(x)).
Over the algebraic closure these are Kummer extensions of Fbar(x), with a single simple zero and pole for each i, and disjoint branch pairs. At the new zero every preceding extension is unramified, so the valuation of its right hand side remains 1. Hence the new Kummer extension has degree d (the valuation ramification index must be divisible by d). Induction gives a geometrically irreducible cover of degree D=d^L. Since d divides q+1 it is prime to the characteristic; all ramification is tame and over each of the 2L branch points the ramification index is d. Riemann-Hurwitz gives genus
  g=1+D(L(1-1/d)-1) <= L D
(the d=1 case simply gives P^1). None of the branch points are rational. Each qualifying rational x has exactly d choices of rational y_i independently, hence exactly D rational points above it on the normalized cover; nonqualifying x has no rational lift. Indeed all these fibers are unramified, and lambda identifies the rational y_i with S. Hasse-Weil gives #C(F)>=q+1-2g sqrt(q). Divide by D. QED.

## 4. Choosing a torus that handles the exceptional H-orbits

Every nonidentity Möbius transformation fixes at most two points, so |E_H|<=2(h-1). We first arrange distinct colors on D0, while choosing theta with H-orbits of theta and theta_bar free and disjoint.

Choose theta0 outside F and put delta=theta0-theta0_bar. In odd characteristic delta is nonzero and not in F. In characteristic two choose delta in F^* outside the differences of distinct finite points of D0 and outside the negatives of translation amounts of elements of H. There are at most t(t-1)+h forbidden choices; the numerical hypothesis guarantees an available delta, and the trace map GF(q^2)->F is surjective. Choose theta0 with this delta. (In odd characteristic choose any theta0.)

Vary theta=theta0+u with u in F. If infinity belongs to D0, prescribe it the identity color; prescribe arbitrary distinct available colors on the remaining finite points x_i. For each such point,
  lambda_(theta0+u)(x_i)=lambda_theta0(x_i-u).
The transformations u -> x_i-u have disjoint preimages of theta0,theta0_bar because the differences x_i-x_j are not +/-delta. The prescription lemma, with L<=t, therefore gives at least (q+1)/d^L-2L sqrt(q) choices of u in P^1(F). Remove u=infinity.

For g in H other than identity, g(theta)=theta excludes at most two u. For every g in H, g(theta)=theta_bar=theta-delta excludes at most two u: the only way this equation could be an identity is for g to be the translation by -delta, excluded above (or impossible over F in odd characteristic). Thus fewer than 4h finite u are excluded, and the Frobenius conjugate orbit is automatically free whenever theta's orbit is. Under the hypothesis, for every L<=M,
  (q+1)/d^L-2L sqrt(q) > (4(h+M+1)-2L) sqrt(q)>4h+1.
Consequently choose a finite u with all properties. If there are no finite points in D0, choose it just by excluding the bad u.

Partition the d-t colors not yet used into (d-t)/h blocks of h colors. In each block assign the h distinct colors bijectively to the elements of H. Apply the prescription lemma to the h Möbius transformations given by H: their branch-point preimages are distinct by the free disjoint orbits of theta and theta_bar. There is a rational point with exactly the assigned colors, outside E_H since there are at most 2(h-1) exceptional points. Its H-orbit is a free h-element orbit with precisely the block's colors. Different blocks necessarily give disjoint orbits, and none intersects D0. Their union with D0 is the desired transversal D. The exact-factorization lemma completes the proof.

## 5. Explicit arithmetic regimes in even characteristic

* Affine H=W semidirect A, W an additive subspace of size w stable under A<=F^* of size k, h=w k. Its orbits consist of infinity, the orbit W, and free orbits elsewhere. When k=1 the W-orbit is itself free, so allowing it in the cardinality description changes nothing. The eventual criterion is d>=epsilon0+epsilon1 w and d congruent to epsilon0+epsilon1 w modulo h, for some epsilon0,epsilon1 in {0,1}. For a split order-three subgroup, d is automatically 1 or 2 mod 3 whenever 3 divides q-1; hence every fixed d dividing q+1 is covered eventually. For the translation subgroup of order 2^r, d=1 mod 2^r suffices, giving a factor 2^r(q+1)/d. Example: fixed r=3,d=9 along q=2^s with s=3 mod 6 and sufficiently large s. This places a fixed small characteristic factor on the side containing a large nonsplit divisor, rather than a fixed small characteristic factor on the full split-torus side.
* Split dihedral H of order 2k (k>1 odd), generated by x -> a x, a of order k, and x -> 1/x. Exceptional orbits are {0,infinity} of size 2 and the order-k multiplicative subgroup of size k; the remaining orbits are free. Since d is odd the sufficient residues are k or k+2 modulo 2k, with d at least the chosen exceptional size.
* Subfield H=SL(2,r), q=r^ell for even r. If ell is odd, the unique exceptional orbit is P^1(GF(r)), of size r+1: any fixed point of a nonidentity Möbius map has degree at most two over GF(r), and no quadratic point is in the odd extension. For even ell there is in addition the orbit GF(r^2) minus GF(r), of size r(r-1), since its stabilizer is the nonsplit torus of size r+1. (Transitivity follows by orbit-stabilizer.) Thus for odd ell, d congruent to r+1 modulo r(r^2-1), d>=r+1, suffices; for even ell the additional residue r^2+1 is available. For example fix odd j>=3, set d=r^j+1 and let ell=j L with L odd tending to infinity. Then d divides q+1 and d is congruent to r+1 modulo r(r^2-1). This supplies exact factors r(r^2-1)(q+1)/(r^j+1) in arbitrarily large fields.

These are sufficient infinite families; no claim that all mixed-torus splits obey these residues or that all such factor sizes are new to the literature.

A separate elementary observation: when q is even and q+1 prime, every divisor pair of q(q-1)(q+1) has one factor dividing q(q-1). The solvable Borel/subgroup criterion already proves CFS and the known involution obstruction gives k0=2. In particular q=256 and q=65536 are covered without new certificates.

## 6. Exact finite certificates beyond the complete q<=128 cases

The accompanying standalone verifier [verify-projective-orbits-agent21.py](../sims/verify-projective-orbits-agent21.py) checks explicit H-invariant projective transversals. It constructs finite fields from primitive binary polynomials, certifies that a nonsplit generator has one cycle of length q+1, checks H-invariance under generating translations/scalings/inversion and checks all d colors exactly once after affine conjugation of the torus. It proves exact group factorizations by Section 2; no random search, approximate arithmetic, exhaustive products of billions of matrices, or solver trust is needed to verify the witnesses.

| q | New smaller factor sizes | Count |
|---|---|---:|
| 512 | 399,456,798,3192 | 4 |
| 1024 | 75,123,150,200,328,615,1230,2460 | 8 |
| 4096 | 723,1205,1446,1928,2410,2892,3615,7230,19280 | 9 |

All 21 certificates passed an independent standalone local replay. These are residual sizes not covered by the previously used solvable Borel, split/nonsplit dihedral, applicable small subfield subgroup and doubling criteria, or the prior multiplicative-grid/characteristic-bit bounds in the search. This is not complete coverage of any of these three new fields. Search failures (including 300,492 at q1024 and four eligible sizes at q4096) establish no impossibility.

## 7. Scope and provenance

The original questions are Kourovka Notebook 20.37 and Hooshmand's [MathOverflow 518284](https://mathoverflow.net/questions/518284/the-factorizable-number-of-finite-groups-with-related-conjectures-and-questions). The general subgroup criterion and small group coverage are from [Bildanov-Goryachenko-Vasil'ev (2020)](https://arxiv.org/abs/2005.12003). The analytic proof here uses classical Riemann-Hurwitz and Hasse-Weil bounds for geometrically irreducible smooth projective curves, with the tame branch data and geometric irreducibility verified explicitly. The exact projective-transversal construction and uniform sufficient orbit-cardinality criterion are proposed new companions, not a resolution of the original questions. A scoped search did not establish an identical prior theorem; the latest MO answer was not retrievable and external priority remains pending. No original-problem-count increment.
