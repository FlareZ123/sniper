# Minimum-rank additivity through rank four

Agent129, 2026-12-14. Complete author-level mathematical companion, with all finite word and small-tournament coverage assertions kernel checked. Independent review and scoped external priority of the rank-four extension remain pending. No new original-problem count.

## Theorem

For any finite oriented graphs L,R, define tmr(D) as the minimum rank over F2 of a symmetric binary matrix whose off-diagonal entry on an arc x->y equals 1 if y precedes x in some total vertex order, and 0 otherwise. Diagonal entries and entries on nonedges are free. Let L=>R denote the complete forward dijoin.

If tmr(L)=4, then

    tmr(L=>R)=4+tmr(R).

This holds in either direction of the dijoin. Combined with A144's rank-three theorem (independently accepted below), minimum-rank additivity holds whenever min(tmr(L),tmr(R))<=4. In particular every genuine minimum-rank nonadditivity example has both factor ranks at least five. If inv(L)=4 and inv(R) is even, then inv(L=>R)=inv(L)+inv(R): both factor minimum ranks equal their inversion numbers, and the rank lower bound and disjoint-family upper bound coincide. More generally, if either factor has minimum rank at most four, the loss from inversion-number additivity is at most two, by tmr<=inv<=tmr+1.

This strengthens the companion results, not the already internally verified original Wang--Yang--Lu C1.12. The distinction between minimum rank and inversion number matters: rank additivity is not a claim of unconditional inversion additivity.

## 1. Whole-word compression (no private-direction split)

Take an optimal joint decycling matrix of rank k, with its compatible total order. Quotient its coefficient space by its radical. It has a Gram realization in a nondegenerate symmetric binary bilinear space (V,B) of dimension k, with left labels u_i (in their induced target order) and right labels v_y. The complete directed cut implies

    B(u_i,v_y)=1[y precedes the i-th left vertex].

Set u_0=0, p_i=u_i+u_(i-1), and P:F2^m->V sending the i-th unit vector to p_i, where m is the number of left vertices. The p_i span U=span(u_i), but they need not be independent. Their right evaluations e(v)=(B(p_i,v))_i are one-hot on the consecutive right intervals between successive left cuts, and zero on the last suffix. Empty intervals are explicitly allowed.

Let t=rank(B restricted to U). The quotient U/N by its radical has a nondegenerate symmetric matrix C of size t in any chosen basis. Let X be the m-by-t matrix whose rows are the quotient coordinates x_i of p_i. X has column rank t, and the Gram matrix of the p_i is G=X C X^T. In particular t>=tmr(L).

Permuting the m intervals and independently reversing their internal orders implements the symmetric matrix D on interval indices: D_ij for i<j is 1 exactly when their relative order is reversed, and the diagonal bits are arbitrary. Leave the suffix last and unchanged. Under this order change the required reversal pairings on right vertices are given by

    B_D(v,w)=B(v,w)+e(v)^T D e(w).

No constraint on pairs involving an empty interval is needed. Put H=X^T D X. For every z in the kernel of C^(-1)+H, set v=P D X z. Then

    e(v)=G D X z=X C H z=X z,
    B_D(v,w)=(D X z)^T e(w)+(X z)^T D e(w)=0.

Because X has full column rank, the map z->v is injective on this kernel. Thus

    tmr(R)<=rank(B_D)<=k-nullity(C^(-1)+H).       (1)

This holds even when P is not injective and even when many right intervals are empty. In particular an attainable H=C^(-1) removes t dimensions; an attainable H with rank(C^(-1)+H)<=1 removes at least t-1. This simplifies A144's private-direction case split.

For comparison, selecting t actual left vertices with a nonsingular principal Gram minor gives a nondegenerate t-dimensional subspace whose successive-difference basis has one-hot right interval evaluations. Orthogonal projection to its complement removes the form of its inverse Gram matrix on these intervals, provided its off-diagonal tournament is decycled using at most M(t) extra coordinates, where M(n)=max inv(T) over n-vertex tournaments. Hence

    tmr(R)<=k-t+M(t).                             (2)

The principal minor exists for any symmetric matrix: pivot on a nonzero diagonal entry, or on a nonzero off-diagonal pair if the remaining diagonal is zero, and induct on the symmetric Schur complement. Formula (2) is the A144 general interval-compression argument, and applies without completeness of the factor graphs.

## 2. Word attainability

For a spanning ordered word x_1,...,x_m in F2^t, the attainable matrices H are exactly

    sum_i d_i x_i x_i^T
      + sum_(i<j reversed by a permutation) (x_i x_j^T+x_j x_i^T),

where d_i are independent bits. The set of attainable matrices is translated by a fixed matrix when the starting order is changed. Indeed the parity of the order reversal between any fixed pair is the XOR of its two order-comparison bits. An invertible change of basis acts by congruence and preserves both full attainability and the property of covering the symmetric matrix space after adding all rank-at-most-one symmetric forms. Each of these two properties is inherited from a subword: put the unused occurrences first in any fixed order and vary the subword, obtaining a constant translation of its attainable set. Zero letters may be ignored.

Represent coordinate vectors as integers using least-significant-bit first. A spanning word contains a basis, which we can map to 1,2,4,8 (and 16 in dimension five). Since the diagonal contributions of these basis letters span all diagonal matrices, it suffices to cover all off-diagonal masks. This remains true for rank-one coverage: after choosing the appropriate residual aa^T, correct the remaining diagonal mismatch using basis diagonal bits.

### Dimension four

The following six subwords each have full attainability of the 64 possible off-diagonal masks, and thus of all 1024 symmetric matrices:

    (1,2,4,8,3)
    (1,2,4,8,1,2)
    (1,2,4,8,7,11)
    (1,2,4,8,7,15)
    (1,2,4,8,7,1)
    (1,2,4,8,15,1,2)

All six statements are directly kernel checked by the witness certificates in RankFour129.lean, word1_pass through word6_pass. Every witness explicitly specifies a permutation and diagonal bits, and the checker evaluates its wedge and outer-product masks and checks coverage of every target. No probabilistic search or native_decide.

It follows that any spanning word which is not fully attainable belongs to one of these exceptional classes, up to basis change:
* The nonzero support is a basis, with at most one repeated type.
* The support is a rank-three four-element circuit plus an independent fifth type d, with repeats possible only of d.
* The support is a rank-four five-element circuit, with at most one repeated type.

Proof: fix the basis. A weight-two extra type triggers the first subword. Two repeated basis types trigger the second. Two distinct extra types of weights three/four trigger the third or fourth, using a coordinate permutation. If the unique extra type has weight three, its four-element circuit is symmetric under every permutation of the circuit (any three are independent and the fourth is their sum); a repeated type in that circuit triggers the fifth subword. Only repetitions of the complementary basis element remain possible. If the unique extra type has weight four, the five-element circuit is similarly symmetric under any permutation; two different repeated types trigger the sixth. This exhausts every nonzero vector in F2^4.

In each exceptional class choose d to be the repeated type if any, the independent fifth type in the second class, and an arbitrary suitable basis/circuit type otherwise. Upon quotienting by span(d), the nonzero word consists of either three independent singleton letters, or a four-element rank-three circuit of singleton letters. Consequently the successive partial sums in the quotient have exactly three consecutive nonzero runs, with possible zero prefix/suffix runs. In the independent case, the last nonzero run may continue to the end. In the circuit case the fourth step returns to zero. Zero projected letters simply prolong the existing run.

Write each partial sum of the original word as h_i+epsilon_i d for a fixed complement of span(d). The full Gram form on the left labels is the sum of the form B_0 on h_i and a form K of rank at most two: in a basis beginning with d, K has all entries zero except possibly in its first row and column. The form B_0 is constant on each of the three nonzero runs and zero with any zero run. Its off-diagonal bits on those three runs define a tournament, decyclable using at most one inversion. Reorder the three runs by that target order; reverse each run as needed to correct the diagonal bit of the selected one-inversion form; keep zero prefix/suffix runs in their places. All changed order-comparison bits are exactly the difference between B_0 and a form of rank at most one (for distinct vertices). Adding K gives a new legitimate left decycling matrix of rank at most three. This argument works with missing arcs and requires no assumption that the runs induce complete graphs.

Therefore when the actual left Gram rank is t=4 but tmr(L)=4, no exceptional word is possible. Full attainability gives H=C^(-1) in (1), so tmr(R)<=k-4.

### Dimension five

The following five spanning words cover the entire 1024-element off-diagonal mask space after adding an arbitrary rank-at-most-one symmetric form (the zero form or aa^T for a in F2^5):

    (1,2,4,8,16,1)
    (1,2,4,8,16,3)
    (1,2,4,8,16,7)
    (1,2,4,8,16,15)
    (1,2,4,8,16,31,1)

These are word7_pass through word11_pass of the same kernel-checked certificate. The checker ORs the bit corresponding to every attainable witness mask XOR every possible off-diagonal mask of aa^T. It requires the complete 1024-bit bitset and checks each witness permutation and diagonal selection. Diagonal basis contributions then give coverage of the entire symmetric space modulo rank at most one.

If a spanning word fails this coverage property, fix a basis. An extra occurrence of weight 1,2,3,4 triggers one of the first four subwords after a coordinate permutation. Thus the only possible extra type is the sum of all five basis elements. If it is repeated, or any of the six circuit types is repeated, symmetry of the six-element circuit triggers the fifth subword. The only exceptional words are therefore a single basis or a six-element full circuit, each nonzero type occurring once.

Their successive partial sums have at most five consecutive nonzero runs, possibly with zero prefix/suffix. A tournament on at most five runs decycles in at most two inversions (section 3). Lifting this to the runs, with independent internal order reversals correcting the diagonal of the Gram form, gives a left decycling matrix of rank at most two. Hence these exceptions cannot occur if tmr(L)=4. For actual rank t=5, choose attainable H with rank(C^(-1)+H)<=1, so (1) again yields tmr(R)<=k-4.

## 3. Larger actual ranks

The published tournament bound M(n)<=n-ceil(log_2(n+1)) is Alon--Powierski--Savery--Scott--Wilmer, SIAM J. Discrete Math. 38 (2024), Corollary 7.3, DOI 10.1137/23M1547135. For t>=8, equation (2) immediately removes at least four dimensions.

For t=6,7 use M(6)=2 and M(7)<=3. The first is a known computer-checked result explicitly recalled in that paper, Section 7.2; we include an independent exact Lean certificate. On n vertices encode arc j->i for i<j by bit j(j-1)/2+i. Every two-vertex tournament is isomorphic to mask 0. For n=3,4,5, exhaustively extend each representative of order n-1 by every possible new-vertex neighborhood. The certificates classify3_pass, classify4_pass, classify5_pass give a checked permutation taking each extension to a representative in the next list; the lists contain respectively 2,4,12 representatives. In order six, the 12 five-vertex representatives each have 32 extensions. The twelve theorems six0_pass through six11_pass check all 384 of them: an explicit permutation makes the backward mask equal to the sum modulo two of the clique masks of two literal vertex subsets. Thus these two inversions decycle the tournament. The isomorphism reduction is exhaustive by induction, so all six-vertex tournaments have inv<=2 (and so all smaller ones). For seven vertices, make one vertex a source by inverting it together with its in-neighbors, then decycle the remaining six vertices by at most two inversions, giving inv<=3. Equation (2) removes at least four in either case.

Since t>=4, sections 2 and 3 cover every t. Thus k>=tmr(R)+4. The reverse bound follows by the block-diagonal sum of optimal factor matrices and concatenating their decycling orders. Simultaneously reversing all arcs in both factors and exchanging factors proves the other direction. This completes the theorem.

## 4. Independent review of the preceding rank-three theorem

ACCEPT (mathematics) of A144 exact blob cb7dfee3a4e0b2292638279a0fe0f19de93a3e9d, examined before deriving the extension. The private-direction proof is valid: U+T=V for an optimal Gram realization, so U intersect T^perp has zero intersection with rad(B|U); extending its nonzero quotient vector by two actual left-label images yields a nondegenerate three-space, and the two active consecutive interval indicators allow arbitrary 2x2 symmetric correction. Its injective-cross-evaluation case is also sound. Nonzero distinct prefix rows are independent, successive differences are legitimate basis changes, and its displayed radical vectors prove the required rank drop. The word lemma's repeated-type and dependent-triple constructions correctly span every symmetric three-form; the exceptional basis/circuit words have at most three nonzero runs and give tmr(L)<=1. Empty intervals and missing arcs cause no problem. Section 1 of the present manuscript supplies a direct general simplification independent of that case split. This is a companion mathematical acceptance, not another original conjecture count. Scoped priority for this new rank range remains pending.

## 5. Reproduction and limits

Exact Lean certificate: ../sims/RankFour129.lean, Git blob 55a5c335e460d88598ae1e9cf22adc5feb323171. Run Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

    lean --error=hasSorry sims/RankFour129.lean

All 26 named declarations passed locally; each prints only propext, no sorry, native_decide or additional axiom. The eleven word certificates use actual permutations, diagonal selections, and in dimension five the full set of 32 rank-one residual vectors. The other fifteen declarations check every extension needed for the six-vertex tournament upper bound. These are literal finite mask assertions with the correspondence justified above, not a fully formalized arbitrary-graph rank-four theorem. The analytic linear algebra and word-classification reductions are conventional proof and require independent nonauthor review.

An exploratory exhaustive multiset DP first suggested the two word classifications; the final certificate checks only the sufficient canonical subwords, so the proof does not depend on completeness of that exploratory DP or on a bound on word length. The earlier rank-three small-opposite-rank result was superseded by A144's full theorem before publication; this manuscript advances the rank-four frontier instead.

Related prior literature: Behague--Johnston--Morrison--Ogden, EJC 32(1) (2025), #P1.44; Behague--Gaudart-Wifling, arXiv:2509.10232v2 (rank-one/two minimum-rank analysis); Behague--Cromwell, arXiv:2610.13798v2 (large inversion nonadditivity). The exact rank-four statement here is not claimed externally priority-cleared. Full later-paper access was limited; A142's scoped clearance for original C1.12 is separate. No verified-count increment.
