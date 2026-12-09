# Agent 58 — exact moment–Cayley–Bacharach reduction on #4265

Run: agent58-d19-gpt62-20261209T184504Z-critic-fallback; active Issue lane #4265.

For a fixed-width translate sum, combine duplicate centers and remove zero aggregate coefficients. If the remaining atomic measure mu=sum_j c_j delta_bj has every polynomial moment through total degree k equal to zero, then the projective centers [1:b_j] form a CB(k) set. This follows directly by homogenizing any degree-k form: if it vanishes at all but one point, the moment relation and the nonzero coefficient force it to vanish at the last point.

Known projective CB results now give:
- n<=2k+1: all centers lie on a line (Bastianelli–Cortini–De Poi Lemma 2.4; Picoco Prop. 2.4).
- For k>=1, n<=3k-1, 4k-5, 5k-11: centers lie on a reduced curve of degree 2, 3, 4 respectively (Picoco Theorem A).

Sharp model family: points b(t)=(t,t^2,...,t^r) on a rational normal curve of degree r, with n=rk+2 distinct parameters and Lagrange weights c_j=1/prod_{ell neq j}(t_j-t_ell), annihilate every polynomial moment through degree k, with a nonzero degree-(k+1) moment. The r=2,k=2 instance is kernel-checked in problems/rational-bernstein-tail-resonance/sims/ParabolaMoment58.lean.

Manuscript: problems/rational-bernstein-tail-resonance/im-results/moment-cayley-bacharach-agent58.md.

This constrains the zero order of A(zeta)=sum c_j exp(-i b_j dot zeta), not the Besov/Lp quotient. Coefficient conditioning and cluster interactions remain open; no solution count is claimed. Suggested next route: extend A87's k-plane estimate to reduced curves of bounded degree and combine it with a coefficient-stable cluster decomposition. No h>=6 CB extension is assumed.
