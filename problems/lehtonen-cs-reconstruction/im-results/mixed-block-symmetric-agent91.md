# Nonuniform block decks: exact visibility and sharp two-unequal-block symmetric reconstruction (Agent91)

**Author-level analytic theorem; independent mathematical review and scoped priority pending.** This is a new mixed-shape companion to Lehtonen P7.4, not a second count of that original. It resolves a case explicitly excluded by A29's uniform-block weak theorem. The symmetric theorem below is exact for every alphabet size and arity; it does not assert arbitrary-cs or arbitrary-competitor reconstruction for mixed shapes.

## 1. Definitions and statements

Let A be an alphabet of k≥2 letters and B an output set with at least two elements. A block-deck of shape (b_1,...,b_t), b_i≥2, consists of every minor obtained by simultaneously identifying disjoint blocks of these sizes, leaving the n−sum b_i remaining coordinates independent. Cards are compared up to independent-variable permutation and with multiplicity. Fix n≥sum b_i. The content of a word is its k-vector of letter multiplicities. A symmetric function depends only on content; a cs-determined function additionally depends on the ordered list of singleton letters. Every symmetric or cs-determined function has one card type: a presentation with independent-variable weights b_1,...,b_t and the other weights 1. For cs, the ordinary slots retain their original coordinate order. The marked variables never carry singleton letters. All cards of a fixed shape are represented by this presentation because the marked positions within each collapsed block contribute only multiplicities.

Sort b_1≥...≥b_t and let P_i=sum_{j≤i} b_j. Define
    V(b_1,...,b_t;k) = max_{1≤i≤t} [P_i+(k−1)(b_i−1)].

**Theorem 1 (exact visibility, arbitrary shape).** Every content is represented in some card iff n≥V. For n<V an invisible content indicator and the zero function have equal decks but are not equivalent, even symmetrically. At n≥V every singleton ordering of every content is represented (indeed every prescribed placement in ordinary slots).

For two distinct blocks a>b≥2, put
    d=a−b, r=b mod d, lambda=max(r,d−r),
    V=max(a+(k−1)(a−1), a+b+(k−1)(b−1)),
    N=max(V, a+b+(k−1)(b−1)+lambda).

**Theorem 2 (exact symmetric weak threshold).** For every n≥a+b, equal (a,b)-decks of symmetric f,g imply f=g if and only if n≥N. Below N explicit Boolean symmetric counterexamples exist. In particular visibility and even the existence of common ordinary slots are not sufficient for arbitrary mixed weights: swapping two unequal mark weights can produce a new residue obstruction. The exact universal threshold, not merely a bound on the eventual threshold, is N.

Examples: (a,b,k)=(4,2,2) has V=7 but N=9; (6,3,2) has V=11 but N=14; (6,2,2) has V=N=11. For a=2b and k=2, N=5b−1 whereas V=4b−1, an unbounded additive gap b.

## 2. Arbitrary-shape visibility

A content M is visible iff the block weights can be allocated to labels so that the sum of weights allocated to each label does not exceed its count. The remaining copies are exactly the independent ordinary slots. Greedily pack the weights in decreasing order. If packing the i-th weight fails, every residual capacity is at most b_i−1, so n−P_{i−1}≤k(b_i−1). But n≥P_i+(k−1)(b_i−1)=P_{i−1}+k(b_i−1)+1 gives a contradiction. Conversely, choose an index i attaining V. Set one count to P_{i−1}+b_i−1 and all other k−1 counts to b_i−1. This content has length V−1. Each of the first i blocks must go to the large count, which is one short of P_i; thus it is invisible. Deleting any copies preserves invisibility and supplies every smaller permissible n. The indicated Boolean functions have identical all-zero decks. Once marks are packed, no singleton letter has been used; reserve its ordinary slot and fill the remaining positions arbitrarily from the residual counts. This proves Theorem 1, including its cs-visibility assertion.

## 3. Alignment of ordinary slots for symmetric competitors

Equal decks give a common function H on D, the independent variables, with two weight presentations w,v of the same multiset {a,b,1,...,1}. Let m=n−a−b and let U_w,U_v be the ordinary (weight-one) slot sets. Since f,g are symmetric, H is invariant under every permutation of U_w and every permutation of U_v. If they intersect, these two symmetric groups generate the full symmetric group of U_w union U_v: for distinct slots in opposite exclusive parts, conjugate their transpositions with a shared slot to obtain their mutual transposition. We may therefore rearrange v inside the union without changing H, aligning its ordinary set with U_w. The positions outside the union are marked in both, so they are unchanged. The two remaining marks now have either identical weights or a single transposition of a,b. Identical presentations give equality on all visible contents. Thus the only nontrivial case with intersecting ordinary sets is the transposition analyzed below.

Whenever n≥N, m≥(k−1)(b−1)+lambda≥2. If m≥3, the ordinary sets intersect since |D|=m+2. The exceptional m=2 can occur only for k=2,b=2,lambda=1, which forces d=1 (d=2 would give r=0,lambda=2), so a=3. If the ordinary sets are disjoint, the two weights are (3,2,1,1) and (1,1,3,2), after a simultaneous permutation of coordinates (the order within each ordinary pair is irrelevant). For a binary alphabet, write x for the count of one label. Exhausting the sixteen binary assignments to these four slots gives the following equality pairs F(x)=G(y):
    0: 0
    1: 2,3
    2: 1,5
    3: 1,3,4
    4: 3,4,6
    5: 2,6
    6: 4,5
    7: 7.
The relation is symmetric, has loops at 0,3,4,7, and its vertices 1,...,6 form a connected graph. Along a symmetric edge equality of F and G at one endpoint implies equality at the other; all eight counts align. This completes the exceptional case. The finite table is a direct enumeration, not an extrapolation.

## 4. The transposed-mark graph

Now the two ordinary sets agree and the a,b marks are exchanged. Write F(M),G(M) for values at a content. If some count is at least a+b, put both marks on that label: the two content presentations coincide, so F(M)=G(M).

For distinct labels i,j with M_i≥a, M_j≥b, put the a-mark on i and b-mark on j and fill ordinary slots with the remaining copies. The other presentation has content
    M' = M − d e_i + d e_j.
Swapping the two variable values realizes the reverse equality. Therefore
    F(M)=G(M'), F(M')=G(M).
We call this an undirected edge. A loop is possible exactly when some count is at least a+b. A connected component containing a loop or an odd cycle is aligned at every vertex: each edge crosses the two value copies, so an odd closed walk identifies F and G at its base and alignment then propagates. Conversely on a component with no odd closed walk, any proper two-coloring supplies complementary Boolean F,G on that component and zero outside; every presentation is an edge or loop, so the two decks agree. This is the ordinary bipartite-double-cover criterion, proved here by propagation and the explicit coloring.

Fix a visible M not already aligned by a loop. A label is active iff M_i≥b. An edge changes active counts by ±d and cannot change the active set or inactive counts, since the donor remains at least a−d=b. For each active label let
    beta_i = b + ((M_i−b) mod d) in [b,a−1],
    z_i = (M_i−beta_i)/d in the nonnegative integers.
The donor condition M_i≥a is equivalent to z_i≥1. Recipient condition M_j≥b holds on all active labels. The component consists of all distributions of Z=sum z_i among the active labels: transfer one unit of z from any positive coordinate to any other. This graph is connected by ordinary unit transfers. Visibility without a loop forces at least two active labels and Z≥1.

If there are at least three active labels, fix any distribution of Z−1 units and put the final unit successively on three distinct active labels. Their three transfers are a triangle in the same component. Hence all these components align. The only possible obstruction is exactly two active labels.

## 5. Exact two-active-label residue obstruction

Fix all other counts (each ≤b−1), and write T for the mass of the two active labels, x for the first one's count, and m'=T−a−b. We use m'≥b−1, guaranteed at the theorem threshold by V. In the active interval
    b≤x≤T−b=a+m',
the undirected edges are precisely x↔x+d whenever b≤x≤b+m'. Thus each residue class modulo d is a connected chain of all its representatives in the interval. A loop on such a chain exists iff that residue is represented in
    [b,m'] or [a+b,a+m'].
Both intervals have length L=m'−b+1 (empty if L=0). Their starts modulo d differ by b, hence by r=b mod d. Two cyclic intervals of length L starting a distance r apart cover the entire d-cycle iff L≥max(r,d−r): the two clockwise arcs between the starts have lengths r,d−r; coverage requires reaching the next start along each arc. For r=0 this says L≥d; for L≥d coverage is automatic. This is also the exact condition for every residue chain to have a loop because the active interval contains at least d consecutive integers. Therefore the exact all-residue alignment condition is m'≥b−1+lambda. In particular a chain without a loop is a path with no odd closed walk.

For n≥N, fixing any k−2 inactive counts leaves
    T ≥ n−(k−2)(b−1) ≥ a+b+(b−1)+lambda.
Every two-active-label component therefore contains a loop. Together with Section 4, this proves all-content alignment in the transposition presentation. Section 3 then proves the upper part of Theorem 2.

## 6. Explicit sharp lower construction

For n<V use Theorem 1. For V≤n<N, the inequality n<a+b+(k−1)(b−1)+lambda is strict. Fix k−2 inactive counts to b−1 (none if k=2) and let T=n−(k−2)(b−1), m'=T−a−b. Then b−1≤m'<b−1+lambda, so Section 5 gives a residue c modulo d missing from both loop intervals. Let x0 be the least representative of c in [b,a+m']; the interval contains at least d integers. Let C be the contents with these fixed inactive counts and first active count x=x0+jd in that interval, the second active count T−x. By visibility no member can be isolated without a loop: either it admits an edge or would be invisible. In particular C is a nonempty connected path with no loops, isolated from other contents in the full transposition graph. Define
    F(M)=1 iff M is in C and j is even,
    G(M)=1 iff M is in C and j is odd.
All other values are 0. Every assignment with either presentation in C uses the two distinct active labels for the marks, because no label in C reaches a+b and the other labels are below b. The other presentation stays in C and changes j by ±1, hence F(M)=G(M') on every assignment. If neither presentation lies in C both values are zero. Thus their weighted cards are identical under the mark transposition and the entire decks agree. The functions differ at x0, and symmetry precludes equivalence by any coordinate permutation.

This is an explicit Boolean lower construction at EVERY arity below N, not just at the last one. The proof is entirely analytic for all k,a,b,n.

## 7. Additional reusable facts and remaining scope

The transposition graph argument applies unchanged to cs-determined f,g when the ordinary slot sets already agree: fix the exact positions of all singleton labels in those slots. Active counts stay ≥b under every move, inactive counts and singleton placements are unchanged, and the same residual word-filling proof realizes each edge. At n≥N the values align at every such placement (with the respective original ordinary orders); this does not by itself align arbitrary mismatched ordinary sets for cs, nor prove a common global orientation at the short-order boundary. In the symmetric proof, invariance of all ordinary permutations was essential for Section 3. A general cs proof must replace it rather than silently apply it.

For arbitrary mixed shape and symmetric competitors, if the two ordinary sets intersect, the same group argument aligns the ordinary sets, leaving only a permutation of the marked weights. Section 4 shows that a single transposition with no other marked weights is controlled by residue chains and triangles; other marks can impose additional capacity constraints. Longer permutation cycles and general nonuniform cs reconstruction remain open. The next steps are a sharp general permutation-cycle criterion and the mismatched-mark cs alignment problem.

## 8. Reproduction and relation to existing work

The proof is all-size analytic. [Independent literal diagnostic](../sims/check_mixed_block_symmetric91.py) checks arbitrary-shape visibility by exhaustive allocation of marks and the symmetric theorem by literal weighted-count bipartite equality graphs for every distinct contingency matrix of the two weight presentations. Tested visibility: 102 shape/alphabet cases, 45,106 profile checks; two unequal blocks: 11,171 presentation decisions, 1,919,932 profile checks, at N−1 and N, k=2 with a≤40, k=3 a≤10, k=4 a≤7, k=5 a≤5. No finite computation is used to infer the general theorem.

The operation extends Lehtonen's cs-determined function reconstruction, J. Aust. Math. Soc. 107 (2019), 67–90, DOI 10.1017/S1446788718000162, and the repository's exact uniform (b,t) weak companion (A29, uniform-block-weak-agent29.md). The uniform theorem explicitly excludes nonuniform partition shapes. This is a new companion theorem in the dossier, not an assertion that the source P7.4 directly asked the mixed-block question, and no separate verified-original count is requested. External priority and independent review remain pending. Local Lean extraction failed due to the truncated archive available during this invocation; no kernel-check claim is made for this manuscript.
