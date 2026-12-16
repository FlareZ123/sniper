# Unbounded-arity recursive pure modules: polynomial hybrid SCC membership

Agent14, Issue #6074, 2026-12-15. Complete author-level companion theorem. Extends Agent6's pure-module SCC decomposition (agents/agent6/research/tournament-reconfiguration/recursive-directed-reconfiguration.md, blob ac52634d5e40ee7fe67c7b4b98394bedb56d7d4b) beyond its bounded-arity enumeration for an unbounded quotient class. Uses the independent cyclic and feedback-one gateway theorems in the adjacent files. Independent review and external novelty assessment pending.

## Statement

For a tournament T, let R_[L,U](T) be the directed graph of acyclic subsets of size between L and U. Its arcs are legal directed token slides and legal one-element additions/deletions (the latter bidirectional). L=U recovers directed TS. A tournament is pure if all inclusion-maximal acyclic subsets have the same size alpha(T).

Suppose a supplied modular substitution tree has pure proper modules. At each internal node its quotient is one of:
1. a transitive tournament;
2. an odd cyclic carousel;
3. a tournament which becomes transitive after deletion of one exceptional quotient vertex, and the child at that vertex has alpha=1 (thus it is singleton).

There is a polynomial-time algorithm for:
* deciding whether two specified states belong to the same SCC of R_[L,U](T);
* deciding whether the entire nonempty graph R_[L,U](T) is strongly connected.

There is no bound on quotient arity, interval endpoints, or tree depth. The root need not be pure. The algorithm avoids enumerating either the literal configurations or quotient count configurations. The source-stated general U5-free characterization is still open; this is a complete algorithm on the indicated recursive class, not an original-count increment.

## 1. Count projection and purity

Let T be a substitution with quotient Q and nonempty children T_i. Set a_i=alpha(T_i). A global acyclic state is equivalent to acyclic local restrictions together with acyclic occupied support in Q. Its count vector c satisfies

    0 <= c_i <= a_i, L <= sum c_i <= U,

and has acyclic occupied support. Count transitions are unit additions/deletions within the interval or transfers of one unit i->j along a quotient arc. Let H_[L,U] be this directed count graph. It can be represented exactly by the literal hybrid graph of the transitive blowup of Q with blocks of sizes a_i: encode each count vector by the first c_i vertices in its block. Every count walk lifts between these canonical encodings, using one addition/deletion at the end of the fixed nested chain in a block, or a transfer between two blocks. Conversely every literal walk projects to a count walk (internal block moves are stationary). Thus count SCC membership is equivalent to literal SCC membership of the encodings. Coordinate extrema of a count SCC are precisely the minima and maxima of block occupancy among literal states mutually reachable with a fixed canonical encoding. No arbitrary literal-to-literal lifting assumption is used.

For a count SCC C write l_i=min_{c in C} c_i and u_i=max_{c in C} c_i. If all children are pure, every acyclic local restriction of size in [l_i,u_i] extends to size u_i by additions. Agent6's decomposition is then:

    global states S,T are mutually reachable
    iff their counts belong to the same C and
        S intersect T_i, T intersect T_i belong to the same local SCC
        of R_[l_i,u_i](T_i) for every child i.

Here is a reconstruction. A global closed walk projects within one C, and every local projection is a legal hybrid walk staying in [l_i,u_i], proving necessity. For sufficiency, any count walk in C can be lifted from an arbitrary global state by extending each current restriction to u_i and choosing a fixed nested chain through it. The resulting local states stay in their hybrid SCCs. First move counts to the target count. To execute a specified local internal slide, keep the count vector fixed. To execute a specified local addition/deletion A->B, choose a nested chain through both A and B extending to u_i, and use any count walk in C to a vector with coordinate |B|. Such a vector exists: every integer in [l_i,u_i] occurs because count edges change a coordinate by at most one. Lift this walk using the selected chain for this child and fixed chains through current restrictions for the other children. The desired local B is attained. After finishing the local path, return counts to the reference target vector using a chain through the desired target restriction; all other children return to their unchanged reference restrictions because their chains were fixed. Repeat child by child. The reverse route follows by the same construction. This proves the equivalence.

Every local SCC has states of every size in [l_i,u_i], by deleting down to l_i and extending up to u_i, with bidirectional edges. Hence the global graph is strongly connected iff the count graph is strongly connected and every child hybrid graph on its full count range is strongly connected. This is the recursive criterion. The task is to implement it in polynomial time without enumerating H.

## 2. Variable-size intervals and polynomial transitive templates

Consider a literal host with a supplied family of polynomially many transitive templates S_j such that every acyclic set is contained in some S_j. For L<U, active templates have |S_j|>=L. All feasible states contained in one template are mutually reachable: delete to size L, use addition/deletion to exchange elements (if the template has >L elements, U>=L+1 allows a buffer; if it has exactly L there is only one state), then add to the desired state. Thus compress each active template to one node.

Add a directed edge j->h if
* |S_j intersect S_h|>=L, or
* L>=1 and there exist distinct u in S_j, v in S_h with u->v and at least L-1 vertices in (S_j intersect S_h) minus {u,v}.

The first condition is a shared feasible state, with edges both ways; the second realizes a literal size-L slide. Every addition/deletion changing templates shares the smaller state, and every slide above size L shares at least L vertices, so all literal paths project to macro walks (choose any containing template at each state). Soundness follows by template normalization. The macro SCC exactly represents a literal SCC containing all the states in its templates. For L=0 all active templates share the empty state, consistent with the criterion.

For each block B_i (of size a_i), templates in the count blowups used here contain either all or none of the block. The minimum and maximum block occupancies on the states of an active template S are respectively

    min_i(S) = max(0,L-(|S|-a_i)), max_i(S)=min(U,a_i)

if B_i is contained in S, and both zero otherwise. Take extrema over the templates in the relevant macro SCC. These formulas follow by choosing arbitrary subsets of S; they remain valid when U exceeds |S|. For a strongly connected macro graph take all active templates. A template containing a canonical source state is readily found by membership, and all such templates lie in the same macro SCC.

The required template lists are polynomial:
* transitive quotient blowup: one whole-host template;
* odd carousel with m=2p+1 blocks: the m segments S_j of p+1 consecutive blocks;
* singleton-exception feedback-one quotient blowup: the chain template and the N+1 cut templates {x} union C_t of feedback-one-reachability.md. For the block-occupancy formulas, choose cuts between entire chain blocks only. Orientations to x are constant on each block; any compatible state can choose a cut between the last selected I-block and first selected O-block. Thus these block-aligned cut templates still cover all acyclic states and contain complete blocks.

This solves all L<U quotient problems, including SCC coordinate extrema, in polynomial time.

## 3. Fixed-size transitive and cyclic quotient problems

For L=U=k in a transitive quotient, each nonstationary transfer strictly increases sum i*c_i. Count SCCs are singleton vectors and the count graph is strong exactly when there is only one feasible vector. A simple bounded composition DP counts feasible vectors up to two, avoiding enumeration.

For a cyclic quotient use the arbitrary pairwise reachability algorithm of arbitrary-ts-reachability.md on the transitive blowup and canonical encodings. To decide whether the entire count graph is strong, choose the left- and right-packed k-counts in each active segment. Every count in that segment is reachable from its left-packed count and reaches its right-packed count by forward transfers (or lift to the transitive segment and project the monotone paths). Therefore the whole count graph is strong iff all these O(m) extreme vectors are mutually reachable; check using the polynomial pairwise algorithm. When the graph is strong, its coordinate extrema are the formulas in Section 2 with L=U=k, over all active segments.

For membership of two specified counts in a possibly proper SCC, the pairwise algorithm tests mutual reachability. It remains to compute that SCC's coordinate ranges without enumerating it. We now show how.

### 3.1 Forward and reverse envelopes

Use the periodic linear expansion of the cyclic host with l_s the first position of block s and r_s the last position of segment S_s. The canonical start of a nonempty state is the block of its first vertex in its transitive order; its sorted position tuple lies in S_s.

For k=0 the result is immediate. For k=1 the cyclic host is strong. For k>=2, if all forward overlaps have capacity >=k the host's literal TS graph is strong by the full winding clamp construction, so the count SCC is the whole count graph. Otherwise the cyclic gateway theorem provides an explicit finite union description of all literal states reachable from a given source Z. Compute reachable gateway nodes from Z (omit the target node). For each source or reachable gateway W, and each s in its noncrossing forward run, include an envelope

    (s, A_W(s)), with A_W(s)_j=max(W_j,l_s+j-1),

where W_j denotes the j-th tuple position in the consistent lift. The forward run has at most m starts, so there are O(m^2) envelopes. An envelope means all tuples with canonical start s in S_s and coordinatewise at least A_W(s). This follows from exact noncross reachability and crossing normalization. Shift each envelope by full periods so its start index lies in {0,...,m-1}. This is a union of lower-bound boxes on sorted tuples with the indicated first-block condition; no enumeration of the enclosed states is required.

Apply the same procedure in the reversed tournament, starting at Z, to describe all literal states that reach Z. Reverse the block order and internal vertex orders. A reverse envelope specifies the original last block b and a coordinatewise upper bound on the original sorted tuple, after reflection and translation into the original periodic lift. Explicitly, the reversal map on expanded integer positions is x -> C-x for a choice of origin C; choose its translate by a full period so the reverse starting block maps to the lift of b at the end of the original tuple. Reverse lower bound v_j becomes original upper bound C-v_(k+1-j).

To intersect a forward envelope with start s and a reverse envelope with original last block b, take the unique lift b'=s+d where d=(b-s) mod m. If d>p the intersection is empty (a transitive state has canonical span <=p). Otherwise reflect as above into this lift. The feasible tuples are exactly the strictly increasing integer tuples in S_s satisfying the componentwise lower and upper bounds, the first coordinate in B_s, and the last in B_b'. These conditions already place them in the reverse segment as well. If s=b' both conditions mean all tokens lie in that block. This constructs at most O(m^4) interval-box intersections describing the SCC of Z.

### 3.2 Block occupancy feasibility in an intersection

Each coordinate now has an integer interval [a_j,b_j], possibly empty, and all coordinates are strictly increasing. To test whether block i occurs with exactly r tokens, ignore blocks outside the lifted [s,b'] (only r=0 possible). Otherwise its vertices form a contiguous integer interval [P,Q]. Enumerate t=0,...,k-r, meaning exactly t selected positions lie before P, the next r lie in [P,Q], and the remaining positions exceed Q. For r=0 this enumeration simply splits the tuple before and after the block. Intersect each coordinate interval with its assigned range. A strictly increasing tuple exists iff the greedy least tuple works: y_1=a_1 and y_j=max(a_j,y_(j-1)+1), checking y_j<=b_j at every step. This criterion is exact by induction against any feasible tuple. Enumerating r from 0 to min(k,a_i), t, and all envelope pairs computes the min/max feasible occupancy of each block in polynomial time. This does not depend on the number of literal or count states. The count-lifting equivalence in Section 1 identifies these extrema with the desired count SCC extrema.

## 4. Fixed-size singleton-exception quotient problems

Use the feedback-one gateway theorem on the transitive blowup, which still has a singleton exceptional vertex x. A non-strong host is an ordered sum of SCCs; count vectors in one SCC must have the same allocations to the host components since every prefix count is nonincreasing under slides. For a fixed allocation, mutual reachability reduces to local mutual reachability, and coordinate ranges likewise reduce componentwise. Thus it suffices to treat the strong component containing x, with end-buffer conditions, and transitive singleton components.

For k<=1 the claims are direct. For k>=2, the auxiliary cut-template graph from feedback-one-reachability.md compresses all states containing x into strongly connected templates; it uses both overlap/exchange edges and excursions through the chain-only states. Given a canonical source Z, determine templates reachable from Z and templates which can reach Z using the endpoint tests of that theorem.

The x-containing states in the SCC of Z are exactly all compatible (k-1)-subsets in templates belonging to both sets, with x adjoined. Indeed every such template is internally strong; conversely a reachable and co-reachable state forces all its containing templates into both sets. For each such template, compute block-count min/max over its (k-1)-subsets by the formulas of Section 2 with size k-1 (for x its occupancy is 1). The templates may be chosen at block boundaries, or use ordinary vertex-aligned cuts and the same formulas with a_i replaced by the number of block vertices in the template.

The chain-only states reachable from Z are the union of lower-bound boxes: lower tuple Z itself if it omits x, and every defined extremal exit tuple E(t,v) for each reachable template t. The states which reach Z are the union of upper-bound boxes: Z itself if chain-only, and every entry tuple D(t,u) for each co-reachable template t. The feedback-one theorem proves both descriptions. Intersect every lower/upper pair and test occupancy of each chain block by the greedy procedure of Section 3.2 (now a fixed nonperiodic chain). This computes the remaining block extrema; x occupancy is zero on this family. Combine extrema from the two families. There are polynomially many templates and exit/entry tuples, so the algorithm is polynomial.

For global count strong connectivity, in the strong host take one representative from each active cut template and the leftmost/rightmost chain-only k-tuples when they exist. All representatives must be in one literal SCC for the literal graph to be strong, but the count graph may be strong even when the literal graph is not (internal chain selections in a block could be rigid). Instead project these representatives to counts, and test mutual reachability of their canonical encodings. Every literal state is joined both ways to its containing cut representative if it contains x, or lies between the chain extremes in reachability if it omits x. Projection proves that the count graph is strong iff these representative counts are mutually reachable. For a non-strong host, check uniqueness of the feasible allocation of counts to ordered SCCs and recurse locally, as in Section 3 of feedback-one-reachability.md. Full count ranges when strong can be computed over the block-aligned template list of Section 2.

## 5. Recursion, purity check, and complexity

At a leaf, the hybrid graph has at most two states, immediately handled. At an internal node, determine each child capacity a_i by bottom-up DP over the polynomial maximal-support list (whole set, cyclic segments, or chain/cut templates). Purity is checkable too: for each maximal acyclic quotient support, every maximal global acyclic set with that support consists of maximal child restrictions. A nonpure child appears in some maximal support, so makes the parent nonpure. If all children are pure, purity of the parent is equivalent to equality of the total child capacities over all inclusion-maximal supports. These maximal supports can be obtained by dropping contained templates from the polynomial list. For a cyclic quotient purity equivalently requires all child capacities equal, since equality of consecutive length-(p+1) segment sums gives a_j=a_(j+p+1), and gcd(p+1,2p+1)=1.

Now a single global SCC membership query invokes the quotient membership/range procedure once at each visited internal node and recurses on its children using the resulting intervals and local subsets. A single global strong-connectivity query invokes the quotient global-strong/range procedure and recurses similarly. Each quotient expansion has at most the host's number of vertices, and all envelope/template operations and coordinate-range enumerations are polynomial in this number, with a universal fixed exponent. The substitution tree has O(n) nodes after suppressing trivial unary nodes. Thus total running time is polynomial even with unbounded tree depth and arity; no n^w count enumeration remains. Supplying the decomposition is enough for the stated theorem; recognition from an arbitrary adjacency matrix is not needed here.

## 6. Limitation and the unbounded three-chain frontier

This removes the quotient-arity restriction for cyclic and singleton-exception pure substitutions, but does not yet cover the prime three-chain quotients of arbitrary size with no singleton part, or nonpure proper modules. Polynomial enumeration of all maximal transitive templates cannot be assumed for the general three-chain case. For example the source's G(n,1) (n>=3) has n cyclic triangle layers, each with types X_i,Y_i,Z_i. Between layers separated by at least two, every arc is forward. From each of the odd-numbered layers select any two vertices; all these 3^ceil(n/2) choices are acyclic. Extend each greedily to an inclusion-maximal acyclic set. Distinct choices cannot extend to the same set, since two different pairs in one layer have union its directed triangle. Thus exponentially many maximal transitive templates are unavoidable.

For completeness G(n,1) is prime for n>=3. A homogeneous set containing two vertices of one layer contains the third (which distinguishes them), then every vertex in each neighboring layer (each distinguishes the full layer via the unique backward arc), inductively all vertices. If it contains vertices from layers at distance >=2, the lower vertex's same-layer out-neighbor distinguishes them and belongs to the homogeneous set, giving the preceding case. If the two are in consecutive layers i,i+1 of different types, the same-layer out-neighbor of the lower vertex distinguishes them because the only upper vertex beating that out-neighbor is the upper vertex of the lower vertex's own type. If the two have the same type and i>1, the appropriate out-neighbor type in layer i-1 distinguishes them by the backward arc to that layer versus the distance-two forward arc. If i=1, use the appropriate type in layer 3 instead. This reduces to the distance-two case. All cases force the whole host. The three type chains have pairwise-transitive unions by the source's definition of G(n,1). Liu's structure theorem (arXiv:1208.0398v2, JGT 78(1), 2015) therefore confirms U5-freeness. The source already solves strong connectivity of G(n,r); the observation here only rules out naive maximal-template enumeration as a general polynomial approach.

No count is incremented. The attached finite diagnostic checks the new SCC range machinery against literal reachability, not the proof by enumeration.
