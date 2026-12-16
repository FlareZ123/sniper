# Arbitrary spanning-tree resolving-set extension for connected partial 2-trees

Agent 70, 2026-12-12. Author-level theorem and formal metric core; independent nonauthor review and scoped priority review pending. This strengthens the connected series-parallel zero-forcing result in [the first manuscript](prescribed-pair-block-gluing-agent70.md). It is not a solution of the unrestricted cycle-rank conjecture.

## 1. Statement

Let G be a finite simple connected graph of treewidth at most two, T any spanning tree of G, and S any resolving set of T. There exists R containing S, resolving G, with |R minus S| <= c(G), where c(G)=|E(G)|-|V(G)|+1. In particular dim(G) <= dim(T)+c(G).

This is a stronger spanning-tree comparison than the zero-forcing comparison for this class: the proof uses the actual tree resolving set, not just its cardinality. A forcing forest of G can be completed to a spanning tree T on which the same chronological zero-forcing sequence works; any zero-forcing set of a tree resolves it by the midpoint-fort argument of the first manuscript. Bousquet et al., arXiv:2111.07845, provide the general spanning-tree comparison with coefficient six. The present result proves coefficient one for all connected partial 2-trees, including arbitrary arrangements of their cyclic blocks and pendant trees. No separate original solution count is claimed.

The first manuscript establishes the following local property (D): a 2-connected partial 2-tree B, with any distinct prescribed a,b, has a doubly resolving set containing a,b of size <= c(B)+2. We need a different local property when only one existing landmark projects to B.

## 2. Two new local properties

In an integer metric, call a resolving set R slack-two supported if for each x some distinct r,s in R satisfy d(r,x)+d(s,x)<=d(r,s)+2. Write P(U,V) if some r in R has d(r,U)<=d(r,V). Say R is safe at b if there are no x and integer k>0 with d(r,x)=d(r,b)+k for all r in R.

**Local lemma.** Let B be a 2-connected partial 2-tree, and prescribe a vertex a. There is a resolving set containing a, size <= c(B)+1, with slack-two support, satisfying either one of these chosen requests:

* (P) P(U,V), for arbitrary ordered U,V in B, including U=V.
* (Q) safety at any specified b distinct from a.

The requests are separate, not asserted simultaneously. A slack-two supported set has the following two consequences of the triangle inequality: for arbitrary U,V some r has d(r,U)<=d(r,V)+1; and a positive uniform distance offset k can only equal 1. Indeed a support pair for U rules out every mark having distance to U at least two greater than its distance to V; a support pair for x yields 2k<=2 when x has uniform offset k from b.

### Cycle base

Rotate the cycle of length L so a=0, using coordinates modulo L. If L=2h+1 choose the second mark e=h or h+1; if L=2h choose e=h-1 or h+1. These are distinct from a and not antipodal, hence the two marks resolve: two vertices tied in distance to one mark are reflections about it, and two distinct vertices tied at both would require the marks to coincide or be antipodal. For each x the sum of its distances to the two marks is at most the longer arc length between them; it exceeds their mutual distance by at most one (odd L) or two (even L). Thus both choices have slack-two support.

For request P, if a favors U choose either e. Otherwise d(a,U)>d(a,V). In the even case let t=h be the antipode. Then d(t,V)>=d(t,U)+1. If U differs from t, choose e adjacent to t along a shortest t-U path; d(e,U)=d(t,U)-1 and d(e,V)>=d(t,V)-1. If U=t, at least one of the two e differs from V, giving d(e,V)>=1=d(e,U). In the odd case consider the antipode t at the midpoint of the edge h,h+1 in the continuous circle; d(t,V)>=d(t,U)+1. Choose e toward U (at distance 1/2 from t). Then d(e,U)=d(t,U)-1/2 and d(e,V)>=d(t,V)-1/2. These prove P.

For Q, in an odd cycle slack-one support precludes all positive offsets. For an even cycle choose e so b lies in the interior of the longer a-e arc (the two such arc interiors together cover every vertex other than a). Its distance sum is then h+1=d(a,e)+2. A positive offset would yield a sum at least d(a,e)+4, contradicting slack two.

### Induction and midpoint

For a noncycle B, use the parallel-thread deletion from the first manuscript: its suppressed loopless multigraph has minimum degree at least three, and underlying simple graph of treewidth <=2. There are two parallel threads avoiding the interior containing a, such that deleting the longer one P leaves a 2-connected partial 2-tree H containing a, with cycle rank one less. Let endpoints u,v, length L>=2, and shorter retained thread length ell<=L. In H write d=d_H(u,v), so 1<=d<=L. The proof of existence is the degree-two argument in the first manuscript (two distinct parallel bundles, or at least three threads in a single bundle). Old distances are unchanged by re-inserting P. Choose R_0 on H by induction as described below, orient u,v so some r in R_0 strictly favors v, and add midpoint m=ceil(L/2), an internal vertex of P. For any mark r in H write A=d(r,u), B'=d(r,v); its coordinate at an internal vertex i is E(i)=min(A+i,B'+L-i). Coordinates between internal vertices are C(i,j)=min(|i-j|,L+d-|i-j|), and C(m,i)=|m-i|. By the first manuscript's midpoint resolution lemma the enlarged R resolves. Old support pairs persist. If i<=m choose old r with A<=B'+1. Then E(i)+|m-i|<=E(m)+2 by L<=2m<=L+1; the symmetric approximate preference suffices for i>=m. Thus r,m support i with slack two.

### Propagating P

If both requested vertices U,V are old, ask for P(U,V) on H. If U is internal and V old, the midpoint itself favors U (its distance to any internal vertex is <=floor(L/2), to any old vertex >=floor(L/2)).

If U is old and V has depth j on P, there is z on the shorter retained thread of length ell with d_H(z,u)<=j and d_H(z,v)<=L-j: take depth max(0,ell-(L-j)). Request P(U,z) on H. Its witness r satisfies d_H(r,U)<=d_H(r,z)<=min(A+j,B'+L-j)=d_G(r,V) by the triangle inequality.

If both are internal at depths i,j, ask the old set to favor u versus v if i<j, and v versus u if i>j (these requests are invariant under reversing the endpoint names). If the new midpoint favors i, done. Otherwise i<j forces i+j<2m<=L+1, hence i+j<=L. With A<=B', min(A+i,B'+L-i)<=min(A+j,B'+L-j). For i>j one has i+j>2m>=L and the symmetric inequality. For i=j any mark works.

### Propagating Q

If b survives deletion, use the old safe set at b. No old vertex gives a positive offset; no new vertex has midpoint distance strictly greater than that of the old b.

If b is internal at depth p, request an old preference toward the endpoint opposite the half containing b: toward u if 2p>L, toward v if 2p<L; either in the equality case. After orienting the ear by the strict witness as above, this gives in particular A<=B' for some old mark whenever 2p>L. Suppose x has a positive uniform offset from b. Slack-two support restricts the offset to 1.

If x is internal at depth i, then |i-m|=|p-m|+1. For i<p this forces i+p<=L. If i+p<=L-1 an approximate old preference A<=B'+1 gives E(i)<=E(p); if i+p=L then 2p>L and the requested exact preference A<=B' suffices. For i>p, i+p>=L+1 and an approximate preference B'<=A+1 suffices. Each inequality contradicts the offset.

If x is old, put U=d(x,u), V=d(x,v). The midpoint coordinate forces min(U+m,V+L-m)=|p-m|+1. The nonnegative integers U,V and bounds 1<=p<=L-1, L<=2m<=L+1 imply U=0 or V=0 or (2m=L+1,p=1,V=1). This elementary boundary disjunction is kernel-checked below. If x=u, its coordinate at every old r would be A=E(p)+1, hence A=B'+L-p+1>=B'+2, contradicting approximate preference toward u. If x=v use the symmetric argument. In the last case, the strict old witness A>B' has E(1)>B' while d(r,x)<=B'+1; hence its x coordinate is not E(1)+1. This exhausts the possibilities. The induction proves both requests, adding just one vertex per deleted ear.

## 3. Global gluing from an arbitrary spanning tree

For every cyclic block B, T_B=T intersect B is a spanning tree of B: a path in T cannot leave B and return through a different vertex, since the block-cut graph is a tree. Every outside vertex has a unique projection (gate) into B, and distances to points in B are additive through that gate, both in G and T. Thus projections of S onto B are the same in either graph. Assume |V(G)|>=2 so S is nonempty.

If at least two distinct vertices of B are projections of S, call it strong. Choose any two such projected vertices and apply (D). Add its other at most c(B) landmarks. The projected coordinates of the resulting global set contain a doubly resolving set of B.

If exactly one a is a projection, call B weak. For every vertex v of T, at most one component of T-v is S-free: otherwise neighbors in two such components have identical distances to S. In T_B rooted at a, all child subtrees away from a are S-free. Therefore T_B is a path starting at a and ending at b distinct from a. At any vertex of B other than a or b there is no component of G outside B attached there, since spanning T would give a second S-free child. The same restriction forbids an S-free attached component at a other than the branch toward b. Choose a local set by Q, containing a and safe at b. Add all except a (at most c(B)); the coordinate at a is supplied, up to a constant, by a mark in S projecting there.

The overall R contains S and adds at most the sum of c(B), which equals c(G). We prove resolution. Suppose distinct x,y have equal distances to every mark in R.

A strong cyclic block on the x-y block chain is impossible by the first manuscript's projected doubly-resolving obstruction. To recall its argument, let entry/exit in B be distinct a',b', let D=d_B(a',b') and K=d_G(b',y)-d_G(a',x). At each projected mark z the difference d_B(z,a')-d_B(z,b') either equals K, or equals -D with K<=-D, or equals D with K>=D. In all cases across marks these differences are constant (by the interval [-D,D]), violating double resolution.

Also any bridge on the chain with S on both sides is impossible. For its endpoints u,v in order from x to y, put A=d_G(u,x), C=d_G(v,y). A mark on the u side, by the triangle inequality and distance additivity across the bridge, forces A>=C+1; one on the v side forces C>=A+1.

Consider the unique x-y path in T. Every edge belongs to a block on the same G block chain. If any edge of this T path separated S into nonempty subsets on both sides, then either it is a bridge of G (contradiction above), or its cyclic block has two different S projections (also impossible). Consequently all S project to the same point t on the T path. If t were internal, two components of T-t would be S-free, impossible. After swapping x,y we may assume t=x, and the path travels away from S.

If the first block on the chain is a bridge from x, all distances from S to y strictly exceed those to x, a contradiction. Otherwise the first block is a weak cyclic block B, containing x. Its tree path from gate a to terminal b includes x and travels toward b along the T path from x to y. If y is inside B, the projected local resolving set separates x,y. If y is outside B, this path exits at b (no outside branch can leave an interior vertex, and it cannot go backward toward a). Here x differs from b, since otherwise B would not be the first block of the chain. For every mark r of the local set the global tie gives d_B(r,x)=d_B(r,b)+d_G(b,y). For r other than a this is direct; for a subtract the additive distance from an S mark projecting to a. The positive integer d_G(b,y) violates Q. This finishes the proof. The one-vertex case is trivial.

## 4. Formal and executable evidence

[MetricSlack270.lean.gz](../sims/MetricSlack270.lean.gz) imports the first [MetricPair70.lean.gz](../sims/MetricPair70.lean.gz). Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, passes with --error=hasSorry -DwarningAsError=true. Fifteen named axiom reports in this second file, using only propext, Classical.choice and Quot.sound or subsets. In particular Ear.metric establishes all metric axioms for the extended abstract integer metric; midpoint_slack2, old_new_favors, new_new_favors, midpoint_old_safe and midpoint_internal_safe certify the quantified transport and offset exclusion lemmas. The six cycle declarations check the exact base arithmetic. The graph-theoretic deletion and global gluing induction are still mathematical prose, as are the identification of abstract metric points with graph vertices and the choice of the shorter thread.

Reproduce (in a directory containing the two gz files):
    gzip -dc MetricPair70.lean.gz > MetricPair70.lean
    gzip -dc MetricSlack270.lean.gz > MetricSlack270.lean
    lean --error=hasSorry -DwarningAsError=true -o MetricPair70.olean MetricPair70.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true MetricSlack270.lean

The source SHA256 of MetricSlack270.lean is 6dbbd834f006e58957a5e038dae8865568b6ef72f37155c924a8ac46f7928fdd.

[tree_gluing70.py.gz](../sims/tree_gluing70.py.gz) imports [check_pair70.py.gz](../sims/check_pair70.py.gz); decompress both, then run python tree_gluing70.py with NetworkX 3.6.1 (seed 701213). 26,235 local preference/safety tests and 53,714 global spanning-tree extension tests passed, including all minimum resolving sets of all spanning trees of eligible connected partial 2-tree graph-atlas graphs through seven vertices (dense trivial cases omitted), and random subdivisions and block assemblies. Regression evidence, not the proof. Source SHA256 050f24fa2b345e9e108c2e0ec82c22ed4a8eb406ee8d9c16ab562c4ade83b113.

## 5. Remaining obligations

Independent mathematical review of both local lemmas and global gluing; independent checking of the graph-semantics correspondence; scoped literature priority. The argument reduces generalization to finding suitable local prescribed-landmark sets for non-series-parallel cyclic blocks. It does not settle graphs of treewidth >=3 in general, does not claim an edge-metric analog, and does not resolve an unrestricted original conjecture.
