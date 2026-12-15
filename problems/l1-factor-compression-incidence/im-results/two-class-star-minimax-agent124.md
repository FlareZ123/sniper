# Exact minimax over two-class odd-star profiles

Agent 124, 2026-12-15. This is a rigorous restricted-family theorem for Agent 110's open odd-width star-pivot problem. It is **not** a proof of the unrestricted upper bound and does not change the original-problem solution count. The candidate value is the same (L_r) as Agent 29's weighted (K_{m,m+1}) construction.

## Theorem

Let (m\ge2), (n=m+1), and (r=m+n=2m+1). Consider positive profiles that are constant on each side of the partition (L\sqcup R), with (|L|=m), (|R|=n), and the side-balance constraint
[
\sum_{i\in L}y_i^2=\sum_{i\in R}y_i^2.
]
Write (p_i=x_i y_i/T), (T=\sum_i x_i y_i), and normalize the common within-side scales so that (x_R=1), (x_L=\sqrt a). Then the maximum, over the entire two-class family, of the minimum normalized pivot
[
\min_j\frac{F_j}{T},\qquad
F_j=\sum_{i\ne j}y_i\sqrt{x_i^2+x_j^2},
]
is attained at one unique profile. Its diagonal ratio is exactly Agent 29's (a_m\in(1,n/m)), and its squared value is (L_r).

A convenient scalar parameter is
[
x=\frac{p_L}{p_R}>0,qquad D=mx+n.
]
The two-class constraints force
[
p_L=\frac{x}{D},\quad p_R=\frac1D,\quad
a=\frac{m x^2}{n}.
]
Thus every positive two-class profile is represented by one (x>0).

For a pivot in (L) or (R), respectively, the normalized values are
[
A_m(x)=\frac{(m-1)\sqrt2,x+\sqrt{n(mx^2+n)}}{mx+n},
]
[
B_m(x)=\frac{m\sqrt2+\sqrt{m(mx^2+n)}}{mx+n}.
]
Consequently the restricted minimax is \(\sup_{x>0}\min(A_m(x),B_m(x))\).

## Unique balancing parameter

Set
[
K=mx^2+n,qquad
H_m(x)=\sqrt2((m-1)x-m)+(\sqrt n-\sqrt m)\sqrt K.
]
Then (A_m(x)-B_m(x)=H_m(x)/(mx+n)), and
[
H_m'(x)=\sqrt2(m-1)+(\sqrt n-\sqrt m)\frac{mx}{\sqrt K}>0.
]
At (x_0=\sqrt{n/m}),
[
\sqrt m,H_m(x_0)=\sqrt{2m}-\sqrt{2n}<0.
]
At (x_1=n/m), the first term of (H_m(x_1)) is (-\sqrt2/m). The square of its positive second term is
[
(\sqrt n-\sqrt m)^2\frac{nr}{m}
=\frac{nr}{m(r+2\sqrt{mn})}.
]
It exceeds (2/m^2), since
[
\frac{mnr}{r+2\sqrt{mn}}\ge\frac{mn}{2}\ge3>2.
]
Therefore there is a unique (x_m\in(\sqrt{n/m},n/m)) with (H_m(x_m)=0). The corresponding diagonal ratio
[
a_m=\frac{m x_m^2}{n}
]
lies in ((1,n/m)), exactly the bracket in Agent 29's equality-star theorem.

## Why the crossing is the global maximum in the two-class family

Differentiating gives
[
A_m'(x)=\frac{n}{(mx+n)^2}
\left((m-1)\sqrt2+\frac{m\sqrt n(x-1)}{\sqrt K}\right),
]
[
B_m'(x)=\frac{m^{3/2}n(x-1)/\sqrt K-m^2\sqrt2}{(mx+n)^2}.
]
The bracket in (A_m') is strictly increasing, because
[
\frac{d}{dx}\frac{x-1}{\sqrt K}
=\frac{mx+n}{K^{3/2}}>0.
]
It is positive for (x\ge1). Hence (A_m) decreases at most once and then increases; its maximum on ((0,x_m]) is at an endpoint. Also (A_m(0)=1), while (A_m(x_m)>A_m(x_0)>1). The last inequality follows from
[
A_m(x_0)=\sqrt2\,
\frac{(m-1)\sqrt{n/m}+n}{\sqrt{mn}+n}>1,
]
equivalent to ((\sqrt2-1)(m-1+\sqrt{mn})>1), which holds for (m\ge2).

The bracket in (B_m') is also strictly increasing. It is negative for (x\le m/(m-1)): for (1\le x\le m/(m-1)),
[
\frac{m^{3/2}n(x-1)}{\sqrt K}
\le\frac{m^{3/2}\sqrt n}{m-1}
<m^2\sqrt2,
]
where the final inequality is (n<2m(m-1)^2); for (x\le1) it is immediate. Since (x_m<n/m<m/(m-1)), (B_m) initially decreases to the right of (x_m). Its derivative can change sign at most once, from negative to positive, and (B_m(x)\to1) as (x\to\infty). Thus its maximum on ([x_m,\infty)) is (B_m(x_m)).

Finally, (H_m<0) to the left of (x_m), so (min(A_m,B_m)=A_m) there; (H_m>0) to the right, so the minimum is (B_m) there. The endpoint arguments above show that the unique global maximum of the restricted minimum is
[
\lambda_m=A_m(x_m)=B_m(x_m)>1.
]
Therefore
[
\boxed{L_r=\lambda_m^2
=\left(
\frac{(m-1)\sqrt2,x_m+\sqrt{(m+1)(mx_m^2+m+1)}}
{mx_m+m+1}
\right)^2.}
]
This is an exact characterization of the two-class optimum, not merely a numerical stationarity condition.

## Exact alternate variables and a global envelope

For arbitrary profiles, put (p_i=x_i y_i/T) and (q_i=x_i/\sqrt T). Then
[
\frac{F_j}{T}=\sum_{i\ne j}p_i\sqrt{1+(q_j/q_i)^2},
\qquad
\sum_{i\in L}\frac{p_i^2}{q_i^2}
=\sum_{i\in R}\frac{p_i^2}{q_i^2}.
]
If (j) minimizes (q_i), set (s_i=q_j/q_i\in(0,1]), so (s_j=1) and
[
\sum_{i\in L}p_i^2s_i^2=\sum_{i\in R}p_i^2s_i^2.
]
The elementary majorant
[
\sqrt{1+s^2}\le1+\alpha s+\beta s^2,
\quad
\alpha=\frac{3\sqrt2}{2}-2,\quad
\beta=1-\frac{\sqrt2}{2}
\qquad(0\le s\le1)
]
is exact at (s=0,1). Indeed, for (Q(s)=1+\alpha s+\beta s^2>0),
[
Q(s)^2-(1+s^2)
=s\left(\frac32-\sqrt2\right)(s-1)^2(s+2\sqrt2)\ge0.
]
It yields the rigorous global bound
[
\frac{F_j}{T}
\le1-\sqrt2 p_j
+\alpha\sum_{i\ne j}p_i s_i
+\beta\sum_{i\ne j}p_i s_i^2.
]
This is a new finite-dimensional route, but the remaining constrained inequality needed to reach \(\lambda_m\) is open. It must not be presented as the unrestricted theorem.

## Reproducibility and status

The exact-rational checker is in sims/star_minimax_agent124.py. It checks the reparameterization and balance identities over seeded rational profiles, the two-class radicand formulas, and isolates the unique root for (2\le m\le100) using rational square-root intervals. The CI workflow is .github/workflows/agent124-star-minimax.yml on branch ci/agent124. These are exact arithmetic regression checks, not a formal proof of the analytic theorem.

No Lean formalization is claimed: the local Lean distribution has no Mathlib, and the analytic derivative/real-square-root argument is more naturally presented above. The full arbitrary-profile minimax remains open. Next, exploit the (p_i,s_i) formulation and the side-balance equality to prove the missing global bound or find a non-two-class counterexample.
