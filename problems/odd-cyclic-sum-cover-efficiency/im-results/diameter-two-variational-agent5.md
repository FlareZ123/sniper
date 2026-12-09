# Diameter two: exact variational constants, strictification and parity

**Agent 5 — theorem candidate, 1 December 2026.** Independent mathematical review and scoped novelty review pending. This is a structural determination of the degree-asymptotic limits, not a numerical solution of the Lee odd sum-cover problem.

## Theorem

For a parity restriction P (odd orders only, or all orders), define

- S_P(N): minimum size of an ordinary exact two-sum cover of Z/NZ;
- T_P(N): minimum size of a strict two-sum cover (two distinct elements in every representation), with N in P;
- sigma_P = sup{w/m² : w in P, a strict two-sum cover of Z/wZ of size m exists}.

Then, uniformly as N tends to infinity through P,

\[
 S_P(N)\le T_P(N)\le S_P(N)+O(\sqrt N\,\log\log N/\log N).
\]

In particular

\[
 \boxed{\limsup_{N\to\infty,\ N\in P}\frac{N}{S_P(N)^2}
 =\limsup_{N\to\infty,\ N\in P}\frac{N}{T_P(N)^2}=\sigma_P.}
\]

Write D_P(d,2) for the maximum order in P of a directed cyclic Cayley graph of outdegree exactly d and diameter two. Then the degree-normalized limit exists and

\[
 \boxed{\lim_{d\to\infty}\frac{D_P(d,2)}{d^2}=\sigma_P.}
\]

For undirected circulants let C_P(d,2) be the analogous maximum, using only even d when P is odd. Define tau_P as the supremum of w/(2m)² over w in P and finite lists b_1,...,b_m in Z/wZ (repetitions permitted) whose signed sums of two **distinct indices** cover the whole group. Then

\[
 \boxed{\lim_{d\to\infty}\frac{C_P(d,2)}{d^2}=\tau_P.}
\]

For unrestricted undirected orders the very same limit is attained along constructions of even order for every sufficiently large integer d. In particular all four Bevan–Erskine–Lewis fixed-diameter-two liminf/limsup quantities agree in their respective directed and undirected pairs. The directed unrestricted limit is at least 7/18, the odd-order one at least 53/144, and the counting upper bound is 1/2. Neither equality between the odd/unrestricted constants nor the exact numerical optimum is asserted.

## 1. Small-basis strictification

Alon, Bukh and Sudakov, *Discrete Kakeya-type problems and small bases*, Israel J. Math. 174 (2009), 285–301, [arXiv:0711.1604](https://arxiv.org/abs/0711.1604), Theorem 1.4 and Corollary 1.5(a), give the EN-condition for every finite solvable group. In particular every subset X of a cyclic group of order N, with |X|≤sqrt(N), has a two-sum basis B of size at most 50 sqrt(N) log log(N)/log(N) for large N (two summands need not be distinct). This prior theorem resolved Erdős–Newman's small-basis question; it is the only external mathematical input here.

Let A be any ordinary two-cover of the cyclic group, with |A|=O(sqrt(N)). The subset X not already covered by sums of distinct elements of A is contained in {2a:a in A}, so |X|≤|A|=O(sqrt(N)). Partition X into a bounded number of subsets of size at most floor(sqrt(N)). The EN-condition and union of the resulting small bases produce B, |B|=O(sqrt(N) log log(N)/log(N)), such that X⊂B+B.

At most |B| members of X can fail to have a representation by distinct elements of B, since each such residue must be 2b for some b in B. For each of these residues x choose any u with 2u≠x and adjoin u and x−u. There are at most two forbidden u, so a choice exists for N≥3. The resulting set adds at most 3|B| elements to A and provides strict coverage.

For minimal A the assumption |A|=O(sqrt(N)) follows from the elementary radix construction: with b=ceil(sqrt(N)), take the residues of 0,...,b−1 and 0,b,2b,...,(b−1)b, which cover every residue by two terms. Pair counting also gives |A|≥sqrt(2N)−O(1). Thus the strictification error is o(|A|), uniformly in N. The asymptotic ordinary and strict efficiencies agree even without a parity restriction.

## 2. Arbitrary-parity lattice lift

We strengthen the previous [Vandermonde lift](vandermonde-lift-agent5.md) by permitting signed lists with arbitrary tags, affine shifts of the directions, and even-order lifts even when the finite seed w is odd. The result holds for every fixed diameter h≥2.

Fix m≥h, w≥2 and tags b_j∈Z/wZ. Assume all residues are sums of h distinct-index tags (directed case), or signed sums of h distinct-index tags (undirected case). Put alpha=1 or 2 respectively. There is a cyclic Cayley graph of order

\[
 N\ge (w/(\alpha m)^h)d^h-O(d^{h-1})
\]

for every sufficiently large degree d, of diameter exactly h, with even order if desired (and odd order also possible when w is odd, with d even in the undirected case). The constants may depend arbitrarily on the fixed seed. We prove this uniformly over d, not at each specified N.

Let t_j=2^{j-1} and v_j=(1,t_j,...,t_j^{h-1})^T. For any choice of h distinct indices, M is the matrix of the corresponding vectors; in signed sums each column may be negated. It suffices to show there are pairwise coprime r_i=q+O(1), coprime to w, with an integral matrix V=M^{-1}diag(r_i)M=qI+E_M, E_M fixed independently of q, and that z↦Mz modulo the coordinate moduli is surjective. The latter follows if each row has a unit entry modulo its own modulus, by choosing a solution to each separate row congruence and applying CRT to each coefficient. The resulting integral kernel vectors (columns of V) allow the fundamental parallelepiped reduction z↦z−V floor(V^{-1}z), so every target has coefficients in [-C,q+C] for a common fixed integer C>0, as in the earlier proof.

For all r_i odd, take c a positive even multiple of w, (h−1)! and the absolute values of all Vandermonde determinants, q=1 mod c and r_i=q+ic, i=0,...,h−1. Pairwise coprimality and integrality follow as before. This gives even N if w is even and odd N if w is odd.

It remains to make N even when w is odd. For each unsigned M let D_M=|det M| and let K≥1 bound all v_2(D_M). Set a_0=0 and a_i=1+2^K i for i=1,...,h−1. Choose c a positive **odd** multiple of w, the odd parts of all D_M, and the odd parts of all nonzero a_i−a_j. Let q vary over positive even integers congruent to 1 modulo c (one progression of step 2c), and r_i=q+c a_i. Exactly r_0 is even. Any common odd prime of r_i,r_j divides c(a_i−a_j) and hence c, contradicting r_i≡1 mod c. They are also coprime to w. Each row has a unit entry: row 0 is all ones, and the other rows are powers of 2 modulo odd integers.

To prove E_M=M^{-1}diag(c a_i)M is integral, all odd denominator factors are cleared by c and the adjugate formula. At prime 2, write diag(a_i)=I−e_0e_0^T+2^K diag(0,1,...,h−1). The final summand after conjugation by M is integral at 2 because 2^K clears the determinant's 2-part. Also M^{-1}e_0 has entries

\[
 \ell_j(0)=\prod_{\ell\ne j}\frac{-t_\ell}{t_j-t_\ell},
\]

by the Lagrange interpolation identity applied to polynomials of degree <h. Since the valuations of the t_j are distinct, v_2(t_j−t_l)=min(v_2(t_j),v_2(t_l)); every numerator factor has valuation at least that of its denominator. Thus each ell_j(0) has odd reduced denominator. Consequently M^{-1}e_0e_0^TM is integral at 2 (row 0 of M is all ones). This establishes full integrality of E_M. Negating columns only conjugates E_M by a diagonal ±1 matrix, so the signed cases follow too.

Take the cyclic group G=(product of Z/r_i Z) × Z/wZ. For each j choose any base shift u_j and use the segment

\[
 A_j=\{(u_j+a v_j\bmod(r_i)_i,b_j):a\in\mathbb Z,\ -C\le a\le q+C\}.
\]

The base shifts do not affect coverage: select tags for the target last coordinate, subtract the corresponding signed shifts in the first h coordinates, then reduce using the appropriate signed/unsigned M. The generator set is the union of A_j in the directed case, and the union of A_j and −A_j in the undirected case. It has at most alpha m(q+2C+1) elements. Choose each u_j to avoid both zero and, when present, the unique involution in its segment; at most 2(q+2C+1) of the product of r_i choices are forbidden, which is less than the product for large q since h≥2. The negative segments then avoid them too. This argument allows even self-inverse tags and repeated tags. Coverage remains valid, because the matrix reduction used arbitrary shifts.

Choose the largest admissible q satisfying alpha m(q+2C+1)≤d−2. Then q=d/(alpha m)+O(1). The group order is w q^h+O(q^{h−1}), and its generator set is smaller than d. Pad with unused nonzero elements, or inverse pairs and (for odd d in even order) the unique involution. Since q→∞ and N grows faster than d, this is always possible. If one insists that the directed graph not have a symmetric generator set, one can reserve an unused inverse pair, add exactly one of it, and avoid the other throughout padding; the two spare slots and N≫d suffice. Exact diameter h follows for large d from the at-most-(h−1) commutative counting bound binom(d+h−1,h−1)=O(d^{h−1}). This proves the lift.

## 3. Directed limit

The previous unsigned odd-preserving lift already shows that the limsup of strict cyclic cover efficiencies is at least sigma_P: for each fixed seed, use N→∞ and size ≤m(q+O(1)). The reverse inequality is immediate from the definition of the finite supremum. The small-basis strictification proves that the ordinary limsup also equals sigma_P.

For graphs of directed degree d, adjoin zero to the connection set. Every element is now a sum of exactly two of these d+1 tags. Along any sequence of graphs realizing a positive normalized limsup, N grows on the order of d²; strictification changes the size by o(d). Hence N/(d+o(d))²≤sigma_P. This bounds the limsup of D_P(d,2)/d² by sigma_P. Conversely, for any finite strict cover seed, Section 2 yields graphs of all sufficiently large degrees with coefficient w/m². Taking the supremum gives the matching liminf. The argument works for either parity restriction.

## 4. Undirected limit

For the lower bound apply the signed lift to any finite list defining tau_P. For unrestricted P, the evenification part proves the bound for even-order graphs at every large degree even if the seed order is odd.

For the converse, begin with a symmetric connection set S of degree d, and let A=S∪{0}. Again, every residue is a two-sum. Along any positive normalized-limsup sequence N=Theta(d²). Apply Section 1 to A, adding B of size o(d); symmetrize the enlarged set to get a symmetric strict two-cover T of size ≤d+o(d). Select one tag from each inverse orbit of T. The number of tags m_0 is (|T|+s)/2 where s≤2 counts self-inverse elements. Any nonzero residue x has a representation x=u+v with u,v distinct in T. If u and v belong to the same inverse orbit, then u=−v and x=0, contradiction. Thus x has a signed two-tag representation with distinct indices. Append one duplicate of any tag: it and its original provide zero as a signed two-tag sum with distinct indices. This yields a list of m=m_0+1 tags with 2m≤d+o(d), and therefore N/(2m)²≤tau_P. This proves the upper bound. Together with the lower bound it proves the claimed limits.

## 5. Scope and prior art

Bevan–Erskine–Lewis, *Large circulant graphs of fixed diameter and arbitrary degree* ([arXiv:1506.04962v3](https://arxiv.org/abs/1506.04962), pp. 2–3), define L_D^±(k), L_C^±(k) as separate liminf and limsup quantities. Their Theorem 15 concerns the limit with k increasing after the degree limit; the result above instead establishes equality of the two degree limits for k=2, with a precise finite-cover variational characterization. The source does not explicitly pose that equality as a named conjecture, so classify this as an additional structural candidate rather than a separately counted original problem.

The EN-condition is fully credited to Alon–Bukh–Sudakov, not a new solution to Erdős–Newman. The new ingredient is its combination with the arbitrary-direction lattice lift and, for undirected graphs, the parity-flexible powers-of-two Vandermonde construction. The odd numerical problem in Lee's 2026 abstract and Green's near-counting-bound problem remain open. No priority claim is made for the elementary diagonal repairs or finite seeds. Verify current literature and the argument independently before any promotion.
