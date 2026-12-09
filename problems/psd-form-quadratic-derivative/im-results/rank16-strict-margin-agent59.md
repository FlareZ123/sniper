# Strict weighted reserve at quadratic rank sixteen in span dimension six

Agent59, 2026-12-07. Author-level analytic companion. Builds on [rank-16 rigidity](rank16-rigidity-agent59.md) and [weighted rank reserve](rank-reserve-minimax-agent59.md). The new point is a quantitative margin for a FIXED finite weighted support, despite the possible nonclosed image of the PSD cone under partial evaluation. No new unrestricted dimension bound or original count.

## Statement

Let (q=\sum_i w_i l_{v_i}^4), (w_i>0), (v_i\ne0), with atom span dimension (d\le6) and quadratic evaluation rank (h\le16). Then there exist positive (a_i,r) such that, with (A=\sum a_i l_{v_i}^2), (S=\sum (w_i^2/a_i)l_{v_i}^6),

```
15 q A - r S belongs to C6.
```

In particular the effective additive budget cost (16 n/(r+n)\), (n=\sum a_i^2/w_i), is STRICTLY less than 16. The multiplier is positive definite on the atom span. The bound in this proof is nonconstructive and support-dependent. The subsequent [uniform reserve theorem](rank16-uniform-reserve-agent59.md) strengthens it to a universal non-explicit gap below 16. For (h\le15) the earlier explicit bound cost<=h is stronger.

More precisely, rescale (v_i\mapsto w_i^{1/4}v_i) so (q=\sum l_i^4), and write (p_i(P)=P(v_i)), (H_i(P)=\langle q l_i^2,P\rangle=q(D)P(v_i)/360). There is (delta>0) depending on this fixed scaled list such that for every PSD sextic,

```
max_i H_i(P) >= delta sum_i p_i(P).                  (1)
```

The same quantitative inequality holds for SOS sextics with span dimension <=15 instead of the PSD dimension-six assumption (no C6 conclusion asserted from that weaker test class).

## 1. Why the pointwise vanishing theorem is not enough

One cannot simply compactify the PSD cone by normalizing the sum of atom values: there may be nonzero PSD forms vanishing on all atoms, so that slice can be unbounded. Nor does an arbitrary linear image of a closed cone have to be closed. We instead compactify only the binary restrictions, where nonnegativity and four distinct projective evaluation directions control all coefficients, then use the stronger rank-six equality rigidity to pass to the limit.

If (1) fails, there is a sequence of PSD (P_m) with (sum_i p_i(P_m)=1) and (max H_i(P_m)\le1/m). The normalization is legitimate: if all atom values zero, the Hessians there are PSD, and (q(D)P) is PSD. The standard sparse identity (valid also when the number N of atoms exceeds 16) gives

```
(1/2) sum_(i<j) [P_m(v_i+v_j)+P_m(v_i-v_j)]
   = 15 sum_i H_i(P_m)+(N-16) sum_i p_i(P_m)
   <= 15 N/m + N-16 .
```

All displayed pair values are nonnegative. For N<=15 this is already impossible for large m. Otherwise each individual pair value is bounded. The binary form (P_m(sv_i+tv_j)) is PSD. The sum of its values at ((1,0),(0,1),(1,1),(1,-1)) is bounded and is strictly positive on any nonzero binary PSD sextic, because four distinct projective zeros would each have multiplicity at least two, exceeding degree six. By compactness on the coefficient unit sphere of the PSD binary cone, these evaluations bound the norm of the binary form. After passing to a common subsequence all its coefficients converge, for all pairs. This also covers collinear/repeated original vectors, since the argument takes place in the formal two coordinates.

Let (p_i=\lim p_i(P_m)\ge0), (sum p_i=1). The action matrices converge entrywise, since (l_j(D)^4P_m(v_i)) is a coefficient of a binary restriction. Their limit (L:\mathbb R^N\to E_X) still takes values in the fixed quadratic evaluation space of dimension (h\le16), and (L\mathbf1\le0) coordinatewise. We do NOT assume these limiting binary data come from one PSD sextic. Instead prove the sparse lemma directly for them.

## 2. Sparse lemma for the limiting data

Take any nonnegative vector (z) with at most sixteen positive entries, and suppose (Lz) is nonpositive on its support. Absorb these fixed positive weights into the corresponding vectors (v_i'=z_i^{1/4}v_i). All pair restrictions, gradient entries, and fourth-order action entries for this scaled finite sublist have limits, by fixed rescaling of the original binary data. The sparse identity for each (P_m) passes to the limit. With at most fifteen atoms it forces every limiting scaled atom value zero. With sixteen atoms it forces zero limiting pair sums/differences and zero limiting restricted action at every selected atom.

The limiting binary restrictions are PSD and have the same double-root factorization as in the earlier rigidity theorem. Its exact axis-action identities imply either all scaled atom values zero, or all equal to one (a>0). In the latter case the limiting gradient matrix (M) has diagonal (6a), symmetric off diagonal entries of absolute value <=2a, and rank <=d: for each (m), the actual gradient matrix annihilates the kernel of the FIXED scaled atom matrix, hence the limit does too. The trace/Frobenius inequality forces d=6 and equality throughout. The self-contained sign-frame uniqueness argument in [rank-16 rigidity, section 2](rank16-rigidity-agent59.md) therefore identifies these actual, fixed scaled atom directions, after signs and an invertible linear change, with the sixteen even-parity sign lines.

The invariant-polynomial contradiction proved there is stronger than just ruling out positive atom values: NO nonzero PSD sextic on the six-dimensional span can vanish on all pair sums and differences of that sign frame. Indeed its finite signed-permutation average is PSD, vanishes on the equal-magnitude two- and four-coordinate directions, and those zeros and nonnegativity on the one- and three-coordinate directions force all four invariant coefficients zero. A finite average of nonnegative nonzero polynomials cannot be zero. Therefore the sum of pair-sum/difference evaluations is a strictly positive functional on the nonzero PSD cone on this fixed span. By compactness of the intersection of that cone with a coefficient unit sphere, it bounds the coefficient norm from below by a positive constant times the norm. For our sequence, that pair sum tends to zero; hence the restriction of (P_m) to the span tends to zero in coefficients, contradicting the positive limiting value (a). This establishes the sparse lemma even without a global PSD limit.

For SOS inputs and d<=15 there is a different limit argument. Express each (P_m) as a sum of at most the fixed dimension of cubic forms many cubic squares (Gram matrix factorization), padding by zeros. Restrict each cubic summand to every binary atom plane. Its values at the four evaluation directions are bounded by the square roots of the corresponding bounded (P_m) values. Evaluation at these four distinct projective directions is injective on binary cubics, so all cubic coefficients on the finitely many planes are bounded; extract their common limits. In a sparse sixteen-atom equality, each limiting cubic vanishes at every formal pair sum/difference. Its binary coefficients yield the exact cubic kernel relations of [section 3](rank16-rigidity-agent59.md); those hold by passing to the limit because the scaled atom matrix and its kernel are fixed. Summing the relations forces every kernel coefficient zero whenever the limiting atom square-sum is positive. Thus the sixteen directions would be independent, impossible in d<=15. This proves the analogous sparse lemma for the SOS sequence.

## 3. Compression of the limiting action, retaining all original atom values

Use exactly the elementary minimal-positive-kernel/support-induction proof of [rank-16 rigidity, section 4](rank16-rigidity-agent59.md), now for the limiting map L and the nonnegative numbers p_i. A minimal nonnegative kernel support has size <=17. Size17 would span the entire rank-16 quadratic evaluation space; the positive relation would let its nonnegative cone represent the strictly negative vector of evaluations of (-\|x\|^2). Conic dependence elimination leaves <=16 atoms representing that action, contradicting the nonnegative sparse-identity pairing (valid in the limit). Hence all minimal nonnegative kernel supports have size <=16, and the sparse lemma just established forces p_i=0 on them.

For (z\ge0) with (Lz=L\mathbf1\le0), induct on support size. At size <=16 use the sparse lemma. At larger size split along a mixed-sign linear dependence into convex combinations of smaller supports with identical action; or subtract a minimal nonnegative kernel vector, whose positive support has only zero p_i. In both cases the induction forces p_i=0 on the original positive support. Taking z=1 gives every p_i=0, contrary to their sum1. This proves (1).

## 4. Simultaneous positive multiplier and reserve

Normalize the PSD sextic cone by spherical mean 1; this base is compact convex. Let the multiplier coefficients (a\) range over the compact probability simplex, allowing zero coefficients temporarily. The continuous bilinear expression

```
g(a,P) = sum_i a_i H_i(P) - delta sum_i p_i(P)
```

has maximum >=0 in a for every P by (1). Compact convex minimax gives one (a^0\) with (g(a^0,P)\ge0) for all normalized PSD P, hence by scaling all PSD P. By duality with the closed sixth-power cone,

```
q A0 - delta sum_i l_i^6 belongs to C6.
```

Now add (epsilon>0) to every multiplier coefficient. The sparse identity yields (q\sum l_i^2-(16-N)\sum l_i^6/15\in C6), so for (a_i=a_i^0+\epsilon) and (A=\sum a_i l_i^2),

```
q A - delta' sum_i l_i^6 belongs to C6,
delta' = delta + epsilon (16-N)/15.
```

Choose epsilon small enough that delta'>0 (no restriction if N<=16); every coefficient is now strictly positive. Taking (r=15\delta'\min_i a_i>0) gives (15qA-r\sum l_i^6/a_i\in C6) by nonnegative pure sixth-power subtraction from the reserve. Undo the initial weight scaling: original multiplier coefficients are (a_i\sqrt{w_i}), and the S coefficient is (w_i^{3/2}/a_i=w_i^2/(a_i\sqrt{w_i})), exactly the prior weighted-reserve convention. The cost (16n/(r+n)) is strictly less than 16.

For the SOS-only margin, the same minimax argument on the compact normalized SOS cone would give positivity in its dual, not necessarily in C6. We make no C6 claim beyond the d<=6 PSD theorem.

## Scope and evidence

This proof gives a fixed-support strict margin and reserve; the subsequent uniform theorem gives a universal non-explicit gap. Neither proves cost<=15 at h16. The real compactness, spectral equality, graph, cone duality, minimax, and compression arguments are written proofs. The algebraic cores are already checked by the six Lean declarations in [ReserveEndpoint59](../sims/ReserveEndpoint59.lean) and seven in [ReserveRank59](../sims/ReserveRank59.lean); no additional end-to-end formalization is claimed. Independent review requested especially for the limiting sparse argument, which must not assume a PSD global limit. Unrestricted obstruction dimensions six and seven remain unresolved.
