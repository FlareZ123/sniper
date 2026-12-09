# Eventual exact three-row Schur detection and fractional rounding

Agent 66 — 2026-12-05. Author proof; independent review and external novelty assessment pending.

## Result

Use the notation of [the all-shape fixed-rank theorem](fixed-rank-all-shape-schur-agent66.md): (H(z)=e^{cz}(1+e^{z-T})/(1+e^{-T})), (c>0), (T>T_0=\log((1-p)/p)) for fixed (p\in(0,1)). Let (D_3(c,p)) be the first degree with a negative Schur value among partitions with at most three rows and admissible tilts. Write (C=c(c+1)), (A=6C).

**Theorem.** For all sufficiently large real (c), the first negative degree belongs to ({\lfloor A\rfloor,\lceil A\rceil}). In particular, for all sufficiently large integer (c), the exact value is (6c(c+1)). At either candidate degree, a negative shape exists if and only if the most balanced three-row partition (row lengths differing by at most one) is negative at some admissible tilt. All degrees (n\le A-1) are strictly positive at every real tilt, not just admissible tilts.

There is an exact cubic test for the floor candidate, given below. Away from its transition window, write (f=A-\lfloor A\rfloor) and (n=\lfloor A\rfloor). Define (\kappa_n=3/4) if (3\mid n) and (\kappa_n=1/12) otherwise. Then (D_3=n) for (f<\kappa_n-O(c^{-1})) and (D_3=\lceil A\rceil) for (f>\kappa_n+O(c^{-1})), in the precise sense that some absolute constant times (1/c) bounds the transition error. No uniform effective cutoff in (c) is asserted.

## 1. Localization of hypothetical nonpositive shapes

For a partition of degree (n), pad to three rows and put (x_0=\lambda_3,x_1=\lambda_2+1,x_2=\lambda_1+2), so the nodes are strictly increasing nonnegative integers and their sum is (n+3). Define (r=1+1/c), (\ell=\log r), (\delta=1/(c+1)), (\beta=2\delta-\delta^2), and (q(x)=e^{-T}r^x/(1+e^{-T}r^x)). By the row and column transformations in the rank-three proof, the sign is that of the determinant of rows ((1,u(x),v(x))), where
$$
u=x(1-\delta q),\qquad v=x(x-1)(1-\beta q).
$$
Put (P=q(1-q)) and (R=v-u^2=\delta^2x^2P-x(1-\beta q)). Direct differentiation (using (q'=\ell P)) gives, uniformly for bounded (y=x/c^2\ge0), all real tilts,
$$
u'=1-yP+O(c^{-1}),\quad R'=O(c),\quad v'=2xu'+O(c),\quad
u'v''-u''v'=2+(y^2-6y)P+O(c^{-1}).
$$
These estimates also follow from the exact formulas in the elementary rank-three note.

Fix any constant (K). Consider a sequence of nonpositive shapes at real tilts, (c\to\infty), (n\le6C+K). Pass to a subsequence so that (x_i/c^2\to y_i), with sum at most 6. If all limits differ, scaling columns by (1,c^{-2},c^{-4}) gives a positive Vandermonde limit. If exactly two limits coincide at (y) and the other is (z\ne y), then (2y+z\le6), hence (y\le3). On the paired interval (u') is bounded positively away from zero. The paired secant slope of (v) versus (u), divided by (c^2), tends to (2y), by the derivative estimate above; the cross-cluster secant tends to (y+z). In either ordering the consecutive slopes are strictly increasing and the (u)-nodes are increasing, so the determinant is positive. If all three limits coincide below 2, the displayed Wronskian is uniformly positive on their interval (because (P\le1/4)), as is (u'), again giving positive determinant by strict convexity. Consequently all three limits equal 2.

On this interval (u') is bounded positively below. The difference of consecutive secant slopes of (v=u^2+R) equals
$$
(u(x_2)-u(x_0))+\frac{R(x_2)-R(x_1)}{u(x_2)-u(x_1)}
-\frac{R(x_1)-R(x_0)}{u(x_1)-u(x_0)}.
$$
The two correction terms are (O(c)). Thus the span of any such nonpositive sequence is (O(c)). In fact it is (o(c)): set (m=(n+3)/3), (h_i=(x_i-m)/c). If the scaled span does not tend to zero, pass to finite limits (H_i) with at least two distinct, and (q(m)\to q_*\in[0,1]). The centered column basis from the fixed-rank proof tends in (C^2), uniformly on bounded real intervals, to
$$
1,\quad h-2Q(h),\quad h^2-4hQ(h)+4Q(h),
\qquad Q(h)=\frac{q_*e^h}{1-q_*+q_*e^h}.
$$
Indeed the centered generating function tends to (e^{hs}[(1-Q(h))+Q(h)e^{-2s}]); its derivatives converge locally uniformly, including the endpoints (q_*=0,1), by the explicit logistic formula and the Taylor expansion of the powers used in that proof. The first nonconstant column has derivative (1-2Q(1-Q)\ge1/2); the Wronskian of the three columns is (2-8Q(1-Q)=8(Q-1/2)^2), positive except at at most one point. Hence the last column as a function of the middle is strictly convex, with strictly increasing derivative on any nontrivial interval. For three distinct limiting nodes the two secants are strictly ordered; for one repeated pair its secant converges to the derivative at the repeated point and is strictly ordered with the other secant. Uniform (C^1) convergence and the lower derivative bound justify this even when the pair spacing tends to zero. This contradicts nonpositivity. We have proved
$$
m/c^2\to2,\qquad L=\max_i|x_i-m|=o(c)
	ag{1}
$$
for every sequence of hypothetical nonpositive shapes with (n\le6C+K).

## 2. A cubic and its variance correction

Write (t_i=x_i-m), (S_2=\sum_i t_i^2), (V=\prod_{i<j}(x_j-x_i)>0), and set (s=e^{-T}r^{m-1}>0). Before dividing by the positive factors (1+e^{-T}r^{x_i}), the determinant rows are
$$
(1+w_i,\ x_i(1+w_i/r),\ x_i(x_i-1)(1+w_i/r^2)),\quad w_i=s r^{t_i+1}.
$$
Dividing by (V) gives the exact normalized cubic
$$
P_x(s)=1+B_xs+E_xs^2+s^3.
	ag{2}
$$
The constant and cubic coefficients follow from the Vandermonde determinant and (\sum t_i=0). Let (D(f)=\sum_i f(t_i)/\prod_{j\ne i}(t_i-t_j)) denote second divided difference. Define
$$
\begin{array}{lll}
A_0=\delta m^2+(1-\delta)m,& A_1=(-3+2\delta)m+1-\delta,& A_2=-(3-\delta),\\
B_0=(r-1)m^2-rm,& B_1=(3+2(r-1))m-r,& B_2=3+(r-1).
\end{array}
$$
Then exact expansion in the row choices gives
$$
B_x=r\sum_i e^{\ell t_i}+(r-1)\sum_{j=0}^2A_jD(t^je^{\ell t}),\qquad
E_x=r^{-1}\sum_i e^{-\ell t_i}+\delta\sum_{j=0}^2B_jD(t^je^{-\ell t}).
	ag{3}
$$
For verification, replacing row (i) of the pure lower-atom Vandermonde by its upper-atom row changes the normalized determinant to
$$
\frac{(x_i/r-x_j)(x_i/r-x_k)+\delta x_i/r}{(x_i-x_j)(x_i-x_k)}
=1+\frac{\delta[(3m+1-\delta)x_i-(3-\delta)x_i^2]}{(x_i-x_j)(x_i-x_k)}.
$$
For two upper rows, factor (r^{-3}) from the columns and regard the remaining lower row (i) as ((1,rx_i,r^2x_i(x_i-1))). Its ratio is
$$
1+\frac{(r-1)[(3+r-1)x_i^2-(3m+r)x_i]}{(x_i-x_j)(x_i-x_k)}.
$$
Multiplying by the corresponding (w_i) or (w_jw_k) proves (3).

For distinct real (t_i) summing to zero, (D(t^j)=0) for (j<2), and (D(t^j)=h_{j-2}(t_0,t_1,t_2)) for (j\ge2), where (h_a) is complete homogeneous. This follows by the partial-fraction expansion of (z^2/\prod_i(1-t_i z)). In particular (h_1=0,h_2=S_2/2), and (|h_a|\le\binom{a+2}{2}L^a). Taylor expansions for (\ell L=o(1)) therefore give
$$
\begin{split}
\sum e^{\pm\ell t_i}&=3+\ell^2 S_2/2+O(\ell^3L^3),\\
D(e^{\pm\ell t})&=\ell^2/2+\ell^4 S_2/48+O(\ell^5L^3),\\
D(te^{\pm\ell t})&=\pm\ell\pm\ell^3S_2/12+O(\ell^4L^3),\\
D(t^2e^{\pm\ell t})&=1+\ell^2 S_2/4+O(\ell^3L^3).
\end{split}
$$
All error bounds here are uniform once (|\ell|L\le1), by the bound on (h_a) and the factorial denominators. In the range (1), substitution gives
$$
B_x=\overline B(c,m)+b_+S_2+O(L^3/c^3),\quad
E_x=\overline E(c,m)+b_-S_2+O(L^3/c^3)
	ag{4}
$$
with shape-independent constant terms and
$$
\begin{split}
b_+&=r\ell^2/2+(r-1)(A_0\ell^4/48+A_1\ell^3/12+A_2\ell^2/4),\\
b_-&=r^{-1}\ell^2/2+\delta(B_0\ell^4/48-B_1\ell^3/12+B_2\ell^2/4).
\end{split}
$$
Since (m/c^2\to2) and (c\ell\to1), both (c^2b_\pm\to1/2+4/48-6/12=1/12). If (n=6C+O(1)), this improves to (c^2b_\pm=1/12+O(c^{-1})).

For integer nodes let their two gaps be (a,b\ge1). Their variance is (S_2=2(a^2+ab+b^2)/3); also (n\equiv 2a+b\pmod3). At fixed degree the balanced partition has the minimal variance (S_2^*=2) for (n\equiv0\pmod3), otherwise (14/3), with the unique respective gap patterns ((1,1),(1,2),(2,1)). Every other pattern has (S_2\ge8), hence (S_2-S_2^*\ge(5/12)S_2). The error in comparing (4) with the balanced partition is (O((L^3+1)/c^3)=o(S_2/c^2)), since (L^2\le S_2). Thus along any hypothetical nonpositive sequence of nonbalanced shapes, eventually BOTH coefficients strictly exceed their balanced counterparts. Similarly both coefficients exceed those of the real-node comparison triple (m-1,m,m+1) (variance 2), except when the shape already has those nodes. This comparison is conditional on (1); it is not asserted for arbitrary far-separated positive shapes.

By contradiction, for each fixed (K) and all sufficiently large (c), every nonpositive shape of degree (n\le6C+K) is either balanced or has strictly larger coefficients than the balanced shape at that degree. The same assertion holds with the real-node comparison triple replacing the balanced shape. Since the tilt variable (s) depends on (c,n,T) alone, a nonpositive shape implies a nonpositive balanced shape at exactly the same tilt.

## 3. Exclusion through (6C-1)

For the real-node comparison triple, put (k=m-1=n/3), (y=k/C), (d_r=y(r-r^{-1})). Direct expansion of (2) gives
$$
B_R=(y^2-6y+6+d_r)/2,\quad E_R=(y^2-6y+6-d_r)/2.
$$
This is the rectangular cubic identity (also established by Agent 75); the formula is polynomial in (k) at fixed (r), so extends to real (k). Setting (w=(s-1)/(s+1)\in(-1,1)), the cubic sign is that of
$$
G_R(w)=\frac{2P_R(s)}{s(1+s)}=y^2-6y+\frac{8}{1-w^2}-d_rw.
$$
For (0\le n\le6C-1), (0\le y\le2-1/(3C)). Completing the square using (8/(1-w^2)\ge8+8w^2) and ((r-r^{-1})^2=4/C+1/C^2), we have
$$
G_R(w)\ge(y-2)(y-4)-d_r^2/32
\ge\frac{1}{6C}-\frac{1}{72C^2}>0
$$
for sufficiently large (c). Any hypothetical nonpositive shape in this degree range would, by Section 2, give a nonpositive comparison cubic, contradiction. Thus all these degrees are positive for every real tilt.

## 4. Upper bound, exact rounding and cubic decision

For a candidate degree (n=6C+\sigma), (|\sigma|\le1), compare its balanced cubic to the real-node cubic using (4) with bounded (L):
$$
B_x-B_R=E_x-E_R=(S_2^*-2)/(12c^2)+O(c^{-3}).
$$
The notation means each difference has that same expansion, not exact equality between the differences. Consequently
$$
G_x(w)=8/(1-w^2)-6+B_x+E_x+(E_x-B_x)w
=G_R(w)+(S_2^*-2)/(6c^2)+O(c^{-3})
$$
uniformly on ((-1,1)). The minimum of (G_R) is bounded below by the completed square and above by its value at (w=d_r/16); the gap of these bounds is (O(c^{-4})). With (y=2+\sigma/(3C)), we obtain
$$
c^2\min_w G_x(w)=-2\sigma/3-1/2+(S_2^*-2)/6+O(c^{-1}).
	ag{5}
$$
For the ceiling candidate (0\le\sigma<1), the right side is at most (-1/18+O(c^{-1})), and the actual evaluation at (w=d_r/16=O(1/c)) already gives strict negativity. Its tilt (T=(n/3)\ell-\log s\to+\infty), hence admissible for each fixed (p). Together with Section 3, this proves the two-candidate theorem, including integer (A). For the floor candidate (\sigma=-f), (5) equals (2(f-\kappa_n)/3+O(c^{-1})) with the thresholds stated above. This establishes the rounding away from the shrinking critical windows.

For an exact decision even inside the windows, compute the balanced cubic (2) from the original row determinant or (3). A cubic (1+B s+E s^2+s^3) is negative somewhere on (s>0) exactly when
$$
\Delta=B^2 E^2-4B^3-4E^3-27+18BE>0,\qquad (B<0\ \text{or}\ E<0).
$$
Indeed a negative value forces two distinct positive roots and one negative root; conversely positive discriminant gives three distinct real roots, with negative product. All three are negative precisely in the excluded case of nonnegative (B,E) (all-negative roots give strictly positive coefficients, and nonnegative coefficients preclude positive roots). Repeated roots cannot produce a negative interval on the positive axis with positive endpoints. At the balanced candidates (B,E\to-1), and any negative (s) tends to 1: bounded coefficients keep negative points uniformly away from zero and infinity, and the limit cubic ((s-1)^2(s+1)) is positive except at 1 on that domain. Thus any negative point is eventually admissible. By the conditional dominance in Section 2 this test determines the first degree: if the floor cubic passes it, return the floor, otherwise return the ceiling (the integer case already follows).

## Scope

This proves an eventual exact rank-three result for every fixed Bernoulli weight, with a precise real-shift rounding law, strengthening the earlier leading-order result. It does not provide an effective cutoff or establish equality for every integer (c); finite small-shift exceptions or a universal integer theorem are separate questions. It does not resolve higher-rank finite rounding, simultaneous growing ranks, or the original all-shape linear detection frontier.

## Exact arithmetic diagnostic

[sims/rank_three_eventual_rounding_agent66.py](../sims/rank_three_eventual_rounding_agent66.py) independently compares the eight row-choice determinant expansion to the row-replacement divided-difference formula on 1,575 rational examples. All passed. It then tests the exact discriminant of the balanced floor and ceiling cubics at 14 rational shifts between 10 and 100.1, including both floor and ceiling outcomes; every ceiling cubic is negative and every balanced cubic one degree below the floor is nonnegative. These finite checks illustrate the proof, not an all-shape finite census. All arithmetic is rational; no numerical root solver is used.
