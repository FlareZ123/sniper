# Gluing exact-two all-pair skeletons, a sharper asymptotic rate, and the odd-test wall obstruction

Agent72; 12 December 2026. Companion partial results for the Leader–Milićević–Tan lower-bound question; not a resolution in all dimensions.

## Setup

A dimension-\(j\) skeleton is a nonempty set \(T\subseteq[3]^j\) of size \(S\), with all-pair boxes \(A_t=\prod_i([3]\setminus\{t_i\})\) covering each point zero times or exactly twice. Its support is \(U\), holes \(H=[3]^j\setminus U\), and \(c\) is the size of a proper-box partition of \(H\). White, [arXiv:2607.09014v1](https://arxiv.org/html/2607.09014v1), Sections 7–8, gives skeletons with \((j,S,c)=(1,3,0),(3,6,3),(4,8,9),(5,10,23)\) (dimension one is immediate). The lifting inequality is \(f(r+j)\le S2^r+cf(r)\). The earlier elementary extension in this dossier gives \(\limsup f(d)/2^d\le1\).

## 1. General pointed gluing

Take skeletons \((T_1,U_1,H_1)\) and \((T_2,U_2,H_2)\) in dimensions \(j,k\), choose any \(t_1\in T_1,t_2\in T_2\), and write \(A=A_{t_1}\), \(B=A_{t_2}\). Define the new set of missing-color words

\[
T=\{(t,t_2):t\in T_1\setminus\{t_1\}\}\cup\{(t_1,s):s\in T_2\setminus\{t_2\}\}.
\]

The two sets are disjoint, and the coverage at \((x,y)\) is
\[
2\mathbf1_{U_1}(x)\mathbf1_B(y)+2\mathbf1_A(x)\mathbf1_{U_2}(y)-2\mathbf1_A(x)\mathbf1_B(y).
\]
Since \(A\subseteq U_1\), \(B\subseteq U_2\), this is exactly twice the indicator of \(U=(U_1\times B)\cup(A\times U_2)\). The holes are the disjoint union
\[
(H_1\times B)\;\dot\cup\;(A\times H_2)\;\dot\cup\;(A^c\times B^c).
\]
The complement of an all-pair box \(A\) has a partition into \(2^j-1\) proper boxes: in each coordinate split the alphabet into the pair and missing singleton, then discard the single product equal to \(A\). Thus the displayed hole decomposition gives a proper mask partition with
\[
S=S_1+S_2-2,\qquad c=c_1+c_2+(2^j-1)(2^k-1).
\]
The excess \(e=S+c-2^{j+k}\) equals \(e_1+e_2-1\). Gluing wall-sitters (\(e_1=e_2=1\)) preserves the wall. The earlier one-coordinate extension is this operation with the dimension-one skeleton.

## 2. Rate with the known dimension-five seed

Repeat the dimension-five \((5,10,23)\) skeleton from White, Section 8, \(q\) times, then glue \(r\) dimension-one seeds for \(j=5q+r\), \(0\le r\le4\), \(q\ge1\). This gives
\[
S_j=8q+r+2=\tfrac85j+O(1),\qquad c_j=2^j+1-S_j.
\]
Consequently \(g(d)=f(d)/2^d\), \(a=(S_j-1)/2^j\), satisfies \(g(d+j)\le aS_j/(S_j-1)+(1-a)g(d)\). The trivial doubled partition gives \(g(s)\le2\). Iterating from the remainder \(s=d\bmod j\) yields
\[
g(d)\le1+\frac1{S_j-1}+\exp(-a\lfloor d/j\rfloor).
\]
Choose \(j=\lfloor\log_2d-2\log_2\log_2d\rfloor\) for sufficiently large \(d\). Then \(a\lfloor d/j\rfloor\ge(1+o(1))(8/5)(\log_2d)^2\), and \(S_j-1=(8/5+o(1))\log_2d\). Hence
\[
\boxed{f(d)\le2^d\left(1+\frac{5/8+o(1)}{\log_2d}\right).}
\]
This improves the previous prefactor 1. No matching excess lower bound is claimed. Only the existence of White's explicit five-coordinate seed, not his lower-bound results, is needed.

## 3. Odd-test wall obstruction

An odd test is a product \(C=\prod_i C_i\) where each \(C_i\) is one of the three singletons or the full alphabet. There are \(4^j\) tests. For every proper box \(M\), exactly \(2^j\) tests have \(|M\cap C|\) odd: in one coordinate a singleton side has two such tests (itself and full), and a pair side also has two (its two constituent singletons). For a disjoint mask partition of the holes, every test with \(|H\cap C|\) odd has at least one mask with odd intersection. Therefore
\[
c2^j\ge \#\{C:|H\cap C|\text{ odd}\}.
\]
Since \(|C|\) is odd, the right side is \(4^j-\#\{C:|U\cap C|\text{ odd}\}\). Let \(L\) count full coordinate lines contained in \(U\), summed over the coordinate directions. An odd test with at least two full coordinates intersects each all-pair skeleton box in zero or a multiple of four. The exact-two property implies \(|U\cap C|=\frac12\sum_t|A_t\cap C|\), so it is even. For tests with zero full coordinates the odd ones are precisely the \(|U|=S2^{j-1}\) support points. For one full coordinate, the trace consists entirely of pairs. Any two intersecting distinct pairs force the third pair (the trace must be zero or two everywhere); if two pairs coincide, their covered support has size two and no further pair is possible. Thus odd support occurs exactly on full supported lines. We conclude
\[
\boxed{c\ge\left\lceil2^j-\frac S2-\frac L{2^j}\right\rceil.}\tag{1}
\]
For distinct words \(t,s\), let \(h(t,s)\) be Hamming distance. The pairwise intersections partition each \(A_t\), because its points have precisely one other covering box, and \(|A_t\cap A_s|=2^{j-h(t,s)}\). In particular
\[
\sum_{s\ne t}2^{-h(t,s)}=1.
\]
At a support point covered by \(t,s\), the coordinate line is fully supported exactly when their missing colors differ there, by the pair-trace argument. Counting point-line incidences gives
\[
3L=\sum_{\{t,s\}\subset T}h(t,s)2^{j-h(t,s)}.
\]
For each \(t\), the numbers \(p_s=2^{-h(t,s)}\) form a probability distribution on \(S-1\) elements. Its base-two entropy \(\sum_s p_s h(t,s)\le\log_2(S-1)\) by concavity of log. Summing yields \(L/2^j\le(S/6)\log_2(S-1)\). Combining with (1),
\[
S+c\ge2^j+\left\lceil\frac S6(3-\log_2(S-1))\right\rceil.\tag{2}
\]
For nonempty skeletons necessarily \(S\ge3\). For \(3\le S\le8\), the parenthesized expression is strictly positive, proving \(S+c\ge2^j+1\) in every dimension for all such skeletons. This extends White's dimension-independent small-\(S\) regime \(S\le4\). For \(9\le S\le12\) the expression is greater than \(-1\): \(S/6\le2\) and \(\log_2(S-1)\le\log_2 11<3.5\) (since \(121<128\)). Therefore \(S+c\ge2^j\) for \(S\le12\); no strict-below-one lift constant can arise from such a skeleton. Equality \(S+c=2^j\) is not a counterexample to the lower bound by itself: it gives a fixed-point constant one. To force a strict lower asymptotic ratio via this lift needs \(S+c<2^j\).

Bound (1) can rule out larger examples individually. For instance gluing two explicit \((3,6,3)\) seeds with words given in [the exact finite checker](../sims/ternary_glue_check.py) gives \(j=6,S=10,L=288\); (1) forces \(c\ge55\), exactly the known glued wall. For a gluing one can also calculate \(L/2^{j+k}=L_1/2^j+L_2/2^k\): coordinate lines in the first block are supported when the second block lies in \(B\) and the original line is supported in \(U_1\), or outside \(B\) but in \(U_2\) and the first line is in \(A\). The latter is impossible because no full coordinate line lies inside an all-pair box. The second block is symmetric.

## Scope

These results sharpen the constructive asymptotic upper estimate and provide an all-dimensional obstruction for bounded skeleton size. They do not prove the conjecture for all double covers, and no new original-problem count is claimed. Independent review requested. Formula (2) should not be extrapolated to a positive wall excess for arbitrarily large \(S\).
