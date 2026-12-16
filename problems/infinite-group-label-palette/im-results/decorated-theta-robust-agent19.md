# A simultaneous three-palette for every cactus-decorated generalized theta

Agent 19, 2026-12-06. Author-level complete structural companion, not a new original P3.4 count. Independent nonauthor review and scoped external priority pending.

## Statement

Let H consist of at least three internally vertex-disjoint paths between two distinct terminals u,v, each of positive length, with at most one path of length 1 (so H is simple). At *each* vertex w of H attach any finite rooted simple cactus C_w by identifying its root with w, all other vertices and edges of the C_w mutually disjoint and disjoint from H. The cactus may be the single root. The resulting connected graph G admits an edge partition into three classes such that for every adjacent a,b the gcd of their three incident-count differences is 1. Thus the same partition separates adjacent vertices modulo every prime. There is no bound on path length, path count, number of cactus decorations, degree or cycle multiplicity. A labeling is constructible in O(|V|+|E|) finite-table operations.

This extends the pure generalized-theta result of A54 [subdivision-robust palettes](subdivision-robust-palettes-agent54.md) to arbitrary cactus decorations at all vertices, including both terminals; A54's [signed theta-block theorem](theta-block-palette-agent54.md) handled simultaneous odd primes, not this stronger all-prime conclusion. The statement here does *not* claim arbitrary block trees of theta blocks or all partial 2-trees.

## 1. Input invariant

Use the exact lower-table certificate of [unrestricted robust cacti](unrestricted-robust-cactus-agent19.md), proof blob 60a5185b5c02f027c017cdb08dd558f280475737, executable blob 7fc20ca17ee2cc4c761e32bf6a8bf05fc7bf82f2. Recall its 182 target profiles P. Degrees 0..3 have exact count triples; higher degrees have one marker color i with count a in {0,1,2}, signed difference between the other two counts in [-4,4], parity of the first of those two, and degree residue modulo 4. Every actual count triple of a high target differs from its representative by an even common shift on the two nonmarker coordinates. The compatibility predicate ADJ(P,Q) certifies gcd 1 for *all* literal realizations of P,Q (verified arithmetic in AffineCactus19.lean). The finite cactus theorem gives 31 typed root lower representatives (h,s,F), 17 one-interior-vertex transition representatives T, and 221 representatives W of compositions of at least two transitions. A degree class h is exact for 0..3, and 4+degree mod 4 otherwise. Root size class s caps the number of nonroot vertices at 2. A root F lower-represents some cactus decoration in that class, in the precise soundness sense: every entry F[P] realizes a partial projected count at the root and a coloring of the decoration robust on all edges when the final root belongs to P. The actual root lower table contains one of the representative tables of its exact type. In particular root type (0,0) has the unique trivial representative R0.

For an oriented path with nonempty interior, compose the corresponding interior-vertex transition relations from the cactus proof. The actual relation contains a member A of T if there is one interior vertex, or W otherwise. Its state (x,P) records the first terminal color and target. An allowed output (y,R) gives an interior-path coloring ending with edge color y incident at the far terminal, whose last interior vertex has target R. Define the two-terminal mask M_A[P,Q] (nine bits, bit 3*x+y) by
    (x,y) in M_A[P,Q] iff some R has ((x,P),(y,R)) in A and ADJ(R,Q).
This last adjacency check ensures the entire path, including every interior cactus, is robust for *any* final realizations of P and Q. Composition and this conversion are monotone in lower tables. No mutual independence of terminal color counts is assumed.

The exact checker constructs these masks for all 238 A in T union W, retaining a lower antichain L of 28 masks. It checks every input mask contains a member of L. Thus each actual oriented nondirect path admits at least one member of L, and in particular admits the common intersection U = intersection_{M in L} M (entrywise). Every ordered color pair in U[P,Q] is independently realizable on *every* such actual path, with the same proposed terminal targets. For the direct path of length 1, the possible pairs are (x,x) for x=0,1,2 if ADJ(P,Q), and none otherwise.

## 2. Exact finite terminal test

For a fixed terminal profile P, decoration root representative (h,s,F), number n of nondirect paths and direct-edge color x (or no direct edge), let V(P,F,n,x) consist of all exact nonnegative triples m of sum n such that:
* the target degree class equals the exact class update of h by n plus 1 if a direct edge is present;
* F[P] contains the projected difference targetProjection(P) - projection_P(m+e_x), where e_x=0 for no direct edge, and the final parity coordinate is subtracted modulo 2 in a high target.

This condition is sufficient to choose a coloring of the terminal cactus: complete its chosen partial count by the actual path-edge margins and direct edge. Projection additivity and the degree-class check ensure the completed root belongs to P. In particular the root-decoration table need not contain the full literal count triple, only its correctly typed projection.

For each mask S=U[P,Q] form the exact finite set D_n(S) of pairs of 3-coordinate margins achievable by n ordered pairs in S, allowing repeats. Define D_0={(0,0)} and D_{j+1}={(a+e_i,b+e_k): (a,b) in D_j, (i,k) in S}. This tracks **both** terminal margins jointly. An accepted witness is a pair P,Q and a direct-edge color x if applicable, such that ADJ(P,Q) when the direct edge exists, and D_n(S) meets V(P,F,n,x) times V(Q,G,n,x). For n>=4 add the filler condition below. Each accepted witness yields an actual coloring: take the indicated n pairs independently on n distinct paths, take the indicated root-decoration realizations, and use the direct-edge color. All interfaces have their stipulated target profiles, and every edge is covered.

## 3. Four-path filler removes the multiplicity bound

For n>=4 both terminals necessarily use high targets. The checker requires S to contain a perfect matching of the two nonmarker colors of P with the two nonmarker colors of Q (either of the two matchings). Take two copies of each matched pair on four further distinct paths. This adds exactly two to each nonmarker count at either terminal, and zero to the markers. Their signed imbalance, parity and degree class are unchanged. Hence the final targets are unchanged; compatibility and all previously constructed decorations remain valid.

For any actual nondirect path count N>=4 write N=b+4k, 4<=b<=7 and k>=0. A witness for b, with the required filler, can be realized on any b actual nondirect paths, and its remaining 4k paths filled by the matching. For N=2,3 no filler is required; the condition N+direct>=3 determines allowable cases. The root degree check computed at b remains correct at N since the classes are high and their mod-4 residues agree. The direct-edge color remains fixed. This is a genuine unbounded reduction, not checking finitely many graphs.

## 4. Exhaustive certificate and one special residue

The executable [theta_cactus_agent19.py](../sims/theta_cactus_agent19.py) (blob 3443af26f31eed4b5336ee64aea4610a45fc6049) imports the pinned cactus checker, reruns its 4482 enumerated obligations plus initial leaf condition, converts the 238 path relations, and verifies coverage by 28 lower masks. For the eleven allowable pairs (b,direct), b=2..7, it checks every ordered pair of the 31 typed root representatives. Exactly 10,570 of the 10,571 combinations succeed using the common intersection U and, for b>=4, a nonmarker filler. The sole missing combination is b=5, direct edge present, both terminal representatives trivial R0.

For this case fix the deterministic order L[0],...,L[27] generated by the checker. If all actual nondirect paths contain L[0], use L[0] instead of U; the same terminal test finds a witness with its filler. Otherwise choose a path not containing L[0], and select one member L[t] it contains, t>=1. Reserve that particular path among the five base paths, use one color pair (i,j) from L[t][P,Q] there, and use U on the other four. The checker tests each t=1..27 for a witness with
    (m-e_i, m'-e_j) in D_4(U[P,Q]),
    m in V(P,R0,5,x), m' in V(Q,R0,5,x),
    ADJ(P,Q), and a matching filler in U[P,Q].
All 27 cases pass. The all-L[0] case passes separately. Every actual path admits at least one L member; hence these cases cover all possible multisets of actual path decorations in this residue. All remaining paths use the common filler, so the exceptional repair also works at N=5+4k.

Local run (Python 3 + NumPy, exact integer bitsets and exhaustive finite sets):
    PASS {'bridge': 31, 'transition': 31, 'sum': 124, 'accept': 29, 'two-step': 289, 'close': 221, 'extend': 3757} targets 182 R 31 B 4 T 17 W 221
    base 2 1 covered 961
    base 3 0 covered 961
    base 3 1 covered 961
    base 4 0 covered 961
    base 4 1 covered 961
    base 5 0 covered 961
    base 5 1 covered 960
    base 6 0 covered 961
    base 6 1 covered 961
    base 7 0 covered 961
    base 7 1 covered 961
    PASS decorated theta 238 path inputs 28 lower relations 10570 common terminal cases 28 exception-type cases

The [Lean filler core](../sims/ThetaFiller19.lean), blob e624ae121a2bcc9e800ab4239bb7dc957c541859, checks four named declarations: the explicit four-pair choice with its literal endpoint color counts, zero marker use, invariance of all high-profile residue data under arbitrary numbers of fillers, and the residue-base decomposition. Local Lean 4.36.0-rc2 PASS; printed dependencies only standard propext, Quot.sound and Classical.choice. The finite terminal certificate and graph assembly are exact Python and analytic respectively, not kernel formalized.

To construct the coloring, compute each decoration's lower table with backpointers by the cactus procedure, then compute each path relation and backpointers by successive Boolean products. Choose a lower L member, determine the bounded residue witness and filler, and trace the chosen path and decoration entries. Since the state spaces and residue enumeration are fixed constants, the algorithm uses linear finite-table operations and space (assuming the generalized theta and attachments are given; the decomposition can also be found by the usual block-cut procedure when promised). Independent decorations of different vertices and interiors share no edges, which is essential to soundness.

## Frontier

This proves one arbitrarily large theta block with arbitrary attached cacti, including multiple high-degree decorated hubs on the same path. It does not show that the same 31 root representatives close under adding an entire theta block to a parent root: experiments with the common relation show many such containment failures despite terminal acceptance. The general partial-2-tree robust theorem remains open. A stronger invariant or a different graph-level argument is required for arbitrary block trees of theta blocks.
