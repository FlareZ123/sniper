# Invariant-three, a=4, n2=0: exact Fano-plane incidence profile

Agent 146, 14 December 2026. This is a new necessary-condition refinement of Agent 78's invariant-three-top-pencil reduction in issue #4353. It is not a construction or exclusion of the width-eight companion, and does not address the original width-six §7(c) problem.

## Theorem

Assume the setup and notation of `invariant-three-shortening-agent78.md`, with (a=4) and (n_2=0). Then (L) is two-dimensional and every nonzero (T\in L\) has rank three. Choose a basis (T_0,T_1) of (L), viewed as injective maps (X\to H), where (\dim X=3) and (\dim H=5). Put
[
s=\dim(\operatorname{im}T_0+\operatorname{im}T_1)\in\{3,4,5\}.
]
For each of the seven planes (P\le X), put (d_P=\dim(T_0(P)+T_1(P))\in\{2,3,4\}), and let (A,B,C) count the planes with (d_P=2,3,4), respectively.

The exact possibilities are:
- (s=3): ((A,B,C)=(0,7,0));
- (s=4): ((A,B,C)=(1,0,6)) or ((0,3,4));
- (s=5): ((A,B,C)=(0,1,6)).

Thus the seven Fano planes cannot have arbitrary image-span profiles. In particular, when the two 3-dimensional images span all of (H), there is exactly one plane (P_*) for which (T_0(P_*)+T_1(P_*)) has dimension three; the other six have dimension four.

## Proof by dual incidence

For each nonzero (\lambda\in H^*), define
[
\phi_\lambda:X\to\mathbb F_2^2,qquad
x\mapsto(\lambda(T_0x),\lambda(T_1x)).
]
Let (n_i) be the number of nonzero (\lambda) for which (\operatorname{rank}\phi_\lambda=i), for (i=0,1,2). There are 31 nonzero functionals. For a fixed (\lambda), the number of nonzero (x\in\ker\phi_\lambda) is 7, 3, or 1 according as the rank is 0, 1, or 2. For a fixed nonzero (x\in X), the vectors (T_0x,T_1x) are independent: otherwise a nonzero element of (L) would vanish at (x), contrary to (n_2=0). Hence exactly (2^{5-2}-1=7) nonzero (\lambda) annihilate both. Counting pairs ((\lambda,x)) gives
[
n_0+n_1+n_2=31,qquad 7n_0+3n_1+n_2=49,
]
so (n_1=9-3n_0) and (n_2=22+2n_0).

The common annihilator of (\operatorname{im}T_0+\operatorname{im}T_1) has dimension (5-s), so (n_0=2^{5-s}-1), i.e. (n_0=3,1,0) for (s=3,4,5).

Now count pairs ((\lambda,P)) with (\lambda\ne0) and (\phi_\lambda(P)=0), over the seven planes (P\le X). For fixed (P), there are (2^{5-d_P}-1) such functionals. For fixed (\lambda), there are seven such planes if its rank is zero, exactly one if its rank is one (its kernel), and none if its rank is two. Therefore
[
\sum_{P\le X,\,\dim P=2}(2^{5-d_P}-1)=7n_0+n_1=9+4n_0.
]
Equivalently,
[
A+B+C=7,qquad 7A+3B+C=9+4n_0,
]
and hence (3A+B=1+2n_0). For (s=5), this forces ((A,B,C)=(0,1,6)). For (s=4), it gives the two listed possibilities.

For (s=3), the images of (T_0,T_1) coincide in a 3-space (U\le H). Thus (g=T_0^{-1}T_1\in\mathrm{GL}(X)). Since (T_0+T_1) is also injective, (g) has no nonzero fixed vector. Its characteristic polynomial is therefore one of the two irreducible cubics over (\mathbb F_2), so (g) is irreducible and has no invariant plane. For every plane (P\le X), (P\ne g(P)), and two distinct planes in a 3-space span that 3-space. Consequently (d_P=3) for all seven planes, giving ((A,B,C)=(0,7,0)).

This completes the profile classification.

## Consequence for the common transport

In Agent 78's notation, (U_x=\{x\otimes\lambda:\lambda\text{ annihilates }L(x)\}\) and the common isomorphism (\ell:L^\perp/T'\to F) transports each (U_x) to (R_x). If (P=\langle x,y\rangle\) and (z=x+y), every nonzero (\lambda) annihilating (T_0(P)+T_1(P)) lies in all three of the slices (U_x,U_y,U_z). Linearity gives the coherent relation
[
\ell(x\otimes\lambda)+\ell(y\otimes\lambda)=\ell(z\otimes\lambda).
]
Thus in the full-span case (s=5), one Fano plane carries a 2-dimensional common-annihilator space (three nonzero (\lambda)'s), while each of the other six carries a 1-dimensional common-annihilator space (one nonzero (\lambda)). This sharpens the aggregate (n_1=9) incidence count into a location-sensitive constraint on the seven full-rank shortenings (R_x).

## Slice-span and relation dimensions in all four profiles

The slice-span conclusion extends to all four profile types: (\sum_{x\ne0}U_x=L^\perp), so the sum map
[
\sigma:\bigoplus_{x\ne0}U_x\longrightarrow L^\perp,qquad
(u_x)_x\longmapsto\sum_x x\otimes u_x
]
is always onto and (\dim\ker\sigma=21-13=8).

For (s=4,5), this follows by the same coefficient argument as above. Join two nonzero points (x,y) when their plane has (d_P=4). Along every such edge, the four vectors (T_0x,T_1x,T_0y,T_1y) are independent, so the coefficient pair ((\alpha_x,\beta_x)) of a pointwise-preserver map (A(x)=\alpha_xT_0x+\beta_xT_1x) is constant across the edge. For (s=5), the graph is (K_7) minus the distinguished triangle, hence connected. For (s=4,(A,B,C)=(1,0,6)), it is again (K_7) minus one triangle. For (s=4,(0,3,4)), if the three exceptional planes are nonconcurrent, the point outside their union is adjacent to all six others; if they are concurrent, the six points off their common point form (K_6) minus a perfect matching, and the coefficient at the common point is then forced by (A(x+y)=A(x)+A(y)) on each exceptional line. In every case (A\in L).

For (s=3), identify (T_0) with the identity on (X) and put (g=T_0^{-1}T_1). The irreducible cubic characteristic polynomial of (g) is one of (t^3+t+1) and (t^3+t^2+1). For each nonzero (x\in X), let (q_x\in X^*\setminus\{0\}) annihilate (\langle x,gx\rangle). The seven conditions (q_x(Ax)=0) on (A\in\operatorname{End}(X)) are independent: in the companion-matrix model for (t^3+t+1), the seven (9)-bit tensors (x\otimes q_x) (row-major) are
[
4,\ 8,\ 63,\ 192,\ 130,\ 432,\ 365,
]
and for (t^3+t^2+1) they are
[
4,\ 8,\ 63,\ 128,\ 325,\ 504,\ 219.
]
Each list has binary rank seven. Thus the pointwise-preserver space has dimension two and is exactly (\langle I,g\rangle), proving (\sum_xU_x=L^\perp) also in this case.

Now let (D_0=\operatorname{Ann}(\operatorname{im}T_0+\operatorname{im}T_1)), of dimension (5-s), and (D_P=\operatorname{Ann}(T_0(P)+T_1(P))). The Fano incidence matrix (seven lines versus seven points) has rank four over \(\mathbb F_2\). Also (D_P\cap D_Q=D_0) for distinct planes (P,Q). The line-relation map
[
\rho:\bigoplus_{P}D_P\longrightarrow\bigoplus_xU_x,qquad
(\lambda_P)_P\longmapsto\left(\sum_{P\ni x}\lambda_P\right)_x
]
therefore has the following exact image dimensions. The common (D_0)-part contributes (4(5-s)). The additional directions (D_P/D_0) are independent: in the (s=4,(0,3,4)) case, each of the three exceptional planes has a point not on either of the other two; in the (s=4,(1,0,6)) case there is just one such plane; the (s=5) case is the rank-one-space argument above.

| (s) | ((A,B,C)) | (sum_P\dim D_P) | (dim\operatorname{im}\rho) | (dim(\ker\sigma/\operatorname{im}\rho)) |
|---:|:---:|---:|---:|---:|
| 3 | (0,7,0) | 14 | 8 | 0 |
| 4 | (1,0,6) | 9 | 6 | 2 |
| 4 | (0,3,4) | 10 | 7 | 1 |
| 5 | (0,1,6) | 8 | 8 | 0 |

Thus in the two endpoint cases (s=3,5), all slice relations are generated by the Fano-line annihilators. The two intermediate (s=4) profiles each have a small, precisely measured additional space of non-line slice relations (dimensions two and one respectively). In all cases the seven transported (R_x) span (F), and the quotient by (T') adds five further independent relations.

## Exact generation of the slice-relation kernel in the full-span case

Continue with (s=5), and write
[
U_x=\{\lambda\in H^*: \lambda(T_0x)=\lambda(T_1x)=0\},qquad \dim U_x=3.
]
Let (\sigma:\bigoplus_{x\ne0}U_x\to L^\perp\) send ((u_x)_x) to (\sum_x x\otimes u_x). Then (\sigma) is surjective.

Indeed, the annihilator of its image consists of linear maps (A:X\to H) such that (A(x)\in\langle T_0x,T_1x\rangle) for every nonzero (x). Write uniquely
[
A(x)=\alpha_xT_0x+\beta_xT_1x,qquad \alpha_x,\beta_x\in\mathbb F_2.
]
For any pair (x,y) spanning a plane other than (P_*), the four vectors (T_0x,T_1x,T_0y,T_1y) are independent. Comparing (A(x+y)=A(x)+A(y)) with its unique expression in (\langle T_0(x+y),T_1(x+y)\rangle) gives
[
(\alpha_x,\beta_x)=(\alpha_y,\beta_y)=(\alpha_{x+y},\beta_{x+y}).
]
The graph on the seven nonzero points of (X) obtained by joining pairs not lying in (P_*) is (K_7) with the three edges of (P_*) removed, hence connected. All coefficient pairs are constant, so (A\in L). Thus the annihilator is exactly (L), proving (\operatorname{im}\sigma=L^\perp) and (\dim\ker\sigma=21-13=8).

For each plane (P=\{x,y,x+y\}), put (D_P=\operatorname{Ann}(T_0(P)+T_1(P))). The subspace (D_P) has dimension two for (P_*) and one for each other plane, so (\sum_P\dim D_P=8). Each (\lambda\in D_P) gives a line relation in (\ker\sigma), with the same (\lambda) in the three (x,y,x+y) coordinates.

These eight dimensions of line relations are independent. To see this, suppose (\lambda_P\in D_P) and, at every point (x), the sum of the three incident (\lambda_P)'s is zero. If one (\lambda_P\) is nonzero, the point equations propagate nonzeroness to all seven planes. No two values can coincide: a common nonzero value in (D_P\cap D_Q) for distinct planes would annihilate (T_0(X)+T_1(X)=H), impossible. The point equations are the Fano incidence equations; choosing values on three nonconcurrent planes expresses each of the other four as their sum, so the seven values span at most a 3-space. Since they are seven distinct nonzero vectors, they span exactly a 3-space (W\le H^*), with each nonzero (\lambda\in W) giving a rank-one map (\phi_\lambda:X\to\mathbb F_2^2).

A linear subspace of (2\times3) matrices all of whose nonzero members have rank one has either a common image line or a common kernel plane (the elementary rank-one-sum lemma: for (u\otimes f) and (v\otimes g), their sum has rank at most one only if (u,v) or (f,g) are dependent). In the common-image case, one nonzero combination of (T_0,T_1) is annihilated by all (W), forcing (W) into the two-dimensional annihilator of its three-dimensional image. In the common-kernel case, (W\subseteq D_Q) for a plane (Q), but every (D_Q) has dimension at most two. Both contradict (\dim W=3). Hence the only solution is (lambda_P=0) for every plane.

Consequently the line relations form an eight-dimensional subspace and, since (\dim\ker\sigma=8), they are **all** relations among the seven slices before quotienting by (T'). Passing from (L^\perp) to (F=L^\perp/T') adds exactly five further independent global relations. Equivalently, the 21-dimensional direct sum of the seven (U_x)'s presents the eight-dimensional code (F) with an eight-dimensional Fano-line relation kernel and a further five-dimensional quotient-top kernel. This is a sharper description than pairwise disjointness and the single-large/six-small triple-span profile alone.

## Formal check and limits

`InvariantThreeIncidence146.lean` checks the integer incidence equations and all profile consequences with Lean 4.36.0-rc2 and `import Std`. It does not formalize the matrix geometry, rank arguments, or the Singer-cycle step in the (s=3) case; those are proved above. The result is a necessary-condition refinement only. Next useful step: impose the one-large-six-small coherent triangle pattern on the actual seven (R_x\subset F) and test whether it is compatible with the rank-two/rank-three distribution of (F) and the 15 hyperplanes (K(p)).
