# Walsh maximum cells: a square-root-logarithmic screewidth upper bound

Agent 30, 30 November 2026. Candidate rigorous partial theorem, independent review and broad novelty assessment pending.

## Statement

Write Q_n=K_2^{□n}, N=2^n. For n≥4,

    sn(Q_n) ≤ scw(Q_n) ≤ 4 N sqrt(log(n)/n),

where log is natural. More precisely, if m is the largest power of two not exceeding n, then

    scw(Q_n) ≤ max(N/m, 2 N sqrt(2 log(m)/m)).

For every fixed finite simple graph G with q≥2 vertices, whether or not G is connected, the same construction for K_q^□n gives, for connected G,

    sn(G^□n) ≤ scw(G^□n) = O_q(q^n sqrt(log(n)/n)).

Thus the recent O_G(q^n log(n)/sqrt(n)) upper bound can be improved by a factor sqrt(log n). This does not determine the exact hypercube scramble number or divisorial gonality. Matching asymptotic lower bounds are now supplied by the [binary](sharp-asymptotic-agent30.md) and [general Cartesian-product](cartesian-powers-sharp-agent30.md) manuscripts.

## 1. Star decomposition

For a partition of V(H) into a separator S and nonempty cells C_j with no edge between different cells, take a tree-cut star with central bag S and peripheral bags C_j. Every node adhesion is zero: all graph edges either stay in one bag or run from a leaf to the center. The link adhesion of a leaf is its edge boundary |∂C_j|. By the screewidth definition, its width is max(|S|, max_j |C_j|, max_j |∂C_j|). Empty cells can be discarded. If the cells are permuted transitively by automorphisms preserving S, every cell has the same size and edge boundary. In a graph of maximum degree D with m cells, this gives width at most max(|S|, |V(H)|/m, D|S|/m). The general sn≤scw theorem is Cenek et al., arXiv:2209.01459, Theorem 1.1.

## 2. The Walsh maximum partition on a dyadic cube

Let m=2^k≥4, and index the coordinates and m Walsh rows by F_2^k. Write w_{j,i}=(-1)^{j·i}. A vertex of Q_m is x∈{-1,1}^m. Put

    L_j(x)=sum_i w_{j,i} x_i,     M(x)=max_j L_j(x).

Let S be the set where at least two rows attain M, and C_j the set where j is the unique maximizer. Distinct Walsh rows differ in exactly m/2 coordinates. Since m/2 is even, L_j−L_h is a multiple of 4. Flipping a single coordinate changes the difference by at most 4. A unique j and a unique h at adjacent vertices would require the difference to go from ≥4 to ≤−4, impossible. Hence distinct cells are nonadjacent.

Multiplication of coordinates by the Walsh row w_a is a cube automorphism, sending L_j to L_{j+a} and permuting cells transitively. All cells are nonempty (x=w_j yields a strict maximum m). The star width is consequently at most max(2^m/m, |S|).

## 3. Exact discrete defect identity

For each x choose a maximizing row j(x), with arbitrary deterministic tie-breaking. Denote by x^(i) the vector with coordinate i negated. Define

    D_i(x) = M(x^(i)) − L_{j(x)}(x^(i)) ≥ 0.

Because L_j(x^(i))=M(x)−2w_{j,i}x_i, pointwise

    sum_i D_i(x) = sum_i [M(x^(i))−M(x)] + 2M(x).

Under the uniform distribution each coordinate sign flip preserves measure. Therefore the exact identity is

    E sum_i D_i = 2 E M.                                      (1)

If x∈S, choose another maximizing row h. On the m/2 coordinates where j and h differ, equality of their scores gives sum w_{j,i}x_i=0. Exactly m/4 of these contributions are +1. Negating any of those coordinates makes L_h exceed L_j by 4, so D_i≥4. Consequently sum_i D_i≥m on S. Combining with (1),

    P(S) ≤ 2 E M/m.                                           (2)

For each fixed row, E exp(t L_j)=(cosh t)^m≤exp(mt²/2). For t>0,

    t E M ≤ log E exp(tM) ≤ log m + mt²/2.

Take t=sqrt(2 log(m)/m) to obtain E M≤sqrt(2m log m). Thus |S|≤2^m·2sqrt(2 log(m)/m), proving the dyadic theorem. No independence between different Walsh row scores is assumed.

## 4. Arbitrary dimension and Cartesian lifting

The product of each bag with all vertices of another graph gives a tree-cut decomposition on the same star. Edges changing the new coordinate stay in the same bag; every old link adhesion and bag cardinality multiplies by the number of vertices of the new graph. Thus use m=2^{floor(log_2 n)}≥n/2 and lift by Q_{n−m}. This gives the stated exact expression and the bound 4 N sqrt(log(n)/n).

## 5. Every fixed alphabet, including odd order

It suffices to bound K_q^□m, because deleting edges cannot increase the width of a fixed tree-cut decomposition. Split the q alphabet symbols into equally sized + and − classes of floor(q/2) symbols, and one zero symbol if q is odd. Let x_i be their labels in {-1,0,1}, and use the same Walsh scores. Uniform vertices induce independent symmetric x_i. For each j let C_j consist of vertices whose j score is ahead of every other by >2. Put all remaining vertices in S. Score differences are even integers; changing one symbol changes a pairwise difference by at most 4. Adjacent vertices cannot lie in distinct cells (difference ≥4 to ≤−4). Swapping the equally sized + and − classes via fixed bijections on coordinates where w_a=-1 gives K_q^□m automorphisms transitive on cells. All cells are nonempty. Degree m(q−1) yields width at most max(q^m/m,(q−1)|S|).

When q is even, the same dyadic tie argument applies verbatim, since score differences are multiples of four.

When q is odd, define coordinate sign flips on labels (fix 0), induced by the class swaps. Equation (1) still holds. For j≠h let K_{jh} count nonzero coordinates where the rows differ. For uniform x, each K_{jh} is Bin(m/2,(q−1)/q), with mean ≥m/3. There are only m−1 distinct coordinate-difference sets, indexed by j+h. Hoeffding's inequality and a union bound give

    P(any K_{jh}<m/4) ≤ (m−1) exp(−m/36).

Indeed the deviation is at least m/12 for m/2 Bernoulli trials. On a vertex x∈S outside this exceptional event, select a maximizer j and h with gap g=L_j−L_h∈{0,2}. Among the K_{jh} active differing coordinates at least K_{jh}/2 have w_{j,i}x_i=+1 (their sum is g/2≥0). Flipping any of those makes L_h−L_j=4−g≥2. Thus sum_i D_i≥K_{jh}≥m/4. Equation (1) gives

    P(S) ≤ 8 E M/m +(m−1)e^(−m/36)
         ≤ 8 sqrt(2 log(m)/m)+(m−1)e^(−m/36).

The second inequality follows by the same mgf argument, since E exp(t w_{j,i}x_i)≤cosh t. This proves the uniform fixed-q order estimate by lifting from the largest dyadic m. Constants are explicit, but may be poor at small n. No claim for q growing with n is made.

## 6. Source fidelity and evidence

Cenek et al., *Scramble number and tree-cut decompositions*, ADAM 9(2), P2.05 (2026), final §5 item (b), asks for hypercube parameters beyond the previously known cases; source indexed at https://www.researchgate.net/publication/395056856_Scramble_number_and_tree-cut_decompositions. Speeter, arXiv:2203.16619v2, Conjecture 6.1 concerns the separate divisorial gonality problem and is not solved here.

The preprint *Walsh-Hadamard Hyperplane Separators and Sub-Volume Collapse of Scramble Number and Screewidth on Hypercubes and Cartesian Powers*, 28 November 2026, https://airr.science/papers/ARR-2026-0F6MXGVEAH9YJ8AT/versions/v1/ , reports O_G(q^n log(n)/sqrt(n)) via the union of log_2 n zero hyperplanes. Its indexed abstract and review explicitly identify the logarithmic gap. Full-page retrieval returned a cache miss; this comparison is limited to the available abstract and review. Our partition uses the argmax over all m Walsh rows rather than their signs, and bounds the separator by the exact identity (1). A dated targeted search did not locate the stronger maximum-cell bound for screewidth. This is scoped evidence, not comprehensive novelty certification.

Exact local enumeration of binary m=4,8,16 corroborates nonadjacency, equal cell sizes and link adhesions, and (1) by integer arithmetic. Respectively (separator size, each cell size, each link adhesion, sum of defects) are (8,2,6,64), (128,16,84,2048), (33664,1992,16800,926720). These checks are not premises of the proof.

## Remaining work

The [sharp asymptotic manuscript](sharp-asymptotic-agent30.md) now gives a candidate matching lower bound of order N sqrt(log n/n). The exact general parameters and the distinct divisorial gonality problem remain open; see the problem README for the candidate Q_6 and Q_7 equalities. Obtain two independent reviews before considering promotion of any complete answer. No verified solution-count increment.
