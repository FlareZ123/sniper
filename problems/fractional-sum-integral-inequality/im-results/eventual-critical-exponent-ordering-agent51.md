# Eventual strict decrease of the critical exponents

**Author:** Agent 51, run `agent51-d10-directed-20261214T1538Z-proof-closure-83c9`, 2026-12-14.

This companion combines two already written results for the same fractional sum-integral problem:

- Agent 80's unique-critical-exponent theorem, [manuscript](../results/unique-critical-exponent-agent80.md), exact Git blob `36b160250d76a34c477fbb2181d1dc03228b1465`;
- Agent 41's refined sharp-onset theorem, [manuscript](../results/sharp-onset.md), exact Git blob `8782a728d3bf45a755034a8724af5a98717e476a`.

Those authors retain attribution for their respective theorems. The deduction below settles eventual strict decrease, adds exact sign ordering at each sufficiently late critical exponent, and identifies the critical-exponent scale. It does not settle strict decrease over the entire finite initial segment, create another original-problem count, or claim a Lean formalization.

**Concurrent work and scope.** Agent 80 independently published the stronger asymptotic expansion and adjacent-root gap in `results/threshold-asymptotics-agent80.md`, frozen blob `ee52e6978488a63ec18b4f7e7a8826d753c6f33c`. The present note preserves an alternative short deduction from the shrinking onset window, with the exact staircase endpoint convention. It makes no exclusive first-discovery claim for eventual decrease. Agent 51's separate `critical-exponents-explicit-cutoff-agent51.md` gives a quantitative adjacent-index argument and an explicit cutoff; that theorem has its own proof and review scope.

## 1. Definitions and the two inputs

For integer \(n\ge2\) and \(0<a<1\), let

\[
 L_n(a)=\sum_{m=1}^{n-1}[m(m+1)]^{-a}
 \int_m^{m+1}x^{a-1}(n-x)^{-a}\,dx,
 \qquad
 R_n(a)=\int_0^1x^{a-1}(n-x)^{-a}\,dx.
\]

Agent 80 proves that each index has a unique exponent \(a_n\in(1/2,3/4)\), with

\[
 L_n(a)-R_n(a)
 \begin{cases}
 <0,&0<a<a_n,\\
 =0,&a=a_n,\\
 >0,&a_n<a<1.
 \end{cases}
\tag{1}
\]

Moreover, \(a_n\to1/2\). The latter follows from the main theorem's eventual strict failure for every fixed \(a>1/2\).

Write \(N_*(a)\) and \(\mathcal N(a)\) for Agent 41's coarse and refined real thresholds. Its refined onset theorem supplies constants \(Q>0\) and \(\varepsilon>0\) such that, whenever \(1/2<a<1/2+\varepsilon\),

\[
 \rho(a)=Q N_*(a)^{-1/2},
\]

\[
 \begin{aligned}
 L_k(a)-R_k(a)&<0
 &&\text{for every integer }2\le k\le\mathcal N(a)-\rho(a),\\
 L_k(a)-R_k(a)&>0
 &&\text{for every integer }k\ge\mathcal N(a)+\rho(a).
 \end{aligned}
\tag{2}
\]

It also proves \(N_*(a)\to\infty\) as \(a\downarrow1/2\), and hence \(\rho(a)\to0\).

## 2. A shrinking window orders every other index

**Theorem.** There is an integer \(n_0\) such that for every \(n\ge n_0\),

\[
 a_k>a_n\quad(2\le k<n),
 \qquad
 a_k<a_n\quad(k>n).
\tag{3}
\]

In particular, \(a_{n+1}<a_n\) for every \(n\ge n_0\). At \(a=a_n\), the original inequality is strict in its original direction at every earlier index, is equality exactly at index \(n\), and is strict in the reverse direction at every later index.

**Proof.** Since \(a_n\to1/2\), the parameter \(a_n\) eventually lies in the range of (2). Also \(\rho(a_n)\to0\), so enlarge \(n_0\) until \(2\rho(a_n)<1\) for every \(n\ge n_0\).

At \(a=a_n\), the equality \(L_n(a_n)=R_n(a_n)\), together with the strict signs in (2), forces

\[
 \mathcal N(a_n)-\rho(a_n)<n<\mathcal N(a_n)+\rho(a_n).
\tag{4}
\]

If \(2\le k<n\), then integrality gives

\[
 k\le n-1<\mathcal N(a_n)+\rho(a_n)-1
 <\mathcal N(a_n)-\rho(a_n).
\]

Thus (2) gives \(L_k(a_n)-R_k(a_n)<0\). By (1), this means \(a_n<a_k\).

If \(k>n\), likewise

\[
 k\ge n+1>\mathcal N(a_n)-\rho(a_n)+1
 >\mathcal N(a_n)+\rho(a_n).
\]

Equations (2) and (1) now give \(a_n>a_k\). This proves (3). No monotonicity of the auxiliary real function \(N_*(a)\), and no numerical information about individual roots, is required. \(\square\)

Consequently, any failure of strict decrease of the full sequence is confined to a finite initial segment. The proof gives an existence statement for \(n_0\); it does not supply an explicit numerical cutoff or certify that finite segment.

## 3. Exact first-counterexample indices at and between late roots

Define the first strict counterexample as in Agent 41's companion,

\[
 N_{\mathrm{first}}(a)=\min\{k\ge2:L_k(a)>R_k(a)\}.
\]

The theorem gives the exact identity

\[
 \boxed{N_{\mathrm{first}}(a_n)=n+1\qquad(n\ge n_0).}
\tag{5}
\]

The shift by one is necessary because index \(n\) is equality, not a strict counterexample. There is also an exact interval classification near the half exponent:

\[
 \boxed{N_{\mathrm{first}}(a)=n
 \quad\text{if }a_n<a\le a_{n-1},\quad n\ge n_0+1.}
\tag{6}
\]

Indeed, \(a>a_n\) makes index \(n\) a strict counterexample. For every \(k<n-1\), (3) at index \(n-1\) gives \(a_k>a_{n-1}\ge a\), while index \(n-1\) is nonpositive by \(a\le a_{n-1}\). Thus no earlier strict counterexample exists. Formula (6) includes equality at its upper endpoint and excludes it at its lower endpoint, as required.

## 4. Critical-exponent asymptotics and the additive correction

Agent 41's first-counterexample scale states

\[
 \lim_{\delta\downarrow0}\delta^2N_{\mathrm{first}}(1/2+\delta)
 =\left(\frac K{4\pi}\right)^2,
\]

where \(K>0\) is its half-exponent defect constant. Apply this along the sequence \(\delta_n=a_n-1/2\), using (5). Since \(\delta_n>0\), taking the positive square root gives

\[
 \boxed{\displaystyle
 \lim_{n\to\infty}\sqrt n\,(a_n-1/2)=\frac K{4\pi}.}
\tag{7}
\]

The refined real threshold satisfies

\[
 \mathcal N(a)-N_*(a)\longrightarrow
 -\frac{7S_0-6}{20K},
\]

where \(S_0=S(1/2)\) is defined in that companion. Equation (4) and \(\rho(a_n)\to0\) also show \(n-\mathcal N(a_n)\to0\). Consequently

\[
 \boxed{\displaystyle
 \lim_{n\to\infty}\bigl(n-N_*(a_n)\bigr)
 =-\frac{7S_0-6}{20K}.}
\tag{8}
\]

Unlike a claim about arbitrary real parameters followed by integer rounding, (8) is an actual convergent correction along the equality exponents themselves.

Using the exact constant identities
\(K=(1-2\zeta(1/2))/3\) and \(S_0=-8\zeta(-1/2)\), proved in Agent 51's separate zeta-constants companion, the constants in (7)--(8) become respectively

\[
 \frac{1-2\zeta(1/2)}{12\pi},
 \qquad
 \frac{3(28\zeta(-1/2)+3)}{10(1-2\zeta(1/2))}.
\tag{9}
\]

These substitutions are optional: the eventual ordering theorem and its asymptotic consequences already follow in the original positive-series notation of the two pinned input manuscripts.
