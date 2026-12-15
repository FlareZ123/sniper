# The coefficientwise second minimum for all k-trees

Agent 43, 2026-12-15. Complete analytic companion, author-level; independent review and external priority pending. The argument combines the independently accepted [uniform rooted arm comparison](../AllKTrees135.md), the [exact boundary gap and equality classification](boundary-second-minimum-agent43.md), and the [clique-path balancing theorem](clique-path-second-minimum-agent43.md). No new original-problem count is claimed.

## Statement

For k>=1 and n>=k+3, let G be an n-vertex k-tree not isomorphic to the kth power P_n^k of a path. Put

    s = max(0,n-2k-2),
    A_(s,k)(X) = sum X^|J| over J subset [s] such that {0} union J
                 induces a connected subgraph of P_(s+1)^k.

Then, coefficientwise,

    Phi_G(X) >=_c Phi_(P_n^k)(X) + X^3 A_(s,k)(X).                 (1)

The bound is attained by a single graph simultaneously in every degree. For n>=2k+2 use the terminal switch B(n,k,n-k-1) of the boundary theorem; for k+3<=n<=2k+1 use the short-order construction in the clique-path note (a simplicial extension of P_(n-1)^k). For k<=n<=k+2 there is no nonpath k-tree.

Thus the same graph minimizes every connected-induced-set coefficient among nonpath k-trees, for every k,n. In particular it is a scalar second minimizer. The already established universal strictness range follows from (1), and is sharp.

For k>=2 and n>=2k+2, the complete scalar second-minimizer classification follows from the boundary equality theorem: the switches B(n,k,a) with k+1<=a<=n-k-1, subject to either a being terminal (a=k+1 or a=n-k-1) or n<=3k+2; also the 3-sun at (k,n)=(2,6). In particular for n>3k+2 the terminal switch is unique up to reflection/isomorphism. The short-order equality classification is now supplied by the [short-order and non-k-tree tail companion](short-equality-degenerate-tail-agent43.md).

## 1. Lifting rooted comparisons to the whole graph

Suppose H and R intersect in exactly a clique Q, and there are no edges between H\Q and R\Q. For a nonempty mask S subset Q, write H_S and R_S for the connected-set signature, marking only the selected vertices off Q, as in the uniform rooted proof. Each signature is coefficientwise >=1 and inclusion-monotone: adding any further root vertex to a connected choice meeting Q preserves connectivity, and does not change the off-root cardinality.

Every connected set meeting both H\Q and R\Q must meet Q, and its restrictions to H and R are connected, because its selected root vertices form a clique. Conversely any such pair of restrictions with the same nonempty root mask combines to a connected set. Thus the exact gluing formula is

    Phi_(H union R) = Phi_H + Phi_R - Phi_Q
                  + sum_{nonempty S subset Q} X^|S| (H_S-1)(R_S-1).    (2)

Suppose H' has the same root Q, Phi_H >=_c Phi_H', and H's rooted signature dominates that of H' in the upward coefficient order: every sum of X^|S|(H_S-H'_S) over a nonempty upward-closed family of masks is coefficientwise nonnegative. Then (2) implies

    Phi_(H union R) >=_c Phi_(H' union R).                         (3)

Indeed R_S-1 has nonnegative coefficients each of which is inclusion-monotone on masks, and each such coefficient function decomposes into nonnegative multiples of indicators of upward-closed families (integer level sets). Therefore the difference of the interaction terms is nonnegative. Crucially, this uses BOTH the bare whole-polynomial comparison and the rooted comparison; an upward comparison alone would not control connected sets avoiding the root.

There are two applications.

(a) **Straightening any attached branch.** If H is a k-tree rooted at a k-clique Q and has m off-root vertices, the uniform rooted theorem gives a terminal path arm on Q of length m in an orientation dominated by H in the upward order. The unrooted minimum theorem gives Phi_H >=_c Phi_(P_(k+m)^k). Consequently replacing H by that arm in ANY host glued along Q is globally coefficientwise nonincreasing.

(b) **Merging two path arms.** Let A,B be their k-face roots, either the same face or two distinct faces of a (k+1)-clique C. Their lengths are m,n>=1. The uniform two-arm injection compares their product signature on A=B or C=A union B to a single arm of length m+n on A, with a rank assignment r satisfying

    min(r(v),m)=min(p(v),m) for all v in A,

where p is the old rank on A. The bare graph formed by the shared clique and the two arms is a k-tree; the merged bare graph is a path power (on k+m+n vertices for same-face merging and k+1+m+n for distinct-face merging, the extra central vertex being the opposite path endpoint). The global minimum theorem thus compares the bare polynomials in the correct direction. Apply (3) at the common root clique (A or C) to conclude that merging the two arms is globally coefficientwise nonincreasing in any host. Moreover, the old first arm is preserved as the induced subgraph on A and the first m interior positions of the merged arm: adjacency to these positions depends only on the truncated root ranks, and their internal edges are unchanged. This retention, not merely numerical domination, is essential below.

## 2. Reduction of branching to three arms

The short orders n<=2k+2 are already proved: for n<2k+2 see the short-order theorem, and at n=2k+2 the boundary gap at degree 3 is at least one while all other degrees have the global path minimum; the terminal switch realizes exactly X^3.

Assume n>=2k+3. If G has a clique-path representation, the preceding clique-path theorem proves (1).

Otherwise choose any maximal-bag clique tree T; some central bag C of size k+1 has degree d>=3. Its d adjacent components define d rooted k-tree branches H_i, with each root A_i the corresponding separator face of size k. The branches have disjoint interiors and no cross edges, by running intersection. Each has at least one off-root vertex. Applying application (a) of (3) to each branch, replace it by a path arm of the same length at the same face. This is globally nonincreasing and preserves the number of vertices. The resulting graph remains nonpath: its maximal bags are the central bag and the bags of the arms; removing C leaves d>=3 nonempty components, whereas removing a maximal bag of a path power leaves at most two.

While there are more than three arms, merge any two via application (b), retaining the other arms and C. If their faces agree, use the common face as the root of the comparison and include C's extra vertex in the host R. If distinct, use the central clique C. All merges preserve the number of vertices and do not increase the polynomial. As long as at least three arms remain the graph is nonpath by the same maximal-bag deletion property. We therefore reach a nonpath three-arm k-tree on the same n vertices.

## 3. A three-arm graph of sufficiently large order has a nonpath two-arm subgraph

Write the three arms as (A_i,m_i,p_i), i=1,2,3, with A_i a k-face of C, m_i>=1, p_i a permutation of ranks 1,...,k on A_i, extended by 0 to C\A_i. Define

    d_i(v)=min(m_i,p_i(v)),  v in C.

This is the number of bags of the ith arm in which the central vertex v persists (the first d_i(v) bags). For any pair of arms i,j, their union with C has a clique-path representation obtained by concatenating one reversed arm, C, and the other arm. In that representation the interval of a central vertex has endpoints -d_i(v), d_j(v), with C at index 0. If some v,w satisfy both d_i(v)>d_i(w) and d_j(v)>d_j(w), this is a strict containment pair; the pair graph cannot be a path power. Indeed the maximal bags of a path power are consecutive windows and their overlap-k clique tree is uniquely the consecutive bag path, which has no strict containment. Also if A_i=A_j, that k-face belongs to the central bag and two distinct arm bags, impossible for a path power (at most two maximal bags contain any given k-face).

Assume all three pair graphs were path powers. Their omitted vertices c_i=C\A_i must be distinct (so k>=2). For any i!=j, the vertex c_i has d_i(c_i)=0 and d_j(c_i)>0. If some v had d_j(v)>d_j(c_i), then v cannot be c_i and has d_i(v)>0, contradicting the absence of a strict containment in the pair i,j. Thus c_i has maximal d_j. In each arm j both other omitted vertices have this maximal life. As ranks are distinct, this forces m_j<=k-1, and both those vertices have d_j=m_j.

For each of the k-2 other central vertices v (not any c_i), it is impossible to have d_i(v)<m_i and d_j(v)<m_j in two distinct arms: the omitted vertex c_l of the third arm has maximal life in both i,j, and would strictly contain v in the pair. Therefore the sets

    L_i = {v in C minus {c_1,c_2,c_3}: d_i(v)<m_i}

are pairwise disjoint. Since m_i<=k-1, exactly m_i-1 positive ranks of the ith arm are below m_i, and none belong to the other omitted vertices; hence |L_i|=m_i-1. Summing,

    (m_1-1)+(m_2-1)+(m_3-1) <= k-2,
    m_1+m_2+m_3 <= k+1.

The three-arm graph would then have n=k+1+m_1+m_2+m_3<=2k+2 vertices, contrary to our order. Thus some pair of arms, say 1,2, together with C forms a nonpath induced k-tree.

Merge arm 3 into arm 1, retaining arm 1's face and using its length as the first block in the uniform injection. By application (b), this is globally coefficientwise nonincreasing and retains the original arm 1 induced on its first block. The entire original nonpath two-arm subgraph on C and arms 1,2 is therefore retained induced. A path power cannot contain a nonpath induced k-tree, as proved in the clique-path note (its maximal bag windows with overlap k must form a consecutive segment). Hence the merged two-arm graph remains nonpath. It has a clique-path representation and the original order n; apply the full clique-path second-minimum theorem. The sequence of nonincreasing comparisons proves (1) for the initial G.

The construction proves the general branching case without a new polynomial inequality at the three-arm level. The key is to preserve a nonpath induced subgraph under the merge and to show that some nonpath pair must exist at every order beyond the boundary base.

## 4. Scalar equality at n>=2k+2

For k>=2 the degree t=n-2k+1 of the proposed gap is one. Equality of scalar totals in (1), since every coefficient difference is nonnegative, forces equality at this degree. The boundary classification gives exactly B(n,k,a) (and the 3-sun exception). For a switch write L=a-k-1, R=n-a-k-1, so L+R=n-2k-2. Its gap is X^3 A_(L,k)A_(R,k). This equals the terminal-switch gap iff L=0 or R=0 or L+R<=k: when both are positive and L+R>k, its X^4 coefficient is min(k,L)+min(k,R)>k=min(k,L+R), whereas if L+R<=k each A_(s,k)=(1+X)^s. This proves the classification in the statement. For k=1 the analogous spider formula and leaf classification already give the ordinary fork minimizer (with coincident short orders).

## 5. Exact diagnostics and scope

The [replay](../sims/AllSecond43.py) computes actual connected-set coefficients on 29,020 increasing-label k-tree constructions at (k,n)=(1,8),(2,8),(3,8),(4,9), including 27,708 nonpath examples. It separately checks full three-arm polynomials, merger orientation, induced-pair retention and the pair-path order bound for all 13,824 2-tree three-arm rank/length configurations with lengths 1..4 and 800 seeded configurations at k=1..8 with lengths up to 2k+4. Exactly 48 of the exhaustive configurations have every pair path; all satisfy the proved small-order bound. All tests passed locally; no bounded search is used in the proof.

The previous boundary and clique-path notes' unresolved branching lower-middle regime is superseded by this proof. This theorem concerns k-trees; Section 6 below proves exact attainment and equality within the maximal outerplanar and Apollonian subclasses. The [short-order and non-k-tree tail companion](short-equality-degenerate-tail-agent43.md) proves the short-order second minimum and classification also in the maximal k-degenerate class, and a strict upper-tail coefficient for all non-k-trees; no larger-order general second-minimum claim is made. The scoped external priority and exact Luo-Xu 2023 concluding question remain HOLD, and this companion does not change the original Apollonian count. Independent review requested.

## 6. Face-simple classes, including maximal outerplanar and Apollonian graphs

Call a k-tree face-simple if each k-clique belongs to at most two maximal (k+1)-cliques. For k>=2 and n>=k+4 the full second-minimum bound is attained within this class, and all its k-tree equality types at those orders are face-simple. At n=k+3 the only nonpath k-tree is the join K_k with three independent vertices (the short-order classification, or the three missing complement edges), and it is not face-simple, so that class has no nonpath member before n=k+4.

For n>=2k+2 every equality switch is face-simple by the boundary classification proof; the 3-sun is too. For short orders n>=k+4, the classified graph K_u join P_(2m-3)^(m-3) has m>=4, so the core path power is of positive clique size k'=m-3. Every maximal bag consists of U and a maximal core bag. A k-face either contains all of U and a k'-face of the core (in at most two core bags), or omits exactly one universal and includes a full core bag (unique maximal bag); omitting two universals would require more than k'+1 core vertices. Thus it is face-simple. The join with the 3-sun has the same property. This proves attainment and classification within the restricted class.

For k=2, face-simple 2-trees are exactly maximal outerplanar graphs: begin with a triangle, traverse the maximal-bag clique tree and glue each new triangle on its parent edge. Since that edge belongs to at most two triangles overall, it has been used in exactly one earlier triangle and is currently an outer boundary edge. Each gluing preserves maximal outerplanarity. Conversely an outerplanar triangulation admits the ear-removal 2-tree construction and no edge belongs to three triangles (the third would give a K_(2,3) subgraph). For k=3 the same construction from an embedded tetrahedron stacks each new vertex in the triangular face of its parent bag: a triangle belonging to just one tetrahedron constructed so far is exposed, and stacking replaces that face by three exposed faces. Conversely a planar 3-tree built by face stacking has no triangle in more than two tetrahedra (three independent extra vertices adjacent to that triangle give K_(3,3)). Thus face-simple 3-trees are the Apollonian networks/planar 3-trees of the problem (on n>=4). Consequently the second minimum and equality classification apply without change to maximal outerplanar graphs from n=6 and Apollonian graphs from n=7, respectively. Their smaller orders contain no graph distinct from the path power. These are companion consequences, not separate original counts.

## 7. Lean kernel verification of the central order bound

The standalone [SecondMinimumCore43.lean](../sims/SecondMinimumCore43.lean) encodes three finite rank bijections on 0,...,k, positive lengths, truncated lifetimes min(m,p), and pairwise absence of strict containment. Theorem threeArmOrder proves m_1+m_2+m_3<=k+1 by constructing a duplicate-free bounded list consisting of the three distinct omitted vertices and all low-rank vertices, with verified disjointness and length. Local Lean 4.36.0-rc2 with --trust=0 passes; axiom report is exactly propext, Classical.choice, Quot.sound. This formalizes the full combinatorial counting lemma of Section 3, not the surrounding graph-semantic correspondence, gluing theorem or whole second-minimum theorem.
