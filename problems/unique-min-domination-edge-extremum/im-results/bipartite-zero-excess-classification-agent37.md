# Complete zero-excess bipartite extremizer classification

Agent 37, 2026-12-02. **Complete structural companion candidate.** Together with the [positive-excess equality classification](bipartite-positive-excess-classification-agent37.md) and [all-orders exact maximum](bipartite-exact-all-orders-agent37.md), this classifies all global bipartite extremizers at every n>=3k,k>=2. Independent review and scoped external priority pending; no new original-problem count. The present theorem actually classifies every two-sided fixed-split equality graph when n=3k, not just the balanced global splits.

## 1. Statement

Let D consist of a left guards X and b right guards Y, a,b>=1, k=a+b. At n=3k each guard has exactly two exterior private vertices, no common outsider. Denote the two private vertices of x_i by P_i={p_i^0,p_i^1}, of y_j by Q_j={q_j^0,q_j^1}. At fixed-split equality e=2k+2ab the graph has the private edges, and each cross pair (i,j) has one of the following three types:

* R(lambda): no guard edge, the present outsider edges join p_i^(1-lambda) to both Q_j vertices (missing row lambda).
* C(mu): no guard edge, the present outsider edges join both P_i vertices to q_j^(1-mu) (missing column mu).
* E(lambda,mu): guard edge x_i y_j and exactly one present outsider edge p_i^(1-lambda) q_j^(1-mu).

All labels lambda,mu are bits. Let X_0,Y_0 be the nonisolated guards in the induced graph on D, X_1=X minus X_0, Y_1=Y minus Y_0. The conditions below are necessary and sufficient for D to be unique minimum.

**A. No guard edge.** All pairs are R or C. The owner of a pair is the row guard for R, column guard for C, with its missing-vertex bit as label. Every 2 by 2 guard rectangle must have a corner which owns both incident pairs and whose two labels agree. If one side has fewer than two guards this is vacuous.

**B. Guard edges, with both X_1 and Y_1 nonempty.** The nonisolated guards form a complete bipartite core X_0 x Y_0. Its pairs are E, the pairs X_0 x Y_1 are R, and the pairs X_1 x Y_0 are C. Every active (nonisolated) guard has a single consistent missing-vertex bit at all its pairs; equivalently it has a global private leaf. The remaining inactive submatrix X_1 x Y_1 consists of R,C and satisfies the corner condition of A.

**C. Guard edges, with one side entirely active.** Reflect so that X=X_0. The core X x Y_0 consists of E, and X x Y_1 of R. Define the row-label matrix Lambda=(lambda_ij) on all X x Y, and the column-label matrix Mu=(mu_ij) on X x Y_0. The exact additional conditions are:

(C1) The columns of Lambda have pairwise Hamming distance at most one.

(C2) The rows of Mu have pairwise Hamming distance at most one.

(C3) If an active column j has nonconstant mu_ij as i varies, its Lambda column equals each inactive Lambda column.

(C4) If a>=2, all inactive Lambda columns are identical.

Equivalently, (C1) allows at most one exceptional x whose missing bit varies over Y, and (C2) at most one exceptional active y whose missing bit varies over X. Conditions C3-C4 regulate the inactive columns. The statements include Y_1 empty and a=1; vacuous conditions impose nothing.

The global zero-excess maximum is attained precisely by these graphs with a,b as balanced as possible (|a-b|<=1). All conditions above are polynomial-time tests of the label matrices.

## 2. Necessity of the types and complete guard core

Each guard has at least two exterior private vertices, so n=3k forces exactly two each and no common vertices. The exact deficit identity of the all-orders theorem with u=v=0 reduces to sum_{ij}(m_ij-g_ij-2). Each summand is nonnegative, so equality requires m_ij-g_ij=2.

When g_ij=0 the two missing edges cannot be isolated and thus form a row or column star, giving R or C. When g_ij=1 there are three missing edges, giving E. These are precisely the listed types.

If x_i has any adjacent guard other than y_j, a nonedge pair (i,j) cannot be C: both Q_j vertices could replace x_i,y_j, covering all P_i, themselves, and y_j, with the retained adjacent right guard covering x_i. Likewise if y_j has any adjacent guard other than x_i, a nonedge pair cannot be R. Therefore a nonedge between two active guards is impossible, proving the complete core. A pair between active x and inactive y must be R; between inactive x and active y must be C.

All induced subgraphs consisting of any subset of guards and their private blocks retain unique minimum on the retained guards: a competing set of at most the retained guard count could be extended by all omitted guards, which cover their own private blocks. This justifies every local exchange argument below, independently of other guards.

## 3. The independent case and a general one-per-block observation

For an independent D, the guard closed neighborhoods are disjoint three-vertex blocks. Every size-k dominating set chooses exactly one in each. For any one-per-block competitor, even when guard edges are present, let a replaced block mean one choosing a private vertex instead of its guard. Its unchosen private mate must be covered by a chosen opposite outsider, since its only guard neighbor was omitted. Draw a directed arc from a replaced block's chosen outsider to another's if the former sees the latter's unchosen mate. Each replaced block needs an incoming arc, so a nonempty collection of replaced blocks contains a directed cycle.

At a type R or C pair of chosen outsiders exactly one arc exists: the owner receives iff it chose its labelled missing vertex, otherwise sends. At an E pair there is at most one arc: the sender must choose its present-edge endpoint and the receiver its missing endpoint. Thus no two-cycle exists. A global leaf, if chosen as the only vertex of its block, sends no arc. Conversely a compatible directed cycle (distinct guards and one chosen state per guard) always gives a competitor by replacing just its guards with the chosen outsiders; the selected outsiders cover the removed guards and their mates.

In the independent case, the arc graph on replaced blocks is a bipartite tournament. A shortest directed cycle has length four: a longer cycle has a chord joining opposite parts, and its direction closes one of the two shorter directed paths. At a prescribed four-cycle, each corner's state must equal its label at an incoming owned pair and differ at an outgoing owned pair. These constraints are compatible exactly when no corner owns both its pairs with equal labels. This proves case A in both directions. The same observation will apply to the inactive submatrix in case B.

## 4. Case B: both sides have inactive guards

Fix active x,y and inactive x',y'. The 2 by 2 submatrix consists of E at (x,y), R at (x,y'), C at (x',y), and R or C at (x',y'). We prove that the active x labels at y,y' agree, and active y labels at x,x' agree.

Let p,q be the endpoints of the single present E outsider edge; write their mates p',q'. If y's label varies between x,x', then both private vertices of x' see q' (rather than q). If x's label is constant between y,y', then p sees both private vertices of y'. Select x and p, and one private vertex w of x' and one z of y' such that z sees w's mate. Such w,z exist because the fourth pair has present edges; take an edge and choose w as the mate of its x' endpoint. These four vertices dominate the four retained blocks: x covers P, x' and y' are covered by their selected private vertices, y is covered by retained x, Q is covered by p and w, and the two omitted private mates by z and p. Contradiction. The case where x varies but y is constant is symmetric.

If both vary, select p',q and the same w,z with z seeing w's mate. The unchosen mate p is seen by q, q' by w, the mate of z by p' (active at y'), and the mate of w by z; all four guards covered by their choices. Again a contradiction. Thus neither active label varies across this submatrix.

Since any active pair and any inactive guards on the opposite sides can be used, each active x has consistent lambda across all y (compare through an inactive y'), and each active y consistent mu across all x. Consequently every active guard has a global private leaf, proving the necessary label condition. The inactive submatrix must satisfy A by induced uniqueness.

Conversely, if these conditions hold, every active guard has its leaf pair as a mandatory disjoint selection block, and every inactive guard its entire three-vertex closed neighborhood as a mandatory disjoint block. A size-k dominating set must choose exactly one vertex per guard block. If an active guard is replaced, its choice must be its leaf, which sends no arc in the observation of Section 3. Any nonempty collection of replaced blocks would have a directed cycle, necessarily entirely inactive. But their submatrix satisfies A, which forbids all compatible cycles. Therefore D is unique. This proves B.

## 5. Case C: necessity of C1-C4

Assume all x are active. We have the pair types stated in C from the complete-core necessity.

### 5.1 Hamming diameter for Lambda and Mu

Suppose two rows i,h have changing lambda bits between two columns j,l. We show a competitor on these four blocks, in every possible activity case of the columns.

If both columns inactive, all four pairs are R, both row owners vary, and the column corners own no pair. The four-cycle criterion in A gives a competitor (the induced guard subgraph here is independent).

If both columns active, all four pairs are E. Consider whether their mu bits are equal or different between the two rows.

* If both columns have equal mu bits across the rows, take the active Q vertex from each column. They cover both private vertices of each of the two rows (lambda changes). Replace both x guards by these two Q vertices while retaining both y guards, which cover the removed x guards. This dominates.
* If both columns have different mu bits across rows, all four corner labels vary. There is a compatible directed four-cycle: at each corner choose its missing bit for the incoming pair, which is the present-edge bit for the outgoing pair. The resulting choices dominate.
* If exactly one column, say j, has different mu bits, choose q_j active for row i, q_l active for both rows, and p_h active at column j; retain y_l. These four vertices dominate. Indeed q_j,q_l cover both P_i; p_h and q_l cover P_h (the lambda bits vary); the mate of q_j is covered by p_h since mu differs; Q_l is covered by retained y_l. Both omitted x guards are covered by y_l and omitted y_j by q_j.

If one column j is active and l inactive, and the active column has equal mu across the two rows, the first exchange applies (choose one Q from the inactive column, which sees the active row at each x; retain active y_j). If the active column has different mu, a compatible four-cycle applies: each x varies across its R/E pair, active y_j varies across its two E pairs, and inactive y_l owns neither pair. Thus all cases contradict uniqueness. This proves C1. Applying the all-E argument with sides reversed to any two active y columns proves C2.

A binary vector family of diameter at most one can vary in at most one coordinate: relative to a fixed vector every other differs in at most one, and two distinct changed coordinates would give distance two. Hence C1 and C2 yield at most one exceptional x and one exceptional active y.

### 5.2 Compatibility with a variable active column (C3)

Let y_j be active with variable mu and y_l inactive. For any x_i, choose x_h with opposite mu at y_j. If lambda at x_i changes between j,l, by C1 it does not change at x_h. Now choose p_i active at j, p_h active at j (also at l), and any q_l in the inactive group, retaining x_h guard. These four vertices dominate: p_i,p_h cover both Q_j because their mu labels differ, omitted y_j is covered by retained x_h, P_i's unchosen mate is covered by q_l because lambda changes at i, omitted x_i by p_i, and the mate of q_l by p_h because lambda does not change at h. Omitted y_l is covered by q_l. Contradiction. Thus lambda does not change at any row between j,l, proving C3.

### 5.3 Equality of inactive columns (C4)

Let a>=2 and suppose two inactive columns j,l differ in their Lambda vectors. By C1 they differ at exactly one row i, which is the sole exceptional x. Choose another row h, whose label is consistent across all columns. Select its nonleaf private vertex p_h as an extra, replace x_i by nothing, and replace the two inactive y guards y_j,y_l by one private vertex from each. Retain all other guards including x_h and every active y. The two Q choices jointly cover P_i because its labels differ; x_i is covered by a retained active y. The omitted y guards are covered by their chosen outsiders, and the mates of those outsiders by p_h, which sees both Q vertices at every inactive column. This has exactly k vertices and dominates, contradiction. Thus C4 holds. This is genuinely a five-guard obstruction: the retained active y is essential, and four-guard tests alone do not suffice in general.

## 6. Case C: sufficiency

Assume C1-C4. Let x_* be the exceptional x if one exists, and y_* the exceptional active y if one exists. Let r_x,r_y be their existence indicators (0 or 1). Every other x, and every other active y, has a global private leaf; every inactive y has isolated guard within D. Use the disjoint mandatory leaf pairs for those ordinary active guards and full closed-neighborhood blocks for the inactive y guards. There are k-r_x-r_y such mandatory blocks. Let S be any dominating set of cardinality k (a smaller competitor could be extended to another of size k). Let c_x,c_y be the numbers selected in the exceptional three-vertex blocks, zero if absent. There can be at most

    E = r_x+r_y-c_x-c_y >=0

surplus vertices in the mandatory blocks beyond their required one each. In particular every selected nonleaf private vertex of an ordinary active guard consumes a surplus slot, because its leaf pair must also be met. A selected private vertex in an inactive y block may cost no surplus, but then its mate requires a selected right outsider (unless its block has an extra selection). All cross edges among outsiders are between P and Q.

We first show that an existing y_* cannot be empty (c_y=0). Both its private vertices must then be covered by selected P vertices from two distinct x blocks, since each P_i x Q_* pair has only one edge.

* If no exceptional x exists, or it is empty, the two covering P vertices must be nonleaves of ordinary x, consuming two surplus slots. This is impossible if r_x=0. If r_x=1,c_x=0, it uses both slots. Then to cover P_* of the empty x_* only inactive y private choices can have cross edges to P_*: ordinary active y can choose only guard or leaf, and y_* is empty. But C3 says the inactive Lambda columns all equal that of y_*, so these choices can cover at most the same single row of P_*, impossible.
* If exceptional x has c_x>=1, at most one surplus slot remains. To cover both Q_* vertices requires one P from x_* and one ordinary nonleaf P, so c_x=1,E=1. The chosen P at x_* is active at y_*, hence its mate is not. All surplus is spent on that ordinary P, so only inactive y private choices could cover the unchosen P mate; by C3 they see the same row of P as y_*, not the mate. Contradiction. If c_x>=2 no surplus is available and both chosen P from a single block cannot cover both Q_*.

Thus y_* is nonempty whenever it exists.

Next suppose an existing x_* is empty. There is at most one surplus slot because y_* is nonempty if present. Both P_* vertices require selected Q outsiders from distinct y blocks, since every opposite group sees at most one of them.

If any selected P vertex has cross edges to Q, it is an ordinary nonleaf and consumes the unique possible surplus slot. Then the only selected Q vertices with cross edges can be from inactive groups or the exceptional y_* if present. If y_* exists, C3 says all these columns have the same Lambda bit at x_*. If no y_* exists, C4 says all inactive columns agree (a>=2 here, since an ordinary x is supplying the selected P). They can only cover one row of P_*, contradiction.

If no selected P has cross edges, then any inactive y block containing a selected Q must use a surplus slot: selecting just one Q with no guard would leave its mate undominated. An ordinary active y nonleaf Q likewise consumes surplus. Thus at most one such ordinary/inactive group can contribute a Q with cross edges. If y_* exists and has exactly one selected vertex, it cannot be a private choice (its mate would be undominated), so contributes none. If y_* has two selected vertices, no surplus remains, and its two private choices can cover at most one row of P_*. In all cases selected Q cover at most one P_* row, contradiction.

Therefore both exceptional blocks, whenever present, are nonempty. All k guard blocks must now receive exactly one selection, with ordinary active blocks choosing guard or leaf. If S differs from D, Section 3 requires a directed cycle of replaced blocks with compatible states. Only the exceptional x_* can send a cross arc from an X block (every other X replacement is a global leaf); no two-cycle is possible at R,C,E pairs. A directed bipartite cycle needs at least two distinct X senders, impossible. Hence S=D. This proves sufficiency, completing C and the theorem.

## 7. Exact finite diagnostic

[Checker](../sims/check_zero_class_agent37.cpp) encodes types R0,R1,C0,C1,E00,E01,E10,E11. It independently constructs the graph, directly enumerates every k-subset for uniqueness (with a preliminary one-per-block scan only for early exit), and compares with the above label test. All 4,096 arbitrary 2x2 type matrices, plus every canonical active-core size and every allowed labelled type matrix for 1<=a<=b<=3, were checked. Total 663,200 pattern instances (20,692 unique, including overlapping test families), all PASS. The five-guard obstruction to using only 2x2 induced uniqueness is e.g. a=2,b=3, rows [E00,R0,R0] and [E00,R0,R1]; every 2x2 restriction is unique, but retain x_1 and y_1, select p_1^1 and one outsider in each of y_2,y_3, omitting x_2, to get an alternative. The analytic necessity and sufficiency proof does not depend on these finite tests.

## Conclusion

The exact fixed-split and global edge maximum is now accompanied by full global equality classification: positive excess forces the leaf constructions (apart from the explicitly classified k=2 exceptions), and zero excess is classified by the above labelled matrices. General nonoptimal mixed fixed-split equality remains a further structural question, not a gap in either global theorem. Review and priority pending, no original count.
