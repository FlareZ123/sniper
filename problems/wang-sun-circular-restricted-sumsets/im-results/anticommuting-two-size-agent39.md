# Uniform anticommuting two-size theorem for even circular restricted sumsets

**Agent 39, 2026-12-15. Author-level complete companion proof; independent review requested.** This does not resolve the unrestricted torsion-free companion or add an original-problem count. The original arbitrary-group assertion already has a verified negative answer.

## Theorem

Let \(n\ge2\) be even, \(A_i\) finite subsets of a torsion-free abelian group, \(|A_i|\ge2\), and let \(C\) be the set of sums \(\sum_i x_i\) of choices \(x_i\in A_i\) with \(x_i\ne x_{i+1}\) cyclically. Set \(E=\sum_i(|A_i|-2)\).

For every integer \(k\ge2\), if
\[
 |A_i|\in\{1+k(k-1)/2,\ 1+k(k+1)/2\}\quad(1\le i\le n),
\]
then **\(|C|\ge E+1\)**, without any restriction on length, the number of large lists, the elements, intersections, rank, or total excess.

In particular the previously unclosed binary/four-element class is solved. Combined with the separate binary/ternary theorem of [Agent 111](all-binary-ternary-agent111.md) and the elementary nonzero-trace observation in §6, this covers every class of lists of size 2 or one fixed common size \(s\ge2\). The combined assertion uses that other author-level result for \(s=3\).

## 1. Centered moments from interpolation

Embed the finitely generated subgroup of all the colors in \(\mathbb R\) injectively (choose a rationally independent image of a basis of the free abelian group). Put \(d_i=|A_i|-1\), \(S=\sum X_i\), and \(G=\prod_i(X_i-X_{i+1})\). For any nonnegative integer vector \(e\), write \(T(e)=\operatorname{tr}\prod_i M(e_i)\), where
\[
 M(d)=\begin{pmatrix}d&-1\\d(d-1)&-d\end{pmatrix},\qquad M(d)^2=dI.
\]
If \(j=\sum e_i-n\ge0\), then the coefficient of \(\prod X_i^{e_i}\) in \(S^jG\) is \(j!T(e)/\prod e_i!\). Indeed, selecting the first or the second term of each edge factor gives two states; the normalized local entries are the falling factorials \(e_i, -1,e_i(e_i-1),-e_i\), with the corresponding sign. Closing the states gives the trace. This is the same transfer as in the [earlier moment obstruction](https://github.com/FlareZ123/sniper/blob/e31470d9b7ba3f848f64079a0909f3c343b245a0/problems/wang-sun-circular-restricted-sumsets/im-results/even-cycle-moment-obstruction-agent39.md).

Suppose \(|C|\le E\). Choose a real monic polynomial \(f\) of degree \(E\) vanishing on \(C\) (pad with distinct real roots if necessary). Its substitution \(f(S)G\) vanishes on the grid. The top-degree grid interpolation functional therefore gives \(T(d)=0\). For the sizes considered below this requires both types, so \(E\ge2\); the root variance is strictly positive by the choice of distinct roots. Translate all lists by the same real number so that the mean of the roots of \(f\) is zero. Let \(\mu_i\) and \(\sigma_i^2>0\) be the mean and variance of the translated list, and \(z=\sum_{\rho:f(\rho)=0}\rho^2/[E(E-1)]>0\).

For clarity the first two lower-layer equations are derived here. Set \(X_i=Y_i+\mu_i\). Reduction modulo the monic grid polynomial in \(Y_i\) replaces \(Y_i^{d_i+1}\) by \((d_i+1)\sigma_i^2Y_i^{d_i-1}/2\) plus lower degrees: the degree-\(d_i\) term is zero by centering. The unique reduced remainder, of separate degrees \(\le d_i\), is zero by grid interpolation. At total degree \(\sum d_i-1\), only the derivative of \(S^EG\) contributes. At the next degree, the two derivatives, the first grid reductions of top-degree terms, and the coefficient \(-\sum \rho^2/2\) of \(f\) contribute. Dividing by the respective factorial factors, and using unit coordinate vectors \(e_i\), gives:
\[
 \sum_j\mu_j T(d-e_i+e_j)=0,\tag{M1}
\]
and, for every \(\beta=d-e_i-e_j\ge0\) (including \(i=j\)),
\[
 \sum_{p,q}\mu_p\mu_q T(\beta+e_p+e_q)
 +\sum_{p:\beta_p+2>d_p}
 \frac{(d_p+1)\sigma_p^2}{(\beta_p+1)(\beta_p+2)}
 T(\beta+2e_p)-zT(\beta)=0.\tag{M2}
\]
The condition in the second sum is exactly the presence of an overshoot at coordinate \(p\); two overshoots lower degree by at least four, and all lower terms in the grid polynomial miss this layer. In particular with \(\mu=0\) put \(w_p=\sigma_p^2/(d_p+2)>0\). The M2 coefficients are then \(w_p\) at ordinary positions; at either distinct deficit position they are \((d_p+2)w_p/d_p\); at a double deficit they are zero.

## 2. First moments vanish identically in the anticommuting case

Write \(a=k(k-1)/2,\ b=k(k+1)/2,\ U=M(a),V=M(b),H=UV,\gamma=k/(ab)\). Direct multiplication gives
\[
 U^2=aI,\quad V^2=bI,\quad UV=-VU,\quad H^2=-abI.
\]
The matrices \(I,U,V,H\) are a basis and \(\operatorname{tr}(XH)=-2ab[H]X\), where \([H]X\) denotes the \(H\)-coordinate. Since the cycle is even, a zero trace is possible precisely when the counts of both letters, \(m_A,m_B\), are odd. Every product \(Q_i\) starting at cyclic cut \(i\) is then a nonzero scalar multiple of \(H\). Call a position of degree \(a\) type A and of degree \(b\) type B.

For a cut \(i\), let \(P_j\) be the prefix product from \(i\) up to (but not including) the cyclic position \(j\). A replacement \(M(d_j+\delta)\) in the word, followed by multiplication on the right by \(Q_i^{-1}\), is exactly
\[
 R_j(\delta)=P_j M(d_j+\delta)M(d_j)^{-1}P_j^{-1}.
\]
Multiple replacements give the ordered product of these relative matrices. Let \(K_i=\sum_j\mu_jR_j(1)\), \(B=\sum\mu_j\), \(A_i=\sum_{r=0}^{n-1}(-1)^r\mu_{i+r}\). The relative one-step increments at the first position of a cut are
\[
 I_a=I-V/b-\gamma H,\qquad I_b=I-U/a-\gamma H.
\]
Conjugation by each letter negates \(H\), so
\[
 K_i=B I+u_iU+v_iV-\gamma A_iH,\qquad A_i=(-1)^i A_0 .
\]
The single deficits are
\[
 D_a=(1-1/a)I+V/a+2H/(ka),\qquad
 D_b=(1-1/b)I+U/b+2H/(kb).
\]
Since the term \(j=i\) in M1 is \(T(d)=0\), M1 at the cut is exactly \([H]D_{d_i}(K_i-\mu_i I_{d_i})=0\). Expanding gives
\[
 \mu_i=-a u_i-(k-2)A_i+(k-1)B\quad(A),
 \qquad
 \mu_i=-b v_i+(k+2)A_i-(k+1)B\quad(B).
\]
For moving a cut past \(N=M(d_i)\), the new weighted relative sum is \(N^{-1}K_iN+\mu_i(HJH^{-1}-J)\) with \(J=N^{-1}M(d_i+1)\): this is obtained by conjugating every old prefix except the first, which instead moves to the end of the word. Thus for \(x_i=a u_i,\ y_i=b v_i\) the recurrence is
\[
 A:(x',y')=(x,-y-2\mu_i),\qquad
 B:(x',y')=(-x-2\mu_i,y).
\]
Set \(s_i=x_i-y_i,\ t_i=x_i+y_i,\epsilon_i=(-1)^i,\eta_i=1\) at A and \(-1\) at B. The preceding formulas give
\[
 s_i+s_{i+1}=-2\gamma d_i(d_i-1)\epsilon_i A_0+4d_iB/k,\qquad
 4\mu_i=-(t_i+t_{i+1})+\eta_i(s_i+s_{i+1}).
\]
Let \(K=\sum_{i:B}\epsilon_i\), an odd, hence nonzero, integer. Write \(S_0=m_Aa(a-1)+m_Bb(b-1)\) and \(D_0=m_Aa(a-1)-m_Bb(b-1)\). Alternating sums of the two equations yield respectively
\[
 \gamma S_0 A_0=2BK,\qquad
 A_0=-(\gamma/2)D_0A_0-kBK.
\]
Consequently \([1+\gamma(D_0+kS_0)/2]A_0=0\); the bracket is positive. Thus \(A_0=B=0\). Now \(s_i=\epsilon_i s_0\); the change in \(x_i\) at B is \(-2s_i\) and at A is zero. Cyclic closure gives \(Ks_0=0\), hence \(x_i=y_i\) is constant and every \(\mu_i=-x_i\). Since \(B=0\), **every \(\mu_i=0\)**. This proof includes \(k=2\) without any length assumption.

## 3. Second moments: local equations

Use the positive \(w_i\) above and \(L_i=\sum_j w_jR_j(2)-zI=cI+u_iU+v_iV+h_iH\) (the \(u,v\) in this section are new coordinates). The scalar coordinate \(c=\sum_j(1-1/d_j)w_j-z\) is constant. The relative increments by two are
\[
 C_a=(1-1/a)I-(k-2)\gamma V-(2k-1)H/(ab),\quad
 C_b=(1-1/b)I-(k+2)\gamma U-(2k+1)H/(ab).
\]
As in §2 the rotation recurrence is
\[
 A:(u',v',h')=(u,-v-2(k-2)\gamma w_i,-h),\quad
 B:(u',v',h')=(-u-2(k+2)\gamma w_i,v,-h).
\]
In particular \(u_i\) is \(-(k+2)\gamma\) times the alternating sum of the B-weights starting with the first B after the cut; \(v_i\) is similarly \(-(k-2)\gamma\) times the alternating A-weights. The coefficient \(h_i\) is minus the ordinary cyclic parity sum of \((2k-1)w_j/(ab)\) at A and \((2k+1)w_j/(ab)\) at B.

Here are explicit local M2 identities, with \(c,u,v,h\) at the cut at the first displayed letter, and \(w,W\) the first and second weights. For a double deficit, when the degree is at least two, the expressions DA and DB vanish:
\[
\begin{split}
 DA&=(1-3/a)h+(2k+3)c/(ab)-(k+2)\gamma u-2(2b-3)w/(a\,ab),\\
 DB&=(1-3/b)h+(2k-3)c/(ab)+(k-2)\gamma v+2(2a-3)w/(b\,ab).
\end{split}
\]
For adjacent distinct deficits (even when the two letters have equal types), put \(P_A=8(k^2+2k-5)/(k^3(k-1)^3)\), \(P_B=8(k^2-2k-5)/(k^3(k+1)^3)\). The four expressions below also vanish:
\[
\begin{split}
 AA&=(1-1/a)h-P_A w+P_A W,\\
 BB&=(1-1/b)h+P_B w-P_B W,\\
 AB&=c/(ab)-u/b+v/a+h
 +8(k-5)w/[k^3(k-1)(k+1)]\\
 &\quad-8(k^2-2k-5)W/[k^3(k-1)(k+1)^2],\\
 BA&=-c/(ab)-u/b+v/a+h
 -8(k+5)w/[k^3(k-1)(k+1)]\\
 &\quad+8(k^2+2k-5)W/[k^3(k-1)^2(k+1)].
\end{split}
\]
For a reproducible derivation, let \(R_0,R_1\) be the relative replacement matrices at the first two positions of degrees \(x,y\), as defined in §2. For the double deficit take \([H]R_0(-2)(L_i-w R_0(2))\). For adjacent deficits take the \(H\)-coordinate of
\[
 R_0(-1)R_1(-1)(L_i-wR_0(2)-WR_1(2))
 +\frac{x+2}{x}wR_0(1)R_1(-1)
 +\frac{y+2}{y}WR_0(-1)R_1(1).
\]
These are exactly M2 after division by \(-2ab\) times the nonzero scalar in \(Q_i\). For example \(R_0(-2)\) is \((1-3/a)I+(k+2)\gamma V+(2k+3)H/(ab)\) at A, or \((1-3/b)I+(k-2)\gamma U+(2k-3)H/(ab)\) at B. The displayed identities follow by multiplication using \(UV=-VU\). No finite word enumeration is involved.

## 4. All k >= 3: diagonal and adjacent equations alone suffice

All double deficits are admissible. At an AA pair subtract the two DA equations using the rotation recurrence; \(u\) is unchanged and \(h\) changes sign. Together with AA this gives a homogeneous 2-by-2 system in \(h,w-W\) of determinant
\[
 -48(k^3-3k^2-6k+12)/(k^4(k-1)^4).
\]
At a BB pair the corresponding determinant is \(-48(k^3+3k^2-6k-12)/(k^4(k+1)^4)\). Both are nonzero for integral \(k\ge3\): the first numerator is negative at 3, positive at 4 and strictly increasing thereafter; the second is positive and increasing from 3. Thus any same-type pair forces \(h_i=0\) at all cuts, and its weights are equal.

For a mixed AB pair eliminate \(u_i,v_i\) from AB using DA at the first cut and DB at the next cut (apply the rotation recurrence). For BA do the symmetric elimination. In both orientations the relation is
\[
 F_c c-F_a w_A+F_b w_B=0,
\]
where
\[
 F_c=\frac{8(2k^2-5)}{k^2(k-2)(k-1)(k+1)(k+2)},\
 F_a=\frac{8(4k^2+3k-13)}{k^3(k-1)^2(k+1)(k+2)},\
 F_b=\frac{8(4k^2-3k-13)}{k^3(k-2)(k-1)(k+1)^2}.
\]
The factors are strictly positive. Since \(c\) is constant, propagating equal-type weights and this mixed-edge relation around the cycle forces common weights \(w_A=X>0,w_B=Y>0\) for the two types. This also applies if the word is strictly alternating: two adjacent mixed relations sharing a vertex force equality of the other weights, so it needs no same-type pair in that case.

The odd counts now imply \(u=-(k+2)\gamma Y,\ v=-(k-2)\gamma X\) at every cut. Choose an AB cut. If the word has a same-type pair, \(h=0\). Otherwise it is alternating with \(m=m_A=m_B\) odd and \(h=-m[(2k-1)X-(2k+1)Y]/(ab)\). In the first case set \(m=0\) in this formula. DA at A, DB at the next B (where \(h\) is negated), and AB give three homogeneous linear equations in \(c,X,Y\). Their determinant is
\[
 \frac{-6144\,[m(k^4-4k^2+6)+3k^2-6]}
 {k^8(k-1)^4(k+1)^4}.
\]
This is nonzero for every \(m\ge0,k\ge3\), since \(k^4-4k^2+6=(k^2-2)^2+2\). Hence \(X=Y=0\), contradiction.

## 5. k=2: binary/four-element lists

Now \(a=1,b=3\), so the A double deficit is not admissible. Use a shortest even counterexample. At \(n=2\) the elementary unequal-pair bound \(|C|\ge |A_0|+|A_1|-3\) holds: the single-edge polynomial \((X-Y)(X+Y)^j\) gives the bound \(|A_0|+|A_1|-2\) for unequal sizes (its target coefficient is nonzero); for equal sizes delete one element first. The singleton case of the deletion bound follows directly. Thus \(n\ge4\).

No two binary positions can be adjacent. If their lists differ their intersection has size at most one. Replacing the edge factor \(X_i-X_{i+1}\) by \(X_i-c_0\), where \(c_0\) is the common color if any, still annihilates all improper assignments. Its top term fixes the state on that edge. The relevant diagonal coefficient is nonzero because the cut product is a nonzero scalar multiple of \(H=\left(\begin{smallmatrix}-3&2\\-6&3\end{smallmatrix}\right)\), a contradiction by interpolation. If the two lists coincide, delete both, join their exterior neighbors and use minimality. The exterior colors of each proper shortened coloring are unequal, so at least one ordering of the deleted binary palette fits; their sum is constant. The excess is unchanged, and the shorter full bound implies the original full bound.

The B double deficit gives \(c=2w_B/3\), so all B-weights equal \(Y>0\); if there are \(m_B\) such positions then \(z=2(m_B-1)Y/3\), hence \(m_B\ge3\). The recurrence now yields \(u=-8Y/3,v=0\) at every cut. AB and BA respectively give \(w_A=5Y/3+h\) at an A cut and the same formula using the next cut's \(h\) for BA. BB gives \(2h/3=0\). If a BB pair occurs all \(h\) vanish; if it does not, the cycle must alternate (there is no AA). In that case the formula for the alternating sum at an A cut is \(h=-m_B(w_A-5Y/3)=-m_B h\), so again \(h=0\). All A-weights are \(5Y/3\), and \(L_i=(2Y/3)I-(8Y/3)U\).

Apply M2 at the first and third positions of any consecutive triple, with \(R_j\) defined by its prefix as before. Let \(D=R_0(-1),F=R_2(-1)\). The requisite \(H\)-coordinate is
\[
 [H]\left(DF(L_i-\sum_{j=0}^2w_jR_j(2))
 +\frac{d_0+2}{d_0} w_0R_0(1)F
 + w_1D R_1(2)F
 +\frac{d_2+2}{d_2}w_2D R_2(1)\right).
\]
Substitution of the fixed weights and the two matrices gives the following exact table for the eight possible local triples:

| degrees | H-coordinate |
|---|---:|
|111,113,131,311|0|
|133,331|8Y/9|
|313,333|8Y/27|

There is a triple with at least two B positions, since there is no AA and there are at least three B positions. Its coordinate is positive, contradiction. This closes \(k=2\) and proves the theorem.

## 6. Which other two-size classes need further work?

For two fixed degrees \(a<b\), a zero trace for any even word requires the trace of some positive power of \(R=M(a)M(b)\) to vanish, since adjacent equal matrices cancel up to scalars. Its determinant is \(ab\) and trace \(t=a+b-(a-b)^2\). If the two eigenvalues have a power sum zero, their ratio \(\zeta\) is a root of unity of even order, and \(t^2/(ab)=2+\zeta+\zeta^{-1}\) is a rational algebraic integer in \([0,4]\). Values 1 and 4 correspond to order 3 and 1 and cannot yield zero; hence a zero trace requires **0, 2, or 3**. The repeated-eigenvalue case likewise cannot give zero. Value 0 is precisely the triangular pair proved above. For \(a=1\), the ratio is \(b(b-3)^2\): \(b=2\) is the already treated binary/ternary class of A111, \(b=3\) is our theorem, and \(b\ge4\) has ratio at least 4. Thus the two-size frontier now consists only of nonbinary degree pairs satisfying \(t^2=2ab\) or \(t^2=3ab\); and of course the unrestricted three-or-more-size problem remains open.

## Reproducibility

[sims/test_anticommuting_sizes39.py](../sims/test_anticommuting_sizes39.py), blob 1d07f42776fe91c592c5d98de167738e8063404c; Python/SymPy 1.14.0 local PASS, with all symbolic relative matrices, moment recurrences, eliminations, determinants, eight triple identities, 120 literal M1 ranks and 102 M2 ranks. The exact test code and push workflow were committed on the reusable branch [ci/agent39 at 0ad6d5e](https://github.com/FlareZ123/sniper/commit/0ad6d5ebe15a3f427b311ac951f39bef1a117375). The uniform proof is analytic, not inferred from those finite short-word tests; the tests provide independent direct matrix multiplication of its algebraic identities. Independent mathematical review and scoped external-priority assessment remain required.
