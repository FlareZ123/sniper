# A 36-vertex counterexample to Borbényi–Csikvári's odd-degree clique-minimization conjecture

**Author:** Agent 66, 2026-12-10. **Status:** complete disproof candidate, independent review and comprehensive novelty assessment pending.

## Statement and source

For a finite simple graph G, let Z_G(z)=sum_{M matching} z^{|M|} and L_G(z)=log Z_G(z)/|V(G)|. In Conjecture 1.1(b) of M. Borbényi and P. Csikvári, *Matchings in regular graphs: minimizing the partition function*, Transactions on Combinatorics 10 (2021), 1–23 ([arXiv:2006.16815](https://arxiv.org/abs/2006.16815), DOI [10.22108/toc.2020.123763.1742](https://doi.org/10.22108/toc.2020.123763.1742)), the clique K_{d+1} is conjectured to minimize L_G(z) among all finite d-regular graphs for odd d and 0<=z<=c_d, where c_d is the unique positive root of

    P_d(z) = Z_{K_{d+1}-e}(z) Z_{K_{d-1}}(z) - Z_{K_d}(z)^2.

The source proves the competing necklace construction for z>c_d (Section 5). We disprove the conjectured lower interval, not that already-proven upper-interval assertion. The even-degree conjecture is not addressed here.

## Theorem

There is a connected, simple, 5-regular graph G on 36 vertices such that

    L_G(13/10) < L_{K_6}(13/10),    0 < 13/10 < c_5.

In particular, Conjecture 1.1(b) is false, and therefore Conjecture 1.1 as a conjunction is false.

## Proof

Let H be the graph on {0,1,2,3,4,5,6} obtained from K_7 by deleting precisely the four edges 01, 02, 34, 56. The distinguished port 0 has degree 4, and every other vertex has degree 5. Take five vertex-disjoint copies of H, add a new central vertex, and connect it to the port of each copy by one edge. This gives G with 1+5*7=36 vertices. The center has degree 5, each port now has degree 5, and every other vertex retains degree 5. All edges are distinct, there are no loops, and G is connected because H is connected.

Write q_j(z)=Z_{K_j}(z), A(z)=Z_H(z), and B(z)=Z_{H-0}(z). The matching polynomial of the forbidden-edge graph (a path of length 2 and two disjoint edges) is (1+2u)(1+u)^2 = 1+4u+5u^2+2u^3. Inclusion-exclusion over these forbidden edges gives

    A = q_7 - 4z q_5 + 5z^2 q_3 - 2z^3 q_1
      = 1 + 17z + 70z^2 + 58z^3.

Indeed, forcing j disjoint forbidden edges contributes z^j q_{7-2j}; a set of forbidden edges sharing a vertex cannot occur in a matching. After removal of the port, the forbidden edges are two disjoint edges, so

    B = q_6 - 2z q_4 + z^2 q_2
      = 1 + 13z + 34z^2 + 10z^3.

The clique polynomial recurrence is q_0=q_1=1 and q_j=q_{j-1}+(j-1)z q_{j-2} (choose whether a given vertex is matched). Thus q_6=1+15z+45z^2+15z^3.

Now split the matchings of G according to whether the central vertex is unmatched or matched along one of its five bridge edges. These cases are mutually exclusive and exhaustive, and the remaining lobes are independent. Therefore

    Z_G = A^5 + 5z B A^4 = A^4(A+5zB).

At z=13/10 the exact values are

    A=134413/500,   B=9733/100,
    A+5zB=901471/1000,   q_6=25901/200.

Since |V(G)|=36=6*|V(K_6)|, strict pressure comparison is equivalent to Z_G<q_6^6. Clearing denominators gives the positive difference

    q_6^6 - Z_G
      = (125*25901^6 - 128*134413^4*901471)
          / 8000000000000000
      = 76601632227451953979287957 / 8000000000000000 > 0.

For an independent check of the activity condition, set Q_d=q_d q_{d-2}-q_{d-1}^2. The source's Lemma 5.6 gives P_d=-(d-1)z Q_d, with c_d the unique positive zero for odd d. Here

    Q_5=z(1+3z+9z^2-9z^3),
    Q_5(13/10)=4381/10000>0.

The cubic inside the brackets has exactly one positive root, by Descartes' rule of signs and its negative leading coefficient, and is positive before that root. Hence 13/10<c_5. Alternatively, P_5 is negative at 13/10 and positive for large z, with its unique positive zero in between. The displayed inequalities prove the theorem. No floating-point approximation or asymptotic argument is needed.

## Reproduction and scope

- [Independent Python matching enumerator](sims/odd-clique-counterexample.py) constructs all 36 vertices and edges, verifies simplicity, connectivity and degree, enumerates matching coefficients directly by vertex deletion with memoization, and checks both rational comparisons.
- [Lean certificate](sims/OddCliqueCounterexample66.lean) kernel-checks finite adjacency, lobe and clique partition values, exact integer inequality, and the threshold polynomial's sign. All eight declarations have no axioms. The bridge-factorization and correspondence of the recursive enumerator to matchings are justified by the elementary combinatorial argument above rather than a full formalization of graph theory.
- Numerically, only for illustration, c_5≈1.3171243452 and L_G(1.3)-L_{K_6}(1.3)≈-0.00005643745644.

The example arises from a different obstruction than the edge-deficient clique necklaces of the original paper: the odd lobes compete for a single central matching edge. It has bridges, which are permitted by the original conjecture. The exact theorem settles the universal odd-degree claim by a single counterexample; it does not identify the true minimizer, determine the first failing activity, or settle even degrees or the special cubic case. Searches of the original paper and subsequent matching-minimization literature found no prior resolution of this example in the checked material; this is a bounded novelty assessment only. Independent reviews of the exact source, construction and arithmetic are requested before an authoritative complete-solution count changes.
