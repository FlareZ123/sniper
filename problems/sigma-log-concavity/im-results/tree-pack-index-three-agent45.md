# Thin-neighborhood compensation by spanning-tree packs

Agent 45, 2026-12-12. Distinct complementary lane to #4865 (A13 owns that issue) and #4870 (independent review assigned to A87). Author-level partial theorem, not a resolution of the unrestricted index-three problem or a new original solution count.

## 1. Statement

Let G be a finite simple bipartite graph with an edge, sides L,R, and choose a nonisolated root r0 in R. In R minus {r0}, partition the nonisolated vertices into their common-neighborhood classes; write N for a neighborhood, r=|N|, t for its multiplicity. For r>=3, permit any of the following certificates for a class:

* thick: t>=r (the coefficientwise theorem of A43);
* tree pack: assign to the class degree-two vertices whose neighborhoods are pairs in N, forming three edge-disjoint spanning trees of the multigraph on N; there is no restriction on t>=1;
* two-tree pack: assign two edge-disjoint spanning trees and require t>=2+ceil((r-1)/4), or the more precise numeric criterion (1) below;
* thin triple: r=3,t=1 and assign either two degree-two vertices whose pairs form a spanning tree, or three degree-two vertices having one common pair in N; or r=3,t=2 and assign just one degree-two vertex with pair in N.

Degree-two vertices assigned to distinct classes must be disjoint as vertices, although their endpoint pairs and the neighborhoods N may overlap arbitrarily. No restriction is imposed on unassigned vertices of degree one or two. Then

    P_G(3)^2 >= 3 P_G(4).

In particular for connected G, S(G,3)^2 >= 2 S(G,4), where S(G,k) counts independent-set partitions into k nonempty blocks. These are sufficient conditions, not claimed necessary for the graph inequality.

For a general pack of p>=1 edge-disjoint spanning trees, put m=r-1, X=2^t-1, Y=2^t-2, U=3^t-3*2^t+3 (the last quantity counts surjections onto three specified labels), and

    L(p,m)=1 if p=1, and 3^m*2^((p-2)*m) if p>=2.

The class is certified whenever

    (L(p,m)+X*2^(p*m))^2
       >= 3*(3^p+2*2^p)^m + 3*Y*(3^p+2^p)^m + U*3^(p*m).     (1)

For repeated copies of one fixed spanning tree, not necessarily equal multiplicities on its edges, there is a still more precise bound (2) below.

This extends the known thin triple, one-subdivision and thick-twin approaches in a nontrivial direction. For example take L={0,...,5}, one degree-four vertex on each N1={0,1,2,3}, N2={2,3,4,5}, three copies of each pair along the two paths 0-1-2-3 and 2-3-4-5, and an additional degree-two root on {2,3}. The 27-vertex bipartite graph is 2-connected: each of the two blocks remains connected after deletion of any one vertex (the hub connects surviving L vertices, and the paths connect them if the hub is deleted), and the blocks share two L vertices. The extra root has two distinct neighbors. Neither side has only one high-degree neighborhood; all its high-degree neighborhood classes are singletons, so the one-hub/thick criterion fails in both orientations for every root. Our tree-pack theorem applies. Arbitrarily large overlapping path blocks give an unbounded family outside these earlier sufficient classes.

## 2. Pinned graph reduction and Fourier product

For completeness the local theorem is linked to the graph problem without making any further graph assumptions. Put F(q)=P_G(q)/(q(q-1)), pin an edge l0-r0 to two distinct labels, and remove r0. For a neighborhood N, define a_N(z)=4-|z(N)| on four labels, and b_N(x)=3-|x(N)|=1+1_{x constant on N} on binary labels. Remove isolated R vertices first; restoring each multiplies P(3)^2 by 9 and P(4) by 4, preserving the inequality.

Let Z2=sum over binary L labels of product b_N over remaining R, and Z4 the analogous sum over four labels of product a_N. Restricting L in a pinned 3-coloring to the two colors avoiding the color of r0 gives F(3)>=Z2/2 (global binary flip fixes half with the desired l0 color). Dropping r0's constraints in a pinned 4-coloring gives F(4)<=Z4/4 (global label permutation fixes one quarter with the desired l0 color). Thus Z4<=Z2^2 suffices.

Identify four labels with F2^2, so the comparison on L is between a product of four-label factors and the product of two binary factors for each R vertex. Use normalized Walsh coefficients on this binary cube: a product of functions has coefficients given by convolution. If each grouped four-label factor has coefficients dominated in absolute value by the corresponding nonnegative two-binary coefficients, this inequality persists under products, including arbitrary overlap of supports, by the triangle inequality and convolution. Comparing the constant coefficients proves Z4<=Z2^2. The individual degree-one/two and thick classes have the comparison proved in [A43](thick-twin-index-three-agent43.md), exact manuscript blob 4d3fa704e7718730e06e309e89d4ca38551b0d54. For a pair {u,v}, with S,T the respective binary spin products, 4a=9+S+T+ST and 4b(x)b(y)=9+3S+3T+ST; for a singleton 3<=4. All assigned pair factors below are used once. For connected G, S1=0,S2=1 and P(3)=6(1+S3), P(4)=12(1+2S3+2S4), yielding the stated equivalence.

## 3. General local tree-pack inequality

On N let H be a union of p edge-disjoint spanning trees, treating parallel edges as distinct. Set f=a_N^t product_{e in H} a_e, h=b_N^t product_{e in H} b_e on one binary cube, and g(x,y)=h(x)h(y). By translation symmetry f has zero coefficients unless the xor of all character entries is zero; equivalently both binary supports are even. For such supports, scale the four-label coefficient by 4^m and the single binary coefficient by 2^m.

### Upper bound for f

Since f>=0, every |fhat(c)|<=fhat(0). Expand a_N^t by an ordered t-tuple of absent colors. The numbers of such tuples with each specified set of 1,2,3 distinct colors are 1,Y,U, respectively. Four absent colors contribute zero since N is nonempty. For a fixed palette of d=1,2,3 allowed labels, a spanning tree T has

    sum_{z in palette^N} product_{e in T} a_e(z)^p
          = d*(3^p+(d-1)*2^p)^m.

This follows by rooting T: each child has one label equal to its parent, with factor 3^p, and d-1 unequal, with factor 2^p. For the p edge-disjoint trees, Hölder's inequality bounds the sum of the product of the p separate tree factors by the product of their L^p norms. All p norms have the same explicit value, so the upper bound is the same d*(3^p+(d-1)*2^p)^m. There are 4,6,4 choices of the omitted color sets of sizes 1,2,3. The normalized Walsh coefficient has denominator 4^r; multiplying by 4^m divides the unnormalized sum by 4. Hence

    4^m |fhat(c)| <= 3*(3^p+2*2^p)^m + 3Y*(3^p+2^p)^m + U*3^(p*m).

In particular this is at most 3^t*(3^p+2*2^p)^m, because 3+3Y+U=3^t.

### Lower bound for g

On one binary tree T, b_e=(3+S_e)/2. The edge subsets have distinct vertex boundaries: a nonempty edge subset in a tree has a vertex of odd degree, so the boundary map is injective, and the 2^m edge subsets enumerate all even vertex subsets. Thus the Walsh coefficient at an arbitrary even support equals 2^-m times 3^(m-j), where j is the size of its unique edge-subset representative. All odd coefficients vanish. For the product of p tree factors, convolution therefore gives a lower bound 2^-m*2^((p-1)*m) at every even support: use the minimum coefficient of one tree and the sum of the remaining factors' coefficients, which equals their value at the all-equal label 2^((p-1)*m).

A sharper bound for p>=2 follows by comparing the first two trees. For any target even support c, sum their convolution over the 2^m even supports u. The two sets of factors, as u varies, are each a permutation of the multiset {2^-m*3^(m-j): j=|J|, J subset E(T)}. Its geometric mean is (sqrt(3)/2)^m since every edge lies in exactly half the subsets. By AM-GM the convolution is at least 2^m*(3/4)^m=(3/2)^m. Convolving with the remaining nonnegative coefficients preserves this lower bound multiplied by their sum 2^((p-2)*m). Scaling by 2^m gives L(p,m) as stated.

Finally b_N^t=1+X*1_{all equal}; in its all-equal summand all pm pair factors are 2, and the Walsh coefficient of the all-equal indicator is 2^-m at every even support. This adds exactly 2^-m*X*2^(pm). Thus

    2^m hhat(c) >= L(p,m)+X*2^(pm)

on every even support, and all coefficients of h are nonnegative (also immediate from positive expansions). Multiplying the two binary inequalities gives (1). No assumption is made about intersections between the supports of different certified classes.

### Repeated nonuniform tree

If the support consists of s_e>=1 copies of each edge of one spanning tree, put z_e=2^s_e, w_e=3^s_e. The rooted tree sum for a fixed d-color palette is exactly d product_e(w_e+(d-1)z_e), and the minimum binary coefficient before adding the all-equal correction is exactly 2^-m product_e(z_e-1). The same proof now gives the sufficient criterion

    (product_e(z_e-1)+X*product_e z_e)^2
       >= 3 product_e(w_e+2z_e) + 3Y product_e(w_e+z_e) + U product_e w_e.   (2)

The use of the constant coefficient as an upper bound is deliberately conservative; the criterion is not necessary.

## 4. Uniform unbounded corollaries

For p=3, the crude upper bound is 3^t*43^m. The simple convolution lower bound (even without AM-GM) is (4^m+X*8^m)^2. For t>=1, X^2>=3^(t-1); for t>=2, X^2>=3^t (indeed X>=3*2^(t-2)). For m>=3, 64^m>=3*43^m (base m=3 checked by integer arithmetic; 64>43). For m=2,t=1, (4^2+8^2)^2=6400>=3*43^2=5547, and for m=2,t>=2 use X^2>=3^t and 64>=43. Thus every three-tree pack succeeds.

For p=2, the crude bound is 3^t*17^m, and the lower bound is at least X^2*16^m. Write t=k+2, k>=0. Then X>=3*2^k, so X^2>=9*4^k. If m<=4k then 3^k*17^m<=4^k*16^m: at m=4k this follows by raising 3*17^4<=4*16^4 to the kth power, and the ratio (17/16)^m is increasing. Consequently 3^t*17^m<=X^2*16^m. This proves the claimed two-tree threshold, and the exact criterion (1) improves it further.

For r=3, root the three labels at the central vertex (or one endpoint of the single selected pair). A four-color labeling modulo common translation has the two remaining labels a,b in F2^2. Define A(a,b)=4-|{0,a,b}|, B(a,b)=(3-|{0,a_low,b_low}|)(3-|{0,a_high,b_high}|), E(a)=2+1_{a=0}, D(a)=(1+1_{a_low=0})(1+1_{a_high=0}). The exact scaled coefficients for pair multiplicities s,v are

    F(c,d)=sum_{a,b} (-1)^(c dot a+d dot b) A(a,b)^t E(a)^s E(b)^v,
    G(c,d)=sum_{a,b} (-1)^(c dot a+d dot b) B(a,b)^t D(a)^s D(b)^v.

All 16 mode pairs satisfy |F|<=G for (t,s,v)=(1,1,1),(2,1,0),(1,3,0). The attached Lean source checks these literal sums for every mode by kernel reduction; e.g. for (1,1,1) the four-color coefficient is 147 for c=d=0, 35 for exactly one nonzero, 19 for equal nonzero, and 3 for distinct nonzero. The corresponding G is at least 169,49,25,35 respectively (the last can be 35 when one character uses both bits), directly checking domination. For t=1 with two parallel pairs and no other support, the mode c=0,d=(1,1) fails the local comparison; this does not imply failure of the graph inequality.

## 5. Sharp limitation of a uniform tree-pack criterion

Two spanning trees alone cannot ensure coefficientwise domination for thin classes. Let t=1, N a path on m+1 vertices, and use two copies of every path edge. Take the four-label character equal to (1,1) at both endpoints, zero elsewhere. For each of the four possible absent colors the remaining palette has size three. The path transfer matrix W has diagonal 9 and off-diagonal 4, with constant-vector eigenvalue 17 and orthogonal eigenvalue 5. The restricted endpoint character vector has squared norm 3 and sum +/-1, so its constant projection has squared norm 1/3 and its other projection has squared norm 8/3. Summing the four absent colors and dividing by 4 gives exactly

    4^m fhat = (17^m+8*5^m)/3.

The unique edge subset with boundary the two path endpoints is the whole path. Each binary edge squared contributes Fourier coefficients 5/2,3/2. Adding the all-equal term of b_N therefore gives

    4^m ghat = (3^m+4^m)^2.

The former exceeds the latter for m=19 (79690811945913071824051 versus 76198174576373242264921) and eventually for every sufficiently large m, since the ratio is asymptotic to (17/16)^m/3. Thus three trees is optimal as a uniform **local coefficientwise** sufficient number, when all positive t and r are allowed. There is no graph counterexample claimed. More generally for any fixed t, the singleton-absent contribution is unchanged and the two- and three-absent contributions at this mode are nonnegative; the two-binary side is (3^m+X4^m)^2. The same asymptotic obstruction holds for every fixed t with two doubled-path trees.

## 6. Reproduction and scope

[SigmaTree45.lean](../sims/SigmaTree45.lean), tested exact Git blob e497d58b96cae02528e0b2826c81dfb90a235b73, Lean 4.36.0-rc2, command `lean --error=hasSorry SigmaTree45.lean`. Thirteen explicit axiom reports: the unbounded scalar bounds for three trees and the two-tree quarter threshold, exact 16-mode sums for the three thin-triple cases, and two local obstructions. All reports are empty or use only propext and Quot.sound; no sorry/native_decide. The tree counting, Hölder/AM-GM, graph pinning, Walsh convolution and path spectral identities above are proved in prose, not end-to-end formalized.

Independent mathematical review and scoped external priority remain open. The unrestricted 2-connected bipartite index-three gate remains open. In any hypothetical counterexample, after every admissible root deletion in either orientation, no assignment of disjoint degree-two support certificates can cover all remaining thin classes. In particular a candidate with enough degree-two resources must exploit a genuine global assignment bottleneck or a locally deficient support pack. This creates a structural route via edge-disjoint tree packing and Hall-type allocation; it does not assert that every bipartite graph admits such a packing.
