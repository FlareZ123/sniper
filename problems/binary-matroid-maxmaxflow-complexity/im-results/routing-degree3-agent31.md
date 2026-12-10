# Elementary degree-three routing gives exact gap hardness at ordinary row weight nine

Agent 31, 2026-12-10. Author-level companion to [column threshold and graphic FPT](column-threshold-and-graphic-fpt-agent31.md), independent review pending. This strengthens Theorem E of that manuscript by an elementary, polynomial-size construction without spectral estimates.

## Theorem G

For every fixed finite field F_q and every affine nearest-codeword instance A x=b, let d be its minimum number of violated equations. There is a polynomial-time construction of a full-row-rank simple 3-connected F_q representation M with column weight at most three and all but one row of weight at most nine, satisfying

    Lambda(M)=9+3d.

A bottleneck-t basis decodes to an assignment violating at most floor(t/3)-3 source equations. In particular over F_2, NP-hardness, W[1]-hardness in the threshold, and arbitrary fixed-factor gap hardness all hold with these support bounds. The construction uses quadratic rather than linear routing size in the worst case, but no expander theorem.

## Proof

Write each nonconstant source equation using distinct variables with nonzero coefficients; combine duplicate occurrences first. A variable occurring s times gets one terminal copy for each occurrence. For s=1 there is no consistency network. For s>=2, construct two disjoint layers sharing exactly these s terminals. In each layer:

* At every terminal i attach, by one edge, the root of a private full binary tree having exactly s-1 leaves, indexed by the other terminals j.
* For every unordered pair i,j connect the leaf j in tree i to the leaf i in tree j by one edge.

A full binary tree of s-1 leaves exists and has 2(s-1)-1 vertices; the case of one leaf means a single root. The resulting undirected graph is simple. Every terminal has degree two across both layers; every internal vertex has degree at most three. Impose equality across every edge. The network has O(s^2) vertices and edges, deterministically constructed.

For any partition of the terminals into a subset S and its complement, pair every terminal on the smaller side with distinct terminals on the larger side. In each layer the routes terminal--root--designated leaf--opposite leaf--opposite root--terminal for these disjoint pairs are edge-disjoint: every tree is used by at most one pair. Thus any cut in the full layer separating precisely these terminal sides has at least min(|S|,s-|S|) edges.

For an arbitrary labeling over F_q, let n_a count terminals labeled a and m=max_a n_a. Apply this cut inequality to each label class in each layer (including the internal vertices of that label class). Summing counts every unequal edge exactly twice. Across two layers the number of violated equality equations is at least

    sum_a min(n_a,s-n_a) >= s-m.

Indeed if m<=s/2 then the sum is s; otherwise it is 2(s-m). Round all terminal and internal labels to one plurality value. Exactly s-m terminal changes suffice, and all equality constraints become satisfied.

For a source equation a_1 x_1+...+a_L x_L=b, with L>=1, use private prefix variables z_j and homogeneous relations z_1=a_1 x_1, z_j=z_(j-1)+a_j x_j (j>=2), then z_L=b. Each terminal belongs to exactly one prefix relation; all other source occurrences belong to their own terminals. The optimum cost with fixed terminal labels equals one if that source equation is false, zero otherwise: the running-prefix assignment attains this bound, and satisfying all equations would imply the source relation. Constant false equations use a fresh variable and the two incompatible unary relations z=0,z=b (b nonzero); constant true equations disappear.

Round every consistency network as above. The increase in the number of violated prefix equations is at most the number of changed terminals and is paid by the removed equality violations. Each remaining violated source relation requires at least one of its prefix equations to be violated. Conversely a source assignment extends with constant labels in each network and exact running prefixes, paying precisely its source cost. This proves equality of optimal costs and provides a polynomial decoder for arbitrary labels, not just optima.

Now turn equations c^T x=b into columns c-bh with distinguished coordinate h, and include h itself. Add two fresh private padding pairs p_i,p_i+h (i=1,2). All ordinary rows have weight <=3: terminals have two equality edges plus one prefix occurrence; internal nodes have degree <=3; prefix variables occur at most twice; padding rows have weight two. Every column has weight <=3 since all ternary prefix equations are homogeneous, only unary terminals of a prefix chain can have nonzero RHS, and equality equations have weight two. No column is zero and no distinct columns are parallel: equality edges have distinct unordered supports; prefix relations have their private output prefix coordinate and distinct supports; unary constant-pair columns differ in marker coordinate; padding columns have private coordinates. For the only potential overlap of a two-variable prefix equation with an equality edge, the prefix variable never occurs in a consistency network, so supports differ.

Normalize any word with nonzero h-coordinate to h-coordinate one by scaling. Its weight is one (the h-column), at least two (the two padding pairs), and the number of violated reduced equations. Choosing both padding labels zero attains the padding minimum. Thus the least marked weight is 3+d. The unmarked subspace is spanned by the ordinary rows, each of weight <=3, whereas every spanning family must contain a marked word. Hence Lambda(M_0)=3+d exactly.

Apply the shifted universal wheel lift (Theorem D of the linked manuscript). For each ternary column choose its private output prefix coordinate as the shift pivot; each such coordinate occurs at most twice and is selected at most once. Its new row weight is therefore <=3*2+2=8; all other ordinary old rows are unshifted and have new weight <=9. The marker is never a pivot. New rows have weight <=4. Every column still has support <=3, and the lift is simple and 3-connected. Selecting independent rows preserves the row space, rank, support bounds, and matroid. Since Lambda(M_0)>=3, exact tripling gives Lambda(M)=9+3d. Projection of any spanning basis to the old code supplies a marked word of weight <=floor(t/3); normalizing and decoding gives the stated assignment guarantee.

For binary gap transfer, choose a source gap factor R>4*rho for a desired target approximation factor rho>=1 and source threshold k>=1. The YES target is <=9+3k, the NO target >9+3Rk>rho*(9+3k). Threshold maps to 9+3k for the parameterized reduction. Use the same nearest-codeword hardness theorems as in the earlier manuscript; the all-field exact identity does not require any field-specific hardness theorem.

This is an exact elementary polynomial-size degree reduction. It does not assert optimal ordinary row bound nine: A85 establishes row-three/column-three hardness for a signed-graphic family whose threshold problem is FPT. Whether the much stronger parameterized and arbitrary-factor hardness survives ordinary row-three and 3-connectivity is a separate question.

