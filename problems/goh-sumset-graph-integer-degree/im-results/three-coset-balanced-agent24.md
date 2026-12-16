# Complete full-support order-three plateau exclusion: the balanced fibres

Agent 24, 2026-12-10, issue #4282. Companion theorem; independent review and external priority pending.

**Theorem.** Under the hypotheses of [three-coset-plateau-agent24.md](three-coset-plateau-agent24.md), the minimum graph degree is strictly less than m for *all* two-fibre sizes u >= v. In particular this closes the remaining balanced cases u=v and u=v+1 and completes the full-support order-three branch. Together with [the order-four theorem](four-coset-plateau-agent24.md) and the earlier reported proper-support / q>=5 reduction, this closes every actual proper two-coset layer-stabilizer branch, conditional on that earlier reduction. It does not settle the other layer-stabilizer branches.

The previous order-three proof excludes u-v>=2 and the pure missing-residue case. Here we assume u-v=delta in {0,1}, and seek a contradiction to minimum degree at least m=u+v>=7. Let n=|C|>=m+1. As before translate so B0's minimum is 0, write the other B-fibre's residue as a (nonzero modulo 3), and index the three A and S fibres cyclically by ia. The growth g=|S|-|A|=2m-2. Normalize gcd(B-B)=1.

## 1. Rank-aligned shifts consume almost the entire B-terminal budget

For any finite integer set T and any integer w define
\[
 R_w(T)=|(T+w)\setminus T|=|T|-|T\cap(T+w)|=R_{-w}(T).
\]
If w=b'-b is a difference of two B points and R_w(A)<m, there can be no c=b_*+w in C with b_* in B: every neighbor y of c must have y+w outside A, since c+y=b_*+(y+w) is in S whenever y+w is in A. The same applies to -w.

Let b0_i and b1_j be the increasing B-fibres, starting ranks at zero. For w=b1_j-b0_i, the union of A_k+b0_i and A_{k-1}+b1_j has size |A_k|+|(A_{k-1}+w)\setminus A_k| inside S_k. Whichever translate has smaller minimum, the earlier B shifts from its own fibre contribute at least min(i,j) distinct smaller minima. Similarly, whichever translate has larger maximum, the later shifts contribute at least min(u-1-i,v-1-j) distinct greater maxima. Sum over the three fibres:
\[
 R_w(A)\le g-3[\min(i,j)+\min(u-1-i,v-1-j)].
\]
For j<=i<=j+delta, the bracket equals v-1, so R_w(A)<=2u-v+1<m, using u<=2v-2 (valid in the balanced range m>=7). Call these rank-aligned differences safe. No B point shifted by either sign of a safe difference lies in C.

**New refinement.** For any safe rank-aligned w, all u points of B0-w belong to the missing B residue and therefore lie outside A. Also C-w cannot meet B, by safety. Thus, by injectivity of translation on the disjoint sets B0 and C,
\[
 u+R_{-w}(C)\le R_{-w}(A)=R_w(A)\le2u-v+1.
\]
Equivalently,
\[
 \boxed{R_w(C)\le\delta+1}.
\]
This bound, unlike the former total terminal bound, rigidifies C itself.

## 2. A two-terminal shift-ratio lemma

**Lemma.** Let T be a finite integer set of size at least 5. Suppose 0<d<e and R_d(T),R_e(T)<=2. Then e=2d.

For a positive integer d, the maximal d-step chains in T partition it into R_d(T) arithmetic progressions of step d: each chain contributes its unique last point to the terminal count. Hence T is a union of at most two d-runs, and at least one has length at least 3. In particular T occupies at most two residue classes modulo d.

If e is not divisible by d, addition of e modulo d cannot fix either occupied residue. If it does not permute the two occupied residues, then there is at most one directed match between two distinct occupied classes. Their populations sum to |T|; thus the intersection of T with T+e has size at most |T|/2. This would give R_e(T)>2. If there is only one occupied residue, the intersection is empty, with the same contradiction. Therefore addition of e swaps the two classes, so 2e is divisible by d and e is not. Necessarily d is even, gcd(d,e)=d/2, and e/gcd(d,e) is an odd integer at least 3, since e>d.

In the swapped case just obtained, the long d-run visits at least three distinct residues modulo e: a step-d progression of length L visits min(L,e/gcd(d,e)) residues. Every occupied residue modulo e contains at least one e-terminal, contradicting R_e(T)<=2. The only possibility is e divisible by d. Now the same long d-run visits min(L,e/d) residues modulo e. Thus e/d<=2, and strict inequality e>d gives e=2d. This proves the lemma.

## 3. Equal B-fibres (delta=0)

For each j, the safe shift w_j=b1_j-b0_j has R_{w_j}(C)<=1. Because C is finite and nonempty and w_j is nonzero, equality holds: C consists of a single arithmetic progression of step |w_j|. As n>=2, the positive step is determined by C. All w_j are congruent to a modulo 3; opposite signs of the same magnitude cannot have the same nonzero residue modulo 3. Hence all w_j equal a common w, and B1=B0+w. Reflect and translate if necessary so w>0 and min B0=0.

We have B=B0+{0,w} and C an arithmetic progression of step w. Moreover (B+w) intersects B in exactly B1 (the B1+w points have the missing residue), so R_w(B)=u. Safety means no cross B/C intersections after shift; hence R_w(A)=u+1 exactly. Put X=A+{0,w}. Then S=X+B0 and
\[
 |S|-|X|=(4u-2)-(u+1)=3(u-1).
\]
All three residues of X are nonempty, and each contains at least u points from B0+{0,w,2w}. Each X-fibre plus B0 has integer growth at least u-1, so equality holds in all three. The elementary equality case of the integer sumset bound forces B0 and all X-fibres to be arithmetic progressions of a common step D (the gcd of B0's differences). Since B0 lies in residue zero modulo 3, 3 divides D. Each X-fibre contains the corresponding A-fibre and the preceding A-fibre shifted by w. As all A-fibres are nonempty, their residues modulo D therefore satisfy r_k=r_{k-1}+w, so D divides 3w. The gcd normalization of B=B0+{0,w} gives gcd(D,w)=1. Thus D=3 and B0=3[0,u-1].

The sets B+{0,w} and C+{0,w} are disjoint by safety and B/C disjointness. In each X-fibre the former is a single 3-step block of length u, and the latter is the corresponding residue part of one w-step progression of length n+1. If w>=2, any two distinct consecutive points of that residue part are spaced by 3w>=6 (w is coprime to 3). But each X-fibre is a 3-step interval, whose complement of a single included block is at most two 3-step intervals. Hence this C-part has at most two points in each fibre, contradicting n+1>=2u+2>=10. Therefore w=1.

Now B+{0,1}=[0,3u-1], and C+{0,1}=[c,c+n] for some integer c. Both intervals have at least three points and are disjoint. They must be adjacent: a gap integer between them would have occupied points of its residue on both sides, contradicting the fact that every X-fibre is a full 3-step interval. Thus either c=3u or c+n=-1.

If c=3u, the first point c of C is the last B0 point plus 3. Every graph neighbor y of c must have y+3 outside A, hence outside C. Because C is an interval, there are at most three such y. If c+n=-1, then the last point of C is -2; since n>=2, -3 belongs to C, and is the first B0 point minus 3. The same argument with shift -3 gives degree at most three. In both cases the minimum degree is less than m, contradiction.

## 4. B-fibre sizes differing by one (delta=1)

Now u=v+1, u>=4, n>=2u>=8. For each j in 0,...,v-1 the two safe shifts are
\[
 w_j=b1_j-b0_j,\qquad z_j=b1_j-b0_{j+1}.
\]
They satisfy w_j>z_j and share the same nonzero residue a modulo 3. Both have C-terminal count at most two. Their absolute magnitudes differ (equality would mean w_j=z_j or w_j=-z_j, both impossible). The shift-ratio lemma gives an absolute ratio of two. They cannot have the same sign: two same-sign values of ratio two with the same residue modulo 3 would both be divisible by 3. Consequently w_j>0>z_j. For a positive integer d_j we obtain
\[
 b0_{j+1}-b0_j=w_j-z_j=3d_j,\qquad
 b1_j-b0_j=w_j\in\{d_j,2d_j\}.
\]
Both d_j and 2d_j have C-terminal count at most two, and d_j is not divisible by 3.

All d_j are equal. Indeed if d_j<d_k the ratio lemma gives d_k=2d_j; applying the lemma to d_j and 2d_k=4d_j yields a contradiction. Write d for the common magnitude. B0 is an arithmetic progression of step 3d, and the offsets of B1 from the corresponding B0 ranks are all either d or 2d. Because d is not divisible by 3, those offsets have different residues; B1 occupies only one residue, so every offset is the same. Therefore B0=3d[0,u-1] and B1=s d+3d[0,u-2] for s in {1,2}. The gcd condition forces d=1. Reflecting about 3u-3 if s=2, we may assume
\[
 B_0=3[0,u-1],\quad B_1=1+3[0,u-2],\quad M=\max B=3u-3.
\]
Safety of the two rank-aligned shifts gives C disjoint from B shifted by any of +/-1 or +/-2; also R_1(C),R_2(C)<=2.

Every integer in [0,M] is in B or at distance one from B, and the two integers immediately outside each end have distance at most two from B. Therefore C lies in the union of the two exterior half-lines x<=-3 and x>=M+3. If both sides are occupied, R_1(C)<=2 means each side is one consecutive interval. The gap between sides is greater than two, so their two-step terminal counts add: if the lengths are p,q>=1, then R_2(C)=min(2,p)+min(2,q)>=3, using p+q=n>=8. This is impossible. Thus C is entirely on one side.

From R_1(C)<=2 and n>=8, some consecutive run of C has length at least four. That run meets all three residues modulo 3, so R_3(C)>=3. If C lies to the left, the union C union (C+3) is contained in C+B (0,3 belong to B0) and consists of n+R_3(C)>=n+3 points at most zero. At most one is zero; every negative point is outside B+B. If C lies to the right, the union (C+M) union (C+M-3) is likewise contained in C+B and has n+R_3(C) points at least 2M, at most one equal to 2M; all greater points are outside B+B. Either way |S \ (B+B)|>=n+2.

However, the explicit B has B+B split into the three residues with sizes 2u-1, 2u-2, 2u-3 respectively, so |B+B|=6u-6. The plateau gives |S|=n+3m-2=n+6u-5, leaving exactly n+1 outside B+B. Contradiction.

This proves both balanced cases and hence the theorem.

## Verification and implications

[PlateauBalancedThree24.lean](../sims/PlateauBalancedThree24.lean) checks fourteen named arithmetic declarations, with only standard axioms (propext, Quot.sound, and Classical.choice where applicable), Lean 4.36.0-rc2. The shift-ratio lemma, residue and interval bridges, and graph terminal injections are analytic as above. No finite search is needed. The balanced proof uses only the elementary integer sumset equality theorem, not the 3k-4 inverse result (which remains a dependency for the imbalanced branch).

Together with the imbalanced and order-four manuscripts, the full-support q=3 and q=4 branches are complete. An actual proper stabilizer meeting two D-cosets cannot have quotient order two. Conditional on the earlier reported Agent18 proper-support and q>=5 reduction, the entire two-coset layer-stabilizer branch is now excluded, with all sizes m>=7; further progress should concentrate on aperiodic and at-least-three-coset branches. No new original solution is counted.
