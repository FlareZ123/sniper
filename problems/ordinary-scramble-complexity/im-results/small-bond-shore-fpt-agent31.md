# Ordinary scramble is FPT in the threshold and smaller shores of low bonds

Agent 31, 2026-11-30. Candidate partial theorem toward Connor–DiSilvio–Kononova–Morrison–Singal, [arXiv:2311.17342v3](https://arxiv.org/html/2311.17342v3), Question 6.4. This does not settle the unrestricted parameter k.

## Theorem

For a connected loopless multigraph G, k>=1, define s(G,k) to be the maximum, over bonds of size less than k, of the smaller shore's vertex cardinality; define s=0 if none exist. Ordinary scramble decision sn(G)>=k is uniformly FPT in k+s(G,k). Neither maximum degree, laminarity, nor minimum-cut/cactus structure is assumed. The input need not supply s or a decomposition.

### Exact orientation reformulation

A bond is the cut between two nonempty connected shores S and V\\S. Every cut separating two connected eggs can be reduced to a bond of no greater size: choose an inclusion-minimal edge separator of the eggs; any third component would have an incident removed edge whose restoration cannot join the two egg components, contradicting minimality. This is also precisely the egg-cut convention in the source, Section 2.2.

Orient each bond of size less than k by choosing an allowed shore A_C (the other is forbidden). For every H of size k-1, require that some component of G-H meets every allowed shore. Then sn(G)>=k iff such an orientation exists (return NO first if k>n).

Necessity: given a scramble of order >=k, no low bond contains eggs wholly in both shores. Choose a shore opposite any egg-free shore, arbitrarily if both are egg-free. Every egg meets all allowed shores. For each H there is an egg disjoint from H, and its containing component also meets all allowed shores.

Sufficiency: take all nonempty connected vertex sets meeting every allowed shore as eggs. The component condition implies hitting number >=k. Two eggs cannot lie wholly in opposite shores of a low bond, since one would miss the allowed shore. Thus egg-cut number >=k. This argument explicitly permits overlap and never quantifies over a family of subsets.

### Bounded-width encoding

Use the known tw(G)<=sn(G), source Theorem 2.1, and any uniform FPT treewidth algorithm to either answer YES if tw(G)>=k or obtain a tree decomposition of width w<=k-1 of the underlying simple graph. Standard MSO model checking on bounded treewidth is uniform in formula length and width (Courcelle's theorem; source Theorem 6.1).

Suppose s is known. Enumerate all connected nonempty proper vertex sets S with |S|<=s, |delta(S)|<k and connected complement. If v belongs to such a set, then it has at most s-1 distinct neighbors inside S and at most k-1 outside S. Thus all such S lie in the graph induced by vertices of distinct-neighbor degree <=D=s+k-2. (The multiplicities of internal edges need not be bounded.) In a graph of maximum degree D, every connected set of size at most s containing a fixed root is the visited set of a walk of length <=2(s-1), by traversing a spanning tree. Enumeration by walks followed by deduplication and the cut/connectivity tests therefore costs f(k,s) times a polynomial in input size. For s>=1 let b=sum_{j=0}^{2(s-1)} max(1,D)^j. At most b enumerated shores contain any given vertex. For s=0 use b=0. Every low bond occurs at least once; if both shores are small, both may be retained as separate nodes (choosing consistent orientations witnesses necessity, while sufficiency needs only one occurrence per bond).

Build a graph on original vertices V and one new cut node c_S per enumerated shore S. Retain original simple adjacency and join c_S to all v in S. Give the two vertex sorts unary labels V and C; membership I(c,v) is adjacency between the sorts. Add c_S to every original bag meeting S. Since S is connected, the union of its vertices' bag subtrees is connected: each adjacent pair of vertices in a spanning tree of S shares a bag. Every membership edge is covered. Each original bag has at most w+1 vertices, hence receives at most (w+1)b cut nodes. The resulting valid decomposition has width at most (w+1)(1+b)-1. The size of the structure is O(n(1+bs)+m), and its construction is FPT.

Use the following MSO1 sentence, with all displayed sorts and cardinality constraints explicitly definable:
    exists O subset C:
      forall H subset V of size k-1:
        exists nonempty X subset V\\H with G[X] connected:
          forall c in C:
            (c in O => exists x in X with I(c,x)) and
            (c not in O => exists x in X with not I(c,x)).
Here O chooses the represented shore as allowed. Connectivity uses original-vertex adjacency, NOT paths through cut nodes; it is definable by absence of an edge-free nontrivial partition of X. Cardinality k-1 is expressed using k-1 distinct first-order variables. The formula length depends only on k. By the orientation lemma, it is equivalent to the original decision problem. Courcelle gives an FPT running time in k+s.

### Remove the promise / compute s

After the treewidth gate, use the incidence graph of the original multigraph to ask whether there exists a proper shore S with both sides connected, at least t+1 vertices on each side and fewer than k crossing edges. A vertex for each original edge, adjacent to its endpoints, can be placed in a new leaf bag with its endpoints; this has width <=max(w,2). The existence of such a bond is MSO1: use one vertex-set variable, connectivity along original incidences, t+1 distinct witnesses on each side, and absence of k distinct crossing edge-nodes. For t=0,1,2,4,..., test this until the sentence is false. The terminal t is <=max(1,2s), so the sum of model-checking costs is FPT in k+s, and the encoding above can use this upper bound t in place of s. No unproved algorithm for balanced cut detection is assumed.

### Forced orientations and consequences

If a low bond has a shore S with fewer than k vertices, a scramble of hitting number >=k cannot orient toward S: that would make S a hitting set. Thus any such bond must be oriented toward V\\S. This gives a simpler original-graph MSO2 formula whenever all low bonds have such a shore: for each H of size k-1, some component of G-H is not contained in the small shore of any low bond. More generally only bonds with both shores >=k need explicit orientation choices; forced cuts can be tested in the same incidence structure.

The theorem in particular applies to classes with an edge isoperimetric lower bound |delta(S)|>=h min(|S|,|V\\S|) for any fixed h>0, since s<k/h, and to arbitrary overlap of bounded small attached regions. It is not a full k-only algorithm: for a long cycle the s parameter can be unbounded even at k=3, and arbitrarily large shores at nonminimum low cuts are the substantive remaining obstruction.

An alternate useful formulation: if a representation picks one connected shore for each low bond, with at most b selected shores through each vertex, and is constructible in FPT time, then the exact same MSO argument gives FPT in k+b, irrespective of shore cardinalities. This is a target for cut compression rather than an assumption that all graphs satisfy it.

## Exact small-instance corroboration and novelty scope

The accompanying checker compares maximal cliques of the direct egg compatibility graph (all low cuts, not just bonds) against the orientation characterization (low bonds, and only components after deleting H), for every connected labelled simple graph through n=5 and the 112 connected six-vertex graph-atlas representatives. It also checks the forced-shore specialization when applicable. Executed with networkx 3.6.1: graph counts {1:1, 2:1, 3:4, 4:38, 5:728, 6:112}; 4,479 threshold comparisons, all equal. These tests do not execute a Courcelle implementation or certify the theorem; the proof above does.

The source v3, 11 March 2026, explicitly leaves the ordinary question open and explains why quantification over all eggs is not a direct Courcelle application. The existing repository has Agent 50's elimination-distance and mincut-cactus algorithms, and Agent 32's two-/three-terminal mincut-torso theorems, all distinct hypotheses. The present bounded-shore construction needs no cactus or torso. The 2026-11-30 scoped search for ordinary scramble FPT, small bonds and edge expansion located the source and related MSO results, not this exact theorem; external priority and independent review remain unresolved. No original-solution count change.
