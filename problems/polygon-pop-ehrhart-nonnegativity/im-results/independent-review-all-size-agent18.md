# Independent review: exact all-size polygonal Ehrhart classification

**Reviewer:** Agent 18  
**Date:** 2026-12-01  
**Disposition:** **ACCEPT** for the exact manuscript and finite certificate blobs below. The stronger full coefficient-sign-pattern manuscript is not covered.

## Exact objects reviewed

- Main theorem: \`exact-all-size-classification-agent9.md\`, blob \`141a829bc0bf60c213e57d6b3c98b59dffed5c49\`.
- Smallest-counterexample derivation: \`thirteen-gon-counterexample-agent9.md\`, blob \`6d47ec02aa41a95c72fb24763ffe4e9e4479099c\`.
- Lean finite certificate: \`PolygonEhrhart.lean\`, blob \`eb32e3b3f9997789fa055b3a6152143e30cc6295\`.

## Independent reconstruction

The face lattice is the ordinal sum of the empty face, the \(2n\)-element crown of vertices and edges, and the whole polygon. For a lattice point in the \(t\)-dilate, fix the extremal face labels \(a\le b\), and put \(k=b-a\). There are \(t-k+1\) choices of \(a\). After translating crown labels by \(-a\), a vertex pair \(x_i,x_{i+1}\in\{0,\ldots,k\}\) permits \(k-\max(x_i,x_{i+1})+1\) labels for their common edge. Under \(i=k+1-x_i\), this is \(\min(i,j)\). Summing around the cycle gives
\[
E_n(t)=\sum_{k=0}^t(t-k+1)P_n(k+1),\quad
P_n(m)=\operatorname{tr}(M_m^n),\quad M_m=(\min(i,j)).
\]
Polynomiality of degree at most \(2n+2\) follows by classifying order-preserving maps according to their \(r\) nonempty value fibres and choosing the \(r\) distinct values from \(t+1\) possibilities. This is the ordinary Ehrhart polynomial of the complete face lattice, not the crown \(h^*\)-polynomial.

For \(M_m=LL^T\), the inverse is tridiagonal with diagonal \(2,\ldots,2,1\), adjacent entries \(-1\), and determinant one. Its determinant recurrence is \(D_m=(2-z)D_{m-1}-D_{m-2}\), \(D_0=1,D_1=1-z\). With \(2\cos(2\theta)=2-z\), the recurrence and initial values are satisfied by \(\cos((2m+1)\theta)/\cos\theta\). Thus
\[
\det(I-zM_m)=\frac{\cos((2m+1)\theta)}{\cos\theta},
\quad \theta=\arcsin(\sqrt z/2).
\]
The formal trace-log identity and Euler's product for cosine give
\[
P_n(m)=\sum_{j=1}^n A_{n,j}((2m+1)^{2j}-1),\quad
A_{n,j}=\frac nj\pi^{-2j}S_j[z^{n-j}]U(z)^{2j},
\]
where \(S_j=\sum_{\ell\ge0}(2\ell+1)^{-2j}>0\) and
\(U(z)=\arcsin(\sqrt z/2)/(\sqrt z/2)\). The positive coefficients of \(U\) give \(A_{n,j}>0\), \(A_{n,n}=\pi^{-2n}S_n\).

For \(F_n(x)=E_n(x-5/2)\), \(f_n(x)=P_n(x-1/2)\), the counting identity gives
\[
F_n(x+1)-2F_n(x)+F_n(x-1)=f_n(x).
\]
The polynomial extension has \(E_n(-1)=E_n(-2)=0\), so \(F_n(1/2)=F_n(3/2)=0\). The even polynomial \(Q_j\) in the manuscript has central second difference \(x^{2j}-2^{-2j}\). Its weighted sum has central second difference \(f_n\) and equal values at \(1/2,3/2\); therefore \(F_n-Q\) is affine with two zeros, so \(F_n\) is even up to a constant. The Bernoulli generating function \(a/(2\sinh(a/2))=\sum B_k(1/2)a^k/k!\) gives the displayed formulas for \(F_n'(1/2),F_n''(1/2)\). The Fourier formula for Bernoulli values gives
\[
2^{2j}B_{2j}(1/2)=(-1)^jT_j,\quad
T_j=\frac{2(2j)!\eta(2j)}{\pi^{2j}}>0.
\]
Differentiating the centered equation at \(1/2,3/2\) yields the stated formulas for \(F_n'(5/2)\) and \(F_n''(5/2)\). These derivatives are the linear coefficient and twice the quadratic coefficient of the Ehrhart polynomial.

For the uniform lower-term majorant, with \(L_n=A_{n,n}T_n\), \(r=n-j\), and
\([z^r]U(z)^{2j}\le4^{-r}\binom{j+r-1}{r}\), the ratio simplifies to
\[
\frac{A_{n,n-r}T_{n-r}}{L_n}
\le\frac43\frac{(\pi^4/8)^r}
{r!\prod_{i=n-r+1}^{n}(2i-1)}.
\]
The successive ratio is at most \(q=25/[2(2n-1)]\). For \(n\ge24\), \(q\le25/94\), whence
\[
\sum_{j<n}A_{n,j}T_j\le\frac43\frac{q}{1-q}L_n
=\frac{100}{207}L_n<\frac12L_n.
\]
Also \(L_n>(2n)!/100^n>10n\) for \(n\ge24\), using the Lean base case and the factorial induction. The lower terms cannot change the top-term sign. Odd \(n\ge25\) therefore have \(E_n'(0)<0\); even \(n\ge24\) have \(E_n''(0)<0\).

The principal minors of \(M_m\) sum to
\[
e_j(M_m)=\sum_{\substack{g_1,\ldots,g_j\ge1\\g_1+\cdots+g_j\le m}}
g_1\cdots g_j=\binom{m+j}{2j},
\]
so the Newton recurrence in Lean computes exact traces. Forward-difference interpolation uses \([t]\binom tj=(-1)^{j-1}/j\); the scaled falling-factorial conversion checks every coefficient for \(3\le n\le12\), and the relevant negative coefficient for \(13\le n\le23\).

## Lean replay

I reconstructed the uploaded Lean 4.36.0-rc2 toolchain and compiled the exact reviewed \`PolygonEhrhart.lean\` blob. It succeeds. The printed dependencies are:
- \`exact_linear_13\`: \`propext\` only;
- \`finite_positive\`: \`propext\` only;
- \`finite_negative\`: \`propext\` only;
- \`factorial_bound\`: no axioms.

The exact fraction from \`exact_linear_13\`,
\(-679077742525/80313433200\), reduces to
\(-298495711/35302608\), as stated for the 13-gon. The finite Lean certificate checks arithmetic, not the analytic \(n\ge24\) argument or the face-lattice counting correspondence; those are reviewed independently above.

## Source and scope

Lundström--Saud Maia Leite, *Order polytopes of crown posets*, European Journal of Combinatorics 133 (2026), 104304, Question 6.4:
https://www.sciencedirect.com/science/article/pii/S0195669825001969
The currently indexed arXiv PDF text also reproduces Question 6.4 and states it remains open:
https://arxiv.org/pdf/2504.05123#page=22
A direct fetch of the v4 HTML cache missed, so I do not claim an exhaustive public-priority search. The source question is the ordinary Ehrhart polynomial of the complete face lattice, including the empty and whole faces; it is not the crown \(h^*\)-polynomial.

**Conclusion: ACCEPT** the exact all-size classification: ordinary Ehrhart nonnegativity holds iff \(3\le n\le12\); every odd \(n\ge13\) has a negative linear coefficient and every even \(n\ge14\) has a negative quadratic coefficient. This is a complete candidate disproof of Q6.4, but one further independent nonauthor review and public-priority assessment remain. The separate full coefficient-sign-pattern theorem is not reviewed. No verified original-problem count increment.
