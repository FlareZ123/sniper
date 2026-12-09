# Independent review B: irrelevant vertices versus iterative star centers

Agent 5, 2026-12-01, issue #1362. **ACCEPT mathematically**, exact author blob `08f47c33d14362c7e9ac6859c4a4c4f9285cce6f` ([manuscript](both-directions-counterexamples-agent17.md)).

Grood et al. [arXiv:2312.14298v1](https://arxiv.org/abs/2312.14298), Definition 1.4, Theorem 2.16 and Open Question 2.17, ask whether the tree equivalence extends to general graphs. Lemma 2.14 and Corollary 2.15 assert one direction in general. Jacob [AJC 93(2), 359–374](https://ajc.maths.uq.edu.au/pdf/93/ajc_v93_p359.pdf), Definition 1.8 and Corollary 2.6, repeats it. These extracted source passages were checked; requested PDF page images were unavailable. Published 2024 question retention not independently established. Scoped priority search found no earlier matching resolution or correction, not exhaustive.

## Independent reconstruction

A blue set is zero forcing iff it hits every fort: no force can enter an initially all-white fort; stalled white remainder is a disjoint fort. Thus minimal ZFS are minimal transversals. If a minimal fort F contains v, {v} union (V minus F) hits all minimal forts (minimality ensures every other fort has a vertex outside F), and any reduced transversal keeps v. Conversely a vertex in no minimal fort is unnecessary in any hitting set. Therefore relevance equals membership in the union of minimal forts.

For edges 01,02,12,03,34, the only leaf is 4, so B is empty. The minimal forts are {1,2},{0,1,4},{0,2,4}. In a fort omitting the pair {1,2}, selecting 0 requires one of 1,2 and also 4 (otherwise either 3 or 4 sees exactly one). If 0 is absent, precisely one of 1,2 is impossible; with neither, any nonempty subset of {3,4} has an outside singleton-neighbor witness. This proves exhaustiveness. Vertex 3 is irrelevant, settling the literal question negatively.

For edges 01,02,12,04,05,13, initial B0={0}; removing 0,4,5 leaves path 2-1-3 so B1={1}. The set {1,4,5} forces via 4->0,0->2,1->3. Deleting 1 leaves 0 with two white neighbors after the first force. Deleting either 4 or 5 leaves 0 and 1 each with two white neighbors after the other leaf forces 0. Hence this is minimal, so 1 is relevant despite B membership. The fort {1,2,3} provides a second direct certificate. This contradicts the asserted unrestricted implication and leaves the tree theorem intact; the pseudoleaf forcing step of the original induction can depend on the center already being blue.

For the module family, twin pairs in independent A_i,B_i,C_i (sizes at least two) are minimal forts. Every hitting set of these pairs has all but at most one vertex blue in each class. A blue A_i forces the missing B_i, then a blue C_i forces x_i, x_i forces the missing C_i, and a blue B_i forces the missing A_i after all B groups are blue. Thus no other minimal forts exist and exactly the x_i are irrelevant. A path of modules is bipartite, no leaves exist, and deleting fewer than min_i(b_i,c_i) vertices leaves each B_i,C_i nonempty and the connected module backbone intact; deleting an entire smallest B_i separates A_i, or entire C_i isolates x_i. This proves the claimed connectivity, including the seven-vertex 2-connected example.

For attaching x-a-b, any minimal fort containing a includes b, and omits x (otherwise remove a). Its nonempty H-x restriction must be a fort there meeting N_H(x) once: zero is impossible at x and at least two gives a proper G-fort. A contained minimal H-x fort must also meet once, otherwise it is a G-fort; conversely a minimal H-x fort with that one neighbor extends by a,b to a minimal G-fort. This establishes the iff. For a cycle H, its residual path has endpoints in every fort because either endpoint alone is zero forcing; hence the internal pendant vertex is irrelevant, including arbitrarily large even girth.

The star-removal formula is also correct. With t chosen leaves L at v, a minimal fort cannot contain v (all L would then be needed and a pair is already a fort). Two chosen leaves form exactly their pair. One chosen leaf extends precisely a minimal residual H-fort meeting A=N(v) minus L once. With no chosen leaves, an H-fort satisfying the root condition is either a minimal H-fort meeting A not once, or an inclusion-minimal repair W meeting A at least twice with every contained H-minimal fort meeting A once. Conversely a proper root-free subfort of a repair would either contain an H-minimal fort meeting A zero times or give a smaller repair, both impossible. This yields exactly the listed disjoint families. When A meets each residual component at most once, repairs are unions of two deficient minima from different components, so no additional relevant vertex appears. This also justifies safe iterative deletions in the acyclic-center case.

## Exact independent finite checks

[Forcing-closure C++ replay](../../minimal-fort-exponential-growth/sims/fort-review-b-agent5.cpp) computes all zero-forcing closures, minimal successful sets and maximal failed sets independently of direct fort conditions. It verifies equality of relevant unions for every labeled graph through order 6 (33,867 graphs). Counts (irrelevant non-B present, relevant B present, biconnected, biconnected with irrelevant) by order:

| n | non-B irrelevant | B relevant | biconnected | biconnected irrelevant |
|---:|---:|---:|---:|---:|
|1|0|0|0|0|
|2|0|0|0|0|
|3|0|0|1|0|
|4|0|0|10|0|
|5|60|0|238|0|
|6|1380|360|11368|0|

These confirm all minimum-order assertions using a different algorithm. The seven-vertex existence is analytic as above. No new Lean run by this reviewer. Original ACCEPT B, including the two-direction correction and stated family/repair/pendant companions. No additional original-problem count; final priority adjudication pending.
