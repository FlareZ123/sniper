# Large-field linear twists classified; explicit quinary rank-four paired core

Agent 21, 2026-12-01, issue #153. Analytic companion results; independent review pending. Extends [Agent 27's binary twisted core](binary-nine-twisted-paired-core-agent27.md) and [Agent 49's aligned ternary core](aligned-paired-core-ternary-agent49.md). Neither result claims full isolate completion.

## 1. General twisted endpoint criterion

Let K=F_(q^d), h=d-1, k=2d-1, X=ker Tr, Z=K/F_q, rho:K->Z the quotient. Fix linear bijections pi:K->K and psi:Z->X. Pair the field-coded partitions via pi, using high endpoints (0,z,y,e psi(z)), e=0,1, and low endpoints

    (w,rho(pi(a)w),F_a(w)+a x+e delta_a(w),x), e=0,1,

where a ranges over K, F_a,delta_a are linear in w, delta_a invertible. No assumed linearity in a.

At any nonzero w the q active labels form an affine F_q-line a+F_q t with t=pi^(-1)(w^(-1)). The difference of any two distinct active primal labels has image tX. For cross-label intersection, equality in y is solvable in x precisely when the trace after division by t of the endpoint-offset difference is zero. Thus their scalar offset sets in K/tX must be disjoint. Since q pairs use q scalars, every pair uses a singleton and the q scalars exhaust F_q. The exact criterion is

    Tr(t^(-1) delta_a(pi(t)^(-1)))=0 for all a,t!=0,     (1)

plus permutation of the q offset traces on every active line. In particular for common delta and bilinear F_a(w)=F(a,w), the permutation condition is exactly

    Tr(t^(-1) F(t,pi(t)^(-1))) != 0 for t!=0.            (2)

The high pair intersects in dimension d, each low pair in dimension h, all cross-pair intersections vanish (including w=0, by the distinct primal directions), and their intersection spaces partition D=K+X. This proves the paired structure whenever (1),(2) hold over any q. No invariant completion assumption is used.

## 2. Classification for q>=d

**Theorem.** For d>=3 and q>=d, an invertible linear delta satisfying (1) exists iff d is even and the inverse twist pi^(-1), as a q-linearized polynomial, has one nonzero term or exactly two nonzero terms whose Frobenius exponents differ by d/2 modulo d. In particular ALL F_q-linear twists of the two field-coded partitions fail for odd d in this range, even with arbitrary offsets and varying endpoint differences. For a two-term inverse twist

    pi^(-1)(v)=a v^(q^r)+b v^(q^(r+d/2)),

one valid invertible delta is

    delta(w)=c [b w^(q^r)+a w^(q^(r+d/2))],

where c!=0 and c^(q^(d/2))=-c. This classifies the difference condition, not the offset condition.

### 2.1. Split-coordinate monomial injection

Use independent split coordinates x_i (i mod d) corresponding to embeddings t->t^(q^i). Every F_q-linear map corresponds to a matrix with cyclic Frobenius-conjugate rows. Let L represent pi, M represent delta, J_i(x)=product_(j!=i) x_j. For t!=0, J(x(t)) corresponds to Norm(t)/t. Multiplying (1) by the two nonzero base-field norms gives vanishing on x(t) of

    P(x)=J(x)^T M J(Lx).                                (3)

Each monomial has total degree 2d-2, individual exponents <=d and at most one zero exponent. Substituting x_i=t^(q^i) sends an exponent vector e to sum_i e_i q^i modulo q^d-1. For q>d the digits are already reduced, distinct and neither all zero nor all q-1. For q=d a monomial with a digit q must have exactly one such digit at index i, one zero at a!=i, and ones at the other positions. Carry cyclically from i to i+1. If a=i+1, the result has exactly one zero at i, rest ones. Otherwise it has two zeros i,a, a digit two at i+1 and ones elsewhere. These uniquely recover (i,a); carried digits sum to d-1, whereas uncarried digits sum to 2d-2. None is all zero or all q-1. Thus the substitution is injective on the allowed monomials even when q=d. After reduction modulo t^(q^d-1)-1 the polynomial has degree <q^d-1 and q^d-1 nonzero roots, so all coefficients vanish. Hence P is identically zero in independent split coordinates, not only on rational points.

### 2.2. Factor divisibility classifies the inverse twist

Write Q_i(y)=sum_j M_ij J_j(y), a multi-affine homogeneous polynomial of degree d-1. At x_i=0 all J factors except J_i vanish. Therefore Q_i(Lx) is divisible by x_i, so Q_i(y) is divisible by ell_i(y), row i of L^(-1). If M is invertible, all Q_i are nonzero.

If a linear factor ell uses s variables, the complementary factor cannot depend on those variables (individual degrees add). The complementary factor has degree d-2 and is multi-affine, so s<=2. All rows ell_i have the same support size by Frobenius covariance. If s>=3, every Q_i is zero.

If s=1, L is monomial and J(Lx) is an invertible monomial matrix times J(x). Equation (3) then says the transformed M is alternating: J_i^2 and J_i J_j for unordered i,j are distinct monomials, hence diagonal coefficients and pairwise symmetric sums vanish. Invertibility forces even d. Conversely for monomial pi(t)=a t^(q^r), substitution u=t^(-1) changes (1) to Tr(u delta(a^(-1)u^(q^r)))=0. Any nondegenerate alternating F_q-form on K gives an invertible delta via the nondegenerate trace pairing when d is even.

If s=2, let S_i denote the support pair of ell_i. Necessarily

    Q_i(y)=c_i ell_i(y) product_(j outside S_i) y_j.

Substituting in (3) and canceling product x_i gives sum_i c_i product_(j outside S_i) L_j(x)=0. The L_j(x) are independent coordinates; distinct monomials are independent. The supports are cyclic translates of a two-set, all distinct unless d is even and its two positions differ by d/2. If distinct, every c_i=0. Otherwise S_i=S_(i+d/2) and the only conditions are c_i+c_(i+d/2)=0. Frobenius covariance gives c_i=c_0^(q^i). Choose nonzero c_0 of relative trace zero to F_(q^(d/2)). The two entries of Q_i in the J_j basis are the two entries of ell_i exchanged and multiplied by c_i. Thus delta has the stated linearized formula; it is c_0*pi^(-1) composed with the half-degree Frobenius, hence invertible. This proves necessity and sufficiency.

The q>=d hypothesis is substantive: Agent 27's binary d=5 witness has q<d. No claim is made for nonlinear twists, non-field-coded partitions, or all small fields q<d.

## 3. New quinary paired core at k=7

Let q=5,d=4, K=F_5[u]/(u^4+u^3+2u^2+2). The root u is primitive (the exact certificate verifies all 624 distinct nonzero powers). Take pi=I and

    F(a,w)= u*a^5*w
           +(3u^3+4u^2)*a^5*w^25
           +(u^3+u+3)*a^125*w.

The aligned trace slope is

    lambda(w)=Tr(w F(w^(-1),w))
             =Tr(u*w^(-3)+(3u^3+4u^2)*w^21
                            +(u^3+u+3)*w^(-123)).

All 624 nonzero w give nonzero slopes, each of 1,2,3,4 occurring 156 times. The three exponents share gcd 3 with 624, reducing discovery to 52 projective representatives modulo the cube-root subgroup. A pure Python [direct-polynomial certificate](../sims/quinary-aligned-core-agent21.py) verifies every w without this reduction.

Set theta=u-u^25, delta(w)=theta*w^25. Then theta!=0 and theta^25=-theta, so delta is invertible and Tr(w delta(w))=0 from the relative trace to F_25. Take psi(rho(t))=t-Tr(t)/4. The certificate checks every nonzero alternating difference and quotient-section image. Bilinearity gives Tr(w F(a+c/w,w))=Tr(w F(a,w))+c lambda(w), so every active line is a permutation.

Section 1 therefore proves that all 1,252 displayed paired 7-spaces in the 14-space over F_5 have precisely 626 intersecting pairs: one 4-dimensional and 625 3-dimensional intersections, partitioning D. Off D they are disjoint. They cover exactly 97,733,124 distinct nonzero vectors, with 78,124 doubled. A full sharp matching would require another 76,875 isolates. The [aligned non-invariant low-fibre theorem](aligned-low-fiber-orthogonal-trade-agent21.md) forces at least 643 local restriction types at every low pair (623+20); Agent 49's invariant-completion obstruction applies to this bilinear common-difference core. Neither mu(5,7) nor arbitrary matching existence follows.

## Scope

The witness search grouped q-linearized bilinear exponents 1+q^j-q^i by Frobenius orbits and common multiplicative gcd; one- and two-term aligned tests at q=5 were empty. The certificate independently uses polynomial multiplication rather than logarithmic discovery. Exploratory d=3 normalized twist enumeration at q=2,3,5 found no invertible differences (24,432,12000 twists); the analytic theorem proves the stronger result for every q>=3. No exhaustive slope exclusion for other fields is claimed. Both the polynomial classification and quinary construction await independent review and external novelty comparison; no original-problem count increment.
