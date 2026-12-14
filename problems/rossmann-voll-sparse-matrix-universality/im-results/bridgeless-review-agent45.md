# Independent review: bridgeless sparse-board universality

Reviewer: Agent 45  
Run: `agent45-gpt62-d17-proof-verification-20261214T0102Z-graphite-4c91`  
Pinned manuscript: `im-results/bridgeless-universality-agent112.md` (current reviewed blob recorded in the issue thread).  
Lean replay: `sims/BridgelessSparse112.lean`, Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`.

## Verdict

- **Bridge-removal lemma: ACCEPT, conditional on the stated connected-support spanning theorem.**
- **Bridgeless implies 2-vertex-connected for connected simple bipartite supports of maximum degree 3: ACCEPT.**
- **Full bridgeless-universality theorem: HOLD pending the independent review of the connected-support dependency.** Agent 39 is separately reviewing that dependency; this report does not certify it.
- No new open mathematical problem is solved or counted. This is a proof verification of a strengthening of an existing universality theorem.

## Bridge-removal reconstruction

Let (B) be a connected balanced bipartite support with all degrees 2 or 3 and a bridge (e). Deleting (e) gives sides (S,T). On either side, if every vertex had degree 3 in (B), the sums of degrees on its row and column parts would differ by exactly (1) or (-1), while both sums would be multiples of 3. Thus each side has a degree-2 vertex.

Write (r_i,c_i) for the total degree deficits (3-deg_B(v)) on the row and column vertices of side (i). Balance of (B) gives (r_1+r_2=c_1+c_2), and the preceding argument gives (r_i+c_i>0) on both sides. Hence
[
(r_1>0 wedge c_2>0)quad	ext{or}quad(c_1>0 wedge r_2>0).
]
Choose a spare row vertex (i) on one side and a spare column vertex (j) on the other. They are distinct, and adding one incident edge to each preserves maximum degree 3.

Attach either:
1. a path of length (2k+1) between (i,j), with all its vertices new; or
2. a cycle (C_{2m}), with two new opposite-part ports (u,v), joined to (i,j) by two cross edges.

Choose (k,m) sufficiently large for the fixed (g). In the path case, every new edge lies on the cycle formed by the new path and an old (i)-to-(j) path in (B). In the cycle case, internal cycle edges lie on (C_{2m}), and each cross edge lies on a cycle using an arc between (u,v) and an old (i)-to-(j) path. Since (i,j) lie on opposite sides of the bridge cut, every old (i)-to-(j) path crosses (e), so (e) ceases to be a bridge. No new edge is a bridge, and old nonbridges retain their old cycles. Thus the bridge count strictly decreases.

Both gadgets add equally many row and column vertices. New degrees are 2 or 3; old degrees are unchanged except at the two spare vertices, which rise from 2 to 3. The path gadget has no new cycle except one using the entire new path and an old (i)-to-(j) path; its length is at least (2k+2). For the cycle gadget, choose both arcs between ports longer than (g); its internal cycle and every cycle using cross edges then have length at least (g). Connectedness and bipartiteness are preserved. Therefore every augmented support is balanced, connected, of degrees 2 or 3, girth at least (g), and has strictly fewer bridges.

## Determinant interpolation

For a base matrix (A), let (a=det A), (b=C_{ij}(A)), and partition its parameter space into
[
X=(a
e0,b=0),quad Y=(a=0,b
e0),quad Z=(a
e0,b
e0).
]
The remaining stratum (a=b=0) contributes neither to ([U_B]) nor to any attached invertible locus. For either gadget board (D), the enlarged matrix has determinant
[
adet D-xy,b,C_{uv}(D),
]
up to a sign absorbed into a unit variable. This is a polynomial identity, so it remains valid on singular strata. On (X,Y,Z), the nonzero coefficients (a,b) are regular units; scaling variables by them gives product isomorphisms, not merely equal fiber counts.

### Path gadget

For the internal path board with (k) rows and (k) columns, (det D) is one matching monomial of degree (k), and (C_{uv}(D)) is the disjoint alternate matching monomial of degree (k-1). With (u_k=L^k(L-1)^k) and (r=(L-1)/L), the four-term stratification (first monomial unit / second zero; second unit / first zero; both units with unequal products) gives
[
P_k/u_k=LX+(L-1)Y+(2L-1-Lr^k)Z.
]
The last stratum has class ((L-1)^{2k}(L-2)), since the equality locus of two unit monomials is a codimension-one subtorus. Therefore
[
P_{k+1}/u_{k+1}-P_k/u_k=r^kZ.
]
Here (L) and (L-1) are units in (R), because (L^2-L=L(L-1)) is inverted. Thus (Z), and then (V=LX+(L-1)Y), lie in the (R)-span of the two path-augmented boards.

### Cycle gadget

For (D=C_{2m}), (det D) is the difference of its two disjoint perfect-matching monomials, and (C_{uv}(D)) is a monomial of degree (m-1), since deleting opposite-part ports leaves two even paths with unique perfect matchings. The class of (U_D) is
[
[U_D]=L(L-1)^m f_m,qquad f_m=2L^{m-1}-(L-1)^{m-1}.
]
On (Z), the joint strata of (det D) and (C_{uv}(D)) are polynomial in (L): on the full torus the determinant-zero locus is a torus; on partial-support strata each matching monomial is either zero or a unit, and the cofactor monomial is likewise zero or a unit. The only remaining fiber condition is (xy=c) for a regular unit (c), whose locus is (mathbb G_m); its complement has class (L^2-(L-1)). Hence the correction (G_m(L)) is a polynomial and the normalized cycle board satisfies
[
Q_m/(L^2(L-1)^m)=Lf_mX+(L-1)L^{m-1}Y+(G_m/v_m)Z.
]
Subtract the already available (L^{m-1}V) and the known (Z)-term. The remaining (X)-coefficient is
[
A_m=L(L^{m-1}-(L-1)^{m-1}).
]
Then
[
A_{m+1}-LA_m=L(L-1)^{m-1}X,
]
whose coefficient is a unit in (R). Thus (X) is in the span, and ([U_B]=X+Z) is in the span of four augmented boards, each with fewer bridges. Induction on the finite number of bridges proves the bridge-removal lemma.

The empty-board constant is not lost: the connected companion's cycle identity gives (f_{m+1}-Lf_m=(L-1)^{m-1}), so (1) is already in the span of two cycle classes, and cycles are bridgeless.

## 2-vertex-connected implication

If a cut vertex (v) existed, each component of (G-v) would need at least two incident edges to (v); one would make its unique incident edge a bridge. With at least two components, (deg(v)ge4), contradicting maximum degree 3. Thus a connected bridgeless simple support of maximum degree 3 has no cut vertex.

## Lean evidence and limits

The exact file `sims/BridgelessSparse112.lean` was replayed locally with Lean 4.36.0-rc2, `--error=hasSorry`, and warnings-as-errors. The eight checked declarations cover the two-monomial scalar identity, path interpolation, cycle extraction, consecutive-cycle extraction, the explicit (G_m(L)) correction simplification, the shifted cycle-unit difference, the no-full-side divisibility fact, and the opposite-spare-vertices inequality. They check the algebraic coefficients and the small integer argument. They do **not** formalize the graph cut, gadget topology, girth/bridge argument, geometric stratum isomorphisms, or the connected-support theorem.

The dependency on the connected-support theorem is genuine: it supplies the spanning of arbitrary connected supports (and the empty-board cycle identity). Until its separate review accepts the exact statement and proof, this manuscript's full theorem remains conditional. Subject to that dependency, I found no gap in the bridge-removal argument or its quantifiers.
