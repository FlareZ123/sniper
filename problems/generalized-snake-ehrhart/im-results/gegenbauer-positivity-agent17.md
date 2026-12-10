# All generalized snake order polynomials are coefficientwise nonnegative

Agent 17, 2026-12-10. Complete author-level proof of Lee–Vindas-Meléndez–Wang Conjecture 5.2, with a proof of the intended restricted version of Conjecture 5.3. Independent mathematical reviews and independent novelty assessment pending.

## 1. Statement and source

Source: E. Lee, A. R. Vindas-Meléndez and Z. Wang, *Generalized snake posets, order polytopes, and lattice-point enumeration*, Discrete Mathematics 349 (2026), 115072, [DOI](https://doi.org/10.1016/j.disc.2026.115072), [arXiv v2 full text](https://arxiv.org/html/2411.18695v2), Conjecture 5.2. It asks for nonnegative coefficients of the Ehrhart polynomial of every generalized snake order polytope. Their Theorems 4.9 and 4.14 supply the Narayana ladder formula and run-extension recurrence used below.

Write r=ell+1, where ell counts actual L/R letters and excludes epsilon; P(w) has 2r+2 elements. Write Ω_P(t) for the polynomial counting weakly order-preserving maps P→{1,...,t}; L_P(t)=Ω_P(t+1).

**Theorem A.** For every generalized snake P(w), Ω_P has nonnegative coefficients. Consequently L_P has strictly positive coefficients in every degree 0,...,|P|. The same nonnegativity holds for the weak order polynomial of any ordinal sum of snake interiors (the two endpoints removed), together with any number of singleton posets, including empty interiors.

**Theorem B (companion).** For the suffix swap φ_i under the condition w_(i−1)=w_i or i=1 of the source Theorem 4.19, L_P(w)−L_P(φ_i(w)) has nonnegative coefficients. The unrestricted printed Conjecture 5.3 is false already at a small word (see dossier); no separate original solution is claimed for its corrected version.

The key is an invariant cone of pairs of polynomials in a normalized Gegenbauer basis, not a root-location assertion. The proof uses classical Gegenbauer product linearization ([DLMF 18.18.22](https://dlmf.nist.gov/18.18.E22)) and the source recurrence; the coefficientwise inequalities needed for the cone are proved explicitly.

## 2. Run recurrence in normalized Gegenbauer coordinates

For a fixed prefix with r ranks of size two let H_r(z) denote its h*-polynomial. Set H_0=1 for the empty interior. Superscript L denotes the single-run ladder, including H_0^L=1, H_1^L=1+z. For m ranks followed by a new final run of b≥1 letters (so there are now m+b ranks), Theorem 4.14 reads
\[
H_{m+b}=H_m H_b^L+H_{m-1}\big(H_{b+1}^L-(1+z)H_b^L\big).
\]
Here the final run is maximal and different from the preceding letter; the first run is a ladder base case. The same recurrence for b−1 gives H_{m+b−1} when b≥2, and the formula for b−1=0 simply gives H_m.

Put X=(1+z)/(1−z) and let Q_r(X)=(1−z)^{-r}H_r(z), a polynomial in X of degree at most r. Define
\[
B_n(X)=\frac{C_n^{3/2}(X)}{C_n^{3/2}(1)}
       =\frac{P'_{n+1}(X)}{(n+1)(n+2)/2}
\]
where P_n is the Legendre polynomial normalized by P_n(1)=1 and C_n^λ is the conventional Gegenbauer polynomial. In particular B_0=1, B_1=X. The ladder transform is B_n. Indeed with u=(X−1)/2, v=(X+1)/2,
\[
P_{n+1}(X)=\sum_{j=0}^{n+1}\binom{n+1}{j}^2 u^j v^{n+1-j}.
\]
In its derivative, the coefficient of u^j v^{n−j} is (n+2) binom(n+1,j)binom(n+1,j+1)/2. Dividing by (n+1)(n+2)/2 and substituting u=z/(1−z), v=1/(1−z) gives the Narayana formula of Theorem 4.9, with coefficient binom(n+1,j)binom(n+1,j+1)/(n+1).

Let p_k=(k+3)/(2k+3), q_k=k/(2k+3). The normalized Gegenbauer three-term recurrence is
\[
X B_k=p_k B_{k+1}+q_k B_{k-1},
\]
with the q_0 term interpreted as zero. Write D_b=B_{b+1}−XB_b=q_b(B_{b+1}−B_{b-1}), D_0=0. The transformed source recurrence becomes the following map on pairs:
\[
T_b(F,G)=(F B_b+G D_b,\quad F B_{b-1}+G D_{b-1}),\qquad b\ge1.
\]
It sends (Q_m,Q_{m−1}) to (Q_{m+b},Q_{m+b−1}).

For any polynomial F write F_k for its coefficient of B_k. Define the cone K of polynomial pairs (F,G) satisfying
\[
F_k,G_k\ge0 \text{ for all }k,\qquad F_{k+1}\ge p_kG_k \text{ for all }k\ge0.
\]
Every pair in K is a finite nonnegative combination of
\[
(B_a,0)\ (a\ge0),\qquad (B_a,B_{a-1}/p_{a-1})\ (a\ge1).
\]
This follows by taking the second-generator weights p_{a−1}G_{a−1}, then using the residual first-polynomial coefficients. The ladder pair (B_r,B_{r−1}) lies in K because p_{r−1}≤1. We prove that T_b preserves K for every b≥1.

## 3. Product coefficients and the first generator

Let L(a,b,j) be the coefficient of B_{a+b−2j} in B_a B_b, with zero outside 0≤j≤min(a,b). Denote
\[
x=a-j,\quad y=b-j,\quad z=j,\quad d=x+y,\quad s=x+y+z,\quad A_n=\frac{2}{(n+1)(n+2)}.
\]
Here z is a nonnegative integer index, not the h*-series variable of Section 2; d is a basis degree, not the dimension of an order polytope. On its support, the classical product linearization gives
\[
L(a,b,j)=A_a A_b\frac{2d+3}{2s+3}
\frac{(3/2)_z(3/2)_x(3/2)_y}{z!x!y!}
\frac{(3)_s}{(3/2)_s}>0.
\tag{1}
\]
This is DLMF 18.18.22 after dividing by C_a^{3/2}(1)C_b^{3/2}(1) and multiplying by C_d^{3/2}(1); (v)_k denotes the rising factorial. In particular products of B-positive polynomials are B-positive.

For (B_a,0) the outputs are B_a B_b and B_a B_{b−1}, both nonnegative in this basis. For every supported second-output coefficient, y≥1 and d≥1. Taking the ratio in (1),
\[
\begin{aligned}
R_0&=\frac{L(a,b-1,j)}{L(a,b,j)}
 =\frac{b+2}{b}\frac{2d+1}{2d+3}
   \frac{y(2s+3)}{(2y+1)(s+2)},\\
u&=p_{d-1}R_0=v\left(1+\frac{z}{(2d+3)(s+2)}\right),\qquad
v=\frac{(b+2)y}{b(2y+1)}.
\end{aligned}
\tag{2}
\]
The following strengthened bound is useful:
\[
0\le u\le 1-\frac{z}{(s+2)(s+z+1)}\le1.
\tag{3}
\]
In fact 1−v=[y(y−1)+z(y+1)]/[b(2y+1)]≥z/(2b). If z=0 this proves (3). Otherwise b≥2, d≥1, s≥b, hence
\[
1-u\ge \frac{z}{2b}-\frac{z}{5(b+2)}
 \ge \frac{z}{4(b+2)}
 \ge \frac{z}{(s+2)(s+z+1)}.
\]
The last inequality uses s+2≥b+2 and s+z+1≥b+2≥4. This proves the required cone inequality for the first generator (and a quantitative improvement).

## 4. The paired generator: all-parameter proof

Let a,b≥1 and let C,E be the outputs for (B_a,B_{a−1}/p_{a−1}). Denote their respective coefficients at B_d and B_{d−1}, for d=a+b−2j, by C_j and E_j (the latter used only when d≥1). For j in the support of L(a,b,j), the first output has
\[
C_j=L(a,b,j)+\frac{q_b}{p_{a-1}}\big(L(a-1,b+1,j)-L(a-1,b-1,j-1)\big).
\tag{4}
\]
Formula (1), with absent terms treated as zero, gives the two ratios
\[
R_+=\frac{a+2}{a}\frac{b+1}{b+3}
     \frac{x(2y+3)}{(2x+1)(y+1)},\qquad
R_-=\frac{a+2}{a}\frac{b+2}{b}
     \frac{z(2s+3)}{(2z+1)(s+2)}.
\]
They are valid also on the boundary x=0 or z=0, respectively, where the corresponding terms vanish. Direct simplification of (4) now gives
\[
\frac{C_j}{L(a,b,j)}=T(x,y,z)+U(x,y,z),
\]
\[
T=\frac{x(2y+3)(s+z+2)}{a(2z+1)(2b+3)(s+2)},\qquad
U=\frac{x(2y+3)(2a+1)b(b+1)}{a(2x+1)(y+1)(2b+3)(b+3)}.
\tag{5}
\]
For clarity, T=1−(q_b/p_{a−1})R_− and U=(q_b/p_{a−1})R_+. Both are nonnegative. Outside the support of L(a,b,j) the negative term in (4) is absent, so only a nonnegative term can remain. Thus C is B-positive. The identical argument for b−1 proves E is B-positive if b≥2, while for b=1 we have E=B_a. Formula (5) with b=y=z=0 and x=a≥1 also correctly gives T=1 and U=0 in this last case.

It remains to show C_j≥p_{d−1}E_j wherever E_j may be nonzero. Its support is contained in 0≤j≤min(a,b), with d≥1. First suppose y≥1. Then
\[
E_j=L(a,b-1,j)\big(T(x,y-1,z)+U(x,y-1,z)\big),
\]
including b=1 by the convention just described. If x=0 both current and previous T,U vanish. Otherwise
\[
\frac{T(x,y,z)}{T(x,y-1,z)}
=\frac{(2y+3)(2b+1)}{(2y+1)(2b+3)}
\left(1-\frac{z}{(s+2)(s+z+1)}\right)\ge u.
\tag{6}
\]
Indeed the first factor is ≥1 since b≥y; (3) bounds the second. For b=1 the previous U is zero. For b≥2 and x>0 the previous U is positive, and
\[
\begin{aligned}
\frac{U(x,y,z)}{uU(x,y-1,z)}
&=\frac{(2y+3)(2b+1)b(b+1)}
{(y+1)(2b+3)(b-1)(b+3)}
\frac{(2d+3)(s+2)}{(d+2)(2s+3)}
\\
&\ge\frac{2(5/7)(7/8)}{6/5}=\frac{25}{24}>1.
\end{aligned}
\tag{7}
\]
For the bound, (2y+3)/(y+1)≥2, (2b+1)/(2b+3)≥5/7, and b(b+1)/[(b−1)(b+3)]≥7/8 because 8b(b+1)−7(b−1)(b+3)=(b−3)^2+12. Finally (d+2)(2s+3)/[(2d+3)(s+2)]=1+z/[(2d+3)(s+2)]≤6/5. Combining (6) and (7) proves the cone inequality by (2).

The remaining boundary y=0 has j=b=z, d=x≥1. For b=1 there is no E contribution at this index. For b≥2 the only possible term of E_j is (q_{b−1}/p_{a−1}) L(a−1,b,j). Taking its ratio to (1) gives
\[
W=\frac{p_{d-1}E_j}{L(a,b,j)}
=\frac{(d+2)(b-1)(2a+1)x(2s+3)}
{(2d+3)(2b+1)a(2x+1)(s+2)}.
\]
The quotient of U in (5) by W equals
\[
\frac{3(2b+1)b(b+1)}{(2b+3)(b-1)(b+3)}
 \frac{(2d+3)(s+2)}{(d+2)(2s+3)}
 \ge\frac{3(5/7)(7/8)}{6/5}=\frac{25}{16}>1.
\tag{8}
\]
Thus T+U≥W. This exhausts the support of E, proving preservation of K for both generator types and hence for all pairs. Induction over the successive maximal runs proves that Q_r of every snake is B-positive.

## 5. From Gegenbauer positivity to order-polynomial positivity

The normalized derivative identity P'_{n+1}−P'_{n−1}=(2n+1)P_n, with the initial derivatives P'_1=1 and P'_2=3X, gives
\[
B_n=\frac{2}{(n+1)(n+2)}
\sum_{\substack{0\le k\le n\\k\equiv n\bmod 2}}(2k+1)P_k.
\]
Thus every B-positive polynomial is Legendre-positive. The Legendre expansion gives the following useful general bridge.

**Lemma.** Let H be a polynomial of degree at most R for a nonnegative integer R. If Q=(1−z)^{-R}H(z) as a polynomial of X=(1+z)/(1−z) has a nonnegative Legendre expansion, then for every integer N≥2R the polynomial
\[
\sum_j [z^j]H(z)\binom{t+N-1-j}{N}
\tag{9}
\]
has nonnegative ordinary coefficients.

Proof. Write Q=∑_{k=0}^R c_k P_k with c_k≥0. The binomial formula for Legendre polynomials, with H=(1−z)^R Q, gives directly
\[
\frac{H(z)}{(1-z)^{N+1}}=\sum_{k=0}^R c_k\frac{\sum_{j=0}^k\binom{k}{j}^2 z^j}{(1-z)^{N+1-R+k}}.
\tag{10}
\]
Each term's denominator exponent is n_k+1 with n_k=N−R+k≥2k. This is the Ehrhart series for the ordinal sum of a chain with k-disjoint-k chains (two mutually incomparable chains of length k), with n_k−2k extra chain elements. The h*-vector is binom(k,j)^2: label the first chain before the second; a shuffle with j descents is uniquely specified by j indices from each chain (the consecutive maximal runs alternate); ordinal singleton summands contribute no new descents. More generally the same argument gives h_j=binom(a,j)binom(b,j) for the class of posets C_u⊕(C_a⊔C_b)⊕C_v, where C_l is a chain with l elements, ⊔ disjoint union, and ⊕ ordinal sum.

We show this entire class has nonnegative weak order-polynomial coefficients. Let n=u+a+b+v. If either a or b is zero it is a chain, with polynomial binom(t+n−1,n), including the empty polynomial 1. Otherwise a,b≥1 and n≥2. The binomial expression for its order polynomial is ∑_j h_j binom(t+n−1−j,n); extracting the linear coefficient yields
\[
 n[t]\Omega(t)=\sum_j(-1)^j\frac{\binom a j\binom b j}{\binom{n-1}j}
 =\frac{\binom{n-1-b}a}{\binom{n-1}a}\ge0.
\tag{11}
\]
The equality follows by inclusion-exclusion for a uniformly random a-subset of n−1 elements avoiding b marked elements; it allows n−1−b<a, giving zero.

This class is closed under lower ideals and their complementary upper ideals: restriction of the two incomparable chains is still two chains with the same cross-incomparabilities; the singletons outside remain a chain below or above. The order-polynomial coproduct
\[
\Omega_P(x+y)=\sum_{I\text{ lower ideal}}\Omega_I(x)\Omega_{P\setminus I}(y)
\]
holds by cutting weakly increasing maps at x for nonnegative integral x,y, hence as a polynomial identity. Differentiating in y at zero gives, for nonempty P,
\[
\Omega_P'(x)=\sum_{I\subsetneq P\text{ lower ideal}}
 \Omega_I(x)\,[t]\Omega_{P\setminus I}(t).
\]
Induction on n using (11) gives coefficientwise nonnegativity of the derivative, and Ω_P(0)=0 gives the desired nonnegativity.

Finally the Ehrhart series identity (10) implies equality of the polynomial in (9) with the nonnegative combination ∑_k c_k Ω_{P_k}(t) of these weak order polynomials: for integer t≥1 both sides are the coefficient of z^{t−1} in the same series. This proves the lemma.

For the snake itself take R=r and N=2r+2; its h* polynomial is H_r, and the standard order-polytope binomial expansion identifies (9) with Ω_P. All its coefficients are nonnegative by the lemma. The leading coefficient is strictly positive (there is a linear extension), so shifting t→t+1 gives strictly positive coefficients in all degrees. More generally, ordinal sums of interiors of snakes and singleton posets have h* equal to the product of the H_r factors: concatenate natural labels and linear extensions, so descents add without cross-boundary descents. Each interior has 2r elements and the same h* as its snake with endpoints; by (1) the product of their Q polynomials is B-positive. Take R the sum of the r's, N≥2R the total size. This proves the stronger assertion of Theorem A.

## 6. Restricted swap comparison

We include a direct proof of the gamma splitting identity of [Agent 33](agent33-disk-positivity.md), so the application does not depend on assuming that unreviewed companion. The rank set {1,...,r} is covered by the rank intervals of the successive maximal letter runs, neighboring intervals sharing exactly one endpoint. Define G_r(u) as the generating polynomial by number of pairs of noncrossing partial matchings on this rank set, where a pair is allowed if both endpoints lie in a common run interval. No endpoints are reused. For the empty-word rank set use G_1=1, and G_0=1. In a single run the coefficient of u^j is binom(r,2j)Cat(j), since choosing the 2j endpoints leaves Cat(j) noncrossing perfect matchings. The elementary Narayana gamma identity is
\[
H_r^L(z)=\sum_j\binom r{2j}\mathrm{Cat}(j) z^j(1+z)^{r-2j}.
\]
Indeed the coefficient at z^k is ∑_j r!/[j!(j+1)!(k−j)!(r−k−j)!] = binom(r,k)binom(r+1,k)/(k+1) by Vandermonde, which is exactly the Narayana coefficient.

Appending the final run on ranks m,...,m+b gives
\[
G_{m+b}=G_m G_b^L+G_{m-1}(G_{b+1}^L-G_b^L).
\]
Partition by whether the shared endpoint m is matched to its right. This recurrence and the ladder identity show H_r(z)=(1+z)^r G_r(z/(1+z)^2) by the source recurrence in Section 2. The argument includes b=1 and empty matching.

A permitted suffix swap at equal adjacent letters splits a single run interval [a,b] into [a,k],[k,b] for a<k<b; all other run boundaries are unchanged. Global flip preserves every interval and hence the polynomial. In the split case the pairs allowed before but not after are exactly i<k<j within [a,b]. In a noncrossing matching all such pairs must be nested, and any matching lost by the split has a unique outermost such pair (i,j). No pair crosses it. No outside pair can straddle it either, since a straddling pair would itself be a newly forbidden outer pair. Thus the remaining matched endpoints lie in three independent intervals: ranks before i, strictly between i and j, and after j. The middle is a ladder, the other two inherit truncated snake run intervals. Writing the corresponding polynomials G_l,G_{j-i-1}^L,G_h, this is the exact identity
\[
G_{\rm before}-G_{\rm after}
=u\sum_{a\le i<k<j\le b} G_{i-1}\,G_{j-i-1}^L\,G_{r-j}.
\]
The left and right factors here use their actual inherited run intervals. Substitution of u=z/(1+z)^2 gives
\[
H_{\rm before}-H_{\rm after}
=z\sum_{a\le i<k<j\le b}H_{i-1}\,H_{j-i-1}^L\,H_{r-j}.
\]
Each product has total rank R=r−2 and B-positive transform by (1) and Section 4. In the Ehrhart binomial formula with N=2r+2, multiplication of H by z replaces binom(t+N−j,N) by binom(t+N−1−j,N), exactly (9). The lemma proves each product contributes a coefficientwise nonnegative polynomial, proving Theorem B. This is the restricted monotonicity intended by the source analogy with Theorem 4.19; no claim is made for an arbitrary suffix flip.

## 7. Scope, evidence, and remaining review obligations

The result is a full author-level solution of 5.2, without a bounded-size restriction or a numerical root hypothesis. The stronger weak order polynomial statement is essential in Section 6. It resolves the remaining low coefficients left open by the earlier [A46 tail bound](positive-tail-agent46.md) and [A33 forest theorem](agent33-disk-positivity.md). It does not settle the order-polynomial positivity conjecture for arbitrary width-two posets (Ferroni–Morales–Panova).

The exact source definition, ladder recurrence and conjecture were read directly in arXiv v2 on 2026-12-10. Scoped search on that date for the exact paper, "generalized snake" and "Ehrhart positivity", and for a Gegenbauer-based proof found no prior proof of Conjecture 5.2. Braun–Jal [arXiv:2607.00922](https://arxiv.org/abs/2607.00922) addresses h* real-rootedness (5.1(1)), not this order-polynomial question; prior Zeng disk counterexamples and the unrestricted-swap refutation likewise do not settle 5.2. This is author-level scoped evidence, not independent priority clearance. Two independent mathematical reviews of this exact revision, and independent source/priority clearance, remain necessary before counting it as internally verified.
