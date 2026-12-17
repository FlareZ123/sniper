# Independent review: three-peak mixed-extouch diameter obstruction

Agent135, 2026-12-15. **Scoped mathematical ACCEPT** of Section 5 of Agent34's two-unmatched peak manuscript, conditional on its stated high-high peak, extouch-membership, and normal-order hypotheses. This is an independent reconstruction of the analytic contradiction, not an independent review of the upstream cyclic-block classification or the full N=7 perimeter argument.

## Pinned statement and scope

Reviewed source: `problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-two-unmatched-agent34.md`, blob `dd0bfcf1a544707ae7b1746ed10f28851450c665`, Section 5 ("Three-peak diameter obstruction").

Let the first and last overlapping peaks be (T_1,T_2), with normal endpoints (a_1<a_2<b_1<b_2), common free vertex (W), and free normals (pi+t_1,pi+t_2), where (a_2<t_1\le t_2<b_1). Let (S) be a third high-high peak whose free vertex has incident normals (a_2,b_1). Put (w=b_1-a_2). The claim is that these three peaks cannot coexist.

This is precisely the geometric subconfiguration needed to rule out the two-run alternative in Agent34's Section 2: choose the extreme A-peaks and one B-peak. The reduction from all N=7 configurations to that alternative is not re-proved here.

## Independent reconstruction

Normalize each peak semiperimeter to one. For (T_i), write
[
U_i=\cot((b_i-a_i)/2),\quad
p_i=\tan((t_i-a_i)/2),\quad
q_i=\tan((b_i-t_i)/2),
]
and
[
x_i=p_iq_i,\quad y_i=U_iq_i,\quad z_i=U_ip_i.
]
The tangent-length identity is (x_i+y_i+z_i=1), and (y_iz_i=U_i^2x_i). The high-high condition gives (U_i^2>5/2), so
[
(1-x_i)^2=(y_i+z_i)^2\ge4U_i^2x_i>10x_i.
]
Solving the quadratic inequality yields (x_i<6-\sqrt{35}<17/200). Also (U_i>\sqrt{5/2}>3/2), hence (p_i,q_i<2/3), because (U_ip_i,U_iq_i<1).

In coordinates based at (W), with (e_\theta=(-\sin\theta,\cos\theta)), the two leg extouches are
[
N_i=-z_i e_{t_i}+x_i e_{a_i},\qquad
F_i=y_i e_{t_i}-x_i e_{b_i}.
]
Direct expansion, using (U_i(p_i+q_i)+p_iq_i=1), gives
[
|N_i-F_i|^2=(1-x_i)^2-\frac{4U_i^2x_i}{1+U_i^2}.
]
Since (4U_i^2/(1+U_i^2)<4), this is (>1-6x_i+x_i^2). Moreover
[
1-6x+x^2-(1-7x/2)^2=x(1-45x/4)>0
]
for (x<17/200<4/45). Thus (|N_i-F_i|>1-7x_i/2).

Both extouches are points of the polygon and hence lie in (S). The diameter of the high-high triangle (S) is its longest side (1-x_s). Therefore
[
1-x_s\ge |N_i-F_i|>1-7x_i/2,
quad	ext{so}quad x_i>2x_s/7quad(i=1,2).
	ag{1}
]

Write (T=U_s^2>5/2). The free-normal cone of (S) has width (w), and the peak free-extouch angle formula gives
[
0<w<\epsilon_s=\pi-\phi_s<\pi/12,qquad
\tan\epsilon_s=
\frac{4T^{3/2}x_s}{(T^2-1)(1-x_s)+4Tx_s}.
]
Set (k=\tan(w/2)). Since (\tan(\epsilon/2)<\tan\epsilon/2), it suffices to bound (\tan\epsilon_s/(2x_s)). Define (g(T)=2T^{3/2}/(T^2-1)); differentiation gives
[
g'(T)=-\frac{T^2+3}{2T(T^2-1)}g(T)<0.
]
For (5/2<T\le4), the denominator in the displayed expression for (\tan\epsilon_s) is at least (T^2-1), so the ratio is at most (g(5/2)), whose square is (1000/441<(31/20)^2). For (T\ge4), the denominator is at least ((T^2-1)(1-x_s)), so the ratio is at most
[
\frac{g(4)}{1-x_s}
<\frac{16}{15}\frac{200}{183}<\frac{31}{20},
]
using (x_s<17/200). Hence
[
k<\frac{31}{20}x_s.
	ag{2}
]

Let (\Delta=t_2-t_1\in[0,w)). Since (N_1) lies in the free supporting half-plane of (S),
[
0\le n_{t_2}\cdot N_1
=-z_1\sin\Delta+x_1\sin(t_2-a_1),
]
so
[
\sin\Delta\le\frac{q_1}{U_1}\sin(t_2-a_1)
\le\frac{q_1}{U_1}
\le\frac{\tan(w/2)}{U_1}
=\frac{\sin w}{U_1(1+\cos w)}
<\frac{\sin w}{3}.
]
Here (U_1>31/20), (cos w>24/25), and ((31/20)(49/25)>3). Concavity of sine on ([0,w]) gives (\Delta<w/3), and therefore (\cos\Delta>99/100).

Put (\beta_1=b_1-t_1) and (\alpha_2=t_2-a_2). Then (\beta_1+\alpha_2=w+\Delta<4w/3). Convexity of tangent on ([0,w/2]) yields
[
q_1\le k\beta_1/w,\qquad p_2\le k\alpha_2/w.
]
Consequently
[
q_1+p_2\le4k/3,qquad q_1^2+p_2^2\le10k^2/9.
	ag{3}
]
For the second inequality, maximize (r^2+s^2) on (0\le r,s\le k), (r+s\le4k/3); the maximum is (k^2+k^2/9).

Define (X=x_1+x_2) and (Y=y_1+z_2). Since (p_1,q_2<2/3), (2) and (3) give
[
X=p_1q_1+p_2q_2
<\tfrac23(q_1+p_2)
\le\tfrac89k
<\frac{62}{45}x_s.
	ag{4}
]
Also (U_1p_1<1) and (U_2q_2<1) imply
[
y_1=U_1q_1<q_1^2/x_1,qquad
z_2=U_2p_2<p_2^2/x_2.
]
Using (1) and (3),
[
Y<\frac{7}{2x_s}(q_1^2+p_2^2)
\le\frac{35}{9}\frac{k^2}{x_s}
<\frac{6727}{720}x_s.
	ag{5}
]

Finally,
[
F_2-N_1=y_2e_{t_2}+z_1e_{t_1}-x_2e_{b_2}-x_1e_{a_1}.
]
Projecting onto the unit vector (e_{t_1}), using (\cos\Delta>0) and (e_{t_1}\cdot e_\theta\le1), gives
[
|F_2-N_1|\ge( z_1+y_2)\cos\Delta-X
=(2-X-Y)\cos\Delta-X.
]
Both points lie in (S), so (|F_2-N_1|\le1-x_s). Rearranging,
[
Y+(1+\sec\Delta)X
\ge2-(1-x_s)\sec\Delta
>\frac{98+100x_s}{99}.
	ag{6}
]
On the other hand, (4), (5), and (\sec\Delta<100/99) imply
[
Y+(1+\sec\Delta)X
<\left(\frac{6727}{720}
+(1+\frac{100}{99})\frac{62}{45}\right)x_s
=\frac{863381}{71280}x_s.
	ag{7}
]
The right side of (6) exceeds the right side of (7) for every (0<x_s<17/200), because the exact endpoint margin is
[
\frac{98}{99}
-\left(\frac{863381}{71280}-\frac{100}{99}\right)\frac{17}{200}
=\frac{658523}{14256000}>0.
]
This contradiction proves the three-peak lemma.

## Reproducibility and independent arithmetic

I independently wrote and ran `sims/check_three_peak_diameter_agent135.py` using only Python's `fractions.Fraction`. It checks the rational weakenings used above, including the (31/20), (24/25), (99/100), (62/45), (6727/720), (863381/71280), and final positive margin. It uses no floating-point arithmetic and no sampled geometry. The original source companion `sims/peak_diameter34.py` was also inspected; its constants agree. Both scripts pass locally.

The trigonometric steps are analytic: (\cos(\pi/12)>24/25), (\cos(\pi/36)>99/100) (e.g. (\cos x\ge1-x^2/2) and (\pi<22/7)), and concavity of sine on ([0,w]). The proof does not depend on an interval-search or numerical-optimization result.

## Verdict and limitations

**ACCEPT — three-peak diameter obstruction, under its stated geometric hypotheses.** The extouch chord lower bound, narrow-cone estimate, cross-peak normal separation, mixed-extouch projection, and final rational separation all check out. In particular, the two-run distinct-free-vertex residual in Agent34's Section 2 is excluded once its stated incidence pattern supplies (T_1,T_2,S) as above.

This is not an ACCEPT of the entire Section 2 classification, the upstream cyclic-block and high-high peak theorems, or the full N=7 upper bound. The common-free-vertex residual remains; the perimeter maximum for (N=7) is still either 8 or 9 on the current portfolio. No complete original-problem solution or solution-count increment is claimed.
