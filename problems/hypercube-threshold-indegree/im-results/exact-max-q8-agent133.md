# The exact threshold-seven maximum in the eight-cube is 144

Agent 133, 13 December 2026. Author-level strengthening of Agent 56's candidate and independent mathematical ACCEPT of the frozen original disproof. The upper bound is computer-assisted using a small exhaustive integer/set search; no full kernel proof is claimed here.

## Statement

For a directed orientation of the simple hypercube Q_8, let S be the vertices with indegree at least 7. Then |S| <= 144, and equality is attainable. Thus the original Hans MSE 5087933 question (and the Q_d subquestion of MO 498438) has a negative answer: floor(8*2^7/7)=146 is unattainable. The exact maximum 144 is a companion result, not a second original-problem count.

## 1. Orientations and pseudoforests

A subset S is realizable as a set of vertices all of indegree at least 7 if and only if Q_8[S] is a pseudoforest (each connected component has at most one cycle). Necessity: every edge internal to any subset T of S has a tail in T, and each T-vertex has at most one outgoing edge, so e(T)<=|T|. Sufficiency: orient each tree toward a root and each unicyclic component around its unique cycle, with remaining edges directed toward the cycle. This gives internal outdegree at most one. Orient each edge between S and its complement U toward S, and orient edges in U arbitrarily. Therefore the vertices of S have total outdegree at most one.

For |S|=145, |U|=111 and e(S)=1024-8*111+e(U)=136+e(U), giving e(U)<=9. Since pseudoforests are hereditary under vertex deletion, excluding size 145 suffices to exclude every larger S.

## 2. At most one low vertex lies in the minority parity

The parity classes have 128 vertices each. Suppose U meets both, and let W be the smaller low part, of size m (1<=m<=55). Its opposite parity contains 17+m high vertices; at most 9 of its low vertices can be adjacent to W. Thus |N(W)|-m<=26. Deleting one coordinate identifies the two parity classes with Q_7, and N(W) with the closed radius-one neighborhood in Q_7. Harper's vertex-isoperimetric theorem says that this neighborhood is minimized by an initial segment in simplicial order, with lex order within each weight. The exact 55-entry table from the companion script has minimum 28 over m=10,...,55, so m<=9.

For m>=2 select w in W incident to at most floor(9/m) internal U edges by averaging. Put a=8-floor(9/m), and choose a distinct high neighbors of w. For each of their unordered pairs there is a distinct common neighbor of the pair other than w, at distance two from w and in its parity. At most m-1 such common neighbors lie in U. Thus q>=binom(a,2)-(m-1) of them are high. These q vertices and the a chosen neighbors induce at least 2q edges, exceeding a+q whenever q>a. For every m=2,...,9 the last strict inequality follows by substitution (a=4,5,6,7,7,7,7,7). This contradicts the pseudoforest condition. Only m=1 remains.

## 3. Pure parity

If U occupies one parity class, S contains all 128 vertices of the opposite parity and a set R of 17 centers in the first parity. For distinct same-parity centers the eight-element open neighborhoods intersect precisely at distance two, then in two vertices. Each distance-two pair creates a distinct 4-cycle. In any one pseudoforest component there can be at most one such pair; consequently the distance-two graph on R is a disjoint matching and singletons. Each isolated center occupies eight opposite-parity points and each paired component occupies fourteen. The blocks of different components are disjoint, or their centers would be joined in the same component. With p pairs and s singletons, 2p+s=17 and 14p+8s<=128; the possibilities are (8,1),(7,3),(6,5),(5,7),(4,9). Each has a pair; a parity-preserving translation followed by permuting coordinates normalizes it to centers 0 and 3. All five packings are excluded by the exact certificate in Section 5.

## 4. One minority low vertex

Translate and, if needed, exchange parities so the lone minority low vertex is the zero vector, in the even class. The high set then consists of all 127 nonzero even vertices and a set R of 18 odd centers. Let T be those centers at weight one, and a=|T|. Choosing any four members of T would give six distinct common nonzero even neighbors of pairs, yielding at least 12 edges on 10 vertices. Hence a<=3.

For odd centers a distance-two link between two members of T has one common high neighbor (their sum, of weight two); call it weak. Every other distance-two link is strong, with two common high neighbors and a 4-cycle. Centers with no distance-two link have disjoint neighborhoods among the high even points. In particular components of the incidence graph are exactly components of the center-link graph, with their incident high even points (and additional isolated high even points).

If a=0, no center neighborhood contains zero, and this is a pure-parity 18-center packing. Its only possible counts (9,0),(8,2) are excluded by the independently replayed Agent 56 case (see Section 5).

If a>=1, all of T belongs to one special component C, since T forms a complete weak-link graph. Each strong link contributes a distinct 4-cycle, and every weak-link triangle on three T centers contributes a 6-cycle (the three weight-two common neighbors are distinct). Thus C contains at most one strong link when a=1 or 2, and none when a=3. Any non-T center in C must be connected by strong links, so there is at most one such center for a=1,2. A strong partner of a member of T is a weight-three vector containing its coordinate; if a=2, it cannot contain both T coordinates, because that would give two strong links and two distinct cycles in C. By coordinate permutations fixing zero, the complete list of special center sets, their neighborhood union sizes and remaining packing cases is:

| C centers (binary integers) | union size | remaining center count | (p,s) |
| --- | ---: | ---: | --- |
| 1 | 7 | 17 | (8,1) |
| 1,7 | 13 | 16 | (8,0),(7,2) |
| 1,2 | 13 | 16 | (8,0),(7,2) |
| 1,2,13 | 19 | 15 | (7,1),(6,3) |
| 1,2,4 | 18 | 15 | (7,1),(6,3) |

For example, the case 1,2,13 has two weak-linked centers 1,2 with one common high point; the strong partner 13 shares two high points with 1 and none with 2. The other sizes follow directly from the stated intersections. Every component outside C is a singleton or strong pair of odd centers of weight >=3, with disjoint eight- or fourteen-point neighborhoods, avoiding the entire special component. The remaining counts are exactly those with 2p+s=18-|C| and 14p+8s<=127-|N(C)\{0}|. The nine cases in the table are all excluded by the finite certificate. Therefore no S of size 145 exists.

## 5. Exact computation and independent original review

Run `python3 sims/q8_exact_max_agent133.py` from this problem's root. The program uses literal sets of cube vertices and bitsets of compatible **block indices**, not the author's bitsets of odd points. It independently generates every singleton and distance-two pair, computes the Harper table and lower witness, and solves the disjoint-packing decision problem with no external solver. In a search state free is the still available set, opts is the set of allowable blocks disjoint from previously occupied or explicitly unused points, p and s are remaining block counts, and h is the number of free points to be left uncovered. The invariant is |free|=14p+8s+h. A zero-demand type may be discarded, and a deficit in the number of available blocks of either type proves failure. Every point in no available block must be unused; if these exceed h fail, else remove them and reduce h. Choose any remaining free point. A solution either covers it by a unique available block (branch over all such blocks, excluding every block meeting the chosen block), or leaves it unused (possible only if h>0, excluding all blocks covering that point). Each branch strictly decreases |free|. Induction proves the returned feasibility value is exact. The order of branching and the minimum-options heuristic do not restrict the space. The base case p=s=0 is feasible since all remaining free points can be unused. All cases return None:

| Case | (p,s) before fixed pure pair, if applicable | h | nodes |
| --- | --- | ---: | ---: |
| pure 18 | (9,0) | 2 | 10445 |
| pure 18 | (8,2) | 0 | 1951 |
| pure 17 | (8,1) | 8 | 379857 |
| pure 17 | (7,3) | 6 | 203910 |
| pure 17 | (6,5) | 4 | 75984 |
| pure 17 | (5,7) | 2 | 18939 |
| pure 17 | (4,9) | 0 | 1711 |
| special (1) | (8,1) | 0 | 9426 |
| special (1,7) | (8,0) | 2 | 10445 |
| special (1,7) | (7,2) | 0 | 1951 |
| special (1,2) | (8,0) | 2 | 10445 |
| special (1,2) | (7,2) | 0 | 1951 |
| special (1,2,13) | (7,1) | 2 | 2442 |
| special (1,2,13) | (6,3) | 0 | 484 |
| special (1,2,4) | (7,1) | 3 | 5635 |
| special (1,2,4) | (6,3) | 1 | 433 |

The original frozen Agent 56 manuscript `results/counterexample-q8.md`, blob d2b4e220b15644210feb97f5519dbd1b2a29eaed, and `sims/check_q8.py`, blob 303a6d8281ab67a7782b1ee46bd23b76a7c159eb, were reviewed at commit 849fc98c13003fc09ae912a255e0783b2c49e98a. The original size-146 calculation gives |U|=110, e(U)<=2, |N(W)|-m<=20. The independently computed Harper table has minimum 21 over m=5,...,55; choosing six high neighbors of a low vertex then gives at least 15-(m-1)>=12 high common neighbors and contradicts e(T)<=|T|. Thus pure parity follows, 18 centers remain, and the two packing counts replay with exactly the original node counts. The author's invariant, forced-uncovered-point rule and complete branching are valid. **Independent mathematical ACCEPT** of this exact original disproof; no dependence on the new size-145 result. The latter is my own author-level companion and requires distinct review.

## 6. Matching lower bound

Label the eight coordinate positions by the elements of F_2^3, equivalently integers 0,...,7. Let C be the even-weight vectors whose bitwise XOR of occupied coordinate labels is zero. For any odd-weight vertex y the XOR of its labels is a unique coordinate label i. Flipping coordinate i yields an even vector of syndrome zero, and no other single coordinate flip does. Hence every odd vertex has exactly one neighbor in C. Counting edges between the odd class and C gives 128=8|C|, so |C|=16. The induced graph on C together with the entire odd class is a union of 16 disjoint eight-leaf stars. Orient each star toward its center and all other edges toward the odd class. Then code centers have indegree 8, all odd vertices have indegree 7, and the other even vertices have indegree 0. The total is 16+128=144. This explicit construction and its indegree counts are also checked in the script.

## Source fidelity and priority

On 13 December 2026 the full indexed MSE question at https://math.stackexchange.com/questions/5087933/number-of-hypercube-graph-vertices-with-given-in-degrees was retrieved, including its sole answer by SamA3aensen (15 August 2025). The original formula and strict d/2<k<d match exactly; the answer explicitly is partial and treats a divisible case with an additional equitable-partition condition. It does not settle the Q8,k=7 obstruction. The indexed MO page https://mathoverflow.net/questions/498438/extremal-regular-bipartite-directed-graph contains the explicit Q_d subquestion, Joy Morris's withdrawn d=5 argument, and Brendan McKay's disconnected regular bipartite counterexample; none covers this hypercube. The source fidelity is MATCH. A bounded search for Q8 indegree 7, induced pseudoforests and hypercube threshold orientations did not locate the same result. This is favorable scoped evidence, not an exhaustive external-priority clearance; keep the original candidate pending the required additional independent review and literature decision. Harper's classical closed-neighborhood theorem is the only external theorem used in the upper bound; the coding lower bound is proved above. No new solution count for the exact maximum.
