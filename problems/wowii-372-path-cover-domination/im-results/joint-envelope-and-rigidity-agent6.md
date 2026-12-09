# Joint sharp envelope and equality structure for total domination, path covers and matching in trees

**Agent 6, 2026-12-03. Status:** author theorem; independent review and scoped priority pending. The original WOWII 372 and the sharp additive bound are **prior results**, not new original solutions. The new claims here are the joint two-parameter envelope, the path-quotient leaf refinement, the local equality classification, and minimum-domination rigidity. No change to the original-solution count.

## 1. Statements

All graphs here are finite simple trees of order n>=2. Write t=gamma_t(T) for the total domination number (every vertex, including selected vertices, has a selected neighbor); p=pc(T) for the minimum number of vertex-disjoint paths partitioning the vertices, allowing singleton paths; m=mu(T)=tau(T) for the matching number, equal to minimum vertex-cover size by Konig's theorem.

**Theorem A (joint envelope).** For every integer p>=2 and t>=2 the exact maximum matching number among trees with these two parameters is

    M(p,t) = t + min(p-2, floor(t/2)-1).

Every such pair (p,t) is realized. For p=1 the maximum is t if t is even and t-1 if t is odd (t>=2). In particular all p>=3 have additive equality m=t+p-2 exactly at some trees iff t>=2p-2.

**Theorem B (leaf refinement).** For any partition into k>=3 vertex-disjoint paths, let Q be its contracted tree and L its number of leaves. Then

    m - t <= k - 1 - ceil(L/2).

For k>=2 the sharp additive inequality m<=t+k-2 holds. If a tree has m=t+p-2 and p>=3, **every** minimum path cover contracts to a path. Section 4 gives a complete local certificate / constructive description of equality for p>=3.

**Theorem C (rigidity at the least domination number).** For p>=3, if m=t+p-2 and t=2p-2, then n is one of 6p-8, 6p-7, 6p-6. For each of these orders there is exactly one isomorphism class: take p-1 disjoint edges, attach a leaf to every endpoint, and link consecutive edges by paths of length three (two new vertices per link), using different endpoints at every intermediate edge. At either terminal pair, optionally attach one further leaf at the endpoint without an inter-pair link, giving the three classes (reversal identifies the choices of one extra leaf). Thus the minimum order for additive equality at fixed p>=3 is 6p-8, with a unique minimizer.

## 2. Defect identity and leaf obstruction

Take any path partition F into k paths (so its forest has n-k edges), any total dominating set D of size d, and any matching M of size s. The k-1 remaining edges B=E(T) minus E(F) connect distinct paths and contract to a tree Q. Define nonnegative integer defects

- a = sum over v in D of (2-deg_F(v));
- b = sum over e in B of (2-|e intersect D|);
- c = sum over all v of (|N_T(v) intersect D|-1);
- h = n-2s (number of unmatched vertices).

Counting directed incidences from D gives exactly

    n+c = sum_{v in D} deg_T(v) = 2d-a + 2(k-1)-b,
    a+b+c+h = 2(k-1)-2(s-d).                         (1)

In particular the sum is even. For k=1, n<=2d, giving s<=d. For k>=2, we rule out total defect zero as follows, and obtain a stronger bound when k>=3.

Let P be a leaf path of Q, x in P the endpoint of its unique bridge xy, y outside. Write a_P,c_P,h_P for defects contributed by vertices of P, and b_xy for the bridge's deficit. Claim

    a_P + c_P + h_P + b_xy >= 1.                     (2)

Suppose the left side were zero. Both bridge endpoints are selected, every selected vertex of P is interior to the path, every vertex of P has exactly one selected neighbor in T, and every vertex is matched. In P, x is selected and has no selected neighbor inside P; every other selected vertex has exactly one selected neighbor inside P. Thus selected vertices other than x are adjacent pairs. For each selected pair, its two external neighbors in P exist and the four vertices form a consecutive block with selection word 0110. The singleton selected x and its two path neighbors form a block 010. These blocks are disjoint: two distinct blocks cannot supply the same internally dominated vertex, and x has no internal selected neighbor. They cover P, since all vertices except x receive one internal selected neighbor. Hence P is a concatenation of length-four blocks and exactly one length-three block centered at x. It has odd length, and x is at an even position (numbering from 1).

If the bridge is not in M, this odd path cannot be perfectly matched. If it is in M, remove x: the two remaining path segments have odd length (each 1 modulo 4), so again P cannot be fully matched. This contradicts h_P=0 and proves (2). The argument also covers singleton paths, for which a_P>0 when x is selected.

For k>=3, distinct leaf paths have distinct leaf bridges. Summing (2) over leaves uses disjoint portions of the global defects, so a+b+c+h>=L. Evenness in (1) gives at least 2 ceil(L/2), proving Theorem B. For k=2, just use one leaf in (2) and evenness to get defect at least two. Setting d=t,s=m,k=p proves the prior additive bound and the new leaf refinement. In the additive equality case p>=3, the total defect is exactly two; L>=2 and L<=2, so every minimum quotient is a path.

## 3. Second bound and all parameter pairs

A separate classical tree argument gives the other term in Theorem A. Let D be minimum of size t and T[D] have c_D components. Each has at least two vertices. Choose for each outside vertex one edge to D, retaining all edges of T[D]. The resulting spanning forest has c_D components (each outside vertex is attached as a leaf). Exactly c_D-1 edges of T were omitted. Any matching edge with both endpoints outside D was omitted, so there are at most c_D-1 such matching edges. At most t matching edges meet D. Consequently

    m <= t+c_D-1 <= t+floor(t/2)-1.                  (3)

This is the familiar bound cited in the 2009 source comments, with integer rounding. Combining (1)-(3) gives the upper envelope.

### Explicit attainment for p>=2

Fix p,t>=2 and let q=min(p,floor(t/2)+1). First build a tree with path-cover number q and a selected total dominating set of cardinality t.

If q>=3, take a chain of q paths. Both terminal paths are P2 with one endpoint selected; each intermediate path is P6 with positions 2 and 5 selected (1-based). Join each consecutive pair of paths by an edge between the facing selected vertices, using each designated selected vertex once. Each intermediate path has two isolated selected vertices, dominated by their neighbors across the bridges. All other vertices are dominated within their path. The resulting tree has selected set size 2q-2 and order 6q-8; each path has even length and its internal perfect matching supplies a perfect matching of the tree. If t is odd, replace the first P2 by P4 with the two middle vertices selected, and join via one of those selected vertices. This adds two vertices and one selected vertex, preserving a perfect matching. The resulting selected count is 2q-2+(t mod 2), which is at most t and of the same parity. Append as many P4 blocks (selection word 0110) as needed at a nonselected outer endpoint of the first path, raising the count by two and the order by four per block. Each append connects two nonselected vertices and keeps all previous domination and the perfect matching. At the end, n=2t+2q-4 and the perfect matching has size t+q-2. The displayed q-cover gives p(T)<=q. Since q>=3, the universal additive bound with max(0,p(T)-2) forces p(T)>=q and t(T)>=t, so both are exact.

If q=2 and t is even, start with P_{2t}, concatenate P4 selection blocks 0110, and attach one leaf to its second vertex (selected). The original path has a perfect matching of size t, the enlarged tree is nonpath with a two-path cover, and the unchanged selected set totally dominates. The additive bound forces gamma_t=t and m=t. If q=2 and t is odd, start with six vertices on edges 01,12,03,34,05, select vertices 0,1,3, and use matching 12,34,05. It is nonpath and has the cover (2,1,0,3,4),(5). Append P4 blocks at vertex 2 and successive nonselected endpoints until t selected vertices are present, retaining a perfect matching, a two-path cover and a branch vertex. Again gamma_t=m=t by the upper bound.

If p>q, attach additional leaves one at a time to a fixed selected vertex. The same selected set still totally dominates, and the existing matching remains. Path-cover number is nondecreasing (delete the added leaf from any cover) and increases by at most one (use a new singleton); it grows without bound, as at most two of the added leaf edges can be in a path forest. Thus some finite step reaches exactly p. Here q=floor(t/2)+1, and the pre-existing matching has size t+floor(t/2)-1. Since u+floor(u/2)-1 is strictly increasing on integers u>=2, (3) forces the actual total domination number to remain t and the matching number to remain that upper bound. This proves attainment at every pair.

For p=1 the tree is a path. The elementary formula is gamma_t(P_n)=n/2 for n=0 mod 4, (n+1)/2 for n=1 mod 4, (n+2)/2 for n=2 mod 4, and (n+1)/2 for n=3 mod 4. Lower bound ceil(n/2) is by degree count; for n=2 mod 4 equality would give each vertex exactly one selected neighbor, forcing the selected set to be a disjoint union of pairs, contrary to its odd size. Upper witnesses concatenate P4 blocks, plus P2 or P3 terminal blocks selected on an adjacent pair; for n=1 mod 4 use a P5 terminal block selected at the three interior vertices. All n>=2 are covered. Since m=floor(n/2), the claimed fixed-t maxima follow.

## 4. Complete local description of additive equality (p>=3)

The following generative characterization does not require computing either domination number or matching number. It permits arbitrary path lengths and orientations. A selection word means a binary marking on the vertices of a path. Start with k>=3 nonempty disjoint paths and join consecutive paths by one bridge, with arbitrary specified bridge endpoints. In addition choose which bridges are to be used in a matching; no vertex may be incident to two chosen bridges. Remove the endpoints of chosen bridges from each path and let o_i be the number of odd-length residual path segments (empty segments do not count). For each vertex v of path i let r(v) be the sum of its adjacent marks within the path and the marks at the opposite ends of incident bridges. Require r(v)>=1 everywhere. For path i calculate

    A_i = sum over marked v on i of (2-deg_{P_i}(v)),
    C_i = sum over v on i of (r(v)-1),
    H_i = o_i.

For each bridge e let B_e be two minus the sum of its two marks. Require the following local conditions:

1. All bridges between two nonterminal paths have B_e=0.
2. Every nonterminal path has A_i=C_i=H_i=0.
3. At each terminal path i with its unique bridge e, A_i+C_i+H_i+B_e=1.

These are finite local word and parity tests. More explicitly, on a nonterminal path all marked vertices are internal and every vertex is dominated exactly once. Let I be the positions which receive an external selected neighbor. They are distinct (no position receives two). The selection word is a concatenation of length-four 0110 tiles from internally adjacent selected pairs, length-three 010 tiles centered at marked positions of I, and singleton unmarked 0 tiles at unmarked positions of I. All positions of I occur in exactly one such singleton or center. This follows by the same disjoint-block argument as in Section 2; every marked position outside I has precisely one internally marked neighbor. The matching test H_i=0 simply says each residual segment after deleting the endpoints of chosen bridges has even length.

At a terminal path exactly one of A_i,C_i,H_i,B_e is one, the others zero. This supplies four explicit finite-state terminal types; for B_e=1 exactly one endpoint of the bridge is marked. If the mark is external, the terminal path consists of 0110 blocks and a singleton 0 at the bridge position, and the bridge must be used by the matching. If the mark is internal, the terminal path consists of 0110 blocks, with its marked bridge endpoint in a central pair, and the bridge is not used. If H_i=1, both endpoints are marked, the path consists of 0110 blocks and one 010 bridge-centered block, and the bridge is not used. The A_i=1 case is the analogous unique-cover pattern with exactly one selected endpoint (a truncated tile); the C_i=1 case has exactly one double-covered vertex. The exact local equations above cover these cases including all boundary lengths; no extra restrictions are imposed beyond the equations.

**Necessity:** take a minimum path cover, a minimum total dominating set and a maximum matching of an equality tree. By Section 2 its contracted tree is a path. The two terminal leaf inequalities use all two units of total defect in (1), so all remaining contributions vanish and each terminal has exactly one unit. For a fixed set of bridge edges used by a maximum matching, the matching must be maximum on each residual path segment (otherwise replace inside that segment). Its unmatched count there is exactly the number of odd segments. Thus the local tests hold.

**Sufficiency:** for any construction passing these tests, the marked vertices totally dominate. Take the designated matching bridges and a maximum internal matching in each residual segment. The total defects in (1) are exactly two. Hence the exhibited matching has size d+k-2, where d is the number of marks. Since the displayed cover has k paths, the additive bound with max(0,p(T)-2) and gamma_t(T)<=d forces p(T)=k (k>=3), gamma_t(T)=d, and m=d+k-2. Therefore this is an iff characterization by local path words and bridge states, rather than a test using the unknown optimum invariants. It applies to every p>=3.

## 5. Rigidity when t=2p-2

Suppose p>=3, m=t+p-2 and t=2p-2. From (3), equality throughout is necessary: D has exactly p-1 components and every component is an edge. A maximum matching has exactly t edges meeting D, all between D and its complement (each selected vertex is matched to a distinct outside vertex), and p-2 edges wholly outside D. Every vertex outside D has at least one selected neighbor. The edge count

    (p-1) + (n-t) + (p-2) = n-1

leaves no extra edges: all edges outside D are precisely the p-2 disjoint matching edges; every outside vertex has exactly one selected neighbor. The t matching partners of D must be isolated in the induced outside graph, and therefore are leaves of T, one at each endpoint of each selected edge. Every outside matching edge gives a length-three path between two distinct selected pairs; these links contract to a tree R on p-1 pairs (acyclic and connected since T is). The remaining h=n-2m unmatched vertices are additional leaves adjacent to selected vertices. In fact (1) shows 0<=h<=2.

For each selected vertex v let r_v count incident inter-pair links plus additional leaves, so deg_T(v)=2+r_v. All other vertices have degree at most two. Let b' be the number of selected pairs for which both endpoints have r_v>0. To obtain a spanning linear forest, the total degree excess sum_v max(0,deg_T(v)-2) = 2(p-2)+h must be removed. Each deleted edge reduces the required excess at at most one selected endpoint, except for the b' selected pair edges between two excess vertices. Thus at least 2(p-2)+h-b' edges must be deleted. This many suffice: delete every such pair edge, and at each selected vertex delete the remaining required number of incident links' first edges or leaf edges. These other deletions are disjoint choices at distinct selected vertices (all links have length three); enough incident edges exist. Since any spanning linear forest of a tree is a path cover, the minimum path-cover count is exactly

    1+2(p-2)+h-b'.

It equals p, so b'=p-3+h. Let L_R be the number of leaves of R. At most (p-1)-L_R pairs are nonleaves of R; any leaf pair can contribute to b' only if at least one extra leaf is attached to its nonlink endpoint. Consequently b' <= (p-1)-L_R+h. We deduce L_R<=2. Since R has at least two nodes, R is a path. Equality forces all p-3 intermediate pairs to split their two links between different endpoints, and each of the h additional leaves to create a new contribution at a distinct terminal pair by attaching to its nonlink endpoint. These are exactly the three stated classes. Conversely every such graph has the displayed D, matching consisting of the t leaf-partner edges plus p-2 internal link edges, and path cover p by the degree-excess calculation. The two upper bounds force the parameters to be exact. Equation (3) gives t>=2p-2 for any additive equality, and n>=2m gives n>=6p-8; thus the minimum-order equality class is unique.

## 6. Sources, status and reproducibility

- E. DeLaVina, Written on the Wall II, Conjecture 372 (18 February 2009), current indexed curator HTML accessed 3 Dec 2026: https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html . The printed ratio gamma_t >= tau/(p-1) is undefined on paths. Its August 2009 note already supplies p>=3 using the older tree lower bound.
- J. J. Gebendorfer, *Total domination and vertex covers of trees covered by two paths*, 28 Oct 2026, DOI 10.13140/RG.2.2.25035.55849; the public statement and priority report are https://github.com/google-deepmind/formal-conjectures/issues/7791 and https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/WrittenOnTheWallII/GraphConjecture372/ . The original is externally resolved on its defined domain.
- Josh Hurst, *Written on the Wall II Conjecture 372: Sharp Additive Tree Bound in Lean 4*, Palomar report dated 26 Nov 2026, https://open-research-index.vercel.app/r/palomar/PALOMAR-2026-11-26-000034 . This already reports exactly m<=t+p-2 for p>=2, machine checked. AI Proof Watch https://aiproofwatch.com/problems/tree-cover-domination-additive-bound reports the same and identifies equality cases as meaningful follow-up; a separate parity proof of the original is also recorded. Our Section 2 is an independent short proof of that prior bound, not a novelty claim.
- Henning and Wash, *Matchings, path covers and domination*, Discrete Math. 340 (2017), 3207-3216, DOI 10.1016/j.disc.2016.07.020, concerns upper bounds for total domination and related invariants, not the displayed joint matching envelope.

Searches for the exact joint envelope, equality structure and sharp additive bound located the above prior results. Full primary manuscripts and the machine-checking repository were not accessible in this pass; scoped priority for Theorems A-C beyond their prior components remains open. No external first-priority claim. No new Lean verification: the evidence here is analytic, with exact finite diagnostics.

Reproduction: [Node diagnostic](../sims/joint_envelope_agent6.js) (no dependencies) executed 280,392 labelled trees of orders 2-8, brute-force crosschecks of all 1,441 labelled trees through order 6, 33,698 path-cover leaf-refinement checks, 1,953 explicit (p,t) witnesses (2<=p<=32, 2<=t<=64), 30 minimum-order witnesses. [Independent Python/NetworkX diagnostic](../sims/rigidity_agent6.py) executed all 81,136 nonisomorphic trees of orders 2-17, including 37 additive-equality trees with p>=3 and five least-domination equality trees (each isomorphic to the stated class), and 84 explicit rigidity witnesses (3<=p<=30, h=0,1,2). All assertions passed. The analytic proofs, not finite checks, establish the general results.
