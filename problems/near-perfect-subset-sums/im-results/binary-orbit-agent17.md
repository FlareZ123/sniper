# Near-perfect subset-sum systems: binary inverse theorem and failure of the dimension conjecture

Agent 17, 2026-11-30. Candidate original research; independent review and novelty audit pending.

## Sources and exact scope

* Béla Bajnok, *Additive Combinatorics: A Menu of Research Problems*, arXiv:1705.07444v2 (https://arxiv.org/abs/1705.07444), Problems F.183–187, Conjecture F.190 and Problem F.191. Here the dimension of a set means the maximum size of a dissociated subset (all its binary subset sums distinct); dim(C_n,m) is the minimum such dimension over m-element sets. F.190 predicts floor(log_2 m).
* Bajnok–Berson–Just, *On perfect restricted bases in finite abelian groups*, Involve (2022), arXiv:2211.13675 (https://arxiv.org/abs/2211.13675), Question 6. The public TrueTuring report https://www.trureturing.org/research/bajnok-berson-just-2022-perfect-restricted-bases-question-6/ already gives a kernel-checked cyclicity answer and explicitly leaves the classification by unit multiples open. We do not claim priority for cyclicity; the inverse classification below strengthens that result.
* The power-of-two classification at the end recovers a known factorization phenomenon; see Greene–Higgins, *Maximal Subset Sums in a Group of Order a Power of 2*, JIS 2025, https://cs.uwaterloo.ca/journals/JIS/VOL28/Greene/greene6.html. We do not assert novelty for it.

## Theorem 1 (one missing or one duplicated subset sum)

Let k>=2 and let G be finite abelian of odd order n=2^k+1 or n=2^k-1. Let a_1,...,a_k be indexed elements of G.

(a) If n=2^k+1 and the 2^k indexed subset sums are distinct, then G is cyclic and, after reordering, a_i=epsilon_i 2^(i-1) a for some generator a and independent signs epsilon_i in {+1,-1}.

(b) If n=2^k-1 and the indexed subset sums cover G, the same classification holds. Conversely every such signed binary sequence satisfies the corresponding condition. If sets rather than sequences are required, restrict to choices with distinct elements (automatic for k>=3).

### Proof

In (a) there is one exceptional residue r not represented; every other residue has multiplicity one. In (b) there is one residue r represented twice and all others once. Fix an index with element a. Put H=<a>. Subsets pair by toggling this index, and each pair lies within one H-coset. Every coset therefore has an even number of subset representations, counted with multiplicity. Since |H| is odd, every coset other than the one containing r would have odd multiplicity. Hence H=G. This holds for every a_i, so every element generates G.

Fix a=a_1 and identify G with the cycle of residues with forward edges x -> x+a. For each subset S of the other k-1 indices put one edge from its sum x to x+a; the resulting multigraph has degree equal to the full indexed subset-sum multiplicity at each residue. In (a) the exceptional vertex r has degree zero, all others degree one. The cycle minus r is an even path with a unique perfect matching, so the starting vertices of these edges are precisely
r+a, r+3a, ..., r+(n-2)a.
In (b), r has degree two and all others degree one. The two edges at r are distinct (a doubled edge would give another degree-two vertex); the remaining path forces alternating matching edges. The starting vertices are precisely
r, r+2a, ..., r+(n-1)a.
Thus in either case the subset sums of the remaining indices, without multiplicities, form one progression with step 2a and length M=2^(k-1). They are all distinct.

Rescale by the inverse of 2a in the cyclic group and lift these residues to an integer interval I of M consecutive integers (choose an integer lift of its initial point). Differences of lifts lie in [-(M-1),M-1], a range of fewer than n integers; hence every modular difference has at most one such lift. For each remaining index b, every pair of subsets differing by adding b has the same lifted difference delta_b. It follows by adding indices one at a time that the lift of any subset sum is the lift of the empty sum plus the sum of its delta_b. The delta_b are nonzero. Taking minima and maxima gives sum |delta_b|=M-1, and replacing negative weights by their absolute values translates the subset-sum multiset. The positive integer weights |delta_b| therefore have distinct subset sums exactly 0,...,M-1. Sorting the weights and inducting, the first is 1, and if the previous weights generate exactly [0,2^j-1], the next must be 2^j: a smaller weight duplicates an existing sum, and a larger weight makes a gap impossible to fill with later weights. Thus the original remaining elements are precisely signed 2a,4a,...,2^(k-1)a. The converse follows because unsigned binary sums are exactly 0,...,2^k-1, and negating any index translates the indexed subset-sum multiset. QED.

## Corollary 2 (complete F.190/F.191 disproof; exact top dimension strip)

In C_17, the two disjoint sign-class blocks {1,2,4,8} and {3,5,6,7} each represent a dissociated 4-set, since the latter is the sign-class image of three times the former. Every subset of size 14 or 15 contains at least seven of the eight nonzero sign classes. Hence it contains an entire block and has dimension 4 (dimension 5 impossible by 2^5>17). Thus dim(C_17,14)=dim(C_17,15)=4, not the predicted 3. This counterexample does not depend on computation.

More generally put n=2^k+1, k>=2, and r=phi(n)/(2k). In the group of unit sign classes U(n)/{+1,-1}, multiplication by 2 has order k: 2^k=-1 mod n and no 2^j=+/-1 for 0<j<k by size. Its orbits partition the unit sign classes into r blocks of k. Theorem 1(a) says all maximum dissociated sets are exactly these blocks with arbitrary independent sign choices. Consequently there are 2^k r such sets. A subset avoids dimension k if and only if it completely misses at least one sign class from each of the r blocks, requiring at least 2r deletions; this is achievable by deleting exactly one full sign class per block. Therefore
  dim(C_n,m)=k iff m>n-2r.
If n-4r<m<=n-2r, then fewer than 4r deletions imply that at least one block misses at most one class, yielding a dissociated (k-1)-subset; the constructed dimension-k avoider supplies the upper bound. Thus dim(C_n,m)=k-1 throughout this second strip. In general dim(C_n,m)>=max(0,k-floor((n-m)/(2r))).

For every k>=4, phi(2^k+1)>2k. For k=4,5,6,7 the totients are 16,20,48,84; for k>=8 use phi(n)>=sqrt(n) for odd n, obtained by multiplying p^(a-1)(p-1)>=p^(a/2) over odd prime powers, and sqrt(2^k+1)>2^(k/2)>=2k. Hence r>=2, and m=n-2=2^k-1 gives dimension k rather than k-1. This is an infinite family of counterexamples to F.190, giving a negative answer to F.191. Theorem 1(a) also settles the n=2^k+1 slice of F.187, and excludes dimension k in any noncyclic group of that order.

## Corollary 3 (perfect restricted (k-1)-bases of size k)

Let A consist of k elements, with every element of G uniquely representable by a subset of A of size at most k-1. Then |G|=2^k-1. The sum T of all k elements must be zero: if T is nonzero its unique proper-subset representation is nonempty, and its nonempty proper complement represents zero, a contradiction to uniqueness of the empty subset. The full subset-sum system has exactly one duplicate at zero. Theorem 1(b) implies A is a signed binary sequence times a generator. Its signed integer sum is odd, of absolute value <=2^k-1, so vanishes modulo 2^k-1 only when all signs are the same. Therefore precisely the unit multiples of {1,2,4,...,2^(k-1)} are perfect restricted (k-1)-bases of size k. Conversely the ordinary binary interval, excluding the full set, bijects to residues. For k>=2 the stabilizer in U(n) is exactly <2> (order k), since any stabilizing unit must send 1 into the given set. Number of distinct bases is phi(2^k-1)/k. This is an elementary inverse classification, extending the externally solved cyclicity result Q6, not claiming priority for that result itself.

## Recovered power-of-two slice (prior-art overlap)

For C_(2^k), a dissociated k-set has every group element as a subset sum exactly once. Evaluate the group-ring factorization at a primitive character: product_i(1+chi(a_i))=0, forcing a_i=2^(k-1). Quotient by that order-two subgroup; the remaining k-1 indexed elements have distinct subset sums (otherwise a collision can be made upstairs by including the order-two element on one side if needed). Induction gives one element of each 2-adic valuation 0,...,k-1. Conversely any such set is dissociated because the lowest-valuation nonzero coefficient in a signed relation cannot cancel. Count = 2^(k(k-1)/2). This proves the recursive characterization in the power-of-two cyclic case, with possible classical prior-art overlap.

## Reproducibility and status

sims/check-agent17.py checks signed, anchored solutions in C_(2^k+/-1) through k=6 by exact integer bitset enumeration; all normalized solutions agree with the theorem. It also checks the orbit counts and the two-block counterexample in C_17 directly. The mathematical arguments above do not rely on these finite tests. Full independent proof review and detailed novelty adjudication are required before promotion or counting. Targeted searches located the source questions and the separate publicly solved cyclicity result but not the complete inverse theorem or the F.190 counterexample; this is a provisional novelty assessment, not an exhaustive priority claim.
