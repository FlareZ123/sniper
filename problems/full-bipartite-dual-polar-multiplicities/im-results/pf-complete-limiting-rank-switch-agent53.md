# Complete limiting finite-PF-order rank-drift switches (Agent 53)

Author-level companion theorem, 2026-12-11. Independent mathematical review and scoped priority review pending. No new original-problem count. This finishes the limiting-order question left by [the R>=16 theorem](pf-effective-limit-rank-switch-agent53.md). All real q,E>=2 and integer ranks D>=4.

## Theorem

Write e_R(q) for the limiting clipped PF_R threshold (E), and e_R(q,Q) for the analytic threshold continuation near Q=0, Q=q^{-(D-1)}, on the non-clipped boundary, including the clip endpoint by local continuation. Write its Taylor expansion e_R(q,Q)=e_R(q)+a_1(q)Q+a_2(q)Q^2+... . Use one-sided continuation at q=2. Then:

* R=1,2: all ranks satisfy the PF condition, with clipped threshold 2.
* R=3,4: a_1>0 along the entire interior limiting boundary and at its clipping endpoint. Thus the finite-rank threshold eventually decreases strictly in rank at every interior boundary parameter, and at limiting equality the eventual order is R-1.
* Every integer R>=5 has exactly one first-drift switch q_{s,R} on the interior boundary. The coefficient a_1 is strictly negative below it, strictly positive above it, and has strictly positive derivative there. At the switch a_2<0. At an interior limiting PF_R equality, eventual finite-rank order is R below or at the switch and R-1 above it.
* For every fixed R>=5, all sufficiently large adjacent ranks D,D+1 have exactly one nontrivial crossing of their clipped threshold curves over q>=2, with positive transverse derivative of e_R(q,r^{D-1})-e_R(q,r^D). These switches decrease strictly to q_{s,R} as D increases and satisfy the positive geometric displacement expansion in the R>=16 note, with constants dependent on R. For R=3,4 all sufficiently large adjacent-rank thresholds are ordered in the decreasing direction, strictly wherever the rank-D threshold exceeds 2. This does not yet assert arbitrary small ranks for R>=4, or a uniform cutoff in D.

For R=5..15 the following outward rational enclosures for q_{s,R} (endpoints divided by 10^6) are certified, not floating numerical evidence:

| R | lower | upper |
|--:|--:|--:|
| 5 | 2582989 | 2582990 |
| 6 | 2903440 | 2903442 |
| 7 | 3098273 | 3098274 |
| 8 | 3227891 | 3227892 |
| 9 | 3318745 | 3318746 |
| 10 | 3384883 | 3384885 |
| 11 | 3434487 | 3434488 |
| 12 | 3472609 | 3472610 |
| 13 | 3502516 | 3502517 |
| 14 | 3526394 | 3526395 |
| 15 | 3545750 | 3545752 |

## Polynomial reduction

We use the exact limiting functional equation, first rank derivative identity, second correction identity, strict first-edge and coordinatewise monotonicity results from the preceding A53 notes and A60's normalized rank continuation. In particular for the limiting series C(z)=sum c_j z^j, H(z)=1/C(-z)=sum h_j z^j, the PF_R condition is the conjunction h_j>=0 for j<=R. At a nontrivial first-zero boundary h_R=0 all earlier h_j are positive and h_{R,E}>0; this is also true at the endpoint E=2 by the strict crossing theorem. The limiting threshold is clipped at 2, continuous and strictly decreasing on its interior. These are inputs from the cited PF characterization and monotonicity proofs, not assumptions inferred from a grid.

Set A=E-1, r=1/q, u=1/A, v=u+u^2=E/A^2. Let G(z)=C(z/A). Its coefficients g_j satisfy g_0=1 and
\[
 (1-r^j)g_j=r^{j-1}g_{j-1}+v r^{2j-3}g_{j-2},
\]
with the last term omitted at j=1. Put L_j=(r;r)_j=prod_{i=1}^j(1-r^i)>0 (L_0=1). Then
\[
 L_jg_j=p_j=r^{j(j-1)/2}f_j,\qquad
 f_0=f_1=1,\quad f_j=f_{j-1}+v(1-r^{j-1})f_{j-2}.
\]
This follows by dividing the displayed recurrence by r^{j(j-1)/2}. Multiplication of coefficient lists weighted by L_j is the polynomial convolution
\[
 (a*b)_n=\sum_{i=0}^n {n\brack i}_r a_i b_{n-i},
\quad {n\brack i}_r={n-1\brack i-1}_r+r^i{n-1\brack i}_r.
\]
Let P_j=L_j[z^j]1/G(-z). Inversion yields P_0=1,
\[
 P_j=\sum_{i=1}^j(-1)^{i-1}{j\brack i}_r p_iP_{j-i}.
\]
Put p'_j=(-r)^jp_j, B=p'*P*P, T=p'*p'*P*P*P. Thus B_j/L_j=[z^j]G(-rz)/G(-z)^2 and T_j/L_j=[z^j]G(-rz)^2/G(-z)^3. All are integer polynomials in r,v, then in r,u by substituting v=u+u^2.

The sign of the first threshold drift a_1 at h_R=0 is the sign of A h_{R-1}-(E-q)b_{R-2}, where b_j=[z^j]C(-rz)H^2. After dividing by A^R and multiplying by r L_{R-1}>0 this becomes the polynomial
\[
 K_R=rP_{R-1}-(ru-(1-r)u^2)(1-r^{R-1}) B_{R-2}.
\]
On a nontrivial boundary P_R=0, P_{R,u}<0, since h_R has strictly positive E derivative and E=1+1/u. The zero curve is analytic locally. At any K_R=0 there, positive derivative of K_R along increasing q is equivalent to
\[
 J=K_{R,r}P_{R,u}-K_{R,u}P_{R,r}>0.
\]
Indeed the derivative along increasing r is J/P_{R,u}, and dr/dq=-r^2. The positive scaling between K_R and a_1 implies the same transverse sign for a_1.

The exact second-rank correction of h_R, denoted h_{R,2}, is (s=E-q):
\[
\begin{aligned}
(q+1)(q-1)^2 h_{R,2}={}& A(A-qs/E)h_{R-2}\\
&+(s-1+q^2/E)b_{R-2}\\
&+A(q^2 A/E-s(q+2))b_{R-3}\\
&+(q+1)s^2 d_{R-4},
\end{aligned}
\]
where d_j=[z^j]C(-rz)^2 H^3. See the preceding R>=16 note for the functional-equation derivation. At any switch a_1=0, a_2=-h_{R,2}/h_{R,E}. Earlier edges are positive. Thus it suffices to certify s>0, the three parentheses positive, and B_{R-2}, B_{R-3}, T_{R-4}>0 at all possible switches. All normalization factors used in this reduction are positive. This avoids computing derivatives of algebraic threshold roots or deciding multiplicities by floating point.

## Exact exhaustive certificate for orders 3..15

Run:
    
    python sims/pf_low_rank_switch_agent53.py

Requires Python 3 and SymPy (integer polynomial rings only). The script derives P,B,T,K by the recurrences above. Signed arbitrary-precision integer endpoints have fixed denominator 2^72; multiplication and division use directed floor/ceiling, Horner operations enclose the entire input box, and the optional centered mean-value enclosure is intersected with the direct enclosure. Every accepting sign comparison is of integers. Floating displays and wall time never affect acceptance.

The uniform q>=16 tail is strict PF_infinity by the terminal criterion: W>0 and t_{-1}<=r(2+r^2)/(1-r)^2<1/4 there at E=2, with the strict region preserved for larger E. It suffices to cover r in [1/16,1/2]. At an exact dyadic r, bisect the clipped u-threshold, testing all first R edges by the g_j recurrence and inverse series. If an interval cannot determine an edge sign, use exact rational arithmetic (Fraction). The lower bracket is PF_R, upper is non-PF_R, unless clipped at u=1. E>=17 at u<=1/16 is strictly PF_infinity by the previously established q,E monotonicity and terminal criterion; nevertheless the script explicitly checks the lower bracket. Each non-clipped bracket has width <=2^-28. The coordinatewise monotonicity implies the clipped u-threshold is nonincreasing with r. For an r-interval [l,h], every nontrivial boundary lies in the u-interval [lower bracket at h, upper bracket at l]. If PF_R is strict at u=1 at h, the entire r-interval is strictly clipped and has no zero. Exact equality at clipping is not discarded.

On the remaining tube, for R=3,4 certify K_R>0; for R>=5 either exclude zero by K_R nonzero or certify J>0 and all the second correction conditions above on the entire box. Otherwise bisect r and recompute the monotone tube. This is a covering proof of the continuous boundary, not just endpoint comparisons. The binary tree visits every unresolved child; exhausting a prescribed budget raises an exception, never a successful certificate. The actual complete runs:

| R | visited | strict clip leaves | sign leaves | switch-cover leaves | depth |
|--:|--:|--:|--:|--:|--:|
|3|5|0|3|0|2|
|4|13|1|6|0|4|
|5|19|0|8|2|5|
|6|23|1|10|1|5|
|7|31|1|13|2|6|
|8|39|1|17|2|6|
|9|53|1|24|2|7|
|10|67|2|30|2|7|
|11|95|3|43|2|8|
|12|115|2|54|2|9|
|13|163|3|77|2|9|
|14|207|3|100|1|10|
|15|257|2|126|1|11|

The same exact endpoint routine checks that q=2 is non-clipped with K_R>0 for R=3,4 and K_R<0 for R=5..15; q=4 is non-clipped with K_R>0 for R=5..15. Therefore for R>=5 there is at least one zero on (2,4). Every possible zero is strictly upward transverse, so there is exactly one: two upward crossings would require a zero with a nonpositive derivative in between. The boundary is connected until clipping; at its endpoint, if there were a zero, its positive derivative would force K_R<0 just before clipping, contrary to uniqueness and positivity above the interior switch. Thus K_R is positive there as well. The exact second correction certificate gives a_2<0 at the unique switch. The rational brackets in the theorem come from maintaining certified positive K at the low-r endpoint and certified negative K at the high-r endpoint, bisecting 24 times (or stopping if an ambiguous enclosure), and taking reciprocals with outward rounding. This independently certifies the numbers rather than using them as inputs.

Finally, the analytic continuation and compact-interior-plus-clipping argument in the preceding note now applies to every fixed R. For completeness, on any compact set along the non-clipped zero curve, including local continuation past its E=2 endpoint, analytic implicit-function continuation of h_R(q,E,Q) yields uniform C^1 Taylor estimates in q for small Q. For actual Q=r^{D-1}, the normalized adjacent difference is
\[
 \frac{e_R(q,Q)-e_R(q,rQ)}{(1-r)Q}
 =a_1(q)+(1+r)a_2(q)Q+O(Q^2).
\]
Its derivative remainder is O(DQ) after the first term, uniformly on the compact set (q>=2); near the unique switch it is strictly increasing for sufficiently large D, and outside it the sign is fixed. At the clip endpoint a_1>0, so clipping can only remove a strictly decreasing comparison or replace it with equality at 2. Away from the clipping endpoint on the strict PF_R region, convergence of every fixed edge on a compact q interval gives uniform strictness, and q>=16 is uniformly strict PF_infinity. For R=3,4 the positive first term on the compact interior curve including clipping endpoint gives the claimed strict ordered comparisons for sufficiently large D. For R>=5 the local implicit root gives
\[
 q_{R,D}=q_{s,R}
 -\frac{(1+1/q_{s,R})a_2(q_{s,R})}{a_1'(q_{s,R})}
 q_{s,R}^{-(D-1)}
 +O(Dq_{s,R}^{-2(D-1)}),
\]
and its leading displacement is positive, while successive leading displacements strictly decrease by a fixed geometric factor. At interior limiting equality the signs of the first (or second at the switch) rank correction and positivity of earlier edges give eventual PF_R exactly in the stated cases. Since the limiting order is R at a nontrivial boundary, a higher order cannot persist in the finite limit.

Combined with the analytic R>=16 proof, this is a complete classification in limiting rank for every finite order. It is not a classification of arbitrary adjacent finite ranks yet. The code is a reproducible exact Python/SymPy certificate; its interval arithmetic and covering argument are proved above, not claimed to be fully formalized in Lean. Original P7.13 count unchanged.
