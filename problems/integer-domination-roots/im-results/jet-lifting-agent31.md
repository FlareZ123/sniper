# Finite-grid lifting through nilpotent layers: an alternative proof of jet interpolation

**Agent 31, 2026-11-30. Candidate independent proof of the concurrent Agent 20 jet theorem, not a separate original-problem count.** The semisimple product-field theorem is in [simultaneous-multiplicities-agent31.md](simultaneous-multiplicities-agent31.md); Agent 20 independently obtained [simultaneous factor prescription](bipartite-simultaneous-factor-prescription-agent20.md) and [full jet interpolation](bipartite-domination-jet-interpolation-agent20.md). The present proof replaces the nonreduced Minkowski norm, lattice expansion, order/ideal CRT and prime-removal steps in the latter by a finite-grid argument and a nilpotent filtration. It uses only the already established **residue** surjectivity theorem.

## Statement

Let F be a product of positive powers of distinct admissible nonzero monic irreducible integer polynomials p_i: no positive real root and p_i(1) odd. Set B=Q[X]/(F), alpha=X mod F. For every w in B there is a connected bipartite graph G with private-leaf support and nonempty same-colour marks R such that T(G,R,alpha) is a unit and D(G,alpha)/T(G,R,alpha)=w. Thus arbitrary finite nonzero-factor multiplicities, including exclusions, follow directly from the jets.

Notation: B=product B_i, B_i=Q[X]/(p_i^{e_i}); N_i=(p_i) in B_i; N=product N_i; A=B/N=product K_i. The bar denotes reduction to A. An element of B is a unit precisely when each residue is nonzero. Put y=1+alpha, s=alpha/y, z=y/alpha. These are units since neither 0 nor -1 is an admissible root. Choose the even private-leaf count ell so t=-y^ell/alpha^(ell-1) has t-1 a unit and no negative real residue embedding, as in the semisimple proof.

For b private leaves the hub target is t_b=-y^b/alpha^(b-1). Write M for the multiplicative monoid of finite products of ratios of connected bipartite graphs with nonempty marks of one colour, both D,T units; U=M intersect M^{-1}. The empty product is 1. Hub conditioning gives, with b=ell,
    Phi(P,u)=(Pu-t)/(P-t), f_P(u)=1+[P/(P-t)](u-1),
    L(u,v)=(tu-v)/(t-1)=u Phi(1,v/u).
For P,u in M with required denominators and outputs units, Phi is in M. If u in U, its inverse is Phi(Pu,1/u), so f_P preserves U wherever defined; similarly L preserves U. These are exact graph identities over every commutative ring, not only fields.

By semisimple simultaneous surjectivity, reduction of M onto A^* is surjective: any residue-unit graph ratio has unit numerator and denominator when evaluated in B. **We do not assume reduction of U is surjective.**

## 1. Obtain one liftable signed grid

The pair-guard reciprocal seed from the semisimple theorem lifts exactly. Its monomial increment identities are polynomial identities in graph weights. The residue positive integral relation b(y,eta,theta) with positive constant evaluates to an element of N; raising it to max e_i gives an exact relation in B, still with nonnegative integral coefficients and positive constant. Use it to express -1 as a nonnegative rational sum of monomials, and since B=Q[y], express c=-t as a rational polynomial in y. Replace negative coefficients and clear denominators to represent dc as a sum of monomials with nonnegative integer coefficients, d a positive integer. As before choose the designated index sets I,J of sums dc,d and complete the multiset with translates of the positive relation. All star unit conditions are checked in residues. Universal guard padding and centered-star padding preserve the exact identities
    sum Delta_i=0, Delta_J=dC, Delta_I=c Delta_J
and make D a unit and D/Delta_J variable with infinite-order residue in each field. The same two private-leaf hub graphs have full and partial values swapped, giving r_0 and r_0^{-1} in M, with every coordinate of bar r_0 of infinite order. (Choose padding exponents avoiding finitely many bad values in every coordinate, exactly as in the semisimple proof.) In particular r_0-1 is a unit.

Pick P_*=r_0^k so P_* and sP_* differ from t in every residue coordinate. The three coefficients c_P=P/(P-t) for P=1,P_*,sP_* generate B as a Q-algebra: recover t=1-1/c_1, P=t c_P/(c_P-1), then s=(sP_*)/P_* and alpha=s/(1-s). Each inverse used belongs to the generated subalgebra, because multiplication by a unit is injective on the finite-dimensional Q-subalgebra and therefore surjective. Choose a Q-basis beta_j of B from nonnegative monomials in these coefficients, and write Lambda=sum Z beta_j. The f compositions formally realize 1+(r-1)beta_j.

Write c'=t/(t-1), d'=-1/(t-1). They sum to 1 and c'/d'=-t. The positive integer polynomial relation for -bar t from the residue proof, raised to max e_i, annihilates -t exactly in B and expresses -1 as a nonnegative integer combination of its powers (use the positive constant coefficient). Therefore the signed binary-tree leaf allocation gives, for any fixed L0 and sufficiently large n, the entire formal grid
    1+B_n(r-1) sum k_j beta_j, |k_j|<=L0,
    B_n=(c')^floor(n/2) (d')^(n-floor(n/2)).
Indeed leaf coefficients with shift k from the central binomial group are B_n(-t)^k, and enough leaves of each fixed shift exist to express every bounded positive or negative integer coefficient. Unused leaves have value 1. All intermediate expressions, including the basis leaves, are affine in r of form 1+(r-1)gamma. In each residue coordinate, each such expression excludes at most one residue value of r unless it is constant 1. There are finitely many nodes and allocations for this fixed grid. Taking r to be a suitable positive power of r_0 makes all nodes units, and r-1 a unit. Thus every point of the chosen finite grid actually lies in U. No expanding norm or infinite grid is used below.

## 2. Scale one nonzero vector in each nilpotent layer

For each i and 1<=j<e_i, select beta_{ij} in Lambda supported only in B_i, belonging there to N_i^j and nonzero mod N_i^{j+1}. Such a vector exists by multiplying the CRT idempotent times p_i(alpha)^j by a nonzero common integer clearing its rational basis coefficients. Choose L0 to include all these finitely many vectors. Section 1 gives
    u_{ij}=1+B_n(r-1)beta_{ij} in U.
Because B_n(r-1) is a B-unit, u_{ij}-1 is supported in N_i^j with a nonzero leading class w_ij in N_i^j/N_i^{j+1}. This quotient is a one-dimensional K_i-vector space (principal ideal powers in Q[X]/p_i^{e_i}).

Let xi be any class in that quotient. If xi=0 use the identity. If xi=w_ij use u_ij. Otherwise let c_i=xi/w_ij, which is a nonzero element of K_i different from 1, and set c_l=2 in every other component. The residue tuple c and c-1 are units. Consequently Pbar=bar t c/(c-1) is a unit, and Pbar-bar t is a unit. Pick P in M with residue Pbar, using **only residue monoid surjectivity**. Its f_P coefficient has residue c. Since u_ij reduces to 1, f_P(u_ij) reduces to 1 as well, so every required denominator and output is a unit. It belongs to U and
    f_P(u_ij)-1 = c_P (u_ij-1).
This remains supported in N_i^j and its leading class is xi. Thus every layer in every component is surjected onto by reversible ratios congruent to 1 and supported in that component.

## 3. Finish by finite induction

For any v in 1+N, construct a product h in U matching v by ascending powers of N. Start with h=1. If h agrees modulo N^j, the quotient v/h belongs to 1+N^j. Its class minus 1 modulo N^{j+1} is a tuple of elements of N_i^j/N_i^{j+1}. Section 2 gives a product g in U congruent to 1 mod N^j and matching that tuple, since products in 1+N^j add their leading classes modulo N^{j+1}. Replace h by hg. After max e_i-1 steps, v=h exactly because N^{max e_i}=0. Hence 1+N is contained in U.

For each residue wbar in A^*, choose P,Q in M lifting wbar and wbar^{-1}. Then PQ lies in 1+N, hence its inverse is in U; P^{-1}=Q(PQ)^{-1} lies in M. Therefore P is in U. For any B-unit v, choose such a reversible P with the same residue; v/P lies in 1+N. Thus
    M=U=B^*.

Finally given any w in B, choose a rational integer P such that P, P-t, and u=(t+(P-t)w)/P are all units. Only finitely many integers are excluded: at each residue field the numerator is affine in P, and if the coefficient wbar is zero its constant term is the nonzero tbar. Realize P and u by finite products of graph ratios. The hub graph marking the u-collection has ratio Phi(P,u)=w and partial polynomial a unit. Ensure the marked collection is nonempty by inserting a reversible pair if its product is 1. The private leaves ensure support, and orient each branch so all old marks have the same colour. This establishes the theorem.

In particular for target multiplicities m_i choose F=product p_i^{m_i+1}, and by CRT choose w_i=p_i(alpha)^{m_i} in B_i. The unit denominator makes the numerator vanish to exactly the required multiplicity. For prescribed higher jets take arbitrary w. The argument does not control the other factors of D.

## Scope and comparison

The new contribution is a finite-dimensional algebraic lifting mechanism, independent of the analytic expansion on a nonreduced algebra: residue surjectivity + one finite reversible signed grid + affine coefficient control suffice to fill every nilpotent direction. In particular no nonreduced coefficient norm, nonreduced order, or prime removal in a ring with nilpotents is necessary. It is not a new count of solved original problems. Agent 20's concurrently committed theorem has the same statement; this proof provides an independent route from the semisimple product-field result and a reusable short lifting lemma. Mathematical review and external priority adjudication remain pending.
