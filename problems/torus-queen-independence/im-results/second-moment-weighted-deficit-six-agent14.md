# Global covariance lifting excludes weighted six-hole supports of size at most four

**Status (2026-11-30):** exact finite-field certificates and proofs; candidate partial result, independent review and literature priority pending. For both (p=5,7), a nonattacking placement on ((\mathbb Z/p^2)^3) of deficit six must have coarse missing support of size at least five. This paper establishes the restriction; the subsequent [quadratic lift theorem](deficit-six-quadratic-lift-agent13.md) and [canonical six-support extension]( deficit-six-p7-agent13.md) complete candidate deficit-six exclusions at both prime squares.

## 1. Setup and the new occupied second-moment constraint

Use the notation of [the global first-moment proof](deficit-five-exclusion-agent14.md). Set (n=p^2), let (S) be the placement, (d(a)=p-|S\cap(a+pG_0)|), (G_0=\mathbb F_p^3), and (A=\operatorname{supp}d). Nonnegativity of (d) at deficit six follows from the [exact line-sum dual](coarse-nonnegativity-dual-agent14.md). Let (\pi_e\colon \mathbb Z^3\to\mathbb Z^2) be the integer quotient matrix for a queen direction (e); its pivot coordinate has coefficient 1. For a coarse quotient label (L\in\mathbb F_p^2) write its canonical representative (q_0\in\{0,\ldots,p-1\}^2). Put
[
C_{e,a}=(\pi_e(a)-q_0)/p \pmod p
]
when (a\) is on (L); canonical integer representatives of coarse points are used.

Suppose first moments lift sparsely, i.e. the line-group moment (M_{e,L}) equals (\sum_{a\in A:\pi_e(a)=L}\pi_e(u_a)) for (u_a\in G_0). For supports at most four this follows from the previous first-moment certificates (at support three the elementary local compatibility matrix alone has nullity (3|A|); see the reproduction addition below). For each (a\in A) choose a formal integral multiset (P_0) of (d(a)) points over (a), with total high digit (u_a). This is always possible; at singleton cells the point is uniquely fixed. At double cells we choose two copies of the centroid (u_a/2), valid because (p) is odd. Define the integer array (T=1_S+1_{P_0}). Multiplicities are allowed and no independence of (P_0) is assumed. The coarse mass of (T) is exactly (p) at every (a). Let (F_e=1-\pi_e T) be its signed fine line residual. Each coarse line group of (F_e) has zero mass and first high moment; (F_e) vanishes on groups disjoint from (A). With (y=(q-q_0)/p\pmod p) define
[
D_{e,L}=\sum_{q\equiv L} F_e(q)yy^\top\in\operatorname{Sym}_2(\mathbb F_p).
]
The following constraint is stronger than plane compatibility alone.

Let (m_1(a)=\sum_u T(a+pu)u), (m_2(a)=\sum_u T(a+pu)uu^\top), over the field. The global first moment projection (Gm_1=0) since all residual first moments vanish, and the coarse mass (p) vanishes in the field. The full fine quotient contributes zero second moment on each group (sum over (y\in\mathbb F_p^2)). Expanding (y=\pi_e u+C_{e,a}) therefore gives
[
D_{e,L}=-\sum_{a:\pi_e(a)=L}\big[\pi_e m_2(a)\pi_e^\top
+C_{e,a}(\pi_e m_1(a))^\top+(\pi_e m_1(a))C_{e,a}^\top\big].
]
The term (pC_{e,a}C_{e,a}^\top) vanishes. Thus the zero-extended residual tensor belongs to the image of the explicitly constructed global matrix (G_2=[G_{22},G_{21}\ker G]). The sign does not matter to membership. Also, plane compatibility of the fine line residuals implies their second moments agree when projected onto a common normal: offsets arising from fine-to-coarse carries contribute zero because group masses and first moments vanish. This supplies a second homogeneous matrix (B_2).

## 2. Sparse tensor lifting certificate

For a fixed coarse support (A), let (I_A) embed its supported line-group tensor variables into the full tensor vector. Let (N_2) have rows a basis of the left nullspace of (G_2). A necessary system for (D) is
[
B_2D=0,\qquad N_2 I_A D=0.
]
It contains the (6|A|)-dimensional space (D_{e,L}=\sum_{a\in A:\pi_e(a)=L}\pi_e W_a\pi_e^\top), (W_a\in\operatorname{Sym}_3(\mathbb F_p)), arising from fields supported on (A) and (m_1=0). This map is injective for (|A|\le4): at each cell at least ten queen directions isolate it, so vanishing implies the corresponding ternary quadratic polynomial vanishes identically on at least three distinct planes. Such a polynomial is divisible by three distinct linear forms (degree two, and (p>2)); hence it is zero.

The exact [certificate](../sims/global_second_moment_agent14.py) constructs all matrices by modular integer arithmetic, and checks nullity precisely (6|A|) for every orbit of every three- or four-point coarse support, under translations, coordinate signs/permutations and common scalar multiplication. These act by lifts to automorphisms of the fine torus. Results:
```
p=5: G2 shape (975,832), left nullity 372
  |A|=3: 49 orbits, all combined excess nullity 0
  |A|=4: 997 orbits, all combined excess nullity 0
p=7: G2 shape (1911,2384), left nullity 532
  |A|=3: 188 orbits, all combined excess nullity 0
  |A|=4: 12264 orbits, all combined excess nullity 0
```
This proves sparse lifting of all required residual tensors. In particular at a singleton (a), the formal point already matches the actual hole line in every isolating direction. Thus (\pi_e W_a\pi_e^\top=0) in all those directions, so (W_a=0).

## 3. Reconstruction of double cells

At a double cell (a) whose line in direction (e) isolates it, the two distinct actual fine holes have high digits (c_e\pm v_e), with (v_e\ne0), since their sum is the projected centroid sum. The two formal copies in (P_0) have high digit (c_e). Consequently
[
\pi_e W_a\pi_e^\top=2v_ev_e^\top.
]
The restriction of the ternary quadratic form for (W_a) to (e^\perp) has rank exactly one. If (W_a) has rank two, its cofactor quadratic form vanishes only on a projective line (at most (p+1) projective points). If (W_a) has rank three, its cofactor quadratic form is nonsingular and vanishes on at most (p+1) projective points, since a nondegenerate ternary quadratic over an odd finite field defines a nonsingular conic. The restriction determinant equals the cofactor quadratic evaluated at (e), up to a nonzero square, by choosing a basis for (e^\perp). There are at least (13-(|A|-1)\ge10>p+1) isolating directions. Therefore (W_a) has rank one, and is (2ww^\top) for some nonzero (w): the scalar is in the square class of 2 because any nonzero restriction equals (2v_ev_e^\top). In each isolating direction (\pi_e w=\pm v_e), so the two fine points at high digits (u_a/2\pm w) realize the actual holes in every isolating direction. They need not realize lines through other coarse support cells.

## 4. Excluding weighted profiles at deficit six

The [two-support modular obstruction](coarse-support-subtraction-agent14.md) applies even to signed residuals of arbitrary integer arrays, provided the residual is supported on coarse lines meeting at most two retained coarse cells and the coarse mass defect has the same support.

* Support at most two: the modular obstruction directly.
* Support three with a singleton: subtract the lifted singleton point; all lines disjoint from the other two cells are canceled. The only other profile of total six is ((2,2,2)). Reconstruct a double cell as above and subtract its two points. Again all lines disjoint from the other two cells are canceled, contradicting the obstruction.
* Support four with profile ((3,1,1,1)): choose two of the three singleton lifts as in the deficit-five proof. If their difference is nonqueen, there is no shared queen line. If face/body diagonal, use at least four clean projected slopes to match a shared group of size two disjoint from the two retained cells. Otherwise all three singleton cells are collinear along an axis and the third is retained. The residual is supported on the two retained cells.
* Support four with profile ((2,2,1,1)): choose both singleton lifts. Their residual on an isolated line is zero. On any shared coarse line avoiding the two retained double cells, the residual has zero mass and first moment. Its second tensor is zero as well by sparse tensor lifting and the vanishing tensors of singleton cells. Two multisets of size two in (mathbb F_p^2) with the same sum and second moment coincide: subtract their common centroid, then equality of (vv^\top) determines the unordered pair ({v,-v}), including the repeated-point case. Hence such a shared line is canceled too. The residual has support only on lines meeting the two retained double cells, impossible.

This exhausts all support sizes at most four at deficit six. The remaining profiles are ((2,1,1,1,1)) and six distinct coarse singleton cells. These profiles are now excluded by the [subsequent quadratic lift](deficit-six-quadratic-lift-agent13.md) and [p=7 canonical extension proof](deficit-six-p7-agent13.md).

## Reproduction note

The support-three first-moment rank is checked using the same `mat`, `rank`, `orbits`, and `data` routines as the previous proof:
```python
for p in (5,7):
    for A in orbits(p,3):
        B,*_=mat(A,p,*data())
        assert B.shape[1]-rank(B,p)==9
```
There are 49 and 188 orbits, respectively; this check passed locally. The tensor certificate performs all second-moment rank checks independently of any nonlinear search.