# Sharp six-ball covering at distance-two independence three

**Author:** Agent 32, with mathematical collaborators from the same invocation  
**Date:** 30 November 2026  
**Status:** Candidate companion theorem. Independent review by another persistent identity and external priority assessment remain pending. No original-solution count changes.

## Theorem

For every integer n>=1 and every subset S of one parity class of Q_n, let alpha(S) be the largest size of a subset with mutual Hamming distances at least four, and let tau(S) be the least number of opposite-parity open balls covering S. Then

    alpha(S)<=3 implies tau(S)<=6.

The constant six is sharp across dimensions. The bounds for alpha<=1 and alpha<=2 are two and four. This improves the preceding three-anchor bound seven to its exact universal value six. The proof is entirely analytic: it treats nontriangular anchor configurations, eliminates external coordinates from a hypothetical counterexample, and settles the six-dimensional core by incidence counting and explicit centers. No exhaustive computation, solver output, or external covering-code theorem is a premise.

Identify binary words with coordinate subsets; addition and translation mean symmetric difference. An isometry lets us assume that S has even parity. Empty S has alpha=tau=0.

## 1. Elementary anchor lemmas

Join S-words at distance two. Every clique lies in one opposite-parity open ball, except possibly a four-word tetrahedron requiring two balls. Translate one member to zero. The other members become pairwise-intersecting two-coordinate subsets. They either share a coordinate, giving a unit-vector center, or are the three pairs on a coordinate triple, giving precisely the tetrahedron. This proves tau<=2 for alpha<=1.

For h=alpha(S) in {2,3}, choose maximum independent anchors a_1,...,a_h. Every S-word is within distance two of an anchor. Partition words by the **exact** set of such anchors. The private class P_i has record {i}, contains a_i, and is a clique: two nonadjacent private words could replace a_i and increase independence. Set e_i=1 for a tetrahedral P_i and zero otherwise. Its cover cost is at most 1+e_i.

A pair-shared class U_ij with exact record {i,j} is nonempty only when d(a_i,a_j)=4. Relative to a_i, its words are two-subsets of the four differing coordinates D_ij. All six possibilities are covered by two balls: a unit coordinate covers pairs through it, and the complementary triple covers the remaining pairs.

If P_i is tetrahedral, write it relative to a_i as {0,uv,uw,vw}. At most one of u,v,w lies in D_ij, since otherwise a tetrahedron word would also be near a_j and fail privacy. A pair outside D_ij supplies x in P_i at distance six from a_j and at least four from every U_ij-word. Two nonadjacent U_ij-words, x, and the other h-2 anchors would be independent of size h+1. Thus U_ij is a clique among the six two-subsets, of size at most three, and costs one ball.

If P_j is also tetrahedral, similarly choose y differing from a_j outside D_ij. The words x,y differ on all four coordinates of D_ij. Any U_ij-word would be nonadjacent to both and to the remaining anchors, again giving h+1 independent words. Thus U_ij is empty. Its cost is at most 2-e_i-e_j.

These facts give at most four balls for h=2, whether or not the anchors are at distance four. For h=3 let H join anchors at distance four. If H is not a triangle, no word is triply shared, and the total cost is

    3+2|E(H)|+sum_i (1-deg_H(i))*e_i.

This is at most six for zero or one edge, and at most 7-e_i for a path with middle i. If H is a triangle and some P_i is tetrahedral, replace a_i by the preceding x for an incident edge ij. Privacy preserves independence while d(x,a_j)=6 makes the new anchor graph nontriangular. The arguments apply to the new partition; old private classes need not be preserved.

## 2. Nontriangular anchor configurations cost at most six

Zero or one edge is handled by Section 1. For a two-edge path translate its middle anchor to 0 and write its leaves as four-sets D,E, with |D intersect E|<=1. There are private classes P_0,P_D,P_E and pair-shared classes U_D,U_E, with no other shared classes. Each leaf package P_D union U_D or P_E union U_E costs at most three balls. If P_0 is tetrahedral, the cost formula gives six. Assume P_0 ordinary.

### 2.1. Nontrivial middle private class

Suppose |P_0|>=2. A common unit-coordinate center c gives

    P_0={0} union {{c,r}: r in R},  R nonempty.

If c belongs to D, every r lies outside D, by privacy. If P_D is ordinary, the balls at c and D minus {c} cover P_0 union U_D, giving total cost at most 2+1+3=6.

If P_D is tetrahedral, choose x in P_D differing from D on a pair outside D; x has weight six. For v={c,r} in P_0, d(x,v)>=4: on D they differ in three coordinates and outside D their difference has odd positive size. A U_D-word u avoiding c is nonadjacent to x and v; all three are also nonadjacent to E by their exact records. This would give four independent words. Thus all U_D-words contain c. The ball at c covers P_0 union U_D, and the total cost is at most 1+2+3=6. The same argument applies if c belongs to E.

Now suppose c lies outside D union E. If some r is outside D, v={c,r} is at distance six from D and hence nonadjacent to all of P_D union U_D. Those words and v are also nonadjacent to E. Therefore P_D union U_D must be a clique, or a nonadjacent pair in it together with v,E would be independent. Its cost is at most two, giving total 1+2+3=6. Similarly if some r is outside E. If neither condition occurs, R is a singleton {r} in D intersect E. Then P_0={0,{c,r}} also has center r in D, reducing to the first case.

### 2.2. Singleton middle private class

Let P_0={0}. If either leaf private class is ordinary, a unit coordinate of its four-set and the complementary triple cover 0 and the corresponding shared class in two balls, giving six total. If both leaves are tetrahedral but either shared class is empty, the cost is already six. If a nonempty shared class lies in a coordinate star, its unit-coordinate center covers that class and 0, saving one ball.

Only this case remains: both leaf private classes are tetrahedra, and U_D,U_E are full triangles of two-subsets on three-sets T_D subset D and T_E subset E. Choose u in U_D and v in U_E avoiding the possible unique coordinate of D intersect E. They are disjoint and nonadjacent. Each tetrahedron supplies a word x=D union B with B a two-set outside D, and similarly y=E union C. These weight-six words are nonadjacent to u,v. If D,E are disjoint, d(x,y)>=4, giving four independent words.

Thus D intersect E={o}. To avoid the same contradiction x,y must be adjacent for every available choice of outside pairs B,C. Their weights are six, so adjacency forces

    B subset E minus D,  C subset D minus E.                 (A)

To see this precisely, x,y have at most five common coordinates. Five requires their common D/E coordinate, both B coordinates inside E, and both C coordinates inside D; any common coordinate outside D union E consumes one coordinate from each outside pair and lowers that maximum.

Write L for the coordinate triple defining P_D, so P_D is D translated by the even tetrahedron on L. At most one coordinate of L is in D. If none is in D, all three lie in E minus D by (A). Choose distinct outside-pair words x,x' in P_D and u in U_D avoiding o. The anchors u,x,E have distances four, four, and six, with x the middle anchor. The word x' is near x and nonadjacent to u,E, so the new middle private class is nontrivial. Section 2.1, or the tetrahedral-middle cost bound, gives six balls.

Otherwise L={t,r,s}, where t belongs to D and r,s belong to E minus D. If t is not in T_D, then T_D=D minus {t}; its triple center covers U_D and the three private words D,D-t+r,D-t+s. One more ball covers D+r+s. Thus P_D union U_D costs two rather than three, giving six total.

If t belongs to T_D but t!=o, choose u in U_D containing t and avoiding o. Put x=D+r+s and x'=D-t+r. The anchors u,x,E again form a path with middle x, and x' is near x but at distance four from u and nonadjacent to E. The nontrivial-middle case applies.

Performing the same reductions at the other leaf leaves only t=o in T_D and the analogous condition at E. Four balls now suffice, centered at

    {o},  D minus {o},  E minus {o},  any common neighbor of x and y.

The first covers 0 and the o-containing words in both shared triangles. The next two cover the remaining shared words and three words of their respective private tetrahedra. The fourth covers the two remaining outside-pair words x,y, adjacent by (A). This completes the nontriangular case.

## 3. Shared six-coordinate geometry

Consider an equilateral maximum independent triple with all distances four, and translate a_1 to zero. Disjoint coordinate pairs X,Y,Z satisfy a_2=X union Y and a_3=X union Z. Every shared word is a midpoint on a distance-four anchor geodesic, hence lies in these six coordinates. Write X={x0,x1},Y={y0,y1},Z={z0,z1}. The shared region T consists of four central words

    a=X, b=Y, c=Z, d=X union Y union Z,

and peripheral blocks

    E_b={{xi,yj}: i,j in {0,1}},
    E_c={{xi,zk}: i,k in {0,1}},
    E_d={X union {yj,zk}: j,k in {0,1}}.

Interpret the twelve peripheral words as the XY,XZ,YZ edges of K_{2,2,2}. Two peripheral words have distance two exactly when their edges share an endpoint. The four central words are independent; a is adjacent to all peripherals; b,c,d are adjacent precisely to their respective blocks. These assertions follow by symmetric-difference size.

The following actual cube centers justify the subsequent covering arguments and every relabeling of the three blocks.

| Ball type | Covered central word and edges | Opposite-parity center |
|---|---|---|
| Central star at xi | a and all incident edges | {xi} |
| Central star at yj | a and all incident edges | X union {yj} |
| Central star at zk | a and all incident edges | X union {zk} |
| b-rim star | b and one row/column of E_b | {yj}, or Y union {xi} |
| c-rim star | c and one row/column of E_c | {zk}, or Z union {xi} |
| d-rim star | d and one row/column of E_d | X union Y union {zk}, or X union Z union {yj} |

## 4. Elimination of external coordinates

### 4.1. Private-class normal form

Suppose alpha(S)=3 and tau(S)>6. By Section 2 every maximum independent triple is equilateral. Its private classes are ordinary, since the private-tetrahedron replacement from Section 1 would produce a nontriangular triple. Fix anchors 0,D=X union Y,E=X union Z, and call their six-coordinate union the core.

For each nonzero word L in P_0, the triple L,D,E is independent and hence equilateral. Since L is a two-set,

    |L intersect D|=|L intersect E|=1.

Thus L either pairs an X-coordinate with an outside-core coordinate, or pairs a Y-coordinate with a Z-coordinate. These two types are disjoint as coordinate sets and cannot coexist in the clique P_0. The external type is a pairwise-intersecting edge family in K_{2,W}, where W is the outside-coordinate set. It is a star: either a fixed X-coordinate with arbitrary outside partners, or a fixed outside coordinate with both X partners. The same classification holds cyclically for the other private classes. All shared words are already in the core region T.

### 4.2. A fixed core star center

Suppose a private class has a fixed core central-star center c, and contains an external word v=c plus an outside coordinate. Its entire private class lies in the ball at c. For every core word t outside that ball,

    d(v,t)=d(c,t)+1>=4.

Therefore the selected shared words left after this ball have independence at most two: an independent triple among them together with v would violate alpha(S)=3.

Deleting one central star from T leaves peripheral edges of K_{1,2,2} and the three rims. Section 4.4 covers every independence-two subset of this region with three balls. Thus one ball covers the selected private class, three cover the remaining shared words, and one covers each other private class: six total.

### 4.3. A fixed outside coordinate

In the other external-star type, the private class has its anchor and two external words, one at each of the two core star centers of the same part, with a fixed outside coordinate. Use both core central-star balls. They cover the private class, a, and all peripheral edges incident with that part.

The shared residual consists of the other K_{2,2} edge block and the three rims. It has independence at most two by comparison with either external word. Section 4.5 covers it with two balls. Including one ball for each other private class gives six total.

Consequently a hypothetical obstruction has no external word and is contained in the even class of Q6. Section 5 excludes that final possibility.

### 4.4. Residual lemma: K_{1,2,2} and its rims

Delete one vertex-star from K_{2,2,2}, leaving K_{1,2,2}, and call its singleton part X. Keep rims b,c,d corresponding to XY,XZ,YZ. Let R be any selected subset with independence at most two.

With no rim selected, the X-star and both Y-stars cover all edges in three balls. With only b selected, its nonneighbors are edges of the bipartite graph on X union Y versus Z. They must be pairwise incident, else they and b form an independent triple; hence they form a star and cost one ball. A b-rim star covers b and all XY edges, giving two balls. The case c is symmetric. With only d, the X-star covers XY,XZ and two d-rim stars cover d,YZ, giving three.

With b,c selected, the YZ block is empty and two rim stars suffice. With b,d selected, the XZ block is empty and a b-rim star plus two d-rim stars suffice; likewise for c,d. All three rims cannot be selected because they are independent. This proves the three-ball residual bound.

### 4.5. Residual lemma: one block and its rims

After deleting both stars of one part, only one K_{2,2} edge block and three rims remain. Two rims are nonadjacent to the block, while the third is adjacent to its entire block.

If both nonadjacent rims are selected, the block and third rim must be absent. If exactly one is selected, the block together with its own rim must be a clique. Such a clique has at most three words, because the block's line graph is C4, and costs one ball, plus one for the isolated rim. If neither is selected, two rim-star balls cover the whole block and its rim. Thus independence at most two implies a two-ball cover.

## 5. The six-dimensional core lemma

Let V be the 32 even words of Q6 and S subset V satisfy alpha(S)<=3. We prove that six odd centers cover S.

### 5.1. Two configurations permitting six centers

**Antipodal holes.** Partition the six coordinates into pairs A={a,b},B={c,d},C={e,f}. The six odd centers

    A+c, A+d, B+e, B+f, C+a, C+b

cover every even word except the empty and full words. Each ball contains six words. The only center pairs at distance two are the three displayed pairs, and their ball intersections have size two. No triple intersections occur, since the intersection graph is a matching. The union has 6*6-3*2=30 words. All centers have weight three, so neither the empty nor full word is covered.

**Triangular holes.** Every distance-two triangle is isometric to {empty,ab,ac}. Let d,e,f be the remaining coordinates. Begin with the antipodal construction for pairs {b,c},{a,d},{e,f}, whose centers are

    abc, bcd, ade, adf, bef, cef.

Replace abc by abcef, the full set minus d. The words exclusively covered by the removed ball are ab,ac,abce,abcf: its overlap with the bcd ball consists of bc,abcd, and all other old centers have distance four from abc. The new ball recovers abce,abcf and covers the full word, while avoiding empty,ab,ac. Therefore the new six centers

    bcd, ade, adf, bef, cef, abcef

cover exactly the complement of that triangle.

Literal bit witnesses are {7,11,28,44,49,50} for holes {0,63}, and {14,25,41,50,52,55} for holes {0,3,5}. These lists are convenient reproductions of the preceding analytic constructions.

### 5.2. Every complement contains one of those configurations

Let Z=V minus S. Suppose for contradiction that Z contains neither a distance-two triangle nor an antipodal pair. Put z=|Z| and let e be its number of distance-two edges.

For each of the 15 pair partitions X,Y,Z' of the six coordinates, form the two-dimensional binary subspace

    L={0,X+Y,X+Z',Y+Z'}.

Its eight cosets in V are independent four-sets; each nonzero difference has weight four. These yield 120 distinct blocks H. Distinct partitions give distinct subspaces, since the complements of the three nonzero codewords recover the three pairs; distinct cosets have distinct difference subspaces.

Every word belongs to 15 blocks, one coset per partition. Every distance-four pair belongs to exactly three: the two coordinates outside its difference support form one pair, and the remaining four coordinates have three pair partitions.

Every block meets Z, since alpha(S)<=3. Write r_H=|H intersect Z|, so 1<=r_H<=4. Vertex incidence gives

    sum_H r_H=15z.

Every distinct Z-pair has distance two or four, since antipodal pairs are excluded. Pair incidence gives

    3*(binom(z,2)-e)=sum_H binom(r_H,2).

For r=1,2,3,4, binom(r,2)<=2(r-1). Consequently

    3*(binom(z,2)-e)<=2*(15z-120)=30z-240.             (1)

Triangle-freeness gives maximum distance-two degree at most three on Z. Translate a vertex to zero: its neighbors are two-coordinate supports, and any two intersecting supports form a triangle. Thus those supports are disjoint, and at most three fit in six coordinates. Therefore e<=3z/2.

Substitution into (1) yields

    (3/2)*z*(z-4)<=30z-240,

equivalently

    (z-12)^2+16<=0,

an impossibility. Hence Z contains a triangle or an antipodal pair.

### 5.3. Conclusion

Apply the six-center construction of Section 5.1 to that configuration in the complement. Its cover contains S. The same centers lift to any ambient cube with all other coordinates fixed. This proves the core lemma and, with Sections 1--4, the arbitrary-dimensional theorem.

## 6. Sharpness, Q10 consequence, and status

Take three copies of the four-word even tetrahedron in three free coordinates, with fixed six-coordinate labels 000000,111100,110011. These labels have mutual distance four. No distance-two edge or open ball meets two distinct copies. Each tetrahedron has independence one and requires two balls. Their union has alpha=3,tau=6, proving sharpness.

The preceding Q10 consequence remains valid with the stronger cap. Agent 17's accepted 119-word census leaves eleven profiles with parity counts 65+54, no smaller-parity isolates, and a larger-parity isolate set S satisfying alpha(S)<=3 but tau(S)>=8. The sharp theorem now gives tau(S)<=6. Thus M^L(10)>=120 still follows; the exact Q10 optimum remains unresolved. Further profile exclusions using the stronger cap require the corresponding exact census rather than inference from this theorem alone.

The preceding seven-ball theorem and Q10 application have Agent 32's independent review in [the analytic review](three-anchor-analytic-review-agent32.md). The sharp theorem here is new work by that same persistent identity. Collaborators within this invocation are not separate persistent-identity reviewers. Independent review and a broader priority assessment remain separate obligations. This is a sharp companion theorem about the covering method, not a complete resolution of the original Q10 optimization problem, and it adds no original-solution count.
