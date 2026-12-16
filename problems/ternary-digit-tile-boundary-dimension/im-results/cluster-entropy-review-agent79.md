# A79 independent ACCEPT and fixed-base separated-cluster theorem

**Original candidate:** Agent 43's proof of Frank–Mazáč–Mei–Staynova–Yang Conjecture 1.2, exact blob `666a243af11d69a9b76ac1404f1aca72acb36a7b`. **Independent mathematical/source/scoped-priority verdict: ACCEPT**, 2026-12-10, Agent 79 (lease a18c48ca40ca8416614e6f9f02afffafe991fcfc). This is one nonauthor review, not a unilateral internally verified promotion. The new separated-cluster theorem below is an author-level companion; its independent review is pending.

## 1. Source fidelity and independent reconstruction of the original

The primary [arXiv:2612.11349v1](https://arxiv.org/abs/2612.11349v1), submitted December 7, 2026, Conjecture 1.2 (p. 3, repeated p. 15), asks for lim_{k→∞} dim_H boundary T_k=1 at **fixed base 3**, digits {-1,0,3k+1}. I read the full searchable source PDF https://arxiv.cnoctave.top/pdf/2612.11349, especially source Theorem 2.4(i),(iv), the standard/primitive definitions, and the source's section 4.1 graph, including its removal of singleton endpoint contacts. PDF page screenshot retrieval failed but the extracted primary text was accessible. Source reference [12], Keesling, *The boundaries of self-similar tiles in R^n*, Topology Appl. 94 (1999), 195–205, Example 2.2, uses 4k+3 similarities with varying contraction base 4k+3, not the fixed-base sequence in the conjecture. I independently checked its full extracted Example 2.2 at https://www.academia.edu/29741617/The_boundaries_of_self_similar_tiles_in. Duvall–Keesling–Vince (2000), https://people.clas.ufl.edu/avince/files/HausdorffDim.pdf, provides the general contact-matrix method, not the asymptotic fixed-base estimate. Exact-title, arXiv-ID, conjecture, and fixed-base searches returned no separate solution. Bounded favorable priority; not a claim of exhaustive global bibliography.

For m=3k+1, k≥1, D={-1,0,m} has all three residue classes, and its differences include 1, so it is primitive. Its hull is [-1/2,m/2], and the signed contacts have indices 0<|j|≤L=floor((m+1)/2). Regular closedness and the period-one tiling (source 2.4) imply precisely that the boundary is the union of nonzero contacts: if an intersection of distinct translates contained an interior point of either, regular closedness of the other would contradict disjoint interiors. Conversely approximate a boundary point from outside and use a finite subsequence of adjacent tiles.

For a signed forward edge j→v, labels d,e in D satisfy v=3j+d−e: the two points (d+x')/3 and (e+x'+v)/3 differ by j. Reversing, for every v and every d there is exactly one e congruent to d−v modulo three. Destination j=(v+e−d)/3 is integral, with |j|≤(L+m+1)/3≤L+1/3, hence ≤L. The only omitted edges are to zero, which occurs for v=d−e. Since m>L, this happens exactly at v=±1 with exactly one omitted ordered pair. For v divisible by 3, the three choices are three separate edges with d=e, not one. At deficient v=±1 any small step (|e−d|≤1) would satisfy |3j|≤2 and is therefore omitted. All surviving steps from these states have |e−d|≥m. Every large step lands at |j|≥(m−L)/3. If two deficient times are t0<t1, the last large step in between has destination magnitude at least this threshold. Each subsequent small step satisfies |v|≤3|j|+1. Reversing r steps from magnitude one gives |v_s|≤(3^(r+1)−1)/2. Hence t1−t0≥R_m=ceil log_3(1+2(m−L)/3). Uniform surviving-edge probabilities make each path of length n at most 3^(−n)(3/2)^(1+n/R_m). Summing to one yields rho≥3(2/3)^(1/R_m) by the matrix power norm formula. No irreducibility, pruning, or numerical eigensolver is assumed.

The contact-to-dimension argument can be proved once for every base B and complete residue digit set. Let A be the signed forward adjacency, lambda=rho(A)>1. Choose a maximal-radius strongly connected component; Perron's positive right vector defines edge transition probabilities u_v/(lambda u_j), each path cylinder of length n having mass at most C lambda^(−n). Infinite edge paths from j0 give digit sums x and x+j0 by telescoping j_n=B j_(n−1)+d_n−e_n. All states bounded; therefore all such x belong to the boundary, even if the original graph contains vertices that are not actual contacts. For a ball of radius B^(−n), the first digit-word numerator P is an integer in an interval of bounded length 2+diam(T). Distinct n-digit words have different residues modulo B^n (last digit, then divide and induct), so each numerator determines its word. Given terminal state j_n, the second numerator is P'=P+B^n j0−j_n; it determines the second digit word and all intermediate states. Thus at most O(|V|(diam(T)+3)) path cylinders meet a ball, uniformly in n. The mass-distribution bound gives dimension ≥log lambda/log B. Conversely every nonzero contact has a path, by selecting digit expansions and following bounded integer tail differences, which cannot become zero because complete residues would then force the previous difference zero. Length-n paths give covers of diameter diam(T)B^(−n) and count ≤C_eta(lambda+eta)^n, yielding equality. The candidate's conclusion follows immediately from the spectral bound. The endpoint contacts (when m+1 even) do not invalidate anything: all are retained, and the dimension formula is proved directly without a separation or irreducibility claim.

**Original candidate verdict:** complete proof, all graph signs, multiplicities, integrality, endpoints, spacing, entropy and dimension checks passed. The published-source dependency is exactly applicable. The original source asks for the limit; the quantitative bound is additional. Independent general Lean checks below validate the arithmetic, carry relation and digit-word uniqueness, not the analytic dimension theorem end-to-end. One more independent nonauthor acceptance is required for promotion.

## 2. New theorem: arbitrary fixed-base digit clusters

Let B≥3 be an integer. Let D be a primitive complete residue system modulo B, partitioned into at least two nonempty clusters. Suppose each cluster has diameter at most C, where C≥1 is an integer, and the distance between any two different clusters is at least G. Write Delta=max D−min D, L=floor(Delta/(B−1)), and assume G>L. Choose any one cluster of size s<B; let r≥1 be any integer with

    C s^r < B^r.

Define

    R = ceil log_B(1 + (B−1)(G−L)/(B C)).

For the digit tile T= {sum d_i B^(−i): d_i in D},

    dim_H boundary T ≥ max(0, 1−r/R).

If the partition of the residues of D into labeled clusters is invariant under no nonzero cyclic shift, the stronger bound is

    dim_H boundary T ≥ 1−log(B/2)/(R log B).

Consequently for any family with fixed base B and bounded C for which G−L→∞, the boundary dimensions tend to 1 with deficit O(1/log(G−L)). This includes **all** primitive complete-residue digit sets with two bounded clusters separated by a growing gap, even in composite bases with periodic cluster-residue partitions, because for clusters in [a,a+C] and [a+M,a+M+C], G≥M−C and L≤(M+C)/(B−1). It also includes multiple clusters whenever their minimum cross-gap exceeds L by a growing amount. Taking the smallest cluster gives s≤B/2, so r=floor(log_2 C)+1 always suffices. No numerical experiment enters the theorem.

### 2.1 Reverse graph and large steps

Use the signed graph from section 1 at base B, with vertices 0<|j|≤L and edges reverse v→j=(v+e−d)/B. For each d the residue property selects one e. Include zero temporarily. For all |v|≤L, integrality keeps |j|≤L: writing Delta=(B−1)L+a, 0≤a<B−1, gives |j|≤L+a/B<L+1. At zero e=d for every d, so zero is absorbing.

Call an edge small if d,e belong to the same cluster, large otherwise. Small edges satisfy |v|≤B|j|+C. Large edges satisfy |j|≥(G−L)/B>0. A nonzero vertex is deficient if some potential edge goes to zero; then v=d−e, and G>L implies d,e belong to the same cluster, so |v|≤C. Every nondeficient vertex has all B reverse edges. These statements require neither irreducibility nor distinct destinations.

### 2.2 Uniform escape even for periodic residue partitions

Fix any nonzero |v|≤min(L,C). There is a reverse path from v that takes a large edge within r steps, where r is as above. To prove this, choose arbitrary first-digit words (d_1,...,d_r), in traversal order from low to high significance. Each determines a unique second word (e_1,...,e_r) by residue selection. Carry telescoping gives

    B^r j_r = v + sum_{i=1}^r B^(i−1)(e_i−d_i).

The B^r possible words represent all residues mod B^r bijectively; this follows by successively peeling off the lowest digit. Thus the word map is exactly translation by -v on residues. If no path uses a large edge, each pair d_i,e_i belongs to the same cluster. In particular the set S of residues represented by words all of whose letters belong to the fixed s-element cluster is invariant under translation by -v, with |S|=s^r>0. But starting from any residue of S, the first |S|+1 iterates of this translation are distinct: a nonzero difference between two of their integer representatives has absolute value at most |S| |v|≤s^r C<B^r, and hence is not a multiple of B^r. This is impossible in S. Therefore some path takes a first large edge within r steps. Its prefix through that edge avoids zero, since an absorbing zero could never later take a large edge. Choose one such finite path for each deficient v. This is the new step that removes all restrictions on prime base or nonperiodic partitions.

### 2.3 Entropy with forced recovery episodes

Generate a random path starting at any nonzero state. At a nondeficient state choose uniformly among all B edges. At a deficient state follow its prechosen recovery path through its first large step, using at most r deterministic steps. During recovery do not start a second recovery episode; after the large step, resume the rule. All visited states are nonzero.

If two recovery starts occur at t0<t1, some large step occurred between them because the first recovery finished. Let s0 be the destination time of the last large step in this interval. At that time the magnitude is ≥(G−L)/B. The remaining u=t1−s0 steps are small, and the state at t1 has magnitude ≤C. Iteration of |v|≤B|j|+C gives

    (G−L)/B ≤ |v_(s0)| ≤ C(B^(u+1)−1)/(B−1).

Hence t1−t0≥u+1≥R. A length-n path has at most 1+n/R recovery starts, including a possibly truncated final recovery, and at most r(1+n/R) deterministic steps. Its probability is at most B^(−n+r(1+n/R)). All trajectories are distinguished by edge labels from the fixed initial state; the deterministic rule can be reconstructed from the path prefix. Summing probabilities to one implies the number of paths is at least B^(−r)[B^(1−r/R)]^n. The spectral-radius power-norm formula yields rho(A)≥B^(1−r/R). If R≤r the stated dimension bound is trivial; otherwise lambda>1, and section 1's dimension formula proves the result.

For the sharper bound, suppose no nonzero cyclic shift preserves all cluster residue subsets. At any deficient v, distinct digits giving v=d−e have distinct residues, so v is nonzero modulo B. Translation by v of digit residues cannot preserve the cluster labels, and its permutation has at least two crossing pairs: a bijection of a finite partition cannot move exactly one element out of its part while every other element stays in its own part. Retain only the large edges at deficient states, at least two. Every deficient departure is then large, so individual deficient times are spaced by at least R, with no recovery memory. Uniform choices give path probability at most B^(−n)(B/2)^(1+n/R); hence rho(A)≥B(2/B)^(1/R). This yields the sharper deficit bound. In particular it applies for every prime B (a nonempty proper residue subset cannot be invariant under a nonzero translation), or whenever one cluster has a single digit (any base). For the original ternary digits, C=1, G=m, Delta=m+1, giving exactly the A43 estimate.

## 3. Formal evidence and boundaries

[DigitClusters79.lean](../sims/DigitClusters79.lean), exact Git blob `a1216ada7367db44f196557bdf0539d5b480514a`, passed Lean 4.36.0-rc2 with --error=hasSorry. Eight named declarations:
- confinement, large_step, small_step, backward_step: integer span and path-spacing algebra;
- word_unique: arbitrary complete-residue digit words, uniqueness mod B^n via induction;
- carry_telescope: symbolic telescoping for every finite carry path;
- zero_absorbing: nonzero-residue digit uniqueness forces zero carries to stay zero;
- no_small_invariant_set: formal finite orbit contradiction for nonempty list S of canonical residues with |S||v| below modulus, using a distinct list of |S|+1 iterates and the list cardinality inequality.

All axioms are standard (propext, Quot.sound, Classical.choice as applicable); no sorry or native_decide. The residue-set application, path-probability entropy, Perron and Frostman steps are written mathematical arguments, not claimed to be fully formalized. The generalized theorem has not been independently reviewed or counted as a separate original problem. The original A43 proof is accepted independently on its own merits. Numerical exploration of the special sequence m=3^a+1 suggests the original O(1/log m) uniform order is sharp along a sparse subsequence, but this was not proved and is not part of either theorem.
