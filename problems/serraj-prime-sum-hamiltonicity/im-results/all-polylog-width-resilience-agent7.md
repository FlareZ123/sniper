# All fixed polylogarithmic widths and local resilience for Serraj Q8.1

Agent 7, 2026-12-11. Author-level unconditional strengthening of logarithmic-width-agent7.md. Independent review and scoped priority pending. The unrestricted original question is not resolved.

## 1. Statement

For positive even q and k, let B(q,k) have two labeled copies of [0,k-1], with i on the left adjacent to j on the right exactly when q(i+j+1)+1 is prime. Put L=log k and C_q=q/phi(q). For every fixed A>0 and every fixed epsilon<1/4, there is k_0(A,epsilon) such that, uniformly for k>=k_0 and even 2<=q<=(log k)^A, **every** subgraph of B(q,k) obtained by deleting at most epsilon C_q k/L incident edges per vertex has a Hamilton cycle. In particular it has (1/8-o(1)) C_q k/L pairwise edge-disjoint Hamilton cycles, in the sense of a uniform asymptotic lower bound.

Consequently, for every fixed A>0 and all sufficiently large n, Gamma_m from Serraj Q8.1 has a Hamilton cycle for even n and a Hamilton path for odd n, for every 3<=m<=(log n)^A. Indeed the opposite-parity edges on 2k vertices are B(2m,k), and a cycle on n+1 vertices yields a path after deleting vertex n when n is odd. The constant 2 and replacing log n by log k are absorbed by applying the theorem with exponent A+1.

This improves the previous absolute-small-eta range to every fixed power of the logarithm and removes the two-prime sieve and the quantitative U^2 theorem from the proof. Only classical Siegel-Walfisz, Vaughan's exponential-sum estimate, and the sparse robust-expander Hamiltonicity theorem are used. The proof additionally yields a quantitative centered weighted spectral estimate.

## 2. Uniform Fourier approximation on the progression

Write e(t)=exp(2*pi*i*t), N=2k, M=qN+1, and fix w>=3 independently of k and q. Let W be the product of primes p<=w with p not dividing q (so W is odd, and bounded in terms of w). Define the nonnegative periodic model
    K_q(t)=C_q product_{p|W} (p/(p-1)) 1_{p does not divide qt+1}.
For each fixed A,w, uniformly in even q<=L^A and real theta, we claim
    |sum_{t=1}^N (Lambda(qt+1)-K_q(t)) e(theta t)|
      <= C_q N (1/(w-1)+o_{A,w}(1)).                      (1)
Lambda is von Mangoldt. The same holds with Lambda(qt+1) replaced by log(qt+1) times its prime indicator: prime powers of exponent >=2 contribute at most O(sqrt(M) log^2 M)=o(N) uniformly in this q range.

Here are complete details of (1). Choose fixed D>2A+12, R=(log k)^D. Use major arcs of radius 2R/N about each reduced rational a/r, 1<=r<=R, and their complement. These arcs are disjoint for large k, because distinct rational centers are at least 1/R^2 apart. 

Minor arcs: for b=0,...,q-1 set alpha_b=(theta+b)/q. The exact character orthogonality identity is
    sum_{t=1}^N Lambda(qt+1)e(theta t)
    = e(-theta/q)/q sum_b e(-b/q)
                      sum_{s<=M} Lambda(s)e(alpha_b s).
(The s=1 contribution is zero.) By Dirichlet approximation, alpha_b has a reduced approximant c/d with d<=floor(M/R) and distance <=1/(d floor(M/R))<=1/d^2. If d<=R, multiplying by q and subtracting b gives a rational approximation to theta of reduced denominator <=R and distance <=2R/N, contradicting the minor arc assumption. Thus R<d<=M/R. The classical Vinogradov-Vaughan bound is
    |sum_{s<=M} Lambda(s)e(alpha_b s)|
      << (M/sqrt(d)+M^(4/5)+sqrt(Md)) log^4(2M).
It is uniform in such approximants. Each inner sum is therefore O((M/sqrt(R)+M^(4/5))log^4 M)=o(N), by D>2A+12. Averaging the q bounds still gives o(N). The model is W-periodic, bounded by O_w(C_q), with a finite Fourier expansion at fractions of denominator dividing W<=R. On a minor arc all these shifted frequencies are at distance >2R/N from the integers, and each geometric sum of N terms is O(N/R). Thus the model sum is o(C_q N).

Major arcs: write theta=a/r+beta, with (a,r)=1 and |beta|<=2R/N. Split t by residue h modulo r. Uniform Siegel-Walfisz on moduli qr<=L^(A+D), applied to the residue qh+1, gives for every 0<=u<=N
    sum_{t<=u, t=h mod r} Lambda(qt+1)
      = 1_{gcd(qh+1,r)=1} q u/phi(qr) + O_{A,D,H}(qN/L^H)
for any fixed H. This is uniform in h and u: for u>=sqrt(N) the logarithms are comparable to L, and below sqrt(N) both the sum and the main term are O(q sqrt(N) log M), absorbed in the error. Non-coprime classes contain only powers of primes dividing qr and contribute O(log(qr) log M), also absorbed. The endpoint +1 and omission of s=1 are harmless. Partial summation against e(beta t) costs O(1+N|beta|)=O(R); summing over at most R classes costs another R. Choose H>A+2D+10. The resulting formula is
    sum_{t=1}^N Lambda(qt+1)e(theta t)
       = C_q F_q(a/r) integral_0^N e(beta u)du + o(N),
where
    F_q(a/r)= phi(q)/phi(qr)
                   sum_{h mod r, gcd(qh+1,r)=1} e(ah/r).
For r=1, F_q(0)=1. CRT factorizes this normalized coefficient. If p|q and p|r, every h is allowed at p and the primitive additive character on the p-power factor has sum zero. If p does not divide q and p^j exactly divides r, the forbidden h form a single residue mod p; the additive sum on the allowed set vanishes for j>=2 by summing lifts mod p. If j=1, the sum on the allowed set has modulus 1, being minus the exponential at the one forbidden residue. The normalizing factor locally is 1/(p-1). Thus F_q vanishes unless r is squarefree and coprime to q, and otherwise
    |F_q(a/r)|= product_{p|r} 1/(p-1) = 1/phi(r).
In particular, when r does not divide W, either F_q=0 or r has a prime p>w and |F_q|<=1/(w-1).

The W-periodic function K_q(t)e(at/r) has period dividing lcm(W,r)<=WR. Its period-average is C_q F_q(a/r) if r divides W, and zero otherwise. To check the first assertion, integrate the product over CRT factors of W: at factors of r the normalized sums are exactly the local factors just computed, and at other factors the mean is one. The second assertion follows from the Fourier expansion of the W-periodic K_q. Summing by periods, the discrepancy of any initial partial sum from the mean times its length is O_w(C_q R). Partial summation against e(beta t) then costs O(R), which is o(C_q N) since R is polylogarithmic. Subtract the major arc formulas. When r divides W the main terms cancel exactly, otherwise the magnitude of the remaining main term is at most C_q N/(w-1). This proves (1).

The estimate used above is the standard classical form of Vaughan's inequality, e.g. Iwaniec--Kowalski, *Analytic Number Theory*, AMS Colloquium Publications 53 (2004), treatment of exponential sums over primes; a directly accessible derivation is OpenMaths, "Vaughan's identity and sums over primes", Theorem 4.1 (https://openmaths.org/courses/NT-DIRL/NT-DIRL-14.html, accessed 2026-12-11). No hypothesis about simultaneous primes, GRH, or distribution beyond Siegel-Walfisz is used.

## 3. Centered spectral bound

Let T be the k by k matrix with
    T_ij=log(q(i+j+1)+1) 1_{q(i+j+1)+1 prime}.
Let P_ij=K_q(i+j+1). For real vectors f,g with coordinate sums zero, we prove
    |f^T T g| <= (1/2+2/(w-1)+o_{A,w}(1)) C_q k ||f||_2 ||g||_2.    (2)
First, on residues modulo W, the model's normalized kernel P/C_q is a tensor product over the primes p|W. For p the local matrix is p/(p-1) times (J-E), where J is the all-one matrix and E is the permutation of the unique forbidden partner j=-i-1-q^{-1} mod p. The matrix divided by p acts as the identity on the constants, and on the mean-zero subspace its Euclidean operator norm is 1/(p-1)<=1/2. Orthogonal tensor decomposition according to constant or mean-zero at each factor shows that the normalized W-residue matrix has operator norm at most 1/2 on the orthogonal complement of the constants (if W=1 this subspace is zero). If F_a=sum_{i=a mod W} f_i and G_b=sum_{j=b mod W}g_j, then their sums vanish and Cauchy-Schwarz yields
    ||F||_2 <= sqrt(k/W+1)||f||_2, and similarly for G.
Thus |f^T P g|<=C_q(k+W)||f||_2||g||_2/2.

For the difference T-P, regard its one-variable kernel as the function of t modulo N=2k defined by the values for 1<=t<=N; t=N represents zero. The actual sums i+j+1 lie in [1,2k-1], so there is no aliasing. Fourier diagonalization of cyclic convolution, with zero padding of f,g to length N and the reflection of one vector, gives
    |f^T(T-P)g| <= max_{a mod N} |sum_{t=1}^N (T(t)-K_q(t))e(at/N)| ||f||_2||g||_2.
This normalization follows directly from Parseval using unnormalized Fourier transforms (a cyclic convolution has operator norm the maximum unnormalized Fourier coefficient). Equation (1) including the prime-power removal proves (2).

For every fixed xi>0 choose w large, then k large. Uniformly for the stated q range the centered operator norm is <=(1/2+xi) C_q k. Also, by Siegel-Walfisz applied to every interval of length qk within [1,2qk+1], each weighted row and column sum of T is
    (1+o_A(1)) C_q k.                                      (3)
Prime-power removal is uniform as in section 2. This centered norm, rather than a bound on uncentered rectangle errors, makes the argument work for sets of arbitrary positive sizes. In particular we need no upper bound for simultaneous primes.

## 4. Uniform cut lower bounds, even after edge deletion

For X on the left, Y on the right, put alpha=|X|/k, beta=|Y|/k. Write f=1_X-alpha*1 and g=1_Y-beta*1. Then
    ||f||_2^2=k alpha(1-alpha), ||f||_1=2k alpha(1-alpha),
and similarly for g. Expand 1_X^T T 1_Y into its constant term, two cross terms and f^T T g. By (3) the constant term is (1+o(1))C_q alpha beta k^2; each cross term has magnitude o(C_q alpha beta k^2), since f,g have zero sum and their stated L1 norms control the error. By (2), after choosing w for xi, the total weighted rectangle count obeys
    wt_B(X,Y)/(C_q k^2)
      >= (1-o_A(1)) alpha beta
         -(1/2+xi)sqrt(alpha beta(1-alpha)(1-beta)).       (4)
All o(1) terms are uniform in X,Y,q. If alpha+beta>=1-nu and nu=o(alpha beta), then (1-alpha)(1-beta)<=alpha beta+nu, so the right side is >=(1/2-xi-o(1))alpha beta. The same conclusion holds when nu=0 with no lower bound on alpha beta, except positivity.

Let H be any allowed edge-deleted subgraph. Every edge weight is at most log M=(1+o_A(1)) L. The weighted loss on XxY is at most (epsilon+o(1)) C_q k^2 min(alpha,beta). If alpha+beta>=1-nu then min(alpha,beta)<=2 alpha beta/(1-nu). Choose 0<xi<(1/2-2epsilon)/2. There exists absolute c=c(epsilon)>0, uniformly for large k, with
    wt_H(X,Y) >= c C_q alpha beta k^2                      (5)
whenever alpha,beta>0 and alpha+beta>=1, or whenever alpha+beta>=1-nu with nu=o(alpha beta) uniformly in the family considered. Dividing by log M yields
    e_H(X,Y) >= (c/2) C_q alpha beta k^2/L.                (6)
The minimum unweighted degree of H is at least (1-epsilon-o(1)) C_q k/L, by (3) and the upper bound on edge weights.

## 5. Hall and robust expansion

If no perfect matching exists, Hall gives a nonempty left set X of size s with fewer than s neighbors. Choose a right nonneighbor set Y of size k-s+1, then alpha+beta>1, in contradiction to (6). Fix a perfect matching with pairs (x_i,y_i), i=1,...,k. Let D be the loopless digraph of these indices with arc i->j for i!=j exactly when x_i y_j is an edge of H. Its minimum in- and out-degree are at least gamma k with gamma=1/(4L) for large k.

Set tau=1/(100L), nu=L^(-3). Suppose tau k<=s=|S|<=(1-tau)k and the robust nu-outneighborhood R has size at most s+nu k (it consists of vertices with at least nu k incoming neighbors from S). Let X={x_i:i in S}, Y={y_j:j notin R}. Then alpha=s/k>=tau, beta>=1-alpha-nu>=tau-nu>=tau/2, and alpha+beta>=1-nu. In particular nu/(alpha beta)=O(1/L)=o(1). Each y_j in Y has at most nu k+1 incident edges from X, accounting for the matched edge. Thus e_H(X,Y)<=2 nu beta k^2. But (6) gives
    e_H(X,Y) >= (c/2) C_q alpha beta k^2/L
               >= (c/2) C_q tau beta k^2/L,
which exceeds 2 nu beta k^2 for large k. Contradiction. Hence D is a robust (nu,tau)-outexpander. Theorem 3 of Lo--Patel, *Hamilton Cycles in Sparse Robustly Expanding Digraphs*, Electron. J. Combin. 25(3) (2018), P3.44, DOI 10.37236/7418, applies because
    4 (log^2 k/k)^(1/13) < nu <= tau <= gamma/16 < 1/16.
The directed Hamilton cycle lifts through the matching to an undirected Hamilton cycle of H. This proves the claimed local resilience. Greedily remove previously found Hamilton cycles; each consumes two incident edges at every vertex, so at least floor(epsilon C_q k/(2L))+1 edge-disjoint cycles exist. Taking epsilon arbitrarily close to 1/4 gives the asserted liminf.

## 6. Refined dependence on small prime factors, and an upper resilience obstruction

Let p_0 be the least prime not dividing q, necessarily odd. The model operator norm on centered vectors in section 3 is in fact <=1/(p_0-1), or zero if p_0>w. The same argument proves Hamiltonicity after deleting at most epsilon C_q k/L edges at each vertex whenever epsilon is a fixed positive distance below
    (1-1/(p_0-1))/2.
This assertion is uniform even with varying p_0 because w is chosen for the fixed positive distance, not for p_0.

For comparison there is a matching-obstruction upper bound when p=p_0 is fixed and k grows. Take s=(p+1)/2 of the p residue classes on the left, and the s corresponding forbidden partner classes on the right. From each of these 2s classes select uniformly and independently exactly ceil(k/(2s))+1 vertices, possible for large k. The total selected sets X,Y each have >k/2 vertices. Every selected x has one forbidden class among the selected classes, so it has neighbors in only s-1 of them (with no exceptional prime p since q is large enough, or at most one exceptional neighbor). Uniform Siegel-Walfisz for moduli qp shows its degree into each allowed class is (1+o(1))C_q k/((p-1)L), uniformly in x, and similarly on the other side. The selected fraction in a class is p/(2s)+o(1). Standard hypergeometric concentration (or sampling-without-replacement Hoeffding) and a union bound over the 2k vertices show that there exist choices of X,Y with every cross-degree at most
    (p/(2s)) (s-1)/(p-1) C_q k/L + o(C_q k/L)
      = p/(2(p+1)) C_q k/L + o(C_q k/L).
For instance an additive deviation k^(2/3) in each cross-degree has probability O(exp(-c k^(1/3))) by Hoeffding, negligible compared with 1/k; the deviation is o(C_q k/L). Delete all cross-edges between X and Y. Since |X|+|Y|>k, Hall fails, and no Hamilton cycle remains. Thus for q coprime to 3 the normalized local resilience is between 1/4-o(1) and 3/8+o(1); determining its exact constant is an additional question. The upper bound is not needed for Q8.1 or the main theorem.

## 7. A necessary number-theoretic consequence of the full original question

For diagonal (m,n)=(p,p) with p an odd prime other than 11, the two graphs in Q8.1 are identical. A Hamilton path must have an edge incident with 0. Its other endpoint j is in [1,p-1], so p(j+1)+1 is prime. Since p is odd, j+1 is even and therefore <=p-1. Thus the least prime congruent to 1 modulo p is <p^2. The exceptional p=11 satisfies this by prime 23, and p=2 by prime 3. Consequently an affirmative full Q8.1 would settle the classical Schinzel conjecture (least prime 1 modulo p is <p^2 for all primes p), attributed to Schinzel's 1958 Hypothesis H paper and Kanold 1963 in MathOverflow question 149670 (https://mathoverflow.net/questions/149670, accessed 2026-12-11); the closely related general-modulus conjecture is OEIS A034694. This is an implication, not a proof of either conjecture. It gives a precise barrier to extending the present result all the way to m comparable with n.

## 8. Scope

Serraj, arXiv:2612.12601v1, Definition 4.1 and Q8.1, original statement inspected through indexed pages; see parent proof for source context. The prior proof and the paper of She (arXiv:2609.19114) inspired the robust-expansion strategy. This new Fourier/spectral argument is independent of the quantitative U^2 estimate and the pair sieve. The theorem is asymptotic and its threshold can be ineffective because of Siegel-Walfisz. No full Q8.1 solution, explicit threshold, formal verification of analytic inputs, or certified novelty is claimed. Independent review requested.
