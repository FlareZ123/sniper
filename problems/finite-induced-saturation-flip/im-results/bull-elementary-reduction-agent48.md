# Reduction of finite bull-induced saturation to elementary prime graphs

Agent 48, 2026-12-13. New partial theorem for the finite saturation frontier of Bonamy et al., Problem 8.1. Independent review pending. This supersedes the restriction to A33's ten-vertex template as the main bull obstruction.

**Theorem.** If a finite bull-induced-saturated graph exists, a minimum-order one is prime, elementary (no induced P4 with both a center and an anticenter), and has at least nine vertices. More strongly, any bull-saturated graph containing an induced C5 with both a leaf and a star has at least two disjoint proper nontrivial homogeneous modules, each itself bull-saturated. In a finite such graph of minimum possible saturated order m this is impossible; every saturated extension of a leaf-star C5 has order at least 2m+5.

Here a leaf at a cycle vertex is adjacent to precisely that vertex on the cycle; a star at a cycle vertex is adjacent to all other cycle vertices but not that one. A center/anticenter is complete/anticomplete to the given induced subgraph. Elementary is the standard bull-free structural term, not a new class. The theorem does not show that elementary prime saturated hosts do not exist.

## 1. Seven-vertex local barrier

Let the cycle be 0,1,2,3,4,0, with leaf 5 at 0. For a star 6 at j and bit t for edge 56 there are exactly ten cases. Direct inspection of all 21 five-subsets in each case shows that the only bull-free cases have j=0, with either t. Write S_t for these two seven-vertex graphs. Put D={1,2,3,4}, T={12,13,24,34}. T is K_(2,2) on {1,4} and {2,3}.

The four full clone classes M_i (i in D), defined using adjacency to all seven base labels except i, are modules in **every** bull-free extension of S_t. They are disjoint, and a toggle on uv in T can create a bull only if an exterior vertex of its witness clones u or v.

The argument is identical to the general splitter/endpoint implication in [the ten-vertex barrier](bull-template-module-barrier-agent48.md); we give the new exhaustive finite certificate, with all conditions checked directly. The [standard-library script](../sims/leafstar_agent48.py) verifies both seven-vertex bases and all ten positions of the leaf/star, and independently tests the following gates.

There are 23 allowed adjacency profiles on either base. With vertex 5 the leaf, 6 the star, bit i for adjacency to i, the profile lists are

    t=0: 0 1 18 30 32 33 50 51 62 63 65 69 71 73 74 78 84 89 92 94 97 126 127
    t=1: 0 1 30 32 33 50 51 62 63 65 69 71 73 74 78 84 89 92 94 97 115 126 127

For each i in D, duplicate i with either internal adjacency bit. Assume a splitter sees i and not its duplicate (exchange copies if necessary). Its profile and the profile with bit i toggled must be in the allowed list. Exactly two possible oriented profiles satisfy these conditions, and checking all five-subsets of the resulting nine-vertex graph leaves only the clone. The survivor is 71,78,92,89 for i=1,2,3,4 respectively, for both t and both internal bits. Thus no nonclone can split a clone pair. The four rows are pairwise distinguishable away from the endpoints, so the modules are disjoint.

For each uv in T the base toggle is safe. Every new bull after a toggle must use u,v and at most three exterior vertices. The script enumerates all unordered multisets of k allowed profiles and all mutual edges, for k=1,2,3, then checks bull-freeness and every witness using exactly those k exterior vertices. The valid-extension counts are 23,343,4434 for both t. Every bull-producing toggle on T uses an endpoint clone. More precisely, the minimal sets of cloned labels in D in these witnesses are exactly {u} and {v}. The mask encoding is explained in the earlier manuscript; this script uses the same elementary finite case distinction with no external solver. One-exterior five-sets are checked when the profile list is made; all other five-sets are checked in the extension census. No extension of an arbitrary larger graph is missed: restrict it to the base plus the vertices of the witness.

Since every pair in T must be blocked in a saturated extension, the labels with nontrivial M_i form a vertex cover of K_(2,2), hence at least two. The bull is prime, so each nontrivial proper module of a saturated graph is itself saturated: a bull newly created by a flip within a module must be wholly within that module, because its intersection with the module cannot be a proper nontrivial module of the bull. This yields the order lower bound and excludes both S_t from all prime saturated hosts.

## 2. Small hosts: exact exclusion through order eight

No saturated graph on 2,3,4 vertices can produce a five-vertex bull. For n>=5 a saturated host has an edge (the empty graph cannot be saturated); deleting that edge gives an induced bull. Hence up to vertex relabeling it contains one of the three five-vertex seeds B+04, B+23, B+34, where B has edges 01,02,12,03,14. These represent all five nonedges of B under the swap (0 1)(3 4). Place the seed on the first five labels. Extend by all adjacency masks of each new vertex, pruning only when a newly completed five-set is a bull. For every retained graph, mark a pair as blocked if some five-set containing it is one toggle away from a bull at that pair. Saturation is exactly all pairs marked. This is exhaustive labeled generation with a seed normalization, not heuristic graph sampling.

The three seeds yield the following retained counts at successive orders 5,6,7,8:

| seed | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|
| B+04 | 1 | 22 | 726 | 30,944 |
| B+23 | 1 | 25 | 856 | 36,752 |
| B+34 | 1 | 23 | 742 | 30,562 |

None is saturated. The script verifies this directly, including the seed graphs themselves.

## 3. Application of the structural theorem

Chudnovsky's strengthened non-elementary decomposition, as stated in Chudnovsky, Cook, Davies and Oum, *Reuniting chi-boundedness with polynomial chi-boundedness*, arXiv:2310.11167 (27 May 2025 revision), Theorem 7.15 and Observation 7.14, says that a non-elementary bull-free trigraph either has at most eight vertices (the T0 alternative for it or its complement), has a homogeneous set, or contains an induced 5-hole with both a leaf and a star. This statement applies to ordinary finite graphs, which are trigraphs with no switchable pairs. The theorem is cited as an external structural result, not re-proved or claimed to be a new decomposition.

A minimum-order nontrivial finite bull-saturated host is prime by the module restriction argument, and has order greater than eight by Section 2. If non-elementary it must therefore contain the 5-hole with leaf and star. Section 1 shows that this forces a smaller nontrivial saturated module, contradiction. Thus the host is elementary.

This eliminates the complete non-elementary branch of the finite bull problem. The remaining branch is elementary prime bull-free graphs, in particular the basic T1/complement classes and homogeneous-pair alternatives in Theorem 7.12 of the same source. The leaf-star obstruction is also independently useful for any size of extension.

Sources: https://arxiv.org/abs/2310.11167 ; https://web.math.princeton.edu/~mchudnov/Pollyanna.pdf (pp. 19–20, text retrieved 2026-12-13; screenshot retrieval failed); JCTB 176 (2026), 30–73, DOI 10.1016/j.jctb.2025.08.002. Original finite saturation question: Bonamy et al., https://arxiv.org/abs/2506.08810, journal Problem 8.1. No claim of solving Problem 8.1 or even proving bull nonexistence, and no verified-original count change.
