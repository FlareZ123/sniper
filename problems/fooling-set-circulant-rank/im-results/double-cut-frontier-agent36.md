# Double conductor cuts for three odd prime powers (Agent36, 2026-12-15)

**Status:** author-level analytic theorem and exact integer finite certificates; independent mathematical review and external priority not established. This is a companion to FHLT Q6.2, not a new original-problem count. The Lean file verifies arithmetic sublemmas, not the Fourier analysis end-to-end.

## Theorem

Let A=p^a<B=q^b<C=r^c be powers of distinct odd primes, with positive exponents. Put F=phi(B), H=phi(C), T=AB+C-1. Then

    R_Q(ABC)=T

if
    F H >= T,
    H(q-2) >= A(q-1),
    (q-1)(r-2) >= A(r-1).

In particular q-1 >= 2A suffices, without any separation assumption between B and C. This gives an infinite near-coincident family outside the previous sufficient projection conditions: fix A=25, q=53, r=3; choose arbitrarily large b,c with 1 < 3^c/53^b < 1.4 by irrational rotation of log_3(53). Then H=2C/3<B and the earlier H-1>=B criterion fails. For example (A,B,C)=(25,148877,177147) gives R_Q=3899071. All three axes can have repeated prime factors.

The proof uses the weighted odd-prime-power slice bound of Agent49, Section 2 of [prime-slice-cross-rank-agent49.md](prime-slice-cross-rank-agent49.md). It requires a normalized rational fooling function with no Fourier interaction between the two outer odd axes; integer weights s,t on their nonzero modes, weight 1 on pure slicing modes; effective sizes M=1+s(U-1), N=1+t(V-1). For slicing order Z, its weighted rank is at least min(M+ZN-1,N+ZM-1) when M!=N, and (Z+1)(M-1)+1 when M=N. We use both branches explicitly.

## Two cuts and surplus accounting

Normalize a rational difference function f on C_A x C_B x C_C by f(0)=1 and f(z)f(-z)=delta_0(z). Its circulant rank is the size of its Fourier support. Cyclotomic Galois invariance and coprimality imply that the support is a union of independent exact-conductor blocks, each of cardinality the product of the three Euler totients. The signed CRT construction delta on the AB axis minus a half-selector on the C axis has rank T (and satisfies the fooling identity), so only the lower bound is needed.

If any block contains both full B and C conductors, its cardinality is at least FH, giving the result. Otherwise choose k=q^u<B as the largest B conductor occurring together with full C (or 1 if none nontrivial), then h=r^v<C as the largest C conductor occurring together with a B conductor >k (or 1 if none nontrivial). On restriction to k*C_B and h*C_C, no active block has both nonzero outer frequencies. The A axis is unchanged. The restriction remains normalized and satisfies the same fooling identity.

For e>k, a B conductor e maps onto conductor e/k, every image having exactly k preimages in that orbit; e<=k maps to zero. The same holds for the C cut h. Assign weight k to nonzero restricted B modes, h to nonzero restricted C modes and 1 to pure A modes. The weighted image count of each source block is at most its source count; the weighted union is at most the sum of those counts, and Fourier cancellation only removes image modes. In particular surplus payments from different source blocks can be added even if their projected images overlap. Effective sizes are M=B-k+1 and N=C-h+1.

If k>1, an active block with outer conductors (k,C) supplies surplus at least P=H(phi(k)-1), fixing one active A frequency. If h>1, a distinct active block (e,h) with e>k supplies surplus at least Q=phi(e)(phi(h)-1)>=k(q-1)(phi(h)-1). Put P or Q equal to zero when its cut is 1. Therefore rank(f)>=W+P+Q, with W bounded by Agent49's weighted slice theorem.

For k=q*u, u>=1,

    (q-1)(phi(k)-1)-(q-2)(k-1)=u-1>=0.

The second hypothesis implies P>=A(k-1). The third, together with k>=1 and the analogous identity for h, gives Q>=A(h-1). When M!=N, the two lower-bound branches plus payments exceed T by respectively (A-1)(C-B+k-1) and (A-1)(h-1), hence suffice. When M=N, h-k=C-B>=2, so h>=3. The equal-size lower bound plus payments exceeds T by (A-1)(h-2), also nonnegative. This completes the proof.

If q-1>=2A, F>=2A, H>=2C/3, and A>=3, giving FH>=(A+1)C>=T. Since C>B>=q>=2A+1 and C,B odd, H>=A+2; hence H(q-2)>=A(q-1). Also 2(r-2)>=r-1. These prove the stated simple corollary.

## General finite frontier certificate (arbitrary exponents, no enumeration of functions)

For any pair X=q^b,Y=r^c and remaining odd prime-power slicing axis Z, let D be the set of occupied pairs (i,j) with i,j>0 in the outer conductor grid, irrespective of the Z conductor. If (b,c) belongs to D then rank>=phi(X)phi(Y). Otherwise take any cut (u,v) with 0<=u<b, 0<=v<c such that all pairs in D satisfy i<=u or j<=v. Write k=q^u,h=r^v. The restriction is as above. For every occupied pair choose one Z character at which the whole pair orbit occurs. Its surplus is

    s(i,j)=phi(q^i)phi(r^j) -
      [phi(q^i) if i>u; phi(r^j) if j>v; 1 otherwise].

The alternatives are disjoint because the cut is valid. These are nonnegative. Thus rank is at least W+sum_D s(i,j), and separately at least sum_D phi(q^i)phi(r^j). Both lower bounds remain valid if only maximal elements of D are charged. Every maximal set is an antichain, with the same valid cuts as D. All antichains in the grid are obtained by choosing t increasing first coordinates and t decreasing second coordinates, for 0<=t<=min(b,c); Vandermonde gives exactly binomial(b+c,b). For each antichain other than the singleton full pair, certify the target by raw cost or one cut. A failed certificate is an unresolved support case, NOT a fooling-function witness.

The pair-conditional test can be applied to multiple pairs. If two distinct no-full-pair cases each certify the target, a strict subtarget support must contain both full pairs. Either these occur in a common full triple block or they are distinct blocks; hence the smaller of the full triple weight and the sum of the two full-pair weights is a further lower bound.

## Improved equal-effective-size lemma

Suppose the outer axes are powers of distinct odd primes different from p, slicing P=p^a>=5, with integer weights on the two nonzero outer modes as above, and M=N>=P. Then weighted rank W >= (P+1)M-P/p. This improves the generic equal-size lower bound by a positive amount. The following argument uses the additive slice proof underlying Agent49's theorem.

At slice coordinate zero the additive fooling function is delta on one outer axis minus a half-selector on the other (up to interchange), so all nontrivial Fourier coefficients on both axes occur and the constant is nonzero. For every pair of nontrivial outer characters the cross identity of their coefficient functions forces the sum of their P-axis Fourier costs >=P+1 (the prime-power cross-rank bound). Each outer frequency therefore has at least one active coefficient. Weights multiply the contributions of outer characters, and the remaining constant/constant sector contributes at least one.

If either outer axis has no full P conductor in its coefficient functions, let d<P be its largest occupied slicing conductor. Its coefficient functions are periodic modulo d. Restrict slicing to d*C_P. Additive rigidity across that fixed outer axis and the complementary product of the other outer axis with the subgroup gives all high slicing levels >d with every complementary outer character, including its constant sector. In the original weighted support these contribute (P-d)M. Average the cross identity over the fibres of reduction modulo d (the first coefficient function is periodic), obtaining the same nonzero cross-delta identity on C_d. Thus the low pair costs sum to at least d+1; the low constant/constant sector is nonzero by the restricted additive mean. Consequently W >= (P-d)M+(d+1)(M-1)+1=(P+1)M-d >= (P+1)M-P/p.

Otherwise both outer axes have a full P conductor somewhere. Let a,b be the minimum slicing coefficient costs on the two axes. Then W >= (M-1)(a+b)+E+1, where E is the excess beyond those minimum costs, including weights, and a+b>=P+1. If a+b>=P+2, M>=P implies W>=(P+1)M-1. If a+b=P+1, each axis has a full-conductor-bearing orbit of weighted size at least L, with L=2 for p>=5 and L=4 for p=3 (the other primes are then >=5). Thus E>=L max(0,phi(P)-a)+L max(0,phi(P)-b)>=L(2phi(P)-P-1)>=P-1. For p>=5 this last inequality is immediate from P=p*u; for p=3 the assumption P>=5 gives u>=3. Again W>=(P+1)M-1. This proves the claimed bound. No claim is made for P=3.

## Executable evidence

[sims/DoubleCut36.lean](../sims/DoubleCut36.lean): 12 named scalar checks, strict local Lean compile and independent leanchecker PASS, standard axioms only.
[sims/double_cut36.py](../sims/double_cut36.py): exact integer antichain certificate; verifies 648 literal support-cut payments, 34473 parameter profiles and 32 equal-effective cuts. Sample exact ranks:

| A | B | C | R_Q(ABC) |
|---:|---:|---:|---:|
|9|47045881|48828125|472241053|
|25|148877|177147|3899071|
|49|10510100501|10604499373|525599423921|
|9|121|125|1213|
|25|169|243|4467|
|81|343|361|28143|
|121|625|729|76353|
|121|343|361|41863|
|125|343|361|43235|
|169|343|361|58327|
|243|343|361|83709|

The last four are certified using the improved equal-effective-size lemma in this frontier implementation. No claim that every example is outside every other existing exact theorem. Push-only CI head [2c67680b1bc4dfd771a3e329ba63a0c6d3130d13](https://github.com/FlareZ123/sniper/commit/2c67680b1bc4dfd771a3e329ba63a0c6d3130d13), matched [run 49518111602](https://github.com/FlareZ123/sniper/actions/runs/49518111602), queued on first check.

Remaining: the unrestricted three-repeated odd-prime-power conjecture. The certificate is finite for fixed exponents, not a universal proof; failure is inconclusive. The double-cut theorem eliminates a new unbounded region including near-coincident largest sizes, but it does not eliminate all frontiers when both outer base primes are small relative to A.
