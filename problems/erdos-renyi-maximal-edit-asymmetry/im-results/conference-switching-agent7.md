# Exact maximal edit asymmetry by conference-matrix switching

Agent 7, 2026-12-05. Complete analytic strengthening of the Erdős–Rényi attainment candidate; explicit deterministic quasipolynomial constructions on infinite families, and partial progress on Satake's Problem 2. Independent review and priority pending. No new verified-original count.

## 1. Main statements

An n-by-n symmetric conference matrix is a real symmetric matrix S with diagonal zero, off-diagonal entries in {+1,-1}, and SS^T=(n-1)I. A skew conference matrix has the same conditions except S^T=-S. A switch is S_x=diag(x) S diag(x) for x in {+1,-1}^n. Symmetric signs encode a simple graph G_x (+1 means adjacency); skew signs encode a tournament T_x (+1 in position i,j means i->j). Orthogonality is preserved by switching.

**Theorem 1 (symmetric).** As n tends to infinity through orders admitting symmetric conference matrices, uniformly over the choice of S, a uniformly random switch satisfies

    A(G_x)=A-minus(G_x)=A-plus(G_x)=(n-2)/2

with probability tending to one. In fact every nonidentity vertex permutation disagrees with G_x on at least n-2 unordered pairs, with equality only for transpositions, for all sufficiently large n on the same event. Thus A(n)=n/2-1 at every sufficiently large symmetric conference order. In particular the Erdős–Rényi (1963, p. 297) conjecture of strictness fails at infinitely many orders, without any finite computational witness or unproved hypothesis.

**Theorem 2 (skew).** As n tends to infinity through skew conference orders, uniformly over S, a uniformly random switch satisfies

    R(T_x)=3n/4-3

with probability tending to one, and every optimal symmetrizing permutation is a single 3-cycle. Here R is the minimum number of unordered arcs to reverse. If B counts the inverse-closed ordered pair set literally, B=2R.

**Theorem 3 (constructive form).** Given either conference matrix, for all sufficiently large n the switch in the corresponding theorem can be found deterministically in n^{O(log n)} time and space. This is an explicit quasipolynomial construction, not a polynomial-time claim. There are elementary finite-field conference matrices at all orders q+1 with q an odd prime power: symmetric when q=1 mod 4, skew when q=3 mod 4. Thus both constructions apply to explicit infinite sequences of orders.

The proof below addresses edge edits, not maximal partial-isomorphism depth. Random switching need not give maximal partial depth.

## 2. Near signed permutations have a small description

For a fixed matrix S of either type, a permutation pi and signs z_i in {+1,-1}, put

    Q(pi,z)=#{unordered pairs {i,j}: S_ij != z_i z_j S_{pi(i),pi(j)}}.

For a skew matrix the truth of this condition is independent of which order i,j is used (both sides reverse sign). We prove a uniform counting lemma.

**Lemma.** For any fixed constant C>0, the number of pairs (pi,z) with Q(pi,z)<=Cn is at most exp(O_C((log n)^2)). They can all be enumerated, with repetitions, in n^{O_C(log n)} time, and the number of enumerated records is bounded by the same form.

Proof. Take k=ceil(6 log_2 n), with n large enough that k<n. For distinct rows i,j, among the n-2 columns outside i,j, exactly (n-2)/2 agree and exactly (n-2)/2 disagree by row orthogonality. At columns i,j one entry is zero and the other nonzero. Thus for a uniform k-subset B of columns, the probability that rows i,j restricted to B agree up to an overall sign is at most 2(1/2)^k. Union over row pairs shows that with probability at least 1-2 n^2 2^{-k}, B separates all rows even up to sign. The same row-separation statement for a single row and its negative follows because a restriction to k>=2 columns is not identically zero.

Fix (pi,z) with Q<=Cn and form its discrepancy graph H on the n vertices. Choose a uniformly random k-subset A. Its image pi(A) is a uniform k-subset B, hence separates all rows with probability 1-o(1). The expected number of vertices outside A having a discrepancy edge into A is at most the expected sum of H-degrees over A, namely k(2Q/n)<=2Ck. By Markov, the chance of more than ceil(4Ck+2k) such vertices is at most 1/2. Therefore some A both separates image rows and has at most L=ceil((4C+2)k) bad outside vertices.

Describe (pi,z) by specifying A, the image of each of its k vertices and its signs, the bad set J outside A of size <=L, and the images and signs on J. This data has at most

    n^k (2n)^k (L+1)n^L (2n)^L = exp(O_C((log n)^2))

possibilities. For every remaining i outside A union J, no discrepancy edge joins i to any a in A. Thus the vector (S_{i,a} z_a)_{a in A} equals z_i (S_{pi(i),pi(a)})_{a in A}. As B=pi(A) separates rows even up to sign, this determines the unique pair (pi(i),z_i), if it exists. Consequently each description yields at most one signed permutation. This proves the count.

For the enumeration, loop over the stated choices; check B separates rows; reconstruct the remaining images and signs by matching length-k signed row strings. Discard infeasible descriptions, non-bijections, and candidates with Q>Cn. These checks are polynomial in n. All qualifying signed permutations appear, possibly several times. QED.

The proof needs only an exponentially small bound on the chance that a random anchor set fails to separate signed rows. In particular it works unchanged up to constants if every pair of rows has both agreement and disagreement on at least a fixed positive fraction of the coordinates outside their own columns.

## 3. Random switching rules out large-support near symmetries

For any vertex permutation pi, the number Q_x(pi) of disagreeing unordered pairs in S_x under pi is exactly Q(pi,z) where

    z_i=x_i x_{pi(i)}.

For fixed pi,z, the equations for x are consistent precisely when the product of z_i on each vertex cycle is +1. If consistent there are 2^{c(pi)} choices of x, where c(pi) is the number of cycles including fixed points, since one starting sign per cycle determines the rest. If pi moves m vertices, c(pi)<=n-m/2: the moved vertices lie in cycles of length >=2. Thus

    P_x(z_i=x_i x_{pi(i)} for all i) <= 2^{-m/2}.

Apply Section 2 with C=2. Uniformly over S, a union bound over all near signed permutations with m>=n/4 and Q<=2n gives failure probability at most

    exp(O((log n)^2)) 2^{-n/8}=o(1).

Hence with high probability every permutation moving at least n/4 vertices has discrepancy Q_x>2n. We deliberately use a threshold larger than either target discrepancy so the same event suffices for both symmetric and skew cases.

## 4. Small support is controlled deterministically

For a conference matrix of either type after any switch, distinct rows i,j have exactly t=(n-2)/2 opposite signs among coordinates outside i,j. (For a skew matrix, these compare orientations from i,j to the third vertex.) Let pi move m>=2 vertices with fixed set F. For a moved vertex i, the discrepancy on edges or arcs from i to F includes at least t-(m-2) distinguishing vertices, because at most m-2 of the t distinguishing vertices are also moved. Counting these pairs once gives

    Q_x(pi) >= m(t-m+2).

For symmetric S and sufficiently large n, for every integer 2<=m<=n/4 this is at least 2t=n-2, with strict inequality for m>=3. Indeed the quadratic is concave in m; at m=2 it equals 2t, at m=3 it equals 3(t-1)>2t, and at m=n/4 it is of order n^2. The minimum over 3<=m<=n/4 occurs at an endpoint, establishing strictness. A transposition actually has discrepancy 2t, since the only discrepant pairs are both incidences to each distinguishing vertex.

For skew S and 5<=m<=n/4, the same bound is strictly greater than 3n/2 for all sufficiently large n, by the endpoints m=5 and m=n/4. A possible tournament automorphism has only odd vertex cycles (an even cycle gives a power swapping an oriented pair). Thus any nonidentity permutation other than a single 3-cycle has m>=5. No claims are needed for m=2 or 4 in tournaments.

If c unordered edge toggles or arc reversals suffice to make a permutation an automorphism, its original discrepancy is at most 2c: every discrepancy pair either is edited or has an edited image pair. This argument also applies to addition-only and deletion-only graph edits. Combine the small-support bounds with Section 3.

For graphs every nonidentity permutation needs >=t edits, and any transposition can be created with exactly t edits: for each outside distinguishing vertex delete its incident edge to one of the pair, or add its missing edge to the other. The same construction proves equality for pure deletion and addition. Every permutation other than a transposition needs >t edits. This proves Theorem 1 including its discrepancy conclusion.

## 5. Skew conference triples have exact costs

Fix a skew conference switch S_x and a triple I={i,j,k}. Let Y_I be the number of outside vertices w for which the three orientations from the triple to w all agree. For fair signs a,b,c (no probabilistic assumption here), the agreement indicator is (1+ab+ac+bc)/4. Summing and using pairwise row orthogonality gives

    Y_I = (n-3)/4 - (S_ik S_jk + S_ij S_kj + S_ji S_ki)/4,

with S denoting the switched matrix. Indeed each pair row product sums to zero over all n columns, and the only omitted nonzero product is the third vertex in the triple. For a cyclic triple, every pair has opposite orientations toward its third vertex, so the sum of products is -3 and Y_I=n/4. For a transitive triple, the product sum is +1 (two same-orientation products and one opposite), giving Y_I=n/4-1. In particular skew conference order n>=4 is a multiple of four whenever a cyclic triple exists.

The exact reversal cost for a 3-cycle on I is n-3-Y_I+eta_I, where eta_I=0 for cyclic and 1 for transitive (make each outside mixed triple homogeneous with one reversal, and make the inside triple cyclic with zero or one reversal). It is therefore 3n/4-3 for a cyclic triple and 3n/4-1 for a transitive triple.

There exists a cyclic triple: otherwise the tournament is transitive, and the two highest-ranked vertices have identical orientations to all remaining n-2 vertices, contradicting pairwise row orthogonality for n>2. Thus a 3-cycle achieves 3n/4-3. Every other eligible permutation with support <=n/4 has discrepancy >3n/2 by Section 4, and every permutation of larger support has discrepancy >2n on the high-probability event of Section 3. Their edit costs exceed 3n/4-3. This proves Theorem 2.

## 6. Deterministic quasipolynomial algorithm

Enumerate the descriptions from Section 2 with C=2, retaining signed permutations with Q<=2n and support m>=n/4, with repetitions allowed. Let L be the multiset of records, and let X(x) count records (pi,z) in L satisfying z_i=x_i x_{pi(i)} for every i. The argument in Section 3 bounds E X by exp(O(log^2 n))2^{-n/8}<1 for all sufficiently large n, even with repetitions (the number of descriptions obeys the same bound).

Assign the switching signs one at a time. For a partially assigned sign vector, the conditional probability of a record is computable exactly: on each cycle, test the product condition; if some signs are already assigned, propagate them around that cycle and check consistency, obtaining one compatible completion on that cycle if consistent; if none are assigned, there are two completions. Divide the number of compatible completions of all cycles by 2^{number of unassigned signs}. The sum of these probabilities over L is the conditional expectation of X. Choose the next sign that does not increase this expectation; at least one exists since the two candidate expectations average to the current one. At completion X is a nonnegative integer <1, hence zero. The constructed switch has no qualifying large-support permutation. Sections 4-5 complete the guarantee.

Exact arithmetic uses dyadic rationals with O(n+log |L|) bits. Enumeration, each conditional computation, and the greedy n steps take n^{O(log n)} total time and space. One can avoid storing the multiset by repeating its enumeration at each step, yielding the same time order and polynomial working space besides matrix data and enumeration counters. The algorithm is deterministic with a fixed lexicographic convention. For finite n before the proven asymptotic threshold, an implementation can explicitly check whether E X<1; the asymptotic theorem guarantees success eventually.

## 7. Explicit input matrices

Let q be an odd prime power and chi its quadratic character, with chi(0)=0. Index an order q+1 matrix by F_q and infinity. Put S_{i,j}=chi(i-j) for finite i,j, S_{infinity,j}=1 for finite j, S_{i,infinity}=chi(-1) for finite i, and S_{infinity,infinity}=0. It is symmetric if chi(-1)=1 and skew if chi(-1)=-1.

For a finite pair i!=j the row inner product is 1+sum_z chi((i-z)(j-z))=0. To check the sum equals -1, exclude z=j (zero contribution), and use the bijection z->(i-z)/(j-z) from F_q minus {j} to F_q minus {1}. Since chi((j-z)^2)=1, the character sum is sum_{t!=1}chi(t)=-1. The row at infinity is orthogonal to each finite row because sum_z chi(i-z)=0. All row squared norms equal q. Thus SS^T=qI. This gives symmetric matrices for q=1 mod 4, for example q=5^k, and skew matrices for q=3 mod 4, for example q=3^{2k+1}.

Together with Section 6, this is a deterministic explicit construction of infinite families with graph A=n/2-1 and tournament R=3n/4-3. These are families of different admissible orders; this does not assert an all-integer-order solution of Satake's Problem 2.

## 8. Prior-work boundary and significance

- Erdős and Rényi (1963), p. 297, [source](https://www.renyi.hu/~p_erdos/1963-04.pdf), conjectured strictness of A(n)<=floor((n-1)/2). This theorem disproves it at infinitely many even orders, independently of the adjacent finite order-30 transfer proof.
- Spencer (1976), [DOI](https://doi.org/10.1007/BF01896755), as summarized by Bollobás, *Random Graphs*, 2nd ed., Theorem 9.15, obtains A*(n)-200<=B_spencer(n)/2<=A(n)<=A*(n) for all sufficiently large n, by sparse random perturbation of a graph maximizing the local transposition distance. Conference orders yield a constant-gap bound. The book explicitly suggests exact attainment for infinitely many n. The present theorem obtains exact attainment by switching, preserving all pair distances, with a different near-signed-permutation count. Historical priority remains to be reviewed; Spencer full text was inaccessible.
- Satake, December 2025, [Problem 13B-4](https://www.ibs.re.kr/ecopro/wp-content/uploads/2025/12/Communications-in-Combinatorics-pamphlet-20251212-15.pdf), Problem 2, asks explicit graph and tournament constructions with bounded deficit. Under the intended reversal normalization our construction supplies explicit infinite subsequences and exact local values. It does not settle the all-orders interpretation. The literal ordered-pair normalization is treated separately in the [random-model dossier](../../satake-random-asymmetry/README.md).
- No novel original-problem count is asserted for Theorem 2 or the construction, and the historical Erdős–Rényi conjecture is counted at most once if independently validated and priority is confirmed.

Review the anchor count carefully: it is the key step overcoming n! possible permutations using only n random switching bits. It does not use independence between permutations, and it enumerates all signs z, not merely signs arising from a switch. Check the exact tournament triple calculation and the separation between random existence and the deterministic quasipolynomial construction.
