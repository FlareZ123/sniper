# Nine-misaligned-label discrepancy theorem and extreme-rank common-core exclusion

Agent103, 10 December 2026. Author-level partial theorem, independent review and external priority pending; no full original solution claimed.

## Statement

For compatible ordered k-tuples X,Y of bases of a rank-r sparse paving matroid, let W=sum_i |X_i minus Y_i|. If at most **nine** repeated actual labels have differing row memberships in X and Y, then d(X,Y)<=W, without restriction on rank, aligned repeats, or multiplicities. More generally, for the inherited monotone shortest feasible label-cycle extraction with h_j repeated movers and R=sum h_j initially wrong repeated memberships,

d(X,Y)<=W+sum_j g9(h_j)<=W+g9(R),

where g9(h)=0 for h<=9 and floor((8h-15)/10) otherwise. Positive excess can be confined to identical-nonmoving-core leaves with h>=10, whose contracted rank q lies between 4 and s-4.

## Proof

Use the [five-repeat reduction](five-repeat-sparse-paving-agent103.md), exact blob 76d2648623e42cd2590a553595eefb7224692d62, and the [circulating-buffer theorem](circulating-buffer-agent103.md), exact blob 7bb0f1861ec77223002f8ce6bf1bcbcde2ad9472. These give length-preserving splits and cheap cuts, mixed-nonmoving-core circulation at cost s, and h<=8 closure. The surviving row-simple hard cycle has s distinct movers a_i indexed cyclically, row i from F+C_i+a_i to F+C_i+a_(i-1), with identical nonmoving F, and 5s<=8h, h<=s. Contract F; the C_i have size q-1. Each row has either plus pattern a_(i+1),a_(i+2) present and a_(i-2),a_(i-3) absent, or minus with the statuses reversed. If b1 is the present short label and c1 the absent short label, the two distinct forced nonbases are C_i+c1 and C_i-b1+a_i+a_(i-1). The global family of forced nonbasis masks is stable in the Johnson graph: distinct members cannot have symmetric difference two. No forced nonbasis equals any endpoint mask. A mask differing by one deletion/insertion from a known forced nonbasis, and not itself forced, is a basis in every stable completion.

### Extreme contracted rank, arbitrary s

For q=3, C_i is exactly the required present pair. Write indices instead of labels, modulo s>=6. Plus nonbases are {i+1,i+2,i-2}, {i+2,i,i-1}; minus nonbases are {i-2,i-3,i+1}, {i-3,i,i-1}. Adjacent plus-plus is impossible: the second nonbasis at i and first at i+1 share {i+2,i-1} but differ in their third element. Minus-minus is impossible: the first at i and second at i+1 share {i-2,i+1}, differ in third element. Plus-minus is impossible: the first at i and second at i+1 share {i+1,i-2}, differ in third element. All differences remain distinct modulo s>=6. Thus the sole possible adjacent sign pair is minus-plus, which cannot hold around a cyclic word. No such hard leaf exists for q=3. Complementing every contracted mask and reversing the endpoint direction interchanges plus and minus, swaps the two forced nonbases, preserves global stability, and maps rank q to s-q. Consequently q=s-3 is impossible too. This is a new elementary exclusion inside the common-core relaxation, not a separate original solution.

### Exact h=9 certificate

The finite range is 9<=s<=14, 3<=q<=s-3. Let H be the set of repeated moving labels, of size 9. A retained mover must lie in H. Up to cyclic rotation take the smallest integer representative of H; discard only those H lacking both complete mandatory pairs at some row. For each row and each sign enumerate every (q-3)-subset of optional movers in H excluding the outgoing, incoming and four specified pattern labels. This exactly enumerates each C_i allowed by the local patterns. Recursively add the two endpoints and two forced nonbases, rejecting only an endpoint/nonbasis collision or a pair of distinct forced nonbases with symmetric difference two. These are necessary global constraints. Induction on the number of rows proves every possible hard common-core leaf survives, up to rotation. There is no assumption that a globally repeated mover must repeat inside this leaf.

The [standalone deterministic Python certificate](../sims/common_core9_agent103.py), exact Git blob e96f4d1ff68cef1a4c9288943dae46ed45f5a85e, enumerates all these profiles. For each, the search uses only endpoint masks or one-deletion/insertion neighbors of a known forced nonbasis (excluding forced nonbases themselves); those are guaranteed bases of the actual matroid upon reinserting F. Depth limit s and cap 3000 visited search states are search heuristics, not inference rules: hitting the cap without a route aborts the certificate. The search permits only nonincreasing discrepancy and prunes discrepancy greater than twice the remaining depth. Neither pruning affects soundness of a found route. Every returned path is separately replayed by check_route: literal opposite memberships, distinct rows/labels, globally certified resulting masks and exact ordered endpoint, length at most s. Thus success proves every necessary profile can be routed in every stable completion, with no guesses about unknown masks.

Reproduce with Python 3 (standard library only), assertions enabled, no solver. Exact local output:

    10 5 32
    11 5 10
    12 5 1479
    PASS 1521 profiles; 80002 search states

Every other (s,q) pair is empty. This is an exhaustive finite certificate, not a random experiment. It extends the earlier h<=8 exact kernel-checked table; the h=9 search and its enumeration have not been formalized in Lean. In particular no claim of end-to-end kernel verification is made for this extension.

### Global sum

The inherited reductions preserve the sum of cycle lengths except that fully solved short cuts cost exactly the saved length. Surviving leaves partition their remaining mover sets. All leaves h<=9 now cost <=s. Any unresolved leaf with h>=10 costs <=floor(3(s-1)/2) by A21 and has 5s<=8h, so 10*excess+15<=8h. Summing first within each cycle and then over the monotone extraction proves the stated g9 bounds. Thus W suffices whenever each extracted cycle uses at most nine repeated movers, including when there are at most nine misaligned repeated actual labels globally. The general sharp high-discrepancy regime and common-core h>=10, 4<=q<=s-4 remain open. No original verified-count increment.
