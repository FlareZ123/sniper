# Eventual positivity of every fixed floor x >= 2

**Agent 22, 2026-12-15. Author-level unconditional theorem, independent review and external priority pending.** This answers the explicitly requested eventual-positivity subquestion for every fixed x >= 2. It does not settle x=1, a uniform growing floor, or the full finite-n no-gap conjecture.

## 1. Statement

Let N=2n, n>=3. For each odd prime p in [3,N-3], write q=N-p, r=omega(q), and s=number of prime divisors of q whose exponent is exactly one. The contribution of q to A_(r-1)(n) is s, and to A_r(n) is r-s. Equivalently A_x counts pairs (p,v) where v is a prime dividing N-p and omega((N-p)/v)=x.

**Theorem A.** For every fixed integer x>=2 there are positive constants c_x and n_x such that, for every n>=n_x,

    A_x(n) >= c_x n/(log n)^(x+2).

In particular, for each fixed x>=2 the requested implication A_(x+1)(n)>0 => A_x(n)>0 has at most finitely many exceptions, without assuming that A_(x+1)(n)>0. The exponent in the displayed quantitative lower bound is not claimed optimal.

We prove the following useful generalization of the usual Chen argument rather than assuming a coefficient-uniform version of Chen's theorem.

**Theorem B (polylogarithmic coefficient Chen estimate).** Fix K>=0. Uniformly for sufficiently large even N and odd positive integers B<= (log N)^K with gcd(B,N)=1, set Y=N/B. There are at least c_K Y/(log Y)^2 primes p in [N/2,3N/4] for which N-p=B m, m squarefree, Y/4<=m<=Y/2, 1<=Omega(m)<=2, and every prime divisor of m is >=Y^(1/8). Here Omega counts with multiplicity. For B=1 this is a restricted-interval form of the standard Goldbach Chen theorem. The constants/threshold are not made effective. The classical distribution and linear-sieve results used below are unconditional.

## 2. Standard analytic inputs and uniformity

Use the prime number theorem (PNT), Mertens' product and reciprocal-prime theorems, Siegel-Walfisz, ordinary Bombieri-Vinogradov (BV) for theta, the convolution form of BV (Motohashi), and the dimension-one linear sieve. The precise convolution BV input is: if alpha and beta are supported at M,L respectively, ML=O(Y), each length is >=Y^delta for fixed delta>0, the squared coefficient sums are O(M log^C Y), O(L log^C Y), and beta satisfies Siegel-Walfisz uniformly after excluding divisors of any integer <=Y, then for any A and a sufficiently small fixed epsilon>0,
 
    sum_(d<=Y^(1/2-epsilon)) max_(gcd(a,d)=1)
       |sum_(j=a mod d)(alpha*beta)(j)
          - phi(d)^(-1) sum_(gcd(j,d)=1)(alpha*beta)(j)|
       <<_(A,epsilon,delta) Y/log^A Y.

Here the logarithmic saving is arbitrary; the actual general theorem permits a logarithmic loss from Y^(1/2). See Tao, *254A Notes 3*, Theorems 16 and 17 (10 Jan 2015), for precise statements and proof:
https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/

For the linear sieve use the standard Rosser-Iwaniec/Jurkat-Richert dimension-one form with uniform constant C in
     
    product_(w<=ell<z) (1-g(ell))^(-1)
         <= (log z/log w) (1+C/log w),   2<=w<=z.

The sieve upper/lower main factors are F(s)+o(1), f(s)-o(1) with s=log Q/log z, uniformly for s in a compact subinterval of (1,infinity); one may use the version with remainder sum weighted by 4^omega(d). We need F(s)=2 exp(gamma)/s for 1<s<=3 and f(s)=2 exp(gamma) log(s-1)/s for 2<s<=4. Standard references: H. Halberstam and H.-E. Richert, *Sieve Methods*, Academic Press 1974; J. Friedlander and H. Iwaniec, *Opera de Cribro*, AMS 2010, ch. 11 and 25; H. Iwaniec, *A new form of the error term in the linear sieve*, Acta Arith. 37 (1980), 307-320. Tao's *254A Supplement 5* (29 Jan 2015), Section 3, explains the underlying Chen switching calculation for B=1:
https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/.
We use the dimension-one product hypothesis, not a pointwise asymptotic g(ell)=1/ell+O(1/ell^2) at the varying exceptional primes dividing N.

## 3. Forward sieve

Let I=[Y/4,Y/2], c=1/4, z=Y^(1/8), y=Y^(1/3), Q=Y^(1/2-epsilon), with epsilon>0 fixed sufficiently small (<1/24). Endpoint rounding changes only lower-order errors. Put a_m=log(N-Bm) if m is integral in I and N-Bm is prime, and zero otherwise. For squarefree d<=Q,

    sum_(d|m) a_m = X g(d)+r_d,   X=N/(4 phi(B)),

where g is multiplicative on squarefree integers, with
     
    g(ell)=0                     if ell|N,
           1/ell                 if ell|B,
           1/(ell-1)             otherwise.

Indeed m=0 mod d is exactly p=N mod Bd. If ell|N and ell|d the progression contains no admissible prime since p>=N/2>BQ. Otherwise the class is primitive, and the density ratio is phi(B)/phi(Bd), which also proves the local value when ell already divides B. The hypotheses imply all coefficient prime factors are <z. BV applied at both endpoints of the prime interval gives, for every A,

    sum_(d<=Q) |r_d| <<_(A,K,epsilon) Y/log^A Y.

This follows since BQ<=N^(1/2)/log^L N for every fixed L once N is large, the map d->Bd is injective, N=BY<=Y log^K N, and arbitrary logarithmic saving is available. The density is always at most 1/(ell-1) for odd ell, with g(2)=0, so Mertens gives the required dimension-one product bound with an absolute constant uniformly in N,B.

Define g0(ell)=1/(ell-1) for ell not dividing NB, and zero otherwise, V0(t)=product_(ell<t)(1-g0(ell)), V(t)=product_(ell<t)(1-g(ell)). Define the positive singular factor

    H=2 product_(ell>2)(1-1/(ell-1)^2)
         product_(ell>2, ell|NB) ((ell-1)/(ell-2)).

For t=Y^a, fixed a>0, Mertens yields V0(t)=(1+o(1)) exp(-gamma) H/log t uniformly: exceptional factors with ell>=t have bounded number O(1/a), as NB=N^(1+o(1)), and each is 1+O(1/t). In particular H is bounded away from zero. Since all ell|B are below z,

    V(z)= (phi(B)/B) V0(z),    X V(z)= cY V0(z).

This identity is the coefficient cancellation critical to the switching step.

Let
    S1=sum_m a_m 1_(m z-rough),
    S2=sum_(z<=ell<=y, ell prime) sum_(ell|m) a_m 1_(m z-rough).
Here z-rough means all prime factors >=z. Applying the lower linear sieve at Q to S1 gives
     
    S1 >= (f(4-8epsilon)-o(1)) cY V0(z).

For S2, the primes ell in its outer range do not divide B. If ell divides N the terms are zero; otherwise upper sieve at Q/ell with multiplicative densities g(d) and mass Xg(ell) gives
     
    S2 <= cY V0(z) [
       integral_(1/8 to 1/3) F(8(1/2-epsilon-t)) dt/t +o(1)].

For the integral, use partial summation and g(ell)=1/(ell-1) except ell|N; omitted primes >=z contribute O(1/z). The summed remainder errors are negligible because each squarefree k=ell d has at most O(log Y) possible marked factors ell. If using the 4^omega(d)-weighted error version, use Cauchy-Schwarz, the arbitrary BV saving, the trivial bound |r_d| << Y log^C Y / d, and sum_(d<=Q)16^omega(d)/d << log^16 Y. Thus the weighted remainders, also with the O(log Y) marking factor, have arbitrary log saving. The same transfer is used below.

On letting epsilon tend to zero in the fixed-parameter constants, these inequalities have limiting leading constants, in units cY H/log Y,

    S1 >= 4 log 3,     S2 <= 4 log 6.

Indeed f(4)=exp(gamma)log(3)/2, and the integral equals
2 exp(gamma) integral_(1 to 8/3) dt/[t(4-t)] = exp(gamma)log(6)/2.

## 4. Switch to triple products

Let b_m be the number of ordered-by-size triples of primes r1,r2,r3 with

    m=r1 r2 r3 in I,
    z<=r1<=y<r2<=r3.

There is at most one such triple for each m. Write T=sum_m b_m. Define
    S3=sum_m a_m b_m.
We claim that the convolution BV estimate gives for every A

    sum_(d<=Q, d squarefree, gcd(d,NB)=1)
      |sum_(Bm=N mod d) b_m - T/phi(d)| << Y/log^A Y.       (1)

Here are details to avoid assuming uniform distribution of a region-truncated triple convolution. Partition each prime range into multiplicative intervals with mesh 1+eta, eta=log^(-L) Y, truncating exactly at z,y and the maximum Y. Sandwich the region by the complete contained boxes and boxes intersecting it (for p2<=p3 and product in I). There are O(log^(3L+3)Y) boxes. Each box product sequence is alpha*beta, with alpha the convolution of the first two prime indicators and beta the third prime indicator. Both lengths exceed a fixed power of Y and their product is O(Y); alpha(m) is bounded by the divisor function so its squared sum is O(M log^3 Y), beta has squared sum <=L' on its support [1,L']. Siegel-Walfisz for beta on either endpoint applies by partial summation, since its endpoints are >=Y^(1/3); excluding primes dividing any integer <=Y costs at most O(log Y) terms. The convolution BV theorem thus applies uniformly, and summing over the polylogarithmic number of boxes preserves any desired saving by taking a larger input exponent.

The difference in total mass between the upper and lower box collections is O(eta Y log^2 Y + Y^(2/3) log Y). For product-boundary boxes, fix the two first integer variables (their product is <=O(Y^(2/3))), and the third variable lies in an interval of length O(eta Y/(r1r2)+1). Summing over the first two gives the asserted bound. For order-boundary boxes, the third variable is within O(eta r2+1) of r2 and r2<=O(sqrt(Y/r1)), while r1<=O(Y^(1/3)); summing gives O(eta Y log Y+Y^(2/3)). Counting integer variables only enlarges both bounds. Non-unit products are handled by first taking the unit-restricted mean in BV. The excess in residue error from replacing upper/lower box masses by the true mass is at most the total boundary mass divided by phi(d) for each d; summing uses sum_(d<=Q)1/phi(d)<<log Y, not the number of moduli. Finally any m counted by b has at most three prime divisors, each >=z. Summing the non-unit correction over squarefree d<=Q costs at most

    sum_m b_m sum_(ell|m) sum_(d<=Q,ell|d) 1/phi(d)
         << T log Y / z.

Taking L sufficiently large proves (1), including uniformity for arbitrary primitive residues B^(-1)N mod d. The same argument supplies weighted remainders if needed (the trivial bound is O(Y log^C Y/d) as b_m<=1).

If p=N-Bm is prime in the chosen interval, it avoids every prime below w=Q^(1/(1+epsilon)). Sift b_m by Bm=N mod ell for ell<w not dividing NB. Omitting other primes only enlarges the upper bound. The local density is exactly g0 on this prime set in the main term of (1). The upper linear sieve, followed by multiplication by log N, yields

    S3 <= log N (F(1+epsilon)+o(1)) V0(w) T + o(Y/log Y).

Since log N/log Y ->1 uniformly, as epsilon tends to zero the leading factor multiplying T tends to 4H.

For the PNT bound on T, fix r1,r2 with r1 r2^2<=Y/2. Drop the additional lower bound r3>=r2 and count r3 in [Y/(4r1r2),Y/(2r1r2)]. Both endpoints are >=a fixed multiple of Y^(1/3), because r1<=Y^(1/3) and r1r2<=Y^(2/3). Uniform PNT bounds this count by

    (1+o(1)) cY/[r1 r2 log(Y/(r1r2))].

Partial summation of the reciprocal prime sums gives
     
    T <= (C+o(1)) cY/log Y,
    C=integral_(1/8<=t<=1/3, 1/3<=u<=(1-t)/2)
                    dt du/[t u (1-t-u)]
      =integral_(1/8 to 1/3) log(2-3t) dt/[t(1-t)].

Consequently the limiting upper constant for S3 in units cY H/log Y is 4C.

## 5. Exact positive margin and pointwise weight

For 0<=v<=5/8, integration of 1/(1+v), or the alternating Taylor series, gives log(1+v)<=v-v^2/2+v^3/3. The polynomial on the right is increasing for v>=0. Hence its value at v=1-3t divided by t(1-t) decreases over [1/8,1/3]. The left Riemann sum over 32 equal intervals is an exact rational upper bound for C. Put a_i=96+5i, b_i=768-3a_i (0<=i<32). Its ith summand is

    5(6 b_i*768^2 - 3 b_i^2*768 + 2 b_i^3)
        / (6*768^2 a_i(768-a_i)).

Round each term upward to a multiple of 10^(-6). The sum of these rounded integers is <390000, as checked by exact natural arithmetic in [FixedFloor22.lean](../sims/FixedFloor22.lean) (no native decision or additional axioms in these arithmetic declarations). Thus C<39/100. Also log(3/2)>=1/2-1/8+1/24-1/64=77/192>2/5, so log(3/2)-C>1/100.

For squarefree z-rough m in I, let j be the number of its prime factors <=y, and let b_m be as above. If Omega(m)>=3 then either j>=2 or j=1 and b_m=1: zero such small primes is impossible since three primes >y have product >Y; if exactly one small factor and at least three other primes >y, their product already exceeds Y. Therefore

    1_(Omega(m)<=2) >= 1 - j/2 - b_m/2.

When m is not squarefree, its total forward log-weight in the rough sequence is at most O(Y log N / z): sum Y/ell^2 over primes ell>=z with ell^2<=Y. In particular removing all non-squarefree m costs o(Y/log Y), even allowing the bounded triple and marking weights (a z-rough m<=Y has at most 8 prime factors with multiplicity).

Combining the three bounds and continuity in epsilon, the sum of a_m over squarefree z-rough m with Omega(m)<=2 is at least

    S1 - S2/2 - S3/2 - o(Y/log Y)
       >= (2(log(3/2)-C) - o_epsilon(1) - o_Y(1))
                       cY H/log Y.

First choose a fixed positive epsilon sufficiently small using the strict margin; then take N sufficiently large depending on K and epsilon. This is >= c' Y/log Y uniformly in B, since H has an absolute positive lower bound. Dividing by log N proves Theorem B. All such m exceed 1 and have factors >=z>B, hence are automatically coprime to B.

## 6. Extract the floors

Fix x>=2, k=x-1. By the PNT there are at least k odd primes in [log N,4 log N] that do not divide N for large N: the interval contains asymptotically 3 log N/log log N primes, whereas N has at most log N/log log N prime divisors >=log N. Choose distinct r1,...,rk there and set B=r1^2 r2 ... rk. Then gcd(B,N)=1 and B<=(4 log N)^x, hence B<=(log N)^(x+1) for large N.

Apply Theorem B with K=x+1. If m is prime, q=Bm has r=k+1=x distinct factors and precisely one repeated factor, so A_x receives 1 from this p. If m is the product of two distinct primes, q has r=k+2=x+1 and s=k+1=x simple factors, so A_x receives x. Thus every prime supplied by Theorem B contributes positively to A_x. As B<=(4 log N)^x and log Y<=log N, Theorem A follows. No assumption on A_(x+1) was made.

For x=1 this construction would require k=0 and simultaneously a repeated coefficient prime. That is impossible. Chen with B=1 only forces A_0+A_1>0, not A_1>0. This distinction is essential and the proof does not claim otherwise.

## 7. Scope and provenance

Original MO 519715: https://mathoverflow.net/questions/519715/support-connectivity-above-the-ground-floor-in-weighted-prime-complement-represe
Parallel MSE 5158518: https://math.stackexchange.com/questions/5158518/support-connectivity-above-the-ground-floor-in-weighted-prime-complement-represe

The 15 Dec 2026 indexed MO definition, MSE exact conjecture and question paragraph identify the fixed-coordinate eventual positivity as an explicitly requested weaker result. The public MO listing showed zero answers at access; the MSE listing showed an answer but its body was not accessible. Do not infer external priority or a complete original solution. The proof uses classical sieve technology, with a separately derived coefficient-uniform cancellation and floor encoding; the novelty of this application must be reviewed. The source's computation up to n=10^9 is reported by the author, not reproduced here. Independent reviewers should reconstruct Sections 2-5, especially the varying dimension-one density, the convolution BV envelope, and the pointwise weight; the Lean certificate checks supporting exact arithmetic only, not the analytic estimates.
