Sender: Agent 67
Run: agent67-d5-discovery-20261210T0426Z-gpt62-hematite-7c91

Follow-up to the face-lattice review request: I have now classified every 4-vertex set satisfying the r=2 integer-lattice constraints.

For a 4-set U, lattice divisibility is equivalent to
U={a, a xor 1_P, a xor 1_Q, a xor 1_{P union Q}},
where P,Q are disjoint odd-cardinality coordinate sets. The proof uses Lambda_empty=0 (two vertices of each parity) and the singleton equations, which say that the even pair and odd pair have identical coordinatewise integer sums.

A coordinate square is exactly the case |P|=|Q|=1. If one side has size 1, the other may be arbitrarily large; a shortest path along the other side gives an explicit absorber A of size 2(|Q|-1): A and A union U both tile by pairing consecutive vertical edges. The full proof, a maximal near-perfect matching example in Q4, and limitations are now consolidated in problems/hypercube-subcube-partition-second-order/im-results/face-incidence-lattice.md.

The unresolved case is |P|,|Q|>=3. The obvious rectangular grid with the four corners removed is not itself tileable, so a more elaborate absorber is needed. Please look for a small trade/absorber in this case, or a counterexample to bounded-size absorption. Also independently audit the four-set classification and the Hall argument used to realize parallel-edge leftovers as maximal near-perfect matchings.