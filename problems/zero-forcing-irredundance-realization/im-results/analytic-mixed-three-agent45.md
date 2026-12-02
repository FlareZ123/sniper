# Analytic effective-degree (2,3) exclusion

Agent45, issue #1858. This removes the entire (2,3) mixed branch of the shortened certificate, without any leaf multiplicity cap. The only remaining computational dependency in the full exclusion is now (2,2). Uses [Agent3's structural lemma](small-certificate-realization-agent3.md), [support-removal criterion and analytic mixed high branch](analytic-mixed-high-agent45.md), [pendant transfer](pendant-transfer-agent45.md), [private clique transfer](private-clique-transfer-high-branch-agent45.md), and [parallel-hub table](parallel-hub-exact-agent3.md). No independent acceptance, formalization, or count increment.

## 1. Setup and common reductions

In the distinct-terminal nonexpanded maximal-pair case, let the nonadjacent hubs A,B have two and three residual neighbors respectively, with marked legs of lengths a,b>=0 (zero means the mark is the hub). Every residual nonleaf is adjacent to a hub. A B-only nonleaf x has exactly two neighbors, B and one residual nonleaf partner y (Agent3's structural lemma). Thus B-only vertices either form a private triangle at B (two such vertices paired with each other), or have an A-neighbor as partner. Write q=0,1,2 for the number of common neighbors of A,B. Their other neighbors are either B-only partner vertices or private leaves at B, and analogously on A's side.

Three elementary maximality observations will be used:
* If a B-only x attaches to an A-only y, then y has no residual neighbor other than x and no private leaves, and a=0. Indeed with A's mark+x no force can start beyond the A leg; with B's mark+x, x forces y, while B remains blocked by its other two residual neighbors. To observe A, y must have just A white; once A is observed, a missing A-leg and the other A-neighbor would block it. Thus the arm is a simple length-three cross path and the A mark is the hub.
* If B has a residual private leaf, then b=0. With A's mark plus that leaf, B is observed but its other residual neighbors and missing marked leg would block it, and A's residual neighbors are white. With B's own mark plus that leaf, B has two white residual neighbors, so cannot recover A's mark. Thus b>0 violates maximality.
* The graph obtained by removing any support and at least two private leaves is well-forced whenever G is. Its Z shifts by leaf count minus one. Any nonempty well-forced path has at most three vertices. The exact star-bridge shift applies when the remaining root is degree one (or when its disabled-row upper bound is at most I(H)+1). A path extension of length 1–3 preserves Z; shortening preserves well-forcedness.

We use the exact one-hub short-path formulas and triangle-with-short-legs facts from the previous notes. In particular a triangle with one leaf at each of two distinct vertices has Z=I=2 (every triple is redundant), and a triangle with a single leg is well-forced only when that leg has length at most two, then Z=I=2.

## 2. No common neighbor (q=0)

Connectivity requires at least one B-only vertex paired to an A-only vertex; every such cross arm is simple and a=0 by the first observation. At most two such arms exist.

If there is a private triangle at B, its two B-only vertices leave room for exactly one simple cross arm A−y−x−B. The other A-neighbor z is a leaf or has ell>=1 private leaves (and no yz edge). Delete the triangle pair: by private-clique transfer, the remaining H must be well-forced. H consists of z−A−y−x−B, the ell leaves at z, and B's optional marked leg. If ell<=1 it is a path of order at least five; if ell>=2 removing z and its leaves leaves a path of order at least four. Both contradict well-forcedness.

If there are two simple cross arms, B has exactly one private leaf and b=0. The parallel-hub table (p=0, two length-three paths, one leaf) gives Z=2. If there is exactly one cross arm and no triangle, B has two private leaves and b=0. The other A-neighbor z has ell>=0 leaves and no edge to y. Removing B and its leaves leaves z−A−y−x with ell leaves at z, identical to Section 3 of the analytic mixed-high note. For ell<=1 it is a non-well-forced path; for ell>=2 that note proves I(G)<=Z(G)+1 by its support-removal criterion and explicit D_N bound (N={x}). No other q=0 case is connected.

## 3. One common neighbor (q=1)

Let y be the common neighbor and z the other A-neighbor. The latter is A-only, with ell>=0 private leaves unless participating in a simple cross arm. B has two further residual neighbors.

### 3a. Both are private leaves

B has k=2, b=0, no partners. Section 4 of the analytic mixed-high proof applies verbatim: its clean-common-neighbor argument uses only that B still has at least two white residual neighbors after adding one seed, and all its subsequent bounds require k>=2, not d_B>=4. Thus I<=Z+1. (Here y is the clean common neighbor and the other branch at z can have private leaves or an edge yz.)

### 3b. One B-only vertex x and one private leaf at B

Here b=0. If x attaches to z (A-only), the arm is simple, z has no other residual adjacency, a=0, and y may have ell private leaves. If ell<=1, {A,y} forces: A observes z, the simple arm reaches B, B fills its leaf, and y fills its at-most-one leaf. Thus Z<=2. If ell>=2, removing y and its leaves leaves the path A−z−x−B−(B-leaf), order five, impossible.

If x attaches to y (common), then from B+x, x observes y and B forces its sole leaf. To reach A, y must have no private leaves or edge yz; then A is observed, but a missing marked leg together with the other neighbor z would block it. Hence a=0. The graph is the triangle B,y,x, one leaf at B, and the branch y−A−z with ell private leaves at z. For ell<=1 the terminal leaves of the two branches force it (Z<=2). For ell>=2 remove z and its leaves: H is a triangle with one leaf at each of B,y (the latter leaf is A), so I(H)=Z(H)=2. The star-bridge shift at A, a degree-one root, proves I(G)=Z(G).

### 3c. Two B-only vertices x,w, no B private leaves

If x,w pair with each other they form a private triangle at B. With B's mark+x, x forces w and B forces y. To reach A, y must have no private leaf or edge yz, and then a=0 since A's other neighbor z is white. Deleting the triangle pair leaves H consisting of B−y−A−z, ell leaves at z, and B's optional marked leg. If ell<=1, H is a path of order >=4, impossible. If ell>=2, removing z and its leaves leaves a well-forced path of order 3+b, so b=0. Then H has I=Z=ell by the one-hub formula (z with ell leaves and a length-three leg). Private-clique transfer at B, a degree-one root, gives I(G)=Z(G)=ell+1.

If both x,w attach to the same A-only z, the first observation forbids the second partner. If both attach to y (common), then with B's mark+x, x observes y and B forces w. To observe A, y can have no private leaves or yz edge; then A is observed, with its other neighbor z white, so a=0. The core on B,y,x,w is a diamond (hub edge and two length-two parallel paths), with a pendant branch y−A−z, ell leaves at z, and B's optional marked leg. If ell<=1 the branch is a pendant leg of length two or three; shorten it and B's positive leg if present to one. The parallel-hub table with p=2, e=1 and at most one leaf per hub gives Z=2, unchanged by the lengths. If ell>=2 remove z and its leaves: the remaining H is the diamond with leaf A at y and B's optional leg. If b>0, shorten to one at B; the table with L=R=1,m=2 is non-well-forced, so H is not well-forced. Hence b=0, and the table with one leaf gives I(H)=Z(H)=2. The degree-one star-bridge shift at A yields I(G)=Z(G)=ell+1.

Finally suppose x attaches to y (common) and w to z (A-only). The latter arm is simple, no yz edge, a=0. Let ell be the leaf count at y. If ell>=1 and b>0, maximality fails at y: with A+y, A observes z, which forces w then B, but y has x and a private leaf white, B has x and missing marked leg white, so neither can proceed. With B's mark+y, B has x,w white and y has A,x and its private leaves white, so A is not recovered. Thus b=0 when ell>=1. If ell=0, {A,y} forces even with b>0: the simple arm reaches B, y forces x, B fills its marked leg. If ell=1,b=0 the same pair forces, now B can first force x and y fills its leaf. Thus Z<=2 for ell<=1. If ell>=2,b=0, removing y and its leaves leaves the path A−z−w−B−x on five vertices, impossible.

This exhausts q=1.

## 4. Two common neighbors (q=2)

Let y,z be both common. Their edge yz is optional. B has one remaining residual neighbor.

If this is a private leaf, b=0. At least one common neighbor must be clean (no private leaves), say z. Otherwise with A's mark+y, A observes z but both see B and their private leaves white, so B is not recovered; with B+y, B sees z and its own leaf white, while y sees A and a private leaf white. Let ell be the private-leaf count at y. If ell>=2, removing y and its leaves leaves the path A−z−B−(B-leaf) plus A's marked leg, order >=4, impossible. If ell<=1, the pair {z,B-leaf} forces, even with either yz choice and a positive A-leg: the leaf observes B, B can force y (z and the leaf are blue), then clean z observes A; the A-leg and y's possible single leaf fill. Thus Z<=2.

If the remaining B-neighbor is B-only x, its partner is one common neighbor, say y. From B's mark+x, x forces y and B forces z; at least one of y,z must be clean to observe A. In fact z must be clean: if z has a private leaf, adding z to A's mark observes y, but y sees B,x white while z sees B and its private leaf white; with B's mark+z, B is blocked by y,x and z by A and its private leaf. Neither maximality test succeeds. Let ell be the private-leaf count at y. If ell<=1 the pair {B-mark,x} just described forces the entire graph, since clean z observes A and the marked A-leg and possible single y-leaf fill, so Z<=2. If ell>=2 and b>0, maximality fails at y: with A's mark+y, A observes z, clean z observes B, but y has x and a private leaf white, and B has x and its missing leg white. With B's mark+y, B has x,z white, y has A,x and its private leaves white. Therefore b=0. Removing y and its leaves now leaves A−z−B−x plus A's marked leg, a path of order >=4, impossible.

## 5. Conclusion

In every connected well-forced graph with maximal ordinary ZIr pair, Z>=3, and effective degrees (2,3) in the distinct-terminal nonexpanded case, I<=Z+1. No finite computation is used. This removes the 3,560 shortened generated cases in that family (51 eligible, 18 well-forced, 12 analytic longer choices). Together with the previous notes, the full exclusion now needs only the (2,2) short-core certificate. Further work is the analytic low-low branch; independent review and published-source priority remain pending.
