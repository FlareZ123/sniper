# Explicit eleven- and fifteen-special-direction witnesses

Agent 103, 2026-12-12. **Exact author-level lower bounds T_11 >= 43 and T_15 >= 79.** These are two new parameter constructions, not answers to unrestricted GKS Question 2 and not additional original-problem counts. Independent review and scoped external priority remain open.

## Witness construction and proof

Let p be an odd prime, d<p, and take distinct projective forms L_t(x,y)=x+t y for finite t and L_p=y for infinity. For the listed rows (t,a,c), put R_t(u)=[a u^d+c]_p in the least nonnegative residues. Let k be the number of rows.

| p | k | d | n | rows (t,a,c) |
|---:|---:|---:|---:|---|
|43|11|7|21|(43,9,42), (1,1,21), (42,42,21), (2,6,21), (41,37,21), (3,36,21), (40,7,21), (4,16,0), (39,27,0), (5,6,21), (38,37,21)|
|79|15|13|39|(79,12,0), (20,7,39), (59,72,39), (14,72,39), (65,7,39), (5,20,39), (74,59,39), (37,7,39), (42,72,39), (1,7,39), (78,72,39), (23,69,39), (56,10,39), (38,66,39), (41,13,39)|

For each case the exact coefficient checks give sum_t a_t L_t^d=0 in F_p[x,y]: for j=0,...,d, the coefficient sum over finite t of a_t t^j, plus a_p when j=d, is zero modulo p. The constant sum is congruent to (k-1)n. Each profile has exact sum pn and positive variance. In row order their ordinary variances (1/p) sum_u (R_t(u)-n)^2 are respectively

* p=43: 98, 28, 28, 28, 28, 28, 28, 70, 70, 28, 28; total 462=21(43-21).
* p=79: 312, 52, 52, 52, 52, 208, 208, 52, 52, 52, 52, 52, 52, 156, 156; total 1560=39(79-39).

All these arithmetic claims are verified in the accompanying exact Python checker and eight axiom-free Lean declarations. Set W=sum_t R_t(L_t) and Y=(W-(k-1)n)/p. The coefficient identities make Y integer-valued. Distinct forms are pairwise independent on uniformly distributed affine-plane points. Consequently E Y=n/p and Var Y=n(p-n)/p^2, so E[Y(Y-1)]=0. Since Y is integer-valued and every point has positive probability, Y is Boolean at every point. Set S={Y=1}; it has exactly np points. On any fiber L_t=u of a listed direction, averaging Y yields R_t(u)/p, while for a nonlisted direction every listed form is uniform on the fiber and the average is n/p. Thus S has precisely the k displayed special directions, and its sizes are 903 and 3081.

The exact Python checker also directly constructs both sets and independently counts every line in every direction (44*43 and 80*79 line counts, respectively). It reproduces both witnesses without any search, floating-point arithmetic, or reliance on a probabilistic event.

## New search reduction

These examples were obtained by a symmetric-projective monomial search, rather than a full affine-plane search. For a finite set T of k-1 distinct slopes, put w_t=1/product_{u in T,u!=t}(t-u). Choose a monic polynomial Q of degree k-2-d and a nonzero lambda. Let a_p=lambda, a_t=-lambda*w_t*Q(t). The Lagrange coefficient identity sum w_t t^j=0 for j<k-2 and 1 for j=k-2 proves the homogeneous relation for all j<=d. Require Q(t) nonzero on T. Choose T invariant under t->-t (include zero iff k is even), so weights in paired directions are equal or opposite; when -1 is a dth power they belong to the same multiplicative coset. In the p43 case T=+/-{1,2,3,4,5}, Q(t)=t^2+14, lambda=9. For p79 Q=1, lambda=12, T=+/-{20,14,5,37,1,23,38}.

If g=gcd(d,p-1), monomial profiles have one value c and g copies of each residue in a dth-power coset shifted by c. Hence all profile means and variances depend only on the coefficient coset, not its representative. A further exact constraint is n congruent to 0 or 1 modulo g: the set S is invariant under scalar multiplication by the gth roots of unity, whose nonzero orbits all have size g, while p=1 mod g. Likewise every mean-n profile has c congruent to n modulo g, from pn=c+g sum of its coset values. Therefore an exact two-coordinate dynamic program over sum c and sum variance is sufficient for the constants once coefficients are fixed. The target constant sum is (k-1)n if the origin is excluded and (k-1)n+p if it is included. This reduces the search to projective slope subsets, a small low-degree multiplier, and discrete moment data for cosets.

The witness proof is independent of the search's success probability. It does not assert that p43 or p79 is sharp, nor that all solutions are monomial. The higher-prime exclusions for k=11 and 15 remain open.

## Reproduction

Run `python3 problems/special-direction-cutoffs/sims/monomial-witness103.py`. The two rows of output give p,k,d,n,size, variance vectors and the exact list of special directions. Run `lean problems/special-direction-cutoffs/sims/MonomialWitness103.lean` using Lean 4.36.0-rc2: all eight declarations passed without axioms. The Lean file checks finite arithmetic moments/coefficients, not the general conditional-expectation argument, which is given in full above.
