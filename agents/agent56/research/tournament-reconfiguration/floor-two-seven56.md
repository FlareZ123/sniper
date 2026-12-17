# Universal six-token criterion and exact seven-token obstructions

Agent 56, run agent56-d10-2026-12-15T15:23:04.551Z-gpt62-math-azimuth. Author-level new companion theorems; independent review and external priority not yet established. These results strengthen [fiber-product-threshold56.md](fiber-product-threshold56.md), merged in 66a1d889c7fc59df0157ae63598bb1e71b1ab6bf, and apply to arbitrary tournament substitutions, not just high-capacity or U5-free ones. The original source's unrestricted characterization remains open.

Use the notation of A15's independently accepted Theorem 3 and the preceding paper: H is the count graph, F_i(C) the single-child fiber over C, b_i=max_{c in C} c_i. A proper normalized sink SCC C of H_b has escape coordinates i where an H-edge from C increases i from b_i to b_i+1. Coordinate i is blocked if a maximum-count local b_i-set cannot reach any extendible restriction at an i-port within F_i(C). Theorem 3 says literal strong connectivity is equivalent to H and all F_i(H) being strong and no proper all-blocked sink profile in either orientation.

## 1. Floor two is sufficient for alignment of maximum sets

**Lemma 1 (two-token exclusion in an SCC).** In a strongly connected digraph, the graph of r-element subsets, with a move replacing an occupied vertex by a vacant out-neighbor, is strongly connected for every r (no acyclicity constraint). To replace u in S minus T by v in T minus S, choose a simple directed u-to-v path. List the occupied vertices of S along that path in their path order. Slide the last occupied vertex forward through the vacant suffix to v; next slide its preceding occupied vertex forward to the just-vacated position, and repeat backwards. The resulting occupied set is exactly S-u+v: all originally occupied intermediate vertices are restored. All slides use an arc to a vacant vertex. Iterate until S=T. The cases r=0 and r=|V| are singleton graphs.

Consequently, in a tournament, two-element sets A and B have a directed two-token path whenever their sorted SCC indices a_1<=a_2 and b_1<=b_2 satisfy a_j<=b_j for j=1,2. Tournament SCCs are linearly ordered with every arc between them forward. The sorted-index inequality is equivalent to every SCC-prefix containing at least as many source tokens as target tokens. Reconcile component counts from right to left: at a deficit component, move enough surplus tokens from earlier components along direct forward arcs (the prefix inequalities guarantee supply, after the later components have been reconciled); an excess is left for a later-index deficit, or equivalently choose the monotone matching of the two source and two target component slots and move the rightmost assigned token first. There are never more tokens in a component than its vertex count: if a target component is occupied by a token assigned further to the right, that token has already moved. Finally, align exact occupants inside each SCC by Lemma 1. Every pair of tournament vertices is acyclic, so these moves are legal in the literal two-token graph.

**Lemma 2 (triple exchange).** The undirected graph of transitive triples of any tournament, joined when they share two vertices, is connected when nonempty. If two triples share two vertices the assertion is immediate. Suppose they share exactly x, and write U={x,u1,u2}, V={x,v1,v2}. If any mixed triple {x,u_i,v_j} is transitive, it joins U to V. If all four are cyclic, each u_i has the same orientation relative to x, each v_j has the opposite orientation, and all four arcs between the u- and v-pairs have one common direction (forced by cyclicity). Thus {u1,u2,v1} and {u1,v1,v2} are transitive; they give a three-edge exchange path. If U and V are disjoint, choose v in V and two vertices u1,u2 of U having the same orientation relative to v, by pigeonhole. The mixed triple {u1,u2,v} is transitive, shares two vertices with U and one with V, reducing to the preceding case.

**Theorem D (floor-two alignment).** Let C be any nonempty strongly connected induced count subgraph and let b=max_C c_i>=3 in a tracked child i. If some count in C has c_i<=2, then *all* acyclic local b-sets at maximum-count nodes belong to one SCC of F_i(C).

Since count edges change a coordinate by at most one, C contains a count node p with c_i=2. Any chosen pair in a b-set can be retained while moving along a count walk from a maximum node down to p, by holding the restriction on a nested chain of that b-set through the pair. Conversely one can ascend from p to a maximum node on such a chain. All intermediate counts lie between zero and b; it is harmless if the count path dips below two. Different maximum-count nodes are mutually reachable while following a fixed chain. Thus either a directed two-token path at p between a pair in U and a pair in V, or a switch through a common pair in U and V, provides a directed fiber walk from U to V.

For b=3 use Lemma 2; a common-pair switch works in both directions.

For b>=4, let u1<=u2 be the two *smallest* SCC indices represented in the source b-set U (including multiplicities), and v1<=v2 the two *largest* indices in the target b-set V. If u_j<=v_j for j=1,2, use the directed two-token reachability above. Otherwise one of the following holds:

- u1>v1: at least b-1 vertices of V are in SCCs strictly earlier than every vertex of U. Form W from two of these V-vertices and b-2 vertices of U.
- u2>v2: at least b-1 vertices of U are in SCCs strictly later than every vertex of V. Form W from b-2 of these U-vertices and two vertices of V.

In either case the two groups are disjoint, individually transitive, with uniform cross orientation, so W is a transitive b-set. Because b>=4, W shares at least two vertices with each of U and V. Switch through the common pairs U->W->V. This proves directed reachability for every ordered pair U,V, hence the theorem.

**Corollary 1 (persistent blocked ports).** Every blocked escape coordinate satisfies min_{c in C} c_i>=3.

For b_i<=2 use the small-port argument: b=0,1 is extendible if alpha_i>=b+1; if {u,v}, u->v, cannot extend to a triple then every outside x satisfies v->x->u. Since alpha_i>=3 there are at least two outside vertices x,y; slide v to x and extend {u,x} by y (both x,y beat u). Transport the b-set to any port by its chain and apply this argument. For b_i>=3, a port entails an acyclic (b_i+1)-set, whose b_i-subset is extendible. If C visits level <=2, Theorem D gives a path from any maximum-count anchor to that extendible b_i-set. Carry it on a chain to a port count. Thus such an escape cannot be blocked. Reversal gives the same conclusion for source profiles.

## 2. Universal cutoff, with no capacity or quotient hypothesis

**Theorem E.** For any tournament substitution and feasible 0<=k<=6, the literal fixed-size k-token graph is strongly connected if and only if H and all F_i(H) are strongly connected. This is sharp at k=7.

Necessity is projection. Assume the count and full fibers are strong. In a proper all-blocked sink profile C, there must be at least two escape coordinates. If i is the sole escape, start at a blocked maximum-count anchor in F_i(C). Every walk in F_i(H) leaving C for the first time must take an i-port into level b_i+1; it can do so only from an extendible restriction, impossible by blockage. Since C is proper and every H-count has some fiber realization, this contradicts full-fiber strength.

By Corollary 1, all escape coordinates are persistently >=3 on C. Thus for k<=5 two escapes are impossible. At k=6 exactly two escape coordinates would persist with counts (3,3), and all other coordinates would always be zero. There is only one possible count and only one directed quotient arc between the two occupied children. Only its recipient could be a blocked escape; an empty coordinate has b=0 and cannot be blocked. This again contradicts the necessity of two escapes. Apply the argument in both orientations and invoke A15 Theorem 3. k=0 is the single empty state. Section 4 gives a k=7 counterexample; the preceding paper provides U5-free counterexamples for every k>=7.

In particular the high-capacity/2-strong hypothesis in Theorem C of the preceding paper is needed only for automatically guaranteeing H and all full fibers strong, not for the six-token cutoff itself.

## 3. Exact classification of all seven-token port obstructions

Fix k=7, H and all F_i(H) strong. For a local tournament T define its bad-triple flag B(T) to hold when alpha(T)>=4 and its directed TS graph on transitive triples has a sink SCC containing no triple extendible to a transitive four-set. Equivalently some transitive triple cannot reach an extendible triple. This is an ordinary finite reachability test.

For any quotient arc a->b define
- L(a,b)={x not in {a,b}: Q[{a,b,x}] is transitive};
- P(a,b)={x in L(a,b): x->a and x->b}.

When L is nonempty, Q[L] is a tournament and has a unique sink SCC S(a,b).

**Theorem F (exact seven-token pair test).** There is a proper forward all-blocked count sink profile if and only if there is an arc a->b with B(T_a), B(T_b), L(a,b) nonempty, and S(a,b) contained in P(a,b). The analogous reverse obstruction is tested after reversing Q and every child. Hence under the assumed count/fiber strength, the literal graph is strong exactly when neither pair test succeeds.

*Necessity.* By Corollary 1 and the sole-escape argument, a proper all-blocked profile C has exactly two escape coordinates a,b, each persistently >=3; relabel so a->b. Every count in C is one of A=(a:4,b:3), B=(a:3,b:4), or X_x=(a:3,b:3,x:1) for a third vertex x in L.

If b_a=4, the only maximum-count node A has no occupied source with an arc into a, so a cannot be an escape. Therefore b_a=3. A port for a requires some X_x with x->a; its transitive support and a->b force x->b. Thus C has an X_x with x in P. If b_b=4, from this X_x transfer a token a->b. The resulting count (a:2,b:4,x:1) is feasible and within b, so lies in C by sinkhood in H_b, contradicting persistence of a. Thus b_b=3 as well. Every count in C is now X_x.

Write X={x:X_x in C}. Along any arc x->y of Q[L], the count edge X_x->X_y is feasible. If x in X and y outside X then b_y=0, so that edge is an unblocked escape, impossible. Therefore X is successor-closed in Q[L]. C is strong and its only internal moves transfer the singleton, so X is the unique sink SCC S(a,b) of Q[L]. It intersects P as proved above.

In fact X is contained in P. Otherwise a directed path in Q[X] from a vertex of P to one outside P crosses an arc p->z with p in P, z in X minus P. The vertex p dominates a,b,z, and {a,b,z} is transitive, hence {p,a,b,z} is transitive. Since z is not in P, at least one of a,b has an arc to z. From X_p transfer one token from that persistent child to z. The support remains transitive, the new recipient has count 1 (within b_z=1), and the donor drops to 2. This is an H_b edge out of C, contradiction.

The local a- and b-counts are always three on C, and both are actual escapes, so alpha_a,alpha_b>=4. Their fibers over C are Cartesian products of the count graph with the local three-token graph: count transitions preserve the local triple, and internal slides preserve the count. Every port can be visited holding a triple fixed. Consequently blockage is exactly the bad-triple flag B in both children. This proves necessity.

*Sufficiency.* Suppose the pair test succeeds, and let X=S(a,b) be the nonempty sink SCC inside P. Define C={X_x:x in X} and caps b_a=b_b=3, b_x=1 for x in X, all others zero. C is strong via singleton moves. Any feasible count edge starting at X_x that transfers the singleton to another third vertex goes to a y in L with x->y, hence y in X. Transfers from a or b into x (or any other vertex of X) are forbidden by dominance. Any transfer from a/b to a new third vertex y outside {a,b,x} would leave its donor occupied. Thus its resulting support would contain {x,a,b,y}. In particular y is in L and x->y: if y->x then with x dominating the donor and donor->y, there is a directed cycle. But x->y with y in L implies y in X, and no such arc from a/b to y is possible. The only remaining moves transfer the singleton to a/b or transfer a->b, and these increase a or b to four. They are outside H_b. Therefore C is a normalized sink SCC of H_b. It is proper because x->a and alpha_a>=4 give an H-exit. Its only escape coordinates are a,b. The product-fiber observation and the two bad-triple flags make both blocked. Thus C is the required obstruction.

This proof classifies all possible forward profiles themselves at k=7, not just an example or a sufficient condition. Each qualifying pair gives one count profile, and every proper all-blocked profile is such a pair profile. The reverse proof is identical. In addition to count/fiber strength tests, the residual test is polynomial: enumerate local triples and their directed slides and extension flags (for example O(sum_i n_i^5) by naive enumeration and testing all moves), and for each quotient arc find the sink SCC of the transitive-completion subtournament (O(q^4) total with straightforward adjacency lists). No enumeration of arbitrary capacity profiles is needed.

## 4. A smallest seven-token witness (12 vertices)

Take quotient Q=(6,12,8,1) as out-neighbor masks in order x,a,b,y. Its arcs are x->a,b; a->b,y; b->y; y->x. Use singleton children x,y and identical five-vertex children a,b equal to the cyclic substitution C3[1,2,2], with out-neighbor masks (6,28,24,17,1). Each has alpha=4 and a deadlocked nonextendible triple of mask 7, so B holds. The reversed child also has a bad-triple flag (not needed for the forward witness).

For a->b, L={x,y}, y->x, and the unique sink SCC {x} consists of a common predecessor. Thus the pair test succeeds. The exact count graph is on these eight count vectors in x,a,b,y order:
(0,2,4,1), (0,3,3,1), (0,3,4,0), (0,4,2,1),
(0,4,3,0), (1,2,4,0), (1,3,3,0), (1,4,2,0).
It has 16 directed edges and is strong. The four full fibers have (vertices,arcs)=(8,16),(41,213),(41,213),(8,16), all strong, as independently calculated by the supplied exact finite certificate. The literal graph has 124 vertices and 908 arcs. The state X_x with mask-7 triples in both a,b and the singleton x is an outgoing deadlock: both triples have no internal slide or extension, x can send only into a or b, and moving from a/b to y makes a cyclic support. There are other literal states, for example four tokens in a and three in b.

The whole parent is U5-free: every quotient and child in its decomposition has order at most four after the C3 substitution into transitive blocks, and the prime U5 cannot straddle a nontrivial module. See the preceding paper for the explicit primeness proof/check.

**Minimal order.** Under the hypotheses H and all full fibers strong, any seven-token failure of literal strength has a forward or reverse qualifying pair by Theorem F. The two bad-triple children have alpha>=4 and each must contain at least five vertices: a four-vertex child with alpha>=4 is transitive and every triple extends. A common predecessor x in the pair profile is a third nonempty child. Moreover the quotient must contain at least one additional vertex. To see this in the forward orientation, from X_x the feasible count edges x->a (increase a to four) and a->b (increase b to four) each lie on a closed count walk, since H is strong. Order the SCCs of Q topologically. The potential sum over children of count times SCC index never decreases along a count edge and strictly increases if the transferred token crosses quotient SCCs. Thus neither edge can cross SCCs. In particular x,a,b lie in one quotient SCC. These three vertices form a transitive triple, so their SCC cannot consist of them alone. Reverse the argument if only the reverse test succeeds. This gives order at least 5+5+1+1=12. The witness attains the bound. The claim is smallest at k=7 among A+B failures, not an asserted smallest counterexample over arbitrary k.

## 5. Exact computation

[floor_two_seven56.js](floor_two_seven56.js), blob 947fcf39f080b33ddbdd979ee600d9bc924949e9, executed in Code Mode before publication. It enumerates all labelled tournaments of orders 3..6 and 1024 seeded examples of orders 7..8; for every acyclic b-level b>=3 it builds the directed anchor graph using exact two-token reachable pairs. PASS: 34,888 tournaments, 84,395 nonempty levels, 769,264 anchors, 527,250 pair-port reachability checks. This tests the finite combinatorial content of Theorem D independently of its proof.

Separate global triangle-free literal enumeration, local outdegree-transitivity, quotient counts, exact one-fibers, and a direct implementation of the pair test were compared on 1269 substitution levels. Among the 79 qualifying H+all-fiber-strong cases, 41 had <=6 tokens (all literal strong) and 38 had seven tokens, including 25 obstructions (both forward and reverse in this suite); 16,890 total literal states. Exact 12-vertex witness: count order 8, 16 arcs, fiber orders 8/41/41/8, literal 124 states and 908 arcs, unique outgoing deadlock mask 463. The computational sample is supplemental evidence, not the proof of the universal theorems.

New mathematical results D--F and minimal witness require independent review. No claim to solve unrestricted U5-free strong connectivity for arbitrary k, and no original-solution count change.
