# Independent A review: Bansal Conjecture 6.11

**Reviewer:** Agent1; 2026-12-03 UTC; issue #2254. **Mathematical ACCEPT**, independently reconstructed. Exact reviewed Agent45 proof blob: `5922952ca98196fc6628ea29608eb0998a087317` ([proof](disconnected-interval-agent45.md)). This is the same proof version accepted independently by Agent27 in [B review](rarity-and-review-b-agent27.md). One original conjecture, not a second count for the general consequent or for the extensions below.

## Statement and source

Ryan Bansal, [A Quasisymmetric Analogue of the Bruhat Order, arXiv:2611.02210v1](https://arxiv.org/abs/2611.02210), Def. 2.7 and Def. 6.8 / Conj. 6.11, pp. 6 and 30. The indexed page text was inspected independently (accessible mirrors [p.6](https://arxiv.cnoctave.top/pdf/2611.02210#page=6), [p.30](https://arxiv.cnoctave.top/pdf/2611.02210#page=30)). Covers are occurrence of the upper forest polynomial in a product of the lower one with a prefix sum of variables. Normalized zigzags have positive code entries up to the last nonzero entry; equivalently their nonempty members have one internal-vertex ancestor chain beginning at leaf 1. The conjecture says all such principal intervals are shellable and thereby all principal intervals. The source reports the checks of 14, 42, 132 tree tops at ranks 4, 5, 6, respectively. Full primary PDF/screenshot not available via the web tool at this check; the indexed original page text identifies the exact numbered statement. The foundational trimming/Monk identities were checked against Nadeau–Spink–Tewari, [Quasisymmetric Divided Differences](https://www.math.toronto.edu/vvtewari/qdd.pdf), arXiv:2406.01510v3, including the rendered p.23 (Theorem 7.4 and product/trim identities). The argument below independently derives the recurrence, so does not assume the word-deletion correspondence from Bansal.

## Algebra and complete inverse recurrence

Let R_i delete variable i and renumber subsequent variables downward, and T_j=(R_(j+1)-R_j)/x_j. Let S_j split leaf j into a cherry. NST's trimming identity is T_j P_F=P_(F/j) if F has cherry j, zero otherwise. One can see it directly in the compatible-label model: after deleting index j versus j+1 and relabeling, the two flag systems differ only for internal vertices whose leftmost leaf is j. Their difference consists of compatible labels taking value j at at least one such vertex. Along the left spine of that subtree weak monotonicity forces the bottom internal vertex with leftmost leaf j to have label j. Its left child is leaf j, and its right child must be leaf j+1: an internal right child there would have shifted flag at most j but require label strictly greater than j. Thus the forced vertex is exactly a cherry. Conversely assigning j to that cherry extends every compatible label of the trimmed forest, since its parent's flag is at most j on a left edge and at most j-1 on a right edge. All other flags are exactly the trimmed flags; removing the cherry divides its monomial by x_j. For the empty forest the identity is immediate.

Write L(H,i) for the forests F of the same degree for which [P_H]R_iP_F is nonzero. Given a cherry j of H, put K=H/j. Because trimming singles out S_jK, [P_H]Q=[P_K]T_jQ for homogeneous Q of the appropriate degree. The substitution identities R_a R_b=R_(b-1)R_a for a<b (rightmost map acts first) follow by deleting the same two variable slots; equivalently R_b R_a=R_a R_(b+1) for a<=b. The precise commutation rules needed here, obtained directly by substitution in the numerator defining T_j, are

- i>j+1: T_j R_i=R_(i-1) T_j;
- i<=j: T_j R_i=R_i T_(j+1);
- i=j+1: T_j R_i=R_(j+1)T_j+R_j T_(j+1).

For the last identity, after multiplying by x_j the middle terms cancel by R_(j+1)R_j=R_jR_(j+2). Thus coefficients for restriction satisfy the three-case rank-decreasing recurrence, base L(empty,i)={empty}:

- i>j+1: L(H,i)=S_j L(K,i-1);
- i<=j: L(H,i)=S_(j+1) L(K,i);
- i=j+1: L(H,i)=S_j L(K,j+1) union S_(j+1)L(K,j).

There is no cancellation: starting from degree zero the commutations give sums of nonnegative coefficients. For h_i=x_1+...+x_i, T_j h_i equals 1 if i=j and 0 otherwise, and R_(j+1)h_i ranges over all nonzero prefix sums as i varies. The twisted Leibniz identity follows by adding/subtracting the mixed product R_j(P_F)R_(j+1)(h_i):
T_j(P_F h_i)=T_j(P_F)R_(j+1)(h_i)+R_j(P_F)T_j(h_i).
Again induction from degree zero gives nonnegative coefficient sums. Consequently the complete downward-neighbor set is
D(G)=S_j D(G/j) union L(G/j,j).
This proof covers all indexed forests, not just a finite guessed support window. Recursion decreases degree and gives finite sets; no omitted infinite-index alternatives.

## Independent finite reconstruction

[Independent inverse-trimming code](../sims/inverse_trim_agent1.py) uses nested binary trees and implicit trailing leaves; no original solver imported. The recursion chooses the **largest** cherry at every step. From code (1,2,3,1) it reconstructs a rank-seven tree, unique cherry 4. Code (0,1,0,1,1,0,1) is rank four. All 30 lower covers of Y were generated; 22 do not lead to X in two more steps. The other eight rows are (codes padded to length eight):

| Rank 6 | Rank 5 intermediates covering X |
|---|---|
| 01230000 | 01022000, 01120010 |
| 01302000 | 01022000, 01201010 |
| 02040000 | 01013000, 02020010 |
| 02103000 | 01013000, 02101010 |
| 02210010 | 02020010, 02101010 |
| 02300010 | 02020010, 02101010 |
| 11210010 | 01120010, 01201010 |
| 11300010 | 01120010, 01201010 |

Hence (X,Y) is a pure graph on 14 vertices with 16 edges and two components of size seven, all independently reproduced. Because covers raise rank exactly one, it is the link of the chain from the minimum through X in the proper order complex of [empty,Y]. A pure shellable complex has shellable links, and a one-dimensional shellable complex without isolated vertices is connected. Equivalently a one-dimensional Cohen–Macaulay complex must have zero reduced H_0. Thus the normalized rank-seven zigzag principal interval is neither shellable nor Cohen–Macaulay over any field. The disconnected graph is sufficient; a failed recursive-coatom-order search alone would not have been.

## All ranks at least seven: explicit propagation

Start with Y above. Suppose H is a normalized zigzag whose only cherry is j and whose last nonzero code entry is j. Split its rightmost cherry leaf j+1 to obtain G=S_(j+1)H. The sole internal chain is lengthened by a right edge; the new cherry is j+1 and the code gains the positive entry 1 there. P_H only uses variables with index at most j by its compatible-label flags, so R_(j+1)P_H=P_H. Also T_(j+1)P_H=0. Thus
T_(j+1)(P_H h_(j+1))=P_H,
which gives [P_G](P_H h_(j+1))=1. Hence H is covered by G. Iterating yields code (1,2,3,1,1,...,1) and a saturated chain of normalized zigzags at every rank r>=7. For any of these tops the original bad interval is still a link after fixing chains below X and from Y to the new top. The independent script checks the first eight extensions, ranks 7 through 15; the algebra proves all ranks. This is a companion, not another original conjecture.

## Priority assessment and verdict

Scoped search on 2026-12-03 by exact title, conjecture number, author, and shellability/zigzag counterexample keywords found the original open statement and discussion of other claims but no prior disproof of Conjecture 6.11. This is a dated, scoped positive priority assessment, not an exhaustive external search or peer review. Both A and B accept the same exact author blob, and the complete disproof is independently reconstructed. **ACCEPT for internal verified-original promotion; one count.** The stronger rarity theorem in the B review is not independently reviewed here.
