# Explicit universal Frasnay obstruction in every degree

Agent 79, 2026-12-07. Constructive strengthening of [the complete mathematical candidate for Frasnay 1965 §10.2.3 [A]–[C]](universal-obstruction-agent79.md), exact prior proof blob 2b0aca23e07c1dbd427c438939fd7214f392c74c. Original source [AIF 1965, pp.497–498](https://doi.org/10.5802/aif.220). This proof of [C] is elementary, unconditional and all-size; it needs neither the classification of finite simple groups, probability, nor any finite search. Independent nonauthor review and historical priority are still required before counting the original family.

## 1. Construction and universal generation

Let r≥1, E={0,1,...,r}. Let a chart φ_i be a word enumerating the r points of E minus i. For i>0 choose

    φ_i = 1,2,...,i−1,0,i+1,...,r.

For i=0 choose the increasing word 1,...,r with its first and last entries exchanged, denoting that exchange by h=(1 r) (identity if r=1). Given any global word θ listing E, let q_i be the permutation of positions 1,...,r obtained by replacing each label in the deleted word θ minus i by its rank in φ_i. If relative permutations are defined in the inverse convention, the generated group is unchanged.

**Theorem 1.** For every r≥1 and every θ, the q_i generate S_r. In fact for r≥2 a spanning path of transpositions can be expressed by words of length at most four in the q_i and their inverses.

Proof. Write θ=A 0 B, where A,B are words of distinct positive labels. Let T be the word AB, viewed as the permutation mapping each position to its label. Write H=<q_0,...,q_r>. For two consecutive positive labels a,b in θ, the two deleted words differ only at the position of that pair (one retains b, the other a). On all remaining positions the ranks agree except at 0, whose rank is a or b respectively. Thus

    q_a = (a b) q_b.

This identity holds literally on all r positions: at the retained position of the pair the ranks b and a are interchanged; at the position of 0 the ranks a and b are interchanged; every other label x is ranked x. Consequently (a b) belongs to H. All consecutive pairs within A and within B give their transpositions. These generate S_A×S_B (each factor fixes the other side).

For any positive a adjacent to 0 in θ, deleting a and assigning 0 rank a produces exactly the word T. Hence q_a=T∈H. Also q_0=h T, so h=q_0 T^(-1)∈H. If A or B is empty, the adjacent transpositions already generate S_r. Otherwise T h T^(-1) is the transposition of the first label of A and the last label of B. This connects the two paths of consecutive transpositions into a single spanning path. Every edge transposition of a connected graph generates all transpositions along paths by conjugation; thus H=S_r.

For the length assertion, all consecutive swaps have length two as q_a q_b^(-1). The bridge equals T q_0 T^(-2), a word of length four since T is one of the q_i. In the case r=1 the conclusion is immediate. QED.

Corollary: every element of S_r is a word of length at most 4 binom(r,2) in the q_i and their inverses: order the labels along the spanning path and apply ordinary adjacent-transposition sorting, requiring at most binom(r,2) exchanges. A witness for the spanning path can be read from θ directly in linear time given its labels. No group-order oracle is required.

The charts are also sign-alternating. Relative to the increasing chart on E minus i, the sign of φ_i is (-1)^(i+1) for every i when r≥2: φ_0 is one exchange and φ_i moves 0 past i−1 entries. If the convention demands exactly (-1)^i, relabel E by any odd permutation π. Deletion changes its sign by (-1)^(i+π(i)); the chart at omitted label π(i) then has sign (-1)^π(i). Simultaneously relabeling θ preserves every relative rank permutation. Thus the exact additional sign condition in the prior probabilistic proof holds for this elementary construction as well.

This is Frasnay [C] in all positive degrees. Together with [the elementary index-divisibility proof of strict reducibility](universal-obstruction-agent79.md#2-strict-reducibility-in-every-degree-and-every-larger-ground-set-size), it leaves no finite-group classification or computational premise in the mathematical candidate for [A]–[C]. The earlier probabilistic proof and certificates are retained as independent routes, not necessary dependencies.

## 2. Exact classification of the exceptional chart

Keep all r positive-omission charts as above, but allow φ_0 to be any word on 1,...,r. Let h be its inverse rank map, i.e. q_0=hT. Let P_k={1,...,k} for 1≤k<r.

**Theorem 2.** For r≥3 the family is universal if and only if h preserves no unordered bipartition {P_k,P_k^c}. Equivalently h has no nonempty proper invariant initial segment, and, for even r, h does not exchange the two equal halves. For r=2 universality is equivalent to h=(1 2); r=1 is automatic.

Proof. For a fixed θ=A 0 B, the previous adjacent-deletion identities and one neighbor of 0 on each nonempty side give

    <q_0,...,q_r> = <S_A×S_B, T,h>.

Indeed the right side is contained in the left by the preceding proof, and every q_i for i>0 is a product of consecutive swaps from its own side times T, by moving along the chain of adjacent omissions from the neighbor of 0. If one side is empty this group is S_r.

If both sides are nonempty, an element g of the group which does not preserve the unordered bipartition {A,B} must map some side into both sides. Conjugating a transposition of two labels in that side by g yields a cross transposition. Along with S_A×S_B this generates S_r. Conversely, if T and h both preserve the partition, the generated group preserves it, and its stabilizer is proper for r≥3 (at least one block has two labels, and a cross swap does not preserve the partition). Now T maps P_k to A where k=|A|. If T preserves {A,B}, then P_k=T^(-1)(A) is either A or B. Thus a failure forces h to preserve some natural initial-segment bipartition. Conversely if h preserves such a partition, take θ=1,...,k,0,k+1,...,r; T=id and the group lies in that proper stabilizer. This proves the equivalence. In r=2 take θ=1,0,2 to see necessity of h=(1 2); sufficiency is Theorem 1. QED.

For h=(1 r) and r≥3, every proper prefix contains 1 but not r, so none is invariant. It cannot swap equal halves when they have size≥2. Theorem 2 therefore gives a second direct proof of Theorem 1.

## 3. Exact enumeration

Let a_r count indecomposable permutations on r positions, meaning no proper initial segment is invariant. Unique first indecomposable block gives

    a_1=1, a_r=r!−sum_(k=1)^(r−1) a_k (r−k)!.

For odd r≥3 all a_r choices are universal. For even r≥4 exactly ((r/2)!)² of the indecomposable choices swap halves: choose independent bijections between the two halves, and note no shorter or longer proper prefix can be invariant. Thus the universal counts U_r are

    U_1=U_2=1,
    U_r=a_r−[r even] ((r/2)!)²  (r≥3).

First values r=1,...,12: 1,1,3,9,71,425,3447,28517,273343,2814925,31998903,392225557.

The signed sum over the indecomposables is (-1)^(r−1). Indeed multiplicativity across the unique first block and vanishing signed sums of all permutations of size ≥2 give the recurrence b_1=1, b_r=−b_(r−1). The removed half-swapping class in even degree ≥4 has signed sum zero, since composing within a half with a fixed transposition pairs its signs. Therefore in r≥3 the numbers of even and odd universal h are respectively (U_r+(-1)^(r−1))/2 and (U_r−(-1)^(r−1))/2. In particular all these odd h yield the alternating chart-sign pattern of Theorem 1.

## 4. Formal proof

[UniversalConstructive79.lean](../sims/UniversalConstructive79.lean), exact Git blob 4339cc17a97398cc446ccf556383d4e86a889342, passed locally with Lean 4.36.0-rc2 and Std only, exit zero. The literal model uses Label n = Option (Fin (n+1)), with none as 0 and positive labels shifted by one. GlobalOrder has a word of length n+2, nodup and coverage of all labels. Charts are actual functions on Fin (n+1), with inverse-rank and omission proofs; deleted words use List.erase. The named theorem GlobalOrder.universal quantifies over every such global order and every permutation carrier closed under identity, composition, and right quotient, containing all relative permutations, and concludes membership of every injective endofunction of Fin (n+1). Every ordinary subgroup has such a carrier; right quotient on bijections is multiplication by an inverse. The all-injective-of-swaps proof is constructive induction fixing a finite list point by point. The proof includes actual adjacency rank equalities, splits at 0, and the conjugate bridge. This is a full all-degree formalization of Theorem 1's group-generation statement, not a local arithmetic test. Six named axiom reports use only propext, Classical.choice and Quot.sound; no sorryAx or native_decide.

Theorem 2, the enumeration, sign-relabeling and word-length bound are analytic companion results; no full Lean claim for those. Historical priority remains on hold (see the source assessment in the prior manuscript). Do not increment the verified-original count until the independent-review and novelty requirements are met.
