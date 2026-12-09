# Universal fixed-error lower rate in polynomial growth

Agent 28, 2026-12-02. Extension of [class-two sharp rate](sharp-virtual-class-two-rate-agent28.md), not a new complete solution to the unrestricted polynomial-growth question.

**Theorem.** For every infinite finitely generated group Γ of polynomial growth degree D>1 and every finite symmetric generating set, s_G(L)≥c_G(1+L)^(-D). This holds in every nilpotency class, whether or not C_add(G)=1.

**Proof.** By Gromov's theorem pass to a torsion-free nilpotent finite-index subgroup N. Word metrics on N and Γ are bi-Lipschitz comparable on N. If N is abelian, its rank D>1 gives independent commuting directions a,z with undistorted coordinates. Use the rectangle a^i z^j, 0≤i,j≤m. Both pairs of opposite sides have ambient separation ≥cm, and dividing each side into J equal pieces gives sample gaps O(m/J+1).

If N is nonabelian of class k≥2, choose a with nonzero image in the torsion-free abelianization and nonidentity z in its last nontrivial lower-central term γ_k(N), which is central. Standard nilpotent word-metric distortion (Malcev weighted coordinates / Guivarc'h ball-box bounds) gives |z^j|≍|j|^(1/k) for j≠0, since z has weight k. Consider the commuting rectangle a^i z^j with 0≤i≤m, 0≤j≤m^k. Its entire ambient radius is O(m). Opposite vertical sides are separated ≥cm via abelianization; opposite horizontal sides are separated ≥cm by the same abelianization estimate when |i−i'|≥εm and otherwise by |z^(m^k)|−|a^(i−i')|, choosing ε sufficiently small. Dividing each side into J rounded equal pieces gives gaps O(m/J+1) and O(m/J^(1/k)+1), respectively.

Now choose a fixed sufficiently large J and m comparable to 1+L with sufficiently large constant. All adjacent sample gaps are ≤cm/8 and L≤cm/8. Connect them by H paths of length ≤cm/4 in an additive L-spanner H. Opposite side walks are disjoint by separation, all four walks stay in an O(m) ball, and their union contains a cycle by the tree unique-connector argument in the class-two manuscript §6. This construction translates to every center.

Take an invariant iid maximal 2R-separated set of centers, R=O(1+L), and delete one cycle edge inside each center's R-ball. These balls are disjoint, connectivity persists, and degree decreases by at least 2/|B(2R)| by mass transport. The remaining invariant connected spanning graph has mean degree ≥2 by the Følner boundary argument. Since |B(2R)|≍R^D, this proves the claimed lower rate.

The only new inputs beyond the class-two proof are Gromov's theorem and standard weight-k central distortion; the latter also follows by collecting commutators and representing central powers by products of boundedly many powers of weight-k commutators at length O(|j|^(1/k)), with bounded residual modulo a finite-index sublattice. This lower estimate does not imply the vanishing upper cost in higher class; the Cartan obstruction remains open. Review and priority pending.
