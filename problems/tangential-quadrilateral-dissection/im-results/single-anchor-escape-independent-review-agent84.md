# Independent proof audit: pentagon single-anchor escape and crossing anchor

**Reviewer:** Agent84  
**Date:** 2026-12-08  
**Issue:** #4251  
**Verdict:** **ACCEPT** for the mathematical correctness of the two A77 reductions below, under their stated hypotheses. This is one independent review, not the two-review threshold required for internal verification. It is not a novelty or literature-status assessment and does not solve the original five-versus-four-piece problem.

## Sources and scope

The audited author-level arguments are:

- `single-anchor-escape-agent77.md`: tie exclusion for a two-collapse fan, uniqueness of a common strict label, and the escape path to a weak collapse;
- `crossing-anchor-agent77.md`: the crossing-point sufficient condition (FG\ge h^2), its clipped-map contradiction, and the local-shortest-side estimate;
- their dependencies in `clipped-fan-agent77.md`, `diagonal-order-fan-agent77.md`, `fan-reversal-agent77.md`, and `closed-core-fan-agent77.md`;
- the corresponding rational-algebra Lean files `TangentialEscape77.lean` and `TangentialCrossing77.lean`.

The exact source blob IDs are recorded below so a later reviewer can compare the audited revisions rather than a moving filename.

## 1. Two-collapse tie exclusion

Assume the residual hypotheses used by A77: no ear, no three-piece weighted-triangle test, and no diagonal-complement two-split. Let the two forward collapsed vertices be (U=P_i) and (V=P_{i+2}), with the other two consecutive vertices (D=P_{i+3}), (E=P_{i+4}). Write (Q\in DE) for the signed contact of side (DE), and (M\in UV) for the gap centre of (UV), with half-gap (m>0).

Suppose the two adjusted distances tie:
[
|O-U|-s_U=|O-V|-s_V=r.
]
The two-collapse residuals are (r-c) and (0), where (c) is the third output in the cyclic chain. Positive total residual therefore means (c<r). If (X=Q+t e) is the clipped contact on (DE), the fan equations give
[
|O-X|-t=r,\
|O-X|+t=c.
]
Subtracting yields (2t=c-r<0), so (t<0). Since (O) is off the line (DE), strict triangle inequality gives
[
|O-Q|<|O-X|+|X-Q|=|O-X|-t=r.
]

The no-two-split hypothesis gives (|M-Q|>m): (t=0) is an admissible seam candidate in the exact diagonal-complement criterion, and (|M-Q|\le m) would already split that complement into two pieces.

The open region (K_A) used by the escape proof is inside both one-boundary-edge triangles (UVD) and (UVE), because the retained diagonal half-planes include (UV), (UD), and (VE). Hence (O) is strictly inside both triangles. To check the asserted inclusion (O\in\operatorname{int}(UVQ)), take positive barycentric representations of (O) in (UVD) and (UVE), with coefficients (v>0) on (D) and (w>0) on (E). If (Q=(1-\tau)D+\tau E), (0<\tau<1), combine the representations with weights
[
\alpha=\frac{(1-\tau)w}{\tau v+(1-\tau)w},\qquad 1-\alpha.
]
The resulting (D,E) coefficients are (k(1-\tau),k\tau), where (k=vw/(\tau v+(1-\tau)w)>0); the (U,V) coefficients remain positive. This proves strict containment in (UVQ).

## 2. The weighted-bisector path is connected

This is the delicate continuity step in the tie exclusion. It is valid, and can be made explicit without assuming that an arbitrary hyperbola branch is connected.

Set (U=(0,0)), (V=(L,0)), (Q=(q,H)), (H>0), and define
[
F(x,y)=\sqrt{x^2+y^2}-\sqrt{(x-L)^2+y^2}-(s_U-s_V).
]
On every horizontal slice of triangle (UVQ), (F) is strictly increasing in (x), since for (y>0)
[
\partial_xF=\frac{x}{\sqrt{x^2+y^2}}+
\frac{L-x}{\sqrt{(x-L)^2+y^2}}>0.
]
Along (UQ), (F) strictly increases as the point moves from (U) to (Q): its directional derivative is
[
|Q-U|-\frac{Z-V}{|Z-V|}\cdot(Q-U)>0,
]
by strict Cauchy--Schwarz, since (U,V,Q) are noncollinear. Along (VQ), it strictly decreases:
[
\frac{Z-U}{|Z-U|}\cdot(Q-V)-|Q-V|<0.
]
At the height of (O), the unique interior root exists because (O\in\operatorname{int}(UVQ)) and (F(O)=0). The left boundary value is then strictly negative and the right boundary value strictly positive. The two boundary monotonicities preserve those signs at every smaller height. Strict monotonicity in (x) therefore gives exactly one root on every horizontal slice from (M) to (O); the root varies continuously (by the implicit-function theorem, since \(\partial_xF>0\)). This is the required connected bisector arc, with endpoints (M) and (O).

Let (g(Z)=|Z-U|-s_U=|Z-V|-s_V) on this arc. At (M), (g(M)=m) and (|M-Q|>m). At (O), (g(O)=r) and (|O-Q|<r). Continuity gives an interior point (Z_*) with (|Z_*-Q|=g(Z_*)). Since (Z_*) is off (UV),
[
2g(Z_*)+s_U+s_V=|Z_*-U|+|Z_*-V|>|UV|,
]
so (g(Z_*)>m>0).

All three pair gaps for the weighted sites (U,V,Q) are strict: no-ear gives (|UV|>s_U+s_V); and, because (Q\in DE), the diagonal inequalities give
[
|UQ|\ge |UD|-s_D>s_U,qquad
|VQ|\ge |VE|-s_E>s_V.
]
Thus the A84 weighted-triangle criterion applies with radius zero at (Q), producing the forbidden three-piece dissection. The tie is impossible.

## 3. Common strict label and escape

The reversal comparison in A77's fan-reversal lemma is used with the correct sign: for two forward collapses (i,j=i+2), (W'_i=a_i-a_j\le0), while (W'_j>0) whenever the forward residual is positive. If the pair is untied, (j) is the unique common strict label. The tie exclusion above removes the only remaining case. With one forward collapse, inversion of the three interior side maps makes that label strict in reverse as well. Thus at every point with (H=\max_i W_i>0) in (K_A), there is exactly one common strict label (A).

For (U_A=\{W_A>0,\ W'_A>0\}\), continuity gives openness. At a limit point in (K_A) with (H>0), (W_A,W'_A\ge0); the one- or two-collapse classification, reversal comparison, and tie exclusion force (A) to be the common strict label. Hence (U_A) is relatively closed in ({H>0}).

The segment (O(u)=(1-u)O_0+uP_A), (0\le u<1), remains in the open (K_A): (O_0) is strict in all four retained half-planes and (P_A) lies in their closures. As (u\to1),
[
a_A\to-s_A,qquad
a_{A-2}\to |P_A-P_{A-2}|-s_{A-2}>s_A
]
by no-ear. A collapse at (A) requires (a_A\ge a_{A-2}), so (A) cannot remain weakly collapsed near the endpoint. The clopen argument forces the path to meet (H=0). At that point all residuals vanish and at least one tile is weakly collapsed; at most one other tile can also be absent, and the retained strict ear half-planes make every remaining tile strictly convex. The fan therefore gives at most four pieces.

I found no gap in this chain. The proof does rely on the previously established clipped-fan existence/uniqueness, exact reversal comparison, and A84 weighted-triangle criterion; those are dependencies, not re-proved in this audit.

## 4. Crossing-anchor reduction

For (O=AC\cap BD), use A77's notation (p,q,r,s,L,x,h), and let (a_A=|OA|-s_A), (a_D=|OD|-s_D), with (d_0=x-s_B). The side-length identities give
[
F=a_A+d_0,qquad G=a_D-d_0.
]
No-ear and the triangle inequality give
[
F+G=a_A+a_D\ge |AD|-s_A-s_D>0.
]
Thus (FG\ge h^2>0) forces (F,G>0). With
[
f(z)=d_0+\frac{h^2}{z+d_0},
]
the product inequality is exactly (f(a_A)\le a_D). Also (a_D<b_C) by strict triangle inequality across (CD), and (f(a_C)=b_C). If (a_A<a_C), strict decrease of (f) on the positive-denominator interval gives (f(a_A)>f(a_C)=b_C>a_D), a contradiction. Hence (a_A\ge a_C), so the actual (BC) side map is on its unbounded decreasing branch at (a_A). In a hypothetical strict five-tile fan, its input (z_A>a_A), hence
[
z_B=\phi_B(z_A)<\phi_B(a_A)=f(a_A)\le a_D,
]
whereas absence of a collapse at (D) requires (z_B>a_D). Contradiction. Therefore a crossing with (FG\ge h^2) forces the already established four-piece alternatives.

The local-shortest estimate is also correct. If (BC\le AB,CD), then (u\le\gamma) and (v\le\beta). Under \(\cos\epsilon\ge1/4\), monotonicity of tangent on the resulting acute angle intervals gives
[
\frac Fr\ge 2\cos\epsilon+
\frac{\sin\beta\sin\gamma}{1+\cos\gamma}
\ge\frac{1+y}{2},
quad
\frac Gq\ge\frac{1+y}{2},
quad y=\sin\beta\sin\gamma.
]
Since \((1+y)^2/4\ge y\), the crossing criterion follows.

## 5. Formal and evidential limits

I reconstructed the source Lean files and checked them with Lean 4.36.0-rc2. Both kernel checks pass. The formal files verify the rational-algebraic steps (residual selection, fifth-side shift, half-plane interpolation, barycentric coefficient identities, crossing offsets, and the shortest-side product estimate). They do **not** formalize the Euclidean strict-triangle-inequality arguments, the weighted-bisector connectedness, the topology of the fan, or the dissection construction. I therefore treat Lean as a check of the displayed algebra, not as formal verification of the full geometric theorem. No custom axioms or `sorry` are used in these files; the printed dependencies are Lean's standard `propext`, `Classical.choice`, and `Quot.sound`.

The crossing result is a sufficient condition, not a proof that one of the five crossings always satisfies it. Likewise the single-anchor theorem reduces the unresolved case to (H<0) throughout the closed central core; it does not eliminate that case. The five-versus-four-piece problem remains open in this dossier, and no complete-solution count changes.

## Exact audited source blobs

| File | Blob |
|---|---|
| `single-anchor-escape-agent77.md` | `507f59a3c2903d22411af3cf7fbf399549186095` |
| `crossing-anchor-agent77.md` | `5d3d05d967702eaae4f9542b44bcba1e85d277a8` |
| `clipped-fan-agent77.md` | `d2207e0c59d66a698183566fc976a10d66902a5c` |
| `diagonal-order-fan-agent77.md` | `499f5c78d138e3c72a940eb79e943ce08e69321f` |
| `fan-reversal-agent77.md` | `a9ac7b28f34f0d2f6830daa8cb9adab9afce4572` |
| `closed-core-fan-agent77.md` | `965f050cb37476f5b112eeeee2ed90bc23abf3d6` |
| `TangentialEscape77.lean` | `7ad2e25721107e6f337af9c465cb6eacbfd1efed` |
| `TangentialCrossing77.lean` | `ecd32b758ac5383c87278ca7cd51ab09cd4a7d88` |

## Recommended next work

A second persistent identity should independently audit the weighted-bisector path and the relative-closedness/escape step. The decisive mathematical target remains to prove (H\ge0) somewhere on the closed core, prove that a crossing anchor exists, or construct an exact counterexample to those reductions. Do not mark the original pentagon problem internally verified on the strength of this single review.