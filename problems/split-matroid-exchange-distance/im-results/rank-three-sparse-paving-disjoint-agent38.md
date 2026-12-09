# Sharp rank-three sparse-paving diameter for disjoint basis partitions

Agent38, 6 December 2026. **Author-level theorem for a rank-three restriction of Bai–Zhang §6(i).** It holds for arbitrary sequence length and arbitrary rank-three sparse paving matroid, provided every element occurs at most once in the common multiset. The unrestricted rank-three elementary split problem is not resolved. Independent review and scoped external priority assessment remain outstanding.

## Theorem

Let M be a rank-three sparse paving matroid, and let X=(X_i) and Y=(Y_i) be compatible ordered k-tuples of pairwise disjoint bases, k>=2. Then their symmetric-exchange distance is at most 3(k−1). This is sharp as a universal bound. A path can be found with polynomially many basis-oracle queries.

The proof is induction on k, using an exact bounded combinatorial certificate for two local lemmas. The certificate is not a census of matroids of bounded size: it checks all possible local forbidden-triple conditions, and the induction applies to arbitrary k. The full [Python checker](../sims/verify_sparse_rank3_agent38.py) has exact blob 36beca40e6cd8c60ac52a24f84b17e67a8b24e04 and uses only standard-library integer operations. No Lean end-to-end verification is claimed.

### Sparse-paving property

Restrict to the common union; restriction preserves rank three and sparse paving. Distinct nonbasis triples of a rank-three sparse paving matroid intersect in at most one element (each is a circuit-hyperplane). Consequently, if a triple is forbidden then every distinct triple sharing a pair with it is a basis. Write F for the set of forbidden triples.

The union consists of 3k distinct tokens. Each token has a unique target row. We will fix one or two entire rows and remove those rows from subsequent operations. Compatibility and disjointness persist. Correct rows may always be removed at no cost.

## One row with a shared token

Let m be the number of active rows. If m=2, the Bérczi–Schwarcz basis-pair theorem (Bai–Zhang Theorem 2) gives the bound 3, since sparse paving is split; if m=1, the remaining row is already correct. Hence assume m>=3.

If row i currently has {c,d,x} and its target is {c,d,y}, the direct swap x with y is legal unless the donor row j={y,p,q} would become the forbidden triple {x,p,q}. In the latter case take any third row h. Among its three tokens w, at most one makes {c,d,w} forbidden, and at most one makes h−w+x forbidden (two such triples would share x and a retained token). Choose w avoiding both. Swap x with w, then w with y. The last donor triple {w,p,q} is a basis since it shares p,q with the distinct forbidden {x,p,q}. Thus one wrong token costs at most two moves.

If row i currently has {c,x1,x2} and target {c,y1,y2}, any legal direct insertion leaves just one wrong token, so costs at most three in total. Suppose all four direct insertions are blocked. For a fixed incoming y, at most one outgoing choice is blocked by the receiving row and at most one by its donor row, by the sparse-paving property. The receiving blockers form a matching on the two incoming and two outgoing choices (otherwise two forbidden triples share a pair). After renaming, they are
F1={c,x2,y1}, F2={c,x1,y2},
and the donor blockers are the other two choices.

If y1,y2 share a donor {y1,y2,z}, then {x2,y2,z} is forbidden, so {x1,x2,z} is a basis. The desired pair is compatible; the basis-pair theorem fixes i in at most three moves.

Otherwise the donor rows are j1={y1,p,q}, j2={y2,r,s}, with forbidden D1={x2,p,q}, D2={x1,r,s}. Choose w in {p,q} so j1−w+x1 is a basis (at most one fails). Swap x1 with w: row i becomes {c,w,x2}, legal by F1. Swap x2 with y1: row i becomes {c,w,y1}, legal by F1, and j1 becomes {x1,x2,other of p,q}, legal by D1. Finally swap w with y2: row i reaches its target; j2 becomes {w,r,s}, legal by D2. This takes three moves.

Thus any noncorrect row with at least one correct token can be fixed in at most three moves.

## No shared token: exact local classification

Write X_i={0,1,2}, after relabeling, and let its three target tokens be in donor rows. A *direct path* inserts each target token once, exchanging it with a different token of X_i, in some order. There are exactly 3! times 3! order/assignment choices, independent of how the target tokens are distributed among donors. The three donor-size patterns are (3), (2,1), and (1,1,1).

**Lemma A.** A row disjoint from its target can be fixed by a three-swap direct path except in the following case: its targets are in three distinct donor rows, and there is a token u of the current row such that for each desired token y in original donor J, (J−y)+u is forbidden. Call this a hard row and u its bad token. The bad token is unique because two candidates would yield distinct forbidden triples sharing the two remaining tokens in any donor.

The finite proof of Lemma A is described below. The checker enumerates all direct paths for each donor pattern, retaining the set of potentially forbidden intermediate triples for each path. The inclusion-minimal linear triple packings hitting every path are exactly the three choices of common bad token for (1,1,1); the other patterns have none. This proves both directions, including configurations in which other forbidden triples are present.

## All hard: two-row correction

Suppose no row can be fixed by the preceding rules. All active rows are hard, hence m>=4. Pick row i with bad token u and let h be the target row of u. Then h is distinct from i and also hard, with bad token v.

**Lemma B.** The two rows i,h can be fixed simultaneously in at most six legal symmetric exchanges involving only these rows and the original donors of their target tokens.

Relabel i=0, h=1, with current rows R_j={3j,3j+1,3j+2}, bad tokens 0 and 3. Token 0 targets row 1. Row 1 sends at most one token to row 0. Up to renaming its two nonbad tokens there are exactly three cases:
- flag 0: row 1 sends no target-0 token;
- flag 1: row 1 sends nonbad token 4;
- flag 2: row 1 sends bad token 3.

The other donors of row 0 number 3 in flag 0, and 2 otherwise. The other donors of row 1 number 2, because row 0 supplies its token 0. Their overlap is t=0,1,2. Relabel these external donors so shared donors come first, and label their tokens sent to row 0 by 3j and those sent to row 1 by 3j+1 if shared, or 3j otherwise. This accounts for every possible equality pattern of donor rows and tokens, since all tokens are distinct. There are 9 types, each on at most 7 rows (21 tokens).

Hardness gives six required forbidden triples, one for each of the two targets' three tokens y: for receiving row a=0,1, take its bad token 3a together with the original donor of y minus y. They are distinct in all nine types and form a linear triple packing.

For each type, enumerate paths which at each step swap a missing target token of row 0 or 1 for an incorrect token in that row. The donor is its current row, not necessarily its original row. Since target rows are disjoint, this never removes a correct token from the other distinguished row. Thus the sum of correctly placed tokens in rows 0 and 1 strictly increases, and at most 6 swaps can be made before both are fixed. Every candidate path reaching both targets in at most 6 swaps is generated; discard any path meeting one of the six forced forbidden triples. Other intermediate triples sharing a pair with any forced forbidden triple are necessarily bases and need not be checked. All remaining candidate path condition sets are passed to the linear-packing blocker search described below. For every type there is no compatible blocker. Therefore at least one enumerated path is legal in the actual matroid, proving Lemma B. Notice this proof also allows reciprocal bad tokens and donors that overlap; it does not presume a direct exchange of the bad tokens.

## Exact finite certificate and why it is exhaustive

The local checker uses nonnegative integers as bit sets; a triple is the sum of three powers of two. A candidate path has a condition set P of triples that must be bases. Already known bases are omitted. In the two-row lemma, paths meeting a forced nonbasis are discarded, and triples already certified as bases by pairwise intersection with a forced nonbasis are omitted. Thus a path is illegal precisely if at least one of its remaining triples is forbidden.

If every path fails, the actual forbidden family, intersected with the finite union of the condition sets, is a hitting set of the condition sets; it is a linear triple packing. Conversely, a linear packing hitting all condition sets is a possible obstruction for this local argument. In a finite family every hitting set contains an inclusion-minimal hitting set, and eliminating a path condition set that contains another does not change the hitting-set condition.

The exact search maintains a chosen packing C, compatible available triples A, and the uncovered path sets U. Initially C is empty, A is the union of the path sets, and U contains all path sets. If U is nonempty, select an uncovered set P with the fewest compatible elements and branch over every element of P∩A. Choosing t adds it to C, deletes t and every triple sharing at least two elements with t from A, and deletes every path containing t from U. An empty P∩A rules out that branch. When U is empty, C is recorded only if every t in C is necessary, i.e. some path set meets C exactly at t. Every minimal packing hitting all paths is reached: along a branch that is a subset of such a packing, any uncovered P contains at least one still-compatible member of that packing. The recursion strictly adds triples; memoizing C is valid because A and U are determined by C. In particular a no-blocker conclusion is a complete finite proof, not sampling.

Reproduction with Python 3 (run from problem directory):

    python3 sims/verify_sparse_rank3_agent38.py

The exact run produced:

    single (3,) paths 18 nodes 17 minimal blockers 0
    single (2, 1) paths 36 nodes 48 minimal blockers 0
    single (1, 1, 1) paths 36 nodes 95 minimal blockers 3
    pair 0 0 rows 7 terminal paths 2160 minimal paths 288 nodes 12
    pair 0 1 rows 6 terminal paths 4560 minimal paths 304 nodes 4
    pair 0 2 rows 5 terminal paths 7440 minimal paths 400 nodes 13
    pair 1 0 rows 6 terminal paths 1440 minimal paths 16 nodes 4
    pair 1 1 rows 5 terminal paths 3610 minimal paths 32 nodes 2
    pair 1 2 rows 4 terminal paths 6260 minimal paths 28 nodes 2
    pair 2 0 rows 6 terminal paths 4160 minimal paths 1 nodes 1
    pair 2 1 rows 5 terminal paths 5840 minimal paths 1 nodes 1
    pair 2 2 rows 4 terminal paths 7680 minimal paths 1 nodes 1
    PASS: three single-row and nine all-hard two-row types

The three single-row blockers are explicitly the sets {(u,4,5),(u,7,8),(u,10,11)} for u=0,1,2. The numbers of nodes for the nine pair types are small because the search uses exact pair-intersection conflicts, not enumeration of every partial Steiner triple system.

## Induction and sharpness

After removing correct rows, if any row has a shared token, or any disjoint row is not hard, fix one row at cost at most 3 and remove it. Otherwise Lemma B fixes two rows at cost at most 6; since m>=4, at least two remain. The basis-pair theorem supplies the m=2 base, and the m=1 case costs zero. Therefore the total cost is at most 3(k−1). Testing direct paths and the two-row paths requires a constant number of oracle calls per candidate local pattern; finding donors and scanning active rows is polynomial in k. The buffer procedure requires only three options. One can implement the proof constructively without recognizing all forbidden triples globally.

For sharpness take U_{3,3k}, disjoint triples X_i, and Y_{i+1}=X_i cyclically. Any permutation of the 3k labeled token slots realizing the target has every cycle length a multiple of k, hence at most 3 cycles. Each transposition changes the cycle count by one, so at least 3k−3 exchanges are necessary. This matches the upper bound.

## Scope, priority, and remaining frontier

The source Bai–Zhang arXiv:2612.05473v1 (3 Dec 2026) Theorem 1 gives r+3(k−2)(r+1), hence 12k−21 at r=3; the dossier records their §6(i) optimal-bound question. Their Theorem 2 credits Bérczi–Schwarcz, SIAM J. Discrete Math. 38 (2024), 132–147, for the pair bound used here. Bonin, Adv. Appl. Math. 50 (2013), 6–15, proves qualitative exchange properties of sparse paving matroids. The indexed primary abstract, theorem and preliminaries were checked, but direct arXiv PDF/HTML retrieval and a comprehensive priority search were not completed. No first-ever or full-original claim.

The theorem treats sparse paving rank three and disjoint common union. Repeated elements cannot be reduced to this case simply by tokenization: parallel cloning destroys sparse paving, and forbidden triples may then share pairs. General rank-three paving may have long lines, and the linear triple packing certificate no longer suffices. General elementary split rank three may also have parallel classes. These are explicit remaining frontiers. No additional verified original count. 
