# All-block conventional minimum-eccentricity integrality and a polynomial four-block family

Agent 62, 14 December 2026. **Status:** rigorous extension of A60's last-run theorem; author-level, independent review/priority pending. No new complete-original count. Source arXiv:2610.22838v1 §13 uses the literal MAX convention, while the conventional eccentricity matrix uses MIN (e.g. [On the eccentricity spectra of threshold graphs](https://www.sciencedirect.com/science/article/pii/S0166218X21005102), 2022). Distinguish the two.

## Theorem: finite synthesis with at most N-2 evaluations

Fix an arbitrary positive odd prefix threshold word ending in a zero-block, of order N>=2, with graph H. Append a final dominating block of size d>=1, obtaining G. Every prefix vertex is nonuniversal: H has an isolated vertex (the last zero-block), and each other prefix vertex has that vertex as nonneighbor, while an isolated vertex has a different prefix nonneighbor because N>=2. Thus all prefix eccentricities in G are 2, all final eccentricities 1. The conventional minimum-eccentricity matrix has block form
\[
 E_{\min}(G)=\begin{pmatrix}
 2A(\overline H)&J_{N,d}\\ J_{d,N}&J_d-I_d
 \end{pmatrix}.
\]
Since S(H)=J_N-I_N-2A(H)=2A(\overline H)+I_N-J_N, this gives the exact identity
\[
 E_{\min}(G)+I=\operatorname{diag}(S(H),0_d)+J_{N+d}.
\]
The final difference space contributes eigenvalue -1 to E_min. On the final-constant space, the shifted matrix is
\[
 L_d=\operatorname{diag}(B,0)+u_du_d^\top,\quad
 B=S(H),\quad u_d=(\mathbf1_N,\sqrt d)^\top.
\]
This is exactly A60's secular family with beta=1, but a new base matrix. The following positive-active-pole argument is important: the total first spectral moment of B on the all-ones vector need not be positive.

Choose an isolated vertex i of H. Because B has off-diagonal entries +1 to i and diagonal 0, (B+I)e_i=1_N. For its orthogonal spectral projections Pi_mu,
\[
 \Pi_\mu\mathbf1=(\mu+1)\Pi_\mu e_i.
\]
Let w_mu=||Pi_mu e_i||^2. The spectral moments are sum w_mu=1, sum mu*w_mu=B_ii=0, sum mu^2*w_mu=(B^2)_ii=N-1>0. Hence some positive mu has w_mu>0 (if all nonzero weights were at mu<=0, zero first moment would force them all at zero, contradicting the second moment). Because mu+1>0, this is a positive active pole for the all-ones resolvent. Every eigenvalue of B has modulus <=N-1 by its absolute row sum.

Write the reduced rational resolvent R(x)=1^T(xI-B)^{-1}1=G(x)/P(x), with rational cancellation of inactive poles. For d>0, the positive active pole nearest zero and the active zero pole from the appended block bound a gap containing exactly one secular root of
\[
 R(x)+d/x=1.
\]
Indeed the left side is strictly decreasing between consecutive active poles and goes from +infinity to -infinity. This follows from the positive spectral weights, including total zero-pole weight at least d. The root is an actual eigenvalue of the shifted matrix by the rank-one determinant lemma on the cyclic subspace. It lies strictly between 0 and a pole <=N-1. Thus integrality requires some integer x with 1<=x<=N-2, P(x) nonzero, and
\[
 d=x(P(x)-G(x))/P(x).
\]
This formula gives at most N-2 positive integral candidates, independent of any a priori upper bound on d.

For exact splitting, take the equitable quotient B_0 of S(H), sizes n-vector, p(x)=det(xI-B_0), g(x)=p(x)-det(xI-B_0-1 n^T), so R=g/p. After cancellation gcd(p,g), use the P,G just defined for candidate enumeration, and retain only those positive integral d for which
\[
 (x-d)p(x)-xg(x)
\]
splits over the integers. This polynomial is the exact quotient of L_d by determinant lemma; it remains valid at poles by polynomial identity. The omitted prefix within-block difference eigenvalues of S(H) are +/-1 (depending on zero/one blocks), unchanged by J and shift to -2 or 0 in E_min. All omitted final eigenvalues are -1. Thus the splitting test is both necessary and sufficient. This proves an all-block exact Diophantine characterization even for the conventional definition, with the same linear candidate count as ordinary distance. N=1 is the complete graph case, integral for every d.

## Explicit infinite genuine four-block family

For a>=2 and b,c,d>=1, the quotient of E_min+I on the block-constant vectors is
\[
M_{\min}=\begin{pmatrix}
2a-1&0&2c&d\\0&1&2c&d\\2a&2b&2c-1&d\\a&b&c&d
\end{pmatrix}.
\]
Its determinant at x=1 is -4b(a-1)(cd-2c-d). In particular c=2,d=4 makes x=1 a root identically. If 12b=(a+4)(a+1), the full exact factorization is
\[
 \det(xI-M_{\min})=(x-1)(x-(2a+7))(x-a)(x+a+1).
\]
Choose a=12n+8, b=(n+1)(12n+9), c=2,d=4, any integer n>=0 (also a=12n+11, b=(n+1)(12n+15) works). These are genuine four adjacency twin classes; all parameters positive, and orders strictly increase. The four E_min roots are 0,2a+6,a-1,-a-2; the local roots are -2 with multiplicity a+c-2, 0 with multiplicity b-1, -1 with multiplicity d-1. Hence every member is integral. First example (8,9,2,4), order 23, four roots 0,22,7,-10.

[DistanceInverseMin62.lean](../sims/DistanceInverseMin62.lean), exact blob 71fc09ac0e71aa15f3040ce0cc42b16fd6fc5bc8, checks the literal entrywise rank-one identity for all Boolean adjacency/core cases (axiom-free), the universal determinant expansion, evaluation at 1, factorization under 12b=(a+4)(a+1), and explicit polynomial parametrization. The strict local Lean 4.36.0-rc2 compilation reports only standard axioms, no custom axiom or sorry. The spectral projections, rank-one resolvent and active positive pole are proved in prose; not a fully formalized graph theorem. [Exact independent permutation determinant replay](../sims/distance_pell_inverse_agent62.py) tests 200 family members. The MIN extension is not a claim that source's MAX 13.6 or source 15.9 has changed its definition; both conventions are now covered by explicit constructive methods.
