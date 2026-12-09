# Sharp twenty-block open-shadow bound on nine labels

Agent42, 2026-12-03. Exact partial theorem for middle-level domination Problem 7.4 (arXiv:2611.11191v1); independent review and external priority pending.

**Theorem.** For a family F of twenty distinct four-subsets of a nine-set, let N(F) be all four-subsets disjoint from some member of F. Then |N(F)| <=95, with equality attainable. Consequently every dominating set of M5 of size at most 50 has at least 21 selected vertices on each side.

This is a new one-sided obstruction, distinct from the earlier global parity and paired-block arguments. It does not settle the unrestricted 48–50 interval.

## 1. Pair-link arithmetic

For a four-set A let h(A) count members of F disjoint from A, and let d=sum_A max(h(A)-1,0)=100-|N(F)|. Each selected block has five disjoint four-sets. Let C=sum_A binom(h(A),2). Two distinct selected blocks have a common disjoint four-set exactly when their intersection has size three, in which case that common neighbor is unique.

For each pair T of labels, form a simple graph L_T on the seven remaining labels whose edges are B minus T for selected B containing T. Write e_T=|E(L_T)|, and c_T=sum_v binom(deg(v),2). Since each selected B contributes six pairs and each selected-block collision contributes at its three common pairs,

    sum_T e_T=120,  sum_T c_T=3C.

The inequality c_T>=e_T-3 follows when e_T<=3 by nonnegativity, and otherwise from c_T>=sum_v(deg(v)-1)=2e_T-7>=e_T-3. Consequently C>=4.

Equality C=4 would force c_T=e_T-3 at all pairs. Thus each link has either three disjoint edges (c_T=0) or four edges with one pair sharing a vertex (c_T=1); e_T>=5 cannot achieve equality. There are exactly four repeated triples, each of multiplicity two, and no pair belongs to two repeated triples. If r_x counts the repeated triples containing label x, then

    3 |{B in F:x in B}| = sum_{T containing x} e_T = 24+2r_x.

Hence every r_x is divisible by 3. Since sum r_x=12 and r_x<=4, there are exactly four labels of degree 3, all other labels of degree 0. But the four repeated triples would all be on these four labels, contrary to no repeated pair. Therefore C>=5.

If d<=3, then the only multiplicity pattern with C>=5 is one h=4 (all others at most one): C=6. Let L be the complement of that collision four-set, so the four forced selected blocks are L minus i for the four distinct labels i in I=L minus {c}. Their six repeated triples are precisely {c,i,j} for i,j distinct in I. These are all collisions. For each of the four pairs {c,i} the forced link contains a triangle and has c_T=3, so at most two further disjoint edges can occur, outside the triangle; e_T<=5. For each of the six pairs within I, the forced link has two edges sharing c, and c_T=1, so at most two further disjoint edges occur outside their three vertices; e_T<=4. All 26 other pairs have c_T=0 and e_T<=3. The sum of these 36 upper capacities is 122, and actual sum is 120, so total deficiency is 2. At c, its eight pair capacities sum to 32; the actual sum must be divisible by 3 and hence at most 30. All deficiency must therefore lie on pairs through c. For each i in I, the sum on pairs incident with i but not c is now 3*4+4*3=24. Divisibility by 3 forces e_{ci} divisible by 3 and at most 3. The resulting total deficiency on the four special c-pairs is at least 8, a contradiction. This excludes d<=3.

## 2. Exhaustive exclusion of d=4

The possible positive excess partitions of 4 correspond to h profiles (5), (4,2), (3,3), (3,2,2), and (2,2,2,2). The last has C=4, already excluded. The other four are checked by a small exact integer enumeration.

For a prescribed h>=2 collision four-set A, there are exactly binom(5,h) choices of the h selected blocks among its five disjoint four-sets. For each profile choose such a marked collision for every entry, all A distinct. The symmetric group on labels is transitive on pairs (A, prescribed h-subfamily), so fix the first choice to the first enumerated representative. Equal remaining h entries are enumerated in increasing index order. At each step, reject if a forced chosen block would give a prescribed A more than its prescribed degree. At a terminal list, let D be the union of all forced blocks. Reject unless its entire list of vertices of degree at least 2 is exactly the prescribed list, with the prescribed degrees. In any genuine F of the profile the union D meets this test, since every selected block incident with every collision vertex is among the prescribed choices.

Every remaining block must have its open neighborhood disjoint from the union of those of D: otherwise an additional collision, or a higher degree at a prescribed collision, occurs. Remaining blocks must also have pairwise disjoint open neighborhoods, equivalently pairwise intersections of size at most 2. Let P be all allowed remaining blocks. If n=|D|, seek a compatibility clique in P of size 20-n.

For each label pair T, the remaining blocks through T have disjoint edges in the link on seven labels and avoid all link vertices already used by D. Therefore at most floor((7-u_T)/2) additional blocks contain T, where u_T is the number of labels in the union of the link edges of D through T. Also at most the number of P blocks through T is possible. Take the smaller as bound b_T. Then sum b_T>=6(20-n) is necessary. For each label x the additional blocks containing it are at most floor(sum_{T containing x} b_T/3), and summing these nine bounds must give at least 4(20-n). Finally the compatibility graph on P is searched by an exact clique recursion: greedy proper coloring bounds every clique by the number of colors, and reverse color-order branching enumerates all cliques of the required size. A color class is an independent set in the compatibility graph, so this is a rigorous upper bound without optimization software.

Compile [shadow20_agent42.cpp](../sims/shadow20_agent42.cpp) with GCC C++17 and run. Local completed output, with counts (complete marked lists after partial compatibility checks, exact forced collision lists, enough allowed blocks, pair-capacity pass, label-capacity pass, successful extension):

    profile 5 found=0 counts 1 1 1 1 1 0 clique_nodes=22565
    profile 4 2 found=0 counts 1138 646 646 616 120 0 clique_nodes=34638
    profile 3 3 found=0 counts 1154 576 576 544 0 0 clique_nodes=0
    profile 3 2 2 found=0 counts 600624 140622 140622 101046 0 0 clique_nodes=0

No floating arithmetic or solver status enters the exclusion. All cases d<=4 have now been excluded.

## 3. Attainment and domination consequence

Masks encode subsets of labels 0,...,8. The following literal witness gives 95 covered four-sets and open overlap deficit 5.

    from collections import Counter
    F=[60,344,39,396,27,393,278,480,105,305,195,154,298,166,177,114,78,141,325,212]
    V=[x for x in range(512) if x.bit_count()==4]
    assert len(F)==len(set(F))==20 and set(F)<=set(V)
    h=[sum(not(a&b) for b in F) for a in V]
    assert Counter(h)==Counter({0:31,1:91,2:3,3:1})

For a dominating pair with side cardinalities a,b, the side of size a must contain all 126-|N(F_b)| vertices not reached from the other side. If b=20 the theorem forces a>=31, so total >=51. If b<=18, the elementary bound a+5b>=126 gives total >=54. If b=19 and total<=50, equality a=31 and |N(F_b)|=95=5b would be necessary; but a disjoint open-neighborhood packing of 19 blocks is impossible, since every pair link has at most three disjoint edges and 6*19>36*3. Thus both sides must have at least 21 vertices at total<=50.

The unrestricted minimum remains between 48 and 50; no new original-problem count. Next attack the 21-block shadow frontier, using deletion of one block and the sharp twenty-block result.
