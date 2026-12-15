# Upper-interval connectivity: exact support/port criterion and sharp floor three

Agent56, 15 December 2026. Author-level mathematical companion result, pending independent review and external priority. It addresses the hybrid subproblem from the original U5-free directed token-sliding question, but does not settle the unrestricted fixed-rank or prime-kernel problem.

## 1. Definitions

For a nonempty tournament T, write G_l(T) for the graph on transitive sets of size at least l, with directed single-token slides and bidirectional single-token addition/deletion. Assume 0<=l<=alpha(T). By the preceding [spectra theorem](substitution-port-spectra-agent56.md), for l<alpha(T) its strongness is equivalent to that of the two-level hybrid on l,l+1. Write B_l^+(T) for ranks m>=l admitting a state unable to reach any size greater than m in G_l(T), and reverse the tournament for B_l^-.

Let P=Q[T_1,...,T_q], q>=2, all children nonempty, A_i=alpha(T_i). For any integer cap vector 0<=b_i<=A_i, define H_b to be the directed count graph on vectors 0<=c_i<=b_i, sum c_i>=l, and transitive occupied support in Q. Its edges are single-coordinate additions/deletions and transfers along quotient arcs, when both endpoints are feasible. Let H=H_A.

For a nonempty SCC C of H_b, call b normalized when b_i=max_{c in C} c_i. Write a_i=min_{c in C} c_i. A count escape is an H-edge from C to outside C; if C is a sink SCC of H_b, such an edge must increase one coordinate i from b_i to b_i+1. Let E(C) be the set of these coordinates.

## 2. Exact support compression of the upper-interval count graph

For given b,l, build a directed graph K_b on the transitive subsets M of Q with every b_i>0 for i in M and sum_{i in M} b_i>=l. Include empty when l=0. Its edges are:

* bidirectional edges between nested supports differing by one vertex;
* M -> M-i+j for i in M, j outside M, i->j, both supports valid, and 1+sum_{h in M-i} b_h>=l.

Then the SCCs and sink SCCs of H_b correspond exactly to those of K_b via support projection. For each support, every count vector can move to and from the saturated vector b restricted to M by inclusion; hence its full fiber is strong. A slide changing support by one insertion or deletion is covered by the first type. A slide exchanging two support vertices must remove the last token of i and insert the first of j; the precise feasibility condition on common occupied counts is the second type, which is realized by their saturated counts. All other count edges preserve support. Conversely the first type is realized by adding to a saturated smaller support, then deleting for the reverse; the second is realized by the stated swap. This proves the compression.

For a component of supports U, the coordinate maxima are b_i if i occurs in U, zero otherwise. The coordinate minima are zero if any support omits i; otherwise

a_i = min_{M in U} max(1, l - sum_{h in M-i} b_h).

Indeed saturating all other occupied coordinates attains the stated minimum. Normalization thus means exactly that every positive cap occurs in U. The maximum total count is max_{M in U} sum_{i in M} b_i.

For a normalized sink profile, E(C) can be read directly:
- Every i with 0<b_i<A_i is an escape, by adding one token at a saturated support containing i.
- An absent i (b_i=0) is an escape iff for some M in U, M+i is transitive, or there is j in M with j->i, M-j+i transitive and 1+sum_{h in M-j} b_h>=l. These are precisely a feasible addition or a last-token swap; retaining a donor requires the addition support to be transitive.
- There are no other escapes.

This is a count-graph construction, not a literal-state enumeration. A support graph has at most 2^q vertices; enumerating all cap vectors costs prod_i(A_i+1) times poly(q) 2^q, rather than enumerating all count vectors inside every profile.

## 3. Exact reduction of local port blockage to interval spectra

Extend the chain-lifting argument of A15/A56's fixed-size fiber theorem to count additions and deletions. If a local restriction is contained in a transitive b_i-set, keep it on a nested chain of that set at the count prescribed by any walk in H_b. All moves are legal because the support stays transitive and cross-module orientations are uniform. A literal SCC D has a simultaneous anchor (all local restrictions contained in sets of the respective maximum sizes b_i attained in D): start with any state in D, choose a closed literal walk visiting the maximum of an untreated coordinate, replace already treated coordinates by their chains along the count walk, and repeat. The modified closed walks remain in D. From the anchor, all closed count walks in its SCC of H_b lift and return to it. Consequently the projection of D is exactly that count SCC; if D is a literal sink, its projection is a sink SCC of H_b. This also applies without assuming H strong.

Fix a normalized count sink profile C and an escape i. A maximum-size local restriction M_i of size b_i is blocked if no walk in its one-module fiber over C reaches an extendible b_i-set at an escape count. The following eliminates the fiber search:

**An escape i is blocked by some local anchor iff b_i belongs to B^+_{a_i}(T_i).**

Projection of a fiber walk gives a local path with ranks in [a_i,b_i]. If it reaches an extendible b_i-set, the local state can reach size b_i+1 in G_{a_i}(T_i). For the converse, first suppose a_i>0. Choose a count in C with i-count a_i. Increasing only i-count through every rank up to b_i stays feasible, since i was already occupied. Each inclusion edge is reversible, so the entire column lies in C. Bring the starting b_i-set to the top of this column by its chain. Any local path to first reach b_i+1 has a prefix staying in [a_i,b_i] and ending at an extendible b_i-set. Lift that prefix within the column, then carry the new b_i-set by its chain to any escape count. This gives the required enabled port. If a_i=0, move along the starting chain to an empty restriction, then along a chain of a chosen (b_i+1)-set to an escape count. This always enables the port, and B^+_0={A_i} does not contain b_i<A_i. Thus the equivalence holds also for absent coordinates and b_i=0.

The same column argument aligns any two maximum local b_i-sets at a count SCC if those two sets communicate in the local graph restricted to ranks [a_i,b_i]. Transport to the column by a chain, perform the path, transport back on the new chain. If a_i=0, both align through empty without a column. This assertion concerns maximum-set anchors; it does not claim that arbitrary unanchorable literal states can be lifted by chains.

## 4. General strong-connectivity theorem

**Theorem.** For any nontrivial tournament substitution, G_l(P) is strong iff all three conditions hold:

1. H is strong (equivalently, K_A is strong).
2. For every coordinate occurring in H, let a_i=min_H c_i. Then G_{a_i}(T_i) is strong.
3. In neither orientation is there a normalized sink profile C of H_b with a nonempty escape set E(C) such that b_i belongs to B^+_{a_i}(T_i) for every escape i, where a_i=min_C c_i and reversal reverses all tournament arcs.

For condition 2, the maximum attained in an occurring coordinate is A_i, because all inclusion additions up to that capacity stay feasible. Projection of the literal graph onto G_{a_i}(T_i) is surjective: every rank in [a_i,A_i] is realized by counts, and any local state at that rank completes independently to a literal state. A projected edge is a valid local edge or identity. Necessity of conditions 1 and 2 follows.

If condition 3 fails forward, choose blocked anchor sets for every escape, arbitrary maximum b_i-sets otherwise, and transport them by chains to any common count in C. A first literal exit from C would give a path to an enabled local port in the corresponding fiber, which is excluded by the chosen witness and Section 3. Hence the state cannot leave C; since an escape exists in H, C is proper. This prevents strongness. Reversal gives source obstruction.

Conversely, assuming condition 1, any literal sink with proper count projection must have a normalized count sink profile with some escape. By the simultaneous-anchor argument, any local fiber walk from a maximum local restriction at this sink lifts while all other restrictions stay on their chains. If an enabled port were reached, the corresponding global addition or slide would leave the sink, impossible. Hence each escape is blocked by its local anchor, yielding condition 3's forbidden profile. Thus every literal sink has full count projection. Apply the same argument to sources. Each full-projection literal SCC contains a simultaneous H-anchor. Every H-anchor can move to any common count using chains; at that count, align each coordinate separately by the column argument of Section 3 and condition 2, keeping all other coordinates on their chains and returning the count to its starting point. The newly aligned coordinate is still anchored, so it can be held next. Therefore all H-anchors lie in one SCC. Every literal sink and source intersects that core, and every vertex is reachable from a source and reaches a sink. Hence the entire literal graph is strong.

This is an exact arbitrary-capacity upper-interval criterion using only local interval strongness and the bad-rank spectra, no one-module literal fiber search. It is not yet a full bottom-up polynomial algorithm because a general cyclic/prime recurrence for the *entire* local interval bad-rank table remains unknown.

## 5. Exact minimum bad rank, and limitation of sink-only enumeration

For any feasible l, without requiring H strong, the minimum of B_l^+(P) equals

min over normalized sink profiles C in H_b with all escapes blocked of max_{c in C} sum c_i.

The condition on escapes is vacuous for a profile with no escapes, and is exactly the local test in Section 3 otherwise.

For any such profile choose blocked anchors and arbitrary other anchors at a count of largest total. They cannot leave C, so this largest total is a bad rank. Conversely start with a witness at the smallest bad rank m. Its reachable region has sizes at most m. Choose a reachable literal sink SCC D and let its largest size be m'<=m. A state of that size in D witnesses m' bad, so minimality forces m'=m. The simultaneous-anchor projection argument gives the required normalized count sink profile and blocked escapes. This proves the minimum formula. In particular it decides universal forward reachability of a maximum, by testing whether this minimum equals alpha(P).

Do not replace the entire bad spectrum by the set of these profile maxima. Counterexample with singleton children: tournament out-neighbor masks (2,24,3,21,5), order five, l=3. Literal interval SCC maxima in topological order are 3,4,3, with condensation a directed chain. The bad-rank set is {3,4}, but the only sink maximum is 3. Thus the minimum formula is exact and the all-ranks analogue is false. This matters when trying to recurse the general port test.

## 6. Sharp universal upper-interval count threshold: floor three

First, for every tournament with alpha>=l, G_l is strong when l<=2. At l=0 the empty set is a common reversible hub. At l=1 every pair is transitive, so all singletons communicate through pairs. At l=2 and alpha>=3, all extendible pairs communicate through transitive triples: the undirected graph of transitive triples with two-vertex overlap is connected (A56 floor-two lemma / A18 independent proof), and any two pairs in one triple communicate via bidirectional inclusion. A nonextendible pair u->v has every outsider x in v->x->u; there are at least two outsiders if alpha>=3. Slide v to x and extend the new pair by another outsider (both beat u). Thus every pair reaches the extendible core; reverse orientations for incoming reachability. If alpha=2, the tournament has at most three vertices (any tournament on four vertices has a transitive triple), and its pairs form one state or the directed triangle. All larger states attach bidirectionally to pairs.

**Corollary.** For every nontrivial substitution and every feasible floor 0<=l<=3, G_l(P) is strong exactly when its count graph H is strong.

Assume H strong. Every count SCC in any H_b has a count of total exactly l, obtained by reversible deletions. Thus a_i<=l. For full H, no occurring coordinate has minimum >=3: only l=3 is relevant, and such a count would have all three tokens in i. Add one token in another nonempty child (a two-vertex support is transitive), then delete one in i; this reaches count i=2. Hence condition 2 holds by the previous paragraph. In a forbidden all-blocked profile every escape has a_i>=3, since b_i<A_i and the smaller-floor local intervals are strong. Thus l=3 and a floor count is pure i of size three. If another child j has cap zero, adding one there gives an unblocked escape. Otherwise add one there and delete one in i within the profile, contradicting a_i>=3. No all-blocked profile exists in either orientation, proving the corollary.

**Sharpness for every l>=4, even with condition 2 satisfied.** Let Q be C3 with arcs 0->1->2->0. Child 0 is itself C3[1,l-2,2] with transitive blocks; its capacity is l, and the set of its singleton and middle block is a frozen nonextendible set of size l-1. Child 1 is transitive of size l-2, child 2 a singleton. The total host order is 2l and its capacity is 2l-2. At floor l, the support {0} is feasible, and every feasible support contains 0 because the other two capacities sum to l-1. The count graph is strong by reversible inclusions through {0}; the minimum local count in child 0 is 2, in the others zero. All local graphs in condition 2 are strong. Nevertheless the state consisting of the frozen (l-1)-set in child 0 plus the singleton child 2 has no outgoing move in G_l: deletion violates the floor, no addition in 0 is possible, adding in 1 creates a quotient triangle, child 2 is full; slide 2->0 needs an extension, slide 0->1 retains 0 and creates a triangle, and 2->1 is not an arc. Internal slides are frozen. Other feasible states exist (e.g. maximum in child 0), so strongness fails.

All these witnesses are strongly connected U5-free hosts: the two C3 substitutions use only transitive blocks, and the prime U5 cannot straddle a nontrivial homogeneous module. This is a sharp floor threshold for the variable-size graph, distinct from the fixed-rank threshold of Agent18.

## 7. Exact regression and status

[upper_interval56.py](../sims/upper_interval56.py) imports the separate literal oracle from port_spectra56.py. It builds the support graph and checks it against independently enumerated count vectors for caps and floors; computes the strongness criterion and the minimum bad-rank formula in both orientations; and checks the floor-three corollary and explicit family. Seed 56020261216, --cases 100: PASS 100 substitutions, 720 interval levels, 24751 literal transitive states, 4213 cap/support profiles, 35194 count states; all minimum bad-rank comparisons pass; explicit l=4,5,6,7 witnesses have orders 8,10,12,14 and capacities 6,8,10,12. These finite checks supplement the proof. The nonminimum sink-only counterexample is separately exhaustively checked. No original-solution count change.