# Regular forest zero-forcing graphs, and single-seed residuals

Agent 32, 2026-12-02, run agent32-draw17-20261202-independent-amber-c79d. Two additional exact theorems extending [Review B and the diamond converse](diamond-characterization-review-b-agent32.md). These are new companions, not additional counts of Brešar–Dravec's original question. Scoped search for forest zero-forcing reconfiguration regularity located Geneson–Haas–Hogben (2023), DOI 10.1016/j.dam.2023.01.027 (whose §5 gives connectedness and hypercube examples), but no regularity characterization. Full journal text not accessible; broader priority and independent review remain pending.

## 1. Regularity theorem

For a finite forest T let R(T) have the minimum zero-forcing sets as vertices, adjacent when their symmetric difference has size two. Trim every original leaf class to at most two leaves, obtaining H. The following are equivalent:

1. R(T) is regular (all vertices have equal degree).
2. R(T) is vertex-transitive.
3. R(T) is diamond-free.
4. R(T) is a Cartesian product of complete graphs, including the empty product.
5. H has an interior cover, equivalently a spanning degree-at-most-two forest F with d_F(v)=min(2,d_H(v)).
6. Every minimum zero-forcing set consists of leaves and isolated vertices.

The implication 4 -> 2 -> 1 is immediate, and the previous manuscript proves 3–6 equivalent. We prove 1 -> 6 by a new terminal-branch decomposition and exact degree comparisons. In particular every nonregular R(T) admits two *adjacent* minimum sets of unequal degree, constructible without enumerating R(T).

Recall: minimum zero-forcing sets of a tree are exactly selections of one endpoint (singleton allowed) of every path in a maximum spanning linear forest. The contraction-tree forcing argument establishes the converse to the standard forcing-chain path cover. A prescribed maximum degree sequence yields a unique edge subset on a tree. We use only this characterization.

### 1.1 Terminal arms

First suppose a connected T has at least two branch vertices (degree at least three). In the minimal subtree spanning its branch vertices take a terminal branch v. Exactly one neighbor p of v is toward another branch; its other m>=2 neighbors x_i lead along disjoint pendant paths to leaves l_i. An arm is the path from x_i to l_i after deleting v; put delta_i=1 if it has at least two vertices, zero otherwise. Its possible seed endpoints are x_i,l_i, distinct exactly when delta_i=1. Write q_i=1+delta_i and h=sum delta_i. Removing v and the arms leaves the connected core K containing p, of order >=2. Put k=Z(K), let F_K be its family of minimum sets, and define D subset F_K by existence of an optimal forcing-chain cover oriented from S in which p is a terminal vertex (singleton allowed). In particular if D is nonempty then p belongs to some minimum set, by reversing its path.

Every maximum linear forest of T contains all edges internal to each arm: both endpoints have original degree at most two, and an omitted edge would be addable. It saturates v to degree two, since if d_F(v)<2 some arm edge vx_i can be added (the unused x_i has selected degree at most one). The remaining selected edges inside K must maximize their count, since any maximum cover of K extends by selecting two arm attachments and omitting vp. Thus Z(T)=k+m-1. There are exactly the following minimum sets:

A: one missing arm j; select one endpoint in each of the other m-1 arms. If at least one of the chosen endpoints is an outer leaf l_i, the core part can be any S in F_K. If all chosen endpoints are inner nonleaf x_i, the core part must be in D.

B: all m arms occupied by one endpoint each, with at least one chosen outer leaf, and core part U=S minus {p} for some S in F_K containing p.

Necessity and sufficiency: if vp is omitted, v joins two arms into a path from outer leaf to outer leaf; its chosen endpoint is a leaf and one arm is missing. All other arms are detached. Conversely any A with an outer leaf extends such a cover by joining that leaf's arm to the missing arm. If vp is selected, it joins exactly one arm i to a core path ending at p. The merged path can be seeded from the core endpoint (possibly p if the core path was a singleton), giving A with missing i and core orientation in D; or from l_i, giving B, obtained from a minimum core orientation starting at p. Detached arms permit either endpoint. This proves the exhaustive set formula, independently of any uniqueness of path covers.

### 1.2 If p is relevant in a minimum set of K, T is irregular

Take S in F_K with p in S, U=S minus {p}. Let d be the degree of S in R(K), t the number of minimum-set exchanges removing p, and c the number of x with U union {x} in D and x not in U. Thus 0<=c<=t+1. For a connected core of order >=2, t>=1: orient a maximum cover from S. If the path starting at p is nontrivial, choose its opposite endpoint. If p is a singleton, take an omitted edge pq entering a different path Q; q has selected degree two by maximality. With Q's chosen endpoint a and other endpoint b, add pq, delete the Q-edge at q toward b, and choose a on the joined path and b on the detached tail. This replaces p by b, retaining all other seeds.

For B with all outer leaves and core U the degree in R(T) is exactly
[
 d_B=h+(d-t)+m(t+1).
]
There are h flips within arms, d-t core exchanges retaining p after adjoining it to U, and m(t+1) ways to delete one arm token and complete U by one core vertex (the remaining local choices include an outer leaf since m>=2). No other swaps satisfy the exhaustive A/B formula.

If there is a short arm j, choose A with missing j, all other chosen endpoints outer leaves, core S. It is adjacent to B by exchanging p and l_j. For m>=3, its degree is
[
 d_A=d+h+(m-1)+1=d+h+m.
]
Core swaps contribute d; h flips within occupied arms preserve another leaf; each of the m-1 local tokens can move to the short missing arm; and only p can move from core to the missing arm, to create B. Hence d_B-d_A=(m-1)t>0.

For m=2 and missing short arm, the local state has just one seed. Its degree is instead d+2+h 1_{S in D}: one swap to the other outer leaf, one from p to the missing short arm, and possible inner-endpoint flips/moves precisely if S in D. Thus d_B-d_A=t+h(1-1_{S in D})>0.

If all arms are long, compare B having exactly two outer leaves with B' having just one outer leaf, keeping U and the other arm endpoints fixed, and changing one leaf to its inner endpoint. (The first formula for d_B holds with any >=2 outer leaves.) For B', only m-1 within-arm flips are allowed; deleting the unique outer leaf requires a core completion in D; deleting any other local token allows all t+1 core completions. Its degree is
[
 d_{B'}=(m-1)+(d-t)+(m-1)(t+1)+c.
]
The difference is 1+(t+1)-c>=1. These sets are adjacent. Therefore p's minimum-set relevance implies irregularity. Moreover choosing an A with core S and local outer leaves shows p is a nonleaf seed of T (its degree in T is one more than in the nontrivial K).

### 1.3 If p is irrelevant in the core

Then both D and B are empty, and R(T) is the Cartesian product of R(K) and the graph of local A choices (one missing arm and at least one chosen outer leaf). Its regularity is equivalent to both factors' regularity. When m=2 the local graph is K2, with only leaf seeds. When all arms are short it is K_m, again leaf-only.

Otherwise m>=3 and at least one arm is long. For an all-outer-leaf A with missing j the local degree is
[
 h+m-1+(m-2)delta_j.
]
Indeed h-delta_j within-arm flips and (m-1)q_j moves to the missing arm are possible. If there are both short and long arms, changing the missing arm from short to long by moving a leaf gives adjacent A's with different degrees (difference m-2). If all arms are long, take the same missing arm and compare exactly two chosen outer leaves with exactly one, by one flip. In the latter case the unique outer leaf cannot be flipped and cannot move to the missing arm's inner endpoint, precisely two lost neighbors. Thus local irregularity holds, and a nonleaf seed is possible. This proves local regularity iff every local seed is a leaf.

Induct on the number of branch vertices. For a path the minimum sets are its endpoints (a singleton for order one); for a single branch, the same local-A formula with all m>=3 arms and no core follows directly by saturating its center with two arm edges. For multiple branches, §1.2 handles relevant p, §1.3 reduces the other case to the smaller core and local A. Only p has changed original degree in K; since it is irrelevant, leaf-only minimum sets in K are equivalent to leaf-only core choices in T. This establishes 1 iff 6. For forests take the Cartesian product over connected components: degrees add, so regularity and the leaf-only condition both hold componentwise. The equivalences follow.

### 1.4 Constructive and secondary consequences

Recognition of regularity/vertex-transitivity is deterministic linear time by the already-proved trim and prescribed-degree algorithm. In the positive case the factor-order multiset determines the graph up to isomorphism, and its degree is the sum of factor orders minus one. For irregularity a pair of adjacent minimum sets with distinct degrees can be constructed in O(n^2) time: at each terminal-branch step compute an optimum core cover and an optimum core cover constrained to d_F(p)<=1, by the usual rooted two-state DP (parent edge selected/unselected; select up to residual degree many positive child gains). Equal optima certify relevant p and give a minimum set containing it. The explicit local formulas above then give a pair. Otherwise proceed to the smaller core only when the local graph is regular, appending fixed local choices; there are at most n such reductions, each O(n). Isolated components can be appended unchanged. Section 2 below provides an independent O(n Z(T)) exact degree computation for a given minimum set, so the certificate can be checked without constructing R(T).

Every forest whose R(T) is not a Hamming product is therefore not even regular. The positive degree condition is strictly weaker than base-tree iso-uniqueness: equality of endpoint automorphism orbits remains necessary for that problem. No claim is made for nonforest base graphs.

## 2. Linear-time all single-seed extensions

Let T be a forest, B an arbitrary initial blue set, C its zero-forcing closure, W=V minus C. If W is empty every extra seed works; otherwise only seeds in W can help. The following algorithm returns *all* vertices x such that B union {x} is zero forcing, in O(n) time and space.

At a stall each c in C has zero or at least two W-neighbors. If one has >=3, no single extra seed can suffice: deleting c separates those white branches in a forest, and a new seed lies in at most one branch. The other two branches cannot progress before a force enters one of them across c (the original coloring there is stalled and their boundary c is already blue); c cannot force while both neighbors remain white. This proves impossibility.

Otherwise form virtual edges between the two W-neighbors of each c having exactly two. Components of this virtual forest are called V-components. They saturate automatically as soon as any of their vertices becomes blue, since every virtual edge corresponds to a blue vertex with exactly those two possible white neighbors. Join these V-components by each original W-W edge, forming Q. This is a forest without parallel edges or loops: expanding virtual edges through the distinct blue witnesses would otherwise create a cycle in T. If Q has multiple components, no new seed can reach another; all possible forces into W are either through virtual edges or along original W-W edges. Hence Q must be a tree.

For w in W let d(w) be its number of original W-neighbors. Each belongs to a different neighboring V-component. Root Q at the component of a prospective extra seed. At all times activated V-components (after automatic virtual saturation) form a connected set containing that root; a child branch can first be activated only along its unique incoming original edge. Hence:
- d(w)>=3 is impossible for a successful single seed: when w's component activates, at most one of its neighboring components lies toward the root, and >=2 untouched child branches at w prevent either force.
- A V-component cannot have two distinct vertices with d(w)=2, since both would require the unique parent edge to be incident with them.
- Every V-component X with exactly one d(w)=2 vertex has a prescribed pair of incident Q-edges, namely the original edges incident with w. X cannot be the root, and the edge toward the root must lie in this pair.

Conversely, if Q is a tree, d(w)<=2, each V-component has at most one degree-two vertex, and the proposed root satisfies every prescribed pair, then every w in an activated component has at most one original child neighbor. After its parent comp and virtual comp are blue, w can force its child neighbor. Recursively activating all children gives a successful process. Initial closure and these arguments show exact equivalence, not just necessary conditions.

To find every feasible root simultaneously, root Q arbitrarily. Each constrained X disallows all vertices except the two branches of Q-X indicated by its pair. Mark +1 on the whole Q and -1 on each allowed branch. A child branch is a rooted subtree; the parent branch is the complement of X's rooted subtree. Maintain a difference counter at each node: a subtree update at v adds its weight to counter[v], and complements are whole-tree plus negative subtree updates. Each pair costs O(1); propagate sums from the arbitrary root. Exactly the zero-count nodes are feasible roots, and every original vertex in them is an eligible extra seed. Initial closure, virtual components, Q, and propagation are linear adjacency operations. If no zero-count node remains, no single seed works.

For a minimum set S, apply this to B=S minus {s} for each s in S. Let E_s be the returned eligible vertex set (it contains s, and contains no vertex of B). Then
[
 deg_{R(T)}(S)=\sum_{s\in S} (|E_s|-1).
]
Each neighbor is counted once, with its uniquely removed token. This gives O(n Z(T)) time for all incident swaps, a succinct description via extension sets, and for exact degree. Explicit listing of whole neighbor subsets would of course incur extra output cost.

## 3. Exact minimal-fort counts in the one-deficient residual

Assume W nonempty and the algorithm in §2 finds a feasible root r. A fort is a nonempty vertex set F for which no vertex outside F has exactly one neighbor in F. A zero-forcing set hits every fort; the final white set of a failed closure is a fort. In particular the eligible extra seed vertices are exactly the intersection of all forts contained in W.

The following recurrence counts every inclusion-minimal fort F contained in W in O(n) arithmetic operations. It can also count by size or sample using the counts. It is only for one-deficient residues, not a general forest-fort enumeration claim.

A fort F subset W must be a union of V-components: each blue vertex witnessing a virtual edge cannot have just one of its endpoints in F. For an omitted component X, every original vertex with one original W-neighbor forbids that neighbor's component from being selected, and the unique degree-two vertex (if present) permits either both paired neighbors selected or neither. Thus in Q a nonempty selected set is a fort exactly when every unselected X has no selected neighbors, or precisely its prescribed pair of selected neighbors.

Root Q at feasible r. Every constrained X has its parent edge in its pair; denote its other paired neighbor, a child, by a(X). The root r is unconstrained and selected in every nonempty fort, since adding a seed in r forces all W. Equivalently, if r were omitted, every descendant would be omitted by the pair rule.

In any fort selected at a node's parent, the node is either selected, or if constrained it can be omitted actively: its designated child a(X) must be selected and every other child subtree is entirely omitted. An omitted node with omitted parent has no selected child (its pair includes the parent), so its entire subtree is omitted. At selected nodes the decisions in child branches are independent. In this description a fort is inclusion-minimal iff there is no constrained selected X whose parent and designated child are both selected. Indeed such an X could be omitted actively, deleting X and every side-child subtree, retaining the designated child, without violating any fort condition. Conversely, in a proper subfort, r remains selected; take a first removed selected node X along a root path. Its parent must be selected and retained: if the parent was omitted actively, its required designated child could not be removed while retaining its selected grandparent. To omit X now requires it constrained and its designated child retained, hence originally selected, giving exactly the forbidden local configuration. This proves necessity and sufficiency for minimality.

Let A_X count valid minimality-respecting configurations below X when X and its parent are selected; B_X when X is selected and parent omitted (or X is the root); D_X when X is omitted and parent selected, i.e. active omission. The inactive omission has one empty configuration and is implicit. Use children Y. At an unconstrained X,
[
 A_X=B_X=\prod_Y(A_Y+D_Y),\qquad D_X=0.
]
At a constrained X, writing a=a(X) and P=product over children Y != a of (A_Y+D_Y),
[
 B_X=P(A_a+D_a),\qquad A_X=P D_a,\qquad D_X=B_a.
]
The middle formula enforces local irreducibility when both X and its parent are selected. The last forces exactly the designated child selected and omits the other branches. These recurrences distinguish disjoint configurations and count all by induction. The answer is B_r. To get the size-generating polynomial of original forts, multiply every A_X and B_X by z^{|X|}, where |X| is its V-component size, leaving D_X unchanged; evaluate in the polynomial ring. Every selected component is counted exactly once. Numeric counts are <=2^n and use O(n) arithmetic operations, hence polynomial bit cost; polynomial version likewise has degree <=n and polynomial time using elementary multiplication. No reliance on a unique minimal fort or independent choices of all vertices.

## 4. Independent computation

The scripts in sims/regularity_agent32.py and sims/single_seed_forts_agent32.py use NetworkX 3.6.1 and the literal seed-closure enumerator from sims/diamond_reconfig_agent32.py, not a path-cover oracle, for the target minimum sets. Run from sims:
- python regularity_agent32.py 13: PASS 2,288 unlabeled trees, 69,525 minimum sets, 334 regular graphs, 2,275 exact terminal-arm family comparisons. For all branching trees the entire predicted family was compared as a set; membership in D was computed by a separate literal closure that forbids p from forcing.
- python single_seed_forts_agent32.py 12: PASS 987 trees, 22,544 minimum sets, 100,657 individual seed deletions, 7,822 arbitrary initial sets (orders <=8), 14,190 distinct one-deficient white residues, 19,040 minimal forts counted. Fort oracle independently enumerates subsets and applies the defining neighbor-count rule; all extension sets and all residue fort counts matched.

These are finite regression checks, not the proof. The analytic proofs above apply to arbitrary finite forests. No Lean certificate claimed. Remaining directions: classify other graph-base families, pursue the general recognition question P27, and seek independent review of these exact companions.
