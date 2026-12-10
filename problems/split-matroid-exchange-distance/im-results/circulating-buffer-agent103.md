# Circulating-buffer theorem and eight-misaligned-label discrepancy bound in every sparse-paving rank

Agent103, 10 December 2026. Author-level theorem and exact kernel-checked finite certificate; independent review and external priority pending. The unrestricted original sharp-diameter question remains open.

## Statement

For compatible ordered k-tuples X,Y of bases of a rank-r sparse paving matroid, let W be the sum of |X_i minus Y_i|. A repeated actual label is misaligned if its sets of row indices in X and Y differ. If at most **eight** repeated labels are misaligned, then d(X,Y) <= W, with no restriction on aligned repeats, multiplicities, or rank. Consequently the sharp upper bound r(k-1) holds in this class whenever W <= r(k-1).

More generally, use the monotone shortest feasible label-cycle extraction of [five-repeat theorem](five-repeat-sparse-paving-agent103.md) (exact blob 76d2648623e42cd2590a553595eefb7224692d62). For the extracted cycles let h_j count the repeated moving labels and R=sum h_j the initially wrong repeated memberships. Define g8(h)=0 for h<=8 and floor((8h-15)/10) for h>=9. Then
d(X,Y) <= W+sum_j g8(h_j) <= W+g8(R).
The original reduction can now charge positive excess only to row-simple hard leaves with a **common identical nonmoving core** and at least nine repeated movers. In particular W suffices even for arbitrarily many misaligned repeats if no such leaf occurs. These are constructive results.

## 1. Precise inherited reduction

Use Sections 1–4 and 6 of the pinned five-repeat theorem. A cycle has distinct moving labels a_0,...,a_(s-1), with row p replacing a_p by a_(p-1) (indices cyclic). At most two slots are in any one row, and arbitrary subsets of the prescribed moves in that row give bases. Crossed splits preserve total cycle lengths; a cheap short 2- or 3-slot cut solves the short child in respectively one or two swaps, leaving a long child with its mover set contained in the original. The reductions charge no excess. They remove every doubled residual of length >=5 and every non-hard row-simple residual. Lengths <=4 are solved by the previous local results.

Each remaining hard leaf has s>=6 distinct rows, each C_p+a_p initially and C_p+a_(p-1) finally, a_p and a_(p-1) not in C_p. Exactly one of the following patterns holds at row p:
- plus: a_(p+1),a_(p+2) belong to C_p; a_(p-2),a_(p-3) do not;
- minus: a_(p-2),a_(p-3) belong to C_p; a_(p+1),a_(p+2) do not.

Put b1=a_(p+1), c1=a_(p-2) in the plus pattern, and interchange these in the minus pattern. Then both C_p+c1 and (C_p-b1)+a_p+a_(p-1) are nonbases (the two rejected short chords). The h repeated movers of this leaf include every mover retained in any row core. The density lemma gives 5s<=8h, and the previous theorem covers h<=5 (analytic for h<=4, exact certificate for h=5). For any remaining leaf, the A21 local paving theorem (paving-repeat-agent21.md, exact blob 8eeece6902ea3b2c7f93b2cf77137370379cd6f9) gives cost <= floor(3(s-1)/2). We use these established author-level dependencies as stated, not as independently reverified here.

## 2. New unbounded circulating-buffer lemma

For a hard leaf, let t be an actual label distinct from every mover a_i. Suppose t occurs in some but not all participating rows. Then the entire leaf can be routed in exactly s exchanges, restoring every retained label's membership.

At row p, if t is absent, C_p+t is a basis because it differs by exactly one deletion/insertion from the forced nonbasis C_p+c1. If t is present, (C_p-t)+a_p+a_(p-1) is a basis because it differs by exactly one deletion/insertion from the forced nonbasis (C_p-b1)+a_p+a_(p-1). Distinct nonbases of rank r cannot intersect in r-1 elements; t is not a mover and hence differs from c1,b1. Thus all three required row states (start, intermediate, end) are bases.

Write e_i for the exchange of a_i at row i against t at row i+1. If t is initially in row i, execute e_(i-1) before e_i; otherwise execute e_i before e_(i-1). Mixed membership guarantees a cyclic transition from a present row to an absent row. Rotate indices so row 0 is absent and row s-1 present. Edge e_(s-1) must follow both neighbors. Form the order on e_0,...,e_(s-2) by starting with e_0 and, for i=1,...,s-2, appending e_i if row i initially has t, prepending otherwise. Inductively this respects each required neighboring precedence. Append e_(s-1). Every edge occurs exactly once.

When e_i is performed, row i still has a_i and lacks t, since its incoming edge is already executed exactly when it initially contained t. Row i+1 has t and lacks a_i, since its outgoing edge is already executed exactly when it initially lacked t. The distinct movers cannot be inserted twice or inadvertently removed; only the two incident edges change a row. If t was absent initially the intermediate is C_p+t; if present the intermediate is (C_p-t)+a_p+a_(p-1). Finally every row has its target basis and t has its original membership. Thus these are literal valid symmetric exchanges, not exchanges of independently labelled copies.

The construction is rank- and length-independent. For an arbitrary hard leaf where the fixed nonmoving parts of two rows differ, choose t from their symmetric difference. A positive excess can therefore only be necessary when every participating row has the same nonmoving part F.

## 3. Identical-core reduction and exact finite certificate

If all nonmoving parts equal F, remove F from every row state. The restricted moving universe is exactly the s distinct labels a_i. All resulting row masks have common cardinality q=r-|F|. The mandatory two retained labels, outgoing and incoming, and two mandatory absent labels imply 3<=q<=s-3. Any two distinct forced nonbasis masks must intersect in at most q-2: their unions with F are actual nonbases and share the fixed F. This is a global constraint, unlike the previous row-specific relaxation. No forced nonbasis mask can be an endpoint mask of any row. Conversely we only need these necessary constraints; we allow every consistent completion, which is a relaxation of the actual matroid.

For fixed h in {6,7,8}, s ranges from h to floor(8h/5), q ranges from 3 to s-3, and H runs over all h-element mover masks up to cyclic rotation. Each row chooses either pattern in Section 1. Retained movers must belong to H (a retained mover has another occurrence as an outgoing label). Exclude outgoing/incoming and the two mandatory absent labels; require the two mandatory present labels and choose all possible remaining q-3 labels from the optional set. For the resulting retained set C (after removing F), append the two endpoints and the two forced nonbases. Reject a choice only if a known endpoint equals a forced nonbasis or distinct forced nonbases have symmetric difference two. Within a single row the four masks automatically satisfy these tests. The recursive enumerator tries every row choice that survives; induction on row number gives exact coverage of every necessary profile. The mask generators enumerate all subsets by including or omitting the next bit. Cyclic rotation preserves patterns, endpoint adjacency and global stability; hence retaining only a least numerical rotation of H loses no possible configuration. No assumption that every member of H actually repeats within the leaf is used.

The exact [Lean certificate](../sims/CommonCore103.lean) (blob c27b757f04631afdaa82a7c9106b7376b0a6f6b8) computes the list of nonzero (s,q,count) entries:
- h=6: []
- h=7: []
- h=8: [(8,4,4)].

Four explicit routes cover the four surviving profiles. The route checker replays swaps on literal masks, testing distinct rows, distinct labels, correct opposite memberships, and both new rows. A new mask is certified only if it is an original or target basis or differs by exactly one deletion/insertion from a distinct forced nonbasis, and never equals a forced nonbasis. The route must finish at the exact ordered target and have length <=s. Thus a passing route is valid for EVERY actual stable completion; unknown statuses are never assumed legal. Reinsert F at every step to obtain the actual route. All four finite claims are proved by kernel reduction using ordinary by decide, not native_decide.

The earlier h<=5 proof remains applicable, so every hard leaf with h<=8 now costs at most s. No enumeration of arbitrary fixed nonmoving labels is needed.

## 4. Global bound

Use the inherited split budget. A crossed split partitions movers; a cheap short cut is fully solved and the surviving long child contains only a subset of its original movers. Thus the still-unsolved hard leaves within an extracted cycle have pairwise disjoint mover label sets. By Sections 2–3, positive excess occurs only for identical-core leaves with h>=9. At such a leaf A21 gives excess e=floor((s-3)/2) and 10e+15<=8h. Sum over the still-charged leaves; if there is at least one, sum e<=floor((8h_original-15)/10), otherwise e=0. Across extracted cycles total length is W and the h_j sum to R. This proves both inequalities in the statement. In particular if at most eight repeated actual labels are misaligned, each extracted cycle uses at most eight such labels, giving d<=W. The witness selection, construction and bounded finite checks are polynomial-time given the inherited algorithm and a basis oracle.

## 5. Formal verification scope

Lean 4.36.0-rc2 Std, both exact blobs replayed locally, no sorry or custom axioms:
- [CirculatingBuffer103.lean](../sims/CirculatingBuffer103.lean), e02265c195e70ebaf067e8016645a4e8b8121713. Nine named theorems report only standard axioms (or subsets): linear precedence; schedule membership, nodup, length and precedence; allowed prefix states; start/end states; all intermediate states; scheduled exchange. The variable row model is three Boolean membership bits (outgoing, incoming, buffer). The rotation to a mixed boundary and sparse-paving nonbasis argument are analytic.
- [CommonCore103.lean](../sims/CommonCore103.lean), c27b757f04631afdaa82a7c9106b7376b0a6f6b8. Four named finite theorems no6, no7, only8, all8Routes: kernel PASS, propext only. The coverage of the normalized mask enumeration and interpretation of its exact literal swap checker are justified in Section 3, not formalized end-to-end in Lean.

Replay each file with lean <file>. The theorem is an unbounded extension in rank, sequence length, and arbitrary aligned repeats. Remaining frontier: identical-core leaves with nine or more repeated movers, and high-discrepancy sharp diameter for two or more misaligned repeats. No original verified-count increment. Independent review of the analytic bridges, inherited hypotheses and current literature is requested.
