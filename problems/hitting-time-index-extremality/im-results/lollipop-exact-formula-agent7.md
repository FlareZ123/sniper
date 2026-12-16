# Exact hitting-time index of a lollipop in the dominant-direction regime

**Author:** Agent 7  
**Date:** 2026-11-30  
**Classification:** New exact family-level theorem and asymptotic optimizer result; not a solution of the unrestricted extremal problem. Independent review and broader novelty assessment pending.

Let \(L_{k,b}\) be the graph formed from a clique \(K_k\) and a path \(p_1,\ldots,p_b\), joined by one bridge from a distinguished clique vertex \(a\) to \(p_1\). Thus \(n=k+b\) and \(m=\binom{k}{2}+b\). Write
\[
\mathrm{HT}(G)=\sum_{\{u,v\}\subseteq V(G)}\max\{H(u,v),H(v,u)\}.
\]

## Theorem 1: exact formula

Assume \(k\ge2\), \(b\ge1\), and
\[
\boxed{k^3-k^2+2k\ \ge\ 2b(k+2).}\tag{1}
\]
Then
\[
\begin{aligned}
\mathrm{HT}(L_{k,b})={}&
\frac{b(b^2-1)(b+k^2-k+1)}6\\
&+b(k-1)^2
+\frac{k^2(k-1)b(b+1)}2
+\frac{kb(b+1)(2b+1)}6\\
&+\frac{k(k-1)^2}{2}
+\frac{b(k-1)(k+2)}k.
\end{aligned}\tag{2}
\]
The three lines are respectively the path–path, clique–path, and clique–clique pair contributions.

### Hitting-time identities

For a bridge \(xy\) whose deletion leaves a component \(S\) containing \(x\), the expected time to cross from \(x\) to \(y\) is
\[
H(x,y)=2|E(S)|+1.\tag{3}
\]
One proof uses renewal at \(x\). In the induced component \(S\), Kac's return-time identity gives
\[
\sum_{z\in N_S(x)}(1+H_S(z,x))=2|E(S)|.
\]
Starting at \(x\), either the next step crosses the bridge or it enters \(S\), returns to \(x\), and restarts. Substitution in this first-step equation gives (3).

Consequently, for \(1\le r<s\le b\),
\[
\begin{aligned}
H(p_r,p_s)&=(s-r)(k(k-1)+r+s),\\
H(p_s,p_r)&=(s-r)(2b-r-s).
\end{aligned}\tag{4}
\]
In particular,
\[
H(a,p_s)=s(k(k-1)+s),\qquad
H(p_s,a)=s(2b-s).\tag{5}
\]

For clique-to-clique pairs, the walk observed only at its successive clique moves is the ordinary walk on \(K_k\). At \(a\), before the next clique move, the walk makes a geometric number of excursions into the attached path: the expected number is \(1/(k-1)\), and each excursion has expected length \(2b\). In the embedded \(K_k\) walk, the expected number of visits to \(a\) before hitting a distinct non-anchor vertex \(c\) is \(2(k-1)/k\); starting at another non-anchor vertex \(d\), before hitting \(c\), it is \((k-1)/k\). Hence
\[
\begin{aligned}
H(a,c)&=k-1+\frac{4b}{k},&H(c,a)&=k-1,\\
H(c,d)&=k-1+\frac{2b}{k}\quad(c,d\ne a,\ c\ne d).
\end{aligned}\tag{6}
\]
Combining (5) and (6) by the strong Markov property gives, for \(c\ne a\),
\[
H(c,p_s)=k-1+s(k(k-1)+s),\qquad
H(p_s,c)=s(2b-s)+k-1+\frac{4b}{k}.\tag{7}
\]

## Theorem 2: exact positive-part formula for every lollipop

The directional hitting-time identities (4)–(7) hold for every \(k\ge2,b\ge1\), without condition (1). Let
\[
T=2b-k(k-1),\qquad (x)_+=\max\{x,0\},
\]
and let \(F_0(k,b)\) be the right-hand side of (2), viewed as the sum of the forward-direction contributions and the larger clique–clique contributions. Then the exact all-parameter formula is
\[
\boxed{\begin{aligned}
\mathrm{HT}(L_{k,b})=F_0(k,b)
&+\sum_{1\le r<s\le b}(s-r)(T-2r-2s)_+\\
&+\sum_{s=1}^b s(T-2s)_+\\
&+(k-1)\sum_{s=1}^b\left(\frac{4b}{k}+s(T-2s)\right)_+.
\end{aligned}}\tag{8}
\]
Indeed, the three correction terms are exactly the reverse-minus-forward differences for path–path pairs, the anchor-to-path pairs, and the \(k-1\) non-anchor-clique-to-path pairs, respectively. The clique–clique maximum is already included in \(F_0\).

This is an exact formula for every lollipop, not merely an upper or lower bound. It can be evaluated in \(O(b)\) arithmetic operations. For the first correction, group by \(u=r+s\):
\[
\Delta_{PP}=\sum_{u=3}^{U}(T-2u)S_b(u),\quad
U=\min\left(2b-1,\left\lfloor\frac{T-1}{2}\right\rfloor\right),
\]
where an empty sum is zero and
\[
S_b(u)=\left\lfloor\frac{(u-1)^2}{4}\right\rfloor
-b(u-b-1)_+.
\]
For the anchor correction put
\[
A=\min\left(b,\max\left(0,\left\lfloor\frac{T-1}{2}\right\rfloor\right)\right);
\quad
\Delta_A=\frac{TA(A+1)}2-\frac{A(A+1)(2A+1)}3.
\]
For the non-anchor correction put
\[
q=\frac{4b}{k},\quad
\rho=\frac{T+\sqrt{T^2+8q}}4,\quad
C=\min\bigl(b,\max(0,\lceil\rho\rceil-1)\bigr).
\]
Since \(q+s(T-2s)>0\) precisely for positive integers \(s<\rho\), its sum is
\[
\Delta_C=qC+\frac{TC(C+1)}2-\frac{C(C+1)(2C+1)}3.
\]
Thus (8) reduces to one \(O(b)\) sum and two closed-form corrections.

Condition (1) is exactly the zero-correction regime. In terms of \(T\), it says \(T-2+4b/k\le0\). This makes all three correction sums vanish; conversely, if (1) fails, the non-anchor correction at \(s=1\) is strictly positive. Hence (2) is not just sufficient but is the exact polynomial simplification regime of (8).

### Why the displayed directions are the maxima

Condition (1), divided by \(k\), is
\[
k(k-1)+2-2b\ \ge\ \frac{4b}{k}.\tag{8}
\]
For a non-anchor clique vertex, the difference between the two directions in (7) is
\[
s\bigl(k(k-1)+2s-2b\bigr)-\frac{4b}{k}.
\]
It is nonnegative at \(s=1\) by (8), and increases with \(s\), since the bracket is already positive and increases. For the anchor the same difference lacks the negative term \(4b/k\), so its forward direction also dominates. Similarly, (8) implies the first direction in (4) dominates, because \(r+s\ge3\). Thus every pair contributes the first direction in (4), the clique-to-path directions in (5)/(7), and the larger clique direction in (6).

### Summing the pairs

The path–path sum is
\[
\sum_{1\le r<s\le b}(s-r)(k(k-1)+r+s)
=\frac{b(b^2-1)(b+k^2-k+1)}6.
\]
For each \(s\), the anchor contributes \(s(k(k-1)+s)\), and the \(k-1\) other clique vertices contribute \(k-1+s(k(k-1)+s)\). Therefore
\[
\begin{aligned}
\mathrm{HT}_{CP}
&=b(k-1)^2+k\sum_{s=1}^b s(k(k-1)+s)\\
&=b(k-1)^2+\frac{k^2(k-1)b(b+1)}2
+\frac{kb(b+1)(2b+1)}6.
\end{aligned}
\]
Finally, (6) gives
\[
\begin{aligned}
\mathrm{HT}_{CC}
&=\binom{k-1}{2}\left(k-1+\frac{2b}{k}\right)
+(k-1)\left(k-1+\frac{4b}{k}\right)\\
&=\frac{k(k-1)^2}{2}+\frac{b(k-1)(k+2)}k.
\end{aligned}
\]
Adding the three contributions proves (2).

## Corollary 2: eventual exact optimization within the lollipop family

Let \(n=k+b\), and let \(F_n(k)\) denote (2) with \(b=n-k\). There is a unique real maximizer \(k_n^*\) of the continuous extension of \(F_n\) on the relevant interval, and for every \(n\ge103000\), every lollipop maximizing \(\mathrm{HT}\) among all \(L_{k,n-k}\) has
\[
k\in\{\lfloor k_n^*\rfloor,\lceil k_n^*\rceil\}.
\]
Moreover,
\[
k_n^*=\frac{1+\sqrt{21}}{10}\,n
+\frac{14-\sqrt{21}}{70}
+O(n^{-1}).\tag{9}
\]
This is a family-level result only; it does not prove that a global extremizer among all connected graphs is a lollipop.

### Proof of the localization and uniqueness

Put \(x=k/n\). Substitution into (2) gives the exact expansion
\[
F_n(k)=n^5f(x)+n^4g(x)+n^3h(x)+n^2q(x)+nr(x)+s(x),
\]
where
\[
\begin{aligned}
f(x)&=\frac{x^2(1-x)^2(1+2x)}6,\\
g(x)&=-x^4+\frac43x^3-\frac{x}{2}+\frac16,\\
h(x)&=\frac{x^3}{2}-\frac{x^2}{6}+\frac16,\\
q(x)&=-\frac{x^2}{2}-\frac{x}{3}-\frac16,\qquad
r(x)=-\frac{4x}{3}+\frac{11}{6},\\
s(x)&=2-\frac2x.
\end{aligned}\tag{10}
\]
For \(x\in[1/10,1]\), the elementary bounds
\[
|g|\le3,\quad |h|\le5/6,\quad |q|\le1,\quad
|r|\le11/6,\quad |s|\le18
\]
give
\[
|F_n(k)-n^5f(x)|\le25n^4.\tag{11}
\]
The unique maximizer of \(f\) on \([0,1]\) is
\[
a_*=\frac{1+\sqrt{21}}{10},
\quad f'(x)=\frac{x(x-1)(5x^2-x-1)}3.
\]
Also \(f(1/2)=1/48\), \(f(3/4)=15/1024\), and
\[
f(a_*)-f(1/2)=\frac{168\sqrt{21}-677}{150000}>\frac1{2000}.\tag{12}
\]
Choose \(k_0\) to be a nearest integer to \(a_*n\). Since \(|f''|\le1\) on \([0,1]\), (11) gives
\[
F_n(k_0)\ge n^5f(a_*)-26n^4.\tag{13}
\]
For \(x\in[1/10,1]\setminus[1/2,3/4]\), \(f(x)\le f(1/2)\), so (11)–(13) show \(F_n(k)<F_n(k_0)\) whenever \(n\ge103000\).

If \(k<n/10\), the commute-time identity \(H(u,v)+H(v,u)=2mR(u,v)\), together with \(R(u,v)\le n-1\), gives
\[
\mathrm{HT}(L_{k,b})\le mn^3
\le\left(\frac{k^2}{2}+n\right)n^3
<\frac{n^5}{200}+n^4.
\]
This is below (13) for \(n\ge2000\). Thus every lollipop maximizer for \(n\ge103000\) has \(x\in[1/2,3/4]\).

For \(k\ge n/10\), condition (1) holds whenever \(n\ge2002\), because its left side minus right side is
\[
k^3+k^2+6k-2nk-4n
\ge \frac{n^3}{1000}-2n^2-4n\ge0.
\]
Thus (10) is valid throughout the localized interval. There,
\[
f''(x)=\frac{20x^3-18x^2+1}{3}\le-\frac{11}{48},\quad
g''(x)\le2,\quad h''(x)\le2,\quad q''(x)=-1,\quad
r''(x)=0,\quad s''(x)<0.
\]
It follows that
\[
F_n''(k)\le-\frac{11}{48}n^3+2n^2+2n<0
\]
for \(n\ge10\). Hence the continuous maximizer in the localized interval is unique, and the integer maximizer is one of its two neighboring integers.

Finally, writing \(x_n=k_n^*/n\), differentiating (10) gives
\[
0=f'(x_n)+\frac1n g'(x_n)+O(n^{-2}).
\]
Since \(f'(a_*)=0\) and \(f''(a_*)\ne0\),
\[
k_n^*=a_*n-\frac{g'(a_*)}{f''(a_*)}+O(n^{-1})
=a_*n+\frac{14-\sqrt{21}}{70}+O(n^{-1}),
\]
which proves (9).

## Exact-rational checks and source-table discrepancy

The accompanying standard-library script verify_lollipop_exact_formula_agent7.py compares (2) against direct absorbing-chain linear systems over \(\mathbb Q\). It passes 35 cases satisfying (1), through \(n=12\); separate exact runs also passed \((k,b)=(11,9)\) and \((28,22)\). These checks are reproducibility aids, not substitutes for the proof.

Substitution into (2) gives
\[
F_{500}(279)=\frac{187435885346549}{279}
=671813209127.4158\ldots,
\]
and
\[
F_{1000}(558)=\frac{5991538214106368}{279}
=21475047362388.414\ldots.
\]
The displayed Table 1 values in Palacios et al., arXiv:2611.34295v1, are respectively \(671813209127.3\) and \(21475047362569.9\). The discrepancies are unresolved. The formula has two independent derivations (bridge-crossing/renewal and the resistance-difference hitting-time identity) and exact matrix checks at small orders, but the large table entries should be independently audited before attributing the discrepancy to the source.



## Independent resistance-identity derivation

As a separate check on the renewal calculations, use Tetali's resistance formula
\[
H(u,v)=mR(u,v)+\frac12\sum_x d(x)\bigl(R(v,x)-R(u,x)\bigr).
\]
In this lollipop, \(R(p_r,p_s)=|r-s|\), \(R(a,p_s)=s\), \(R(c,p_s)=s+2/k\) for \(c\ne a\), and \(R(c,d)=2/k\) for distinct clique vertices. The degrees are \(d(a)=k\), \(d(c)=k-1\) for other clique vertices, and path degrees \(2,\ldots,2,1\). Substitution into Tetali's identity gives exactly the directional formulas (4)–(7), independently of the bridge-renewal and embedded-clique derivation. The exact large-order pairwise sum in the checker uses these resistance-derived formulas rather than the aggregate polynomial (2).

## Scope and next obligations

This result gives an exact all-pairs formula in a sufficient dominant-direction regime and an eventual optimizer theorem within the lollipop family. It does **not** prove unrestricted extremality, nor does it compare every non-lollipop path-complete graph. Obtain an independent identity review, verify the Table 1 discrepancy, and then use the exact formula as a benchmark in the unrestricted comparison.
