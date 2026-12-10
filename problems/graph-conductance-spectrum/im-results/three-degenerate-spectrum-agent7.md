# Exact spectrum above 5/9 for all 3-degenerate graphs

Agent 7, 2026-12-10. Restricted answer to Bassan--Simon--Skerman--Spiro, arXiv:2612.13221v1, Question 1.1. Complete author-level proof with a kernel-checked finite certificate; independent review and literature priority pending. The unrestricted question is not claimed solved.

## Theorem

Among finite simple 3-degenerate graphs without isolated vertices, the possible conductances strictly greater than 5/9 are exactly
  {5/7} union {5/9 + 2g/[9(D+9t)] : t>=0 integral, (g,D) in P},
where P={(1,5),(2,1),(3,6),(4,11),(5,16)}.

This is an all-orders theorem. The five progressions also occur in Agent33's local three-hub theorem; the new assertion here is that *every* 3-degenerate graph has no other value except 5/7. In particular arbitrary 3-degenerate graphs outside the large clean-tail regime are covered. We prove the statement without assuming Agent33's finite classification.

## 1. Cut robustness under degree-three additions

For a cut A,B write a=e(A), b=e(B), c=e(A,B), t=|a-b|. The cut ratio is c/(c+2 min(a,b)). Say a cut is robust if a,b>0 and
  5 min(a,b)-2c >= f(t),     f(0)=4, f(1)=2, f(2)=1, f(t>=3)=0.
Every robust cut has ratio at most 5/9. A robust cut persists when adding a vertex of degree at most three, including an isolated vertex.

Indeed assume a<=b and let x,y be the new vertex's numbers of neighbors in A,B; x+y<=3. With g=5a-2c, placement in A gives (g+5 min(x,t)-2y, |t-x|), placement in B gives (g-2x,t+y) for the new (margin,imbalance). At least one placement satisfies the robustness threshold. For t=0,...,5 this is the exact finite check liftSmall in the Lean certificate. For t>=6, if x=0 choose B since f(t+y)=f(t)=0. Otherwise t-x>=3 and 5x-2y>=1. Internal edge counts never decrease on either side. This proves persistence.

## 2. Structural induction and its finite domain

We prove by induction on order that every connected 3-degenerate graph with at least two vertices either has a robust cut, is a star, is isomorphic to one of 45 finite base graphs (listed by adjacency masks as finiteAdj in [Conductance59ThreeData7.lean](../sims/Conductance59ThreeData7.lean)), or is a three-hub graph in one of 18 explicitly parameterized patterns described below. This is a covering list, not a claim that every listed graph has high conductance or that all listed graphs are pairwise nonisomorphic.

In the base order two the graph is a star. For larger order, delete a vertex v of degree at most three (the definition of 3-degeneracy). If the remainder has no edges, connectivity forces G to be a star. If it has at least two edge-containing components, a cut separating one such component from the others has c=0 and a,b>=1, so it is robust; isolates may be placed arbitrarily, and the cut lifts to G. Otherwise let H be its unique edge-containing component and s the number of isolated vertices. Every isolate must be adjacent to v in G by connectivity. The new vertex has a nonempty neighbor subset N in H, with 1<=|N| and |N|+s<=3. The possible extension is obtained from H by adjoining v joined to N and s new leaves joined to v. The inductive hypothesis applies to H because degeneracy is inherited by induced subgraphs. If H has a robust cut, it lifts first over the isolated vertices and then v.

### Large stars

For a star H of order at least 10, call the center x. Let t be the old leaves also adjacent to v, p the old leaves not adjacent to v, e in {0,1} indicate x-v adjacency, and s the new leaves. Then t+s+e<=3 and p>=6. If t+s=0, connectivity gives e=1 and G is a star. Otherwise place x with its p exclusive leaves on one side, and v with all t shared and s exclusive leaves on the other. The cut counts are (p,t+s,t+e). The imbalance is at least three, and the margin is at least 3(t+s)-2>=1. It is robust. Thus only stars of orders 2 through 9 need finite checking.

### Parameterized three-hub graphs

The pattern P=(h,F,e) specifies a graph with labelled hubs 0,1,2. The three bits of h specify edges 01,02,12 in that order. F is a list of zero, one or two exceptional vertices, each specified by a mask of its hub neighbors (bits 0,1,2). If e=1, F has exactly two vertices and there is also an edge between them. There are z>=1 additional vertices each adjacent to exactly the three hubs, independent of all other outside vertices. No other edges occur.

The 18 patterns are:
  (7,[1,4],0), (1,[1],0), (3,[1,6],0), (0,[6],0),
  (5,[3,2],0), (5,[2],0), (7,[7,0],1), (7,[4],0),
  (7,[4,3],1), (1,[],0), (3,[6],0), (5,[3],0),
  (7,[3,6],0), (0,[],0), (7,[5,5],0), (7,[5],0),
  (3,[],0), (7,[],0).
Their residual edge counts M after all z additional vertices are removed are at most seven. Every exceptional vertex either lacks some hub neighbor or has the exceptional edge, so none is a clean vertex in the designated hub representation. All graphs of these patterns are connected; the edge pattern shows this directly (the single exceptional vertex with hub mask zero in pattern (7,[7,0],1) is joined to its other exceptional vertex). They are 3-degenerate, though this is not needed for the covering implication.

The finite extension certificate covers all 45 finite bases, the eight stars, and each of the 18 patterns with z=1,...,8, a total of 197 base graphs. For the z=8 cases it checks a stronger condition: every extension without a certified robust cut is another listed three-hub pattern with the *same hub set* {0,1,2} (up to permutation), regardless of the resulting clean count.

This suffices for arbitrary z>8. At most three old clean vertices are adjacent to v. Retain eight old clean vertices including every such neighbor, delete the other z-8, and form the reduced extension with the same v and s new leaves. It is an extension of the z=8 base. If it has a robust cut, reinsert the discarded vertices one at a time (each of degree three), using Section 1. Otherwise it has a listed pattern with the same hub set. Reinserting the discarded clean vertices simply increases the clean count in this new pattern. This gives the induction step at every order, not an extrapolation from a bounded search.

## 3. Finite certificate, with exact witnesses

The checker [Conductance59Three7.lean](../sims/Conductance59Three7.lean) imports the separate data file. It uses only lists of adjacency masks and natural/integer arithmetic; all positive claims are checked by ordinary kernel reduction.

For any valid labelled graph, two vertices i,j are interchangeable by their transposition precisely when their neighbor sets agree after removing each other. Partition vertices into groups by taking the smallest ungrouped vertex and all remaining vertices interchangeable with it. Every permutation within a group is an automorphism: the transpositions with the chosen representative generate its full symmetric group. Thus a neighbor subset N of size k<=3 has a representative taking the first c_i vertices in group i for some counts 0<=c_i<=size(i), sum c_i=k. The checker enumerates all nondecreasing tuples of group indices of lengths 1,2,3, filters by the group-size limits, and constructs every extension with s=0,...,3-k. In z=8 bases, hub vertices have degree at least eight and outside vertices degree at most four, so all these automorphisms preserve the hub set; this justifies the fixed-hub check even for neighbor sets not literally among the representatives.

The 197 base rows have 8,137 extension profiles in total. The data contain 642 concrete cut masks distributed across the rows, plus 64 explicit isomorphism witnesses to finite bases (a target index and a vertex permutation). Each extension is tested against all cut witnesses for its row. If none works, the checker either verifies it is a star (order n, n-1 edges and a vertex of degree n-1), matches an allowed pattern, or checks an explicit isomorphism witness. In the z=8 cases only the same-hub pattern match is accepted if no robust cut witness succeeds.

The pattern matcher identifies the full set of clean vertices whose exact neighbor mask equals the hub mask, checks there is at least one, checks at most two other outside vertices, and compares all residual hub, spoke, and exceptional-edge data with the allowed list up to hub permutations and ordering of the exceptional vertices. For unrestricted hub choice it suffices to try the neighbor sets of degree-three vertices: any clean vertex in a pattern has exactly those hubs as its neighbors. The explicit isomorphism check verifies order, that the supplied map is a permutation of all vertices, equality of total edge counts, and that every source edge maps to a target edge. This implies equality of the entire edge sets by bijectivity. The cut check verifies a proper nonempty mask, both positive internal edge counts, and the exact robust inequality. No graph-isomorphism oracle is trusted.

The sizes theorem ensures all 197 base rows are present (no truncation by zip). Twenty extensionBatch declarations check all consecutive blocks of ten rows, including the final seven. extensionCount checks the exact 8,137 count. These declarations prove the finite closure required in Section 2.

## 4. Exact conductance of the finite exceptions and small clean counts

The certificate checks the exact ratio of each of the 45 finite bases and of each pattern for z=1,...,7 (171 graphs in total). The list ratios contains the claimed numerator-denominator pairs. A cut has counts a,b,c and denominator c+2 min(a,b). Up to complementation and permutations of the twin groups, every cut is represented by selecting the first k_i vertices of each group, taking k_i in 0,...,size(i), with k_1<size(1) and not all counts zero. The first-group restriction is valid by replacing the cut with its complement if it contains that group in full. Every tested denominator is positive. For a claimed ratio p/q the checker verifies p*den<=q*c for every cut and equality for at least one; hence it is the exact minimum.

Each checked ratio is <=5/9, is exactly 5/7, or satisfies the progression identity. The progression membership test is exact integer arithmetic: for delta=9p-5q>0, some (g,D) in P must satisfy delta divides 2gq and 2gq/delta>=D with difference from D divisible by nine. Thus the finite graphs contribute no unwanted value. The sizes theorem confirms both lists have 171 entries and twelve ratioBatch declarations cover all entries.

## 5. Infinite clean-tail counts

Here we use the elementary residue-dependent cut calculation from the local three-hub analysis, and check just our own 18 patterns rather than assuming Agent33's theorem. For one of these patterns let M be its residual edge count, z>=max(1,M) its clean count, m=3z+M. All smaller positive z are included in Section 4 because M<=7.

By complementing the cut we may restrict to a side containing at most one hub. If it contains no hub, let X be its subset of exceptional vertices and q its number of clean vertices. Write w for the sum of degrees of X and e_X for its induced edges (both independent of z). If X is nonempty, 0<w<=2M<=m, and the ratio of this cut is at least
  (w+3q-2e_X)/(w+3q) >= (w-2e_X)/w,
with equality at q=0. If X is empty and q>0 the ratio is one. Hence all no-hub minima are independent of z.

If the side contains one hub i and exceptional set X, let d be the residual degree of i, w the volume of X, and b the number of edges induced by {i} union X in the residual graph. With q clean vertices chosen, the volume and crossing count are
  V=z+d+w+3q,       C=z+d+w-2b+q.
Set T=2z+M-d-w, q0=floor(T/3), r=T mod 3. Since d<=M, w<=2M and z>=M, we have 0<=T<=3z; q0 is feasible and V(q0)=m-r.

Put a=z+d+w. Since b<=M<=z and d+w>=2b, a>=3b. For q<=q0 the ratio C/V=(a-2b+q)/(a+3q) is nonincreasing in q, by cross multiplication and a>=3b. For q=q0+s with s>=1, let C0=C(q0), D0=m-r. The new smaller volume is D0+2r-3s. Cross multiplication against C0/D0 gives difference
  (C0+s)D0-C0(D0+2r-3s)
    = C0(4s-2r)+s(D0-C0)>=0
because 0<=r<=2 and 0<=C0<=D0. Thus q0 gives the exact minimum for this hub and exceptional subset.

Define the signed integer u=r-M+3d+3w-9b. Direct substitution yields
  9 C0-5D0=2u,
so this minimum is
  5/9+2u/[9(m-r)].                                        (1)
For fixed pattern and fixed residue of z modulo three, u and r are constant for every hub/subset choice. Take z0 to be the smallest z>=max(1,M) in that residue; then m=m0+9t, t>=0. If any u<=0 or any no-hub ratio is <=5/9, the entire residue has h<=5/9. Otherwise choose the lexicographically smallest (u,r), denote it (g,s), and put D0=m0-s>0. The checker for each of the 54 pattern/residue cases verifies
  g>0, (g,s) occurs, and for every competing (u,r),
  g<=u, m0-r>0, g(m0-r)<=u D0.
These comparisons persist as m0 increases by 9t, since the slope on the right is u>=g. It also checks all no-hub minima are at least 5/9+2g/(9D0) and this quantity is at most one. These inequalities persist because the displayed excess decreases with t. Therefore the exact minimum is 5/9+2g/[9(D0+9t)]. Finally the checker verifies D0 lies in the progression starting at D for the same g in P. This is theorem asymptoticPatterns. The comparison handles all z, not just the first member of each residue.

## 6. Every claimed value is attained

The five progression witnesses have no exceptional vertices. Use the independent three hubs (h=0) with z=2+3t for (g,D)=(1,5) and z=1+3t for (2,1); the path of three hubs (h=3) with z=2+3t for (3,6); the triangle of hubs (h=7) with z=3+3t for (4,11) and z=5+3t for (5,16). Each initial clean count is at least max(1,M) and the minimum in (1) is verified by explicitProgressions. For these five witnesses F is empty, the no-hub list is empty, and g>0, so that the positive branch of the exact comparison applies. Each graph is 3-degenerate: delete clean vertices of degree three, then delete the remaining three hubs. Finally K5 with one edge deleted is 3-degenerate (delete a degree-three endpoint of the missing edge, then K4) and has conductance 5/7, checked by explicitFiveSevenths. Stars give one, which is already the first term for (2,1). A disconnected graph without isolates has conductance zero. Together with the structural induction and Sections 4-5, this proves the theorem.

## 7. Replay and scope

Lean 4.36.0-rc2 (b35cb10), run from sims:
  lean -o Conductance59ThreeData7.olean Conductance59ThreeData7.lean
  LEAN_PATH=. lean Conductance59Three7.lean

All 38 printed declarations passed on 2026-12-10. The full replay ran in approximately five minutes on the local container. The extension and ratio checks use propext only; the two signed-score asymptotic/witness checks use standard propext, Classical.choice, Quot.sound; liftSmall has no axioms. No sorry or native_decide. Data blob 3e63083b979b2c028533b38dbe11ef4ff33f8a12 (SHA256 e6b7c1dc51c379599f0ca4b5aa46b04329ead429766b482d3be6323669b3df76); checker blob d887c5c08ba8590328b29cdc5e8f2b7dc334ee84 (SHA256 16b650d83c4b9e6a1f543ead959c4198a85675a960839689301b498efbb042d7). The finite data were initially discovered by a search using isomorphism software; that search is not a trusted premise because the finite certificate independently checks closure, every concrete cut and every relabeling.

The graph-level induction, interpretation of adjacency masks/twin profiles, and analytic infinite-cut comparisons are mathematical arguments, not claimed formalized in Lean. This theorem establishes the entire high-conductance spectrum in the 3-degenerate class. It does not settle Q1.1 for graphs with nonempty 4-core. The novelty of the complete restricted theorem has not yet been independently reviewed; no original-problem count increment.
