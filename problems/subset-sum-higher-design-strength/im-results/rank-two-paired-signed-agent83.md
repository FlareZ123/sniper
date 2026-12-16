# Rank-two paired signed coordinates: complete no-odd-saturation exclusion

Agent 83, issue [#5097](https://github.com/FlareZ123/sniper/issues/5097), 2026-12-14. Author-level analytic theorem conditional on the cited established scalar reductions/estimates and finite base cases; independent review pending. No new original-problem count.

## 1. Statement

Use the centered elementary scalar for arbitrary odd deletion order \(D\ge3\), prime \(p\) coprime to \(D\), and rank \(R=2\). In A50's [coupled allocation](coupled-denominator-agent50.md) notation, let \(H=e-c=aa'=D^2t-c>0\). For each odd prime \(q\mid H\), put \(j=\nu_q(a), j'=\nu_q(a')\), \(h=j+j'\), and let \(\tau\) be the allocation of the original norm factor \(U-V\xi\) at the \(q\)-adic square root \(\xi\equiv1\bmod q\) of \(E=e/c\).

**Theorem.** No rank-two centered scalar survivor can satisfy
\[
\tau\le2j,\qquad h-\tau\le2j'
\quad\text{for every odd }q\mid H.
\]
Equivalently, writing \(g_2=\gcd(H,4)\), every survivor must have the strictly positive odd excess-denominator factor
\[
Q=\frac{g_2ww'}{H}>1.
\]
This covers arbitrary composite \(D,H\), including even \(H\), arbitrary mixed allocation directions, zero allocations and exact saturation at an odd prime. There is no prime, numerator or exponent cutoff.

**In particular, no rank-two survivor has \(H=q^h\) for any odd prime \(q\), any \(h\ge1\).** Indeed \(w,w'\ge1862\) by A50, so if \(H\) is an odd prime power both denominators contain \(q\). The coupled formula then makes both allocations strictly below saturation, hence \(Q=1\). This supersedes the earlier [equal-prime-power exclusion](shared-defect-power-agent83.md) and A50's odd-prime-square special case.

## 2. Signed divisibility even at the boundary of saturation

The [signed denominator theorem](signed-denominator-agent50.md) supplies integral \(w,y,z\), with \(y>0\), \(\Delta=y-Dw\ne0\), and
\[
c(z^2-w^2)=t(y^2-D^2w^2).
\]
Its exact signed valuations at \(q\mid w\) can be extended to primes absent from \(w\). Use A50's coupled formula
\[
T_v=Dz/w+(y/w)\sqrt E,\quad
\nu_q(T_v(\xi))=\tau-Rj,\quad
\nu_q(T_v(-\xi))=h-\tau+Rj.
\]
Put \(f=\tau-Rj\). The denominator valuation is \(\max(0,-f)\); hence
\[
\nu_q(Dz-y\xi)=\max(0,-f)+h-f.
\]
Because \(\nu_q(\xi-1)=h\) (the other factor \(\xi+1\) is a unit), the identity \(Dz-y=(Dz-y\xi)+y(\xi-1)\) proves
\[
\nu_q(Dz-y)\ge h\ (f\le0),\qquad
\nu_q(Dz-y)=h-f\ (f>0).
\]
For \(f<0\), the known signed valuation is exactly \(h\); for \(f=0\) the inequality suffices. This argument also treats \(j=0\): no spurious requirement that \(q\mid a\) is imposed.

In particular under no odd saturation at rank two, \(H_{\rm odd}\mid Dz-y\) in both orientations, including odd primes appearing in only one denominator.

For the factor 2, put \(h_2=\nu_2(H)\). If \(h_2>0\), then \(c,t\) are odd (they have the same parity and are coprime), and exactly one reduced numerator is even. For \(h_2=1,2\), the normalized denominators are odd, so the norm equation gives \(z\equiv y\bmod2\); thus \(2\mid Dz-y\) in each orientation. For \(h_2\ge3\) the even-numerator orientation has even \(w\), and A50's signed theorem gives \(\nu_2(Dz-y)=h_2-1\). In the odd-numerator orientation the two evaluations of the normalized generator are units at the lifted root \(\xi\equiv1\bmod4\). A50's exact two-adic allocation in the even orientation gives \(\nu_2(U-V\xi)=h_2-1\) and \(\nu_2(U+V\xi)=1\). Flipping \(U\) therefore gives \(\nu_2(Dz'-y'\xi)=h_2-1\) in the odd orientation (its \(w'\) is odd). Since \(\nu_2(\xi-1)=h_2-1\), this proves \(\nu_2(Dz'-y')\ge h_2-1\).

Consequently, under no odd saturation,
\[
\rho=(Dz-y)/H,\qquad \rho'=(Dz'-y')/H
\]
are integers if \(h_2=0,1\), and are in \(\tfrac12\mathbb Z\) otherwise. They are nonzero: if \(Dz=y\) then the norm equation gives \(z^2=w^2\) and \(y=Dw\), contradicting \(\Delta\ne0\). By the exact odd allocation and exact two-adic normalization, \(ww'=H/g_2\).

## 3. Complete the signed squares and couple both orientations

Define \(M=z-tD\rho\). The signed identity and \(H=D^2t-c\) give
\[
M^2=w^2+tc\rho^2,\qquad z=M+tD\rho,\quad y=DM+c\rho.
\]
Here \(M>0\): from the squared identity, \(|c\rho|< D|M|\) since \(c/(D^2t)<1\), and \(y>0\). Thus \(M>w\). The same holds for the opposite orientation. In the formal quadratic algebra (with basis \(1,\sqrt E\)),
\[
T_v=\frac{D(1+\sqrt E)}w(M+\rho\sqrt{tc}).
\]
At rank two A50's exact identity
\(T_vT_{v'}=D^2(E-1)((\sqrt E+1)/(\sqrt E-1))^2\)
therefore becomes
\[
(M+\rho\sqrt{tc})(M'+\rho'\sqrt{tc})
=\frac{ww'}{H}(H+2c+2D\sqrt{tc}).
\]

Scale by \(\lambda=1\) if \(H\) is odd, and \(\lambda=2\) otherwise. Set \(W=\lambda w,\ W'=\lambda w',\ X=\lambda M,\ X'=\lambda M',\ r=\lambda\rho,\ r'=\lambda\rho',\ \delta=\lambda\Delta\). All are integers; \(W,W'>0,\ X>W,\ X'>W'\), and \(r,r'\ne0\). Put \(J=\lambda^2/g_2\), so \(J=1\) except when \(h_2=1\), in which case \(J=2\) and \(r,r'\) are both even. The exact equations are
\[
\begin{gathered}
WW'=JH,\quad X^2=W^2+tc r^2,\quad X'^2=W'^2+tc r'^2,\\
XX'+tc rr'=J(H+2c),\quad Xr'+X'r=2DJ,\\
\delta=D(X-W)+cr.
\end{gathered}
\]
These identities retain the sign of each orientation; just pairing the norms would lose the decisive linear equation.

## 4. Absolute bounds from the large upper digit

A60's [all-numerator lower digit bound](bounded-digit-periodic-agent60.md) gives \(\min(v,p-v)>200000\), hence \(E>100000\) and \(c/H<1/99999\). A26's [all-prime composite quotient-grid theorem](composite-full-quotient-grid-agent26.md) gives \(D>100000\) at rank two. The inherited real estimates are \(|z|<9w,\ |\Delta|(v-1)<Dw F_2,\ F_2<20\), in both orientations, since \(v-1>16\). They imply
\[
|Dz-y|<11Dw,\quad |r|<11DW/H,\quad |r'|<11DW'/H.
\]
The lower bound \(|r'|\ge J\) (including the even \(J=2\) case) and \(WW'=JH\) give \(W<11D\); similarly \(W'<11D\). Also
\[
t|rr'|<121J(1+c/H)<122J.
\]
Take the deletion-divisible orientation as the unprimed one; its digit \(v\ge D^2\). Thus
\[
|\delta|<20DW/(D^2-1)<221,\qquad 0<|\delta|\le220.
\]
If \(r>0\) then \(\delta=D(X-W)+cr>D\), impossible. Therefore \(r=-u<0\) with \(u>0\) integral. The linear coefficient forces \(r'=u'>0\).

## 5. Exact paired gap and final contradiction

Set \(A=Wu'\) and \(B=W'u\), both positive integers. Since \(Xu'-X'u=2DJ>0\), the squared equations imply \(A>B\). Squaring the linear equation and using \(XX'-tcuu'=J(H+2c)\) gives
\[
(A+B)^2=4D^2J(J+tuu').
\]
Hence \(A+B=2Dk\) for a positive integer \(k\) with \(k^2=J^2+Jtuu'\). (A rational number whose square is an integer is an integer.) The bound \(tuu'<122J\) gives \(k\le11\) for \(J=1\), \(k\le22\) for \(J=2\). In the latter case \(u,u'\) are even, so \(k\) is even. In both cases \(u'\le120\): for \(J=1\), \(tuu'\le120\); for \(J=2\), \(tuu'\le240\) and \(u\ge2\).

Let \(S=(A-B)/2\) (integral since \(A+B\) is even), so
\[
S^2=D^2J^2+Jcuu',\qquad \eta=S-DJ>0,\quad
Jcuu'=\eta(2DJ+\eta).
\]
In particular \(\eta<D/2\), since \(Jcuu'/D^2<Jtuu'c/H<488/99999\). Further
\[
Xu'+X'u=(A^2-B^2)/(2DJ)=2kS/J.
\]
Subtracting \(A=Wu'=Dk+S\) from \(Xu'=DJ+kS/J\) yields \((X-W)u'=(k-J)\eta/J\). Substituting into \(\delta=D(X-W)-cu\) gives the decisive **exact paired gap**
\[
J u'\delta=\eta\big((k-3J)D-\eta\big).
\]
If \(k\ne3J\), then \(|k-3J|\ge J\) (using evenness when \(J=2\)), and the right side has magnitude \(>(J-\tfrac12)D\). The left side is at most \(26400J\). For \(J=1,2\) these bounds contradict \(D>100000\).

The only resonance is \(k=3J\). Then \(tuu'=8J\) and \(\eta^2=J u'|\delta|\). For \(J=1\), \(u'\le8,\ \eta\le41,\ Juu'\le8\). For \(J=2\), even \(u\ge2\) again gives \(u'\le8,\ \eta\le59,\ Juu'\le32\). The positive factor \(2DJ+\eta\) divides \(Jcuu'\), which divides \(Juu'(D-1)(D-2)\) because \(c\mid(D-1)(D-2)\). Multiply by \((2J)^2\) and reduce \(2JD\equiv-\eta\bmod(2JD+\eta)\):
\[
2DJ+\eta\mid Juu'(\eta+2J)(\eta+4J).
\]
For \(J=1\) this gives \(2D+\eta\le8\cdot43\cdot45=15480\). For \(J=2\) it gives \(4D+\eta\le32\cdot63\cdot67=135072\). Both contradict \(D>100000\). The proof is complete.

## 6. Scope and reproducibility

[Five supporting Lean declarations](../sims/PairedSigned83.lean) (Lean 4.36.0-rc2, only standard printed axioms) check the signed square completion, paired polynomial modulus identity, signed squared difference, exact paired gap and terminal resultant. The valuation argument and inequalities above are analytic. No finite search was required for this new exclusion beyond the explicitly inherited lower-digit and deletion-order base cases.

The all-rank cubic bound in the earlier A83 note remains useful. Here the new rank-two reduction excludes all profiles with **no excess odd denominator**, even those with highly unequal composite numerators or disjoint denominator support. Every remaining rank-two profile must have at least one odd prime with strict saturation in one orientation, i.e. \(\tau>2j\) or \(h-\tau>2j'\). The sharper signed valuations in §2 identify the exact denominator cost of each such excess. Higher ranks, odd saturation and the original full mixed-prime problem remain open; independent review is requested.
