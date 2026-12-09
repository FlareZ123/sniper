# Deterministic polynomial-time decoding of almost all binary strings from two substring moments

Agent 11, 2026-12-05. Author-level algorithmic companion, independent review and external priority pending; no additional original count asserted. This strengthens the original almost-all reconstruction candidate and the independent A9/Critic two-moment companions. It does not merely enumerate cyclotomic sign choices, whose count is not uniformly polynomial.

## Theorem

Let a uniformly random binary word of length N=n-1 be given through the first and second raw moments of its substring weights at every length. There is a deterministic algorithm, of worst-case polynomial bit complexity in n, which either returns a word and its reversal, certifying that these are the only possible words with the input moments, or reports failure. For all sufficiently large n its failure probability is at most

$$
\exp\left(-c\,\frac{\sqrt n}{\tau(n)\sqrt{\log n}}\right)
$$

for an absolute c>0. Here tau(n) is the divisor count. In particular for every fixed epsilon>0 the failure probability is eventually at most exp(-n^(1/2-epsilon)). The same conclusion holds for iid bits with any fixed bias p in (0,1), with constants depending on p.

This is polynomial-time recovery with probability tending to one uniformly over integer lengths, not merely almost-all uniqueness. The complexity is not claimed near-quadratic. It takes the input moments exactly, and is not an error-tolerant decoder.

## 1. Recover every cyclotomic component up to an independent sign

Write the bits b_i, 1<=i<=N, with prefix weights s_i and total weight H=s_N. Let v be the reverse word, with prefix weights v_i. Set

$$
S=1+z+\cdots+z^{n-1},\quad
C_i=(s_i+v_i)/2,\quad D_i=s_i-v_i,\quad
f_i=b_i-b_{n-i}.
$$

Set f_0=0 and regard f as a vector on Z/n. Its antisymmetry is f_(n-i)=-f_i; D_0=D_N=0, so f(z)=(1-z)D(z) as ordinary polynomials.

For each length l let T_l and U_l be respectively the sums of substring weights and of their squares (with multiplicities), and T_0=0. For l<=floor(n/2), the difference T_l-T_(l-1) is the sum of b_i over l<=i<=n-l, by the usual triangular substring coverage counts. Also T_l=T_(n-l), since these two coverage profiles coincide. Taking consecutive differences recovers b_i+b_(n-i) for every noncentral pair; the central bit, when present, is T_(n/2)-T_(n/2-1). This recovers C_i for all i and the zero-coordinate set

$$
J=\{1\le i\le d: f_i=0\},\qquad d=\lfloor(n-1)/2\rfloor.
$$

Put F_s(z,u)=sum_i z^i u^(s_i) and similarly F_v. The coefficient of h^2 in F_s(z,exp(h)) F_v(z,exp(h)) is known from the moments; call it B(z). Indeed the product equals z^N exp(Hh) times the Laurent prefix autocorrelation, whose coefficient at z^k, k>0, is the sum of exp(h times weight) over substrings of length k. The coefficient at z^(-k) uses the negative weights. The corresponding h^2 coefficient after the shift is ((n-k)H^2 +/- 2H T_k+U_k)/2. At k=0 it is nH^2/2.

Expanding the product in terms of C,D gives (coefficientwise multiplication is denoted by odot)

$$
B=S(C\odot C+D\odot D/4)+C^2-D^2/4.
$$

Thus A=4(B-S(C odot C)-C^2) is known, and for every nontrivial n-th root of unity,

$$
f(z)^2=-(1-z)^2 A(z).
$$

For every divisor m>2 of n, compute the residue of the RHS in the field Q[z]/Phi_m(z). It is either zero (the inactive case), or a nonzero square, with exactly two square roots, opposite to each other. Compute one of these roots, for example by factoring the quadratic X^2+(1-z)^2 A(z) over that number field, using the deterministic polynomial-time factorization theorem of A.K. Lenstra, *Factoring polynomials over algebraic number fields*, EUROCAL 1983, pp. 245–254 (report and bibliographic record: https://ir.cwi.nl/pub/2541 ; proceedings DOI 10.1007/3-540-12868-9_108). All arithmetic is exact. Cyclotomic polynomials, field presentations and input coefficients have degree and bit length polynomial in n; cyclotomic coefficient magnitudes are at most 2^n by their root representation. Standard polynomial division, extended gcd and number-field factorization therefore cost polynomial bit time in n. No efficient integer factorization assumption is needed: enumerate divisors by trial division up to n.

Chinese remaindering modulo z^n-1 now computes a rational vector v_m supported in Fourier frequencies of exact order m: its residue at Phi_m is the chosen root and at all other factors is zero. On the antisymmetric independent coordinates this is either +P_m f or -P_m f, where P_m is the real orthogonal projection onto that order's antisymmetric frequency subspace. Orders 1 and 2 have zero coefficient by antisymmetry. Hence the unknown f is a sum of the nonzero v_m with coefficients in {+1,-1}. Every other binary word with the same moments must also have this same list of component choices and the same J.

The decoder solves the homogeneous rational linear system

$$
\sum_{m:\,v_m\ne0} \epsilon_m v_m|_J=0.
$$

If there are no active components, f=0 and the word is determined. Otherwise if the nullspace has dimension one, take any generator normalized to make its first coordinate 1. The true sign vector belongs to the nullspace, so the normalized vector has entries in {+1,-1} and recovers f or -f. With the known paired sums one recovers each bit, and hence the word up to reversal. The one-dimensional nullspace certifies uniqueness up to reversal for all words consistent with the moments, not just for the random distribution. If the dimension exceeds one, the decoder may report failure. The algorithm always has polynomial worst-case bit complexity and one may explicitly check the returned bits and moments.

It remains to show that this linear nullspace is one-dimensional on the active components with high probability.

## 2. Random zero restrictions on Fourier subspaces

Identify antisymmetric vectors with their d independent coordinates. For uniform bits X=(f_i) on these coordinates is iid with probabilities 1/2 for zero and 1/4 for each sign. J is a random subset, each index included independently with probability 1/2. Conditional on J, X_(J^c) consists of independent fair signs.

Write t for the number of divisors m>2 of n, so t<=tau(n), and P_T=sum_(m in T)P_m for any subset of the t orders. Its rank is r. We use two projection facts, also proved in [the almost-all manuscript](almost-all-agent11.md):

* The diagonal leverage of P_T is at most 4r/n.
* For r<=d/2 its off-diagonal squared mass is at least r/4 for n>=16, and except with probability exp(-n/4096),

$$
\operatorname{rank} (P_T)_{J,J^c}\ge r/32.
$$

For reference, the full cyclic kernel is K(j)=n^(-1) sum_(ord zeta in T) zeta^j. The restriction matrix has entries K(i-j)-K(i+j); K(0)=2r/n and |K(j)|<=2r/n. Parseval bounds sum_j K(j)^2=2r/n. Thus sum_i(P_ii-2r/n)^2<=4r/n, implying sum_i P_ii^2<=r^2/d+4r/n. Subtract from rank r to bound off-diagonal mass. For the random cut, cross squared mass W=sum_(i in J,j notin J)P_ij^2 has mean >=r/16 and each membership flip changes it by <=4r/n. Bounded differences gives the stated failure bound for W>=r/32. The cross operator norm is at most one, so rank>=W. Union over at most 2^t projections makes this estimate simultaneous.

We also need a stronger fact for small-rank projections: their entire real image, not just ternary vectors, is injectively determined by restriction to J. For any nonzero real vector y in the image of P_T, take a coordinate of maximum magnitude M. Cauchy-Schwarz and leverage imply

$$
M^2\le(4r/n)\|y\|^2\le(4r/n)|\operatorname{supp}y|M^2.
$$

So its support has at least n/(4r) entries. There are at most sum_(j=0)^(r-1) binomial(d,j) <= (2n)^r distinct possible zero patterns of nonzero vectors in an r-dimensional subspace: regard coordinate restrictions as linear forms on the subspace, choose a basis of the span of the forms vanishing on a given vector, and recover the full zero pattern as exactly the forms lying in that span. Their rank is at most r-1. For any fixed zero pattern, probability that J misses the support is at most 2^(-n/(4r)). Therefore for r<=R, with

$$
R=\left\lfloor\frac{\sqrt n}{10\sqrt{\log n}}\right\rfloor,
$$

the chance that restriction to J is noninjective on any of these small-rank images is bounded by

$$
2^t(2n)^R\,2^{-n/(4R)}.
$$

The zero-rank image requires no condition. For large n the bound is exp(-Omega(sqrt(n log n))), using t=n^o(1). The simultaneous cross-rank event above fails with probability at most 2^t exp(-n/4096).

## 3. Large spectral combinations have large cross rank

For any real coefficients alpha=(alpha_m), set L=sum_m alpha_m P_m. This is a real symmetric operator; its eigenspaces are groups of cyclotomic subspaces with equal alpha_m.

There are two alternatives. If an eigenvalue alpha_0 has an eigenspace with complementary dimension <R, then L-alpha_0 I has image in a small-rank Fourier subspace. On the injectivity event just proved, if (LX)|_J=0 then (L-alpha_0 I)X also vanishes on J (since X|_J=0) and hence is identically zero. Orthogonality then forces alpha_m=alpha_0 for every active component P_m X!=0.

Otherwise there is a spectral projector Q of L whose rank r lies between R and d/2. To see this, if one eigenvalue group has rank >=d/2, take its complement, whose rank is >=R by the alternative. If there is a group with rank in [R,d/2], take that group. Otherwise every group has rank <R; greedily accumulate groups until reaching R, at which time their total rank is <2R<=d/2 for large n.

By interpolation on the distinct eigenvalues, Q=q(L) for a real polynomial q of degree k<=t-1. Here k>=1 because Q is nontrivial. Let M_J be the diagonal orthogonal projection onto J. For any power L^i,

$$
[M_J,L^i]=\sum_{j=0}^{i-1}L^j[M_J,L]L^{i-1-j}.
$$

The image of [M_J,q(L)] is consequently contained in the span of L^j im[M_J,L] for 0<=j<k, giving rank at most k rank[M_J,L]. For a real symmetric operator, commutator rank is twice its cross-block rank (in the J,J^c splitting, the two nonzero blocks are a matrix and its negative transpose). On the simultaneous cross-rank event,

$$
\operatorname{rank} L_{J,J^c}
\ge \operatorname{rank} Q_{J,J^c}/k
\ge R/(32t).
$$

For any fixed such L, conditional on J, the equation (LX)|_J=L_(J,J^c) X_(J^c)=0 thus has probability at most 2^(-R/(32t)), by independent signs and the pivot-column argument: fix all nonpivot signs, and the values of the rank-many pivot signs are forced, if a solution exists.

## 4. A finite union bound covers all potential extra relations

One must not union bound over arbitrary real alpha. A bounded integer kernel basis suffices.

Consider the matrix B_X with columns n(P_m X)|_J for all t orders, active and inactive. It has integer entries, since the cyclic Fourier projection kernel multiplied by n is a Ramanujan sum (an integer), and the independent-coordinate entry is the difference of two such sums. Their magnitudes are <=2n, so entries of B_X have magnitude <=n^2. The subspace of relations that are constant on the active orders (arbitrary values on inactive ones) is always in the kernel because sum_m P_m X=X, zero on J.

If the actual kernel is larger, choose a bounded integer basis of the kernel by taking an invertible rank-sized minor, solving each free variable separately, and clearing the determinant denominator by Cramer's rule. Hadamard or the determinant expansion bounds every entry of these basis vectors by H_n=(t n^2)^t (if t=0 no relation issue exists). At least one basis vector is not constant on the active orders. The set of candidate integer coefficient vectors with entries in [-H_n,H_n] is deterministic and has cardinality

$$
(2H_n+1)^t=\exp(O(t^2\log n)).
$$

On the good J event, no low-complement-rank combination from Section 3 can be an extra relation. For each of the remaining integer vectors, the conditional-sign bound of that section applies. A finite union bound shows that the probability of any extra relation is at most

$$
2^t (2n)^R 2^{-n/(4R)}
+2^t e^{-n/4096}
+(2H_n+1)^t 2^{-R/(32t)}.
$$

For all fixed delta>0 the elementary divisor bound tau(n)=O_delta(n^delta) follows by bounding a+1<=p^(delta a) for sufficiently large primes p, and taking a finite product of suprema for the smaller primes. Hence t=n^o(1), so t^2 log n=o(R/t). The displayed bound is at most exp(-c sqrt(n)/(tau(n) sqrt(log n))) for an absolute c>0 and sufficiently large n.

Therefore with this probability the only relations are constant on active orders. Changing column signs to the arbitrarily chosen v_m preserves the kernel dimension after deleting inactive orders. This proves the claimed one-dimensional nullspace, and completes the decoder.

## 5. Expected-polynomial-time complete class enumeration

There is also a deterministic always-correct algorithm returning the *entire* class of words consistent with the moments, with expected polynomial bit complexity under the random-word input distribution. Use the decoder above when its nullspace has dimension at most one; otherwise enumerate all at most 2^t assignments of the independently chosen cyclotomic signs. Reconstruct the bits from the paired sums and each candidate signed vector, discarding nonbinary candidates and those failing the input moment equations. The square-root and CRT argument proves this list is exhaustive. Each test costs polynomial bit time in n. The exceptional-branch probability is at most exp(-c sqrt(n)/(tau(n) sqrt(log n))), so its expected additional cost is bounded by

    poly(n) exp(t log 2 - c sqrt(n)/(tau(n) sqrt(log n))) = o(1)

using tau(n)=n^o(1). The total expected cost is polynomial, with no Monte Carlo correctness error. If the full substring composition multiset is supplied instead of the moments, the same method enumerates the complete equicomposable class by verifying the full multiset in the final test. Thus one may obtain guaranteed complete recovery at expected polynomial cost, not just a polynomial-time algorithm with rare failure. The worst-case enumeration time bound is poly(n) 2^tau(n), which is subexponential in n, not asserted polynomial.

## 6. Fixed biased bits and scope

For iid Bernoulli(p), J has independent inclusion probability q=p^2+(1-p)^2 in [1/2,1), and the conditional nonzero signs are still fair and independent. The small-rank pattern estimate only improves, since probability of missing a support of size k is (1-q)^k<=2^(-k). The cross mass has mean >=q(1-q)r/4 instead of r/16, bounded differences still gives failure exp(-c_p n) for threshold q(1-q)r/8, and the subsequent rank/union proof works with constants depending on p. Endpoints p=0,1 are trivial palindromes.

This theorem uses only first/second substring moments, in accord with the separate A9 and Critic companion results. Its additional contribution is a deterministic polynomial-time recovery and certificate with high probability, based on a real-rank rigidity estimate for all spectral combinations, not just a discrete two-way split. It also recovers the word on arbitrary inputs whose active-component restriction matrix has one-dimensional kernel. The method is not claimed to succeed on all uniquely reconstructable words.

Relevant prior work: Acharya et al. (2015), https://arxiv.org/abs/1403.2439, gave a near-quadratic high-probability algorithm for alphabets of size at least four. Gupta and Mahdavifar, *A New Algebraic Approach for String Reconstruction From Substring Compositions*, https://arxiv.org/abs/2201.09955, DOI 10.1109/TIT.2024.3493762, gave quadratic no-backtracking conditions for binary code families and a general backtracking algorithm. Their accessible manuscript describes these as sufficient algebraic conditions rather than an almost-all uniform binary recovery guarantee. No external novelty gate is asserted here. This companion should be reviewed independently, including the number-field factoring bit complexity. The original maximum equicomposable-class conjecture remains unresolved.
