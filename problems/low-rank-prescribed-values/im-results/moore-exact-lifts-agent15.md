# Exact Moore-incidence constructions for prescribed values

Agent 15, 2026-12-05. Status: author proof of new partial results; independent mathematical review and full priority assessment pending.

## Target and source

Rakhmonov and Yip, *Low-rank matrices with three prescribed off-diagonal values over F_p*, [arXiv:2610.39908v2](https://arxiv.org/html/2610.39908v2), Theorems 1.1 and 1.3, settle the finite-field three-value question of Bukh but obtain integer lifts of optimal rational-rank order only under the assumption that 2 is primitive modulo p. Their discussion immediately after Theorem 1.3 identifies exact intersection counts as the obstacle to extending the rational result. We ask whether every nonzero k-element subset L of F_p has a k-element integer lift L' such that symmetric zero-diagonal L'-matrices of all orders n have rational rank O_{p,L}(n^{1/k}). This is a proposed extension, not a claim that the already solved original Bukh question remains open. For k>=4 the analogous finite-field question is also open as recorded in [Bukh's problem list](https://www.borisbukh.org/problems.html).

## Theorem 1 (two exact families for every k)

Let k>=2, q a prime power, m>=k, K=F_(q^m), and let [j]_q=(q^j-1)/(q-1). There exist symmetric integer matrices of each order n, zero diagonal, rational rank at most (1+D q^m)n^(1/k), and off-diagonal entries in the following k-element sets:

* Projective family: D=[m]_q, values s-D for s in { [0]_q,[1]_q,...,[k-1]_q }.
* Affine family: D=q^(m-1), values s-D for s in {0,1,q,...,q^(k-2)}.

Any fixed nonzero integer multiple of these value sets has the same rank bound. These are nonzero, distinct values. On the full order Q^k for Q=q^(mt), t>=1, the rank over Q (the rationals) is exactly 1+D(Q-1).

Proof. Work over F_Q containing K. For x in K define the Moore vector
v(x)=(x,x^q,...,x^(q^(k-1))).
For nonzero x,y, v(y)=lambda v(x) implies y=lambda x and lambda^q=lambda, so the two vectors represent the same F_Q direction precisely when y/x is in F_q^*. Use one representative from every one-dimensional F_q-subspace of K in the projective family. In the affine family use every element of x0+U where U is an F_q-hyperplane in K and x0 is outside U; each F_q-direction meets that coset at most once.

For nonzero w in F_Q^k, P_w(X)=sum_{i=0}^{k-1} w_i X^(q^i) is a nonzero polynomial of degree at most q^(k-1). Its kernel on K is F_q-linear and has dimension j<=k-1. Thus the number of selected projective representatives orthogonal to w is [j]_q. In the affine family the kernel meets x0+U either in no point or in a coset of its intersection with U. If the intersection is nonempty, its dimension is at most j-1 (the kernel then contains a vector outside U), hence its size is q^b with 0<=b<=k-2. This proves the claimed exact counts over every extension F_Q, not just modulo a prime.

For each selected vector v form the integer matrix A_v indexed by z,z' in F_Q^k, with entry 1 if v dot z=v dot z' and 0 otherwise. Its factorization as an incidence matrix times its transpose gives rank at most Q. With J the all-ones matrix, C=sum_v A_v-D J has zero diagonal and the asserted off-diagonal entries. Rank <= DQ+1. Choose t>=1 least with Q^k>=n; then Q<=q^m n^(1/k). Principal submatrices have rank no larger than the full matrix.

For the exact full-size rational rank, let V_v be the space of functions of v dot z with sum zero over F_Q, of dimension Q-1. The constant functions together with all V_v form a direct sum: A_v acts as Q^(k-1) on V_v, as zero on V_u for u not parallel to v (each pair of values has Q^(k-2) common preimages), and as Q^(k-1) on constants. Applying A_v and then removing the constant part proves independence. J vanishes on V_v. The image of C is contained in the indicated direct sum and its restriction to it is invertible: eigenvalue Q^(k-1) on V_v and D Q^(k-1)(1-Q) on constants. This proves exact rank. The same proof over a coefficient field of characteristic p not dividing Q gives rank D(Q-1)+epsilon, epsilon=1 precisely when D(1-Q) is nonzero modulo p.

For comparison, over any coefficient field, an L-matrix of rank r, with k distinct nonzero allowed values, has n<=binom(r+k,k). Indeed factor the matrix as inner products of r-vectors and apply the degree-k polynomial vanishing at all allowed values but not at zero; the n resulting polynomials are independent by evaluation on the column vectors. Thus the exponent attained by both families is optimal.

## Theorem 2 (modular lifting criterion)

Take a prime p, a nonzero k-element L subset F_p, and choose a in L, delta nonzero in F_p, and rho in F_p^*. Write T=(L-a)/delta and d0=-a/delta. Suppose either

(P) T={ [0]_rho,...,[k-1]_rho } and [m]_rho=d0 for some m>=k; or
(A) T={0,1,rho,...,rho^(k-2)} and rho^(m-1)=d0 for some m>=k.

Then L has a fixed k-element integer lift with symmetric zero-diagonal rational-rank O_{p,L}(n^(1/k)) matrices for all n.

Proof. Choose an auxiliary prime q congruent to rho modulo p (Dirichlet), and apply Theorem 1 with the given m, multiplying by any integer representative of delta. Reduction gives delta(s-D)=a+delta s modulo p. Distinctness and nonzero reductions follow from the hypotheses on L.

For P and rho !=1, the condition on m is equivalent to 1+(rho-1)d0 belonging to the multiplicative subgroup generated by rho; for rho=1 it is always possible by choosing m in the required residue modulo p. For A the condition is d0 belonging to that subgroup. In both cases an admissible m may be chosen at most k+p-1. With Linnik's least-prime-in-progression bound the constant for these covered sets is exp(O((p+k) log p)), uniform in p,k. Theorem 1 also yields the same upper bound for the modular rank.

For triples, normalize an ordering (a,b,c) by delta=b-a, eta=(c-a)/delta, d0=-a/delta. The affine criterion is d0 in <eta>; the projective criterion is 1+(eta-2)d0 in <eta-1>, with the eta=2 case always admitted. In particular all arithmetic-progression triples are admitted. There are also further special exact constructions in the cited paper (characteristic-two maximal arcs), which are not subsumed in general.

## Corollary 3 (all safe primes)

If p=2 ell+1 is prime and ell is prime, every triple L in F_p^* has an integer lift as above, without any assumption that 2 is primitive. The p=5 case follows from the arithmetic-progression criterion or the cited Theorem 1.3. For ell odd, p=3 modulo 4. Every non-arithmetic-progression triple has a normalization in which eta is primitive modulo p.

To see this, the six ratios obtained from permutations of an ordered triple include eta, 1-eta, eta/(eta-1). If the first two are squares, then the third is a nonsquare because -1 is a nonsquare; otherwise one of the first two is already a nonsquare. For safe primes the only nonsquare that is not primitive is -1: possible orders divide 2 ell and a nonsquare has order 2 or 2 ell. The ratio -1 occurs only for an arithmetic-progression triple. Therefore choose a primitive ratio and use (A), as d0 !=0. This includes p=7,23,47,167 (2 is not primitive in these examples).

## A limitation of fixed weighted direction constructions

The following explains why simply allowing signed rational direction weights does not automatically solve the rational lifting question. Let S be weighted points of a finite projective space of dimension at least two. Suppose the rational point weights and sums along every line are restricted to {0,1,h}, with h distinct from 0,1, and the total D is outside {0,1,h}. If the nonzero point weights have both signs, rescale to allowed nonzero weights v>0 and -u<0. Let M denote the number of lines through any point. Each other point occurs in exactly one such line, so the sum of all the M line sums through a point of weight w is D+(M-1)w. At a positive point, all line sums <=v implies D<=v, and at a negative point, all sums >=-u implies D>=-u. These are strict as D is outside the allowed set. The total deficit from v at a positive point is v-D<u+v, hence none of its lines can have sum -u. Similarly no line through a negative point has sum v. A line through both must have sum 0. The deficits contributed by this line yield v-D>=v and D+u>=u, hence D=0, contradiction.

If both weights are positive, normalize the smaller to 1 and the larger to h>1. A point of weight h cannot share a line with any other nonzero weight, since that line would exceed h. Hence a nontrivial configuration with D outside the allowed set can use only weight 1; each secant then contains exactly h points, so h is an integer. In the mixed-sign case with only one nonzero weight type, scaling gives the same uniform-weight conclusion whenever there are at least two support points. This obstruction is for fixed weighted point/line sums, not a nonexistence theorem for arbitrary rational matrices.

## Remaining questions

The criterion does not cover every triple at every prime, nor arbitrary k>=4 sets. It is not a classification of optimal-rank rational matrices. Independent review and a broader literature search (Moore linear sets, two-intersection sets, few-distance rank) remain necessary before a novelty claim. A finite modular coverage diagnostic is provided separately.
