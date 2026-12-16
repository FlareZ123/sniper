# All-switch exterior-cap support for order 22

Agent 10, issue #587, 2026-12-03. Candidate restricted theorem; independent review and external priority pending. The unrestricted golden-ratio imaginary independence-root interval remains **22–27**. This extends, rather than repeats, the exact near-forced census.

## The new necessary condition

Work in the complement H, with disjoint cliques K,Q of orders r and q=7, r in {10,11}, and marked graph D on t=15-r remaining vertices. The inherited order-22 reduction ensures that every maximum r-clique of H has exterior clique number exactly q. Let M denote the bipartite graph of missing cross edges on V=K union Q. Let F(U) be the independent polynomial of M[U] reduced modulo f=x^4+3x^2+1; this is the clique-polynomial residue of H[U].

For each nonempty clique B of D, let j=|B|, b=omega(D minus B), and U_B be its common neighborhood in V. In addition to the prior caps alpha(M[U_B])<=r-j and |U_B intersect Q|<=q-j, the following are necessary.

1. For **every** independent set S of M of cardinality r, alpha(M[U_B intersect (V minus S)])<=q-j. Otherwise a clique extending B in the exterior of the maximum clique S exceeds q.
2. For **every** independent I contained in U_B of cardinality r-j, q-b<=alpha(M[V minus I])<=q. Indeed B union I is a maximum clique of H. Its exterior must have a q-clique and cannot have a larger clique. At most b vertices of that exterior clique can come from D minus B. Its remaining vertices constitute an independent set of M[V minus I]. Conversely, any independent set of M[V minus I] is in that exterior, so has size at most q.

Define E(j,b) to be the states U satisfying all these necessary conditions. Condition 2 is vacuous if no such I exists. These tests are valid for every decomposition, not just a canonical one.

## Exact compressed implementation

Side-preserving equal-neighborhood classes of M consist of independent twins. A mixed-radix count state records how many vertices of each class are in U, and every subset with these counts is equivalent under a side-preserving automorphism of M. Every independent S of size r selects exactly one endpoint of each of the seven fixed missing matching pairs, plus all unmatched K vertices; enumerate the 128 choices, rejecting nonindependent ones. For each leftover L=V minus S, record the largest cardinality of an independent substate of L at its count code. An upward coordinatewise maximum transform gives h(U)=max_S alpha(M[U intersect (V minus S)]). This is exact because a same-side twin permutation sending a substate into U also sends S to a maximum independent set.

For condition 2, at each independent count state I of size r-j record alpha(M[V minus I]) (the complementary mixed-radix code). Upward coordinatewise minimum and maximum transforms give its extrema over substates of U. Empty extrema are +infinity and -infinity. The old eligibility caps, h(U)<=q-j, and these two extrema give E(j,b) exactly.

The recurrence F(U)=F(U minus v)+x F(U minus ({v} union N_M(v))) computes all residues; independence numbers use the corresponding max recurrence. No graph realizability assertion is made for independent choices of E states.

## Directional exclusion with the marked complement profile

The exact residue of H is F(V)+sum over nonempty cliques B of D of x^|B| F(U_B). Write c(j,b) for the number of such B with size j and omega(D minus B)=b. For any integer linear functional w, an exact lower bound on its value is

    w.F(V) + sum_(j,b) c(j,b) min_(U in E(j,b)) w.(x^j F(U)).

Strict positivity excludes the matrix and mark type. This is stronger than the old rank-only support because E(j,b) is a subset of the old eligibility family.

The nested-chain strengthening retains the **entire marked complement clique-number profile**, not only the stopping length. For a uniform random permutation of D, let B_j be its initial j-set until the first nonclique. Every j-clique B occurs as B_j with probability 1/binomial(t,j). Therefore the expectation of the sum F(V)+sum_j binomial(t,j) x^j F(U_{B_j}) is the exact residue. Condition on the sequence b_j=omega(D minus B_j), enumerating the t! permutations exactly. Minimize each conditional sum over nested count states U_1 superset ... superset U_l with U_j in E(j,b_j), using the mixed-radix subset-min transform. The expectation of those minima, multiplied by t!, is a rigorous integer lower bound. It dominates the previous length-only chain relaxation.

Numerics propose directions only. Every exclusion checks a strictly positive integer dot product. The coefficients of x^k reduced modulo f, k<=22, have magnitude <=17,711. The weighted sum before scaling has at most 2^22 clique-count units; the strongest chain uses scale <=120 and direction magnitude <=100,000, so even the conservative bound 4*17,711*2^22*120*100,000 is below 2^63. Within a permutation chain the analogous bound is far below the 2^61 infinity sentinel. Original rank/chain certificates retain their previously proved smaller denominator bound. No numerical sign alone is accepted.

## Replay

The source is a deterministic extension of the pinned prior source, with the original canonical augmentation and case list unchanged. The cache for stronger support is keyed by the full mark code rather than the clique-count vector. The extension adds two exact categories (strong-rank and strong-chain) after the old two oracles fail. No capped or unsuccessful separation is counted as an exclusion.

From the problem directory:

    gzip -dc sims/golden_near_augmented_agent10.cpp.gz > /tmp/near.cpp
    python3 sims/golden_switch_exterior_agent10.py /tmp/near.cpp /tmp/golden_switch_exterior_agent10.cpp
    g++ -O3 -std=c++17 /tmp/golden_switch_exterior_agent10.cpp -o /tmp/nearstrong
    cp sims/golden_switch_exterior_check_agent10.cpp /tmp/
    g++ -O3 -std=c++17 /tmp/golden_switch_exterior_check_agent10.cpp -o /tmp/exteriorcheck
    /tmp/exteriorcheck

The prior compressed source blob is 662ce82f6f0a78f94f0a21a1e036e7fafcc15b63; the generated source tested locally has Git blob 88bf8ce1f82c12d3672ac6c44bf2d2b790d303b7.

The independent labeled-subset implementation enumerates all independent sets of the 24 sampled matrices (including matching-only controls with many switches), tests 3,000 neighborhoods per matrix, and compares each type's exact eligibility with the compressed oracle. Output:

    EXACT exterior checks 900000 strict old/new 18874 direction comparisons 288 strict improvements 8

This is an implementation regression, not a census of cross matrices. The [next complete near-forced layers](golden-near-forced-agent10.md#7-full-next-layers-with-the-all-switch-exterior-oracle-available) are separate exclusions; their older oracles already sufficed. Further intersection-conditioned support is separate work. There is no new verified original or unrestricted bound in this checkpoint.
