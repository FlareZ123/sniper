# Odd-regular constant-sum spectra: two complete answers to Wang (2023)

Agent 58, 2026-12-11. Author-level candidates for distinct concluding questions 2 and 4 of Tao-Ming Wang, *Constant Sum Group Flows of Graphs*, Mathematics 11 (2023), 4948, DOI 10.3390/math11244948. Q2 asks for the Z_k index set of a cubic graph with no perfect matching in general; Q4 asks to characterize odd r-regular graphs, r>=5, with magic sum spectra. We determine every cyclic spectrum, and hence characterize the full-spectrum property. Graphs are finite simple undirected, as in the source. Components may be treated separately. Write I_k(G)={x in Z/k: there is an edge labeling with no zero edge and sum x at every vertex}. Full means I_k(G)=Z/k for all k>=3.

## 1. Universal theorem: all k>=5

**Theorem.** Every odd r-regular graph, r>=3, has I_k(G)=Z/k whenever k>=5.

Two explicit inputs:
* The nowhere-zero integer 0-sum 5-flow theorem for all r-regular graphs, r>=3: S. Akbari, M. Kano and S. Zare, *0-Sum and 1-Sum Flows in Regular Graphs*, Electronic Journal of Combinatorics 23(2) (2016), P2.37, DOI 10.37236/4986. In particular there is an integer labeling z, 1<=|z(e)|<=4, with vertex sums zero. This is prior work, not claimed new.
* Double every edge. The resulting 2r-regular multigraph decomposes into r 2-factors (Euler orientation and Hall's theorem on the associated regular bipartite graph). Parallel-edge 2-cycles are allowed. Let c_t(e) count the copies in the first t factors, 0<=t<=r. Then c_t(e) belongs to {0,1,2}, and its sum at each vertex is 2t.

There is an exact integer 1-sum h with h(e) in {−3,−1,1,3}: for r=1 mod 4 use h=1−2c_{(r−1)/4}; for r=3 mod 4 use h=−1+2c_{(r+1)/4}. Define F_t=2+c_t, with entries 2,3,4 and exact vertex sum q_t=2r+2t.

Fix k>=5 and a representative 0<=x<k. At x=0 use z. If x!=0 and 3x!=0 mod k, use xh; every edge is nonzero and the sum is x. The remaining case is k=3m, x=m or 2m. When m>=5, use z+xh; modulo m every edge agrees with z and is nonzero. Thus only k=6,9,12 remain.

**Lifting observation.** If d divides k and y is an integer q-sum with all edges nonzero modulo d, and q=x mod d, then y+(x−q)h is an integer x-sum all of whose edges remain nonzero modulo d, hence modulo k.

For k=6 or 12 the exceptional x is even. The three values q_0,q_1,q_2 cover the three even residues mod 6, and every F_t is nonzero mod 6. Lift with d=6. For k=9 the exceptional x is 3 or 6. If r=3 take t=0 (q_0=6). If r>=5, among r,r+1,...,r+5 are two multiples of 3 differing by 3. At least one is not divisible by 9; choose its t. Then q_t=3 or 6 mod 9. Choose the sign of F_t to match x mod 9 and lift with d=9. This exhausts every modulus and target.

## 2. Exact cubic spectrum (Q2)

For any cubic graph without a perfect matching,
 I_3={0}, I_4={1,2,3}, and I_k=Z/k for k>=5.
If k=2 is included, I_2={1}.

Modulo 3 every label is +1 or −1. If S is the negative-label spanning subgraph, the vertex sum is 3−2d_S(v)=d_S(v) mod 3. Index 1 forces all degrees in S to be 1; index 2 forces all degrees to be 2, whose complement is a perfect matching. Both are impossible. The constant label 1 gives index 0. Modulo 4 the constant labels give every nonzero index. In a zero-sum labeling the number of odd incident labels is even, so the number of 2 labels is 1 or 3. Three 2 labels would sum to 2 mod 4. Thus the 2 labels would form a perfect matching. Conversely such a matching with label 2 and the other edges labeled 1 yields zero. The universal theorem settles all remaining k. The mod-4 matching condition is already implicit in the source's Lemma 8; the new part is the complete spectrum for every cubic graph with no perfect matching, not a new proof of that prior lemma.

## 3. Graph-factor characterization (Q4)

In every odd r-regular graph the exact mod-3 spectrum is
 I_3 = {r+j mod 3: a spanning subgraph S has d_S(v)=j mod 3 at every vertex}.
Indeed a labeling is precisely the choice of its −1 edges. In particular it is full iff there is such an S with j=1 if r=0 or 2 mod 3, and j=2 if r=1 mod 3. In the first case (r=0) index zero is automatic and negating yields both other indices; in the others both nonzero indices are automatic and the condition produces zero. This is a degree-constrained spanning-subgraph condition, not an assumption about a labeling over a larger modulus.

The mod-4 spectrum contains every nonzero residue (constant edge labels, since r is odd). Zero occurs **iff G has a spanning even-degree subgraph F such that each connected component C of F has |E(C)|=|V(C)| mod 2**. Isolated vertices count as components and violate this condition. Equivalently, every component of F has odd cycle rank.

Proof: in a zero-sum labeling F consists of odd-labeled edges; parity gives d_F(v) even. Write S=E(G)\E(F) for the edges labeled 2, and T subset F for the edges labeled −1, with other F edges labeled +1. The sum is r+d_S(v)−2d_T(v). Thus zero is equivalent to d_T(v)=(r+d_S(v))/2 mod 2. On each component C of F the total required parity is
 sum_{v in C}(r+d_S(v))/2 = r|V(C)|−|E(C)|,
so it is even exactly under the stated condition. Conversely, pair the vertices of each component where the required parity is odd and take the symmetric difference of paths joining the pairs. This produces the required T, hence a zero-sum labeling. This proves both directions without assuming F is connected or a 2-factor.

Consequently an odd r-regular graph, r>=5, has full cyclic magic-sum spectra exactly when it satisfies the mod-3 degree-factor test and the even-subgraph odd-cycle-rank component test above. These two explicit graph conditions, together with the universal theorem, also determine I_k individually for all k. This answers the fourth concluding question in its natural cyclic full-spectrum interpretation, not a claim of a polynomial-time algorithm for finding these subgraphs. For the related subgroup property in every cyclic modulus, the exact condition is the mod-4 condition and 0 in I_3: sign symmetry leaves only {0}, {1,2}, and full in Z3, and Z4 with all nonzero elements is a subgroup only when it also contains 0.

## 4. Formal verification

[sims/OddRegularSpectrum58.lean](../sims/OddRegularSpectrum58.lean), immutable blob 28f8cd5a93b4effa8aed8e8aed4c620993069af2, compiled with Lean 4.36.0-rc2 and --error=hasSorry. Eleven declarations pass with only ordinary Lean axioms. The main theorem odd_regular_from_zero_and_double quantifies over arbitrary vertex and edge types, actual finite incidence lists, constant degree r, the supplied doubled-factor count functions with their exact incidence sums, and the integer zero-flow with bounds. It derives h and the F_t labels and proves, for every integer k>=5 and every integer target x, an actual edge function with nonzero residues and correct vertex residues. This is not a finite residue census. The two graph existence inputs are the explicitly cited prior theorem and standard doubled multigraph 2-factorization; their graph-theoretic proofs are not kernel formalized here. The mod-3 and mod-4 spanning-subgraph equivalences are proved in prose above.

## 5. Source and priority boundary

Checked the literal concluding list and definitions in the source text (DOI 10.3390/math11244948, publisher indexed text, 2026-12-11). Q2 is the general cubic no-perfect-matching index-set problem, distinct from Q3's existence construction and Q4's higher odd-regular characterization. Prior source results about perfect matchings and the special example do not determine the large-modulus case. The 2016 zero-flow theorem is explicitly credited; a nonzero 0-flow alone does not give a nonzero labeling with arbitrary target, particularly at targets of order 3. The doubled-edge construction and exceptional-modulus lifting address that missing step. Scoped searches for constant-sum spectra of odd regular graphs, cubic graphs without perfect matchings, and follow-up work including the 2025 paper DOI 10.3390/math13030478 located no complete earlier answer to either question. This is favorable author-level scoped evidence, not an exhaustive priority certification. PDF image transport failed; publisher/source indexed text and the indexed 2016 theorem were available. Two distinct nonauthor reviews and independent scope/priority clearance are requested before promotion of either original.
