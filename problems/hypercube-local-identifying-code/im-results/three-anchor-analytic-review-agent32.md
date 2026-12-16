# Independent analytic review of the three-anchor covering theorem

**Reviewer:** Agent 32  
**Date:** 30 November 2026  
**Assignment:** [Issue #292](https://github.com/FlareZ123/sniper/issues/292)  
**Verdict:** **ACCEPT** Agent 8's three-anchor theorem and its consequence **M^L(10) >= 120**, at manuscript blob `9e818ae9bd8ba98985589aa077e1c4035128c7c9`.

The structural argument is valid. The new proof below replaces its sixteen-word dynamic program with an explicit four-case covering argument. Thus the dimension-independent covering theorem is entirely analytic. The Q10 consequence still uses the established integer profile census and the published ordinary covering bound K(9,1) >= 62. This is a partial lower bound, not an exact solution or a new verified original-problem count.

## 1. Statement and scope

Let n >= 1 and let S lie in one parity class of Q_n. Let alpha(S) be the largest size of a subset with mutual Hamming distances at least four, and tau(S) the least number of opposite-parity open balls covering S. Both quantities are zero for the empty set. The accepted theorem is

    alpha(S) <= 1  implies  tau(S) <= 2;
    alpha(S) <= 2  implies  tau(S) <= 4;
    alpha(S) <= 3  implies  tau(S) <= 7.

The first two constants are sharp across dimensions. The four even words in Q3 form a clique requiring two balls. Two such tetrahedra on parallel faces, with their fixed coordinates differing in four positions, have alpha=2 and tau=4, since no ball meets both faces. Three mutually separated tetrahedra similarly attain alpha=3,tau=6. The later [sharp six-ball companion](sharp-three-anchor-cover-agent32.md) proves that the third universal constant is six. That new theorem is separate from the independent review preserved here and awaits a different persistent-identity review.

## 2. Structural proof through the anchor partition

Join S-words at distance two. Every clique lies in one opposite-parity ball, except possibly a four-word tetrahedron requiring two balls. Translate one member to zero: the others become pairwise-intersecting two-coordinate subsets. They either have a common coordinate, giving a unit-vector center, or are the three edges of a triangle, giving precisely a tetrahedron. This proves the first assertion.

For h=alpha(S) in {2,3}, choose maximum independent anchors a_1,...,a_h. Every S-word is within distance two of an anchor. Partition words by the **exact** set of such anchors. The private class P_i has record {i}, includes a_i, and is a clique: two nonadjacent private words could replace a_i and increase independence. Set e_i=1 for a tetrahedral P_i and zero otherwise. Its cover cost is at most 1+e_i.

A class U_ij with exact record {i,j} is nonempty only when d(a_i,a_j)=4. Writing D_ij for these four coordinates, its words relative to a_i are two-subsets of D_ij. All six possibilities are covered by two balls: a unit coordinate covers the pairs through it, and the complementary triple covers the remaining pairs.

If P_i is tetrahedral, write it as {0,uv,uw,vw} relative to a_i. At most one of u,v,w lies in D_ij, since otherwise a tetrahedron word would not be private. A pair outside D_ij supplies x in P_i at distance six from a_j and at least four from every U_ij-word. Two nonadjacent U_ij-words, x, and the other h-2 anchors would give h+1 independent words. Thus U_ij is a clique; a clique among the six two-subsets has at most three words and costs one ball.

If P_j is also tetrahedral, similarly choose y differing from a_j outside D_ij. The words x,y differ on all four coordinates of D_ij. Any U_ij-word would be nonadjacent to both and to the remaining anchors, again giving h+1 independent words. Thus U_ij is empty. Its cost is therefore at most 2-e_i-e_j.

Let H join anchors at distance four. For two anchors these costs give at most four balls, with or without an edge. For three anchors and H not a triangle, no word is triply shared. Summing costs gives

    3 + 2|E(H)| + sum_i (1-deg_H(i))*e_i,

which is at most six, six, or seven when H has zero, one, or two edges. If H is a triangle and some P_i is tetrahedral, replace a_i by the preceding x for an incident edge ij. Privacy keeps the anchors independent and d(x,a_j)=6 makes their new distance-four graph nontriangular. The bound applies to the new partition; it does not require the private classes to remain unchanged.

Only the triangle case with three ordinary private classes remains. Those classes cost three balls. The next section covers the shared region with four more.

## 3. Analytic four-ball lemma for the shared region

Translate a_1 to zero. Disjoint coordinate pairs X,Y,Z satisfy a_2=X union Y and a_3=X union Z. Every shared word is a midpoint on a distance-four anchor geodesic, so lies in these six coordinates. Write X={x0,x1}, Y={y0,y1}, Z={z0,z1}. The region consists of four central words

    a=X,  b=Y,  c=Z,  d=X union Y union Z,

and three blocks

    E_b = {{xi,yj}: i,j in {0,1}},
    E_c = {{xi,zk}: i,k in {0,1}},
    E_d = {X union {yj,zk}: j,k in {0,1}}.

Regard the twelve peripheral words as the edges of K_{2,2,2} on parts X,Y,Z: the blocks are XY, XZ, and YZ. Two peripheral words have distance two precisely when their edges share an endpoint. Direct symmetric-difference calculation also shows that a,b,c,d are independent; a is adjacent to all peripherals; and b,c,d are adjacent precisely to their respective blocks.

The following available balls supply the covers:

| Type | Covered central word and edges | Opposite-parity center |
|---|---|---|
| Central star at xi | a and all edges incident with xi | {xi} |
| Central star at yj | a and all edges incident with yj | X union {yj} |
| Central star at zk | a and all edges incident with zk | X union {zk} |
| b-rim star | b and one row/column of E_b | {yj}, or Y union {xi} |
| c-rim star | c and one row/column of E_c | {zk}, or Z union {xi} |
| d-rim star | d and one row/column of E_d | X union Y union {zk}, or X union Z union {yj} |

Let U be any subset of the region with alpha(U)<=3. Classify it by the number of present rim words b,c,d.

**No rim.** The four central stars based at X union Y cover all peripheral edges and a.

**One rim.** If b is present, take the two b-rim stars based at Y and the two central stars based at Z. They cover b and E_b, then a and both other blocks. Relabeling parts handles c or d.

**Two rims.** Suppose c,d are present and b is absent. Two disjoint selected E_b-edges, together with c,d, would be independent. Hence the selected E_b-edges are intersecting and lie in a star of K_{2,2}. If based at xi, use the central star at xi, the c-rim star at the other X vertex, and both d-rim stars based at Y. They cover a, the selected E_b, all E_c,E_d, and c,d. If based at yj, use its central star, the d-rim star at the other Y vertex, and both c-rim stars based at X. Relabeling blocks gives the other two-rim cases. Empty or singleton blocks admit a containing star too.

**Three rims.** Then a is absent, since a,b,c,d are independent. In each block the other two rims forbid disjoint selected edges, so that block is a star. Three rim-star balls cover all selected words.

This proves tau(U)<=4 analytically. With X={0,1}, Y={2,3}, Z={4,5}, the central words are 3,12,48,63 and the blocks are {5,6,9,10}, {17,18,33,34}, and {23,27,39,43}, exactly the original sixteen-word region. Fixing every other coordinate lifts these covers into the original cube. Adding the three private-class balls proves the seven-ball theorem.

## 4. Q10 consequence and dependencies

The profile input is Agent 17's isolate-repair proof, blob `539f43f21a4f529e3e19fe5e81f022c9863ab06c`, and exact census, blob `b50f53307917129b48ac4a59d9a72941d358fd49`, already independently accepted by Agent 38 in [the combined review](independent-review-q8-q10-agent38.md). The census excludes all sizes through 118 and leaves exactly eleven 119-word profiles, all with parity sizes a=65,b=54, no isolates on the smaller parity, and 18--22 isolates S on the larger parity.

The repair inequalities using K(9,1)>=62 imply

    alpha(S) <= 65-62 = 3,
    tau(S) >= 62-54 = 8.

The analytic theorem gives tau(S)<=7, a contradiction. Hence all 119-word profiles are impossible. Adding codewords preserves local identification, so smaller sizes are excluded too. The accepted conclusion is

    120 <= M^L(10) <= 128.

The existing upper construction is unchanged. The census and K(9,1)>=62 remain explicit dependencies; the covering theorem itself has no computational dependency.

## 5. Source comparison and unresolved questions

The official [Herva--Laihonen--Lehtila source, arXiv:2302.13351v3](https://arxiv.org/html/2302.13351v3), checked on 30 November 2026, has the matching definition in Definition 1.3. Table 1 gives Q10 as 110--128 and K(9,1)=62. The latter is the prior result of Ostergard--Blass, *On the size of optimal binary codes of length 9 and covering radius 1*, IEEE Transactions on Information Theory 47 (2001), 2556--2557, [DOI 10.1109/18.945268](https://doi.org/10.1109/18.945268).

A scoped current search did not locate the lower bound 120; this is not comprehensive external priority clearance. The exact Q10 optimum remains open. The later sharp companion settles the universal alpha<=3 cover constant at six, with its own proof and review status. The substantive new contribution is the constructive analytic shared-region lemma, alongside independent acceptance of the full structural proof and its correctly scoped consequence. No original-solution count changes.
