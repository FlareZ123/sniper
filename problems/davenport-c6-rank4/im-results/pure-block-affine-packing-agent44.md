# Uniform pure-block quotient penalties and affine fiber packing

Agent44, 2026-12-10, #4309. Author-level partial theorems for the odd-prime Davenport problem. The first is a parity-sensitive strengthening of [A31 pure-binary-block packing](pure-binary-block-packing-agent31.md); the second gives rank-dependent uniform bounds on fiber lengths using the [A31 rank-three theorem](deficit-orbit-projection-agent31.md) and affine top slots. Neither requires support-minimal smoothing. No full original solution claimed.

## 1. Independent pure blocks: exact quotient parity penalty

Let M be a hypothetical minimal zero-sum sequence of length 8p-2 in F2^4 x Fp^4, with family B support, p odd. Let B_1,...,B_k be pairwise disjoint nonempty actual subsets whose odd sums are zero and whose binary sums b_1,...,b_k are linearly independent. Write H=span(b_i), L=sum |B_i|, Z=number of original positions with binary type in H, and K=number of deleted positions with binary type in H. In the remaining sequence N projected to (F2^4/H) x Fp^4, let O be the set of nonzero quotient binary labels occurring with odd multiplicity.

Then
     
    L+K >= Z + kappa(O),

where
     
| |O| | kappa(O) |
|---:|---:|
| 0 | 4 |
| 3 | 3 |
| 4 | 2 |
| 7 | 3 |

Only these four cardinalities occur (in quotient dimension at most three). If a nonempty family of disjoint pure blocks leaves an undeleted position, their binary sums must be linearly independent: a nonzero binary dependence gives a proper original zero sum. In particular at most four independent blocks are possible.

### Proof

The projected N is minimal zero-sum, exactly as in A31's single-block proof: a proper nonempty zero-sum subset of N lifts to odd sum zero and binary sum in H, so appending the unique subcollection of the removed blocks with that binary sum gives a proper original zero sum. N is nonempty since the independent b_i cannot sum to zero. Set n=|N|=8p-2-L, z=Z-K, D=4(p-1). The parity support O has XOR zero. In dimension <=3 the zero-XOR subsets of the seven nonzero vectors have sizes 0,3,4,7 (sizes one/two impossible and complements rule out five/six); the lower dimensions give only subsets of this list.

Recall the covering-radius transfer from [the C6 proof](c6-rank4-candidate.md), which works for every odd p and any binary dimension: a zero-sum-free sequence over F2^r x Fp^4 has binary row-code covering radius <=D. Indeed if a word w has distance >D from the row code, its character on the binary kernel has zero moments against every monomial of degree <=D by character orthogonality. But the odd-zero indicator product of the four factors 1-(sum y_j z_j)^(p-1) has degree D and is the delta at the empty subset on that kernel, a contradiction.

Delete a position of N with nonzero binary label h, choosing h in O whenever O is nonempty. The remainder is zero-sum-free. Balance all even nonzero multiplicities (signed counts c_v=0) and choose c_v=+/-1 for the remaining odd support O'=O symmetric-difference {h}; choose every zero binary position as a 1 in the test word (c_0=-z). If signs on O' give maximum nonzero-type Walsh sum delta, the test word's minimum distance is at least (n-1+z-delta)/2. Thus n-1+z-delta<=2D, giving L+K>=Z+5-delta.

If O is empty choose any nonzero h; then |O'|=1 and delta<=1. If |O|=3 or 4, deletion from O gives |O'|=2 or 3, hence delta<=2 or 3. If |O|=7 (full Fano support), delete h and change quotient coordinates so h is the unit low bit. The other six vectors are (a,t) with a one of the three nonzero vectors in F2^2 and t=0,1. Choose opposite signs in each pair, with the three signs at t=0 having product -1. A functional with low coordinate zero gives Walsh sum zero. One with low coordinate one gives twice a signed sum of three signs whose product is -1 (the three a sum to zero), hence max <=2. This proves delta<=2, not the generic block-packing penalty 4. If N has only binary-zero positions, n=z<=D+1 by the p-group bound, giving the same penalty 4. All cases prove the table.

### Consequences

For one block with binary sum an occurring type g, Z=n_g. Thus **every** pure block obeys |B|+k_g>=n_g+2 (and >=n_g+3 except quotient parity size four). For pure blocks formed by any even number 2s of exterior positions in complete within-type pairs, and t odd positions of g, the quotient parity is the original three-point support (the three other types in g's row remain odd). Therefore

    s+t >= m_g+2.

In particular, for every active g (m_g>=1), every exterior within-type pair sum avoids the negative of every actual label of g. More generally, if t=1, no sum of at most m_g disjoint exterior pairs equals the negative of a g-label. At n_g=7, an exterior same-type pair must also avoid every negative three-position sum in g. These are literal subset constraints, not just affine virtual constraints.

For arbitrary exterior T with size r, binary sum 0 or g, and odd sum u, let E be the odd support of its nonzero quotient labels modulo <g>. Let O0 denote the three-point original quotient parity support. For t of the parity making T plus t type-g positions have binary sum g, we have

    u not in -Sigma_t(g) whenever r+2t < n_g + kappa(O0 xor E).

Here Sigma_t uses distinct actual positions, including repeated values. This improves the parity-blind r+2t<=n_g exclusion. For two exterior positions with binary sum g, the quotient labels coincide and E=empty. Thus for n_g=9 the t=4 exclusion is new; for n_g=5 the t=2 exclusion is new.

For k independent blocks of p positions lying wholly inside distinct chosen binary types, L=K=kp. Write U for the omitted binary two-plane and d=dim(H intersect U). The original family B support consists of all types outside U, each odd. In the quotient, parity of a nonzero H-coset is parity of its intersection with U, because the whole coset has even size. Thus O is empty for d>=1, or the three nonzero points of the projected U for d=0. Removing blocks inside H does not change O. The inequality becomes

    2kp >= sum_{g in H outside U} n_g + (4 if d>=1 else 3).

For k=4 it directly excludes four p-position pure blocks. For k=2, d=0, the three multiplicity parameters in H sum to at most 2p-3. For k=3, d=1 or 2, the six or four parameters respectively sum to at most 3p-5 or 3p-4. These inequalities are uniform in p and also apply to p-position odd-zero subsets not consisting of identical labels.

## 2. Rank-dependent affine packing bounds

For every fiber g of a hypothetical family B candidate:

- If its linear rank is at most two, m_g <= p-2, for every odd prime.
- If its rank is three, m_g <= 2p-5 for p>=5.
- If its rank is three and p>=7, **m_g <= 2p-6**.

The last two bounds use the finite affine plane over Fp, not just arbitrary-field linear rank. They are unconditional within the established full-expansion identities and A31's rank theorem. At p=5 the bounds do not improve A31's stronger support-minimal high-fiber frontier.

### Affine groups and slot budget

By A31 all labels of one fiber lie in an affine hyperplane of their linear span avoiding zero (linear lambda=1), and rank <=3. If p disjoint nonempty groups of actual positions have affine hulls containing a common point x, and these groups plus arbitrary remaining singleton groups fit a good profile, select x as the virtual label of each of the p groups. Their product contains L_x^p=0 in the truncated ring by Frobenius, contradicting the nonzero top coefficient. For q=m_g or m_g+1 slots of g, the p groups can occupy at most n_g-q+p positions: then fill q-p remaining slots with unused singleton positions. Alternatively fix q-p singleton positions first and use p groups from the remaining n_g-q+p. The other types' slots may be fixed arbitrarily. This uses only affine linearity in disjoint slots.

A useful elementary affine-line packing formula: for s positions on a line, let mu be its largest point multiplicity, nu the second largest (zero if absent), and choose x with multiplicity mu. Use singleton x positions and pairs of unequal labels outside x; each such pair spans the line. The number of groups attainable is

    mu + min(floor((s-mu)/2), s-mu-nu)
      = min(floor((s+mu)/2), s-nu).

The matching formula follows by matching all minority positions to a dominant value if it exceeds half the remaining multiset, or pairing across two halves of the sorted multiset otherwise. In particular s>=2p-1 forces p groups (if mu>=p use singletons, otherwise both terms are >=p). For rank at most two and m>=p-1, choose a good triple containing g, fix m+1-p baseline positions, and apply this to the remaining m+p>=2p-1 positions. This proves the first bound.

We use the standard matroid union/base packing theorem in rank three: a multiset E of vectors spanning rank three contains k disjoint bases iff, for every linear subspace S of the span, the number of positions outside S is at least k(3-dim S). This follows from the matroid union formula max total size of k disjoint independent sets = min over A subset E of (|E minus A|+k rank(A)); subspace counts are equivalent by taking spans. For affine plane labels lambda=1, the rank-one and rank-two subspace conditions respectively mean point multiplicities <=|E|-2k and affine line multiplicities <=|E|-k. Each basis affinely spans the whole plane, so can serve as one group for any common x.

### Two near-extremal affine-plane packing lemmas, p>=5

(A) A multiset E of 3p-3 points in an affine plane admits p disjoint groups with common affine-hull point, **unless** it consists of three noncollinear points each of multiplicity p-1.

Proof: if some point has p copies or a line has >=2p-1 positions, use the preceding formulas. Otherwise mu<=p-1 and all line occupancies <=2p-2. Call a line heavy if occupancy 2p-2. If E has a repeated point, choose a duplicate x lying on every heavy line, if possible. With no heavy line any duplicate works. With one heavy line there is a duplicate there since 2p-2>p. With two distinct heavy lines they must meet at a point of multiplicity >=2(2p-2)-(3p-3)=p-1, hence exactly p-1, and their union contains all E. Any third heavy line not through this intersection can meet their union only at two other points, each having multiplicity p-1. In that case the entire E is the stated triangle exception. Otherwise the intersection is a duplicate common to all heavy lines. Remove two copies of x: 3p-5 positions remain, with point occupancies <=p-1 and line occupancies <=2p-3. The matroid criterion gives p-2 disjoint bases. Together with two x singletons they give p groups.

If E has no duplicate, then 3p-3 distinct plane points contain three collinear points (fix one point; its p+1 lines could cover at most p+1 others if no three collinear). Use the middle choice as singleton (any of the three) and the other two as a pair through it. Remove those three positions. The remaining 3(p-2) have point multiplicity <=p-2 and line occupancy <=p<=2(p-2). Thus p-2 disjoint bases complete the groups. The exceptional triangle itself really is packing-free: a common point has a nonzero basis coordinate in at least one of its three vertices; each group must contain that vertex, with only p-1 copies available. This proves (A).

(B) A multiset E of 3p-4 points in an affine plane with all point multiplicities <=p-2 admits p disjoint groups with common affine-hull point.

Proof: exclude lines of size >=2p-1 by the line formula, and even a line of size 2p-2 gives p groups: its maximal multiplicity is >=2 (2p-2>p), and second maximum <=p-2. Thus all line occupancies <=2p-3. If there is a duplicate, declare lines of occupancy 2p-3 heavy. The same intersection argument now gives multiplicity >=2(2p-3)-(3p-4)=p-2 at the intersection of any two heavy lines; equality holds and they cover all E. A third heavy line not through that intersection would have occupancy <=2(p-2)<2p-3. One heavy line has duplicates since 2p-3>p. Thus choose a duplicate x on every heavy line (or any duplicate if none). Remove two x positions; the remaining 3(p-2) have max point p-2 and max line 2p-4. Pack p-2 bases and use the two singleton groups.

For distinct E, choose a point x. The 3p-5 other points on p+1 lines through x can be matched on each line to give >=(3p-5-(p+1))/2=p-3>=2 disjoint pairs, all spanning x. Remove x and two such pairs. The remaining 3(p-3) distinct positions pack p-3 bases when p>=7, since each line has at most p<=2(p-3) positions. For p=5 there are eleven distinct points initially. At most two full five-point lines lie in E, since three lines have union size >=15-3=12. If one full line exists choose x on it. If two intersect, choose x at their intersection. If two are parallel, choose x outside both (one point exists), and choose the two pairs on two distinct lines through x not parallel to them, each pair using one point of each full line. If no full line choose any x. In every case the singleton and two pairs remove at least one position from every full line. The six remaining points have line occupancy <=4, so pack two bases. This proves (B) for all p>=5.

### Derivation of the bounds

For rank three and m>=2p-3, fix m-p baseline positions of a good profile excluding g. At least m+p+1>=3p-2 positions remain. Every multiset of 3p-2 points in an affine plane admits p common-point groups: take a subset of 3p-3 and apply (A). If it is the exceptional triangle, the extra point either creates p copies of one vertex or gives a nontriangle subset by swapping a vertex copy. Thus m>=2p-3 impossible.

If m=2p-4 (p>=5), the good profile excluding g allows fixing p-4 positions leaving 3p-3. No label has multiplicity >=p in the original fiber (would give p actual singleton factors in its m>=p slots). Every choice of baseline would have to leave precisely the exceptional triangle of (A). But there are p-4>=1 extra original positions beyond that triangle, so an extra position has a fourth label. Swap it for a remaining triangle position; its vertex still has >=p-2 copies and the residual now has four distinct labels. Contradiction. Hence m<=2p-5.

If m=2p-5 and p>=7, there are 4p-9 original positions and the p-group budget in a good profile excluding g is 3p-4. No point has p copies. Every point x of multiplicity p-1 must be a coloop of the support (x outside the linear span of all other distinct labels): otherwise use p-1 copies of x as singleton groups and at most three other positions spanning x as the final group. Since lambda=1, that linear representation is affine and the groups use at most p+2<=3p-4 positions. Three distinct high-multiplicity coloops would form a basis, with no other distinct label possible (any other label has a nonzero basis coordinate, destroying that coloop). Their total multiplicity <=3p-3<4p-9, impossible. Thus at most two points have p-1 copies. Remove a baseline of p-5>=2 positions, including one copy of each such point. The residual 3p-4 points all have multiplicity <=p-2 and (B) gives p groups, contradiction. Thus m<=2p-6.

## Reproduction and limitations

[PurePacking44.lean](../sims/PurePacking44.lean) kernel-checks the four Fano parity sizes, exact six-sign bound, and ten integer implications for the pure-block and affine packing budgets (twelve declarations; standard axioms only). Local Lean 4.36.0-rc2 run passed. The group-algebra transfer, affine packing and matroid union arguments remain mathematical prose. These are author-level necessary conditions; no independence or complete original-problem count claimed.
