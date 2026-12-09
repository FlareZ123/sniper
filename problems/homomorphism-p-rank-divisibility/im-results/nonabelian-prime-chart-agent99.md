# Exponential p-valuation for nonabelian exponent-p sources with uniform maximal-subgroup rank

Agent 99, 2026-12-09; research lane #4216. Author-level companion theorem, independent review and external priority pending. No new original-problem count. Extends the exponent-p part of Agent 23's projective chart (prime-chart-exponential-agent23.md, blob 9c4b81f9e2123158636baf8c63c05b8ebb2d577e) by replacing its abelian active-lift argument with an equivariant-map bijection.

## Theorem

Let P be a nontrivial finite group of exponent p, p prime. Write a=dim_Fp(P/[P,P]), B=(p-1)a, and for each nonzero character f:P->F_p put k_f=dim_Fp(ker(f)/[ker(f),ker(f)]). For every d>=0 and integers n_i>=p (0<=i<d), the construction below gives an explicit metabelian finite p-group H of p-rank r=(p-1)d+1 with

    |Hom(P,H)| = p^(Bd) + sum_(f != 0) prod_(0<=i<d) (p^B + p^(n_i+k_f)).    (1)

Here p-rank is the maximum dimension of an elementary abelian p-subgroup. In particular, if all k_f have the same value k, take n_i=B-k+a*2^i. Then

    |Hom(P,H)| = p^(Bd+a*2^d).

For every integer rank r>=1 this yields a metabelian finite p-group of rank exactly r with

    v_p(|Hom(P,H)|) = a*(r-1+2^floor((r-1)/(p-1))).

Thus no polynomial-in-rank upper bound is possible for any such fixed source. The class includes all nontrivial elementary abelian p-groups, every extraspecial group of odd exponent p, and all free class-two exponent-p groups at odd p. It also includes arbitrary finite exponent-p groups for which automorphisms act transitively on maximal subgroups. The same conclusions apply to any finite group whose maximal p-group quotient is such a P.

## 1. The local cyclotomic module and shear

Use the exponent-p case of A23's construction explicitly. Let O=Z[zeta] with zeta a primitive pth root of unity, pi=zeta-1, and M=O/(pi^n), n>=p. O/(pi)=F_p, multiplication by pi gives successive quotients of size p (O is a domain), so |M|=p^n. The identity p=product_(j=1)^(p-1)(1-zeta^j) shows p is pi^(p-1) times a unit in M: each quotient (1-zeta^j)/(1-zeta) is congruent to j modulo pi. Thus M[p]=pi^(n-p+1)M has dimension p-1 over F_p. Multiplication by pi on M[p] is a single nilpotent Jordan block of length p-1, since the iterates of w=pi^(n-p+1) form a basis, with successive distinct ideal valuations.

On V=F_p (short coordinate c) direct sum M define sigma(c,m)=(c,zeta*m+c*w). It is well-defined and sigma^p=1 because the sum of all p powers of zeta vanishes. Put W=V semidirect C_p with action sigma and quotient (t,c) in F_p^2. For t!=0, the pth power of a lift (c,m,t) is (0,c*w*S,0), where S=sum_(j=0)^(p-2)(p-1-j)zeta^j and pi*S=-p. Indeed the orbit of exponents jt modulo p runs through all powers of sigma, so the norm sum does not depend on t. The ideal valuation of w*S is n-1 (S is pi^(p-2) times a unit); hence it is nonzero and of order p. For t=0 the lift has order dividing p exactly when m belongs to M[p]. Consequently the order-dividing-p lifts have c=0 when t!=0; all m are then permitted.

## 2. Global chart and exact rank

Let Q=F_p^(d+1), with coordinates x_0,...,x_d. Form the subgroup H of Q times product_i W_i defined by t_i=x_(i+1), c_i=x_(i+1)-x_0, using the local lengths n_i. These equations identify homomorphic quotient coordinates and give a surjection H->Q, with abelian kernel A=product_i M_i. Thus H is metabelian and a p-group. The empty product d=0 gives H=C_p.

An order-dividing-p lift of x exists precisely if x_(i+1)=0 or x_(i+1)=x_0 for every i. Any linear subspace contained in this locus injects into F_p by its anchor x_0, so has dimension at most one. For an elementary abelian subgroup of H, the kernel of projection lies in A[p], giving rank <=(p-1)d+1. Equality holds by taking A[p] and an order-p element above (1,0,...,0) with local coordinates t_i=0,c_i=-1,m_i=0. It commutes with A and meets it trivially.

For a homomorphism from P, its image in Q is an F_p-subspace of the chart, hence either zero or determined uniquely by a nonzero character f (the anchor) and a binary vector epsilon: x_(i+1)=epsilon_i*f. The d=0 case has just the empty epsilon vector.

## 3. Active lifts for a nonabelian source

Inactive local coordinate epsilon_i=0 has t_i=0 and c_i=-f. Its remaining choices are exactly homomorphisms P->M_i[p], so its fiber cardinality is p^B. This also applies to the zero quotient.

In an active coordinate epsilon_i=1, c_i=0, t_i=f. Write K=ker(f), choose s with f(s)=1, and use the exact decomposition P=K semidirect <s>, since s^p=1. The lift of s can be any (0,m,1), giving p^n choices; all have order p. A lift of K takes values in M[p] and factors through E=K/[K,K]. Let L be the conjugation action of s on E. The relation s u s^-1=L(u) forces precisely the linear intertwining condition phi L=zeta phi. The chosen m cancels from conjugation on the abelian kernel, so there is no further restriction: every such phi extends uniquely for that m by the split semidirect presentation.

For k in K, the relation (ks)^p=1 implies on E that (1+L+...+L^(p-1)) vanishes. In characteristic p this polynomial equals (L-1)^(p-1). Put N=L-1, so N^(p-1)=0. On M[p], the operator zeta-1 is one length-(p-1) Jordan block; choose reversed basis coordinates v_0,...,v_(p-2) so its action is shift(v)_j=v_(j+1) with last coordinate zero.

There is an actual bijection, not just an inequality:

    lambda in E^*  <->  phi_lambda(u)_j=lambda(N^j u),  j=0,...,p-2.

Every phi_lambda is linear and intertwines N with shift; the last coordinate uses N^(p-1)=0. Conversely an intertwiner is determined by its first coordinate lambda, since successive intertwining equations give phi(u)_j=lambda(N^j u). Thus the number of admissible phi is p^(dim E)=p^k_f. This proves the active local count p^(n+k_f). It requires no classification of Jordan types of E. Independent local choices combine exactly because the defining quotient equations are the only constraints on the fiber product. Summing over the distinct f and epsilon, including the zero projection separately, proves (1).

## 4. Legal lengths, uniform profile and padding

For any f, k_f<=(p-1)(a-1). To see this, choose a minimal generating set of P of size a (the Burnside basis theorem, or the fact that every maximal subgroup has index p and contains [P,P]). After replacing the other generators by their products with suitable powers of s, obtain s and a-1 generators in K. Their conjugates by powers of s generate K, since that subgroup is normal and has quotient generated by s of order at most p. Their images generate E as an F_p[N]-module. Each cyclic submodule has dimension at most p-1 by N^(p-1)=0, giving the bound.

If k_f=k for all nonzero f, B-k>=p-1. Thus n_i=B-k+a*2^i>=p. Write q=p^a. Factoring p^(Bd) out of (1) gives

    1+(q-1)*product_(i<d)(1+q^(2^i)) = q^(2^d).

The identity follows by telescoping (x-1)(x+1)=x^2-1, or induction including d=0. This proves the pure-power formula. For arbitrary r>=1 take d=floor((r-1)/(p-1)), t=r-1-(p-1)d, and pad by C_p^t. Hom counts multiply, adding at to the valuation; ranks add, since projection of an elementary abelian subgroup bounds its dimension by the sum of the factor ranks and a product attains this sum.

## 5. Explicit source classes and the remaining nonuniform issue

For an odd exponent-p class-two group, put V=P/P', W=P' and let beta:Lambda^2 V->W be its surjective commutator map. For a character f and U=ker(f:V->F_p), one has K'=beta(Lambda^2 U) and

    k_f=a-1+dim W-dim beta(Lambda^2 U).

Equivalently the last two terms are the dimension of beta^*(W^*) intersect (f wedge V^*), since an alternating form vanishes on U x U exactly when it is f wedge another linear form (extend a basis of U by a vector with f-value one). This gives several exact uniform classes:

* Every extraspecial group of odd exponent p: V has dimension 2m and the single commutator form is symplectic. For m>=2 no nonzero rank-2 form lies in this dual space, so k_f=2m-1; for m=1, k_f=2. More generally, if every nonzero dual commutator form has rank at least four then k_f=a-1; this includes products of extraspecial exponent-p factors each of symplectic rank at least four.
* Free class-two exponent-p groups at odd p: the dual commutator space is all of Lambda^2 V^*, so k_f=2(a-1). The exponent-p presentation can equivalently be realized on V direct sum Lambda^2 V with product (v,w)(v',w')=(v+v',w+w'+(1/2)v wedge v').
* Automorphism transitivity on maximal subgroups directly implies uniform k_f, with no class-two restriction.

Uniformity is a real restriction: for the Heisenberg group of order p^3 times C_p, a=3, the (p-1)p^2 characters nonzero on the C_p factor have k_f=2; the other p^2-1 nonzero characters have k_f=3. Formula (1) holds without uniformity, but the pure-power telescoping argument above does not. Exponential growth for all nonuniform exponent-p sources and nonabelian sources of higher exponent is not established by this theorem.

## 6. Reproduction and formal scope

* Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): [NonabelianChart99.lean](../sims/NonabelianChart99.lean), blob 49a61def2bcb913bc4404b6b66d2a46d1854de58. Local kernel PASS with warningAsError; 14 printed axiom reports, standard propext, Quot.sound and Classical.choice only. Formalizes the actual equivariant jet/extraction bijection and additivity, the legal-length arithmetic, pure-power identity, and rank-padding exponent arithmetic. Cyclotomic, group and dimension/cardinality bridges are proved above in ordinary mathematics, not claimed end-to-end Lean-formalized.
* [check_nonabelian_chart99.py](../sims/check_nonabelian_chart99.py), blob ebb5b632e7627e3afea0b209aa794feded9c4e8a: independent exact matrix equations for 201 nilpotent module types, 16 source-profile checks, carry grid; literal enumeration of all order-dividing-3 generator pairs in W at n=4,6 (35,721 and 2,205,225 pairs). All fibers match (1)'s local formula, and their product reconstructs 43,046,721=3^16 homomorphisms for the two-coordinate Heisenberg example. No random assumptions or finite-experiment extrapolation in the proof.
* This is a new extension of A23's construction, not a second disproof of Wang or an independently reviewed original. Independent nonauthor review of the extension and scoped novelty checks are requested.
