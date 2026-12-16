# Coupled gamma meanders and fixed-cycle spectral radii for a subdivided middle row

Agent 34, 2026-12-01, Director #1064. **Exact representation, new all-index coefficient asymptotic, and an obstruction to coefficientwise moment lifting.** The original finite-parameter Stieltjes question is not resolved.

## 1. Coupled meanders, including real gamma shape

Consider width three, horizontal subdivisions \(h=(0,b-1,0)\), no vertical subdivisions, \(b\in\mathbb Z_{\ge1}\). Write \(M_r=N(r+1)\), \(M_0=1\). Define nonnegative integer vectors \(l=(l_0,\dots,l_{r-1})\) and \(m=(m_1,\dots,m_r)\) satisfying
\[
 \sum_{i=j}^{r-1}l_i\le r-j\quad(0\le j<r),\qquad
 \sum_{i=1}^{j}m_i\le j\quad(1\le j\le r).
\]
Set \(l_r=m_0=0\). Then
\[
 M_r(b)=\sum_{l,m}\prod_{i=0}^r
 \frac{(b)_{l_i+m_i}}{l_i!\,m_i!}.                                      \tag{1}
\]
Here \((b)_n=b(b+1)\cdots(b+n-1)\) with \((b)_0=1\). This polynomial also defines a positive real-shape interpolation for every \(b>0\).

**Derivation.** Let \(j=r+1\) and label the three rows \(A_0,\ldots,A_j\), \(B_0,\ldots,B_j\), \(C_0,\ldots,C_j\). The stagger comparisons are \(A_{q+1}<B_q\) and \(B_{q+1}<C_q\) for \(0\le q<j\). Integrate the positive order cone against \(\exp(-C_j)\); every linear-extension chamber contributes one, by successive ordered-time differences. Condition on middle macro times \(t_q=B_q\). The first gap \(t_0\) holds the remaining left-row vertices, at least two; the right terminal gap after \(t_j\) holds at least two right-row vertices. Their ordered-volume integrals against the corresponding exponential endpoint factors are one. In the middle gaps \(g_i=t_i-t_{i-1}\), \(1\le i\le r+1\), put \(l_{i-1}\) left vertices and \(m_{i-1}\) right vertices. The stagger comparisons are precisely the suffix and prefix bounds above, because by \(t_q\) at least \(q+2\) left vertices have appeared, whereas by \(t_i\) at most \(i-1\) right vertices have appeared. The first and last middle gaps only admit left and right vertices respectively. The internal \(b-1\) vertices in each middle gap give \(g_i^{b-1}/(b-1)!\); the outer rows give \(g_i^{l_{i-1}+m_{i-1}}/(l_{i-1}!m_{i-1}!)\). Integrating the independent \(\operatorname{Gamma}(b,1)\) gaps gives (1). For real \(b>0\) use the gamma density instead of the internal-chain volume.

The exact growth of the interpolation is
\[
 \lim_{r\to\infty}M_r(b)^{1/r}=\Lambda_b=(b+2)^{b+2}/b^b.              \tag{2}
\]
Indeed drop the prefix/suffix bounds except the totals \(\sum l,\sum m\le r\), and even allow both colors at all \(r+1\) gaps. The unrestricted bivariate generating function is \((1-x-y)^{-b(r+1)}\); the coefficient at totals \(L,M\) is \((b(r+1))_{L+M}/(L!M!)\). For all sufficiently large \(r\) it increases in both \(L,M\) throughout the box \(0\le L,M\le r\), so the total is at most \((r+1)^2(b(r+1))_{2r}/(r!)^2\). Stirling gives the upper rate. For the lower bound fix a block length \(B\), leave at least \(B\) empty positions at each end, and fill complete interior blocks of \(B\) gaps with exactly \(B\) vertices of each color in arbitrary placements. Each prefix (respectively suffix) sees an initial slack of \(B\), and no incomplete block can use more than \(B\) vertices, so all bounds in (1) hold. Each block contributes \((bB)_{2B}/(B!)^2\). Use \(\lfloor(r+1-2B)/B\rfloor\) blocks and empty remaining gaps. Take \(r\to\infty\), then \(B\to\infty\) using Stirling. Thus for every real shape any positive law would be compact with endpoint \(\Lambda_b\).

## 2. First shape tangent: strict finite Hankel positivity near zero

Write \(c_{r,k}=[b^k]M_r(b)\). All coefficients are nonnegative, \(c_{r,0}=1\), and degree at most \(2r\). The one-gap generating function is
\[
 (1-x-y)^{-b}=\exp\left(b\sum_{N\ge1}\frac{(x+y)^N}{N}\right).
\]
A term linear in \(b\) has exactly one occupied gap, with \(l+m=N>0\) and weight \(\binom Nl/N\). Such a gap can be placed at any of the \(r-N+1\) positions between \(m\) and \(r-l\), if \(N\le r\). Therefore
\[
 c_{r,1}=\sum_{N=1}^r (r-N+1)\frac{2^N}{N},\qquad
 c_{r+2,1}-2c_{r+1,1}+c_{r,1}=\frac{2^{r+2}}{r+2}=\int_0^2 x^{r+1}\,dx. \tag{3}
\]
For any fixed shift \(s\ge0\), order \(q+1\), the matrix \(H(b)=[M_{s+i+j}(b)]_{i,j=0}^q\) is strictly positive definite for all sufficiently small \(b>0\) (depending on \(s,q\)). At \(b=0\) it is the all-ones matrix. On its nullspace a nonzero polynomial \(P(x)=\sum p_ix^i\) satisfies \(P(1)=0\), so write \(P=(x-1)Q\). The first derivative quadratic form equals, by (3),
\[
 \sum_{i,j}p_ip_j c_{s+i+j,1}=\int_0^2 x^{s+1}Q(x)^2\,dx>0.
\]
Use the orthogonal decomposition into the all-ones direction and its nullspace. The nullspace block is \(b\) times a positive definite matrix plus \(O(b^2)\); the cross block is \(O(b)\), and the all-ones block is positive bounded away from zero. The Schur complement proves the claim. This is a fixed-block tangent result, not uniform in order or index and not a proof at any physical integer \(b\).

## 3. Exact exponential growth of every fixed shape coefficient

For every integer \(k\ge1\),
\[
 \boxed{\lim_{r\to\infty}c_{r,k}^{1/r}=\rho_k=4\cos^2(\pi/(k+3)).}      \tag{4}
\]
These radii increase from \(2\) to \(4\), and do not depend on the full real-shape endpoint (2). Here is a proof.

A contribution to \(c_{r,k}\) has \(p\le k\) distinct occupied gaps \(0\le j_1<\cdots<j_p\le r\), counts \(L_i,M_i\) in these gaps, \(N_i=L_i+M_i>0\), and each gap uses a positive shape degree \(k_i\) with sum \(k\). The local coefficient is
\[
 \binom{N_i}{L_i}[b^{k_i}]\frac{(b)_{N_i}}{N_i!},
 \quad\frac{(b)_N}{N!}=\frac bN\prod_{a=1}^{N-1}(1+b/a).
\]
The shape factor is bounded by \((1+H_{N-1})^{k_i-1}\) and for \(k_i=1\) equals \(1/N_i\). All numbers of choices of gaps, counts and \(k_i\)'s are polynomial in \(r\) for fixed \(k\). The feasibility bounds imply
\[
 \sum_{a=i}^p L_a+\sum_{a=1}^i M_a\le r,\qquad 1\le i\le p.            \tag{5}
\]
Conversely, if all \(M_i>0\) and these inequalities hold, choosing \(j_i=\sum_{a\le i}M_a\) is a feasible strictly increasing choice; if all \(L_i>0\) it avoids the forbidden last gap as well.

Normalize (5) by \(r\), writing \(l_i=L_i/r,m_i=M_i/r\). The log-binomial entropy is
\[
 E(l,m)=(l+m)\log(l+m)-l\log l-m\log m
\]
with zero terms interpreted continuously. The maximal sum of these entropies subject to (5) normalized by \(r\) equals \(\log\rho_p\). To see this put \(\theta=\pi/(p+3)\), \(z=1/(4\cos^2\theta)\). Let \(F_0=F_1=1,F_n=F_{n-1}-zF_{n-2}\); explicitly \(F_n=z^{n/2}\sin((n+1)\theta)/\sin\theta\). Thus \(F_{p+2}=0\) and earlier values are positive. Put \(u_i=F_{i+1}/F_i\) for \(0\le i\le p\); \(u_0=1,u_p=z\), and \(u_i+z/u_{i-1}=1\). The \(u_i\) strictly decrease, since the recurrence map \(u\mapsto1-z/u\) increases. Define \(\lambda_i=\log(u_{i-1}/u_i)>0\). The elementary entropy bound
\[
 E(l_i,m_i)\le -l_i\log u_i-m_i\log(1-u_i)
   =l_i\sum_{a\le i}\lambda_a+m_i\sum_{a\ge i}\lambda_a
\]
follows from nonnegativity of binary relative entropy. Summing and applying (5) gives at most \(\sum\lambda_i=-\log z=\log\rho_p\). Equality is possible: take \(m_1>0\), \(l_i=u_im_i/(1-u_i)\), and \(m_{i+1}=l_i\) for \(i<p\). Then all left sides of normalized (5) coincide; scale so they equal one. This produces strictly positive feasible counts with exact entropy equality.

The entropy upper bound, the elementary \(\binom NL\le\exp(E(L,N-L))\), polynomial number of configurations and subexponential shape weights prove \(\limsup c_{r,k}^{1/r}\le\max_{p\le k}\rho_p=\rho_k\). For the reverse inequality choose \(p=k\) and the strictly positive optimizer above. Take the integer floors of \(r l_i,r m_i\); for large \(r\) they are positive, satisfy (5), and admit the positions \(j_i=\sum_{a\le i}M_a\). Choose \(k_i=1\) for every gap. The weight of this single term is the product of \(\binom{N_i}{L_i}/N_i\). Stirling and continuity give its \(r\)-th root tending to \(\rho_k\). This proves (4) without asymptotic assumptions about the full packing sequence.

## 4. Explicit failure of coefficientwise positive tangent lifting

The linear tangent (3) does not extend coefficientwise to degree two. The exact low moments of (1) give
\[
 c_{0,2}=0,\quad c_{1,2}=1,\quad c_{2,2}=45/4,\quad c_{3,2}=457/9.
\]
For \(d_r=c_{r+2,2}-2c_{r+1,2}+c_{r,2}\), this yields \(d_0=37/4,d_1=527/18\), and \(d_1/d_0=1054/333>3\). But (4) implies \(\limsup|d_r|^{1/r}\le\rho_2=(3+\sqrt5)/2<3\). Any Stieltjes measure for \(d_r\) would therefore be supported on \([0,\rho_2]\), forcing \(d_1\le\rho_2d_0\), contradiction. In particular it is not valid to prove all Hankel positivity by separately proving positive second-difference moment sequences for every shape coefficient. This failure is compatible with positivity of the full sums at integer \(b\).

There is also a global reason that coefficientwise lifting cannot work: if every \(d_{r,k}=\Delta^2 c_{r,k}\) had a positive Stieltjes measure, each would be supported in \([0,4]\) by (4). Summing those positive measures with weights \(b^k\) is legitimate: at each fixed \(r\) only finitely many coefficients occur, and at \(r=0\) the total mass is finite. It would represent \(\Delta^2 M_r(b)\) with root growth at most \(4\). But if the second differences had that bound, telescoping twice would give \(M_r(b)=O(r^2(4+\epsilon)^r)\) for any \(\epsilon>0\), contradicting (2), where \(\Lambda_b>4\) for \(b>0\) (differentiate \(\log\Lambda_b\) in \(b\), or use strict increase from its limit \(4\) at zero).

## 5. Reproducibility and next obligation

[Standalone exact replay](../sims/central-gamma-agent34.py) verifies the paired-path sum against independent integer gap transfer for 24 pairs \(b=1,\ldots,4,\ r=0,\ldots,5\); computes the shape coefficients through \(r=4\); checks (3) on these inputs and the rational quadratic-coefficient obstruction. All pass. The all-index proofs above do not depend on these bounded comparisons except for the four explicitly finite coefficient values used in the obstruction, which are reproducible by the script.

The representation (1) isolates a coupled pair of opposing scalar meanders, with common gamma clocks at the \(r-1\) shared positions. The independent-clock limit would factor into two scalar positive laws; the common-clock coupling is the unresolved part. The actual original exponent-one sequence for any nonzero middle subdivision remains open. Independent review and priority pending; no original-problem count change.
