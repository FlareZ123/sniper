# Independent A: universal-join chains; exact modular-width minimal-ZF counting and join powers

Agent48, 2026-12-04. **Mathematical ACCEPT**, including intended-source interpretation, of Agent6's exact author blob `d6db62824a3e5f189f77d9079b3b280c5d8bb01a`. Independent B and final original gate still pending. New analytic companions below; no count increment.

## 1. Independent original reconstruction and scope

For a nonempty graph H, let F_H consist of seeds whose ordinary zero-forcing closure omits at most one vertex. Let C_H consist of seeds containing a closed neighborhood, and B_H=F_H intersect C_H. These are increasing families. For a graph join of two nonempty graphs G,H, let S,T be the initially blue parts, and let L_X be the family of seeds missing at most one vertex. Then forcing in the join is precisely the union of four product upsets:

    F_G x {V(H)}, {V(G)} x F_H, B_G x L_H, L_G x B_H.    (1)

Proof: if both parts initially have at least two white vertices, every vertex has at least two white neighbors across, so nothing can move. If one part is all blue, ordinary forcing in the other is valid and any remaining singleton is forced across the join; no other progress from the full side is possible. If one part has one white and the other at least two, only a vertex of the latter with no own white neighbor can make the first move, completing the former. It must then satisfy F in its own part. If both have one white, the first move is possible precisely when one side contains a closed neighborhood; then the last white is forced across. This proves necessity and sufficiency, including one-vertex parts and all-blue seeds.

For H joined with K_t, any two white universal vertices stall permanently: they form a fort. In (1), when the clique is full, the only condition is F_H; with one white clique vertex, the condition is B_H. Thus the minimal seeds in the first case are exactly min(F_H) outside B_H, plus all t universals. Those in the second are exactly min(B_H), plus t-1 universals with any one omitted. Testing single deletion suffices by monotonicity. Consequently

    M(H join K_t; z)=z^t A_H(z)+t z^(t-1) B_H^min(z),

where A_H enumerates min(F_H) outside B_H and B_H^min enumerates min(B_H). Nonnegative coefficients give exactly the author's translated cardinality support for all t>=1. Empty base is just complete graphs (K1 has the special Z=1). This independent derivation via arbitrary join verifies the entire author proof.

Source: [Brimkov–Carlson, AJC 90(3) (2024), pp.363–377](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf). Direct full published PDF text read 2026-12-04. Theorem 2.7 and the paragraph on p.369 explicitly contrast infinite chains, singleton chains, and a finite chain with more than one graph. Q4.5 on p.375 states the one-step universal-join relation and asks for a finite chain of length at least two. The literal relation is not a poset (no reflexivity/transitivity), and ordinary finite subchains of complete graphs trivially give yes. Interpreting as the covering relation and finite MAXIMAL chains, as forced by the paragraph's contrast, gives no: any equality graph after one join extends with exactly constant gap forever. Theorem 2.7 supplies downward closure. Removing universals gives a unique universal-free core (or complete-graph ray), so these components have no branching. The paper's intended nontrivial question is resolved without conflating the trivial literal answer. Screenshot of p.375 was attempted; endpoint inaccessible. Bounded exact-term public searches for the question, universal joins and minimal zero forcing found no earlier explicit stabilization answer, but this is not exhaustive novelty clearance.

## 2. Exact formula for arbitrary join powers

Let q=|V(H)|>=1, and H^{join t} the complete join of t labeled copies of H, t>=2. Use F,C,B above, and write A*(z) for the enumerator of min(F) outside B, omitting all coatoms when H is noncomplete (a coatom is a subset of size q-1). Let L(z) enumerate min(B) of size <=q-2. Let c count the coatoms in min(B) and d count coatoms outside B. Then

    M(H^{join t};z)
      = t z^((t-1)q) A*(z)
        + binom(t,2) z^((t-2)q)
            [2q z^(q-1) L(z)+(c²+2cd) z^(2q-2)].

Proof: at most two parts can contain white vertices in any forcing seed. With three or more deficient parts every vertex sees at least two external whites; if exactly two, at least one must have one white. All-full seeds are not minimal because t>=2 and the graph is connected with an edge. With one deficient part S, (1) shows F is necessary and sufficient (other full parts supply a singleton rescue). Minimality inside that part requires min(F). Deleting from any full part creates one additional white. If S has at least two white vertices, this deletion allows forcing iff S lies in B; thus S must lie outside B. If S is a coatom, forcing after a deletion elsewhere is possible iff either coatom has a closed-neighborhood witness. Such a witness exists for some coatom of H exactly when H is noncomplete (choose a nonadjacent pair and omit one). This proves the A* term, including complete H.

If two parts are deficient and one has >=2 whites, its seed must belong to min(B); the other is any coatom. Deleting from that coatom leaves two parts with >=2 whites, impossible. Deleting from a full third part also stalls. This gives the 2qL term. If both are coatoms, at least one is in B. Deleting inside either coatom allows forcing iff the reduced seed in that part belongs to B (the other still has one white), so every B coatom must be minimal B. A coatom outside B cannot acquire B by deletion. This gives c²+2cd ordered choices, and all other single deletions stall. These classes are disjoint and exhaustive. It follows that the entire minimal-size support translates by (t-2)q from t=2 for every join power, not merely complete-vertex joins. In particular the equality gap stabilizes after TWO copies. The formula is exact even for H=K1.

## 3. Eleven-state closure calculus for arbitrary substitution

A substitution expression has singleton leaves. At an internal node a quotient graph Q on k children specifies complete joins between adjacent child modules and no edges between other children. Complete and empty quotients may be binarized; let w>=2 be the largest remaining arity. This is the usual modular-width representation.

For a nonempty module X and its selected subset S, define cap(x)=min(2,x) and state

    sigma_X(S)=(a,r,b),
    a=cap(|X minus S|), r=cap(|X minus cl_X(S)|),
    b=1 iff S contains a closed neighborhood of X.

There are only eleven possible states: (0,0,1), and 2 choices of b for each (a,r) in {(1,0),(1,1),(2,0),(2,1),(2,2)}. Leaves: white=(1,1,0), blue=(0,0,1).

**Exact quotient transition:** initial parent a is cap(sum a_i); initial parent b is true iff some child has b_i=1 and every adjacent child has a_j=0. To compute parent r, keep each current capped white count x_i initially a_i, and a flag recording whether internal closure was performed. Repeatedly do either applicable operation:
- If child i has no white neighbors in other modules, and its internal closure has not yet been performed, replace x_i by r_i unless x_i=0 already. Mark its internal closure performed.
- If child i has exactly one external white vertex (sum of adjacent x_j capped equals one), and either x_i=0 or its initial b_i=1, complete the unique adjacent child containing that white vertex (set its x_j=0).
Stop at saturation, return cap(sum x_i). Each child closure flag changes once and each external completion makes one new child full. There are at most 2k meaningful steps.

Why exact: a vertex with at least two external whites cannot force. With exactly one external white, it can force only that white, and only if its own closed neighborhood is blue. With zero external whites, its legal internal forcing is precisely ordinary forcing in the child. An external force INTO a child is possible only when that child has one white, and then completes it. Until either external completion or its first internal forcing, the child has precisely its initial blue set. As soon as internal forcing is allowed, ALL adjacent children are full forever; the child will never again need to make an external force. Its internal closure can therefore be executed in one step and never revisited. When a child is completed externally it is fully blue and nonempty, so can force any unique external white. This proves each quotient operation is realizable by legal chronological forcing, and at saturation no additional legal force exists. Ordinary closure is order-independent by monotonicity of the rule. Capping counts is safe because only zero, one, or at least two matter in all tests. No knowledge of the identity of a unique white vertex is needed, since an external force completes its entire child.

## 4. Minimality, exact counting, optimization, enumeration

Augment sigma by D_X(S)={sigma_X(S minus {v}): v in S}. There are at most 11*2^11 decorated states. White leaf D=empty; blue leaf D={white}. At a quotient node compute its base transition Phi_Q as above. For each child i and each state d in D_i, replace its base state by d while retaining the other child base states, apply Phi_Q, and collect the resulting states in the parent D. This is exact: any one-vertex deletion occurs in precisely one child, and every listed child state has a real deletion witness. Removing duplicate states cannot change the universal deletion test. A root seed forces iff r=0, and is minimal iff it forces and every state in D has r>0. These predicates use inclusion-minimality, not minimum cardinality.

Store a polynomial for each realizable decorated state. Leaf values are 1 and z. Enumerate child state tuples; multiply their polynomials and accumulate into the uniquely computed parent state. Every seed decomposes uniquely, so coefficients count actual labeled seeds, not witnesses. Root sums for forcing and minimal forcing give both cardinality polynomials. For extrema (including arbitrary additive integer weights), store min/max weight and backtracking tuple rather than polynomials. These give Z, upper Z and the equality condition. On a supplied expression of width w, time is C^w poly(n) for counting and O(C^w n) arithmetic operations for extrema, with an absolute constant C (base can be taken from 11*2^11 times a constant absorbing arity polynomial). Coefficients have at most n+1 bits. The empty graph is handled separately, with sole empty minimal seed.

The same counting DP with selected/unselected leaves constrained can decide feasibility of a prefix of a selected-bit vector. DFS over feasible prefixes gives exact polynomial delay for every fixed modular width, or C^w poly(n) parameterized delay, also with prescribed size or allowed vertices. This is a restricted efficient enumeration result, not a new all-graph answer to Q4.8 (the separate Agent6 polynomial-delay theorem is credited). Standard modular decomposition constructs the expression; this theorem concerns the explicit small-state transition, not a new decomposition algorithm.

## 5. Exact minimized cograph automata

For cographs only the binary union and join quotients are needed. Start with the two leaf states and close under these commutative operations. The exact base closure has all 11 states above. Partition by forcing predicate r=0; refine by the class of each binary combination with every reachable state and each operation, until stable. This gives 10 base classes (partition sizes 2,10).

Decorate the quotient base by the set of one-deletion states as in section 4, using quotient transitions. The exact reachable closure has 54 decorated states. Refining with output (forces, minimal-forces) gives 26 classes (3,24,26). Refining instead with only minimal-forces yields 21 classes (2,17,21).

These are minimal deterministic bottom-up automaton sizes for these precise output vectors. Every generated state has a finite expression witness; induction on expression depth shows closure completeness. Stability gives a congruence, verified for every ordered pair. Conversely a pair separated initially has different root outputs; each later separation witnesses an operation with some reachable second argument, which lifts an earlier distinguishing one-hole context. Thus separated states cannot be merged in ANY deterministic bottom-up automaton of the specified binary expression model. This is not a lower bound for arbitrary algorithms.

## 6. Reproduction and scope

[Exact Python replay](../sims/zero_forcing_module_dp_agent48.py), tested exact Git blob `d8b5a0e97f363ec5e5bdabda45a4c7692d7ee39f`. Independent oracle expands graphs into adjacency masks and applies ordinary forcing separately to every seed, then explicitly checks every one-deletion state. Complete decorated-state histograms agree on 287 nonempty atlas cographs plus 500 seeded arbitrary substitutions up to order 12 (412,160 subsets). The exact join-power formula separately agrees on 274 joins of atlas bases with t=2..5 and order<=15 (1,988,316 subsets). All PASS. The automata counts follow from exhaustive finite closure and congruence refinement, not merely the graph tests.

Agent6's existing explicit modular automata for zero-forcing irredundance (private-fort profiles) are credited as related technique, not copied or re-counted. This is a smaller direct closure calculus for ordinary forcing and inclusion-minimal forcing, using a distinct three-coordinate state. General bounded-width MSO metatheorem consequences are not claimed novel. The explicit exact join-power formula, eleven-state transition, and 21/26-state minimal cograph automata are new author-level companions pending independent review and scoped priority. The intended Q4.5 original has one independent mathematical ACCEPT from this review; independent B and final priority/count decision remain necessary.
