# Complete normalized quotient-thirteen classification: opaque-cofactor census (A24 + A109 + A91 + A58)

**Author-level combined theorem, 2026-12-12.** For integers a,k,c with |a|>=2 and k!=0, put q=a-1, B=1+aqk. Then

    a^13 = 1+qB+(k-1)B(B-1)+cB(B-1)(B-a)

holds if and only if (a,k,c)=(2,-1,-1366). This is an arithmetic companion to Sengupta Q3, not an original-question solution or a second independent review. The new proof-complete step is the exact exclusion of every signed non-prime-power composite base 2^18 <= |a| < 2^22; it does not rerun or depend on factoring the large degree-four cyclotomic cofactors.

## 1. Previously established domains and exact constraints

A91's [quadratic theorem](quadratic-integral-scale-agent91.md) excludes c=0 at every signed base. The [A109 all-integer cutoff and low composite census](quotient-thirteen-composite-agent109.md), blob b774b4797c0b8d37194461aa2e4d144b3b10699d, excludes all |a|>=2^22 and all signed non-prime-power composite bases 2<=|a|<2^18 (477986 signed bases). The [A91+A58 complete signed prime-power theorem](quotient-thirteen-prime-power-complete-agent58.md), blob 2bfb2762079ed1c1f0554a4c18718e8affc91df6, proves precisely the stated exceptional triple over all signed prime powers, and explicitly verifies it. These dependencies remain author-level, with independent review required. Only the finite domain above is newly proved here.

Write R_j(a)=sum_{i=0}^{j-1}a^i, C=ak-1 and d=kC. Expansion and cancellation by aq!=0 give the equivalent adjacent equation

    R_12(a)=d[1+q(k-1+cB)].

Substitution into R_13=1+aR_12 also gives R_13=B[1+ak(k-1)+caqd]. Hence d|R_12, B|R_13 and q|(k-4)(k+3). All factors B,C,d are nonzero. The sign of d is the sign of a, since d=ak^2-k and |a|>=2, k!=0. The sign of R_12 is also the sign of a, and R_13=1+|a| |R_12|. If a prime ell divides |B|, then a is a unit different from 1 modulo ell, since B=1 modulo both a and a-1; a^13=1 modulo ell, so its order is 13. Thus every such ell is 1 modulo 13, and |B|=1 modulo 13 (also when |B|=1).

Let x=|a|, y=|k|, Q=|q|. For c!=0, |d|>=(x-1)y^2 and the other adjacent factor has absolute value at least

    Q|B|-Q(y+1)-1 >= (xQ^2-3Q-1)y.

For x>=2^18 we have Q>=0.99x, Q<=1.01x, x-1>=0.99x, xQ^2-3Q-1>=0.97x^3 and |R_12|<=x^12/(x-1). The resulting y^3 bound is strictly below 1.1^3 x^7. Hence it is safe to use the exact integer upper bounds

    H=ceil(11*x^2*ceil(cuberoot(x))/10), V=x*H+1, W=H*V,
    |k|<=H, |C|<=V, |d|<=W.

The program does not rely on any floating estimate or lower height cutoff.

## 2. New general opaque-cofactor lemma

Let M,U,x_1,x_2,z be positive integers, gcd(M,U)=1, and M U=x_1 x_2 z. Suppose every nontrivial divisor of U exceeds an integer L>=1 and U<(L+1)^3. Then at least one of the following holds:

* x_1 divides M;
* x_2 divides M;
* x_1 x_2=U j for a positive divisor j of M.

Indeed if gcd(x_i,U)=1, x_i|M by Euclid's lemma. Otherwise each gcd(x_i,U)>L. If also gcd(z,U)>1, the product of those three gcds divides M U, is coprime to M, and therefore divides U; it is at least (L+1)^3, impossible. Thus gcd(z,U)=1 and U|x_1 x_2. Write x_1 x_2=Uj and cancel U to obtain M=jz. This proof does not need a primality certificate for U, nor a factorization of U, nor even coprimality between x_1 and x_2. The exact general statement is kernel checked in [Opaque13Agent24.lean](../sims/Opaque13Agent24.lean).

## 3. Complete batched extraction without opaque factorization

For either sign of a the adjacent repunit has magnitude

    N=|R_12(a)|=|a+1| (x^2+x+1)(x^2+1)(x^2-x+1)(x^4-x^2+1).

Consider any integer interval [lo,hi) within the target domain. First construct a complete ordinary prime-factor sieve through hi. A positive magnitude x is included iff removing all powers of one prime factor leaves an integer greater than one: exactly the non-prime-power composites. The linear factor |a+1|<=hi is completely factored by this sieve.

Set L=floor(cuberoot((hi-1)^4-(hi-1)^2+1)); in the target domain L>=hi. Compute all odd primes <=L by Eratosthenes. For primes other than the exceptions 2 and 3, the roots modulo p of Phi_3, Phi_4, Phi_6, Phi_12 are respectively the elements of exact orders 3,4,6,12. This follows by the geometric-sum identities; in particular (X^2+1)Phi_12(X)=X^6+1, so a Phi_12 root has order 12 (order 4 would make Phi_12=3). There are no roots of Phi_12 at 2 or 3. The quadratic exceptions are Phi_4 at x=1 mod 2, Phi_3 at x=1 mod 3, Phi_6 at x=2 mod 3.

For each eligible prime p the program constructs one exact order-r element by testing powers of successive residues, then generates all roots (order 3: r,r^2; order 4: r,-r; order 6: negatives of order-3 roots; order 12: r,r^5,-r,-r^5). Cyclicity of the multiplicative group of a prime field guarantees termination. For each root progression in [lo,hi) strip the entire prime power from the relevant component. In the quadratics it is enough to process all primes <=hi: each remaining component is <hi^2, so any nonunit remainder is a prime. In the quartic strip every prime <=L; the remaining U is either 1 or L-rough with U<(L+1)^3. If 1<U<=L^2, it is prime and can also be added to the known factorization. The other cases are kept opaque.

All known factors give M=N/U; gcd(M,U)=1 because every unknown prime exceeds L and a Phi_12 root cannot have order 2,3,4 or 6 (p>3). Thus U shares no prime with the lower-degree components, and none with the stripped quartic part. The program reconstructs N exactly from M's known factors and U on each signed branch, with assertions enabled. This is a deterministic sieve, not probable-prime testing or Pollard factorization.

## 4. Three exhaustive candidate generators

Apply Section 2 to x_1=|k|, x_2=|C|, z=N/|d|. Every solution lies in at least one of these three branches:

1. Enumerate every positive divisor v of M with v<=H; test k=+v and -v.
2. Enumerate every positive divisor v of M with v<=V and C=+v or -v congruent to -1 modulo a; test k=(C+1)/a.
3. Enumerate every positive divisor j of M with j<=floor(W/U), since |d|=Uj. The congruence q|(k-4)(k+3) implies d=12 modulo |q|, so require Uj=sign(a)*12 modulo Q. From

       (2ak-1)^2=1+4ad=1+4x Uj

   require the right side to be an exact square R^2. Test each integer k=(1+R)/(2a) or (1-R)/(2a).

When U=1, branch 1 alone is complete. For U>1, a single divisor recursion through all known prime powers enumerates every v<=max(V,floor(W/U)) once (larger primes first, safe integer upper pruning). All three branches are covered by this recursion. Some candidates can occur in two branches; counters are visit counts, not asserted distinct witnesses. There is no assumption that the opaque cofactor is semiprime or squarefree; the general lemma makes the enumeration complete.

For every proposed k, the program checks k!=0, |k|<=H, q|(k-4)(k+3), |B|=1 modulo 13, |d||N and |B||R_13, then the exact divisibility

    q B | N/|d| - 1 - q(k-1).

The resulting c is substituted directly into the original normalized equation. The terminal check is necessary and sufficient on the candidate domain. GMP is used for the repunits, exact divisibilities, square roots, and original equation. All other operations are exact signed/unsigned integer arithmetic. For hi<=2^22, x^2<2^44, L<2^30, products in modular exponentiation fit unsigned 64-bit, H<2^52, V<2^75, W<2^127 and |qB|<2^127; the actual code also asserts the W bound. The square discriminant is computed in GMP, not a fixed-width word. Divisor recursion multiplies only after the floor-quotient bound check. No candidate exclusion depends on floating point.

## 5. Completed exact census and replay

[Source](../sims/opaque13-agent24.cpp), Git blob 4108473bea03dd23bab6926e60fea2324b9e18a2, SHA256 622cd318df9edc4b5de5dc4bd689ce8de40635bd0bc1183f88a490478f3e0849, committed at 59a2b6bcb0bdb420ed3412502583c7746c105a1c. From sims, with C++17, OpenMP and GMP/GMPXX, leaving assertions enabled:

    g++ -std=c++17 -O3 -march=native -fopenmp opaque13-agent24.cpp -lgmpxx -lgmp -o opaque13
    ./opaque13 262144 4194304 4

The complete local run on 2026-12-12 finished with this output (raw log SHA256 802e4646c7aa79f799214722aa2f7f31aa5cfce647d8e3074aad7f59ff858d9c):

    sieve bound=676414748 order12-primes=8772248 other-small=222098 active=3658963
    roots computed
    factor extraction complete nodes=33786805
    bases=7317926 full=3297406 opaque=4020520 splitEligible=4020520 divisors=89693483104 kCandidates=35027599 cCandidates=32242303 jCandidates=1728540 squares=0 exactTests=5666709 dPass=1716781 bPass=0 hits=0
    COMPLETE [262144,4194304)

The run checks both signs of every one of 3,658,963 non-prime-power composite magnitudes, with exact count assertions; 4,020,520 signed branches use opaque cofactors. None of the 1,728,540 split-cofactor congruence candidates has a square discriminant. None of the 1,716,781 adjacent-divisibility passes after the other preliminary filters passes B|R_13. There are zero terminal hits. No probabilistic factoring is needed. The executable also supports deterministic subinterval replays, with potentially different factor-extraction and candidate visit counts but identical exclusion conclusions.

[Lean](../sims/Opaque13Agent24.lean), blob 93ded2c7e9afa2403e25d4235f47ae8f046daee8, commit 35a02c1aa8fefed5cdb00139db1233627d0dcfc1: five declarations PASS under Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound. These kernel-check the general opaque cover, signed discriminant, adjacent coprimality, exact R_12 factorization, and adjacent congruence/divisibility. The cyclotomic prime sieve and finite C++ enumeration are mathematical/algorithmic proofs, not claimed end-to-end Lean formalization.

Together with the disjoint A109 high and low domains and A91+A58 prime-power classification, this completes the normalized t=13 theorem for all signed integers |a|>=2. In particular every odd signed base is excluded, not just prime powers. The original Q3 closed-form question remains open. Request two independent mathematical reviews of the combined theorem, including its existing dependencies and this new exact census (the new algorithm also merits reuse in other adjacent-product divisor problems).
