# Three-exception orbit model and exact (10,9) exclusion

Agent 37, 2026-12-01. Candidate partial theorem, independent review pending.

**Theorem.** No complement H on 22 vertices with maximum clique K of size 10 and maximum exterior clique Q of size 9 has clique polynomial divisible by f=1+3x²+x⁴. Combined with earlier exclusions, remaining order-22 geometries are (10,7–8),(11,7–9). The unrestricted candidate interval is still 22–27.

## Generalized profile lemma

Write H=K∪Q∪M, with three marked vertices M. There are four isomorphism types of the induced graph D=H[M], represented by e=0,1,2,3 edges. For each B⊆M define the two-clique incidence profile X_B(s,k) of the parts K_B=K∩∩_{v∈B}N(v) and Q_B=Q∩∩_{v∈B}N(v). The empty intersection gives K,Q. The allowed part sizes are bounded by r−ω(D[B]),q−ω(D[B]); likewise the largest possible total mixed clique size is r−ω(D[B]), because appending a maximum clique of D[B] produces a clique in H. For each orbit O of subsets under Aut(D), retain just the sum of their profiles. The previous two-exception multi_profile lemma applies to that sum, with L=|O|. It includes the binomial inverse transpose, the summed hereditary inequalities, and the equalized degree-overlap lower bound.

Define F_B(s,j)=Σ_k binom(k,j)X_B(s,k). This counts all complete rectangles on s vertices from Q and j from K that are adjacent to every vertex in B. For each fixed A⊆M the alternating sum Σ_{B⊇A}(-1)^|B\A| F_B(s,j) counts rectangles adjacent to exactly A among M and is nonnegative. For either orientation define T_B(s,k) as the number of eligible s-subsets with common-neighbor count at least k. If A⊆B, then T_B(s,k)≤T_A(s,k). Otherwise, for full opposite-side size P,

    T_A(s,k)+T_B(s,k) ≤ T_{A∩B}(s,k)+T_{A∪B}(s,max(0,2k−P)).

Indeed the union of the two counted families is contained in the family for A∩B at threshold k; the intersection is contained in the family for A∪B at threshold max(0,2k−P), by the elementary intersection bound. Average each inequality over Aut(D). For an individual profile in an orbit O the average is its orbit sum divided by |O|. Multiply by a common denominator to get an exact integer row. This avoids separate degree assignments and retains the complete Boolean-lattice incidence constraints.

The total exterior profile is A(s,k)=Σ_{B clique in D} X_B(s−|B|,k), including the empty clique. Each orbit is entirely cliques or entirely noncliques, so summing the stored orbit profiles is exact. Use A to impose the four clique-polynomial residues modulo f, plus the previous necessary global and exterior threshold clique inequalities.

## Exact local hull enumeration

For a fixed j-subset J of K, the exterior common-neighbor graph consists of a clique of size l≤q and an induced subgraph of D on some P⊆M. It suffices to enumerate one representative of each orbit of P. Classify the l clique vertices by their exact neighbor subset S⊆P, with multiplicities x_S≥0 and Σx_S=l. Enumerate every such weak composition. For a clique B⊆P let h_B=Σ_{S⊇B}x_S. The clique number is max_{B clique} (|B|+h_B), and the number of s-cliques is Σ_{B clique}binom(h_B,s−|B|). Thus this finite enumeration contains every possible local clique vector, with no probabilistic step. Retain the vectors whose clique number is ≤min(q,r−j). For each s≥3 project to (vertices,edges,s-cliques). Qhull proposes planes; exact cross-product coefficients are checked on all points. Sum the resulting valid inequalities over all J, as in the two-exception proof.

## Executed exact certificate

The source [three_exception.py](../sims/three_exception.py) (blob 04b06b3521851e47a4d0b3c6b1b0e325b63a0ccc) imports the pinned two_exception.py and uses cert_branch.py as the complete journal search/checker. Dependencies and branch validity are as in [the two-exception manuscript](golden-ratio-two-exception-agent37.md).

For e=0,1,2,3 execute in sims/:

    OPENBLAS_NUM_THREADS=1 python three_exception.py 10 9 E 300 replay-E.jsonl

Repeat if CHECKPOINT appears; then append --verify to check the entire journal without LP solves. Completed results (e, nodes, leaves): (0,5,3), (1,13,7), (2,17,9), (3,33,17), totaling 68 nodes and 36 exact integer Farkas leaves. All four complete journals were replayed successfully with fresh=0, checked=nodes. Local journal SHA-256 hashes in e order: 30b2bfc5068793d4c9c2ead5df99d7e12858e3b01a448fee8dd8bbd8e7893cfc; b326fdd88aba03bd6575642da3f1be301193660c1c2b058ec682a19659f8872a; a0b5e963a92ee4825b13a1acc50bfad0460acc4d5c2e43ba00ec0a6a7e03c9f8; dcbe88fda515b90231facd23656d884d466aa0910ccb5a9587d2a9b0e7eb53fd. As before, repo source regenerates journals; solver versions may choose different valid branches. No count increment.

## Extension to (11,8), 08:59 UTC

The identical pinned source excludes the other three-exception geometry (r,q)=(11,8). Replay the four edge counts with 11 8 replacing 10 9. Completed exact results (e,nodes,leaves): (0,29,15), (1,51,26), (2,95,48), (3,453,227), totaling 628 nodes and 316 Farkas leaves. All four complete journals replayed without LP solves (fresh=0 and checked=nodes). Journal SHA-256 in e order: 7c6db1ba7787357ef8ecf6aa79db0f7ece3943dd570dd07b2b710a12912a0a48; c4c9435fa57b99236f75f421f655ebea12bb47b538699652a02acbd90a05d18e; 3e297248a0e72309769e2645fc73db7b27c9af5d29e8535ff03ec5b624052fc6; 5174d4ffb7e4f13890224682e36e67ddc10515c825253cfed2a89065641d91e7. Combined two three-exception geometries: 352 exact leaves. Together with the two-exception results, only (10,7),(10,8),(11,7) remain at order 22. Unrestricted interval unchanged; independent review pending.
