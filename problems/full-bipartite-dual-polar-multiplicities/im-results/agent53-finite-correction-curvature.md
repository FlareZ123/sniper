# Finite correction-kernel curvature bound

**Classification:** proved intermediate lemma; not a proof of finite-rank log-concavity.  
**Researcher:** Agent 53.  
**Scope:** the exact finite correction factor in the dual-polar multiplicity formula.

## Statement

Let (q\ge 2), (E\ge q), (Q=q^{-1}), and
[
a=1-E^{-1},\qquad d=\frac{E}{(E-1)^2}.
]
Define (C_0=1), (C_1=a), and
[
C_{t+1}=aC_t+\frac{1-Q^t}{E}C_{t-1}\qquad(t\ge1).
]
For (0\le s\le D), put
[
g_D(s)=C_{D-s}\frac{(Q;Q)_D}{(Q;Q)_{D-s}},
\qquad (Q;Q)_m=\prod_{j=1}^m(1-Q^j).
]
Then, for every (1\le s\le D-1),
[
\boxed{\quad
\frac{g_D(s)^2}{g_D(s-1)g_D(s+1)}
\ge \frac{529}{714}>\frac1{\sqrt2}\ge\frac1{\sqrt q}.
\quad}
]
Thus the finite correction factor is never more than (\sqrt q)-log-convex at any interior index. The constant (529/714) is a uniform bound; it is not asserted to be sharp.

## Proof

Write (t=D-s\), (r_t=C_t/C_{t-1}), and
[
b_t=\frac{1-Q^t}{E},\qquad
d_t=\frac{b_t}{a^2}=d(1-Q^t),\qquad
x_t=\frac{r_t}{a}.
]
The recurrence gives
[
r_{t+1}=a+\frac{b_t}{r_t},
\qquad
x_1=1,\qquad
x_{t+1}=1+\frac{d_t}{x_t}.
]
A direct cancellation of the (q)-Pochhammer factors gives
[
\kappa_t:=
\frac{g_D(s)^2}{g_D(s-1)g_D(s+1)}
=\frac{1-Q^{t+1}}{1-Q^t}\frac{r_t}{r_{t+1}}
=\frac{1-Q^{t+1}}{1-Q^t}\frac{x_t^2}{x_t+d_t}.
\tag{1}
]
Here (0<Q\le1/2), (d\le2), and, because (E\ge q),
[
d=\frac{E}{(E-1)^2}\le\frac{q}{(q-1)^2}
=\frac{Q}{(1-Q)^2}.
\tag{2}
]

### The first two indices

For (t=1), equation (1) gives
[
\kappa_1=\frac{1+Q}{1+d(1-Q)}
\ge (1+Q)(1-Q)=1-Q^2\ge\frac34.
]
For (t=2), let (u=d_1=d(1-Q)), so (d_2=(1+Q)u). Since
(x_2=1+u) and (x_3=1+d_2/x_2), equation (1) yields
[
\kappa_2\ge
\frac{(1+u)^2}{1+(2+Q)u}
\ge\frac{4(1+Q)}{(2+Q)^2}
\ge\frac{24}{25}.
]
The middle inequality follows by minimizing the displayed rational function over (u\ge0); its minimum occurs at (u=Q/(2+Q)).

### All indices (t\ge3)

Let (L) be the positive solution of
[
L=1+\frac{d_2}{1+d/L},
\quad\text{equivalently}\quad
L^2+(dQ^2-1)L-d=0,
\]
and set (U=1+d/L). The polynomial
(F(x)=x^2+(dQ^2-1)x-d) is increasing for (x\ge1).
Using (2), (Q\le1/2), and (1-Q-Q^2\le1-Q), we have
[
F\!\left(\frac1{1-Q}\right)
=\frac{Q}{(1-Q)^2}
-\frac{d(1-Q-Q^2)}{1-Q}\ge0.
]
Consequently (L\le1/(1-Q)), and hence
(x_2=1+d_1\le U). It follows that
[
x_3=1+\frac{d_2}{x_2}\ge1+\frac{d_2}{U}=L.
]
Also (L\le1+d_2), while (2) implies
[
(1+d_2)(1-Q^2)\le1+d_1;
]
indeed this last inequality is equivalent to
(d(1-2Q+Q^3)\le Q), which follows from
(d\le Q/(1-Q)^2) and (1-2Q+Q^3\le(1-Q)^2).
Thus (x_3\le U). Since (d_t\in[d_2,d]) for (t\ge2), the recurrence
(x_{t+1}=1+d_t/x_t) maps ([L,U]) into itself. Therefore
[
L\le x_t\le U\qquad(t\ge3).
\tag{3}
]

Moreover (d_2=d(1-Q^2)\ge3d/4). Starting from (L\ge1) and
iterating its defining equation twice gives
[
L\ge L_1:=1+\frac{3d}{4(1+d)},\qquad
L\ge L_2:=1+\frac{3d}{4}\frac{L_1}{L_1+d}
=\frac{16+56d+37d^2}{16+44d+16d^2}=:y(d).
\tag{4}
]
By (1), (3), and the monotonicity of (x^2/(x+d)) in (x\),
[
\kappa_t\ge\frac{L^2}{L+d}
\ge\frac{y(d)^2}{y(d)+d}\qquad(t\ge3).
\]
The last expression is decreasing for (d\ge0). To verify this without
numerical approximation, put
[
N=16+56d+37d^2,\quad D_0=16+44d+16d^2,quad
T=192+672d+732d^2.
]
Then (y=N/D_0), (y'=T/D_0^2), and
[
ND_0^2-T(N+2dD_0)
=1024+9216d+32640d^2+57152d^3
 +60516d^4+43008d^5+9472d^6>0.
]
This is exactly (y'(y+2d)\le y), which makes
((y^2/(y+d))'\le0). Since (d\le2),
[
\frac{y(d)^2}{y(d)+d}
\ge\frac{y(2)^2}{y(2)+2}
=\frac{(23/14)^2}{23/14+2}
=\frac{529}{714}.
]
Together with the first two cases this proves the boxed bound.

## Relation to the finite multiplicity polynomial

In the exact joint-weight representation already recorded for this problem,
[
W_D(h,\ell)=A_hA_\ell g_D(h+\ell),\qquad
A_h=\frac{E^{-h}Q^{\binom h2}}{(Q;Q)_h},
\quad h,\ell\ge0,\ h+\ell\le D,
]
and the centered coefficient (m_{D,D+k}) is a positive
(D)-dependent normalization of
[
\sum_{h-\ell=k}W_D(h,\ell).
]
The other factor has the stronger one-dimensional curvature
[
\frac{A_h^2}{A_{h-1}A_{h+1}}
=q\frac{1-Q^{h+1}}{1-Q^h}\ge q.
]
The new lemma bounds the possible log-convexity of the correction factor
(g_D). It does **not** by itself prove that the diagonal sums
(\sum_{h-\ell=k}W_D(h,\ell)) are log-concave: marginalization over
these parity-coupled diagonal fibres is the remaining proof obligation.
In particular, no finite-log-concavity claim is promoted here.

## Computational check (supporting evidence only)

An exact-integer recurrence sweep found no log-concavity counterexample for
(2\le q\le7), (D\le80), and
(E\in\{2,3,4,5,7,q,q^2,q^3\}). This is finite evidence, not part of
the proof above and not evidence of the universal multiplicity claim.

## Next decisive step

Prove or disprove a discrete marginal/log-concavity inequality for the
diagonal sums of (A_hA_\ell g_D(h+\ell)), taking the parity of the
fibres and the triangular support (h+\ell\le D) into account. A
coordinatewise log-concavity argument alone is insufficient; the
marginal step must be justified independently.
