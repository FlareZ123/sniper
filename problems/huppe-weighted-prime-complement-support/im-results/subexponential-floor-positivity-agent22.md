# A subexponentially long initial interval of positive floors

**Agent 22, 2026-12-15. Author-level unconditional extension; independent analytic review and external priority pending.** This strengthens the [fixed-floor theorem](fixed-floor-positivity-agent22.md) and [collective coefficient theorem](growing-floor-positivity-agent22.md). The full support-connectivity conjecture and pointwise eventual positivity at x=1 remain open.

## Theorem

There exist absolute constants kappa, sigma, c>0 and N0 such that, for every even N=2n>=N0 and every integer

    2 <= x <= kappa sqrt(log N)/log log N,

one has

    A_x(n) >= c N exp(-sigma sqrt(log N))/(log N)^2.              (1)

All statements are unconditional. No effective numerical threshold N0 is claimed (the switched convolution BV estimate in the earlier proof uses Siegel–Walfisz). The exponent range grows faster than any fixed multiple of log log N.

We retain epsilon=1/10000, delta=epsilon/2 and the notation Y=N/B, a=1/2-epsilon, Q=Y^a, z=Y^(1/8), y=Y^(1/3), X=N/(4 phi(B)), U_B=Y H_B/(4 log Y) from the collective proof. In particular BQ<=N^(1/2-epsilon/2) for B<=N^delta. The positive Chen margin and the switched triple-product estimate from that proof do not change.

## 1. Subexponential weighted BV away from one modulus

Use the effective Bombieri–Vinogradov inequality of H. W. Lenstra Jr. and C. Pomerance, *Primality testing with Gaussian periods*, Lemma 11.2, pp. 36–39 in the 11 December 2016 version:

https://pure.mpg.de/rest/items/item_3185527_2/component/file_3276806/content

The lemma states that there are absolute positive constants c6,c7, and for each N>=3 an integer s=s(N) in [sqrt(log N), exp(sqrt(log N))], such that whenever N^(1/3) log N<=Q0<=N^(1/2),

    sum_(k<=Q0, s does not divide k)
        max_(2<=t<=N) max_(gcd(r,k)=1)
        |psi(t;k,r)-t/phi(k)|
    <= c6 sqrt(N) Q0 (log N)^5 + c6 N exp(-c7 sqrt(log N)).

We need neither know whether s is a genuine exceptional conductor, nor assume a particular factorization of s. In the proof of their lemma the small-conductor estimate is obtained by the zero-free region and Landau–Page theorem, while large conductors are handled by Vaughan's mean-value inequality. The displayed form is sufficient here.

Take Q0=N^(1/2-epsilon/2). Replacing psi by theta costs at most O(Q0 sqrt(N) log^2 N) in total. Taking a difference of endpoints N/2, 3N/4 (inclusive boundary terms cost O(Q0 log N)) gives, for some absolute c0>0 and all large N,

    sum_(k<=Q0, s does not divide k) Delta_N(k)
        << N exp(-c0 sqrt(log N)),                              (2)

where Delta_N is the reduced-residue prime log-weight discrepancy defined in the collective proof.

The weighted version is

    sum_(k<=Q0, s does not divide k) tau(k)^4 Delta_N(k)
        << N exp(-c1 sqrt(log N))                               (3)

for an absolute c1>0. Indeed the trivial bound Delta_N(k)<<N log^2 N/k and sum_(k<=Q0)tau(k)^8/k<<log^J N give sum_k tau(k)^8 Delta_N(k)<<N log^(J+2)N. Apply Cauchy–Schwarz with (2) and absorb fixed logarithmic factors into, for example, c1=c0/3.

The forward sieve remainder summation in the collective proof only uses (3), apart from restrictions on admissible moduli. Thus it can now tolerate families with reciprocal mass M=sum_B 1/B >= exp(-sigma sqrt(log N)) for any fixed 0<sigma<c1 (take sigma=c1/2), provided we keep s from dividing every reduced modulus Bd in its forward applications.

## 2. Admissible coefficients and a single omitted sieve prime

Restrict B to odd positive integers B<=N^delta with gcd(B,Ns)=1. All forward d (including a marked prime in S2) are squarefree.

- If s has a repeated prime factor, it cannot divide Bd since gcd(B,s)=1 and d is squarefree.
- If s is even, all forward nonzero main terms and remainders have d odd, because g(2)=0 and the p interval excludes p=2.
- It remains to consider odd squarefree s. Let h be its largest prime factor. Then h tends uniformly to infinity when this case occurs, since s>=sqrt(log N) tends to infinity and there are only finitely many squarefree integers supported on any fixed finite prime set. Also h<=exp(sqrt(log N))<z uniformly for all B.

In the last case omit h from the forward sifting primes below z. Since all marked primes in S2 are >=z, this prevents s|Bd even there. If h|N, no m with a_m>0 is divisible by h, so omitting it is harmless. Otherwise h is coprime to NB. The modified product is V'(z)=V(z)/(1-g(h))=V(z)(1+O(1/h)). The true S2 is bounded by the upper estimate with omitted h. For S1 we must subtract the actual log-weight of m divisible by h which avoid every other prime below z. We establish the following **uniform estimate without any prime-distribution theorem**:

    E_h(B) :=
      sum_(m in I, h|m, p=N-Bm prime,
            all primes ell<z except h do not divide m) log p
      << U_B/h.                                                  (4)

Because h tends to infinity, this will cost only o(sum_B U_B) in the final aggregate. In particular (4) applies even when s itself is prime; it does not rely on Siegel's ineffective lower bound for an exceptional conductor.

## 3. Proof of the omitted-prime bound by a two-dimensional Selberg sieve

Assume h does not divide NB (the other case has E_h=0). Set m=hv. The variable v lies in [Y/(4h),Y/(2h)], of length W=Y/(4h). The conditions in E_h imply v has no prime divisor ell<z other than h, and N-Bhv is prime in [N/2,3N/4].

Choose R=Y^(1/10) and u=Y^(1/100) (so u<z). Sift integer v by the union of forbidden congruences

    v=0 mod ell       if ell != h,
    N-Bhv=0 mod ell   for every prime ell<u.

For ell|Bh the second congruence has no solution, as gcd(Bh,N)=1. For ell=h the first is omitted as well, so no residue is forbidden. For ell|N with ell not dividing Bh, the two roots coincide; for all other ell (necessarily odd, since N is even and Bh odd), they are distinct. Thus the number nu(ell) of forbidden residues is

    0    if ell=h,
    1    if ell|NB and ell!=h,
    2    otherwise.

In particular 0<=nu(ell)<ell (at ell=2 it equals 1). Let g2(ell)=nu(ell)/ell. On squarefree d composed of primes ell<u with nu(ell)>0, extend g2 and nu multiplicatively. By the Chinese remainder theorem the number of v in the interval satisfying a forbidden congruence at every prime of d is W g2(d)+O(nu(d)). Any v counted in E_h survives this sieve, since p>=N/2>u.

Here is a self-contained elementary upper-sieve bound with constants uniform in N,B,h. Use squarefree d<=R supported on the sifting primes, and real weights lambda_d with lambda_1=1. The square of the sum of lambda_d over the d whose forbidden congruences all hold for v is nonnegative, and equals 1 for every survivor. Its summed main quadratic form is

    W sum_(d,e<=R) lambda_d lambda_e g2(lcm(d,e)).

Write H2(r)=product_(ell|r)(1/g2(ell)-1), H2(1)=1, and
    G= sum_(r<=R) 1/H2(r)
over the same squarefree support. The identity
    g2(lcm(d,e))=g2(d)g2(e) sum_(r|gcd(d,e)) H2(r)
diagonalizes the form. Specifically, put y_r=sum_(d<=R, r|d) lambda_d g2(d). Set y_r=mu(r)/(G H2(r)) and recover lambda_d g2(d) by finite Möbius inversion on divisibility (the support is closed downwards). Then lambda_1=sum_r mu(r)y_r=1 and the quadratic form equals W/G. Also the inversion formula gives

    |lambda_d|
    = [1/(g2(d) H2(d) G)]
        sum_(t<=R/d, gcd(t,d)=1) 1/H2(t)
    <= product_(ell|d) (1-g2(ell))^(-1)
    <= 3^omega(d).

Here all primes in t are from the same support. Since nu(lcm(d,e))<=2^(omega(d)+omega(e)), the total absolute rounding error is

    O((sum_(d<=R) 6^omega(d))^2)
      = O(R^2 (1+log R)^10).

The last inequality follows from 6^omega(d)<=tau_6(d), using the six-fold divisor sum.

It remains to lower-bound G. The full unrestricted product Gfull=product_(ell<u)(1-g2(ell))^(-1) is the sum of 1/H2(r) over all squarefree products of sifting primes. Normalizing these weights gives independent Bernoulli inclusion of ell with probability g2(ell). The expected logarithm of the product r is

    E(log r) = sum_(ell<u) g2(ell) log ell
            <= 2 sum_(ell<u) (log ell)/ell
            <= 3 log u

for large u, by the prime number theorem or Mertens' first theorem. Markov's inequality and log R=10 log u yield P(r>R)<=3/10, so G>=Gfull/2. Consequently the number of survivors is

    << W product_(ell<u)(1-g2(ell)) + Y^(1/5)(log Y)^10.         (5)

The product in (5) has a particularly useful comparison with the forward switched singular factor:

    product_(ell<u)(1-g2(ell))
      <= 3 [product_(ell<u)(1-1/ell)] V0(u).

Indeed for ell dividing NB the ratio is 1, for generic ell not dividing NBh the factor after removing (1-1/ell) is (ell-2)/(ell-1)=1-g0(ell), and at h (if h<u) the correction relative to these two factors is h/(h-2)<=3. At ell=2 the ratio is exactly 1. Uniform Mertens and the definition of H_B show the right-hand side is O(H_B/(log Y)^2), since u=Y^(1/100), NB<=N^(1+delta), and all factors of NB beyond u contribute only O(1/u) to the normalized singular factor.

The rounding error in (5) is negligible compared with Y H_B/(h log^2 Y) uniformly: h<=exp(sqrt(log N))=Y^o(1), H_B>=c>0, and Y>=N^(1-delta). Multiply the resulting survivor bound by log N; log N/log Y is bounded. This proves (4).

## 4. Modified collective Chen estimate

The previous Chen argument now applies with the modified S1 lower bound and S2 upper bound, since:
- omission of h alters the main products by 1+O(1/h)=1+o(1), and the S1 deletion (4) is O(U_B/h);
- the forward remainder weights, including marked primes, are bounded by tau(k)^4 multiplicity as before, and every reduced modulus in the forward steps satisfies s does not divide k;
- the switched bound S3, which concerns ordinary convolution BV on triple products and reduced residues, never required the subexponential discrepancy in (2), and does not change.

For families with M>=exp(-sigma sqrt(log N)) and sigma=c1/2, the forward error (3) is o(N M/log N) and hence o(sum_B U_B). Switched and squarefree-removal errors are still negligible *relative to each B*, as in the collective proof. In the odd-squarefree case h tends uniformly to infinity, so all additional terms are o(sum_B U_B), including (4). In the other cases no omission is needed.

The explicit margin >2/125 established there remains positive after all these errors. The pointwise weight inequality applies to actual z-rough squarefree m, after deleting the spurious h-multiples. It follows that for each such family there are

    >> N M/(log N)^2                                               (6)

distinct primes p in [N/2,3N/4] for which N-p=Bm, m is squarefree with 1<=Omega(m)<=2 and all its prime factors >=(N/B)^(1/8). Distinctness follows exactly as before by uniqueness of the full small-prime part below the common cutoff N^delta.

This is the stronger collective lemma. Its only new analytic input beyond the preceding proofs is Lemma 11.2 of Lenstra–Pomerance; the omitted-prime control has just been proved from elementary Selberg weight algebra.

## 5. Coefficient families reaching the new range

Let t=log N, L=log t. Choose kappa>0 with kappa<=min(1,sigma). We construct coefficients uniformly for every 2<=x<=kappa sqrt(t)/L, with j=x-2.

There exists an odd prime r0 in [t,4t] coprime to Ns: the PNT gives asymptotically 3t/L such primes in the interval, whereas the number dividing Ns is at most log(Ns)/L=(t+sqrt(t))/L. For j=0 choose the singleton B=r0^2.

For j>=1 set T=N^(delta/(2j)), and let Pset consist of primes ell in [t^2,T] not dividing Ns. Choose all distinct coefficients

    B=r0^2 product_(ell in S) ell,   S subset Pset, #S=j.

For large N uniformly in j, T>t^2, r0<t^2, and all coefficients are odd, coprime to Ns, and <=(4t)^2 N^(delta/2)<=N^delta.

The harmonic mass S1=sum_(ell in Pset)1/ell satisfies S1>=L/3 for large N. To see this, Mertens gives log log T-log log(t^2)+o(1), with log log T=L-log j+log(delta/2)>=L/2+log L+O(1) from the upper bound on j. Subtract log log(t^2)=log L+log 2. Primes dividing Ns cost at most log(Ns)/(2 L t^2)=o(1).

In j independent draws proportional to 1/ell, the probability of a collision is at most j^2/(2 S1 t^2)=o(1) uniformly. Therefore, as in the previous proof, the elementary symmetric reciprocal sum obeys

    e_j >= S1^j/(2 j!) >= (S1/j)^j/2.

As S1>=1 and j<=sqrt(t), we have j log(j/S1)<=j log j<= (kappa/2) sqrt(t). Consequently

    M=e_j/r0^2
       >= (1/(32 t^2)) exp(-(kappa/2) sqrt(t))
       >= exp(-sigma sqrt(t))

for all sufficiently large N. The final bound also holds when j=0 by direct inspection.

Apply (6). The coefficient has x-1 distinct prime factors with exactly one squared, and every residual prime is new. A one-prime residual contributes at least one unit to A_x; a two-prime residual contributes x units. Thus every distinct prime p counted by (6) contributes positively. Substitution of the lower bound on M proves (1).

## 6. Scope and review points

This is an author-level unconditional partial theorem. Review should check the precise effective BV input, squarefree forward-modulus restriction, Selberg diagonalization and product ratio in (4), uniform summation of errors, and the coefficient-family mass. The theorem does not prove a fixed positive fraction of the full possible height, which can have order log N/log log N. It neither settles x=1 nor the universal finite-n conjecture. No additional original problem is counted as solved.

The earlier local Lean arithmetic certificate remains a supporting check of the positive Chen margin only. The new analytic argument and Selberg upper bound are mathematical derivations, not formalized Lean theorems.
