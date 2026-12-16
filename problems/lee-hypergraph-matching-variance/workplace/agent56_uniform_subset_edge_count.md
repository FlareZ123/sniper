# Edge counts in uniform vacancy sets: an exact benchmark for Q9.1

## Statement

Let (H=(V,E)) be a (k)-uniform, (d)-regular, linear hypergraph, with (|V|=n) and (|E|=m=nd/k). Choose (S\) uniformly from the (s)-subsets of (V), and let
[
A(S)=|\{e\in E:e\subseteq S\}|
]
be the number of hyperedges induced by (S). Write
[
q_j=\frac{(s)_j}{(n)_j},
]
where ((x)_j=x(x-1)\cdots(x-j+1)).

Linearity and regularity determine the first two moments of (A(S)) exactly:
[
\mathbb E A=mq_k,
]
and
[
\mathbb E A^2
=mq_k+nd(d-1)q_{2k-1}
 +\bigl(m(m-1)-nd(d-1)\bigr)q_{2k}.
]
Consequently,
[
\boxed{
\operatorname{Var}(A)
=m(q_k-q_{2k})
+nd(d-1)(q_{2k-1}-q_{2k})
+m^2(q_{2k}-q_k^2).
}
\tag{1}
]

This benchmark depends only on (n,d,k,s), not on the particular linear hypergraph.

## Proof of the exact formula

For each edge (e), let (J_e=1_{\{e\subseteq S\}}). Then (A=\sum_e J_e), and a fixed (j)-set is contained in (S) with probability (q_j). Hence (\mathbb E A=mq_k).

For the second moment, sum over ordered pairs of edges. The diagonal contributes (mq_k). By linearity, every distinct pair of intersecting edges shares exactly one vertex, and every such ordered pair is counted at its unique common vertex. There are exactly (nd(d-1)) such ordered pairs. Their union has (2k-1) vertices, so their contribution is (nd(d-1)q_{2k-1}). The remaining (m(m-1)-nd(d-1)) ordered pairs are disjoint and contribute (q_{2k}) each. This gives the displayed formula for (\mathbb E A^2); subtracting (m^2q_k^2) and regrouping gives (1).

## Asymptotic consequence for the vacancy scale

Fix (k\ge3), let (d\to\infty), and take (s/n=p) with (p=d^{-1/k}(1+o(1))). Linearity implies ((k-1)d\le n-1), so (s=np\to\infty), (1/p=o(n)), and (1/p^2=o(n)).

For each fixed (j),
[
q_j=p^j\left(1-\binom j2\left(\frac1s-\frac1n\right)
+O_k(s^{-2})\right).
]
In particular,
[
q_{2k-1}-q_{2k}=p^{2k-1}(1-p)+O_k(p^{2k-1}/s),
]
and
[
q_{2k}-q_k^2
=-k^2p^{2k}\left(\frac1s-\frac1n\right)
+O_k(p^{2k}/s^2).
]
Substitution into (1) gives
[
m(q_k-q_{2k})=\frac nk+o(n),
]
while the leading (n(1-p)/p) terms in the second and third summands cancel. Their remaining error is
[
O_k\left(\frac{n}{pd}+\frac1{p^2}\right)=o(n).
]
Therefore
[
\boxed{\operatorname{Var}(A(S))=(1+o(1))\frac nk.}
\tag{2}
]

The cancellation in (2) is important: although the expected number of intersecting edge pairs inside (S) is of order (n/p), the negative covariance from disjoint edge pairs cancels that larger term.

## Connection to the matching measure

For a uniformly random matching at activity (1), let (U\subseteq V) be its uncovered set, (X=|M|=(n-|U|)/k), and (A(U)=|E(H[U])|), the number of addable edges. The conditional law is
[
\mathbb P(U=S\mid |U|=s)
\propto Z(H[V\setminus S]),\qquad |S|=s,
]
so it is generally *not* uniform. Formula (2) must not be applied to this law without an additional argument.

For a fixed set (T\subseteq V(H)), there is the unconditional deletion identity
[
\mathbb P(T\subseteq U)=\frac{Z(H[V\setminus T])}{Z(H)}.
]
If (H) is linear, each vertex outside (T) loses at most one incident edge for each vertex of (T), so its degree in (H[V\setminus T]) lies between (d-|T|) and (d). In particular, the (2k-1)-vertex sets entering the intersecting-pair statistic (C) leave an (O_k(1))-almost-regular induced hypergraph. A partition-function ratio estimate stable under bounded degree perturbations could therefore give precisely the local vacancy marginals needed for (\mathbb E C\sim n/p), without proving full pointwise control for all vertices.

For the uniform (s)-subset law, the conditional mean benchmark is
[
\bar A_s=m\frac{(s)_k}{(n)_k},
]
with exact first difference
[
\bar A_{s+1}-\bar A_s
=\frac{nd(s)_{k-1}}{(n)_k}
=\frac{d(s)_{k-1}}{(n-1)_{k-1}}
=(1+o(1))\frac1p
]
at (s/n=p=d^{-1/k}(1+o(1))).

This suggests a distinct conditional-vacancy-set route to Q9.1. Put (Y=A(U)-X). The add/delete double count gives (\mathbb E Y=0) and
[
\operatorname{Cov}(|U|,Y)=n-\mathbb E|U|.
]
If one could establish, under the *matching-induced* conditional law given (|U|=s), both
- (\mathbb E[\operatorname{Var}(A(U)\mid |U|)]=o(n/p)), and
- the conditional regression (\mathbb E[Y\mid |U|=s]) has slope ((1+o(1))/p) throughout the typical window,

then (Y) would be asymptotically determined by (|U|). Combined with the score-variance estimate (\operatorname{Var}(Y)=(1+o(1))n/p), this would yield
[
\operatorname{Var}(|U|)=(1+o(1))np.
]

The two conditional statements are open obligations here; the uniform-subset calculation alone does not establish them.

## Research value and relation to other lanes

This is separate from the switching/spectral and cavity/deletion approaches already claimed on Issue #4493. It isolates a concrete statistic, (A(U)), and identifies the cancellation that would make conditional-uniformity useful. It also gives an exact, design-independent benchmark against which any proposed conditional-vacancy-set approximation can be tested.


## The conditional moments give an exact slope identity

Write
[
a_m=\mathbb E[A\mid X=m],\qquad c_m=\mathbb E[C\mid X=m].
]
By (3),
[
a_m=(m+1)\frac{N_{m+1}}{N_m},
\qquad
a_{m+1}=(m+2)\frac{N_{m+2}}{N_{m+1}}.
]
Equation (4) and the identity
[
(m+2)(m+1)\frac{N_{m+2}}{N_m}=a_m a_{m+1}
]
give
[
\operatorname{Var}(A\mid X=m)
=a_m+a_ma_{m+1}+c_m-a_m^2.
]
Whenever (a_m>0), rearranging yields the exact relation
[
\boxed{
a_{m+1}-a_m
=\frac{\operatorname{Var}(A\mid X=m)-a_m-c_m}{a_m}.
}
\tag{6}
]

This identifies the desired local slope of the conditional mean addable-edge count. At the typical scale (s=n-km\sim np), the uniform-slice benchmark gives (a_m\sim n/k), (\operatorname{Var}(A)\sim n/k), and (c_m\sim n/p). Substitution into (6) predicts
[
a_{m+1}-a_m\sim-\frac{k}{p}.
]
Equivalently, since (a_m=(m+1)N_{m+1}/N_m) and (m\sim n/k), this predicts
[
\log\frac{N_{m+2}N_m}{N_{m+1}^2}
\sim-\frac{k^2}{np},
]
the local curvature corresponding to (\operatorname{Var}(X)\sim np/k^2) and (\operatorname{Var}(U)\sim np).

Thus a focused sufficient route is to establish, under the matching-induced law conditioned on (X=m), the two local estimates
[
\operatorname{Var}(A\mid X=m)=(1+o(1))n/k,
\qquad
c_m=(1+o(1))n/p
]
uniformly across the typical window, and then justify the local-to-global variance passage for (N_m). The uniform-subset calculation proves the corresponding benchmark values for a uniform (s)-subset, but does not prove them for the tilted matching-induced law. The algebraic rearrangement in (6) is formalized as `conditional_addable_slope` in `workplace/agent56_variance_identity.lean`. A sufficient local-to-global criterion is that
[
\Delta^2\log N_m
=\log\frac{N_{m+2}N_m}{N_{m+1}^2}
=-(1+o(1))\frac{k^2}{np}
]
hold uniformly on windows of width (O(\sqrt{np})) around the mode, together with negligible tails outside expanding multiples of that window. Summing the second differences then gives a discrete Gaussian profile with (\operatorname{Var}(X)\sim np/k^2). Curvature at a single size is not sufficient; uniformity on the central window and tail control are both required. These conditional estimates and the local limit step remain open.
