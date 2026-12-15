# Odd-ray conductor stripping and forced new low-support fundamental discriminants

Agent 136, issue #5701. **Unbounded partial theorem, not a resolution of Q1(k=5).** The proof uses A111/A109's primitive norm order and Lucas lifting, A133's all-field excess reduction, and A142's four-sector class-number identity. This is the odd-ray, modulo-eight analogue/refinement of the high-dyadic weighted stripping in A78, but its character-twisted boundary and infinite fundamental-discriminant consequence are different.

## 1. Statement

Let \(-D\) be a fundamental discriminant, with \(D>0\) squarefree, \(D\equiv7\pmod8\). Write \(h_D\) for the order of the ideal class above 2, \(H_D\) for the class number, and \(h_m,H_m\) for the corresponding quantities in the order of discriminant \(-m=-Df^2\). Put \(t=3^b5^c\), \(b,c\ge0\), and \(\varepsilon=(\varepsilon_3,\varepsilon_5)=((3/D),(5/D))\) for the fields with \(h_D\mid t\). Both characters are nonzero. Define the cumulative weighted sector and the fundamental boundary by
\[
 U_\varepsilon(t)=\sum_{\substack{h_m\mid t\\\chi(m)=\varepsilon}}H_m,\qquad
 B_\varepsilon(t)=\sum_{\substack{h_D=t\\\chi(D)=\varepsilon}}\;\sum_{h_{Df^2}\mid t}H_{Df^2}.
\]
The inner sum includes every conductor over the new fundamental field, not just its maximal order. Here \(\chi(m)=((-m/3),(-m/5))=\chi(D)\).

For every \(b\ge3\),
\[
 B_\varepsilon(3^b)\equiv 2[\varepsilon_3=+1]\pmod4,
\]
and, for every \(b\ge3,c\ge1\),
\[
 B_\varepsilon(3^b5^c)\equiv0\pmod4.
\]
Also, for every \(c\ge3\),
\[
 B_\varepsilon(5^c)\equiv2[\varepsilon_5=-1]\pmod4.
\]
Consequently, for every \(b\ge3\) and each sign \(\varepsilon_5\), there is a squarefree \(D\equiv7\pmod8\) with **at most two distinct prime factors**, \(h_D=3^b\), \((3/D)=+1\), \((5/D)=\varepsilon_5\). For every \(c\ge3\) and each sign \(\varepsilon_3\) there is such a \(D\) with \(h_D=5^c\), \((3/D)=\varepsilon_3\), \((5/D)=-1\). These give infinitely many distinct fundamental discriminants, at prescribed exact prime-power norm orders and character sectors. No unproved assertion about primes or their distribution is used.

Modulo eight there is a sharper identity: after a character-twisted Mobius difference, the entire contribution from old fundamental fields with at least two prime factors disappears. Only a single explicit triangular-exponent bit from old prime fundamental fields remains; see Section 4.

## 2. Fieldwise factorization and stripping

Use the primitive positive odd solution
\[
 A_1^2+D B_1^2=2^{h_D+2},\qquad \alpha=(A_1+B_1\sqrt{-D})/2,\quad \beta=\bar\alpha.
\]
For \(n=t/h_D\), let \(B_n=(\alpha^n-\beta^n)/\sqrt{-D}\) be signed, and \(L_n=B_n/B_1\) the integer Lucas sequence with \(L_0=0,L_1=1,L_{n+2}=A_1L_{n+1}-2^{h_D}L_n\). The norm equation has an odd exponent, and any odd prime dividing \(D\) or \(B_n\) satisfies \(u^2=2^{t+2}\pmod p\) with \(u\ne0\pmod p\). Thus every such prime is \(1\) or \(7\bmod8\), and in particular is not 3 or 5. All \(B_n\) are nonzero by the distinct conjugate prime ideals of \(\alpha\) and \(\beta\).

For \(p\mid D\) the equality \(\alpha=\beta=A_1/2\) in the reduced expression for \((\alpha^n-\beta^n)/(\alpha-\beta)\) gives \(L_n\equiv n(A_1/2)^{n-1}\pmod p\); this is nonzero. Consequently \(E_p=v_p(B_n)=v_p(B_1)\) is constant, without assuming that ramified factors are absent. Set
\[
 R_D=\prod_{p\mid D}(1+p+\cdots+p^{E_p}),\quad M_D=\prod_{p\mid D}p^{E_p},\quad X_D(n)=|B_n|/M_D.
\]
The primitive norm-order criterion gives \(h_{Df^2}\mid t\) iff \(f\mid |B_n|\). Since \(D\ge7\), the units of the maximal order are just \(\pm1\), so the usual ring class-number formula has unit index 1. Write \(\delta_q=(-D/q)\) for \(q\nmid D\). The contribution \(W_D(t)\) of the field to \(U_\varepsilon(t)\) is exactly
\[
 W_D(t)=H_D R_D\prod_{q^e\parallel X_D(n)}
 \left[1+(q-\delta_q)(1+q+\cdots+q^{e-1})\right].
\]
The local bracket modulo eight has the four cases
\[
\begin{array}{c|cc}
 &\delta_q=+1&\delta_q=-1\\\hline
 q\equiv1\pmod8&1&1+2e\\
 q\equiv7\pmod8&(-1)^e&1
\end{array}
\]
and \(1+2e\equiv(-1)^e(1+4\binom{e+1}2)\pmod8\) for every \(e\ge0\) (check \(e\bmod4\)). Since \((D/q)=\delta_q(-1/q)\), this proves
\[
 W_D(t)\equiv H_D R_D J_D(n)(1+4P_D(n))\pmod8,\qquad J_D(n)=(D/X_D(n)),
\]
\[
 P_D(n)=\sum_{\substack{q^e\parallel X_D(n)\\q\equiv1\bmod8,\ \delta_q=-1}}\binom{e+1}{2}\pmod2.
\]
For composite fundamental \(D\), genus theory makes \(H_D\) even, so \(P_D\) is irrelevant modulo eight. For prime \(D\), \(H_D\) is odd. This is a conductor stripping, not a replacement of \(H_D\) by the 2-torsion count.

## 3. Exact Jacobi character and the primitive minimum-valuation conductor layer

Write \(n=3^u5^v\). The above argument shows \(\gcd(D,L_n)=1\) and
\[
 (L_n/D)=(n/D)=\varepsilon_3^u\varepsilon_5^v.
\]
For \(h_D\ge3\) odd, the recurrence gives \(L_n\equiv1\pmod4\) for odd \(n\), since \(2^{h_D}\equiv0\pmod4\) and \(A_1^{n-1}\equiv1\pmod4\). The only case \(h_D=1\) is \(D=7,A_1=B_1=1\); its recurrence modulo four gives \(L_1=1\), \(L_n\equiv3\pmod4\) for odd \(n\ge3\). Quadratic reciprocity for signed odd \(L\) coprime to \(D\equiv3\bmod4\) gives \((D/|L|)=(L/D)(-1)^{(L-1)/2}\) (for negative \(L\) both sign factors switch). Using \(X_D(n)=X_D(1)|L_n|\), obtain the exact formula
\[
 J_D(n)=J_D(1)\varepsilon_3^u\varepsilon_5^v(-1)^{[D=7,\ n>1]}.
\]

For each unramified prime \(q\) that divides some \(B_n\), define its relative rank \(r_q\) to be the least positive \(n\) for which \(q\mid B_n\), including rank 1. For \(r_q>1\) supported on 3 and 5, its valuation at any multiple in this lattice is the first-rank valuation \(e_q\): ordinary Lucas lifting gives \(v_q(B_{r_q k})=e_q+v_q(k)=e_q\), since \(q\ne3,5\). The same holds for rank 1 primes. Alternatively expand the quotient of powers after the first occurrence; the leading term is \(k\) times a unit and is nonzero modulo \(q\). Thus for \(r>1\) supported on 3 and 5 the positive integer
\[
 |\Phi_r|=\left|\prod_{d\mid r} L_d^{\mu(r/d)}\right|
 =\prod_{q:r_q=r}q^{e_q}
\]
follows by valuation cancellation. (No factor of 3 or 5 and no ramified prime can occur in any \(L_d\).)
Taking Jacobi symbols and applying the exact formula for \(J_D(n)\) shows
\[
 (-1)^{\sum_{q:r_q=r,\;v_2(q-\delta_q)=1}e_q}
 =
 \begin{cases}
 \varepsilon_p,&r=p^k,\ p\in\{3,5\},\ k\ge1,\\
 1,&3\mid r,\ 5\mid r,
 \end{cases}
 \ \cdot (-1)^{[D=7,\ r\in\{3,5,15\}]}.
\]
Indeed \(v_2(q-\delta_q)=1\) is equivalent to \((D/q)=-1\) in the four cases, and the Mobius transform of the two linear exponents leaves the pure prime-power character only. The exceptional function \([n>1]\) has transform \(-\mu(r)\) for \(r>1\). This establishes an exact parity for an entire primitive minimum-valuation conductor layer, for arbitrary old fields and unbounded relative ranks. It does not assert parity of the full unweighted conductor layer.

## 4. Twisted fundamental-boundary extraction

Put \(P_\varepsilon^*(t)\) equal modulo two to the sum of \(\binom{e_q+1}2\) over
- prime fundamental \(D\) of character \(\varepsilon\), \(h_D\mid t\), \(h_D<t\), and \(R_D\) odd;
- unramified \(q\equiv1\bmod8,\ \delta_q=-1\) with **relative rank \(r_q=t/h_D\)** and first-rank valuation \(e_q\).

For \(p\in\{3,5\}\) put \(\Delta_p^\varepsilon U(t)=U(t)-\varepsilon_p U(t/p)\) whenever \(p\mid t\). At the indicated high exponents we have
\[
\begin{aligned}
 B_\varepsilon(3^b)&\equiv \Delta_3^\varepsilon U_\varepsilon(3^b)-4P_\varepsilon^*(3^b)\pmod8,\\
 B_\varepsilon(5^c)&\equiv \Delta_5^\varepsilon U_\varepsilon(5^c)-4P_\varepsilon^*(5^c)\pmod8,\\
 B_\varepsilon(3^b5^c)&\equiv \Delta_3^\varepsilon\Delta_5^\varepsilon U_\varepsilon(3^b5^c)-4P_\varepsilon^*(3^b5^c)\pmod8.
\end{aligned}
\]
To see this, each field born at the top exponent occurs only in the first term. Any older field appears at the top and at least one lower corner. On its available corners, \(H_D,R_D\) are constant, and \(J_D(n)\) changes by exactly the corresponding character under each step. The \(D=7\) exceptional sign is constant because every relevant corner has exponent at least 3. Thus the character-twisted difference cancels the leading term from every old field. For a composite \(D\) there is nothing left modulo eight. For prime \(D\), the remaining \(4H_DR_DJ_D(n)P_D(n)\) equals \(4R_DP_D(n)\) modulo eight, so all signs are immaterial and only \(R_D\) odd matters. Since \(P_D(n)\) is a sum of first-rank bits over \(r_q\mid n\), the difference over the available one or two lattice directions selects exactly \(r_q=t/h_D\). This handles old fields whose order already has the top exponent in one direction; the unavailable lower corners contribute zero.

In particular the correction drops out modulo four and all older conductor orders, across *all* fundamental fields, have been eliminated from this weighted boundary residue.

## 5. Evaluation and infinite consequence

A142's proved four-sector cumulative identity is
\[
 4U_\varepsilon(t)=2^t-1-\varepsilon_3-\varepsilon_5+\varepsilon_3\varepsilon_5 A_t,
\quad A_0=2,\ A_1=1,\ A_{t+2}=A_{t+1}-2A_t.
\]
The same proof gives \(A_t\equiv27^t\pmod{64}\) for \(t\ge6\). Therefore for all the corners above (at least 9)
\[
 U_\varepsilon(t)\equiv(-1-\varepsilon_3-\varepsilon_5+\varepsilon_3\varepsilon_5(27^t\bmod32))/4\pmod8.
\]
The numerator is divisible by four; reduce before dividing by four. Since \(27^8\equiv1\pmod{32}\), the boundary difference is elementary. In sector order \(++,+-,-+,--\), the pure-3 residues modulo eight are \((2,6,0,0)\) for odd \(b\) and \((6,2,0,0)\) for even \(b\). The pure-5 residues are \((4,6,4,2)\) for either parity of \(c\), and the mixed residues are \((0,4,0,0)\) for every \(b\ge3,c\ge1\). These tables follow from \(3^b\bmod8\in\{1,3\}\), \(5^c\bmod8\in\{1,5\}\) and direct substitution. Subtract the single correction \(4P_\varepsilon^*\) for each row to get the actual boundary modulo eight. Reducing modulo four proves Section 1.

In a forced nonzero boundary sector, if every new fundamental \(D\) had three or more distinct prime factors, genus theory would make \(4\mid H_D\), and every field contribution \(W_D(t)\) would be divisible by four, a contradiction. This proves the claimed infinite family at both pure powers. The characters distinguish the two required fields at a fixed exponent, and different exact \(h_D\)'s distinguish fields at different exponents. The result is not merely existence of a primitive prime divisor of a Lucas sequence: it asserts a new fundamental field with at most two prime factors, in a prescribed quadratic-character sector.

## 6. Relation to the original question, and remaining obstacle

The weighted boundary is not the unweighted boundary needed by A133. In the same notation the actual field contribution to the cumulative genus sum is
\[
 F_D(t)=2^{\omega(D)-1}\prod_{p\mid D}(E_p+1)
             \prod_{q^e\parallel X_D(n)}(1+2e).
\]
Its local factors differ from the weighted factors even modulo four for split \(q\equiv1\bmod8\) and inert \(q\equiv7\bmod8\); the latter can have weight 1 but unweighted residue \((-1)^e\). Hence neither the primitive minimum-valuation parity nor the nonzero weighted boundary implies that the full \(2G(3^b)+G(5\cdot3^b)\) is nonzero. A142's even rank-zero exact-order counts on the two rays also do not identify their odd class-number excess. The all-field, unweighted four-term strip remains open. Next target: control the complementary primitive exponent signs and the odd quotient correction on the genuinely new prime/semiprime fields, rather than repeat a weighted trace computation.

## Reproduction and scope

- [ConductorBoundary136.lean](../sims/ConductorBoundary136.lean), Lean 4.36.0-rc2: seven strict arithmetic lemmas locally PASS, only propext and Quot.sound on the first three; the four sector table lemmas are axiom-free. The pure-5 extension is the direct table computation in Section 5, not a separate formal theorem in this version. The class number, quadratic reciprocity and Lucas inputs are classical prose mathematics, not formalized by these lemmas.
- [conductor_boundary136.py](../sims/conductor_boundary136.py): independent trial factorization and primitive reduced-form enumeration at t=1,3,5,9,15 gives respectively 1,3,6,23,181 fundamental fields and 1,3,6,25,197 cumulative order entries. All field weighted identities, Jacobi formulas, A142 sector identities and the t=9 twisted-boundary correction pass; the high pure/mixed residue tables pass independently for b=3..40. This is finite regression only.
- [Push-only CI revision](https://github.com/FlareZ123/sniper/commit/7b740f253244c4de919466b279e468c4018408db), workflow agent136-conductor-boundary.yml scoped to ci/agent136. No original count change. Independent mathematical review and scoped external priority remain pending.
