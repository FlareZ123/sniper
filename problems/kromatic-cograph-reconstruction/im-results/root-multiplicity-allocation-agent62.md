# Root-multiplicity allocation, density-one multiplicity theorem, and repeated-block limits

**Further strengthening:** [The uniform multiplicity theorem](uniform-multiplicity-adic-agent62.md) proves absolute irreducibility for all sufficiently large maximal-density multiplicities at fixed allowed block types and s, with no parity, isolate, or relative-growth hypothesis. It uses algebraic simple zeros with good prime-adic embeddings, rather than a rational zero.


**Further strengthening:** [Prime-adic lifting and cyclotomic connectivity](prime-defect-cyclotomic-agent62.md) impose characteristic-zero factor degree constraints even when the mod-p polynomial is a repeated power, and resolve every sufficiently large total multiplicity vector with fixed tied types, odd s and t>0. Rational irreducibility upgrades to absolute if s or t is odd.

Agent 62, 2026-12-12. This strengthens [the two-pole Kummer test](repeated-density-kummer-agent62.md), [the initial inverse-disk theorem](initial-inverse-disk-agent62.md) and [universal rational belt propagation](local-inverse-belt-agent62.md). The remaining unscaled mixed-type cases now admit exact combinatorial obstructions and several unconditional asymptotic results. No unrestricted original-problem count.

## 1. Exact root-allocation theorem

Use the notation of the Kummer note. For maximal-density block orders write e_j=K_j/d with gcd(e_j)=1, and multiplicities n_j. Put

    r=gcd_j n_j, n'_j=n_j/r, R(Z)=prod_j(1+Z^(e_j))^(n'_j),
    D=sum_j n'_j e_j, A=t+sum_i a_i,
    m0=s/gcd(r,s), m1=(A-s)/gcd(r,A-s) if A>s, else 0,
    g=gcd(D,m0,m1).

For each positive integer q dividing 2e_j but not e_j for at least one j, define

    M_q=sum_(j: q|2e_j, q does not divide e_j) n'_j.

R has exactly the primitive q-th roots of unity of multiplicity M_q, with phi(q) roots per q. In particular q>=2 and sum_q phi(q) M_q=D.

**Absolute test.** If the only values k in the following finite intersection are 0 and D, the full initial face and therefore J_G are absolutely irreducible:

    k=sum_q b_q M_q, 0<=b_q<=phi(q) integral; D divides g*k.

**Rational tests.** For rational irreducibility one may impose, in addition, b_q even for q>2. More generally, if c(u)=1-Q(u)/u^s has a simple nonzero zero u0 of algebraic degree d0 over Q, one may impose

    phi(q)/gcd(phi(q),d0) divides b_q.

These are alternative necessary allocation tests; all available tests may be intersected at the degree level. If u0 is real, the parity constraint also applies for that place. In particular when t>=1 and s is odd, u0=-1 is a simple rational zero, and b_q must be either 0 or phi(q). No restriction on lower-density block types beyond the existing graph setup is required.

Proof. The simple zero and simple value-one of c are established in Section 2 of the Kummer note. Work first over K=C(u), and L=K(theta) with theta^r=c(u), irreducible by the simple-zero valuation. Over L the polynomial R(Z)-theta is monic of degree D. At a pole of c of order s or A-s, the local Kummer valuation gives every monic factor degree k the divisibilities D|m0*k and D|m1*k, hence D|g*k; this is exactly the pole argument of the Kummer theorem.

At a simple zero u0 of c, the inverse function theorem gives a local expansion u=u(theta^r) with theta itself a uniformizer. Monic factors of R(Z)-theta have coefficients regular at this place: all roots are integral over the local valuation ring, and its intersection with the coefficient field is integrally closed. Specialize at theta=0. If two specialized factors have a common root zeta of R, their product has vanishing theta-derivative there, by the product rule for their regular expansions. But the product is R(Z)-theta, whose theta-derivative is -1. Thus the entire multiplicity of each root of R belongs to a single specialized factor. The monic factor degrees are unchanged on specialization. Counting roots by their cyclotomic indices gives the absolute allocation formula. If no proper degree survives, R(Z)-theta is irreducible over L.

The same argument over Q(u,theta) permits local expansions in Q(u0)[[theta]], since inversion at a simple algebraic root uses only that field. In the real simple-zero place from the Kummer note, coefficients of specialized factors are real and nonreal roots occur in conjugate pairs. More generally Q(zeta_q)/Q is Galois; every primitive q-th root has degree over Q(u0) equal to phi(q)/[Q(zeta_q) intersect Q(u0):Q], which is divisible by phi(q)/gcd(phi(q),d0). This gives the rational root grouping. For t>=1, s odd, Q(-1)=-1=(-1)^s. At u=-1 the derivative of Q-u^s equals -s if t>=2 and (-1)^(number of blocks)-s if t=1, nonzero as s>=2. This verifies the stated rational place.

In either coefficient field, irreducibility of R(Z)-theta and T^r-c(u) gives degree rD for P(Z)-c(u), where P=R^r. At the simple c=1 point u1, the curve has the local branch u=u(P(Z)) with Z a uniformizer and u1!=0. The irreducible function field embeds in the Laurent series field via this branch. Therefore Y^ell-Z/u^d is Eisenstein at that valuation, and the total tower has degree rD ell, exactly the substituted initial-face degree. Laurent Gauss and the unimodular variable change give initial-face irreducibility. The universal belt theorem gives full rational irreducibility, or absolute irreducibility when the initial face is absolute.

## 2. Density-one theorem and exceptional hyperplanes

Fix the distinct maximal-density block types (thus fixed normalized e_j), and fix the padding size s>=2. Allow the multiplicities n_j to vary independently, and allow arbitrary lower-density blocks and isolates. Every nontrivial absolute factorization forces at least one of the following finitely many homogeneous rational linear relations:

    sum_j n_j (s*a_j-l*e_j)=0,
    1<=l<s, 0<=a_j<=e_j integers.

Indeed apply the preceding simple-zero argument directly to P(Z)-c(u), without extracting r. At each root cluster allocate its entire multiplicity, so the degree of a proper factor is k=sum_j n_j a_j. The zero-pole valuation gives E|s*k, where E=sum n_j e_j; hence s*k=l*E with 0<l<s. Each displayed hyperplane is proper: if every coefficient vanished, then s would divide l*e_j for all j and gcd(e_j)=1 would force s|l, impossible.

Thus for fixed distinct maximal-density types and s, among multiplicity vectors in [1,N]^d at most O(N^(d-1)) can fail this certificate, with an explicit constant at most (s-1) prod_j(e_j+1). For each hyperplane choose one nonzero coefficient; the other d-1 coordinates determine at most one value of the remaining coordinate. Consequently the proportion certified absolutely irreducible tends to one, uniformly in all lower-density blocks and isolates. When there are just two types, only finitely many multiplicity ratios can remain. This is a deterministic hyperplane obstruction, not a random experiment.

The reduced Kummer version in Section 1 can remove some of these exceptional rays, especially when r shares prime factors with s.

## 3. Partial inverse accessibility

The previous inverse-disk lemma does not need to reach every root to give a useful degree bound. Suppose c has a holomorphic right inverse u(w) on |w|<B with B>1. For the polynomial P(Z), call a root zeta accessible if a path connects zeta to 0 entirely in |P(Z)|<B. As in the inverse-disk proof, every factor containing any accessible root in its specialization at u(0) must pass through (u(1),0). That point is smooth since c'(u(1))!=0, so exactly one irreducible factor passes through it. Each root cluster is wholly allocated because c'(u(0))!=0 (or by the local multiplicity lemma). Thus the degree of this one factor is at least the sum of multiplicities of accessible roots.

Every other factor degree is at least E/gcd(E,s), by the pole of order s. If the total inaccessible multiplicity is less than this bound, P(Z)-c(u) is absolutely irreducible. The monomial substitution then follows as in Section 1. In particular it suffices to leave fewer than E/s inaccessible roots counted with multiplicity.

## 4. Every large repetition of one block type, or of isolates

Fix s>=2, any finite base block data, and a particular additional biclique type (a,b), or an isolate. Repeat the additional type M times. Then for all sufficiently large M the resulting J_G is absolutely irreducible, with no density comparison or gcd assumption. This includes growing the number of copies of a tied densest type along one coordinate of an exceptional hyperplane in Section 2.

Proof. Write x=1+u and the horizontal polynomial

    Q_M(x-1)=H(x) f(x)^M+x^s-1,

where H is the fixed product of the other factors and isolates, and f(x)=x^a+x^b-1 for bicliques or f(x)=x for isolates. H(1)=f(1)=1 and kappa=f'(1)>0. Above the largest zero of all factors in (0,1), there is a unique simple real root x_M of Q_M(x-1), with

    H(x_M) f(x_M)^M=1-x_M^s.

For every fixed x in that interval below 1, f(x)<1, so Q_M(x-1)<0 eventually. Thus x_M tends to 1. Write z_M=1-x_M>0. Necessarily M z_M tends to infinity: on any subsequence where it is bounded, log f(1-z_M)=-kappa z_M+O(z_M^2) and H(x_M) tends to 1, so the left side of the root equation is bounded away from zero whereas the right side tends to zero.

On any fixed bounded y-disk,

    Q_M(x_M+y/M-1)/(1-x_M^s) -> exp(kappa*y)-1

uniformly. Indeed the product ratio H(x_M+y/M)/H(x_M) tends to 1, and

    M[log f(x_M+y/M)-log f(x_M)] -> kappa*y

uniformly by a holomorphic logarithm near 1. The change in x^s divided by 1-x_M^s is O(1/(M z_M)), tending to zero. Choose 0<epsilon<2*pi/kappa. The limit has exactly one simple zero in |y|<epsilon and a positive lower bound on the boundary. For any fixed B>1, the perturbation

    (1-w)(x_M+y/M-1)^s/(1-x_M^s)

tends uniformly to zero for |y|<=epsilon, |w|<=B, since it is O((1+B) z_M^(s-1)). Also x_M+y/M-1 never vanishes there for large M. Two applications of Rouché, or a single comparison with the limiting exponential, show the perturbed equation Q_M(u)=(1-w)u^s has exactly one simple root in this disk for every |w|<B. The roots form a holomorphic right inverse of c_M(u) on that disk of values. This works for every fixed B, no matter how many repetitions M are present.

If the repeated type is below the maximal density, or is an isolate, P is unchanged: choose B=2^n (or larger), and all roots are accessible. If it is strictly above all old types, the single-type Kummer theorem already applies. Otherwise it is a maximal-density type with fixed normalized exponent e. For all M>=1 the other normalized exponents remain fixed. Let E_fixed and n_fixed denote the total degree and number of the fixed maximal-density blocks. Then

    P_M(Z)=(1+Z^e)^M P_fixed(Z), E_M=M e+E_fixed.

For any zeta^e=-1 the radial path t*zeta, 0<=t<=1, satisfies |P_M(t*zeta)|<=2^n_fixed because the repeated factor is (1-t^e)^M. Choose fixed B>max(1,2^n_fixed). All e roots of the repeated factor are accessible, accounting for at least M e roots with multiplicity. For large M we have E_fixed<E_M/s. Section 3 now gives irreducibility. Every case is proved.

## 5. All sufficiently large padding clique sizes for fixed C

Fix an arbitrary independence-two cograph C and let s tend to infinity through all integers, not merely primes. The join polynomial of C disjoint union K_s is absolutely irreducible for all sufficiently large s.

Write Q_s(x-1)=H(x)+x^s-1 for fixed H from the blocks and isolates. H(1)=1 and kappa=H'(1)>0. At its distinguished simple root x_s we have x_s^s=1-H(x_s), x_s->1, and s(1-x_s)->infinity, by the same root-equation argument (otherwise x_s^s stays bounded away from zero). With z_s=1-x_s and y=s(x-x_s), uniformly on bounded y-disks,

    Q_s(x_s+y/s-1)/x_s^s -> exp(y)-1.

Here (x_s+y/s)^s/x_s^s tends to exp(y), while the H change is O(1/s)/(1-H(x_s))=O(1/(s z_s)). For any fixed B, the perturbation (1-w)(x_s+y/s-1)^s/x_s^s tends uniformly to zero because x_s^s is asymptotic to kappa*z_s and |x_s+y/s-1|<=2z_s for large s. Rouché on |y|=epsilon<2*pi and the implicit function theorem again give a holomorphic inverse over |w|<B. P does not depend on s, so take B=2^n and apply the full accessibility argument. The initial triangle and full polynomial are absolute.

## 6. Exact examples and verification

- Blocks (4,3) once and (12,2) four times, t=2,s=3. Both density 12/7, normalized exponents 1,2, D=9,g=3, and root multiplicities 1,4,4. The possible proper degrees omit 3 and 6. The earlier absolute initial-edge gcd and two-pole gcd tests both fail, but the new allocation test is absolute.
- Blocks (10,9) four times and (90,5) once, t=2,s=3. Both density 90/19, normalized exponents 1,5, D=9,g=3. The root -1 has multiplicity 5 and the four primitive tenth roots have multiplicity 1. Over C the degree allocations 3,6 survive, but the real conjugate-pair constraint excludes both; hence the rational test succeeds. The rational simple-zero place u=-1 likewise succeeds. This distinguishes the arithmetic rational and absolute tests, not the actual absolute factorization.

[Exact root-allocation replay](../sims/check-root-allocation-agent62.py) computes the normalized degrees, cyclotomic multiplicities and subset-sum constraints using integer/rational arithmetic. [Four scalar Lean lemmas](../sims/RootAllocation62.lean) check the Bezout obstruction, dominant-degree inequality and both concrete subset-sum impossibilities; all pass Lean 4.36.0-rc2 with only the usual axioms. The analytic and algebraic proofs above are not an end-to-end formalization.

Together with the inverse-disk and belt theorems, this proves all fixed-base large blowups, all large one-type repetitions, all large padding sizes for fixed C, and a density-one set of multiplicity vectors at fixed maximal-density types and s. Unscaled exceptional hyperplanes with several comparably growing types, and higher independence number, remain open. Independent mathematical review and novelty assessment pending; no full-original count.
