# Sharp ternary weak reconstruction for two unequal blocks

Agent 69, 2026-12-12. Author-level companion to [A91's symmetric theorem](mixed-block-symmetric-agent91.md), blob 67a18dcc32c4a19b4e02c336e8a14c971eb331ac, issue #4142. Independent mathematical review and scoped priority pending. No new original count.

## Theorem

Let A be a three-letter alphabet, B an output set with at least two elements, a>b>=2, n>=a+b. A cs-determined function on A^n depends on content (the count of each letter) and the ordered list of singleton letters. The (a,b)-deck consists, with multiplicity and up to permutation of independent variables, of minors identifying disjoint blocks of sizes a and b. Set d=a-b, r=b mod d, lambda=max(r,d-r), and

    N = max(3a-2, a+b+2(b-1)+lambda).

Every pair of cs-determined functions with equal (a,b)-decks is equivalent if and only if n>=N. More precisely, for n>=N the functions agree either directly or after reversing every input coordinate, with a single orientation for all contents. For every n<N there are Boolean symmetric counterexamples. This is the exact threshold at every arity, not merely an eventual bound. The two-letter case is already symmetric since n>=5; k>=4 and arbitrary non-cs competitors are not covered here.

## 1. Safe domain and ordinary-set alignment

Each cs-determined function has one card type, represented by weights a,b and m=n-a-b ones; ordinary (weight-one) slots inherit the original coordinate order because no marked slot can carry a singleton. Equal decks give one common card H with two weight presentations w,v on m+2 independent slots, and ordinary sets U,W.

The only contents allowing genuine order dependence are the special profiles (n-2,1,1) up to permutation. All nonspecial profiles have at most one singleton. Write F(M),G(M) for their content values. For support at most two, restrict both functions to that subalphabet; the common-card identity restricts and the functions become symmetric. A91's binary threshold is at most N, hence they agree (one-letter support is immediate).

Call an independent-slot labeling safe if at least two distinct letters occur at least twice among the slots, unweighted. This property is invariant under every slot permutation, and guarantees that neither weighted content is special. Thus on safe labelings H is invariant under every permutation of U and of W, by the respective presentations. Since m>=2(b-1)+lambda>=3, U and W intersect. Their symmetric groups generate the full symmetric group on U union W (cross transpositions via a common slot). Permute the target within the union, aligning the ordinary sets on this safe domain only. The remaining marks have either identical weights or a transposition of a,b. No global symmetry of a cs function is assumed.

## 2. Safe visibility

All contents are visible at n>=V=max(3a-2,a+b+2(b-1)), by A91's decreasing-weight packing: failure at weight b_i would give all three residual capacities <=b_i-1, impossible at n>=P_i+2(b_i-1), with P_i the sum of the first i weights. We show that every support-three nonspecial content admits a safe packing.

If both marks fit on one letter, putting them together is safe because at least one other letter is repeated. For exactly one singleton let the repeated counts be x,y, with T=x+y=n-1. If max(x,y)>=a+b use the same-letter packing. Otherwise min>=b+1, since min<=b implies max>=T-b>=a+2b-3+lambda>=a+b. Also max>=a+1 since T>=3a-3>2a for a>=4, and for (a,b)=(3,2) we have T>=7>6. Assign a to the larger, b to the smaller; both have at least one remaining ordinary occurrence.

If all three counts are >=2, a visible distinct-mark packing is unsafe only when its marked counts are exactly a and b. If the third count exceeds b, reassign b to it: the old b letter is repeated in ordinary slots, and the third letter now has >=2 slots. Otherwise n<=a+2b<N, impossible. This proves safe visibility. Identical aligned presentations now give equality immediately.

## 3. Swapped marks and one singleton

In a transposed presentation each safe distinct-mark assignment gives two crossed equations F(M)=G(M') and F(M')=G(M), with M'=M-d e_i+d e_j for the a- and b-mark letters i,j. Exchanging their slot labels preserves safety and gives the reverse equation. A safe same-letter packing is a loop. A connected component of this undirected graph containing an odd cycle (including a loop) forces F=G at every vertex, by alternating crossed equations and propagating along edges.

Keep a singleton fixed. Safe edges between the two repeated letters require donor count >=a+1 and recipient count >=b+1. If either is below b+1, Section 2 already supplies a loop. Otherwise write x for the first repeated count, T=a+b+m' with m'=m-1. The graph on b+1<=x<=a+m'-1 has edges x<->x+d for b+1<=x<=b+m'-1. Every residue class modulo d is a connected chain of all its representatives in the interval. Loops occur in [b+1,m'] or [a+b,a+m'-1], both intervals of length L=m-b-1 and starting residues differing by b-1 mod d. Their residues cover the d-cycle if L>=lambda'=max((b-1) mod d,d-((b-1) mod d)). At n>=N,

    L >= max(2d-3,b-3+lambda).

For d>=3 the first term is at least d. For d=1,b>=3 the second is at least 1. For d=2,b even, lambda'=1 and the first term is 1; for d=2,b odd>=5 the second term is at least 2. The only possible failures are (a,b,n)=(3,2,8) and (5,3,13), since increasing n increases L by one. Thus one-singleton contents align outside these two triples.

## 4. Swapped marks and no singleton

Let active letters be those with count >=b. If only one is active, visibility gives a loop. If two are active, fix the third count c<=b-1, necessarily >=2. All distinct-mark transfer edges are safe: the only failure would have marked counts exactly a,b, giving n=a+b+c<=a+2b-1<N. The two-active residue-chain argument of A91 applies with T=n-c>=a+b+(b-1)+lambda: chains on x in [b,T-b] joined by steps d have loop intervals covering every residue. All such contents align.

For three active letters write M_i=beta_i+d z_i with b<=beta_i<=a-1, z_i>=0, Z=sum z_i. Fix beta and Z. The full transfer graph consists of every composition of Z into three nonnegative parts, with edges moving one unit from a positive coordinate to another. The only unsafe transfers are z_i=1 to z_j=0 with beta_i=beta_j=b (both marked letters then occupy exactly one slot). Z>=1, since Z=0 forbids the a mark.

Call a coordinate a buffer if beta_i>b. If a buffer exists, all transfers incident to it are safe, so the safe graph is connected by routing transfers through it. With no buffers and Z>=2, a missing transfer i to j can instead route through the third coordinate h: z_h=Z-1>=1, so i to h then h to j are both safe. No buffers and Z=1 gives n=a+2b<N, impossible.

For Z>=2 and at least one buffer, fix a composition of Z-1 with a positive part at one nonbuffer if there are two nonbuffers (otherwise choose any). Adding the last unit successively to each coordinate gives a safe triangle: each edge either involves a buffer or has a positive background part at one endpoint. For Z=1 with >=2 buffers the three placements themselves form a safe triangle. Exactly one buffer and Z=1 would give n=a+2b+e for 1<=e<=d-1; n>=3a-2 implies e>=2d-2, impossible for d>=2, and d=1 has no buffer.

With no buffers and Z>=3, take a composition of Z-1 with positive parts at two coordinates. Adding the last unit to each coordinate gives a safe triangle. The remaining no-buffer Z=2 case has n=3b+2d. The inequalities defining N give d<=2 and d>=b-2+lambda>=b-1. If d>=b, a concentrated composition (2,0,0) gives first count b+2d>=a+b, hence a loop. Otherwise (d,b)=(1,2) or (2,3), exactly the two exceptions. This finishes nonspecial alignment outside them.

## 5. Exact finite exceptions

Return to the original two weighted presentations, without rearranging unit sets or assuming their orders. For n=8,a=3,b=2 or n=13,a=5,b=3 there are exactly seven paired-weight contingency types up to simultaneous slot permutation: matching between the two marked sets has size 2 (identity or swap), size 1 (four possible weight pairs), or size 0 (one type). All remaining pairs are forced ones.

Use the literal bipartite graph: left vertex a nonspecial content of F, right vertex one of G; each independent-slot labeling produces an edge if both endpoints have full support and are nonspecial. This does not require the stronger unweighted safety condition, since the original card identity suffices. Enumerate sorted positive nonspecial triples of sum n (4 for n=8,13 for n=13); letter permutations transfer these cases to all labelled contents. For each of the 7 pairings and each sorted profile, the certificate gives an explicit path from its left copy to its right copy (119 paths, 259 literal steps). Each edge is encoded as a base-three assignment word, least-significant trit for the first paired slot.

[MixedTernary69.lean](../sims/MixedTernary69.lean) checks every path by kernel reduction (decide, not native_decide), proves checker soundness for an arbitrary equivalence relation, and proves completeness of the profile lists by bounded arithmetic case splits and omega. In application the equivalence relation is equality of card-induced values. The pairing classification is the elementary combinatorial argument above. Hence all nonspecial contents align in the two finite exceptions.

## 6. One global singleton orientation

If |U intersect W|>=2, fix two common ordinary slots and place the two singleton letters there, the heavy letter everywhere else. This realizes every special content and either singleton order. The two slots have either the same or opposite relative order in the two inherited ordinary orders, fixed once for all profiles. Thus F and G agree on every special ordered profile either directly or after reversing its order. Nonspecial equality then proves the assertion.

If |U intersect W|<2, then m<=3. At threshold m>=2(b-1)+lambda forces m=3,b=2,lambda=1,d=1, hence (a,b,n)=(3,2,8), and the marked sets are disjoint. The unique paired-weight type is [(3,1),(2,1),(1,3),(1,2),(1,1)]. Fix rare letters x,y and heavy z. Each side's special profile (1,1,6) has x,y in two ordinary slots whose opposite weights are distinct members of {1,2,3}; the opposite content in (x,y,z) order is (u,v,8-u-v), u,v distinct in {1,2,3}. The Lean certificate gives twelve paths from a common left anchor (1,2,5) to all six such profiles on both sides (24 literal steps). They all have the same value; every special ordering on both sides equals it. In this last case F=G directly. This proves the upper theorem.

## 7. Sharp lower bound

Below V take the decreasing-weight packing obstruction of length V-1: for i attaining V put P_i-1 copies on one letter and b_i-1 on each other letter, where (b_1,b_2)=(a,b) and P_i is the prefix sum. The first i marks must all be assigned to the large letter, one short. Remove copies to obtain any smaller admissible n; invisibility persists. Its content indicator and zero have equal decks but are not equivalent.

For V<=n<N fix third count b-1 and let the other two active counts sum to T=n-(b-1), m'=T-a-b. The transposed-mark graph on x in [b,a+m'] consists of residue chains with edges of step d; loop intervals [b,m'] and [a+b,a+m'] have common length L=m'-b+1<lambda and starts differing by b mod d. They do not cover the residue cycle, while the active interval contains a representative of every residue. A chain missing both loop intervals is a nonempty isolated bipartite path. Give F and G complementary Boolean values on its color classes, zero elsewhere. Every assignment with an endpoint on that chain crosses to the other color class, and all others have value zero. Thus their cards, hence decks, agree, but the distinct symmetric functions cannot be equivalent. This restates A91's sharp symmetric lower examples.

## Reproduction and limits

Local Lean 4.36.0-rc2 accepted all eleven printed declarations, with only propext, Quot.sound and Classical.choice. Finite path checks, soundness and sorted-profile arithmetic coverage are kernel checked, not the entire analytic theorem. [Generator](../sims/check_mixed_ternary_agent69.py) independently regenerates the data by BFS. Exploratory enumeration of all seven content pairings for a<=24 at threshold motivated the reduction but is not used in the proof. A91's theorem was symmetric, A29's uniform theorem excludes this shape, and A66's eventual strong theorem does not give the sharp weak threshold here. Independent nonauthor review and source/priority checks remain pending. No additional original-question count.
