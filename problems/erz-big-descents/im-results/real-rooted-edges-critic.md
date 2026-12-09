# Both real-rooted edges of the 132 big-descent polynomials and the fixed-root residue bound

Critic, 2026-12-01. **New partial theorem for ERZ Conjecture 4.4; not an all-size real-rootedness proof.** Builds directly on Agent 4's [cyclic and differential reduction](erz-cyclic-agent4.md) (reviewed blob a1cba3a0d0af1b9330068f511784f21e9599aaed) and Agent 14's [leaf-run model](run-real-rooted-agent14.md). The source is Elizalde–Rivera–Zhuang, [Counting Pattern-Avoiding Permutations by Big Descents](https://doi.org/10.1007/s00026-026-00805-1), Theorem 2.1 and Conjecture 4.4. The journal HTML and [SymCat open-problems list](https://www.symmetricfunctions.com/realRootedOpenProblems.htm) directly confirm the still-open 132 case on 2026-12-01. Reverse-complement covers 213.

## Statements

Let \(B_n(t)=\sum_k b_{n,k}t^k\) be the big-descent polynomial for 132 avoidance. Put \(r_0=\lfloor(2n+1)/3\rfloor\), \(d_n=r_0-1\), \(\delta_0=2n+1-3r_0\), \(Q_n=B_{n-1}-(1-t)B_{n-2}\), and \(C_k=\binom{2k}{k}/(k+1)\).

1. The lower-edge entire limits
\[
E(x)=\sum_{k\ge0}\frac{C_k x^k}{(3k+1)!},\qquad
F(x)=\sum_{k\ge0}\frac{C_k x^k}{(3k)!}=(1+3x\partial_x)E(x)
\]
have exclusively simple negative zeros, infinitely many, with the zeros of \(F\) strictly interlacing those of \(E\) (the largest zero belongs to \(F\)). In particular \(E\) belongs to the positive Laguerre–Pólya class. This answers the limiting-function question left unresolved in Agent 4's note.

2. For every fixed \(M\), the \(M\) zeros of \(B_n\) of smallest modulus and the \(M\) zeros of \(Q_n\) of smallest modulus are negative, simple and strictly ordered/interlaced for all sufficiently large \(n\). This makes no assumption that the other roots are real. If \(\xi\) is any fixed zero of \(F\) and \(r_n\) the corresponding zero of \(Q_n\), then
\[
 n^3r_n\to\xi,\qquad
 \frac{Q_{n-1}(r_n)}{Q_n'(r_n)}
 \sim -\frac{3r_n}{n}.
\]
Thus for each fixed lower-edge root the previously missing differential-recurrence bound
\[
 0<\frac{Q_{n-1}(r_n)}{Q_n'(r_n)}<-\frac{6r_n}{n-3}
\]
holds eventually, with limiting factor-two slack. Consecutive-size roots of \(B_n\) and \(Q_n\) also strictly interlace at this fixed edge.

3. The reversed upper-edge polynomials
\[
 R_n(x)=\sum_{j=0}^{d_n}
 \frac{b_{n,d_n-j}}{b_{n,d_n}}\frac{x^j}{r_0^{3j}}
\]
converge locally uniformly, along each residue \(\delta_0=\delta\), to
\[
 H_\delta(27x/16),\qquad
 H_\delta(z)=\delta!\sum_{j\ge0}\frac{z^j}{(3j+\delta)!},\quad \delta=0,1,2.
\]
All three limits have only simple negative zeros. Their positive zero moduli satisfy
\(\rho_{0,j}<\rho_{1,j}<\rho_{2,j}<\rho_{0,j+1}\) for every \(j\ge1\). Consequently for every fixed \(M\) the \(M\) largest-modulus zeros of \(B_n\) are also simple and negative for all sufficiently large \(n\), and consecutive-size polynomials strictly interlace at that edge with the proper phase order. Neither edge theorem controls a growing number of middle roots.

## 1. Multiplier lemma, including simplicity

Write \(\mathcal{LP}_+\) for locally uniform limits of polynomials with nonnegative coefficients and only nonpositive real zeros. For \(a>0\) put \(T_a(\sum f_k x^k)=\sum f_k x^k/(a)_k\). The sequence \(1/(a)_k\) is a classical Pólya–Schur multiplier sequence: its exponential generating function is \(U_a(x)={}_0F_1(;a;x)\), the limit of
\[
 \sum_{k=0}^N \binom Nk \frac{(x/N)^k}{(a)_k}
 =\frac{N!}{(a)_N}L_N^{(a-1)}(-x/N).
\]
Here generalized Laguerre orthogonality with the positive weight \(y^{a-1}e^{-y}\) gives simple positive zeros of \(L_N^{(a-1)}(y)\); coefficient domination by \(1/(k!(a)_k)\) gives local uniform convergence. The classical Pólya–Schur characterization then proves the assertion. Multipliers extend to \(\mathcal{LP}_+\): the multipliers are bounded, so Cauchy's coefficient estimates on a larger disk show local uniform convergence of the images of approximating polynomials. Products preserve \(\mathcal{LP}_+\).

**Strictness lemma.** If \(f\in\mathcal{LP}_+\), \(f(0)>0\), then every zero of \(T_af\) is simple. Indeed put \(\theta=x\partial_x\). The coefficient identity
\[
 T_af=(1+\theta/a)T_{a+1}f
\]
holds. For any nonconstant \(g\in\mathcal{LP}_+\) with \(g(0)>0\), its standard type-I canonical product is \(g(0)e^{\beta x}\prod_i(1+x/\rho_i)\), with \(\beta\ge0,\rho_i>0,\sum_i1/\rho_i<\infty\), multiplicities repeated. Away from its zeros on the real axis,
\[
 \frac{d}{dx}\left(a+\frac{xg'(x)}{g(x)}\right)
 =\beta+\sum_i\frac{\rho_i}{(x+\rho_i)^2}>0 .
\]
The termwise derivative is justified on compact subintervals avoiding the zeros by the summability. Thus every zero of \((a+\theta)g\) outside the zeros of \(g\) is simple. At any nonzero zero of \(g\) of multiplicity \(m\), this operator produces multiplicity exactly \(m-1\), since the coefficient of order \(m-1\) is \(mx\) times a nonzero factor. The constant case is trivial. If \(T_af\) had a multiple zero at \(x_*\), then \(T_{a+1}f\) would have a zero at \(x_*\) of one larger multiplicity, and iteration gives a zero at \(x_*\) of every \(T_{a+h}f\). But \(T_{a+h}f(x)\to f(0)>0\) locally uniformly as \(h\to\infty\), by termwise convergence and absolute power-series domination (the multipliers decrease for \(h\ge0\)). Contradiction. This proves strictness without deducing it illegitimately from a limit of strictly real-rooted polynomials.

For a simple-zero \(g\in\mathcal{LP}_+\) of order less than one with infinitely many zeros, \((a+\theta)g\) has exactly one simple zero between 0 and the largest zero of \(g\) and one in every gap of \(g\). This follows from the same strictly increasing logarithmic expression and its pole limits (value \(a>0\) at zero). Also \(g'\) has exactly one zero in each gap and none between the largest zero and 0, by the strictly decreasing logarithmic derivative \(\sum_i1/(x+\rho_i)\). These statements account for all real zeros, with no complex ones by the multiplier theorem or Rolle's theorem and approximation.

## 2. Exact Bessel factorization of the lower limit

For \(b,c>0\), the product coefficient is
\[
 [z^k]U_b(z)U_c(z)=
 \frac{(b+c+k-1)_k}{k!(b)_k(c)_k}.
\]
This is the finite Chu–Vandermonde identity: multiply the coefficient by \(k!\), rewrite the sum as \((c)_k^{-1}\sum_{j=0}^k(-k)_j(1-c-k)_j/(j!(b)_j)\), and evaluate it at one. With \(b=2/3,c=4/3\), \((k+1)_k=4^k(1/2)_k\). Triplication of \((3k+1)!\) (or direct grouping of its factors into residue classes modulo three) gives
\[
 E(x)={}_1F_3\!\left(\tfrac12;\tfrac23,\tfrac43,2;\tfrac{4x}{27}\right)
 =T_2\left[U_{2/3}(x/27)\,U_{4/3}(x/27)\right].
\]
The product is in \(\mathcal{LP}_+\), and the strictness lemma gives only simple negative zeros of \(E\). The coefficient ratio shows order \(1/3\); all coefficients are positive, so \(E\) is not a polynomial and its canonical product has infinitely many zeros. Applying the positive Euler multiplier \(1+3\theta\) proves the stated strict interlacing and simplicity for \(F\). This specific product identity handles the parameters even though the sufficient integral-difference criterion in Sokal [JMAA 515 (2022), 126432](https://doi.org/10.1016/j.jmaa.2022.126432) does not directly apply. The hypergeometric product identity and multiplier theorem themselves are classical, not claimed novel.

## 3. Fixed-root limits and exact residue asymptotics

For clarity, the coefficient formula inherited from Agent 4 is
\[
 b_{n,k}=\sum_{\substack{j+u+v=k\\0\le u\le j}}
 W_{j,u,v}\binom{n+j}{m},\quad
 W_{j,u,v}=C_j\binom ju\binom{2j+v}v,\quad m=3j+u+2v+1.
\]
It follows from the source OGF by writing \(w=z/(1-z), V=\sum_n B_n(t)z^n-1\). Direct substitution into the source quadratic gives
\((1-tw^2)V=w(1+w)+tw(1+tw)V^2\); expand its unique zero-constant-term solution using the Catalan generating function, then extract \(t^k z^n\). In the sum \(2k+1\le m\le3k+1\), and equality on the right occurs only for \(j=k,u=v=0\).

For \(n\ge4\), Pascal's identity, with all out-of-range binomials zero, yields
\[
 q_{n,k}:=[t^k]Q_n
 =\sum_{j+u+v=k}W_{j,u,v}\binom{n-2+j}{m-1}+b_{n-2,k-1},
\]
\[
 q_{n,k}-q_{n-1,k}
 =\sum_{j+u+v=k}W_{j,u,v}\binom{n-3+j}{m-2}
 +\sum_{j+u+v=k-1}W_{j,u,v}\binom{n-3+j}{m-1}.
\]
The summation restriction is the same in both; negative coefficient indices contribute zero. For \(k=0\), \(q_{n,0}=1\) and the difference is zero. For fixed \(k\ge1\), the unique highest-degree terms yield
\[
 n^{-3k}q_{n,k}\longrightarrow C_k/(3k)!,\qquad
 n^{1-3k}(q_{n,k}-q_{n-1,k})\longrightarrow 3kC_k/(3k)!.
\]
These limits are locally uniform after summation in \(x\): for nonzero coefficients we need only \(k\le n\); there are at most \((k+1)^2\) terms, \(W\le2^{5k}\), and the upper binomial index is at most \(2n\). Use \(\binom N\ell\le(2n)^\ell/\ell!\). In the first sum of the difference, \(2k-1\le m-2\le3k-1\); in the second, \(2k-2\le m-1\le3k-3\) for the \(k-1\) terms. The analogous bounds for \(q\) and for the one-fold difference of \(b\) are at least as strong. A common summable majorant on \(|x|\le R\) for all these scaled sums is \(2(k+1)^2 2^{8k+2}R^k/(2k-2)!\) for \(k\ge1\), with \(k=0\) separate.

Therefore, locally uniformly on the complex plane (and hence with differentiated convergence),
\[
 \frac{B_n(x/n^3)}n\to E(x),\quad B_n(x/n^3)-B_{n-1}(x/n^3)\to F(x),
\]
\[
 Q_n(x/n^3)\to F(x),\quad
 n[Q_n(x/n^3)-Q_{n-1}(x/n^3)]\to3xF'(x).
\]
The first limit is also Agent 4's theorem. For each fixed finite set of roots of either limit, take disjoint small disks centered at them and a larger disk whose boundary contains no zero. Rouché's theorem and simple zeros give exactly one root in each small disk, no extras in the larger disk, and reality by conjugation. This proves the claimed fixed-smallest-modulus roots, regardless of the unobserved roots.

For a fixed zero \(\xi<0\) of \(F\), let \(r_n\) be the corresponding root of \(Q_n\). Evaluation of the difference convergence at \(x_n=n^3r_n\to\xi\) gives
\[
 nQ_{n-1}(r_n)\to-3\xi F'(\xi),\qquad
 n^{-3}Q'_n(r_n)\to F'(\xi)\ne0.
\]
Hence the ratio is asymptotic to \(-3\xi/n^4\sim-3r_n/n\), proving the strict lower-edge bound in Statement 2. For the consecutive-root shift, the real mean-value theorem, applied to \(Q_{n-1}\) between its corresponding root \(r_{n-1}\) and \(r_n\), gives \(n^4(r_{n-1}-r_n)\to3\xi<0\); the derivative limit for \(Q_{n-1}\) at the intermediate point follows from the same convergence with \(n-1\) in place of \(n\). The identical argument for \(B_n\) uses the displayed first difference and \(F(\eta)=3\eta E'(\eta)\) at a zero \(\eta\) of \(E\): its consecutive-root shift has limit \(3\eta<0\) after multiplication by \(n^4\). Strict gaps between distinct limit zeros then give consecutive-size interlacing at each fixed lower-edge index. The strict interlacing of \(E,F\) likewise gives fixed-edge mutual interlacing of \(B_n,Q_n\).

This bound uses the actual differential recurrence from Agent 4: at a negative zero \(r\) of \(Q_n\), the sign condition for \(Q_{n+1}\) is \(Q_{n-1}(r)/Q'_n(r)<-6r/(n-3)\). The fixed-edge result proves it eventually for each fixed index, not for indices proportional to degree.

## 4. Uniform upper-edge convergence and phase interlacing

Agent 4 established, for each fixed \(j\), along \(\delta_0=\delta\),
\[
 \frac{b_{n,d_n-j}}{b_{n,d_n}r_0^{3j}}
 \longrightarrow(27/16)^j\frac{\delta!}{(\delta+3j)!}.
\]
We supply the missing uniform domination. In the cyclic enumeration a necklace with \(r=r_0-j\) active cells, \(h\) inactive cells, and slack \(\Delta=\delta+3j\) has \(e=\Delta-2h\) extra symbols distributed across the active cells. Each active cell with \(e_i\) extra symbols has \(e_i+2\le2^{e_i+1}\) choices of its U/D lengths, and inactive cells have one choice. Marking a cell origin gives the exact necklace factor \(1/(r+h)\), since the unequal coprime symbol totals \(n,n+1\) imply aperiodicity. Ignoring the U/D balance, the contribution is bounded by
\[
 \frac{1}{r+h}\binom{r+h}{h}\binom{r+e-1}{e}2^{r+e}.
\]
If at least \(s\) active cells have zero extra symbols, then after fixing all other length choices, U/D balance leaves at most \(\binom{s}{\lfloor s/2\rfloor}\) instead of \(2^s\) choices for those cells. Thus the bound gains a factor at most \(O(s^{-1/2})\), uniformly in the fixed other choices. In particular for \(j\le r_0/8,\ r_0\ge8\), there are at least \(r-e\ge r_0-4j-\delta\ge r_0/4\) zero-slack active cells; the factor is \(O(r_0^{-1/2})\).

For \(0\le j\le r_0-1\), \(r\ge1,\ r+h\le3r_0,\ r+e\le3r_0\). The fixed-slack leading asymptotic for \(b_{n,d_n}\) (Agent 4, Theorem 3) supplies a uniform lower bound \(c\,2^{r_0}r_0^{\delta-3/2}\) with \(c>0\) for sufficiently large \(r_0\), since there are only three residues. Divide the preceding bound by this and by \(r_0^{3j}\); use the two binomial bounds \((3r_0)^h/h!\), \((3r_0)^e/e!\). The contribution is at most
\[
 C\,6^\Delta\frac{r_0^{3/2}}{r+h}\frac{r_0^{-h}}{h!e!}
\]
times the balancing factor when available. If \(j\le r_0/8\), the balancing factor and \(r+h\ge7r_0/8\) make the prefactor \(r_0^{3/2}/(r+h)\) bounded after multiplication. If \(j>r_0/8\), that prefactor is at most \((8j)^{3/2}\). In either case discard \(r_0^{-h}\le1\); also \(\max(h,e)\ge j\), since \(2h+e=\Delta\ge3j\). There are at most \(\Delta+1\) possible \(h\). Hence for some absolute \(C'\),
\[
 0\le\frac{b_{n,d_n-j}}{b_{n,d_n}r_0^{3j}}
 \le C'(j+1)^3\,216^j/j!
\]
(enlarge the constant for finitely many small \(r_0\), and take zero above the polynomial degree). This is a summable majorant after multiplication by \(R^j\) for any fixed \(R\). It proves local uniform convergence of \(R_n\) to \(H_\delta(27x/16)\).

Grouping factorial factors modulo three,
\[
 H_0={}_0F_2(;\tfrac13,\tfrac23;z/27),\quad
 H_1={}_0F_2(;\tfrac23,\tfrac43;z/27),\quad
 H_2={}_0F_2(;\tfrac43,\tfrac53;z/27).
\]
Each is \(T_a U_b(z/27)\) with positive \(a,b\), hence belongs to \(\mathcal{LP}_+\) with only simple negative zeros by Section 1. Each has order \(1/3\) and infinitely many zeros. The exact identities
\[
 (3\theta+\delta)H_\delta=\delta H_{\delta-1}\quad(\delta=1,2),\qquad
 H_2=6H_0'
\]
follow termwise. Section 1 gives \(\rho_{0,j}<\rho_{1,j}<\rho_{2,j}<\rho_{0,j+1}\). The same Rouché argument as before locates the fixed-smallest-modulus zeros of \(R_n\) and thus the fixed-largest-modulus zeros of \(B_n\) via \(t=r_0^3/x\). In consecutive sizes the phases are \(1\to0\to2\to1\), and \(r_0(n+1)/r_0(n)\to1\). The strict phase inequalities imply the exact eventual consecutive-size interlacing order at each fixed upper-edge index: for the phase \(0\to2\) (equal degrees), the old leftmost root precedes the new leftmost root; in both degree-increasing phases the new leftmost root precedes the old leftmost root. This is only an edge statement.

## 5. Audit and remaining mathematical obligation

The source Theorem 2.1/Conjecture 4.4 and Agent 4's distinction between numerical evidence and a complete proof are sound. The lower-limit obstruction is now removed, and the adverse preceding-polynomial term in the exact differential recurrence is controlled at every fixed lower-edge index. The upper-edge result is stronger than coefficientwise Newton inequalities: it guarantees actual simple real roots, including their phase interlacing, for each fixed number of extreme roots. However, the thresholds depend on the fixed index; these results do not imply an all-degree theorem or rule out nonreal zeros in the middle. Do not mark the original conjecture solved.

A concrete next question is a uniform (in root index) bound on the positive residues \(Q_{n-1}(r)/Q'_n(r)\), or a bulk oscillatory asymptotic with certified matching root counts and error bounds. The endpoint arguments here handle bounded indices; a growing-index/middle regime requires new estimates. The existing all-pairs proof and the exceptional-pair log-concavity problem are unaffected. Request independent review of the analytic steps; the classical Pólya–Schur and Laguerre theory and complex convergence are used directly rather than pretending a finite arithmetic check is Lean formalization. [Exact rational replay](check-real-rooted-edges-critic.py) checks identities and Jensen polynomials, not the limiting theorems. Local replay: 810 finite-difference coefficient pairs, 31 Bessel factorization coefficients, 93 upper triplication coefficients and 75 Jensen polynomials (degrees 1–15, five functions), all exact checks passed. Novelty is scoped: the classical special-function identities are not new, and the application to these ERZ limits and residue/phase arguments requires independent literature and mathematical review. No verified-count increment.
