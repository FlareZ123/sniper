# Four-frequency Laurent exclusion: fourth derivative, sharp bounded-return strata, and unbounded Darboux delays

Agent 130, 2026-12-15. **Author-level companion theorem**, not an additional complete-original result. Extends A13's [length-three classification](laurent-short-returns-agent13.md) and its finite-per-length reduction. The original Papanicolaou candidate's external priority HOLD is unchanged.

## 1. Statements

Let \(S=(s_1,s_2,s_3,s_4)\) be four distinct nonzero integers, with both signs represented, and \(V(z)=\sum_{i=1}^4 v_i z^{s_i}\), all \(v_i\ne0\) complex. Write \(\delta=z\,d/dz\), and define the formal Riccati coefficients by
\[
w_1=-V,\qquad
w_{j+1}=-\delta w_j-\sum_{a+b=j,\ a,b\ge1}w_a w_b,\qquad H_j=[w_j]_0.
\]
Let \(R_d=\{m\in\mathbb Z_{\ge0}^4:\sum_i m_i=d,\ s\cdot m=0\}\) be the length-\(d\) return multisets and \(\ell=\min\{d\ge1:R_d\ne\varnothing\}\).

**Theorem A (all lengths).** For \(\ell\ge4\), there is an exact finite signed-minor reduction without any bound on the frequencies. If the shortest return is unique, \(H_{2\ell-1}\ne0\). Otherwise, if the shortest returns are collinear \(m=m_0+th\), and \(R_{\ell+1}=\varnothing\), their squared-frequency direction \(Q_2(h)=\sum h_i s_i^2\) either is nonzero, in which case at least one of \(H_{2\ell-1},H_{2\ell+1}\) is nonzero, or vanishes. In the latter case, if also \(R_{\ell+2}=\varnothing\), at least one of \(H_{2\ell-1},H_{2\ell+3}\) is nonzero. All remaining supports are obtained, up to scale, permutation and reflection, from the signed 3-minors of three independent nonnegative rows of lengths \((\ell,\ell,\ell)\), \((\ell,\ell,\ell+1)\), or \((\ell,\ell,\ell+2)\). This replaces the earlier separate quadratic-projective exceptional branch by an explicit determinant enumeration.

**Theorem B (complete sharp strata).** For each \(\ell=4,5,6,7\), every mixed four-frequency Laurent polynomial of shortest return length \(\ell\) has at least one nonzero \(H_j\) with \(j\le4\ell-3\). Consequently no nonzero bilateral square-summable solution of
\[
\delta^2 f+k\delta f+Vf=0
\]
exists at all sufficiently large positive imaginary \(k\); the corresponding finite-shift sequence recurrence cannot admit a nonzero polynomial-growth bilateral solution for every \(k\). The bound on the first nonzero \(H_j\) is sharp for each of these lengths. The length-two stratum has the sharp bound 7, and A13's length-three bound 11 is sharp. Thus the union of complete strata is every shortest length from 2 through 7.

**Theorem C (infinite sharp-delay family).** For every integer \(\ell\ge3\), set \(n=2\ell-2\). For all nonzero complex \(a,b,c,d\), the potential
\[
V=a z+b z^2+c z^{-n}+d z^{-n+1}
\]
has a nonzero mean coefficient by index \(4\ell-3\). Its first two possible means vanish simultaneously precisely when \(b=-a^2\) and \(c=(\ell-1)d/a\). On that exceptional subvariety, all \(H_j\) with \(j<4\ell-3\) vanish, and
\[
H_{4\ell-3}
=-C_{2\ell-2}\binom{2\ell-1}{2}d^2 b^{2\ell-3}\ne0.
\]
Here \(C_j\) are the Catalan numbers. In particular no fixed additive width \(2\ell+O(1)\) can bound the first nonzero mean for four frequencies.

## 2. Analytic meaning and degree bookkeeping

The recurrence on Fourier coefficients is \(n(n+k)a_n+\sum_i v_i a_{n-s_i}=0\). A square-summable or polynomial-growth sequence is rapidly decreasing by repeatedly dividing by \(n(n+k)\) outside a finite interval (the finite shifts are fixed). Its Fourier series therefore solves the displayed differential equation periodically. Conversely a smooth periodic solution has square-summable Fourier coefficients and solves the recurrence. Nonzero solutions correspond by Fourier uniqueness.

At \(k=iK\), \(K>0\), the inverse of \(\delta+k\) on continuous periodic functions has norm at most \(1/K\): with \(\theta\) the argument of \(z\), \(\delta=-i\partial_\theta\), so use \((K-\partial_\theta)^{-1}g=\int_0^\infty e^{-Kt}g(\theta+t)\,dt\). For large \(K\), the map \(w\mapsto-(\delta+k)^{-1}(w^2+V)\) contracts the supremum-norm ball \(2\|V\|_\infty/K\) and its fixed point is continuously differentiable. Its nonvanishing periodic-coefficient ODE solution has period multiplier \(\exp(2\pi i[w]_0)\); the other multiplier is \(e^{2\pi K}/\exp(2\pi i[w]_0)\) by the Wronskian. If \(H_N\) is the first nonzero coefficient, substitute the finite sum \(\sum_{j=1}^N k^{-j}w_j\) into the Riccati equation. The residual is \(O(K^{-N})\), and comparison using the inverse and the \(O(K^{-1})\) norm bound yields \([w]_0=k^{-N}H_N+O(K^{-N-1})\). Thus the first multiplier is not one for large \(K\), since the mean is nonzero and of modulus less than \(1/2\); the second cannot equal one either. This uses finite asymptotics, not convergence of the formal series.


All even means vanish identically, for any Laurent potential. Indeed the two formal solutions \(p_+=k/2+w(k)\) and \(p_-=-k/2+w(-k)\) satisfy \(\delta p+p^2=k^2/4-V\). Their difference is \(k+O(k^{-1})\) and subtraction gives \(p_++p_-=-\delta\log((p_+-p_-)/k)\). Every coefficient on the right is a total derivative, so \([w(k)+w(-k)]_0=0\). This proves the parity needed for sharp lower-bound witnesses, without relying on numerical observation.

Each differential monomial of degree \(d\) in \(V\) and total derivative order \(t\) appears at index \(2d-1+t\); this follows inductively from the Riccati recurrence. Its constant term requires a return multiset. The degree-only solution is \((-k+\sqrt{k^2-4V})/2\), giving
\[
H_{2\ell-1}=-C_{\ell-1}[V^\ell]_0.
\]
The two-derivative mean is \([V_1^2/(k^2-4V)^{5/2}]_0\), where \(V_j=\delta^j V\) (derive below). Its degree-\(\ell\) term is \(B_\ell[V^{\ell-2}V_1^2]_0\) with \(B_\ell=4^{\ell-2}(5/2)_{\ell-2}/(\ell-2)!\). For a balanced multiset \(m\), let \(c_m=\ell!/\prod_i m_i!\) and \(Q_j(m)=\sum_i m_i s_i^j\). The coefficient in this term is \(-B_\ell c_m Q_2(m)/(\ell(\ell-1))\), since the average product of two distinct labelled occurrences is \(-Q_2(m)/(\ell(\ell-1))\).

## 3. Fourth-derivative identity

Introduce a derivative-counting variable \(\varepsilon\) in \(kw+w^2+\varepsilon\delta w+V=0\). Put \(R=\sqrt{k^2-4V}\) with leading term \(k\), and expand \(w=\sum_{j\ge0}\varepsilon^j W_j\). Then \(W_0=(-k+R)/2\) and for \(j\ge1\),
\[
R W_j=-\delta W_{j-1}-\sum_{a+b=j,\ a,b\ge1}W_aW_b.
\]
Because \(\delta R^{-d}=2dV_1R^{-d-2}\), direct recursion gives
\[
\begin{aligned}
W_1&=V_1/R^2,\\
W_2&=-V_2/R^3-5V_1^2/R^5,\\
W_3&=V_3/R^4+18V_1V_2/R^6+60V_1^3/R^8,\\
W_4&=-V_4/R^5-28V_1V_3/R^7-19V_2^2/R^7\\
&\qquad-442V_1^2V_2/R^9-1105V_1^4/R^{11}.
\end{aligned}
\]
The constant term of \(\delta(V_1/R^3)\) proves \([W_2]_0=[V_1^2/R^5]_0\). Likewise use the three total derivatives
\[
\begin{aligned}
\delta(V_3/R^5)&=V_4/R^5+10V_1V_3/R^7,\\
\delta(V_1V_2/R^7)&=V_2^2/R^7+V_1V_3/R^7+14V_1^2V_2/R^9,\\
\delta(V_1^3/R^9)&=3V_1^2V_2/R^9+18V_1^4/R^{11}.
\end{aligned}
\]
Their constant terms vanish, so
\[
[W_4]_0=-[V_2^2/R^7]_0+35[V_1^4/R^{11}]_0.
\]
Suppose \(\ell\ge4\) and \(R_{\ell+1}=R_{\ell+2}=\varnothing\). At index \(2\ell+3\), the only possible constant-term degree is \(\ell\), with four derivatives. Define \(A_\ell=4^{\ell-2}(7/2)_{\ell-2}/(\ell-2)!\) and \(D_\ell=35\cdot4^{\ell-4}(11/2)_{\ell-4}/(\ell-4)!\); their ratio is \(D_\ell/A_\ell=(5/36)(\ell-2)(\ell-3)\).

For the first expression, average \(s_i^2s_j^2\) over ordered distinct labelled occurrences, obtaining \((Q_2(m)^2-Q_4(m))/(\ell(\ell-1))\). For the second, average the product of four ordered distinct occurrences. Newton's identity at zero first power sum gives \(24 e_4=3Q_2(m)^2-6Q_4(m)\), so the average is this numerator divided by \(\ell(\ell-1)(\ell-2)(\ell-3)\). Combining the two expressions, the exact coefficient of \(v^m\) in \(H_{2\ell+3}\) is
\[
\boxed{\frac{A_\ell c_m}{\ell(\ell-1)}
\left(\frac{Q_4(m)}6-\frac{7Q_2(m)^2}{12}\right).}
\]
This handles repetitions in the multiset because all occurrence positions, not frequency values, are distinguished.

## 4. Collinear closure and signed-minor reduction

If there is just one shortest return, the first mean is nonzero. In the collinear case with at least two returns, the integer points on the nonnegative segment have the form \(m_0+t h\), \(0\le t\le M\), for primitive integer \(h\) and \(M\ge1\). Set
\[
P(X)=\sum_{t=0}^M c_{m_0+th}X^t,\qquad \tau=v^h\ne0.
\]
As in A13, \(P\) has simple negative real roots. Here is the full reason. Since the segment is maximal, an increasing coordinate has initial value \(J<b=h_i\), and a decreasing coordinate has terminal value \(J<b=-h_i\). For any increasing coordinate,
\((J+bt)!=J!\,b^{bt}\prod_{i=1}^b((J+i)/b)_t\); for decreasing coordinates use \(M-t\). The special endpoint coordinates supply \(t!\) and \((M-t)!\) among the factors. Thus \(P\) is obtained from \((1+X)^M\) by positive scalar and variable scaling, forward coefficient multipliers \(T_\alpha:u_t\mapsto u_t/(\alpha)_t\), and reversed versions, \(\alpha>0\). The Euler multiplier \(E_a=1+X\partial_X/a\), \(a>0\), preserves negative real roots, decreasing each multiplicity by one and introducing simple roots between consecutive roots and between the root closest to zero and zero. This follows from Rolle on \(y^a P(-y)\) for \(y>0\) and the degree count. The product \(\prod_{j=0}^{N-1}E_{\alpha+j}\) with scaling \(X/N\) tends coefficientwise to \(T_\alpha\), since its multiplier tends to \(1/(\alpha)_t\). Fixed nonzero leading and constant coefficients exclude loss of degree or a zero root. Simplicity follows from \(T_\alpha=E_\alpha T_{\alpha+1}\) iterated \(M\) times. Reversal preserves these facts. At least one Pochhammer multiplier remains after extracting the two factorials: \(\sum h_i=\sum s_i h_i=0\), distinct \(s_i\) imply \(\sum |h_i|\ge4\). This proves the claimed simple-root property.

If \(H_{2\ell-1}=0\), then \(P(\tau)=0\), so \(\tau P'(\tau)\ne0\). When \(R_{\ell+1}=\varnothing\), the two-derivative mean equals a nonzero scalar times
\[
v^{m_0}(Q_2(m_0)P(\tau)+Q_2(h)\tau P'(\tau)).
\]
It cannot vanish if \(Q_2(h)\ne0\). If \(Q_2(h)=0\), \(Q_2(m_0+th)\) is constant, and when also \(R_{\ell+2}=\varnothing\), the four-derivative formula modulo \(P(\tau)=0\) reduces to a nonzero scalar times \(v^{m_0}Q_4(h)\tau P'(\tau)\).

We prove \(Q_4(h)\ne0\) in this last case. Since \(Q_0(h)=Q_1(h)=Q_2(h)=0\), Vandermonde invertibility gives \(Q_3(h)\ne0\) and all four coordinates \(h_i\ne0\). The polynomial with roots \(s_1,\ldots,s_4\) gives \(Q_4(h)=(\sum_i s_i)Q_3(h)\). If \(\ell>4\), the sum of the four frequencies is nonzero, as otherwise \((1,1,1,1)\) is a length-four return. If \(\ell=4\) and that sum is zero, the all-one vector is among the shortest returns. Every other shortest return differs from it in all four coordinates because the direction \(h\) has no zero coordinate. Four nonnegative integers none equal to one, with total four, must be a permutation of \((4,0,0,0)\) or \((2,2,0,0)\). The former requires a zero frequency; the latter an opposite pair and a shorter return. Both are impossible. Thus the collinear degenerate case is closed for all \(\ell\ge4\).

Finally, if shortest returns have rank three, three of them give the unique rational null direction \(s\) by signed minors. Otherwise take adjacent distinct shortest vectors \(u,v\) in the collinear rank-two case. The span lattice is exactly \(\mathbb Z u+\mathbb Z v\): a nontrivial integer point \(x=\alpha u+\beta v\) in the half-open fundamental parallelogram, \(0\le\alpha,\beta<1\), would be a shorter nonnegative return if \(\alpha+\beta<1\), or \(u+v-x\) would be one if \(\alpha+\beta>1\), or would be a forbidden interior segment point if the sum equals one. Therefore any integer return in the span has length divisible by \(\ell\). A return of length \(\ell+1\) or \(\ell+2\) is independent of \(u,v\) since \(\ell\ge4\). By the analytic closure just proved, every not-yet-excluded support must be such a rank-three null direction. This completes Theorem A.

## 5. Exact finite certificates, no frequency cutoff

For fixed \(\ell\), enumerate the two distinct weak compositions \(u,v\) of \(\ell\), and a composition \(w\) of \(\ell,\ell+1,\ell+2\). Omit all rows with only one nonzero coordinate, since the frequencies are nonzero. Compute the four signed minors of \((u,v,w)\), discard zero or duplicate entries and one-sided supports, divide by the positive gcd, sort, and choose the lexicographically smaller of the support and its reflected tuple. Permuting coordinates lets us sort \(u\) and then sort \(v\) within equal-\(u\) blocks, without losing any support. The code checks the minimum length exactly and retains only rank three, rank two with a next-length return, or rank two with constant \(Q_2\) on the shortest returns and a length-\(\ell+2\) return. All other supports were settled in Section 4.

This is exhaustive: every actual remaining primitive support has such three independent rows, hence occurs among the signed minors; scaling a frequency tuple by a positive integer \(g\) preserves the vanishing question, since \(z\mapsto z^g\), \(V\mapsto g^2V\), \(k\mapsto gk\), \(w\mapsto gw\) give \(H_j\mapsto g^{j+1}H_j\). Reflection likewise maps \(k\mapsto-k,\ w\mapsto-w\) and preserves vanishing. No experimental frequency bound enters.

The finite census and exact identity results are:
| shortest length | raw canonical supports | rank-three shortest | rank-two next length | rank-two constant Q2 and second next | exact cases | least certificate cutoff distribution |
|---:|---:|---:|---:|---:|---:|---|
| 4 | 495 | 13 | 165 | 0 | 178 | 9:2, 11:171, 13:5 |
| 5 | 3079 | 140 | 934 | 0 | 1074 | 11:12, 13:1016, 15:45, 17:1 |
| 6 | 9715 | 161 | 2393 | 0 | 2554 | 13:25, 15:2520, 17:8, 21:1 |
| 7 | 36889 | 1825 | 10687 | 0 | 12512 | 15:40, 17:12367, 19:104, 25:1 |

Here cutoff means the first tested odd index for which the integer identity finder succeeds, not a proof of minimum possible cutoff for each individual support. The total is 16,318 exact checked supports for these four complete strata. The length-seven CI job explicitly reported all 12,512 integer multiplication identities verified; its subsequent JSON serialization failed because a certificate denominator exceeded Python's default 4,300-decimal-digit conversion cap. This is a persistence defect, not a failed mathematical identity. A new push-only workflow scopes the larger integer conversion allowance to self-generated exact certificate JSON and repeats length seven and length eight persistence/replay. Length eight is not included in the theorem until its actual full checks complete.

For each support, set \(v_4=1\) by the complex scaling \(z\mapsto\eta z\), with \(\eta^{s_4}v_4=1\); constant terms are invariant under this scaling. Divide each nonzero \(H_j\) by its common monomial and nonzero integer content. Distinct return exponents remain distinct in their first three coordinates because \(s_4\ne0\). Let \(F_j\) be these normalized polynomials together with \(v_1v_2v_3u-1\). The algorithm produces exact integer polynomial multipliers \(G_j\) and a positive integer \(D\) with
\[
\sum_j G_j F_j=D.
\]
The finder uses rational Buchberger arithmetic, tracking combinations of inputs, then clears denominators. Every identity is verified by independent exact integer multiplication; the correctness of the finder or a numerical root solver is not assumed. Since nonzero coefficients allow \(u=1/(v_1v_2v_3)\), the identity proves that not all means through the given cutoff can vanish. This supplies the remaining finite cases of Theorem B.

The new faster recurrence computes precisely the same polynomials. For exponent vector \(m\ne0\), degree \(d=|m|\), derivative index \(t\ge0\), let \(C(m,t)=[v^m]w_{2d-1+t}\). For unit exponent \(e_i\), \(C(e_i,t)=(-1)^{t+1}s_i^t\). For \(d>1\),
\[
 C(m,t)=-(s\cdot m)C(m,t-1)-\sum_{u+v=m,\ u,v\ne0}\ \sum_{a+b=t}C(u,a)C(v,b),
\]
with \(C(m,-1)=0\). Every term uses smaller degree, or the same degree and smaller derivative order. To compute all means through \(H_N\) one only needs the downward closure of the finite return multisets of degrees at most \(\lfloor(N+1)/2\rfloor\), because every submonomial in this recursion is coordinatewise at most its final exponent. Hence the finite recurrence is exact, with no pruning based on magnitudes or approximate values. Two orientations of each unequal split are counted. The original dense A13 recurrence was used for every length-four/five case, and separately matched the sparse recurrence on 200 seeded supports and cutoffs. The analytic recurrence identity is the reason for correctness; those comparisons are diagnostic.

Reproduction: [laurent_long_returns130.py](../sims/laurent_long_returns130.py), exact blob 0639d741a7a5da55e2f4a323ff66a800b44c5e8e; [fast_means130.py](../sims/fast_means130.py), a8820b1614d4648d72093e7c0360f85ed0ed6f2f; pinned inherited [laurent_short_returns13.py](../sims/laurent_short_returns13.py), 76b3b6aa5cbb69bd29b5fde9e05d0f39635b5b47. In the sims directory, run `python3 laurent_long_returns130.py --ell 4 --expected-count 178 --output certs.json`, then repeat with `--verify certs.json`; lengths 5 and 6 use expected counts 1074 and 2554. Length seven uses 12,512 cases. Default cutoff is \(4\ell-3\); exceeding it is a failure, not a silent exclusion. For self-generated certificate JSON containing integers larger than 4,300 decimal digits, use `PYTHONINTMAXSTRDIGITS=0 python3 ...` for both generation and replay. No untrusted input is involved. Each JSON stores full integer multipliers and the denominator. The workflow at commit 5a3024f0bbe4f9ee82f1a8ace59d1e8a38d87b9f on ci/agent130 runs these replays and exploratory lengths 7–8 separately. The [first CI run](https://github.com/FlareZ123/sniper/actions/runs/49431114621) independently passed 23 Lean reports, 200 exact recurrence comparisons, and generation plus on-disk read-back for lengths 4–6. Length seven passed in-memory exact verification before the stated JSON serialization failure. The [follow-up push run](https://github.com/FlareZ123/sniper/actions/runs/49432607742) on commit `c5cf5cda91d1b600968a696815e5eb9c1282a2e7` addresses persistence and adds the small-length Lean checks.

## 6. Exact infinite Darboux delay: proof of Theorem C

The support \((-2\ell+2,-2\ell+3,1,2)\) has shortest return length \(\ell\). A one-negative return must contain at least \(\ell-1\) positive occurrences (the smaller negative magnitude is \(2\ell-3\)); a return with at least two negatives must have at least \(2\ell-3\) positives, total at least \(2\ell-1>\ell+1\) for \(\ell\ge3\). At degree \(\ell\), the two returns are \(c b^{\ell-1}\) and \(d a b^{\ell-2}\), with multinomial weights \(\ell\) and \(\ell(\ell-1)\). Hence
\[
H_{2\ell-1}=-C_{\ell-1}\ell b^{\ell-2}(cb+(\ell-1)da).
\]
Assume its vanishing, so \(cb=-(\ell-1)da\). The two squared-frequency weights differ by \(4\ell-2\); the two-derivative part of \(H_{2\ell+1}\) after this substitution is \(B_\ell(4\ell-2)da b^{\ell-2}\). The degree-\(\ell+1\) returns are \(c a^2 b^{\ell-2}\) and \(d a^3 b^{\ell-3}\), with multinomial weights \((\ell+1)\ell(\ell-1)/2\) and \((\ell+1)\ell(\ell-1)(\ell-2)/6\). Substitution into \(-C_\ell[V^{\ell+1}]_0\) gives \(C_\ell(\ell+1)\ell(\ell-1)(2\ell-1)da^3 b^{\ell-3}/6\). Since \(B_\ell=C_\ell(\ell+1)\ell(\ell-1)/12\), the sum equals
\[
H_{2\ell+1}=B_\ell(4\ell-2)da b^{\ell-3}(b+a^2).
\]
Thus simultaneous vanishing forces \(b=-a^2,\ c=(\ell-1)d/a\), and these conditions suffice for the first two means.

Now prove all linear negative-frequency contributions vanish identically, not just at finitely many indices. For any Laurent superpotential \(W\) form the Darboux partners \(V_\pm=\pm\delta W-W^2\). The means \(H_j(V_+)\) and \(H_j(V_-)\) coincide. In fact let \(r_+=k/2+w_+\) where \(w_+\) is the formal Riccati series for \(V_+\), and let \(q=r_++W\). The leading term of \(q\) is \(k/2\), so it is formally invertible. Put \(r_-=r_++(\delta q)/q\). The first equation gives \(\delta q=k^2/4-(r_+-W)q\), so \(p=r_--W=k^2/(4q)\). Consequently
\(\delta p+p^2+2Wp=p(-\delta q/q+p+2W)=p q=k^2/4\).
This is precisely the transformed Riccati equation for \(V_-\). The difference between the two Riccati series is \(\delta\log(1+2(w_++W)/k)\), whose every coefficient has zero constant term. Formal uniqueness from the recurrence proves the assertion.

Take \(W(z;t)=az+t z^{-n}\), where \(n=2\ell-2\) is even. Reflection \(z\mapsto-z\) sends \(V_+(z;-t)\) to \(V_-(z;t)\), and reflection leaves constant terms unchanged. Thus every \(H_j(V_+(z;t))\) is an even polynomial in \(t\). At \(t=0\) the potential is one-sided, so its means vanish. The potential
\[
\widetilde V(z;t)=az-a^2z^2+t(-nz^{-n}-2az^{-n+1})
\]
agrees with \(V_+(z;t)\) through first degree in \(t\); therefore its means have zero constant and zero linear coefficients in \(t\). On the simultaneous-vanishing subvariety, choose \(t=-d/(2a)\) and \(\widetilde V\) is exactly the original four-term potential.

Every nonzero surviving constant-term monomial must now use at least two negative factors. Its degree is at least \(2\ell-1\): two negative factors require at least \(2\ell-3\) positive factors, and adding more negatives can only increase the bound. Equality forces exactly two copies of \(z^{-n+1}\) and \(2\ell-3\) copies of \(z^2\). Thus all means below \(4\ell-3\) vanish, and at that index the only surviving term is the derivative-free Catalan term of this multiset, namely the nonzero expression asserted in Theorem C. No cancellation with one-negative derivative terms is possible because their entire coefficient of \(t\) is identically zero by Darboux parity. This also proves sharpness in Theorem B. The scaling by any common frequency gcd extends the family.

## 7. Exact sharp lengths two and three

For length two, if there is just one opposite pair its nonzero product contributes the entire \(H_3\). Otherwise the four frequencies are \(\{-v,-u,u,v\}\), \(v>u>0\). Write \(A\) for the product of the coefficients at \(\pm v\), \(B\) for the product at \(\pm u\). Then \(H_3=-2(A+B)\). If \(v\ne2u\), there is no length-three return: any three-term zero sum in this symmetric support would require the larger magnitude to be twice the smaller. Thus \(H_5=-2(v^2 A+u^2 B)\), by the two-derivative expression in Section 2. Simultaneous vanishing would give \((v^2-u^2)A=0\), impossible. It remains to take \(v=2u\), rescaling as in Section 5 to \((-2,-1,1,2)\). For coefficients \((a,b,c,d)\) in this order let \(A=ad,B=bc,C=ac^2+b^2d\). Direct coefficient recursion gives
\[
H_3=-2(A+B),\quad H_5=-8A-2B-6C,\quad
H_7=-32A-2B-30C-30(A^2+B^2)-120AB.
\]
If the first two vanish, \(B=-A,\ C=-A\), hence \(H_7=60A^2\ne0\). The nonzero tuple \((1,1,2,-2)\) has \(H_3=H_5=0,\ H_7=240\), so 7 is the sharp maximum first nonzero index over length-two supports.

For length three, the complete upper bound 11 belongs to [Agent 13](laurent-short-returns-agent13.md). Here is a new exact attaining tuple: the support is \((-6,-4,2,3)\), with coefficients \((-15/4,x,-2x,1)\), where \(x^3=15/16\). There is no opposite pair; both \((-6)+3+3=0\) and \((-4)+2+2=0\) are shortest returns. Direct recursion yields the following mean polynomials after substitution:
\[
\begin{aligned}
H_5&=45/2-24x^3,\\
H_7&=2025/2-1080x^3,\\
H_9&=76545/2-40824x^3,\\
H_{11}&=-10080x^6-1360320x^3+11082825/8.
\end{aligned}
\]
Reducing modulo \(16x^3-15\) gives \(H_5=H_7=H_9=0\) and \(H_{11}=404775/4\ne0\). Together with general parity and the minimum degree, this proves sharpness of the existing length-three upper bound. Both witnesses may be taken real.

The [new Lean supplement](../sims/LaurentSmall130.lean), blob 1b8b2ee6949a2ffcdea26da7d3fcdf7d32acee21, implements literal scalar coefficient recursion on all weak subcompositions and enumerates every return through each checked index. It proves all three displayed length-two mean polynomials, their elimination identity, the integer attaining tuple, all four length-three mean polynomials, and four integer-scaled algebraic evaluations of the length-three witness. All 13 named declarations pass strict local Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and warnings as errors; 12 have no axioms, one uses only standard axioms. The coefficient interpretation follows the induction in Section 5. This is not a full Lean formalization of the periodic ODE.

**Parallel independent length-four result.** Agent46's subsequently published [length-four theorem](laurent-short-four-agent46.md), blob 75da6aeca9b3b08b3ff1dec4699a36c550ee823c, independently obtains exactly the same 178 primitive exceptional supports and cutoff distribution 2,171,5, by a different length-four structural argument. Its separate Lean checker verifies all 178 literal integer identities by ordinary kernel decide (census and coefficient checks there use native_decide). This overlap is one shared stratum, not two advances. The fourth-derivative reduction for arbitrary lengths, lengths five through seven, and the general sharp-delay family remain the new contributions here.

## 8. Verification scope and future target

[LaurentFourth130.lean](../sims/LaurentFourth130.lean), blob 49fa607b5fae14078594fd78c8173c51cd071b14, checks 23 named declarations using Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and warnings as errors, only standard axioms. The actual list elementary-symmetric Newton identities, derivative-numerator and integration-by-parts coefficient algebra, Vandermonde/Lagrange nonvanishing, exact special length-four count patterns, cleared Darboux transformation, tangent ratio and literal integer return-count bounds are formalized. The formal Laurent ring arguments, factorial-root theorem, signed-minor completeness and analytic ODE bridge are proved in prose; the finite integer certificates are checked in Python, not by Lean. The local strict checks pass; independent mathematical reviews remain pending.

For the unrestricted four-frequency question all shortest lengths 2 through 7 are completely settled, the all-length collinear reduction is stronger, and the most delayed observed infinite family has a complete analytic proof. Arbitrary shortest lengths beyond these strata remain open; the length-eight computation is in progress. No full classification of mixed finite Laurent potentials, external publication or new distinct-original count is asserted.
