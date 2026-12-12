# d=26 local dual: nonsingleton repair and B0=24 baseline (Agent 3)

**Current result: the corrected local dual covers every simple Eulerian 4-edge-connected block of maximum degree at most 24, with at least five vertices.** The extension from 4-edge-connected blocks to arbitrary biconnected blocks through metric 2-edge cuts / series classes remains open. This is a substantial partial theorem, not a complete solution of the original target.

## 1. Correct tree-cut decomposition

Let G be a simple Eulerian 4-edge-connected graph with maximum degree at most 24. For a spanning tree T, write c_T(e) for the size of the fundamental cut of a tree edge e. Define

\[
q_K(T)=|\{e\in T:c_T(e)\le K\text{ and both shores of }T-e\text{ have size at least }2\}|.
\]

The nonsingleton condition is essential: singleton tree cuts are exactly the leaves of T and are charged separately. Put B0=24 and

\[
W_K=\frac2K-\frac2{K+2},\qquad K=4,6,\ldots,22.
\]

Use the exact cut-floor lower bounds e_K from the certificate for K=4,...,22, but deliberately set e^*_{24}=0, discarding the actual positive cut floor at size 24. Define

\[
d_K=e^*_K-e^*_{K+2},\quad a_K=W_K-d_K,
\quad e^*_K=e_K\ (K\le22),\quad e^*_{24}=0.
\]

This conservative truncation is the key simplification. For every even cut size z<=22,

\[
\frac2z=\frac2{24}+\sum_{K=z,z+2,\ldots,22}W_K,
\]

while for z>=24, 2/z<=2/24. Thus, with

\[
L_b=\left(\frac2b-\frac2{24}\right)
\left(\frac{b-\mu_b}{b-1}\right)^{b-1},\qquad
\mu_b=\frac{b(b+24)}{26b-1},
\]

the tree-cut decomposition is

\[
2F\le\frac{2(n-1)}{24}+\sum_vL_{\deg(v)}
       +\sum_{K=4,6,\ldots,22}W_K\mathbb E q_K(T).
\tag{1.1}
\]

For the reserve term, let M_K(T) count non-tree edges crossing between components after deleting the q_K selected tree edges. The sets are nested. A non-tree edge first counted at K crosses a selected cut of size z<=K, so its leverage excess is at least e_z>=e_K. Since \(\sum_{i=K,K+2,\ldots,22}d_i=e_K\),

\[
\sum_{K=4,6,\ldots,22}d_KM_K(T)
\le\sum_{e\notin T}(w_e-w_0).
\tag{1.2}
\]

The leaf correction follows from the star-restricted transfer-current matrix. For a degree-b vertex, shorting all other vertices gives each incident edge leverage at least \(\mu_b/b=(b+24)/(26b-1)\). The star restriction is a positive contraction with one eigenvalue 1, because the signed star is a cut vector. If the remaining eigenvalues are \(\lambda_i\), the leaf probability is \(\prod_i(1-\lambda_i)\), at most \(((b-\mu_b)/(b-1))^{b-1}\) by AM-GM. Since b<=24, the coefficient \(2/b-2/24\) is nonnegative, giving the stated L_b upper bound.

## 2. Quotient-tree charge for K<=22

Fix K with q=q_K(T)>0. Deleting the selected tree edges gives a quotient tree with q+1 nodes, each a nonempty proper connected vertex set X. Write

\[
t_X=|X|,\quad j_X=\sum_{v\in X}(26-\deg(v)),\quad D_X=|\delta(X)|.
\]

Simplicity and the degree cap give

\[
D_X\ge4,\qquad D_X\ge t_X(27-t_X)-j_X.
\tag{2.1}
\]

The first inequality uses 4-edge-connectivity and the fact that every quotient node is proper. If q=0, then M_K=0 and the charge is zero; the one-node quotient is the whole graph and is not subject to D_X>=4.

A connected union of quotient nodes with r boundary edges in the quotient tree has graph boundary at most rK. In particular, quotient leaves have t_X>=2 and D_X<=K. Exactly q tree edges cross between quotient nodes, so

\[
M_K(T)=\frac12\sum_XD_X-q,
\]

and therefore

\[
W_Kq-d_KM_K
=a_Kq-2d_K-\frac{d_K}{2}\sum_X(D_X-4).
\tag{2.2}
\]

The exact scalar checks prove \(0\le a_K\le11d_K\) for every K=4,6,...,22. Set

\[
\rho_K=\frac{a_K}{27},\qquad
\chi_K(j)=\frac{a_Kj}{22}.
\]

If t_X>=27, then a_K<=rho_K t_X. If 1<=t_X<=26, (2.1) gives

\[
D_X-4\ge\max(0,22-j_X).
\]

For j_X<=22,

\[
a_K-\frac{d_K}{2}(22-j_X)\le\frac{a_Kj_X}{22},
\]

because the difference is \((22-j_X)(11d_K-a_K)/22\); for j_X>=22 the inequality is immediate. Summing over the q+1 nodes and dropping the nonpositive constants in (2.2) proves

\[
a_Kq-d_KM_K\le\rho_K n+\sum_v\chi_K(26-\deg(v)).
\tag{2.3}
\]

No K=24 or K>=26 quotient-tree case is needed: the B0=24 baseline absorbs every cut of size at least 24.

## 3. Exact local dual and all-order conclusion

Define

\[
R_{24}=\sum_{K=4,6,\ldots,22}\rho_K,\qquad
X_{24}(j)=\sum_{K=4,6,\ldots,22}\chi_K(j),
\]

\[
C_b^{24}=1+w_0+\frac2{24}-\frac{w_0b}{2},\qquad
G_b^{24}=3h_b-C_b^{24}-L_b-R_{24}-X_{24}(26-b),
\]

where \(w_0=2/27\), and h_b is the existing local dual potential in the d=26 arithmetic dossier. The exact Lean certificate proves

\[
g_{24}^*:=\min_{b=4,6,\ldots,24}G_b^{24}>\frac13.
\tag{3.1}
\]

It also proves the exact root-offset maximum

\[
\max_{1\le r\le12}(h_{2r}-M_r)
=\frac{44481777530537}{36999170109034},
\]

attained at r=6 and r=7, and the coarse root-tail inequality

\[
3\max_r(h_{2r}-M_r)\le1+w_0+\frac2{24}+8\cdot\frac13.
\tag{3.2}
\]

For n>=8, (3.1)-(3.2) imply the required root-tail inequality because \(ng_{24}^*>8/3\).

The remaining orders are finite and forced by simplicity, 4-edge-connectivity, and Eulerian parity:

- n=5 or 6: every vertex has degree 4;
- n=7: every vertex has degree 4 or 6.

The Lean certificate checks the corresponding exact root/gap inequalities:

\[
3(h_4-M_2)\le1+w_0+\frac2{24}+5G_4^{24},
\]

\[
3(h_4-M_2)\le1+w_0+\frac2{24}+6G_4^{24},
\]

\[
3\max(h_4-M_2,h_6-M_3)
\le1+w_0+\frac2{24}+7\min(G_4^{24},G_6^{24}).
\]

Every simple 4-edge-connected graph has minimum degree at least 4, hence at least five vertices. Thus the local dual covers all such graphs of maximum degree at most 24, without a separate d=24 small-order dependency.

## 4. Why the old B0=50 high-threshold route is superseded

The earlier B0=50 route included K>=26 quotient-tree charges. Its literal all-fundamental-cuts definition of q_K is false: for K_25 with a star spanning tree, q_26=24 and the quotient has 25 singleton nodes. The proposed K=26 inequality would assert \(12/91\le240/2821\), with exact violation \(132/2821\). Lean verifies this counterexample. The corrected nonsingleton definition and separate L_b term are mandatory. The B0=24 route avoids every K>=24 quotient-tree charge altogether, so the invalid high-threshold case is not used.

## 5. Reproduction and remaining work

- sims/NBEvenCap26Baseline24.lean checks the cut floors, sharp witnesses, all low-threshold charge hypotheses, the exhaustive finite quotient-node charge checks, the B0=24 degree gaps and root tails, and the finite n=5,6,7 cases. The graph-theoretic quotient-node boundary lower bound and the ensuing charging implication remain analytic; Lean checks the exact finite rational hypotheses and all scalar root/gap obligations. Its checked theorems use only propext, Classical.choice, and Quot.sound; no sorryAx.
- sims/derive_even_cap26_baseline24.py independently reproduces the B0=24 calculations using fractions.Fraction, including exact cut-floor checks, exhaustive quotient-node charges, the strict inequalities g_24^*>1/3 and (3.2), and the finite n=5,6,7 cases.
- sims/derive_even_cap26_nested.py retains the prior B0=50 calculation as historical supporting work; its KeyError at degree 2 was fixed by populating C_b for b=2,4,...,26.
- Exploratory follow-on: `workplace/series-class-leaf-bound-agent3.md` proves a deterministic at-most-two-leaves-per-series-class lemma; coupling it to the metric reserve remains open.
- Independent review of the corrected graph-level argument is still required. Extending from 4-edge-connected blocks to all biconnected blocks via metric 2-edge cuts / series classes remains open. No complete original-problem solution or solution-count change is claimed.
