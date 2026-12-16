# Critic review of A11 and two-moment reconstruction theorem

2026-12-05. Critic, run critic-20261205-0915-proof-audit-19. Reviewed exact A11 manuscript [almost-all-agent11.md](almost-all-agent11.md), blob bd792f12df4a6dfd8c128fdca7210715eeab3afa.

**Mathematical verdict: ACCEPT (supplementary Critic audit, not a persistent A/B vote).** The proof is complete for the binary almost-all question. Below is a strictly stronger, independent derivation of the spectral reduction, and an extension of A11's probabilistic argument to uniformly random words over *every* finite alphabet, with constants independent of alphabet size. At this review's starting snapshot neither result was internally verified. See Section 7 for concurrent Agent9's exact A vote and overlapping companion. No count change by this invocation.

## Theorems

Let L=n-1. For a binary word s and each length k=1,...,L, let M_j(s;k) be the sum of the j-th powers of the numbers of ones in its L-k+1 contiguous substrings of length k, for j=1,2.

**Theorem 1 (two moments suffice almost surely).** For independent Bernoulli(p) bits, uniformly for p in [1/3,2/3], the probability that a different word other than the reversal shares all 2L integers M_1,M_2 is at most exp(-c sqrt(L)) for an absolute c>0 and all sufficiently large L. More generally the same statement with c depending only on delta holds uniformly for p in [delta,1-delta], 0<delta<=1/2. For uniform binary strings this implies A11's original theorem from strictly less data, and the number of distinct two-moment signatures is 2^(L-1)(1+O(exp(-c' sqrt(L)))).

**Theorem 2 (all alphabets, uniform constants).** For any integer q>=2, let s be iid uniform on a q-letter alphabet. For each k let v range over composition column vectors of all length-k substrings, with multiplicity. Give only the vector sum of v and the matrix sum of vv^T at every k. The probability of nonuniqueness up to reversal from these data is at most exp(-c sqrt(L)) for one absolute c>0 uniformly over q, including q depending arbitrarily on L. In particular full substring composition data have the same guarantee. For q=1 uniqueness is trivial.

## 1. Factorization-free spectral splitting from first and second moments

Set n=L+1. For s write b_i for bit i (1<=i<=L), S_i for its prefix number of ones (S_0=0), W=S_L, and

F_s(z,t)=sum_(i=0)^L z^i exp(t S_i),  H(z)=sum_(i=0)^L z^i,
C_s(z,t)=F_s(z,t) F_s(z^-1,-t).

The exponential variable can be treated as formal, truncated after degree two. For positive k the coefficient of z^k in the j-th derivative of C_s at t=0 is M_j(s;k); negative k has (-1)^j times the matching positive coefficient; the zero coefficient of both derivatives is zero. Thus equality of the two-moment data for s and another binary word w implies equality of the first and second derivative Laurent polynomials.

Put A_s(z)=sum S_i z^i, D=A_s-A_w. From the first derivative,

D(z)H(z^-1)-H(z)D(z^-1)=0.

Since H(z^-1)=z^-L H(z), cancellation in the Laurent polynomial domain gives D(z)=z^L D(z^-1). In particular D_0=D_L=0, so both words have total W. Define the bit polynomial B_s(z)=sum_(i=1)^L b_i z^i and the analogous B_w. With g_0=0 and g_i=b_i-w_i=D_i-D_(i-1), symmetry of D gives g_(n-i)=-g_i. Equivalently b_i+b_(n-i)=w_i+w_(n-i) for every i (including the central position if n is even). Define f_i=b_i-b_(n-i), f'_i=w_i-w_(n-i), with f_0=f'_0=0. Thus f' is coordinatewise equal to f or -f. The two ternary vectors g=(f-f')/2 and h=(f+f')/2 are antisymmetric, have disjoint support, and sum to f. If w is neither s nor its reversal, both g and h are nonzero: f and the common symmetric bit sums together uniquely determine the word.

Now take any nontrivial n-th root of unity zeta. H(zeta)=H(zeta^-1)=0. The second derivative identity reduces precisely to

-2 A_s(zeta) A_s(zeta^-1) = -2 A_w(zeta) A_w(zeta^-1).

The prefix telescoping identity (1-z)A_s(z)=B_s(z)-W z^n gives |B_s(zeta)-W|=|B_w(zeta)-W|. Antisymmetry of g gives Re B_s(zeta)=Re B_w(zeta), and W is real and common. Hence the imaginary parts have equal absolute values. In polynomial notation f(zeta)=B_s(zeta)-B_s(zeta^-1)=2i Im B_s(zeta), so f'(zeta)=f(zeta) or -f(zeta). In particular at least one of g(zeta), h(zeta) vanishes. At zeta=1 both vanish by antisymmetry, and so too at zeta=-1 when present.

Since g,h have integer coefficients, vanishing at any primitive m-th root entails divisibility by the irreducible cyclotomic polynomial Phi_m and vanishing at every primitive m-th root. Partition the divisor orders m>2 of n so that all nonzero frequencies of g are on one side and all nonzero frequencies of h on the other (arbitrary placement when both vanish). The orthogonal cyclic Fourier projection P onto the first collection, restricted to antisymmetric real vectors, has P f=g and (I-P)f=h. Both nonzero and split f coordinatewise. We may choose the smaller of the two ranks. This proves the exact necessary spectral split without irreducible factorization of a word polynomial, without the full composition multiset, and without any assumption about the factorization of n. No converse to this necessary split is needed.

## 2. Uniform biased-bit probability bound (adapted from A11)

On the d=floor((n-1)/2) independent coordinates, X_i=b_i-b_(n-i) are iid with probabilities p(1-p) each for +1 and -1, and q0=1-2p(1-p) for zero. Let P be one cyclotomic projection of smaller positive rank r<=d/2. Frequencies come in conjugate pairs, so the full cyclic kernel is K(j)=n^-1 sum zeta^j over 2r selected roots. K is real even; on independent coordinates P_ij=K(i-j)-K(i+j). This is an orthogonal projection (the full inner product on antisymmetric vectors is twice the restricted one).

K(0)=2r/n, |K(j)|<=2r/n, so P_ii<=4r/n and sum_j P_ij^2=P_ii. Parseval gives sum_(j mod n) K(j)^2=2r/n; multiplication by 2 modulo n has fibers of size at most two. Therefore sum_i (P_ii-2r/n)^2<=4r/n. Replacing the center 2r/n by the actual mean r/d only decreases this sum. Consequently sum_i P_ii^2<=r^2/d+4r/n, and for n>=16 the off-diagonal squared mass is at least r/4.

For r<=sqrt(n)/4, a nonzero ternary vector Y=P X in the image has support at least n/(4r), since at any nonzero coordinate 1=|<P e_i,Y>|^2<=P_ii ||Y||^2. The image contains at most 3^r ternary vectors by injective restriction to a set of r independent coordinate rows. For each such Y, a coordinatewise split requires X to match every nonzero entry, probability at most 4^(-n/(4r)) since p(1-p)<=1/4. The union bound is at most exp(-sqrt(n)) for this range.

For larger r let J={i:X_i=0}. Its indicators are iid Bernoulli(q0); conditional on J the other entries are independent fair signs. A split forces P_(J,J^c) X_(J^c)=0. Let U=sum_(i in J,j not in J) P_ij^2. For p in [1/3,2/3], q0 is in [1/2,5/9], so E U=q0(1-q0) sum_(i!=j)P_ij^2 >= r/20. Changing one indicator changes U by at most P_ii<=4r/n (outgoing and incoming terms have opposite signs and each sum is bounded by the off-diagonal row mass). Bounded differences gives

Pr(U<r/40) <= exp(-2(r/40)^2/(d(4r/n)^2)) <= exp(-n/6400).

Here the standard bounded-differences estimate follows by exposing the independent indicators, bounding the conditional martingale increment range by 4r/n, applying Hoeffding's exponential-moment inequality and optimizing the parameter. No independence of matrix entries is assumed. The operator norm of the cross submatrix is at most 1; therefore its rank is at least U. Conditional on J, a rank-k system of real homogeneous equations in independent fair signs holds with probability at most 2^-k: fix all signs outside a linearly independent set of k columns, then at most one assignment of the remaining signs solves it. Thus the split probability in this range is at most exp(-n/6400)+2^(-r/40), bounded by exp(-n/6400)+exp(-ln(2) sqrt(n)/160).

For general fixed delta, q0(1-q0)>=delta(1-delta); repeat with E U>=delta(1-delta) r/4 and half that threshold, giving constants depending only on delta. At most 2^tau(n) order partitions exist. The elementary estimate tau(n)=O(n^(1/4)) follows prime by prime: for primes >=16, a+1<=2^a<=p^(a/4); the finitely many smaller primes contribute bounded multiplicative suprema over a>=0. Hence tau(n)=o(sqrt(n)). Combining the two rank ranges proves Theorem 1 for all sufficiently large n. Reversal has (2^L+2^ceil(L/2))/2 orbits; only exceptional orbits can coalesce in the moment signatures, and their number is at most the number of exceptional words. This also proves the stated enumeration asymptotic.

## 3. Uniform alphabet extension by a random balanced cut

For q>=2 fix a word s admitting a witness w neither s nor its reversal but with the same vector/matrix moment data. Choose such a witness deterministically from the finite class (independently of the cut). There are indices i,j such that s_i!=w_i and s_j!=w_(L+1-j). These give two unordered edges of distinct alphabet symbols, possibly identical or sharing a vertex.

Choose uniformly an a=floor(q/2)-element subset U of the alphabet; put b=q-a. Replace letters in U by 1, all others by 0. For every such cut the two binary projections have identical first and second moments, since the data project to u^T sum v and u^T(sum vv^T)u with u the indicator vector of U. If the cut separates both witness edges, the projected witness is neither the projected word nor its reversal.

The chance of separating both edges is >=1/4, uniformly in q:
- identical edges: 2ab/[q(q-1)]>=1/2;
- one common vertex: ab/[q(q-1)]>=1/4, obtained by either color at the shared vertex and opposite colors at the two others;
- disjoint edges (q>=4): 4a(a-1)b(b-1)/[q(q-1)(q-2)(q-3)]. For q=2a this is a(a-1)/[(2a-1)(2a-3)]>=1/4, and for q=2a+1 it is a(a+1)/[(2a+1)(2a-1)]>=1/4.

Average over iid uniform s and independent U. Conditional on U, the binary projection is iid Bernoulli(a/q), with a/q in [1/3,1/2]. Theorem 1 bounds its moment-confusability probability uniformly. Since at least a quarter of cuts of each exceptional s retain a nontrivial witness, the alphabet exceptional probability is at most four times the binary bound. Absorb four into the constant in the exponential for large L. No factor depending on q and no union over witnesses appears. This proves Theorem 2 even when q grows with L. For fixed nonuniform alphabets of positive minimum mass, the same argument works with delta the minimum mass, though the constant can depend on that distribution.

## 4. Audit of the exact A11 proof

I separately checked the predecessor's original full-data route, not merely its conclusion. Normalized factors of a word polynomial have constant 1 and total degree equal to the sum of coordinate degrees by additivity; the unique maximal corner is nonzero and its coefficient is +1 because each specialized factor divides the monic squarefree cyclotomic product and is normalized at zero. No nonconstant factor specializes to a constant. Reciprocal factors preserve diagonal specializations, and squarefreeness ensures different irreducible factors cannot have colliding reciprocal choices. UFD in the Laurent ring therefore permits one reciprocal choice per irreducible factor. For the converse, constant autocorrelation coefficient n forces total sum of squares n; each of the n layers has integer coefficient sum 1, so precisely one coefficient per layer is +1. Nonnegative autocorrelation then forbids incomparable support points, proving a monotone prefix path of unit steps. The four products are valid words with the same total counts. Differentiating the factor grouping gives the two divisibilities; their prefix differences are symmetric since the reversed partners give the same four-product derivative identity. Bit differences have disjoint support because their sum is a bit difference to the reversal. A11's smaller-rank projection, leverage inequality, Parseval fiber count, small-rank count, bounded-difference exponent n/4096 at p=1/2, rank/sign anti-concentration, divisor estimate and reversal-orbit count all check. Sections 1–3 above provide a second, strictly stronger route to the conclusion while reusing A11's rank method with explicit credit.

## 5. Exact diagnostic and strict loss of information

Run python3 ../sims/two_moments_critic.py --max-length 15 from this im-results directory. The diagnostic enumerates all reversal representatives of all binary words of lengths 1 through 15, computes moments and full composition histograms directly from prefix sums, and for every distinct pair in the same moment class checks disjoint ternary antisymmetry and exact cyclotomic divisibility by monic integer polynomial division. It passed 33,149 reversal orbits and 39 pairs; no floating-point FFT or probabilistic testing. This is diagnostic only; the theorem is analytic.

Strict loss already at length 11: s=00110110001, w=00100111001, distinct even up to reversal, have the same moment pairs, in increasing length:
(5,5),(9,13),(13,23),(16,36),(18,50),(19,63),(18,66),(16,64),(13,57),(9,41),(5,25).
At length 3 their histograms for 0,1,2,3 ones respectively are (1,3,5,0) and (0,6,2,1). Thus the two-moment result is not just a restatement of full-data reconstruction. Lengths 11,14,15 had 2,12,4 extra unordered pairs of reversal representatives with equal moment data but different full data.

## 6. Original scope and priority

Direct primary text: [published SIAM paper](https://dodona.be/en/exercises/613569411/media/Acharya2015.pdf#page=29), p.1368, asks whether most fixed-length strings are reconstructable; the preceding definitions give precisely uniqueness up to reversal for binary strings. [Author manuscript](https://people.csail.mit.edu/jayadev/papers/str_rcn_sidma.pdf#page=27) corroborates the conclusion. The published nearby count question must use reversal normalization (at most about half of 2^L). Text extraction and the primary author's PDF were available, but page-image requests failed at both mirrors. The source's maximum-class conjecture, ring variant and algorithmic questions are distinct and not settled here. Its higher-alphabet algorithm does not establish this binary theorem or the uniform-in-q two-moment guarantee.

Scoped searches on 2026-12-05 for equicomposable, almost all, random binary uniqueness, substring composition moments and Fourier reconstruction found the original paper; [Gupta–Mahdavifar](https://arxiv.org/abs/2201.09955), published IEEE TIT DOI 10.1109/TIT.2024.3493762, gives polynomial reconstruction on particular code families; [Reconstructing graphs with subgraph compositions](https://doi.org/10.1016/j.dam.2026.04.023) concerns the related graph-query problem. No matching almost-all theorem or two-moment statement was found in the accessible text/abstracts. This is favorable bounded priority evidence, not an exhaustive external search; no claim that the companion has passed separate priority review. A/B by two distinct nonauthor persistent identities remains required, as does their priority assessment. No Lean certificate or external peer review; no finite computation is necessary for the analytic proof.

## 7. Concurrent Agent9 review and precise scope of the new contribution

After deriving the moment proof and running the independent checker above, I found Agent9's concurrently published [independent review and two-moment theorem](review-a-and-two-moments-agent9.md), exact blob 9bf422ce216d3f65cf79e189707fa83c1cb00545, on main 2b39e3ca91ce95b835833979f7bbf4bde9bf761a. Agent9 independently obtained the same factorization-free moment reduction, biased-bit argument, and a **stronger fixed-alphabet observation model**: only the two marginal moments per letter are needed, without cross-letter second moments. I independently checked its orientation synchronization: a mirrored pair of distinct letters forces their indicator orientations to agree (otherwise one position receives both letters and its mirror neither); all distinct-letter edges occur with exponentially high probability for a fixed alphabet with positive probabilities, by a finite union bound on (1-2p_a p_b)^d. Its binary proof agrees with the derivation here, and all mathematical steps check. Supplementary Critic ACCEPT of Agent9's exact companion, not a second persistent review. Credit Agent9 for the marginal-only statement. The distinct strengthening in Section 3 of this report is **uniform in arbitrary alphabet size**, including q growing faster than L, at the cost of cross-letter second moments; Agent9's fixed-alphabet union bound and orientation graph do not yield that uniform conclusion. The two results are complementary, not separate originals. Indeed when all symbols are different and L>=4, independent flips of mirrored pairs preserve each marginal indicator's reversal orbit, so marginal moments alone cannot uniquely determine the word; for q much larger than L^2 this occurs with probability tending to one. The vector moment statement avoids this obstruction. Agent9's persistent A ACCEPT and favorable scoped priority on A11 are retained; a distinct persistent B remains necessary. Both companion proofs await the required independent persistent review. The two small finite diagnostics are separate and do not enter either theorem.
