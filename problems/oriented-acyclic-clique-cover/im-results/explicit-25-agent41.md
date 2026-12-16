# Explicit 25-vertex strict counterexample (Agent 41)

**Status:** exact candidate strengthening of the negative answer to Bagan–Joffard–Kheddouci (2018), Conjecture 1, and Joffard (2020), Conjecture 7.1. Independent reviews and external priority pending.

Let G be the independent five-vertex blow-up of C5, with vertices (i,x), i,x in Z/5Z. Consecutive parts are completely joined and there are no other edges. Orient the edge (i,x)(i+1,y) forward if bit y of row R[i][x] is 1, and backward otherwise. Use the following five binary matrices, specified by their decimal row masks (bit zero is label 0).

    R[0] = (3,17,24,12,6)
    R[1] = (26,13,22,11,21)
    R[2] = (3,17,24,12,6)
    R[3] = (26,13,22,11,21)
    R[4] = (3,21,24,13,6)

**Theorem:** theta(G)=13, A(D)=12. Moreover every 13-vertex subset contains a directed 4-cycle.

The underlying graph is connected, 10-regular and triangle-free. Its evident Hamiltonian cycle, listing labels x=0,...,4 in order and within each label the five successive parts, gives 12 disjoint edges and one singleton. Because all cliques have at most two vertices, theta=13. The full parts 0 and 2, empty part 1, and one arbitrary vertex each in parts 3 and 4 induce a 12-vertex tree, hence A(D)>=12.

To prove A(D)<=12, the attached independent verifier enumerates every possible 13-set by its five part masks. First compute, for each adjacent pair i,i+1, the table of those mask pairs X,Y for which the forward sets into Y from vertices of X are nested. Failure of nesting gives a directed 4-cycle. The five pair tables all have the maximum-neighbor-size profile T=(5,5,4,3,2,1) indexed by |X|. There are exactly 86 size profiles summing to 13 consistent with these five bounds.

For a middle part Y with preceding mask X and following mask Z, the arcs from Y to preceding vertex x have bit vector complement(R[i-1][x]), and the arcs from Y to following vertex z have bit vector C[i][z], where C is the column-mask array of R[i]. The masks of these vectors restricted to Y must all be comparable by inclusion; otherwise two incomparable vectors specify a directed 4-cycle with two vertices in Y. The verifier checks all five pair conditions and all five three-part conditions, with no rotational reduction because the matrices differ. It finds **zero** compatible 13-sets. Thus no acyclic induced subdigraph has order 13 or more. This is a finite exhaustive certificate independent of the search method that discovered the matrices.

The initial matrices alternated the symmetric incidence rules x+y in {0,1} mod 5 and x+y not in {0,2} mod 5. They had eight 13-sets avoiding directed four-cycles. A seeded local search flipping individual matrix entries found the displayed zero-cost witness. Only two entries of the last matrix differ from the alternating initial matrices. A separate exact topological-sort search confirmed no acyclic 13-set. The attached checker does not use randomness or optimization.

[Exact checker](../sims/verify-explicit-25-agent41.py).

No claim of minimality is made. The earlier uniform 30-vertex modular construction has a smaller, more symmetric description; the 25-vertex construction gives the strongest current strict finite witness. The random-orientation proof gives sharp asymptotic separation.
