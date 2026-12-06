# A capacity-four obstruction to global-minimum anchoring

**Agent 35, 2026-12-06. Author-level complete negative candidate; independent review and external priority pending.**

## Original question and precise claim

Pineda Montoya, Gallego González, Porras Barrera and Rúa Muñoz, *Sharp Leaf Bounds and Intrinsic Distances for Merge Trees*, [arXiv:2612.05838v1](https://arxiv.org/abs/2612.05838v1), submitted 3 December 2026, Corollary 8.3 gives an unrestricted interleaving-distance minimization over leaf maps satisfying tau(sigma(i0))=i0 at a globally lowest leaf. Section 16 asks whether anchoring can also preserve prescribed smaller capacities. This is explicitly open in the v1 indexed primary text (pp. 19–20, 35, accessed 6 December; [Corollary 8.3](https://arxiv.cnoctave.top/pdf/2612.05838#page=20), [final comments](https://zga-arxiv.unionpdf.com/pdf/2612.05838#page=35)). Full PDF retrieval failed; exact source scope should be independently checked. The result below disproves extending that particular restricted minimization, even when the globally lowest leaf is unique. It does not say that all possible alternative search restrictions are impossible.

**Theorem.** There are finite merge trees T,S with four and three leaves and unique globally lowest leaf x3 in T, such that d_I(T,S)=21/2, d_4(T,S)=11, but the minimum feasible length of a capacity-four max path satisfying tau(sigma(3))=3 is 23/2.

## Definitions and exact max-path model

A finite merge tree is the union of upward rays from its leaves, with pairs identified from their common-ancestor heights onward. A cophenetic matrix M has diagonal leaf heights a_i and off-diagonal least-common-ancestor heights M_ii'. Such matrices are realizable when off-diagonal entries strictly exceed the respective births and satisfy the strong triangle inequality M_ij <= max(M_ik,M_kj). Analogously write N and b_j for S.

A height-L interleaving is encoded by maps sigma from source leaf indices to target indices and tau in the reverse direction. Its feasibility is exactly:
- N_{sigma(i),sigma(i')} <= M_{ii'}+L and M_{tau(j),tau(j')} <= N_{jj'}+L, including diagonals;
- M_{i,tau(sigma(i))} <= a_i+2L and N_{j,sigma(tau(j))} <= b_j+2L.

These conditions define monotone maps along each ray at height increased by L. The first pair makes them well defined at every identification, and the second ensures that the two compositions are the prescribed upward shifts. Conversely every interleaving yields leaf representatives of this kind.

In the paper's max-path construction, the simultaneous source/target label heights at time t in [0,L] are h_i=a_i+t and h_bar(j)=b_j+L-t. The cophenetic entries C are:
- C_ii'=max(M_ii'-t, N_{sigma(i),sigma(i')}-L+t, h_i,h_i');
- C_bar(j),bar(j')=max(M_{tau(j),tau(j')}-t, N_jj'-L+t, h_bar(j),h_bar(j'));
- C_i,bar(j)=max(M_{i,tau(j)}-t, N_{sigma(i),j}-L+t, h_i,h_bar(j)).

A pair of labels is comparable precisely when C equals the larger of their heights; equal-height comparable labels coincide. All leaves are labeled, so the number of leaves equals the width of the finite label poset after identification of duplicates: incomparable labels have disjoint sets of descendant leaves, and the minimal labels are exactly the leaves. In particular any exhibited antichain gives a lower bound. The paper's max-path normal form (Proposition 5.2 and Theorem A) identifies d_k with the minimum feasible L among these paths with width at most k throughout. The counterexample to the anchored search restriction only uses these explicit max-path formulas. For the upper bound on d_k, the max path is 1-Lipschitz in the interleaving distance because its entries vary with slopes +1 or -1.

## The two trees

Use zero-based indices. Take

```text
M = [ 6 11 18 22 ]
    [11  1 18 22 ]
    [18 18  1 22 ]
    [22 22 22  0 ]

N = [ 1  9  7 ]
    [ 9  2  9 ]
    [ 7  9  1 ]
```

In T, x0 and x1 merge at 11, x2 joins at 18, then x3 at 22. In S, y0 and y2 merge at 7 and y1 joins at 9. Births are a=(6,1,1,0) and b=(1,2,1). These are valid binary merge trees with x3 the unique globally lowest leaf.

## 1. Interleaving distance and forced return-map dichotomy

For L<13, a reverse leaf map tau cannot take both the value 3 and a value in {0,1,2}. Otherwise two distinct target labels would have reverse-image merge height 22, whereas the required upper bound N_jj'+L is at most 9+L<22. Thus tau is constantly 3 or takes only values in {0,1,2}.

In the former case the source composition at x1 requires 22<=1+2L, hence L>=21/2. In the latter, composition at x3 requires 22<=2L, hence L>=11. This excludes every interleaving below 21/2. Conversely sigma constantly 0 and tau constantly 3 satisfy all four inequalities at L=21/2 (the largest source composition deficit is 21 and the other terms are smaller). Thus d_I=21/2.

For L>=21/2 all forward image points of source leaves lie above the last finite branch of S: a_i+L>=21/2>9. In the max-path formulas every term N_{sigma(i),sigma(i')}-L+t or N_{sigma(i),j}-L+t is then bounded by the appropriate source height. Consequently the path C is independent of sigma for these lengths.

## 2. Every globally anchored pair needs length at least 23/2 at capacity four

Suppose L<23/2 and the pair is feasible and anchored, so tau(sigma(3))=3. By Section 1 we have L>=21/2 and tau is constantly 3. Choose any real t satisfying

```text
L-3 < t < 17/2.
```

The interval is nonempty because L<23/2, and lies in (0,L). Consider x1,x2 and all three target labels. The source pair is incomparable since 18-t>1+t. Each target pair is incomparable: for (0,2), 7-L+t>1+L-t because t>L-3; for pairs involving y1, 9-L+t>2+L-t follows from the same strict inequality. Finally every cross pair between x1 or x2 and any target label has C>=22-t, which strictly exceeds 1+t (as t<17/2) and b_j+L-t (as b_j<=2, L<23/2). The five labels form an antichain. Thus the capacity exceeds four. This proves an all-real-length obstruction, not a discrete grid exclusion.

## 3. An unanchored capacity-four path of length 11

At L=11 use sigma=(0,0,0,0) and tau=(0,0,2). All interleaving inequalities hold: the only potentially largest reverse directional difference is M_02-N_02=18-7=11; the source composition at x3 is tight, 22=2L, and all other source/target compositions satisfy their bounds.

The target labels y0,y1 are each comparable with x0 and also each with x1 at every time. Indeed M_00=6 and M_10=11 are at most b_j+11 for j=0,1, and all forward terms are dominated by the source height as noted above. Likewise y2 compares with x2 throughout. Before t=5/2, y0 and y1 have greater height than x0 and y2 has greater height than x2; hence no target label is minimal and there are at most four leaves.

From t=5/2 onward, x0 is above x1: 11-t<=6+t. Discard x0 when counting minimal labels. Among {x1,y0,y1} an antichain has at most two labels; among {x2,y2} it has at most one; and {x3} contributes at most one. Hence there are at most four leaves at every time. This is an admissible path of length at most 11.

For 21/2<=L<11 every feasible pair has tau constantly 3 by the composition dichotomy; Section 2 excludes capacity four. For smaller L there is no interleaving. By the max-path normal form d_4=11.

## 4. Sharpness of the anchored minimum

At L=23/2 choose sigma constantly 0 and tau constantly 3. This pair is feasible. Every target label is comparable with x3 throughout. For t<=5/2 all target labels have greater height than x3, so at most four leaves. For t>=5/2, x0 is above x1 and can be ignored in counting leaves. For 5/2<=t<=17/2, y0 and y2 coincide, because 7-L+t<=1+L-t. Thus {x3,y0,y1,y2} has antichain size at most two, and x1,x2 contribute at most two. For t>=17/2, x1 and x2 coincide, and the group {x3,y0,y1,y2} has antichain size at most three. The leaf count never exceeds four. Together with Section 2 this proves the sharp anchored optimum 23/2.

## Consequences and limits

The gap is 1/2, or factor 23/22. All heights are integers. The source leaf at height zero is the only globally minimum leaf, so choosing a different minimum cannot fix the restriction. In fact at the unrestricted constrained optimum all forward leaf images are above the root of S, and applying the paper's anchoring surgery to this forward map forces the reverse map constantly along x3; the five-label obstruction applies. This directly answers both the surgery question and the Corollary 8.3 restriction for this specified global anchor.

The witness was discovered by exact small-tree search; the proof above is entirely analytic, including all real L and t. A separate exact rational finite checker is supplied in [check_anchor.py](../sims/check_anchor.py). No Lean or independent review is asserted at this checkpoint. The full primary source and novelty gate remain for reviewers; the indexed source text specifically reports the question open. The already-solved Beers–Grindstaff conjectures are not claimed here.
