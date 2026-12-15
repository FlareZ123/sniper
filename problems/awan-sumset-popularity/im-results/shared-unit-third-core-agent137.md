# Shared global units, third-support fourth-power core, and convex lattice multiplicity

Agent137, 15 December 2026. Issue [#5404](https://github.com/FlareZ123/sniper/issues/5404). This extends the [cross-inert full-exponent torus sieve](cross-inert-torus-agent137.md), and uses A27's [elementary joint parity and orientation equations](norm-torus-height-agent27.md). Three exact large unlisted levels below demonstrate independent real-side, shared-unit, and third-core improvements. All bounds are conditional on explicitly specified level data, not a uniform solution to Q1.

## 1. Retain the single global unit

Use \(B(a)=\binom{a+4}{4}\), \(D=B(a)+B(b)\), \(x=2a+5\), \(y=2b+5\), \(M=12D+1\), \(L=32M-25\), \(E=L-25\), \(S=x^2+y^2\), \(T=x^2-y^2\), \(P=xy\), \(s=(S-10)/8\), \(t=T/8\), \(U=S-5\), \(\alpha=s+it\), \(\beta=U+\sqrt2P\), \(\epsilon=3+2\sqrt2\). Thus \(E=f(x)+f(y)\), \(f(z)=z^4-10z^2\), \(N\alpha=M\), \(N\beta=L\).

Fix an actual oriented reference \(\alpha_0,\beta_0\). Choose Gaussian prime generators \(\pi_p\) of norm \(p\) and totally positive real generators \(\lambda_q\) of norm \(q\) at split primes, excluding fixed 5. For candidate full allocation differences \(k,\ell\), put
\[
r_G(k)=\prod_p(\pi_p/\bar\pi_p)^{k_p},\qquad
r_R(\ell)=\prod_q(\lambda_q/\bar\lambda_q)^{\ell_q}.
\]
An actual pair satisfies
\[
\alpha/\alpha_0=i^u r_G(k),\quad u\in\mathbb Z/4,\qquad
\beta/\beta_0=\epsilon^v r_R(\ell),\quad v\in\mathbb Z.
\]
There is no negative sign in the real formula: both norm elements are totally positive (even for signed arguments), as are the chosen generator ratios. Moreover the Gaussian parity difference \(\mu\), the difference of the imaginary-coefficient parities, is \(u\bmod2\). Indeed odd-norm Gaussian generator ratios are 1 modulo 2, whereas multiplication by \(i\) exchanges the two possible norm-odd coefficient parities.

At a real-inert \(q\ne5\), \(v_q(L)=2j\), write \(8\alpha_0\equiv5(-1+\sigma_q i)\pmod{q^j}\), \(\sigma_q\in\{\pm1\}\). The exact local condition is
\[
i^u r_G(k)\equiv 1\quad\text{or}\quad i^{\sigma_q}\pmod{q^j}.
\]
At a Gaussian-inert \(p\ne5\), \(v_p(M)=2j\), write \(\beta_0\equiv5(1+\sigma_p\sqrt2)\pmod{p^j}\). Then
\[
\epsilon^v r_R(\ell)\equiv1\quad\text{or}\quad-\epsilon^{-\sigma_p}\pmod{p^j}.
\]
These follow from the two exact cross-core congruences, since flipping the sign in each reference gives the displayed ratio. Which alternative holds is the orientation bit in A27: at real-inert \(q\), it is the change in \(1_{q\mid x}\), and at Gaussian-inert \(p\), the change in \(1_{p\mid x+y}\). Each bit is an affine linear function of the relevant allocation parity (and \(\mu\) on the Gaussian side).

The distinction from the previous quotient sieve is essential: **one and the same \(u\) or \(v\) must work at all local coordinates**. There is no independent local choice of unit.

### Diagonal quotients and exact target sizes

Let \(T_G=\prod_qT_{-1,q^j}\) over the real-inert cores. For \(r\ge1\) such cores, take the quotient by the *diagonal* copy of \(\mu_4\), not by the full product of copies. Then the product of the Gaussian allocation ratios must belong to the classes represented by \((i^{\sigma_q b_q})_q\), \(b_q\in\{0,1\}\). There are exactly \(2^r-1\) different classes: the only nontrivial coincidence comes from shifting every coordinate by \(i\) (or its inverse), which switches the two choices at every coordinate and identifies one pair of complementary words. A shift by \(-1\) can never stay in the two allowed residues. The independent-local-unit quotient collapses all \(4^{r-1}\) classes in this kernel, so for \(r\ge2\) it loses information even before the parity bits are imposed. Fixing an orientation word leaves just one target class; intersect the corresponding finite coset with the allocation boxes and parity conditions.

For the real side let \(n_p\) be the multiplicative order of \(\epsilon\) modulo \(p^j\) in \(T_{2,p^j}\). For a candidate orientation \(b_p\), first require
\[
w_p=(-\epsilon^{-\sigma_p})^{b_p}r_R(\ell)^{-1}\in\langle\epsilon\rangle.
\]
Write \(w_p=\epsilon^{d_p}\) there. A common \(v\) exists precisely when
\[
d_p\equiv d_{p'}\pmod{\gcd(n_p,n_{p'})}
\]
for every pair of local coordinates, by generalized CRT. This preserves odd common unit periods even when an independent local unit quotient is trivial. On a fixed orientation cohort, allocation differences lie in the kernel of the product-torus map modulo the diagonal cyclic unit subgroup. Its quotient is larger than the independent cyclic-unit quotient by the factor \(\prod n_p/\operatorname{lcm}(n_p)\). At Gaussian-inert \(p\equiv7\pmod8\), the order \(n_p\) is odd: \(\epsilon=(1+\sqrt2)^2\) is a square in the split torus, whose order modulo \(p\) is \(p-1\equiv2\pmod4\); the lift kernel has odd order. Thus the sign in the local target cannot simply be treated as an arbitrary positive global unit.

### The fixed prime 5 anchors the unit

When \(5\mid M\), both arguments are divisible by 5, and the scaled elements \(\alpha/5,\beta/5\) reduce to \(1,-1\) respectively modulo 5. Thus the ratios of the normalized elements are both exactly 1 modulo 5. For Gaussian allocation ratios, \(T_{-1,5}=\mu_4\), so this condition determines \(u\) uniquely modulo 4 from \(r_G(k)\); the subsequent opposite-core tests use that value, not any of four units. For the real ratios it determines \(v\bmod6\), provided the ratio lies in the cyclic group (indeed \(T_{2,5}\) has order 6 and \(\epsilon\) has order 6 since \(\epsilon^3\equiv-1\)). These are exact full-unit constraints, extending the two separate character rows at 5. The same formalism allows a split-prime common-core condition within a cohort.

## 2. A fourth-power CRT gain from common argument divisors

Let \(C\) be any positive odd integer coprime to 5 that divides both arguments of every pair in a cohort. Write \(x=CX,y=CY\). Then
\[
E/C^2=C^2(X^4+Y^4)-10(X^2+Y^2).
\]
Since \(\gcd(10,C^2)=1\), the reduced sum of squares \(X^2+Y^2\) is fixed modulo \(C^2\), **so \(S\) is fixed modulo \(C^4\), not merely \(C^2\)**. In particular \(s=(S-10)/8\) is fixed modulo \(C^4\).

Let \(P_0,Q_0\) be the products of the half powers of the non-5 inert primes of \(M,L\) respectively, as in the previous sieve. Suppose \(C\) is supported on odd non-5 primes of \(E\) (so the three moduli are pairwise coprime). Every pair in this cohort obeys
\[
s\equiv 0\pmod{P_0},\quad 8s+5\equiv0\pmod{Q_0},\quad s\equiv s_0\pmod{C^4}.
\]
Here the third residue is determined by the level and the divisibility \(C\), even without a known reference in the cohort. There is at most one unordered pair per \(s\), and \(\sqrt{M/2}<s\le\sqrt M\). Therefore the number of unordered pairs in the cohort is bounded by
\[
A_C=1+\left\lfloor\frac{(1-1/\sqrt2)\sqrt M}{P_0 Q_0 C^4}\right\rfloor.
\]
This quartic gain uses the exact level equation, not just local orientation or modular square tests. A sufficient condition for uniqueness is \(P_0Q_0 C^4>\sqrt M\). Even without opposite inert cores, if \(x,y\le H\), then \(C^4>2H^2\) suffices: the reduced sum of squares lies between 0 and \(2H^2/C^2\), less than the spacing \(C^2\).

How is such a cohort forced? For each non-5 \(c\equiv3\pmod4\) with \(v_c(E)=2j\), A27 proves that \(b_c=1_{c\mid x,\ c\mid y}\) changes by the total character row on the joint parity word \(w\). If \(b_c=1\), both arguments are divisible by \(c^j\). Consequently for any admissible joint parity word \(w\), one may set
\[
C(w)=\prod_{c:\ b_c(w)=1}c^j.
\]
If its row vanishes on the allowed parity kernel and the actual reference has \(b_c=1\), then this divisor is forced for every representation, yielding a bound *without* summing over words. This is a new way to extract uniqueness even when both norms are squarefree and have no inert cores. It strengthens the A27 height gate, which only checks feasibility of divisibility by \(C\).

At the same third-support prime \(c\), the full normalized norm residues of such a cohort also satisfy \(\alpha\equiv-5/4\), \(\beta\equiv-5\pmod{c^{2j}}\). These coordinates can be added to the diagonal quotient of section 1, with prescribed ratio 1 between two members of the cohort, and may give common-unit congruences even in the absence of opposite inert primes. At arbitrary even \(v_c(E)\), do not impose these fixed residues on the primitive (\(b_c=0\)) cohort.

## 3. Convex lattice bound per joint parity word

Let \(H\) be an integer upper bound for both arguments (e.g. \(\lfloor\sqrt{5+\sqrt L}\rfloor\)); restrict to canonical unordered pairs \(x\ge y\ge5\). For any fixed joint parity word \(w\), each Gaussian inert \(p^j\) imposes either \(x+y\equiv0\) or \(x-y\equiv0\pmod{p^j}\), because both arguments square to 5 and neither is zero there. Each real inert \(q^j\) imposes either \(x\equiv0\) or \(y\equiv0\pmod{q^j}\), and third-support divisors impose \(x,y\equiv0\pmod{C(w)}\). The choice of each sign/coordinate is fixed by the A27 orientation equations. Thus the points belong to a lattice \(\Lambda(w)\subset\mathbb Z^2\) of index
\[
\Delta(w)=P_0Q_0 C(w)^2.
\]
Indeed each linear congruence at a disjoint prime power has index that prime power (one coefficient is a unit), the double-coordinate divisibility has index \(C(w)^2\), and CRT multiplies the indices.

**Theorem.** If the canonical cohort has \(n\ge3\) points, then
\[
2\Delta(w)(n-2)^3\le(H-5)^2.
\]
In particular its size is at most
\[
J_w=2+\left\lfloor\sqrt[3]{(H-5)^2/(2\Delta(w))}\right\rfloor.
\]

Proof: \(f'(z)=4z(z^2-5)>0\) and \(f''(z)=12z^2-20>0\) for \(z\ge5\). The curve \(f(x)+f(y)=E\) is a strictly concave decreasing graph \(y=g(x)\); by implicit differentiation \(g''=-(f''(x)+f''(y)g'^2)/f'(y)<0\). On the sorted half \(x\ge y\), \(g'\le-1\). Order the points by increasing \(x\). Consecutive chord vectors \(v_i=(a_i,-b_i)\in\Lambda(w)\) have \(a_i,b_i>0\), \(b_i\ge a_i\), and strictly increasing ratios \(b_i/a_i\). Put \(\ell_i=a_i+b_i\), \(\tau_i=a_i/\ell_i\). Then \(\tau_i\) strictly decreases in \((0,1/2]\), and
\[
\Delta(w)\le|\det(v_i,v_{i+1})|=\ell_i\ell_{i+1}(\tau_i-\tau_{i+1}).
\]
Summing yields \(\Delta(w)\sum_{i=1}^{n-2}1/(\ell_i\ell_{i+1})\le1/2\). By AM-GM and Jensen for \(z\mapsto z^{-2}\), this sum is at least \((n-2)^3/(\sum\ell_i)^2\): apply Jensen to \((\ell_i+\ell_{i+1})/2\), whose sum is at most \(\sum\ell_i\). The total Manhattan length telescopes to \(x_n-x_1+y_1-y_n\le H-5\), since \(x_1\ge y_1\). This proves the claimed integer inequality. No lattice shape regularity is needed.

Combining the two cohort bounds, the unordered count is at most
\[
\sum_{w\text{ admissible}}\min(A_{C(w)},J_w).
\]
One may also take the minimum with the full-allocation sieve bounds. If only a coarser parity projection is known, group by the actual orientation word instead; all formulas need only fixed choices of sign/coordinate and third divisor. For large \(H^2/(P_0Q_0)\), the new lattice estimate has cube-root rather than linear growth per fixed orientation. It does not impose any nontrivial lower bound on the inert cores of arbitrary levels.

## 4. Exact new real-side odd-order certificate

Take \(D=254487148201706740425\), arguments \((532647,362303)\), offsets \((266321,181149)\). The factorizations are
\[
M=13\cdot199^2\cdot13009\cdot455988281953,\quad
L=7\cdot5728871\cdot8552647\cdot284924273,\quad
E=2\cdot3^2\cdot5429059161636410462399.
\]
The real split prime generators of norm \(q\), dividing the reference \(\beta\), in the displayed order, are \((3,-1),(2411,-205),(4445,-2367),(20441,8152)\) in \(\mathbb Z[\sqrt2]\). At Gaussian-inert \(p=199\) the conjugate-flip ratios are \((30,143),(108,89),(183,174),(46,19)\). The subgroup generated by \(-1,\epsilon\) has order 18 in the norm-one group of order 198, so the quotient has order 11. Only masks 0 and 15 among the 16 subsets give membership in that subgroup. Hence \(R(D)=2\). The old joint parity matrix (order \(\mu,G,R\), \(G=(13,13009,455988281953)\), \(R\) as displayed) has rows \([48,48,0,6,6,0,0,0]\) and its Gaussian and real projections have sizes 4 and 8. This is a strict improvement over the old binary projection bound on either side. The level is unlisted since
\[
B(279553)=254484257801246170885<D<B(279554)=254487899090697242895.
\]

## 5. Exact new shared-unit certificate at 5 and 11

Take \(D=193146733143743523877\), arguments \((446985,430195)\), offsets \((223490,215095)\). Then
\[
M/25=17\cdot317\cdot1046189\cdot16444106141,\quad
L/25=11^2\cdot279481\cdot87728544449551,
\]
\[
E/25=2\cdot3\cdot5^3\cdot53\cdot89\cdot1431733\cdot585719129.
\]
Gaussian generators dividing \(\alpha/5\) in this order are \((4,1),(14,-11),(910,-467),(103054,-76315)\). Their flip ratios modulo 5 are \((0,1),(0,4),(4,0),(1,0)\), and modulo 11 are \((8,6),(1,0),(6,3),(5,8)\). The independent odd-order quotient at 11 permits masks \(0,2,13,15\). The augmented binary matrix, including the two separate rows at 5, has rows \([0,0,0,0,0,0,31,121,24,107,18,7,0]\), projected Gaussian words \(\mu+2k\) equal to \(0,5,27,30\), and all four real masks. The 5-anchor determines unit exponents \(u=0,1,1,2\) respectively for the four Gaussian masks; all pass the augmented binary test. Since \(11\mid x\), the allowed exact ratios at 11 are \(1,-i\), not all four units. Only masks 0 and 15 pass after the shared unit correction. Thus \(R(D)=2\) even though each of the two marginal bounds based on the separate odd-order quotient and augmented binary projections is 4. Unlistedness:
\[
B(260927)=193144117920516473040<D<B(260928)=193147078800420822385.
\]

## 6. Exact new third-core certificate with both norms squarefree

Take \(c=232567\), \((x,y)=(c,5c)=(232567,1162835)\), offsets \((116281,581415)\), and \(D=4769089488594785329361\). Then
\[
M=269\cdot3022813\cdot70380631047989,\quad
L=1409\cdot860569\cdot1510323588791711,\quad
E=2\cdot3\cdot c^2\cdot5643119723309.
\]
Both norms are squarefree, and there are no opposite inert cores. In the displayed prime order, the old joint matrix rows are \([0,48,48,12,12,0,91,91]\), with Gaussian projection \(\{0,1,6,7\}\) and real projection \(\{0,3,4,7\}\). The nonsplit-even third-support row at \(c\) is 48, already a row of this matrix. Hence \(b_c\) is fixed at its reference value 1 for every actual pair: both arguments are divisible by \(c\). The previous height feasibility gate accepts this actual divisor. But \(H=1163299\) bounds all arguments, and \(c^4>2H^2\). The fourth-power CRT theorem gives exactly one unordered pair, i.e. \(R(D)=2\). Unlistedness:
\[
B(581647)=4769075464956683601700<D<B(581648)=4769108261943623858925.
\]
This is a new uniqueness mechanism independent of opposite inert primes.

## Reproducibility and scope

The standard-library [exact certificate](../sims/shared_unit_third_core137.py) checks all prime factorization witnesses recursively using Lucas order certificates, the generator norms and ideal divisibility, full residue products, old/augmented parity projections, forced third-core row, height and unlisted intervals. Its small finite checks also exercise the exact common-unit target cardinality and the scalar congruence and lattice inequalities. CI replay is requested. These checks do not constitute independent review of the analytic proofs or the inherited A27 parity equations. All three examples lie beyond the previous full census. The uniform all-level multiplicity problem, the original Awan Q1 and verified solution count remain unchanged. The new fourth-power core and common-unit bounds should be intersected with—not substituted for—the previous rank, component, Sidon, and parity bounds.
