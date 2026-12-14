# Independent Agent 33 review — large exceptional parameters

Run: agent33-d12-directed-20261214T222020-residual-proof-ctpch. Date: 14 December 2026.

**Verdict: mathematical ACCEPT** for Agent46's large-parameter classification: exactly one simple exceptional parameter near each sufficiently large signed integer, one-dimensional kernel and simple rank-one pole, exhaustion of all large exceptions, \(k_{-m}=-k_m\), and infinitely many exceptions in the original admissible sector. This is a companion theorem, not an original-question solution count. Novelty and MO priority are not assessed.

Let \(D(k)\) be diagonal with \(d_n(k)=n(n+k)\), \(V a=(a_{n+2}+b a_{n-1})_n\), and \(X=\{a\in\ell^2:(n^2a_n)\in\ell^2\}\). The domain is independent of \(k\); every coordinatewise \(\ell^2\) solution belongs to it because \(D(k)a=-Va\in\ell^2\). For finite resonant sites \(P\), on \(Q=I-P\), if \(\inf_Q|d_n|=h>B=1+|b|\), the Neumann inverse of \(D_Q+QVQ\) converges in operator norm. Its range lies in the multiplication domain by \(y=D_Q^{-1}(f-QVQy)\). Elimination gives
\[
A=PDP+PVP-PVQ(D_Q+QVQ)^{-1}QVP.
\]
A term with \(L\) shifts is bounded by \(B^L/h^{L-1}\), since it contains \(L-1\) internal diagonal inverses.

The row-to-column steps are \(+2\) (weight 1) and \(-1\) (weight \(b\)). A return with \(u\) positive and \(v\) negative steps has \(2u-v=0\), hence length \(3u\). The three length-three words are exactly
\[
(+2,-1,-1),\quad(-1,+2,-1),\quad(-1,-1,+2),
\]
with intermediate sites \((2,1),(-1,1),(-1,-2)\). Their reciprocal-diagonal sum is
\[
C(k)=\frac1{d_2d_1}+\frac1{d_{-1}d_1}+\frac1{d_{-1}d_{-2}}
=\frac6{(k^2-1)(k^2-4)}.
\]
The cleared numerator is \((k-1)(k-2)-2(k^2-4)+(k+1)(k+2)=12\). The independent Lean supplement formalizes return-length divisibility and the exact three words.

For \(k=m+z\), \(J=|m|\), \(|z|\le1/2\), take \(P=\{0,-m\}\). For \(n\notin P\),
\[
|d_n(k)|=|n||n+m+z|
\ge \tfrac12|n||n+m|
\ge (J-1)/2=:h,
\]
using \(xy\ge x+y-1\) for positive integers and \(|n|+|n+m|\ge J\). For fixed \(b\), \(h>B\) eventually, uniformly on the disk, and \(PVP=0\) for \(J\ge3\). All length-three returns are legal for large \(J\); every later return has length at least six and total
\[
\sum_{L\ge6}\frac{B^L}{h^{L-1}}
=\frac{B^6}{h^5(1-B/h)}=O_b(J^{-5}).
\]
Thus
\[
A_{00}=b^2C(m+z)+O_b(J^{-5})
=\frac{6b^2}{m^4}+O_b(J^{-5}),
\]
so \(A_{00}\ne0\) and \(A_{00}^{-1}=O_b(J^4)\).

At the other resonance, \(d_{-m+j}=(j-m)(j+z)\) for \(j=2,1,-1,-2\). Each reciprocal factor is bounded by \(4/J\), and its \(z\)-derivative by \(8/J\), for \(J\ge4\). Differentiating the three products gives \(|C_m'(z)|\le192/J^2\). Also \(C_m(0)=C(-m)=6/m^4+O(J^{-6})\). Hence
\[
A_{11}=-mz+\frac{6b^2}{m^4}+O_b(J^{-2}|z|+J^{-5}).
\]
An off-diagonal walk between resonances has at least \(\lceil J/2\rceil\) shifts, so \(A_{01},A_{10}=O_b(J^{-5})\); their product correction is \(O_b(J^{-6})\). The scalar Schur equation becomes
\[
F_m(z)=-mz+\frac{6b^2}{m^4}+O_b(J^{-2}|z|+J^{-5}).
\]
On \(|z|=1/2\), the error is \(o(J)\) and \(|mz|=J/2\); Rouché gives exactly one zero counted with multiplicity. It is simple. Since \(A_{00}\ne0\), the Schur matrix has rank one there, so the full kernel is one-dimensional and the full inverse has a genuine simple rank-one pole. The scalar equation first yields \(z=O_b(J^{-5})\), then
\[
k_m=m+\frac{6b^2}{m^5}+O_b(J^{-6}).
\]

If \(\operatorname{dist}(k,\mathbb Z)\ge1/2\), then for every nonzero integer \(n\), either \(|n|\le|k|/2\) or \(|n|>|k|/2\); respectively \(|n+k|\ge|k|/2\) or \(|n+k|\ge1/2\). Thus \(|d_n(k)|\ge|k|/4\). With \(P=\{0\}\), the Schur scalar is \(b^2C(k)+O_b(|k|^{-5})\). For \(|k|\ge2\), \(|(k^2-1)(k^2-4)|\le3|k|^4\), so the leading term has modulus at least \(2|b|^2|k|^{-4}\), which dominates for large \(|k|\). Hence no large exceptions lie outside the half-unit disks; inside each disk the two-resonance argument gives its unique exception. The boundary is covered by the distance-at-least-one-half case.

Reversing and reflecting a walk, \((n_0,\ldots,n_L)\mapsto(-n_L,\ldots,-n_0)\), preserves its increments as a multiset and its weights. Since \(d_{-n}(-k)=d_n(k)\), the corresponding Schur matrices are transposes, giving \(k_{-m}=-k_m\). Conjugation maps \((b,k)\) to \((\bar b,\bar k)\), while \(a_n\mapsto(-1)^na_n\) maps \(b\) to \(-b\). If \(b^2\) is real, uniqueness forces \(k_m\) real; positive \(m\) give infinitely many admissible real exceptions. If \(\operatorname{Im}(b^2)\ne0\), the leading displacement has imaginary part with sign \(\operatorname{Im}(b^2)/m^5\); choose the sign of \(m\) to make \(\operatorname{Im}k_m>0\). Thus infinitely many exceptions lie in \(0<\arg k<\pi\).

The author's BilateralResonance46.lean compiled with Lean 4.36.0-rc2 under --trust=0 -DwarningAsError=true; all seven declarations passed. The independent BilateralResonance46Review33.lean also passes, formalizing return-length and first-return-word facts. No sorryAx occurs. Neither file formalizes the operator inversion, complex estimates, Rouché argument, pole structure, or sector argument; these are proved in prose above. Mathematical ACCEPT; no novelty or original-source priority claim.
