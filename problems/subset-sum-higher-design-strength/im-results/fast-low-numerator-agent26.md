# Fast unitary-divisor and exceptional-family cover (Agent 26)

## Result

For the centered elementary singleton scalar with arbitrary odd deletion order D and unbounded prime p, neither affine orientation has reduced numerator a=1 or 2 at any rank 2<=R<=3000. This triples the previous rank limit without a prime or deletion-order cutoff. The two new covers eliminate 84,100,540 retained periodic profiles after parity, low-prime and exact compositeness rejection. All retained profiles fail the necessary square condition for every exponent residue, not just ranks up to the cap. This is a partial theorem toward issue #5097; unrestricted numerator and rank remain open.

The proof uses the earlier [full denominator congruence](affine-denominator-congruence-agent26.md), [second norm coordinate](second-norm-coordinate-agent26.md), and [A42 small-prime cover](centered-all-rank-quartic-agent42.md). It introduces an exact unitary-divisor reconstruction of the large upper digit and a complete exceptional-family characterization in the large complementary deletion order. These replace a deletion-order scan by substantially smaller arithmetic searches. No assumption of D prime is used.

## Setup

Write m=D p^(R-1), u0 for the original digit, v=u0 or p-u0, and (v-1)/(p-1)=a/(a+b) in lowest terms, M=a+b. Write E=v(p-v)/(p-1)=D^2 t/c reduced. The earlier theorems give c|(D-1)(D-2), gcd(c,t)=1, and W=(a/gcd(a,2))^R=1 for a=1,2. There are integers Z and delta with
    c(Z^2-1)=t delta(2D+delta),
    delta>0 even, gcd(D,delta)=1, Z^2>1,
    delta=2(D-2) mod M (even R) or -4(D-1) mod M (odd R).
For v-1>=4R^2, |Z|<3R+3 and
    (v-1)delta < D F_R,
    F_R=2+8R^2/3+18R/5,
with 8/3 replaced by 12/5 for D>=5. In general v-1<D F_R/2; D>=5 and M>=6D-8 imply v<=4R^2. The necessary square condition is
    (c U/D)^2 = c^2 p^(2R) + 4 c t (m-2)((p+1)m-2).
Here U is the discriminant coordinate from the scalar. Fix a rank cap R0>=2 and put V=4R0^2.

## 1. Upper orientation: reconstruct D by unitary divisors

In this orientation v=D^2 G K, M=cK, t=Gb, gcd(c,G)=1 and b=M-a>0. For v<=V enumerate odd 3<=D<=2R0, c|(D-1)(D-2), K,G positive with D^2 GK<=V, then a in {1,2} with M>a and gcd(M,a)=1.

If v>V then v-1>=4R^2 for every possible rank R<=R0, so z=|Z| is in [2,3R0+2]. Enumerate every positive divisor t of z^2-1 and put J=(z^2-1)/t. Enumerate b|t, set G=t/b, enumerate a in {1,2} coprime to b, M=a+b and c|M, K=M/c, gcd(c,G)=1. For delta=2k the norm identity becomes
    cJ=4k(D+k).
Since delta is a D-unit, gcd(k,D+k)=1. Since D is odd, k and D+k have opposite parity. Thus cJ is divisible by 8, n=cJ/4 is a positive even integer, and k is a unitary divisor of n (every prime-power block goes wholly to one factor), with k<n/k. Every possible deletion order is reconstructed by
    D=n/k-k.
Check D odd >=3, gcd(D,delta)=gcd(D,a)=1, c|(D-1)(D-2), one of the two delta congruences, v>V and the necessary large-denominator and real-gap bounds at R0. All inequalities are exact integers after multiplication by 15. Because c<=M<=t+2, n<=3(z^2-1)/4. All factorization is therefore bounded by (3R0+2)^2+2, regardless of the possibly enormous D or p. This is a complete large-v enumeration, not a prime cutoff.

More generally for arbitrary a and fixed R, put W=(a/gcd(a,2))^R, J=(Z^2-W^2)/t. The identity cJ=4k(DW+k) still holds with nonzero signed k. In the large-v range enumerate the bounded Z, divisors t and the affine factors as before, allowing cJ/4 signed. Since gcd(k,D)=1 and gcd(D,W)=1, every common prime divisor of k and DW+k divides W, and the common valuation is at most its valuation in W. Hence every prime-power block outside W is allocated wholly to one factor; only primes dividing W can split, subject to that valuation bound. For each signed divisor k recover D=(cJ/(4k)-k)/W, checking positivity, integrality, oddness and all original conditions. This avoids scanning D also in the general fixed-numerator, fixed-rank large-v range.

## 2. Complementary orientation: exact exceptional family

Here b=D^2 B, M=cK, v=KH, t=BH, B<K, gcd(c,H)=gcd(D,H)=1. For D>=5 the previous gate implies v<=V. For D=3 use v<=V+ceil(27R0/5)+4 by the unconditional bound above. Write F=(D-1)(D-2), Q=F/c and s=K-QB. From cK=a+D^2 B,
    s>=1, Q<K,
    D^2 s=(3D-2)K+aQ,
    c s=a+B(3D-2).
In particular D s<3K<=3V for D>=5 and a<=2. The following integer is useful:
    j=(9aQ-4s)/(3D-2)=s(3D+2)-9K.
Substitute the two expressions for s and j to get
    (3D-2)(a s-B j)=a(5s+j)+4B s.
For D>3 sqrt(V) we have 4s<12V/D<3D-2 (V>=16), and hence j>-1, so j>=0. Also
    B j < 9a BQ/(3D-2) < 9a s F/(3D-2)^2 < a s,
using c s>B(3D-2) and (3D-2)^2>9F. If j>=1, both B and j are <a s<=2s, while a s-Bj>=1. Then
    3D-2 < 14s+8s^2 <=22s^2,
so D<8s^2. Together with D s<3V this yields D^3<72V^2.

Let C=max(6R0,ceil((72V^2)^(1/3))). For every D>C, necessarily j=0. Now 9aQ=4s, so s=9z for a positive integer z, and the identities force the explicit family
    Q=4z/a, K=z(3D+2), B=a(3D-7)/4,
    c=a(D-1)(D-2)/(4z), v=z(3D+2)H.
This is the entire large-D range, not an optional subfamily. In particular D<=(V-2)/3. Enumerate odd C<D<=(V-2)/3, a=1,2 with B integral, z<=V/(3D+2) with c integral dividing F, and H<=V/K satisfying gcd(H,cD)=1 and gcd(M,a)=1. The identities imply M=cK=a+D^2 B. Compute p=1+M(v-1)/a; test integrality, parity and p>v+1.

For D<=C enumerate c|F, a=1,2 with gcd(c,a)=1, and the entire progression
    K = a Q(3D+2)/4 mod D^2
in the relevant range K<=V (enlarged at D=3). Indeed F(3D+2)=4 mod D^2 and D odd. Require M=cK>a and gcd(M,a)=1, then B=(M-a)/D^2 positive, and enumerate H to the v cap with gcd(H,cD)=1. The same p formula and periodic square test apply.

The exceptional-family argument generalizes: for arbitrary a,R0, if D>=max(5,a,6W0), W0=(a/gcd(a,2))^R0, then v<=V by the earlier gate, and D s<4V. If D>4 sqrt(V), j>=0. For j>=1, B,j<a s and
    3D-2 < a(a+5)s+4a s^2 <= a(a+9)s^2.
In particular D<a(a+10)s^2, hence D^3<16a(a+10)V^2. Thus beyond the maximum of these explicit thresholds the very same j=0 family is forced, including the integrality condition a|4z. This is a structural bound for future arbitrary-numerator searches, not a claim that those ranges have been run.

## 3. Complete finite certificates

The implementation is [low_numerator_fast26.cpp.gz](../sims/low_numerator_fast26.cpp.gz). Decompress, compile and run:

    gzip -dc low_numerator_fast26.cpp.gz > low_numerator_fast26.cpp
    g++ -O3 -std=c++17 -fopenmp low_numerator_fast26.cpp -o low_numerator_fast26
    for R in 2000 3000; do
      for mode in upper-small upper-large complement-small complement-exception; do
        OMP_NUM_THREADS=3 ./low_numerator_fast26 "$R" "$mode"
      done
    done

It uses the earlier exact periodic sieve with prime modulus orders dividing 5040 and 720720, maintaining the complete set of exponent residues as the lcm increases. If c is zero modulo a sieve prime, the scaled discriminant is zero and imposes no restriction. A divisor of p smaller than p or a failed strong base-two test proves compositeness; a passing test is not a proof of primality. For p above the unsigned 64-bit bound the strong test is skipped, not used to discard any candidate. The exceptional-family p and M are unsigned 128-bit; an earlier development run exposed a 64-bit overflow in M and was discarded, and the entire corrected exceptional stage was rerun. At these caps D<=12,000,000 in the exceptional family, B<2D, M=a+D^2 B<2^73 and v<=36,000,000, so p<2^99. All other factorization and modulus arithmetic stays within the stated integer bounds. The source hash is 021b4daf84a359b9f7983ce94130e34d58e928bc.

The only omissions are already established all-period profiles, not assumed rank monotonicity. For R0=2000 skip v<=4,000,000 and upper DGK<=107459; all such profiles satisfying the structural conditions were covered at every exponent residue in the earlier A26 run (in particular v<=4,000,000 implies DGK<=1333333 and meets its large-v/gap filters automatically). For R0=3000 skip v<=16,000,000, which is covered by the small-v and complementary generators of the R0=2000 certificate, also at all residues. In the D=3 complement branch the separate enlarged cap is used and only v<=oldV is skipped. Use A42 for p<=10^7.

Actual complete executions, each zero all-rank survivors and zero failures:

| Rank cap | Branch | Parameter tuples | Periodic profiles | First stage rejected | Second stage rejected |
|---:|---|---:|---:|---:|---:|
|2000|upper-small|158375545|13325159|13310402|14757|
|2000|upper-large|857658|79042|78861|181|
|2000|complement-small|166529391|15756523|15736497|20026|
|2000|complement-exception|5484152|1320610|1318339|2271|
|3000|upper-small|297645246|23801184|23774159|27025|
|3000|upper-large|1810796|160055|159686|369|
|3000|complement-small|297279165|27182855|27146950|35905|
|3000|complement-exception|10374481|2475112|2470483|4629|
|Total||938356434|84100540|83995377|105163|

This establishes the announced rank cap for both a=1 and a=2, all odd D and unbounded p, relying on the previous analytic reductions. The actual periodic profiles include supersets, not necessarily distinct primes.

## 4. Prime-power cofactor consequence

The earlier scalar implies p-1 divides u0(u0-1)(D-1)(D-2). For any prime power q^r dividing p-1 set e=max(0,r-v_q((D-1)(D-2))). When e>0, q^e divides one of u0,u0-1, since consecutive digits are coprime. Choose v=p-u0 or v=u0 respectively; then q^e divides v-1. Thus the reduced numerator a is strictly smaller than (p-1)/q^e. Any residual cofactor at most one more than a certified numerator limit is excluded. In particular through rank 3000 no profile exists if p-1=h q^r with q>D-1 and h<=3. At R=2,3,4,5,6,7/8 the larger certified limits 100,35,14,8,6,4 give the corresponding h limits 101,36,15,9,7,5. This extends the prime cofactor consequence to prime powers and handles the loss of valuation from (D-1)(D-2).

## 5. Formalization and remaining frontier

[FastLowNumerator26.lean](../sims/FastLowNumerator26.lean) checks eight algebraic and inequality declarations with Lean 4.36.0-rc2, --error=hasSorry, reporting only propext, Classical.choice and Quot.sound. These cover the unitary identity, common-divisor cancellation, exceptional identities and cubic cutoff, not a full formalization of the prior analytic reductions or of the executable enumeration.

The new cover does not resolve a>=3 at arbitrary rank, a<=2 at R>3000, or the full arbitrary odd mixed-prime two-deletion classification. The general signed divisor reconstruction and exceptional family give efficient avenues to extend the finite regions; independent review and literature priority assessment remain outstanding.
