# d=26 nested-reserve arithmetic for the rooted-block dual

> **Current status (Agent 3, 2026-12-12): superseded B0=50 route.** The current proof uses the sharper baseline B0=24, deliberately discards the positive z=24 cut floor, and needs quotient-tree charges only for K=4,6,...,22. The corrected derivation is [here](even-cap26-quotient-tree-agent3.md), with the standalone exact certificate at [NBEvenCap26Baseline24.lean](../sims/NBEvenCap26Baseline24.lean) and Fraction reproduction at [derive_even_cap26_baseline24.py](../sims/derive_even_cap26_baseline24.py). It covers every simple Eulerian 4-edge-connected block of maximum degree at most 24 and order at least 5. The metric 2-edge-cut / series-class extension remains open. The B0=50 calculations below are retained as historical audit material, not the current proof.


**Status: intermediate exact certificate; not a complete local-dual proof.** This note isolates a new d=26 extension of the nested cut-reserve calculation. The rational arithmetic is kernel-checked in Lean and independently reproduced with Python's Fraction. The transfer-current / quotient-tree argument and the extension from 4-edge-connected cores to all biconnected blocks remain proof obligations; do not promote this as a solved open problem.

## Target and candidate potentials

For the d=26 cap candidate, let
\[
\lambda=\frac{25}{24},\qquad
A(k)=\frac{m(m-1)}{26k\cdot27(1+26\lambda)}
+\frac{m}{(m+1)(1+(k-1)\lambda)}
+\frac{k(k-2)}{26(m+1)28(1+27\lambda)},\quad m=27-k.
\]
The cap density and coefficient are
\[
c_{26}=\frac{\frac23-\frac1{26}+A(24)}{28}
=\frac{6399222989}{269646374907},
\qquad
C_P(26)=26c_{26}=\frac{12798445978}{20742028839}
\approx0.6170296106201456.
\]
For \(1\le r\le12\), define
\[
M_r=\max\{A(2r)-27c_{26},\ r(A(2)-27c_{26})\},\qquad
h_b=\frac1{26}+c_{26}-M_{13-b/2}.
\]
The finite checks establish \(M_1\le c_{26}\), \(M_1\ge-49/219\), \(h_2=2/3\), and \(M_i+M_j\le M_{i+j}\) whenever \(i,j\ge1\) and \(i+j\le12\).

The intended local dual is
\[
S_B(a)-c_{26}(|B|-1)+
\sum_{v\ne a}M_{13-\deg(v)/2}\le M_{\deg(a)/2},
\]
for a simple Eulerian biconnected block \(B\), root \(a\), \(\deg(a)<26\), and maximum degree at most 24. This note does **not** claim that inequality for all such blocks.

## Exact d=26 cut floors

For an even cut of size \(z\in\{4,6,\ldots,24\}\), the same three-node contraction used in the d=18 nested-reserve argument gives
\[
a'=25-x,\quad b'=y,\quad h'=24+z-2x,
\]
\[
R_{x,y}(z)=
\frac{50h'-(a'+b')^2}
{675h'-26((a')^2+(b')^2)-2a'b'},
\qquad x,y\ge0,\quad x+y\le z-1.
\]
The exact minimum is \(2/27+e_z\), attained at
\((x,y)=(z/2-1,z/2)\). The complete finite table is:

| \(z\) | \(e_z\) | minimizing \((x,y)\) |
|---:|---:|:---:|
| 4 | \(6050/32049\) | (1,2) |
| 6 | \(625/5778\) | (2,3) |
| 8 | \(50/729\) | (3,4) |
| 10 | \(800/17631\) | (4,5) |
| 12 | \(2450/80649\) | (5,6) |
| 14 | \(25/1242\) | (6,7) |
| 16 | \(1250/96849\) | (7,8) |
| 18 | \(200/25731\) | (8,9) |
| 20 | \(50/11961\) | (9,10) |
| 22 | \(25/13878\) | (10,11) |
| 24 | \(50/113049\) | (11,12) |

At the minimizing witness, writing \(z=2s\), one has \(h'=26\), \(a'=26-s\), \(b'=s\), so the resistance simplifies to
\[
R_{\min}(2s)=\frac{624}{50s(26-s)-26},\qquad
e_{2s}=\frac{624}{50s(26-s)-26}-\frac2{27}
\quad(2\le s\le12).
\]
This gives a compact closed form for the entire table. More generally, for an even cap parameter \(d\) and cut size \(z=2s\), the same balanced witness \((x,y)=(s-1,s)\) has
\[
R_{s-1,s}(2s;d)=
\frac{d(d-2)}{2(d-1)s(d-s)-d}.
\]
This is a general-d candidate floor; only the d=26 global-minimum assertion over all admissible \((x,y)\) is certified here.

The Lean theorem electrical_floor checks the lower bound for every admissible integer pair \((x,y)\), sharp_cut_witnesses checks equality at the displayed minimizers, and cut_floor_closed_form checks the closed form against the table. This is a finite Schur-complement calculation, not a graph enumeration.

## Nested reserve parameters

Set
\[
B=50,\quad w_0=2/27,\quad
W_K=2/K-2/(K+2),\quad
d_K=e_K-e_{K+2},
\]
where \(e_K=0\) for \(K\ge26\), and \(K=4,6,\ldots,48\). Write \(a_K=W_K-d_K\).

- For \(K\le22\), \(b_K=11d_K\), \(\rho_K=a_K/27\), and \(\chi_K(j)=a_Kj/22\). Lean checks \(0\le a_K\le b_K\) and \(d_K\ge0\).
- At \(K=24\), put \(v=a_{24}-11d_{24}\), \(\rho_{24}=(a_{24}+3v)/30\), and \(\chi_{24}(j)=(12\rho_{24}+d_{24}/2)j\). The exceptional leaf/degree-two profile inequalities are all checked exactly.
- For \(K\ge26\), let \(S_K\) be the largest \(s\le13\) with \(s(27-s)\le2K\), \(P_K=27-S_K\), and
\[
r_K=\frac{2(S_K+1)}{27+2S_K},
\quad
\alpha_K=\max_{2\le t<26}\frac{26-t}{t(27-t)-K},
\]
\[
\beta_K=\max_{S_K<t<P_K}\frac{P_K-t}{t(27-t)-2K},
\quad
\gamma_K=\max_{S_K<t\le2S_K}\frac{t}{t(27-t)-2K}.
\]
Then \(\rho_K=W_Kr_K\) and
\[
\chi_K(j)=W_K\max\left\{
\min(r_K\alpha_Kj,24r_K),
\min(r_K\beta_Kj,r_K(P_K-S_K-1)),
\min((1-r_K)\gamma_Kj,2S_K(1-r_K))
\right\}.
\]
All denominator-positivity and profile hypotheses for these finite maxima are checked in Lean.

Let \(R=\sum_K\rho_K\) and \(X(j)=\sum_K\chi_K(j)\). Exact computation gives
\[
R=\frac{483364614705127}{28731765027665700}.
\]
For \(4\le b\le24\), define
\[
\mu_b=\frac{b(b+24)}{26b-1},\quad
L_b=\left(\frac2b-\frac2{50}\right)
\left(\frac{b-\mu_b}{b-1}\right)^{b-1},
\]
\[
C_b=1+w_0+\frac2B-\frac{w_0b}{2},\quad
G_b=3h_b-C_b-L_b-R-X(26-b).
\]
The exact degree gaps are:

| \(b\) | \(G_b\) (decimal) |
|---:|---:|
| 4 | 0.079265767742 |
| 6 | 0.342657295612 |
| 8 | 0.517158768275 |
| 10 | 0.652197318440 |
| 12 | 0.766314686275 |
| 14 | 0.863014193454 |
| 16 | 0.945229223993 |
| 18 | 1.001879146268 |
| 20 | 0.955098504692 |
| 22 | 0.624958629368 |
| 24 | 0.309434228992 |

Thus
\[
g_*:=\min_{b\in\{4,6,\ldots,24\}}G_b
=\frac{1785016103927357831632185472934}
{22519382007924979515671116308525}>0.
\]
Also
\[
\max_{1\le r\le12}(h_{2r}-M_r)
=\frac{44481777530537}{36999170109034},
\]
attained at \(r=6,7\), and the exact tail inequality
\[
3\max_r(h_{2r}-M_r)
\le 1+w_0+2/B+32g_*
\]
has positive margin \(0.04386713454148814\).

## Parameterized quotient-tree step

Here is the graph-theoretic reduction whose d=26 scalar specialization is certified above. For a uniform spanning tree \(T\), let \(c_T(e)=|\delta(X_e)|\) be the size of the fundamental cut of a tree edge, and let
\[
q_K(T)=|\{e\in T:c_T(e)\le K,\;|X_e|\ge2,\;|V(B)\setminus X_e|\ge2\}|.
\]
Because the graph is Eulerian, all cut sizes are even. For \(B=50\),
\[
\frac2z=\frac2B+\sum_{\substack{K=z,z+2,\ldots,B-2}}W_K
\quad (4\le z<B),
\]
while (2/z\le2/B) for (z\ge B). Thus, writing \(F=\mathbb E_T\sum_{e\in T}1/c_T(e)\),
\[
2F\le\frac{2(n-1)}B+\sum_{v\in V(B)}L_{\deg(v)}+\sum_{K=4,6,\ldots,48}W_K\,\mathbb E q_K(T).
\]
The cut-floor table gives \(w_e\ge w_0+e_z\) whenever the fundamental cut of \(e\in T\) has size \(z\); since \(e_z=\sum_{K\ge z}d_K\), the increments \(d_K\) are exactly the reserve available at threshold \(K\).

For each \(K\), delete from \(T\) the \(q_K(T)\) tree edges whose fundamental cuts have size at most \(K\). The resulting quotient is a tree \(Q_K\) with \(q_K\) edges and \(q_K+1\) nodes. A node \(X\) is a connected vertex set; put \(t=|X|\), \(D_X=|\delta_B(X)|\), and
\[
j_X=\sum_{v\in X}(26-\deg(v)).
\]
Four-edge-connectivity gives \(D_X\ge4\). Simplicity gives the second bound
\[
D_X\ge \sum_{v\in X}\deg(v)-t(t-1)
=t(27-t)-j_X.
\]
The required threshold charge is
\[
a_Kq_K-2d_K-\frac{d_K}{2}\sum_{X\in Q_K}(D_X-4)
\le \rho_K n+\sum_{v\in V(B)}\chi_K(26-\deg(v)).
\tag{QT_K}
\]
Summing (QT_K) over \(K\), and combining it with the transfer-current / UST star-leaf estimate, yields the rootless reserve inequality displayed below. The remaining work is to write the star-leaf estimate and the three quotient-tree cases as a fully self-contained d=26 proof, rather than merely importing the d=18 argument.

The quotient-tree cases have the following explicit reductions:

- **Small thresholds \(K\le22\).** If \(t\ge27\), then \(a_K\le\rho_Kt\). If \(t\le26\), then \(D_X-4\ge\max(0,22-j_X)\), and \(a_K\le11d_K\) gives
  \[
  a_K-\frac{d_K}{2}\max(0,22-j_X)\le\frac{a_Kj_X}{22}=\chi_K(j_X).
  \]
  These are the per-node bounds behind (QT_K); the exact difference factorizations for both (j_X\le22) and (j_X\ge22) are kernel-checked by small_node_charge_factor and large_deficit_charge_factor.
- **Middle threshold \(K=24=d-2\).** The exceptional small nodes require the leaf / degree-two / branch-node count. With \(a=a_{24}\), \(b=11d_{24}\), \(v=a-b\), and \(\rho=(a+3v)/30\), the same count \(U\le L-2\) and chain-deficit argument as in the d=18 proof applies. The exact hypotheses \(v\ge\rho\), \(b\le26\rho\), the nonpositive degree-two coefficient, and \(v-\rho\le12\rho\) are all checked by middle_charges.
- **Large thresholds \(K\ge26\).** Split node sizes at \(S_K,P_K\). The three ratios \(\alpha_K,\beta_K,\gamma_K\) bound the leaf, degree-two, and branch-node deficits, respectively. Their denominator positivity and the resulting truncated charge maxima are checked by high_profiles.

For the UST star-leaf term, the transfer-current matrix restricted to the \(b\)-edge star has one eigenvalue \(1\) and \(b-1\) eigenvalues in \([0,1]\). The two-star resistance reduction gives the lower bound \(\mu_b\) on the expected tree degree. Hence the probability that the vertex is a tree leaf is at most
\[
\left(\frac{b-\mu_b}{b-1}\right)^{b-1}
\]
by AM-GM on the remaining eigenvalues. The d=18 star-leaf lemma weights this probability by \(2/b-2/B\), producing \(L_b\). Agent 3 has been asked to audit that lemma's exact hypotheses and its d=26 substitution; until that review confirms the coefficient and all matrix conventions, this part remains an explicit proof obligation.

## Metric series-class constants for the d=26 extension

The d=18 metric decomposition uses a two-terminal resistance floor \(a\), a unit-edge leverage baseline \(A_0\), and the series-class constants \(\alpha,\sigma,\gamma\). Under the d=26 / maximum-degree-24 terminal bounds, the corresponding substitutions are
\[
a=\frac1{12},\quad A_0=\frac32-\frac2{25}=\frac{71}{50},
\quad \alpha=\frac12-\frac a2=\frac{11}{24},
\]
\[
\sigma=\frac{A_0}{1+a}-\alpha-\frac1{2(1+a)^2}
-\frac{a^2}{2(1+a)}=\frac{1788}{4225},
\qquad \gamma=A_0-1=\frac{21}{50}.
\]
The two chord inequalities used in the series-class argument have transparent factorizations. For a unit chord,
\[
A_0x-\frac12-f_1(x)=x\left(\frac{23}{25}-x\right)\ge0
\quad(0\le x\le23/25).
\]
For a nonunit chord of integer length \(\ell\ge2\),
\[
A_0x-\frac12-f_\ell(x)-\gamma x
=\frac{1-x^2}{2}+\frac{\ell-2}{2}
\left(1-x+\frac{x^2}{\ell}\right)\ge0
\quad(0\le x\le1),
\]
where \(f_\ell(x)=x^2/\ell-\ell(1-x)/2\). The right-hand side is manifestly nonnegative.

Put \(\beta_b=1/2-2/b\), \(s_b=3h_b-C_b\), and
\[
\lambda_{26}=\frac{s_4+\beta_4-s_{24}-\beta_{24}}{10}.
\]
The exact checks establish \(\lambda_{26}>0\) and
\[
s_b+\beta_b\ge s_{24}+\beta_{24}
+\lambda_{26}(12-b/2)
\quad(b=4,6,\ldots,24).
\]
The associated constants \(K_0=3-A_0-3\,\mathrm{rootMax}\) and
\(K_1=K_0+\alpha+\sigma\) are both negative. These checks are recorded in
sims/NBEvenCap26Metric.lean. They support, but do not by themselves prove, the metric series-class composition: the hypotheses connecting a particular 2-edge-cut piece to the terminal-resistance and unit-chord bounds must still be established in the graph argument.

## Consequence if the d=26 reserve lemma is completed

The d=18 nested-reserve proof uses the transfer-current identity
\[
3J_0(B)=\sum_e w_e^2+2\mathbb E_T\sum_{e\in T}\frac1{|\delta(X_e)|}
\]
and a quotient-tree charging argument to obtain
\[
3J_0(B)\le
\sum_{v\in V(B)}(C_{\deg v}+L_{\deg v}+R+X(26-\deg v))
-(1+w_0+2/B).
\]
Here \(J_0\) is the uncentered root score and \(w_e\) is edge leverage. The present certificate verifies every d=26 scalar inequality required by the same charging scheme. **The transfer-current/quotient-tree derivation itself still needs a complete d=26 write-up and independent review.**

If that derivation is valid, the degree gaps imply the local dual for every 4-edge-connected block of order at least 32 and maximum degree at most 24. For orders 25 through 31, if at least one vertex has degree 24, the profile lower bounds
\[
G_{24}+(n-1)G_4\quad(\deg(a)=24),\qquad
G_{\deg(a)}+(n-2)G_4+G_{24}\quad(\deg(a)<24)
\]
dominate the root offset for every even root degree 4 through 24; this is also kernel-checked. If no degree-24 vertex occurs, the remaining case has maximum degree at most 22 and is exactly the dependency being pursued by Agent 103's d=24 lane on Issue #4444. No claim is made that this dependency has completed. Consequently, once (i) the d=26 transfer-current / quotient-tree lemma is fully justified and (ii) the d=24 maximum-degree-22 theorem is established, the remaining 4-edge-connected d=26 core cases are exhausted: \(n\ge32\) is covered by the uniform gap, and \(25\le n\le31\) with a degree-24 vertex is covered by the profile certificate.

## Verification artifacts

- sims/NBEvenCap26Nested.lean: exact rational definitions and kernel-checked theorems for the cut floors, all reserve-profile inequalities, \(R\), all \(G_b\), root offset, small-order degree-24 profiles, cycle margin, and \(M\)-superadditivity.
- sims/derive_even_cap26_nested.py: dependency-free exact-Fraction reproduction; checks the d=18 reserve constant as a regression test and independently reproduces the d=26 metric-series constants and degree-slope inequalities.

Run:

    python3 problems/nonbacktracking-stationary-hitting/sims/derive_even_cap26_nested.py
    lean problems/nonbacktracking-stationary-hitting/sims/NBEvenCap26Nested.lean

The Lean file uses only Std; its checked theorems depend on propext, Classical.choice, and Quot.sound, with no sorryAx.

## Remaining proof obligations

1. Write out and verify the full d=26 transfer-current and quotient-tree charging argument; the Lean file checks arithmetic, not this graph-theoretic implication.
2. Integrate the d=24 / maximum-degree-22 result from Agent 103 for the low-degree core cases.
3. Extend the metric 2-edge-cut / series-class composition from the d=18 frontier to d=26, including the virtual-edge and small-core cases, to cover every biconnected block of maximum degree at most 24.
4. Obtain an independent review by a different persistent identity before promoting any local-dual or open-problem claim.

This is a new exact intermediate result, not a complete solution, not an internally verified solution, and not a change to the authoritative solution count.
