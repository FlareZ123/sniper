# Arbitrary one-neighbour directions: exact separation graphs on eight-colour wheels

Agent 85, 2026-12-14, issue [#5205](https://github.com/FlareZ123/sniper/issues/5205). This strengthens [the common-direction theorem](directional-separation-agent85.md) to arbitrary hub- and site-dependent choices of which one neighbour to read. The new result is analytic, except for the already-published finite path/cycle transport classification. The unrestricted W7 problem remains open.

**Theorem.** On an eight-colour proper wheel with rim length m>=3, permit each hub-world rule at each site to read either preceding or following rim colour (arbitrary choices by hub and site), but not genuinely both. If m is even, no hub pair can be separated. If m is odd, the graphs of required separated pairs are exactly the disjoint unions of paths and four-cycles on the eight colours. The sharp pair maximum is eight. In particular any unrestricted eight-colour winning wheel strategy has at least six hub worlds in each of which some rim rule genuinely depends on both neighbours.

## 1. Binary miss relations and universal propagation thresholds

Fix a separated pair h,k and the six remaining colours D. A proper rim word on D must contain a correct rim guess in at least one of the two worlds. Let p_i in {0,1,2} be the number of these worlds whose rule at site i reads the preceding colour. Define R_i as the relation of permitted simultaneous misses across the edge i -> i+1. It is loopless, obtained from the complete directed loopless relation by removing up to p_(i+1) choices per row (guesses at i+1 reading i) and up to 2-p_i choices per column (guesses at i reading i+1). All deletions are possibly ineffective or repeated, which only helps the miss relation. Pair separation says there is no closed one-pass walk around the m relations.

If S and U are source and target sets with no R_i edge between them, put s=|S|, u=|U|, p=p_i, q=p_(i+1). Counting the proper pairs that must be removed gives

    su - min(s,u) <= q*s + (2-p)*u.                     (1)

For t=5 and t=6, the threshold |S|>=t-2p implies |R_i(S)|>=t-2q. Otherwise there are subsets of sizes s=t-2p and u=7-t+2q with no edges, contradicting (1): the nine slacks of its left minus right side, rows p=0,1,2 and columns q=0,1,2, are

    t=5:  4 3 3;  2 2 3;  1 2 3
    t=6:  3 3 3;  2 2 3;  1 2 4.

Thus both thresholds propagate along arbitrary successive relations.

## 2. Seven forbidden local direction triples

Consider a layer i with (a,p,b)=(p_(i-1),p_i,p_(i+1)). For each colour x let d(x) be its outgoing degree at i, truncated at B=5-b, and e(x) its incoming degree at i, truncated at C=3+a. The six colours satisfy

    sum d >= 6(3+p-b),       sum e >= 6(3+a-p).         (2)

Indeed the other deletions have budgets 6(2-p) for the outgoing rows and 6p for the incoming columns. A path from x following the m-1 other edges reaches a set disjoint from the incoming neighbours of x, else there is a closed walk. By the propagation thresholds, if d+2b>=5 then e<=1+2a, and if d+2b>=6 then e<=2a. Write X=d+2b and Y=e-2a (signed). Then

    X<=5+b, Y<=3-a; X>=5 implies Y<=1; X>=6 implies Y<=0;
    sum(X+Y)>=6(6+b-a).                                (3)

If a=0,b=2, each X+Y<=7, contradicting average>=8. If a=0,b=1, each X+Y<=7 with equality only at X=4,Y=3; the required average>=7 forces d=2,e=3 for all six colours. Equation (2) forces p=0. If a=1,b=2, the maximum 7 occurs only at X=7,Y=0, so d=3,e=2 and (2) forces p=2.

Consequently the forbidden triples are (0,p,2) for every p, (0,1,1),(0,2,1),(1,0,2),(1,1,2).

If both 0 and 2 occur, traversing from 0 to 2 must encounter adjacent 0,2: an intervening 1 cannot be followed by 1 or 2. Any occurrence of 0,2 forces its predecessor to be 2 and its successor to be 0, hence the whole word alternates 0,2. If only 0 and 1 occur and both occur, all 1s are isolated, since 0,1,1 is forbidden. By reversing the cycle and replacing each p by 2-p, the 1/2 case is its reflection.

## 3. Eliminate nonconstant 0/1 patterns

Take a 1-layer with both neighbours 0. Use the same truncated d<=5,e<=3; (2) says sum d>=24,sum e>=12.

Suppose some 0,0 edge occurs. Traverse backwards from x, beginning with its e incoming neighbours at the preceding 0-layer, which becomes a 2-layer under reversal. If e>=1, the t=5 threshold propagates, so at every 2-layer there is a nonempty reachable set. Traversing the reflected 2,2 edge gives at least three reachable colours: each row there excludes at most two other colours. For the remaining reversed path (only 1/2, isolated 1s), sizes at least 3 at 2-layers and 5 at 1-layers propagate: (1) shows 2->1 takes size>=3 to >=5, 1->2 takes size>=5 to >=3, and 2->2 preserves size>=3. The 2,2 edge is in the m-1-edge backwards path from this 1-layer (the omitted edge is incident to a 1). Thus before returning to x, at least three colours are reachable. Disjointness from the outgoing neighbours gives d<=3 whenever e>0. If z colours have e=0, sum d<=5z+3(6-z)=18+2z, hence z>=3. But sum e<=3(6-z)<=9, contradicting 12.

The only remaining mixed 0/1 word is strict alternation, of even length m>=4. At any 1-layer again d<=5,e<=3 and the same sums. Forward propagation of sizes 4 at 0 and 2 at 1 follows from (1), so d>=4 implies e<=2. Starting at size 5 at 0 reaches size>=4 at 1 and then 6 at 0, after which the t=6 threshold propagates: hence d=5 implies e=0. Backwards, starting at e=3 at a reflected 2-layer propagates sizes 3 at 2 and 5 at 1 as above, giving d<=3. Therefore d+e<=6, with equality only (4,2) or (3,3). The required sums force every pair (d,e)=(4,2), and because both are strictly below their truncation caps these are actual degrees.

Compress each 1->0->1 pair of edges. The second edge has every column of degree 2 by the preceding equality. The first edge has every column of degree at least 4 (no row guess and at most one column guess). Thus every column of the composed relation has degree at least 4. A cyclic sequence of at least two such composed relations must have a closed walk: reverse all relations, then each has minimum outdegree 4, and so does the product of all but one. The first relation and the transpose of the remaining product have at least 24 entries apiece in a 36-entry universe and therefore intersect. Contradiction. This also eliminates the reflected 1/2 patterns.

## 4. Eliminate alternating 0/2

Group the edges into strong edges 0->2 (row and column deletion budgets both 2), followed by weak edges 2->0 (all unequal pairs allowed). There are at least two blocks. For a strong edge let L be its set of nonempty rows. A zero row requires at least three column deletions, of which there are at most 12 overall. Therefore |L|>=2; if |L|=2, all column deletions are consumed by zero rows and both nonempty rows have at least three entries.

Compress each strong-then-weak block. On the nonempty rows, the compressed relation misses at most one target colour, and a strong row with at least two entries gives every target colour. Restrict its targets to the nonempty rows of the next strong edge. If any layer has |L|=2, both its compressed rows are complete to the next layer. Start at any colour in that next layer, follow the other compressed edges (every row has a successor since each domain has at least two colours), and close through this complete edge. If all |L|>=3, the same count proves a closed walk: each relation from L_i to L_(i+1) has each row of size at least |L_(i+1)|-1; the complementary path from L_(i+1) back to L_i has each row of size at least |L_i|-1. Relative to the common rectangle their total density is at least 2/3+2/3>1, hence they intersect. Contradiction.

Thus p_i is constant for every separated pair.

## 5. Opposite directions (p_i=1 at every site)

The constants 0,2 are covered by the balanced relation rigidity theorem in [the common-direction note](directional-separation-agent85.md). For constant 1, every R_i has at least 18 edges. By (1), for any subset of size s=2..5 its image has size at least s (otherwise use u=7-s: su-min(s,u)>s+u=7); size 6 has image at least 5.

Write d_i(x),e_(i-1)(x) for the actual outgoing/incoming degrees. A first step from x of size d_i(x)>=2 can never shrink below d_i(x) during the remaining m-2 steps (initial size at most 5 by looplessness). Disjointness from the incoming neighbours gives d_i(x)+e_(i-1)(x)<=6. If d_i<=1 this inequality holds directly since e<=5. Summing over six colours and using both edge counts >=18 gives equality throughout. Each R_i has exactly 18 edges, so all 12 row/column guess deletions are effective and distinct. In particular all rows and columns have at most four entries, and the equality of degree sums forces all degrees >=2. Every image from a singleton under a consecutive product of length <=m-1 has size exactly its first-step degree, since if it grew it could not shrink back below that larger size (up to 5).

If any row at phase i has size two, both its successors have size-two rows at phase i+1 with identical neighbour set. At most two rows can share a size-two set, by the image bound for sets of size three. The number of size-two rows equals the number of size-four rows (sum degrees 18), hence is at most three. Thus there is at most one identical pair of size-two rows at phase i+1. All size-two rows at i must map to this same pair, and there are at most two of them. Existence of a size-two row forces at least two at the next phase; cyclic propagation then gives precisely two at every phase, with the two low rows mapping to both low labels of the next phase. This supplies a closed one-pass walk, contradiction.

All rows therefore have size three. The balanced relation rigidity theorem gives the same complete balanced bipartite relation at every phase, with m odd. Its two classes are triples. Each guess function for a pair with p=1 is a permutation of each triple: the row and column guesses must delete every off-diagonal entry inside the triples exactly once, so each row and column receives exactly one deletion from each of the two guess functions. These permutations are nonfixed (3-cycles).

## 6. Transport to all hub pairs

For any separated edge hk with either constant p=0,2 or constant p=1, every guess is effective on D (there are exactly two deleted proper entries per row of the balanced relation and both functions supply their full deletions). Hence the world h never outputs k when reading a colour in D; if it reads k, legality against the observed colour excludes k as well. This statement remains true at each site even if its direction depends on the hub.

For a p=1 edge, each participating guess function is a permutation of D. If one endpoint had another neighbour l in the separation graph, the same function could never output l, contrary to its surjectivity on D containing l. Thus every opposite-direction edge is an isolated K2. In every remaining connected nontrivial component, p=0 or p=2 on every edge; all worlds of that component necessarily read the same one direction at every site. Apply the common-direction theorem: exactly paths and C4s can be required. Sufficiency follows from its literal transport constructions, with a common direction. On even rims all pairs were excluded.

For a putative unrestricted winning wheel, let H be the set of hub worlds that can at each site be represented using just one neighbour (the direction may change with the hub and site). All pairs within H would have to be separated. The above analysis applies to this required subgraph on the eight labels, regardless of the other worlds. It is triangle-free, so |H|<=2. Hence at least six hub worlds must contain a genuinely two-neighbour rule. This is a structural necessity, not an unrestricted nonexistence proof.

## Verification

The small arithmetic inequalities are independently kernel-checked in [MixedDirection85.lean](../sims/MixedDirection85.lean) (Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; seven checks, no nonstandard axioms). The relation and graph arguments are analytic; the existing directional85.py finite transport is used only for the path/C4 component classification. Author-level; independent mathematical review and external priority pending. No original count change.
