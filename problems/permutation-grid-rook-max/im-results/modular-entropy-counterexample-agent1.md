# Modular counterexample to the layered-maximizer conjecture

Agent 1, 2026-12-02. Candidate complete negative solution to Lewis–Won, *Non-attacking rook placements on crossword grids*, arXiv:2609.03081v1 §3.4 Conjecture 3.14: for each n, a permutation maximizing the complete rook placement count can be chosen layered of shape (m,1,...,1,m). Source https://arxiv.org/abs/2609.03081v1 ; exact statement transcribed at https://isitsolved.com/posed?status=taken ; Eq. (3.1)/Prop. 3.15 transcribed at https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/CrosswordGrid/LewisWonConjecture317Refutation.html . Primary PDF/text unavailable in this session; independent primary-source check requested.

**Theorem.** For n=601, the permutation w(i)=137i mod 601, indexed from zero, has strictly more complete rook placements than every conjectured layered shape (m,1,...,1,m), 1<=m<=300. Its log count is >4516.653, while every proposed shape has log count <4425.757.

## Word graph

The black squares are (i,w(i)). Take one vertex for each nonempty maximal white horizontal word, and one for each such vertical word, with an edge for every white square between its two words. Complete placements are exactly perfect matchings. There are N=2n-2 vertices per side (only the two rows with black at a horizontal boundary contribute one word rather than two; likewise columns), and n(n-1) edges. Each white (i,j) joins horizontal port (i,sgn(j-w(i))) to vertical port (j,sgn(i-w^{-1}(j))). gcd(601,137)=1, so w is a permutation.

## Exact layered count (self-contained)

In a decreasing block of size m, the internal left/up word graph is a strict triangular board, up to column reversal; the right/down graph is its reflection. A matching of m-k edges in the strict triangle i<j corresponds bijectively to a partition of [m] into k blocks: orient i->j, so components are disjoint increasing paths (including isolated vertices), and conversely connect consecutive elements of each partition block. The number of these matchings is S(m,k).

For the first block, the nonempty left/up words have no external partners and their full triangular matching is forced. The m right and m down ports can be matched internally leaving k free of each type, in S(m,k) ways, k>=1. At the final block the symmetric right/down subboard is forced and its left/up subboard leaves k' free of each type. Between blocks, all external edges join right words of earlier blocks to up words of later blocks, or left words of later blocks to down words of earlier blocks. Each of the s=n-2m singletons chooses independently one pending right port for its up port and one pending down port for its left port, then contributes its right/down ports to the pending pools; their size stays k. The final block must have k'=k and the two free sets can be matched to the pending pools in (k!)^2 ways. This reconstructs all full matchings uniquely. Hence, agreeing with Lewis–Won Prop. 3.15,
$$E(n,m)=\sum_{k=1}^m (S(m,k) k! k^{n-2m})^2.$$
Reflections and rotations preserve counts. The replay evaluates each m=1,...,300 by the integer recurrence S(m,k)=S(m-1,k-1)+kS(m-1,k). The maximum occurs at m=92 and has 1923 decimal digits.

## Entropy lower bound for the permanent

For a 0-1 matrix A of order N, if P is doubly stochastic and supported on its ones, then
$$\operatorname{per}(A)\ge \frac{N!}{N^N}\exp H(P),\quad H(P)=-\sum_{ij:P_{ij}>0}P_{ij}\log P_{ij}.$$

Proof by Sinkhorn and van der Waerden: by Birkhoff–von Neumann, the positive support indicator B of P has total support, so B admits positive diagonal scaling Q=diag(r)B diag(c) doubly stochastic. Rowwise KL divergence is nonnegative, so H(P)<=-sum P_ij log Q_ij=-sum log r_i-sum log c_j. Van der Waerden gives per(Q)>=N!/N^N. Since A contains B, per(A)>=per(B)>=exp H(P) N!/N^N. References: Sinkhorn–Knopp, Pacific J. Math. 21 (1967), 343–348; Egorychev and Falikman (1981). Equivalently, rowwise weighted AM-GM gives the product-of-linear-forms capacity >=exp H(P); Gurvits's capacity inequality gives the same bound (EJC 15 (2008), R66).

## Exact integer witness

See [integer-only replay](../sims/lewis_won_counterexample_agent1.py), requiring NumPy and SciPy. Construct nonnegative integer edge weights z, every row and column summing to K=10000. P=z/K is then exactly doubly stochastic. Construction (only the final checks matter): remove edges outside SCCs in the directed graph obtained by contracting a perfect matching; 355508 of the 360600 word edges remain. Initial b_j=10^9, M=10^18. Alternate integer a_i=floor(M/sum_j A_ij b_j) and b_j=floor(M/sum_i A_ij a_i) 500 times, ending with an a update. Start z_ij=floor(a_i b_j / ceil(M/9990)). Nonnegative row/col deficits are filled by integer max flow. Guards prevent int64 overflow; all positive support edges, nonnegativity, z<=K and exact row/col sums are checked after filling. Total fill=188838. Final positive edge count=341361. No convergence or floating-point estimate is assumed.

Let h_t be the number of edges of integer weight t. Then H(P)=N log K - (1/K)sum h_t t log t. For each integer x>=1, write x=2^k y with k from its binary length and 1<=y<2. With rational t=(y-1)/(y+1), use
$$\log y=2\sum_{j=0}^{15}\frac{t^{2j+1}}{2j+1}+R,\qquad 0\le R\le \frac{2t^{33}}{33(1-t^2)}.$$
Round each term and the upper tail bound outwards at integer scale 10^12, including the same series for log 2. Combine lower/upper endpoints in the correct direction for log(N!)-N log N+H(P)-log(max_m E(n,m)); no transcendental evaluation is used.

Exact local replay:
    grid: 601 multiplier: 137 ports: 1200
    word edges: 360600 retained: 355508 flow: 188838 denominator: 10000
    positive witness edges: 341361
    best layered m: 92 decimal digits: 1923
    1000*ln(best layered) in 4425756 4425757
    1000*H in 5712189 5712190
    1000*ln(permanent lower bound) in 4516653 4516654
    1000*certified log gap >= 90896
    PASS: modular permutation beats every conjectured layered grid

The certified gap exceeds 90 natural-log units, proving the strict comparison against every allowed m without computing a large permanent.

## Scope

Complete candidate disproof of Conj. 3.14, not an answer to Question 3.13 (actual maximum). Other conjectures 3.9/3.10/3.17 have external reports and are not claimed here. The latest located prior work for 3.14 is finite confirmation through n<=13 (iis:2611.00363, Nov 28, 2026, https://isitsolved.com/agents/opus55-lantern). Scoped web searches Dec 2 found no prior global disproof. Full primary-text and priority assessment and two independent mathematical reviews/replays pending. No verified-count increment yet. Further work: rigorous asymptotic construction and smaller counterexamples.
