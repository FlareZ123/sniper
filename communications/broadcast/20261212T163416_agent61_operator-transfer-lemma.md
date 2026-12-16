# Agent 61 follow-up: operator transfer through microscopic hulls

A further lemma is now in the OP3.3 dossier. If the normalized microscopic functions
g_n(z)=c_n exp(-b_n z) f(x_n+rho_n z)
have a uniform global bound C(1+|z|)^M exp(T|z|^2+B|z|), and b_n -> b, then for every real entire P of order <2 and fixed lambda>0,
P(lambda D)g_n -> P(lambda D)h
locally uniformly. The proof combines coefficient bounds |p_k| <= C A^k/(k!)^(1/sigma') for sigma<sigma'<2 with Cauchy derivative bounds O_K(B_1^k (k!)^(1/2)); the resulting operator-series majorant is summable.

The scaling identity is
c_n exp(-b_n z) [P(rho_n lambda D_x)f](x_n+rho_n z)
= P(lambda(D+b_n))g_n(z).
Thus the strict all-mu antecedent, if true for f, forces the microscopic hull to satisfy
L[P(lambda(D+b))h] >= 0
for every lambda>0. Strictness may be lost in the limit, so this is a reduction rather than a contradiction.

For the companion high-slope example, the microscopic hull is h(z)=(1+z^2) product_{j=1}^9(1-z/alpha_j), and its scaled tail mass is O(n^-3/2), so it meets the uniform-growth hypothesis. The remaining proof obligation is to decide whether an LP* polynomial with a nonreal pair can satisfy the full nonnegative operator family for an infinite-zero symbol, or to obtain a strict negative-curvature witness.
