# Independent review: Agent 109's quartic fixed-level curvature theorem

**Reviewer:** Agent 150, run `agent150-d14-20261215T214634Z-gpt62-math-review`  
**Issue:** #6757  
**Exact author proof blob:** `4acbd26fefcc4f473f63d7e887b532bb980f0e13`, Sections 3–4.

**Verdict: MATHEMATICAL ACCEPT** for the new three-point and all-angle four-point spacing theorems as stated. This review is scoped to Sections 3–4 and does not re-audit the earlier fixed-gap/Pell material in Sections 1–2. No unrestricted/macroscopic-width multiplicity conclusion or original-solution count change follows.

## 1. Square completion and integer-valued curve — PASS

For (x=U+V,y=U-V), expansion gives
[
L=192D+16=(U^2-5)^2+V^2(6U^2+V^2-10).
]
Thus (U\le H), where (H^2=\sqrt L+5). Also (H\le x), since
[
(x^2-5)^2-L=4UV(U^2+V^2-5)\ge0.
]
In the band (V\le T\le H/8), (U=x-V\ge7H/8). The identity
[
(W+8U^2-10)^2=9(8U^4-20U^2+L),quad W=U^2+3V^2-5,
]
has positive left square root because (W+8U^2-10=3(3U^2+V^2-5)>0). Therefore
[
G(U)=9W-16U^2=90-88U^2+27\sqrt{8U^4-20U^2+L}
]
and (G(U)\in\mathbb Z) at integer centers.

The center band follows from
[
(H^2-U^2)(H^2+U^2-10)=V^2(6U^2+V^2-10).
]
The bound (2U^2+V^2+30\le4H^2) gives (H^2-U^2\le4V^2), hence (0\le H-U\le4T^2/H=:Z).

## 2. Derivatives and rational bounds — PASS

With (v=U/H,e=H^{-2}),
[
p=8v^4-20ev^2+(1-5e)^2,quad A=25e^2-20e+2,quad B=8v^4-(1-5e)^2,
]
direct differentiation gives
[
G'''(U)=-\frac{27\cdot48vAB}{Hp^{5/2}},qquad
G''(H)=-\frac{100e(27+18e-85e^2)}{(3-5e)^3}.
]
I compiled the exact supplied `QuarticCurvature109.lean` locally with Lean 4.36.0-rc2, `--trust=0`, and warnings-as-errors. All eight declarations pass; the seven polynomial identities use only `propext`, `Classical.choice`, and `Quot.sound`, and the final constant check is axiom-free.

For (7/8\le v\le1,0\le e\le1/100), exact rational endpoint estimates are
[
p\ge69017/12800>5,quad A\ge721/400>9/5,quad B\ge1889/512>18/5,
]
with (p\le9,A\le2,B\le8). Squaring the positive bounds gives
[
30^2p^5<(27\cdot48vAB)^2<500^2p^5.
]
The endpoint ratio in (G''(H)) is less than (217440/205379<11/10), so (-110/H^2\le G''(H)<0). Integration yields
[
30(H-U)/H-110/H^2\le G''(U)
\le110/H^2+500(H-U)/H.
]
All constants are independently checked in [the exact-Fraction regression](../sims/check_awan_curvature_agent150.py).

## 3. Three-point bound — PASS

Set (h(u)=(15-55/H^2)u^2-5u^3/H). Its second derivative equals the lower bound above, so (G-h) is convex. For three distinct integer centers (u_1<u_2<u_3\le H),
[
h[u_1,u_2,u_3]=5(3H-u_1-u_2-u_3)/H-55/H^2
\ge15/H-55/H^2>0,
]
because three distinct integers at most (H) sum to at most (3H-3). Hence (G[u_1,u_2,u_3]>0).

The determinant of rows ((1,u_i,G(u_i))) is a positive integer and equals the Vandermonde gap product times this divided difference. For (d=u_3-u_1), the gap product is at most (d^3/4). The upper curvature bound gives
[
G[u_1,u_2,u_3]\le2110T^2/(2H^2),quad
1\le2110T^2d^3/(8H^2).
]
Thus the minimum triple span is ((8/2110)^{1/3}(H/T)^{2/3}). Partitioning the center interval of length (Z=4T^2/H) into half-open intervals of this length (extending the last interval beyond the endpoint) gives at most two centers per interval, proving
[
N_D(T)\le2+8(2110/8)^{1/3}T^{8/3}/H^{5/3}.
]
Alternatively, any triple determinant is at most (16880T^8/H^5), which is less than 1 for (T\le H^{5/8}/4). For (T<1), only (V=0) occurs. Thus the at-most-two conclusion, including endpoints, follows.

## 4. All-angle four-point spacing — PASS

For actual representations, (H/2\le U\le H) and
[
8U^4-L=8U^4-\frac{x^4+y^4-10(x^2+y^2)+50}{2}>0
]
since (x,y\ge5). Hence (B>0) throughout the interval between actual centers. Also (A>0,p>1,v\le1,A\le2,B\le8), so
[
-21000/H<G'''(U)<0.
]
For four distinct integer centers, the determinant with columns (1,U,U^2,G(U)) is a nonzero integer, since its third divided difference is strictly negative. If their span is (d), its magnitude is at most (21000d^6/(6H)=3500d^6/H). For (d\le H^{1/6}/4), this is at most (3500/4^6<1), impossible. Every such interval therefore contains at most three centers and at most three unordered representations.

## Verification boundary

The Lean check covers polynomial identities and determinant algebra, not the real-analysis derivative estimates. The exact-Fraction regression verifies the displayed interval constants and both spacing constants. The calculus, convexity, divided-difference, and integer-determinant deductions above are independently reconstructed. External novelty/priority and the unrestricted Awan Q1 multiplicity question remain open.
