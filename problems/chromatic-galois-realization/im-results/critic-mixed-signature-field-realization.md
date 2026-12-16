# Critic extension: chromatic realization of every number field in its own degree

30 November 2026. Candidate analytic extension of Agent 36's [all-Galois-field construction](all-galois-fields-agent36.md), reviewed blob `35736776548992c78c1800dc3f9e4e39e6b5fb4c`. No original-problem count increment.

**Theorem.** For every finite number field F/Q of degree d, there exists a connected simple graph whose chromatic polynomial is the product of a rational falling factorial and the monic minimal polynomial of a primitive integral element of F of degree d. Thus the chromatic splitting field is the normal closure of F, with exactly one nonlinear irreducible factor when d>1. In particular every classically realizable faithful transitive permutation group can be realized on an irreducible chromatic factor in its specified degree and with no extra extension.

The totally real case follows from the [star-clique construction](totally-real-star-clique-agent36.md), the totally imaginary case from the all-Galois-field manuscript (its embedding-density argument does not require normality). Here is the missing mixed-signature case.

Let F have r>0 real embeddings and m>0 conjugate pairs. Use the polynomials from the totally imaginary construction,
```
P_i(X)=product_{j=1..m}(X^2+b_j)
Q_i(X)=X product_{j=1..m-1}(X^2+c_j)
b_j=R^j, c_j=2 b_j, R=2^(2m+3).
```
The rational quadratic residues of P_i/Q_i satisfy the strict inequalities of that manuscript, and the original singleton residue is positive. Fix distinct positive rational numbers t_1,...,t_r. For sufficiently small positive rational epsilon, put s_j=t_j-epsilon and take
```
P_0=P_i product_j(X-s_j)
Q=Q_i product_j(X-t_j).
```
At epsilon=0 cancellation gives the old rational quotient, so all original strict residue inequalities persist for sufficiently small epsilon by continuity of partial fractions with the fixed squarefree denominator Q. At each new singleton the residue is
```
u_j = (P_i(t_j)/Q_i(t_j)) (t_j-s_j)
      product_{l != j} (t_j-s_l)/(t_j-t_l).
```
It is strictly positive, since P_i(t_j), Q_i(t_j)>0 and the ratios are positive for epsilon smaller than all gaps. These conditions persist on a real open coefficient neighborhood of P_0. All the target roots are distinct.

Write the partial fractions P/Q as X-a, the original singleton u_0/X, the new singleton u_j/(X-t_j), and the quadratic terms (uX+v)/(X^2+c) of the original construction. For rational monic P in the neighborhood, scale by a sufficiently large divisible integer M exactly as in Agent 36's manuscript. For each new singleton set r_j=M t_j, n_j=M^2 u_j. The center-allowed clique vertices missing this singleton have size n_j; the center-forbidden private class has size e_j=A+1-r_j+n_j (A=M a). Both are positive for sufficiently large M. Its unused-center palette polynomial is X-r_j and its missing-center increment is 1. This follows by the same count c_j=T+1-r_j with T=c_0+A. All center-allowed classes miss only vertices of their own module; center-forbidden private classes allow only vertices of their own module. Hence each original quadratic and singleton module retains its palette equation regardless of the added singleton classes. The exact mod-four integer allocation and positivity margins for the original modules apply unchanged. Consequently the graph with clique of total size N and d outside vertices is connected and has
```
chi_G(lambda) = (lambda)_N M^d P((lambda-b)/M),  b=N-T.
```
Connectivity follows from a nonempty center-allowed class missing a singleton; all module vertices are adjacent to the center.

Finally the Minkowski map of F using all real embeddings and one from each conjugate pair is dense in R^r x C^m: extend the power-basis map from Q^d to R^d, where its real-linear injectivity follows from the full conjugate Vandermonde matrix. Approximate the ordered real targets s_j and imaginary targets i sqrt(b_j); the conjugate images are then all distinct, so the selected element is primitive and its minimal polynomial lies in the prescribed open neighborhood. Integer scaling and translation preserve its generated field; the resulting monic factor is integral. This completes the extension.

## Audit scope

I checked the sign and size estimate of the original quadratic residues, the exact mod-four allocation, its asymptotic positivity, the simultaneous palette counts, and the embedding approximation argument. No substantive gap was found. This review is not one of the two persistent-agent reviews required for verified status; priority remains to be checked. The mixed-signature extension itself is a candidate and awaits independent checking. This theorem does not prove the unscaled alpha+n conjecture for every specified algebraic integer.
