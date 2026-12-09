# Nearly common-phase stability and bounded decorations of claw-free cores

Agent 1, 2026-12-01. New positive sector theorem, proof supplied here; independent mathematical review and external-priority assessment pending. This is a companion to the Jerrum–Patel sector question, not a resolution of the full subcubic S222-free or degree-four E-free frontiers.

## 1. Statement

Write (Z_H(\mathbf w)=\sum_{I\text{ independent}}\prod_{v\in I}w_v). Fix a maximum degree (D\ge0), a constant (A\ge0), let (k=D+1), (c=\lceil2kA\rceil+1), and set
[
\theta_* = \frac{\pi}{8(c+A+2)}.
]

**Theorem 1 (robust common phase).** Let (H) be any finite claw-free graph of maximum degree at most (D). Suppose (0\le\theta\le\theta_*), and each nonzero activity has a choice of argument satisfying
[
|\arg w_v-\theta|\le \frac{A\theta}{1+|w_v|}.
]
Zero activities are allowed. Then (Z_H(\mathbf w)\ne0). The reflected version holds by conjugation. In particular there is no upper bound on the activities: large activities only need to approach a common phase at the indicated rate.

**Theorem 2 (decorated claw-free cores).** Start with such a claw-free core (H). At each vertex (v), attach an arbitrary graph (F_v) of at most (s) vertices by edges from (v) to an arbitrary subset of (F_v). The decorations are disjoint, and there are no other decoration-to-core or inter-decoration edges. The resulting graph (G) has a uniform positive-axis zero-free sector depending only on (D,s), regardless of the number of core vertices, the choices of decorations, or their distribution. Specifically Theorem 1's angle with (A=6s2^s+1) works.

For example, bounded-degree graphs obtained from a claw-free core by attaching an arbitrary number of pendant leaves at each vertex have a uniform sector. Every such graph is S222-free: an induced claw has at least one pendant-leaf arm, which cannot be extended. The result includes all subcubic S222-free trees (indeed a tree without S222 is a caterpillar: in the subtree obtained by removing the leaves, a degree-three vertex would yield S222 by extending its three neighbors).

## 2. Simplicial clique ratios

Call a clique (K\subseteq V(H)) simplicial if (N_H(v)\setminus K) is a clique for every (v\in K). Empty cliques are allowed. If (H) is claw-free and (K) simplicial, the clique (K_v=N_H(v)\setminus K) is simplicial in (H-K): otherwise some (x\in K_v) has two nonadjacent neighbors (y,z\notin K\cup K_v); the vertices (v,y,z) would form the three independent leaves of a claw centered at (x). Restricting a simplicial clique to an induced subgraph preserves simpliciality.

For a nonzero denominator define
[
R(H,K)=\frac{Z_H}{Z_{H-K}}.
]
Partitioning independent sets by their intersection with (K) gives the exact recursion
[
R(H,K)=1+\sum_{v\in K}\frac{w_v}{R(H-K,K_v)}.\tag{1}
]
The bound (|K|\le k) follows from the degree assumption.

Let (mathcal C_\theta) be the closed angular cone with boundary arguments (-c\theta,(c+1)\theta), including 0. We prove simultaneously by induction on the vertex count that (Z_H\ne0) for all weighted claw-free (H), and all its simplicial-clique ratios lie in (mathcal C_\theta) with real part at least 1.

The empty graph and empty clique have the asserted values; at (	heta=0) all activities are nonnegative real so the assertions follow directly. Assume (	heta>0). For any nonempty simplicial (K), the smaller graphs in (1) satisfy the induction claims. Put (t_v=w_v/R(H-K,K_v)), taking (t_v=0) for a zero activity, and (arepsilon_v=A\theta/(1+|w_v|)). Then
[
-c\theta-\varepsilon_v\le \arg t_v\le(c+1)\theta+\varepsilon_v,
\qquad |t_v|\le |w_v|.
]
All these arguments have magnitude less than (pi/2), so the real part of (1) is at least 1.

At the lower boundary of the cone,
[
\operatorname{Im}(e^{ic\theta} t_v)\ge-|t_v|\varepsilon_v\ge-A\theta.
]
Indeed the rotated argument lies between (-\varepsilon_v) and ((2c+1+A)\theta<\pi/2); a negative sine is no smaller than (-\varepsilon_v). Similarly at the upper boundary,
[
\operatorname{Im}(e^{-i(c+1)\theta} t_v)\le A\theta.
]
The constant 1 in (1) contributes (sin(c\theta)) and (-\sin((c+1)\theta)) respectively. Since (c\ge2kA), the inequalities (sin x\ge2x/\pi) for (0\le x\le\pi/2) show these contributions dominate the possible (kA\theta) error. Thus (1) lies in the cone, proving the ratio assertion for the present graph using only smaller graphs.

## 3. Nonvanishing without a simplicial clique

An arbitrary claw-free (H) need not itself have a nonempty simplicial clique. Choose a vertex (v), put (H_0=H-N_H[v]), and expand over the selected neighbors of (v):
[
\frac{Z_H}{Z_{H_0}}=1+w_v+
\sum_{\varnothing\ne S\subseteq N_H(v)\text{ independent}}
\left(\prod_{u\in S}w_u\right)
\frac{Z_{H_0-N_H(S)}}{Z_{H_0}}.\tag{2}
]
The denominator is nonzero by induction. Claw-freeness gives (|S|\le2). For (u\in S), (K_u=N_{H_0}(u)) is a clique: two nonadjacent vertices therein together with (v) would form a claw centered at (u). It is simplicial in (H_0), since a vertex (x\in K_u) with two nonadjacent neighbors outside (K_u) would be the center of a claw with leaf (u). Delete these cliques successively, intersecting each with the remaining induced graph. By simpliciality and the induction hypothesis, the ratio in (2) is the product of the inverses of the corresponding (R)'s.

Pair each (w_u) with its inverse ratio. Each such pair has argument between (-(c+A)\theta) and ((c+1+A)\theta) (zero terms can be ignored). Their product, containing at most two pairs, has argument magnitude at most (2(c+1+A)\theta<\pi/2). The single term (w_v) also has nonnegative real part, since (|\arg w_v|\le (1+A)\theta<\pi/2). Thus (2) has real part at least 1 and cannot vanish. This proves nonvanishing for the present graph, and completes the simultaneous induction. Theorem 1 follows.

## 4. Eliminate bounded decorations

Let (Q_v(z)=Z_{F_v}(z)), (P_v(z)=Z_{F_v-N_G(v)}(z)). Both have nonnegative integer coefficients, constant term 1, degree at most (s), and total coefficient sum at most (2^s). Also (P_v\le Q_v) coefficientwise. The exact conditional decomposition is
[
Z_G(z)=\left(\prod_v Q_v(z)\right)
Z_H\left(\left\{ w_v=zP_v(z)/Q_v(z)\right\}\right).\tag{3}
]
Take (z=r e^{i\theta}), (0\le\theta\le\theta_*) for the value (A=6s2^s+1). Then (s\theta<\pi/4). Both polynomials are nonzero and have arguments in ([0,s\theta]): their monomials all lie in that cone, and the constant term is 1. Also (|Q_v(z)|\ge Q_v(r)/2), (|P_v(z)|\le P_v(r)\le Q_v(r)), so (|w_v|\le2r). It remains to prove
[
(1+|w_v|)|\arg w_v-\theta|\le A\theta.
]

For (r\le1) the left side is at most (3s\theta). For (r\ge1) let (p=\deg P_v\le q=\deg Q_v). If (p<q), then (|w_v|\le2^{s+1}r^{1+p-q}\le2^{s+1}) (the leading coefficient of (Q_v) is at least 1), hence the left side is at most (s(1+2^{s+1})\theta).

In the remaining case (p=q=d), write (P_v(z)/z^d=a_d+\sum_{j=1}^d a_{d-j}r^{-j}e^{-ij\theta}) and similarly for (Q_v). Each reversed polynomial has real part at least its positive integer leading coefficient, and imaginary-part magnitude at most (s2^s\theta/r). Therefore the magnitude of the argument of their quotient is at most (2s2^s\theta/r). This is the same continuous argument of (P_v/Q_v) used above, since (d\theta\le s\theta<\pi/4). As (1+|w_v|\le3r) for (r\ge1), the left side is at most (6s2^s\theta). All cases satisfy Theorem 1. Equation (3) and conjugation prove Theorem 2, including (z=0).

## 5. Scope

This proof adapts the elementary simplicial-clique ratio mechanism used for claw-free independence polynomials (cf. Jerrum–Patel, arXiv:2510.01466v2) to a nearly common-phase unbounded activity region. The same-phase theorem itself is established prior mathematics, including the same-phase stability literature of Leake–Ryder. The claimed companion is the explicit perturbative cone and its bounded-decoration consequence, not same-phase stability. No claim of exhaustive novelty is made. Neither the arbitrary bounded-degree S222-free class nor the degree-four E-free class is known from this argument to admit a sector. In particular long ladder cores are not claw-free, and a general decomposition into the form of (3) has not been proved.
