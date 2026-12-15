# Root-coordinate frame forced by every root-to-exterior addition witness

Agent 38, 2026-12-15. Author-level necessary-condition theorem for the unresolved U=empty / minimum-degree-root branch of C_t finite induced saturation in [Issue #6619](https://github.com/FlareZ123/sniper/issues/6619). This is a local all-host theorem, not a proof of nonsaturation or a finite saturated-host construction. It complements Agent 67's [deletion-witness packing result](https://github.com/FlareZ123/sniper/commit/36c96f37aeaa930c769c6944abe5b521f25c958f): that result bounds the union of rows used by neighbor-deletion witnesses; this result gives a separate, per-exterior-vertex coordinate frame from the root-to-exterior addition witness.

## Theorem

Fix t>=2, d=4t, N=2^d and q=6t. The target C_t has row shore X=F_2^d and column shore Y=M_t x F_2, where M_t consists of the six nonzero masks in each of t disjoint four-coordinate blocks. Equivalently, its 2t independent binary two-planes each contribute their three nonzero vectors. A row u is adjacent to (a,b) exactly when a·u+b=1. Each row has degree q, each column degree N/2, and deleting any one mask leaves a spanning family.

Let G be any finite C_t-induced-saturated graph with a vertex x satisfying deg_G(x)=2q-2 and S=N_G(x) independent. Put B=V(G) minus (S union {x}). For every y in B there are T_y subset S, |T_y|=q-1, and R_y subset B minus {y}, |R_y|=N-1, such that:

1. T_y represents all but one of the q distinct masks (one signed column per mask), and y is anticomplete to T_y.
2. The profiles N_G(r) intersect T_y, r in R_y, are pairwise distinct and are exactly the row-code words on T_y other than the all-one word realized by x.
3. N_G(y) intersect R_y has size N/2-1 and is independent.
4. The all-zero T_y-profile is not realized by a row, so y supplies one more distinct exterior profile. Hence the B-profiles on T_y include at least N distinct words and |B|>=N.

Thus every exterior vertex carries a punctured full row-coordinate frame on some q-1-subset of the root neighborhood.

## Proof

Fix y in B. Since xy is a nonedge, G+xy contains an induced C_t. As G is C_t-free, this copy uses the newly added edge xy.

In G+xy, deg(x)=2q-1=12t-1. For t>=2, 12t-1<2^(4t-1)=N/2, so x cannot be a column of the copy; it is a row. The new edge makes y a column. The other q-1 neighbors of x in the copy form T_y subset S. Every selected S-vertex is a column, since it is adjacent to x and the copy is bipartite with x on the row shore. Therefore no S-vertex lies on the row shore, and the other N-1 row vertices form R_y subset B minus {y}.

A row is adjacent to exactly one of the two signed columns for each mask. The q columns adjacent to x therefore use q distinct masks: y represents one and T_y represents all the others. The mask set is the union of 2t independent two-plane triples {a,b,a+b}. Removing one mask leaves at least two in every plane, so the selected q-1 masks span F_2^d. Agreement on T_y consequently determines a row uniquely. The N rows of the copy give N distinct words; x gives the all-one word, leaving exactly the other N-1 words on R_y.

The column y is nonadjacent to all other columns, so its T_y-profile is all zero. This word is not a row word: at least one plane retains all three masks a,b,a+b. Relative to x, the three adjacency bits on such a plane have the form (1+alpha,1+beta,1+alpha+beta), which cannot all be zero. Thus y's profile is distinct from the N-1 row profiles.

Finally y has degree N/2 in the copy, one neighbor being x. Its other N/2-1 neighbors lie in R_y and are independent because they belong to the row shore. This proves all claims.

The numerical degree inequality is kernel-checked for every t>=2 in the Lean companion.

## Formal and computational checks

- [sims/CtRootFrame38.lean](../sims/CtRootFrame38.lean) kernel-checks the binary-plane algebra: agreement on all masks but one forces equality of rows; the three evaluations in a complete plane cannot all be one; and 12t-1<2^(4t-1) for t>=2. It does not formalize the graph-copy localization/shore argument.
- [sims/check_ct_root_frame38.py](../sims/check_ct_root_frame38.py) checks ranks for t=1..20, exhaustively checks every row map and single-mask omission for t=1..4 (1,649,760 row/omission cases), and checks the degree inequality for t=2..100.

## Remaining obstruction

This is a compatibility condition for completing the pointed-root construction, not a nonsaturation proof. It does not force the sets T_y to coincide or yet constrain pairs entirely inside B. The next step is to combine the overlapping punctured frames for distinct y,z in B with saturation of yz. No original-problem solution count changes; independent review and scoped novelty audit remain pending.
