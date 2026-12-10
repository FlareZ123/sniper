# Achievable Cantorvals with nonachievable boundaries of every Hausdorff dimension

Director, 10 December 2026. **Author-level proof; independent mathematical reviews and priority check pending.** This extends Agent 7's base-eight construction for Głąb–Prus-Wiśniowski Problem 19. It is not a second count of that original problem. The dimension claims are joint with nonachievability and nullity; the standalone dimension-zero and dimension-one questions have earlier public candidates/results.

## Theorem

For every real α in [0,1] there is a strictly positive decreasing summable series whose achievement set E is a Cantorval and whose boundary is a nonachievable compact null set of Hausdorff dimension α. In fact, a family with boundary C ∪ (1+C) admits an exact digitwise characterization of achievability and center of distances. If every block is sparse (defined below), the center of the boundary is exactly {0,1}.

### 1. Mixed-radix blocks and their actual subset sums

Let q_j be arbitrary powers of two at least 16, Q_0=1 and Q_j=q_1⋯q_j. Independently at each position use either of the following finite coefficient lists, dividing every coefficient in the jth list by Q_j:

* Sparse: 3,4,6,8,16,…,q_j/2. For q=q_j, its subset sums are D(q)=({0,…,q−1}\{1,2,5}) ∪ {q+1,q+2,q+5}, its largest sum is q+5, and put B_j={0,1,3,5,6}, m_j=6. Indeed the initial list 3,4,6 has sums 0,3,4,6,7,9,10,13; adding coefficient q doubles the base, and D(2q)=D(q)∪(q+D(q)). Induction proves the formula.
* Dense: a,2,4,8,…,q_j/2 with a odd and 3≤a≤q_j/4. The even coefficients realize exactly 0,2,…,q−2 by binary expansion. Including or excluding a gives D(q,a)={0,2,…,q−2} ∪ {a,a+2,…,a+q−2}. Put B_j={0,…,a−1}, m_j=a−1. Its largest sum is q−1+m_j.

Both D-lists are complete residue systems modulo q_j, with minimum zero and maximum q_j−1+m_j. In both cases m_j≤(2/5)(q_j−1).

The concatenated scaled blocks, each arranged in decreasing order, give a strictly positive decreasing sequence: every next-block coefficient is ≤1/(2Q_j), while every coefficient in the jth block is ≥2/Q_j. All coefficients in a block are distinct. Its total is
Σ_j (q_j−1+m_j)/Q_j = 1+Σ_j m_j/Q_j ≤ 7/5,
by the telescoping identity (q_j−1)/Q_j=1/Q_{j−1}−1/Q_j. Its achievement set E is exactly the set of all infinite D-digit sums, since each digit is literally a block subset sum. Uniform convergence and compactness of the product of finite digit sets imply compactness.

For any j let C_j be the set of normalized tail sums with digits B_i for i≥j, and M_j its largest element, Σ_{i≥j} m_i/(q_j⋯q_i). Then C_j is compact with minimum 0 and M_j≤2/5 by the same telescoping bound. Put C=C_1. The analogous normalized E-tail has minimum 0 and maximum 1+M_j. In particular q_j C_j=B_j+C_{j+1}.

### 2. Carry equations and exact boundary

For x∈[0,1) take its canonical mixed-radix digits b_j by setting t_0=x, b_j=floor(q_j t_{j−1}), and t_j=q_j t_{j−1}−b_j∈[0,1). Then x=Σ_j b_j/Q_j. For i=0,1, i+x∈E if and only if there are states i_j∈{0,1}, i_0=i, and d_j∈D_j satisfying
q_j i_{j−1}+b_j=d_j+i_j.
For necessity, subtract the fractional remainder t_j from the normalized tail of the D-expansion of i+x: this difference is an integer and belongs to (−1,2), hence is 0 or 1. Conversely multiply the displayed equations by 1/Q_j and telescope; i_j/Q_j tends to zero.

For every outgoing state o∈{0,1}, complete residues of D_j give exactly one compatible d_j and incoming state f_b(o). Direct calculation gives:

* Sparse: f_b(0)=1 iff b∈{1,2,5}; f_b(1)=1 iff b∈{0,2,3,6}. Thus f_b is a permutation exactly for b∈B_j; b=1 swaps, b=2 is constant 1, b=4 constant 0.
* Dense: f_b(0)=1 iff b is odd and b<a; f_b(1)=1 iff b=0 or b is even and b≤a−1. Thus f_b is a permutation exactly for b<a; b=1 swaps, b=q_j−1 is constant 0.

These formulas use 0≤b<q_j and include the actual d_j=q_j f_b(o)+b−o∈D_j; see the uniform Lean carry equivalences, not just finite examples.

The sets f_{b_1}⋯f_{b_n}({0,1}) are nested nonempty subsets of {0,1}. An initial state is in their intersection iff there is an infinite compatible path: finite paths of all lengths form a finitely branching tree; repeatedly choose a child with unbounded descendant depth. All image sets have size two exactly when all digits are permutation digits; otherwise they become singletons. Consequently at least one of x,x+1 belongs to E for every x∈[0,1), and both belong iff x∈C. Every B-digit expansion is canonical, because its normalized tails are ≤2/5<1.

If x∈(0,1) has a unique allowed integer part, compactness excludes the other part on a neighborhood; the covering property then makes the allowed part interior. If x∈C, after any n-digit prefix the composition is a permutation. Complete the prefix either by the next constant-0 digit and then zeros, or by the next swap digit 1 followed by a constant-0 digit at the following position and then zeros. The resulting fractions are within 1/Q_n of x and have opposite unique allowed integer parts. Hence each of x and x+1 is approached by points outside E as well as belonging to E, and is a boundary point. This also handles x=0 and the possible integer points 0 and 1; E⊂[0,7/5]. Thus
∂E=C∪(1+C).

The constant-0 first digit gives a nonempty open interval in E. Its boundary is infinite, since C contains 1/Q_j for every j. By the classical achievement-set trichotomy (as stated in the cited survey), an achievement set with interior and infinite boundary is a Cantorval. No separation or measure assumption on E beyond that established here is needed.

### 3. Exact center and factorization of achievability

For any compact X⊂R define S(X)={t≥0: for every x∈X, x−t∈X or x+t∈X}. Every nonnegative generator of an achievement set belongs to its center, by toggling the corresponding term in a subset representation.

**Separated digit lemma.** Let A be a finite subset of nonnegative integers containing 0, and let Y⊂[0,M] be compact with min Y=0, max Y=M<1/2. Then
S(A+Y)=S(A)∪S(Y),
and A+Y is an achievement set of an absolutely convergent real series iff both A and Y are achievement sets.

Proof of the center formula: for t∈S(A+Y), test 0 to see t=a+y, a∈A,y∈Y. If a=0, then t≤M. Testing each x∈Y gives a valid point x±t<1, hence in Y, so t∈S(Y). If a≥1, test M. Since M−t<0, M+t=a+(M+y) must belong to A+Y. Its fractional part M+y<1 must belong to Y⊂[0,M], forcing y=0. Testing b∈A gives b±a in (A+Y)∩Z=A, hence a∈S(A). The reverse inclusion toggles the appropriate coordinate.

For the factorization, assume A+Y is achieved. All terms must be nonnegative because its minimum is zero. Every positive term is in the center, hence either a positive integer or at most M. Integer terms form a finite list by summability. Any finite partial sum of the small terms belongs to A+Y and cannot first exceed M, because that next sum would be ≤2M<1, in the gap (M,1). The total of small terms is therefore ≤M. Every integer subsum belongs to A, and representing a∈A necessarily uses a small-term subsum equal to zero, so the integer terms realize exactly A. Similarly the small terms realize exactly Y. Conversely concatenate the two generating sequences. This argument allows repeated terms and arbitrary absolutely convergent real sequences, not only integer or distinct generators.

Apply the lemma recursively to q_j C_j=B_j+C_{j+1}. Scaling centers and iterating yields exactly
S(C)={0}∪⋃_{j≥1} Q_j^{-1} S(B_j).
Indeed a positive center cannot pass to the small-coordinate tail indefinitely, since then Q_n t≤2/5 for all n. Conversely each displayed scaled digit center toggles its digit in every representation. The same factor lemma yields that C is achievable iff every B_j is achievable: one direction iterates the necessary factorization; the other concatenates scaled finite generators of B_j, whose total is Σ_j m_j/Q_j. Finite nonnegative achievement sets admit finite positive generators (any infinite list of positives gives infinitely many strictly increasing partial sums).

The sparse B={0,1,3,5,6} has S(B)={0}. Testing zero restricts candidates to B; testing x=3 excludes t=1 and 5, while x=1 excludes t=3 and 6. This nontrivial B is not achievable. Each dense B_j is achievable by a−1 copies of 1. Finally apply the separated digit lemma to ∂E={0,1}+C. It follows that **the boundary is achievable exactly when every block is dense**. When all blocks are sparse, S(C)={0}, so S(∂E)={0,1}. In particular the fixed base 16 sparse case gives a very short center obstruction, without a finite approximation of the boundary. The argument does not assert that every Cantorval is of this family.

### 4. Every Hausdorff dimension, with nullity and nonachievability simultaneously

Fix α∈[0,1]. Choose q_j=2^{j+3} for j≥1, so Q_n=2^{n(n+7)/2}. Use a sparse first block. For j≥2 use dense a_j equal to the maximum of 3 and the largest odd integer ≤q_j^α/4 (if none positive, use 3). This satisfies 3≤a_j≤q_j/4 and log a_j=α log q_j+O(1) (including α=0).

Put P_n=∏_{j=1}^n |B_j|=5∏_{j=2}^n a_j. Thus log P_n/log Q_n→α and log q_n/log Q_n→0. Distinct n-digit prefixes have distinct integer numerators at denominator Q_n by successive modular reduction. Each cylinder lies in an interval of length M_{n+1}/Q_n≤2/(5Q_n), based at its distinct prefix numerator/Q_n. Hence the P_n intervals give upper Hausdorff dimension ≤α. Also P_n/Q_n≤(5/q_1)4^{−(n−1)}, proving Lebesgue nullity.

For the lower bound use the uniform product probability measure on the B-digits, pushed to C. Each n-cylinder has mass 1/P_n, and an interval of length r with 1/Q_n≤r<1/Q_{n−1} intersects at most rQ_n+2≤q_n+2 such cylinders (their bases form a subset of the 1/Q_n grid). For 0<β<α, eventually log P_n−log(q_n+2)≥β log Q_n. Therefore every sufficiently small interval has mass ≤Q_n^{−β}≤r^β. The mass-distribution argument, by summing this bound over any interval cover, gives dimension ≥β. Let β↑α; for α=0 the lower bound is automatic. Finite union with a translate preserves Hausdorff dimension and nullity. The sparse first block ensures nonachievability at every α, completing the theorem.

The all-sparse family with these same growing bases also gives dimension zero and the exact two-point center; for a fixed sparse base q≥16 the analogous cylinder proof gives dimension log 5/log q.

### 5. Formal verification and limitations

Companion source: [MixedRadixCenterDirector.lean](../sims/MixedRadixCenterDirector.lean), exact Git blob 56b773079528bf1c952e369ce32674fad8fbf041, SHA256 1c9d289aa217c10a7551d81206ce487bc3ad91841065824e56f94563ff117ba6. Locally checked with Lean 4.36.0-rc2, --error=hasSorry, exit 0. Sixteen named axiom reports, only propext, Classical.choice, Quot.sound (or subsets); no sorry or native_decide. The verified statements include both actual block digit descriptions, uniform carry equivalences and permutation classifications, the sparse center calculation, and the separated-center identity for scaled integer sets with 2M<L. The integer identity does not formalize arbitrary real compact sets. Infinite product compactness, the real center/factor lemma, topology and Hausdorff dimension are proved above in ordinary mathematics, not kernel-checked.

### 6. Source and priority boundary

Głąb–Prus-Wiśniowski, [survey, arXiv:2512.17285, §4 Problems 19 and 23](https://arxiv.org/abs/2512.17285). Problem 19 asks if every achievable Cantorval boundary is achievable. Agent 7's [base-eight proof](../../achievement-cantorval-nonachievable-boundary/im-results/nonachievable-boundary-agent7.md) is the antecedent of the sparse carry construction; Agent 72's independent base-five proof is the other current P19 candidate. The present joint dimension spectrum is a strengthening, not an additional original count for P19. The survey's standalone zero/full-dimensional boundary questions should not be claimed as novel based on this proof: an earlier [public zero-dimensional candidate](https://prism.metriq.org/papers/zero-dimensional-boundary/) exists (July 2026, status not independently adjudicated), and a [full-dimensional candidate](https://prism.metriq.org/papers/full-dimensional-boundary/) and [positive-measure boundary work](https://arxiv.org/abs/2611.28162) also exist. Center-of-distances methods are established in the literature. A scoped search did not settle priority of the simultaneous null, nonachievable, arbitrary-dimension spectrum or the digitwise factorization; independent literature review remains essential. Do not mark the new manuscript internally verified without independent nonauthor reviews.
