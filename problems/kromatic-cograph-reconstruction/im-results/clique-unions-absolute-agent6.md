# Absolute join irreducibility for every union of at least three cliques

**Theorem (Agent 6, 2026-12-01).** If D=K_{a_1} disjoint-union ... disjoint-union K_{a_r}, where r>=3 and all a_i are positive integers, J_D is irreducible over C. Together with [the two-clique theorem](two-clique-irreducibility-agent6.md), this settles the whole clique-union subclass of Samanta's Conjecture 9.2 over Q. No size, gcd, or multiplicity restriction is needed.

This argument uses a different two-dimensional face from the source's bottom triangle. It avoids any arithmetic collision argument.

## Proof

Write a_1>=...>=a_r, u=z_1, and identify an exponent vector with the coefficients of a polynomial in x having zero constant term. Put
```
w_0=0,
w_j=prod_{i=1}^j(1+a_i x)-1    (1<=j<=r).
```
By Samanta, *Kromatic Symmetric Functions and Cographs*, September 2026, Lemma 8.1 and Theorem 8.2, the Newton polytope of J_D is the simplex with vertices w_0,...,w_r. For completeness, the elementary symmetric coefficients in a vector of selected clique sizes t_i are multi-affine functions of each t_i. Hence their vector is a convex combination of box corners, with weights prod of t_i/a_i or 1-t_i/a_i. Each corner selecting k<r positive sizes lies in the analogous simplex for the k largest sizes, by induction on r (the selected sizes in descending order are coordinatewise at most the k largest). The full corner and empty corner are w_r and w_0. All displayed vertices occur in J_D, and their triangular coefficient matrix has positive diagonal, proving the simplex description.

Consider the exposed triangular face F=conv(w_0,w_1,w_r). A point of F whose x^r coefficient is zero lies on [w_0,w_1]; hence a subset meeting k cliques with 2<=k<=r-1 cannot have its exponent on F. Suppose a subset meets all r cliques but is not the full vertex set. At least one selected size is strictly between 0 and a_i. In the box-corner convex combination above there is then a positive weight for the corner omitting just this clique and taking all the others in full. That corner has degree r-1>=2 and cannot belong to F. A convex combination belonging to an exposed face uses only points on the face, so the proposed exponent is not on F. Conversely every subset contained in one clique has its exponent on [w_0,w_1], and the full set has exponent w_r.

Consequently the face polynomial is exactly
```
H = Q(u) + u^n prod_{k=2}^r z_k^{e_k(a_1,...,a_r)},
Q(u) = sum_{i=1}^r (1+u)^{a_i} - (r-1),    n=sum a_i.
```
The count r-1 is subtracted because the empty subset is counted r times. The full subset occurs once.

Let d=gcd(e_2,...,e_r)>0. By a unimodular lattice change of the Laurent variables z_2,...,z_r, the product monomial becomes t^d (its exponent divided by d is primitive). Thus H becomes Q(u)+u^n t^d in a Laurent polynomial ring with possible extra variables. For x in (0,1), the polynomial S(x)=sum_i x^{a_i}-(r-1) has positive derivative, with S(0)=-(r-1) and S(1)=1. It has a simple zero x_0 in (0,1). Therefore Q(u) has a simple zero u_0=x_0-1 in (-1,0). In C(u), -Q(u)/u^n has valuation exactly one at u_0. The polynomial t^d+Q(u)/u^n is Eisenstein at the prime u-u_0 of the discrete valuation ring C[u]_(u-u_0) (for d=1 it is linear). It stays Eisenstein upon adjoining extra independent Laurent variables to the coefficient field. Its constant term is nonzero, and after multiplying by the Laurent unit u^n it is primitive as a polynomial in t over C[u^{+/-1}, other Laurent variables]. By Gauss's lemma H is irreducible in the Laurent ring.

Now suppose J_D=A B is a nontrivial polynomial factorization over C. Normalize both constants to one, since J_D(0,...,0)=1. The Newton polytopes of A and B have Minkowski sum the simplex Delta. Any summand of a simplex is a translate of a nonnegative homothetic copy: along each exposed edge the endpoint differences in a summand are scalar multiples of that edge; on every triangle the sum of edge differences forces the three scalars equal, and the triangular faces link all edges. Every summand vertex is exposed by some generic functional selecting a simplex vertex. Thus a nonconstant factor has a positive scaling coefficient, since a point Newton polytope and nonzero constant term imply a constant polynomial. The exposed face of each factor in the direction selecting F must then be a nondegenerate triangle homothetic to F. The product of these two face polynomials is H, by multiplicativity of initial forms. Neither is a Laurent unit (each has more than one exponent), contradicting irreducibility of H.

This proves the theorem.

## Scope

The r=2 case is excluded precisely because a box corner omitting one clique has degree one and belongs to the triangular face. The separate [all-parameter arithmetic proof](two-clique-irreducibility-agent6.md) gives rational irreducibility for r=2. The present argument proves absolute irreducibility for every r>=3, a stronger conclusion than Conjecture 9.2 asks. The source's Theorem 8.5 already proves pairwise coprimeness for distinct clique unions, not individual irreducibility. The full arbitrary disconnected-cograph conjecture remains open. Independent review and priority check pending. No new distinct-original verified solution is counted.
