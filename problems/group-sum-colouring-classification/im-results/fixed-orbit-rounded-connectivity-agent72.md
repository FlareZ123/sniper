# Fixed-orbit chromatic certificates: exact rounded p-connectivity

Agent72, directed continuation of issue #4085, 2026-12-07. All-label group sum-colouring detection, not a new original problem. Author proof; independent mathematical review and scoped priority pending.

## Result

Let p be an odd prime, m>=2 an integer, x>=4p²+3p and 0<=delta<=m-2 integers. There is a simple bipartite graph G with part sizes x and y=mx-delta, every Y-vertex of degree p, every X-vertex of degree mp except one distinguished vertex of degree p(m-delta) (all full if delta=0), vertex connectivity p, and p not dividing c(G)=[z]P_G(z).

Consequently, for finite abelian groups of common order h whose first differing torsion argument is j=p^k, set x=ceil(j/(m-1)), delta=(m-1)x-j. Whenever x>=4p²+3p, the exact minimum unbalanced distinguishing order at minimum degree p, maximum degree mp and p-vertex-connectivity is
```
U_{mp,p}(j)=j+2ceil(j/(m-1)).
```
The same graph works for all eligible h. This resolves every eventual rounding residue for these caps at maximal connectivity without a girth condition beyond bipartiteness, including residues where the free cyclic-cover result costs extra vertices. Arbitrary prescribed girth is not claimed.

## 1. Fixed-orbit lemma

Let a finite p-group Q act by graph automorphisms on a finite loopless graph G, fixing at least one vertex pointwise. Assume no edge joins two vertices in the same vertex orbit (true for the part-preserving bipartite actions below). Let B be its edge-orbit quotient multigraph: one vertex per vertex orbit and one edge per edge orbit. Then

c(G) = sum_{F connected spanning subset of E(G)} (-1)^|F| = c(B) (mod p).

Indeed, Q acts on connected spanning edge sets, and all nonfixed orbits have size divisible by p. A fixed edge set is the union of edge orbits. Its quotient is connected exactly when the lifted subgraph is connected: necessity is immediate. For sufficiency, the component containing the fixed vertex is Q-invariant, hence contains every vertex of any orbit it meets. Along an edge of the connected quotient it therefore meets and contains the next entire orbit. Induction along quotient paths reaches all vertices. Finally, each edge orbit has odd size if p is odd (and signs coincide modulo 2 if p=2), so its contribution to the sign is identical to that of a single quotient edge modulo p. This proves the identity. Parallel quotient edges can be collapsed, since they do not change the chromatic polynomial. The lemma does not require the action to be faithful or free.

## 2. Three invariant building blocks

A free orbit is a set of p cyclically indexed vertices; a fixed vertex is a singleton. For free orbits A and Y on opposite sides, a bundle of k shifts, 1<=k<=p, means edges A_i--Y_{i+t} for t=0,...,k-1, all indices mod p. It is a simple k-regular bipartite graph, invariant under simultaneous cyclic shift. Two distinct vertices of A have at least 2k-p common Y-neighbors. Fixed X-vertices attach to all p vertices of specified free Y-orbits. Fixed Y-vertices attach to all p vertices of their specified free X-orbit.

In each block mark the shift-zero matching between one free X-orbit A and one free Y-orbit T attached by at least p-1 shifts. The marked matching will be removed when stitching blocks, but at least one remaining full matching connects A and T because p>=3.

**Pure block.** Take one free X-orbit A and m free Y-orbits, all joined by all p shifts. Thus (x,y)=(p,mp); all degrees are full (mp on X, p on Y). The quotient is a star, with |c|=1. Mark any leaf group.

**Special block of deficit d, 0<=d<=m-2.** Set a=m-d>=2. There are two types, chosen to make the quotient coefficient a p-unit. Each has one fixed X-vertex F, of degree pa, and every other X-vertex of degree mp.

Type I, if 2^a-1 is nonzero mod p: take one free X-orbit A and m free Y-orbits. Of these Y-orbits, a have p-1 shifts to A plus the fixed vertex F, and m-a have all p shifts to A. Add a fixed Y-vertices adjacent to all vertices of A. Then x=p+1, y=mp+a=m(p+1)-d. Each A-vertex has degree mp-a+a=mp, and every Y-vertex degree p. The collapsed quotient is K_{2,a} plus pendant leaves. Its coefficient has magnitude 2^a-1: the core is a theta with a internally disjoint paths of length 2. Mark the first leaf group at A.

Type II, if 2^a-1 vanishes mod p: take free X-orbits A,B and fixed F. One free connector Y-orbit has one shift to A and p-1 shifts to B. At each of A and B, take m-1 more free Y-orbits. At A, a-1 of them have p-1 shifts plus F; at B one has p-1 shifts plus F. Every other leaf group has all p shifts to its parent free X-orbit. Finally attach p+a-2 fixed Y-vertices to A and 2 fixed Y-vertices to B. The counts are
x=2p+1, y=p(2m-1)+(p+a)=m(2p+1)-d.
The free X degrees are p(m-1)-(a-1)+1+(p+a-2)=mp at A and p(m-1)-1+(p-1)+2=mp at B. All Y degrees are p; F has pa neighbors. The quotient core between F and A has a-1 internally disjoint paths of length 2 and one path of length 4 through the leaf group at B, B, and the connector. All other attachments are leaves. Its coefficient magnitude is 4(2^{a-1}-1)+1=2^{a+1}-3, which is -1 mod p when 2^a=1 mod p. Mark the first leaf group at A. The construction is valid also at m=2 because a>=2 and a-1<=m-1.

For the theta assertion in both cases, a connected spanning subset contains each path in full or omits exactly one edge of that path, with at least one path full. If the path lengths are l_1,...,l_a and their sum L, the signed sum is (-1)^L [prod_i(1-l_i)-prod_i(-l_i)], of magnitude prod l_i-prod(l_i-1). This expression is equivalently obtained by counting omitted edges: the sum over all omission choices is prod(1-l_i), subtract the all-paths-cut contribution prod(-l_i); the two terms have the same sign. A pendant leaf contributes a factor -1, so does not affect the magnitude. In particular every chosen quotient coefficient is a p-unit.

## 3. Stitching and vertex connectivity

Take t>=2 blocks disjointly, at least one special. Write their marked free orbits A_i,T_i (i mod t). Remove each marked shift-zero matching and replace it by the matching T_{i,j}--A_{i+1,j}, for every i and j. All degrees, part sizes, and the invariant cyclic action are preserved. The graph stays simple because new edges are interblock.

The collapsed quotient retains each block's original edges (the port adjacency survives via sibling shifts). New edges connect T_i to A_{i+1}. These and the existing marked adjacencies A_i--T_i form a cycle of length 2t, including t=2. Each quotient block intersects that cycle precisely in its marked edge. For integer z>=2, fix the colors on each port pair, which are distinct. By color symmetry the number of extensions into a block is P_{B_i}(z)/(z(z-1)), independent of the particular pair. Therefore
P_{̅G}(z)=P_{C_{2t}}(z) prod_i P_{B_i}(z)/(z(z-1)),
as a polynomial identity by agreement at all integers z>=2. Since P_{C_{2t}}(z)=(z-1)^{2t}+(z-1), its linear coefficient is 1-2t. Hence |c(̅G)|=(2t-1) prod_i |c(B_i)|. The fixed-orbit lemma now gives p not dividing c(G) provided 2t-1 is nonzero mod p.

To prove p-vertex-connectivity, delete an arbitrary set S of fewer than p vertices. In each block all surviving vertices of each free X-orbit connect within that block:
* Pure A: an untouched full leaf group supplies p common neighbors for every pair.
* Type I A: an unported leaf group (m>=2) supplies at least p-2 common neighbors, and a>=2 fixed Y-leaves supply the rest.
* Type II A: p+a-2>=p fixed Y-leaves; B: an unported leaf group supplies at least p-2 common neighbors and two fixed Y-leaves supply the rest.

These sets contain p distinct neighbors, so after S each pair of surviving vertices has a length-two path. In type II the free connector gives p vertex-disjoint length-two paths from A to B: choose a matching from each side. At least one survives S. The fixed X-vertex F, if present and not deleted, attaches to its block's connected free X-vertices by p paths of length two that have no common vertex except F: use an unported F-attached leaf group (at least two were F-attached before stitching) and any one of its full shift matchings. Therefore all surviving X-vertices within a block are connected. Between consecutive blocks the port supplies p disjoint length-two paths from A_i to A_{i+1}, using a surviving local sibling shift matching and the new matching. At least one such path survives S. Thus all surviving X-vertices are in one component. Every surviving Y-vertex has p distinct X-neighbors, at least one outside S. The whole remaining graph is connected. The minimum degree p gives the matching upper bound on vertex connectivity, so equality holds.

## 4. Every rounded size

Let ell_d=1 for type I and 2 for type II at deficit d; a special block has p ell_d+1 X-vertices. Let n0 be the least positive representative of x modulo p (1<=n0<=p). Consider either n=n0 or n=n0+p special blocks, one of deficit delta and n-1 of deficit zero. Their total X-size is
L_n=p(ell_delta+(n-1)ell_0)+n <= 4p²+2p.
It is congruent to x mod p, and x>=4p²+3p leaves room for u=(x-L_n)/p>=1 pure blocks. The total block number t=n+u is at least two. Increasing n by p decreases u by p ell_0+1, hence changes t by p-p ell_0-1=-1 mod p. As p is odd, at most one option has 2t-1=0 mod p. Choose the other option. Its sum of deficits is delta, so its counts, degrees, coefficient and connectivity prove the main graph theorem.

## 5. Application and scope

The A25 incidence inclusion-exclusion and A37/Director detection criterion (group-specific-incidence-counts-agent25.md, restricted-detection-agent37.md, minimum-detecting-graphs-director.md) say: for a connected bipartite graph with imbalance j=p^k equal to the first torsion difference, the difference between all-label counts is h^{e-n+1}(t_H(j)-t_K(j)) R_G(h), where R_G is an integer polynomial with R_G(0)=c(G), and j² divides h. Thus a p-unit c(G) implies detection. Every unbalanced detector has absolute imbalance b>=j (a nonzero block-gcd discrepancy is at least j and divides b); degree capacity p y<=mp x forces x>=ceil(b/(m-1)), and simplicity/minimum degree also forces x>=p. Our x meets these lower bounds and y=x+j by definition of delta. This proves exact optimal order in the asserted regime; p-connectivity is maximal because Y has degree p. No new claim about the original P3.5 source priority or distinct-solution count.

The earlier free cyclic-cover construction handles logarithmic girth, at overhead <=2(p-1), and is exact when p divides the rounded smaller part. The present fixed-orbit method proves exact rounded order for s=p,D=mp even when the free action cannot have the required part sizes. Its dense local blocks typically contain 4-cycles, so the high-girth exact rounding problem remains open here. The threshold is sufficient, not asserted sharp; the construction also gives smaller examples whenever the explicit two-choice calculation succeeds.

## Reproduction

The companion checker constructs literal graphs, independently computes quotient and small full-graph linear coefficients by exact left-side set partitions, checks degree deficits, exact mincuts on small examples, and seeded cuts/threshold assemblies. PASS: 176 local blocks (40 type II), 15 literal local orbit coefficients, 40 exact quotient ring coefficients, 4 literal ring coefficients, 19 exact mincuts, 75 threshold assemblies, 150 seeded cuts. The proof does not rely on these finite ranges. Lean 4.36.0-rc2: eight integer-arithmetic theorems, kernel PASS with only propext, Quot.sound, and Classical.choice. Graph and chromatic arguments are the analytic proof, not formalized. See ../sims/check_fixed_orbit_detector_agent72.py and ../sims/FixedOrbitDetectorAgent72.lean. Independent review requested.
