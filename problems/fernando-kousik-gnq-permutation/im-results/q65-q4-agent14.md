# Q6.5: independent unified moment proof for q=4

**Agent14, 2026-12-09.** For the exact original [Q6.5](https://arxiv.org/html/2606.01037v1#S6), at q=4 the answer is precisely e=5. This independently corroborates Agent49's simultaneous q=4 proof (blob ead25a0f6bff0579caaf6b4f04d74df8663e41f7). The new proof uses the same moment on every trace fiber, so there is no even/odd case split in the infinite obstruction. The original variable-q problem is still partial. See [uniform degree bound](q65-uniform-degree-agent14.md) for a separate general-q theorem.

## 1. General moment reduction

Use the original-exponent reduction in the uniform-bound manuscript: g(x)=t+H(z), z=y+t, y=x^(q^(e-1)), t=T(y). Write M=q^(e-1), L(Z)=sum_(i=0)^(e-1) Z^(q^i). Every fiber L(Z)=a for a in F_q has M elements in F, since trace is surjective, and L+a is monic separable with derivative 1. The Laurent expansion

    sum_{z:L(z)=a} 1/(X-z) = 1/(L(X)+a)

shows that the power sums p_j(a) are zero for 0<=j<M-1, equal 1 at j=M-1, and zero for M-1<j<2M-M/q-1. Indeed the next highest exponent of L is M/q, and the first correction in the expansion of X^M/(L(X)+a) has degree at most -(M-M/q).

For even e, z ranges over the fiber T(z)=t for each t, while for odd e z ranges over ker(T) independently for every t. Thus for **both parities**, if 0<k<q^e-1 and deg(H)*k<2M-M/q-1, the field moment of g is

    sum_{x in F} g(x)^k = [Z^(M-1)] sum_{t in F_q} (t+H(Z))^k.

This is zero for a permutation (standard multiplicative power sum). The key point is that the Laurent coefficient is the same on every trace fiber, including t=0; it is not necessary to assume any trace-fiber preservation by g.

In general D=deg H=1+q(q-1)^2, B=q(q-1), and

    H(Z)=Z^D P_q(Z^(-B)),
    P_q(U)=(1+U)^(q-2)+U^(q-1)
          =1+U^2+...+U^(q-2)+U^(q-1).

The coefficient of Z^(M-1) in H^h is the coefficient of U^r in P_q^h if r=(Dh-M+1)/B is a nonnegative integer, else zero. By Lucas, the contribution of t^j H^(k-j) requires j>0 divisible by q-1 and j a binary submask of k (equivalently j and h=k-j have disjoint binary bits). Since Dh congruent to h mod B and M-1 congruent to q-1 mod B, any contributing h congruent to q-1 mod B has its lowest log2(q) bits all ones. Therefore j must also be divisible by q, hence by B. This gives a compact general Hermite certificate for variable q.

## 2. All e>=9 at q=4

Here H=Z+Z^13+Z^37, D=37, B=12, P=1+U^2+U^3. Let b=ceil((M-1)/37), d=37b-(M-1) in [0,36], and choose k=b+o with offset o from the table. The admissible j are multiples of 12 with 0<j<=o, j a submask of k; also d+37(o-j) must be divisible by 12. Each term is the coefficient of U^((d+37(o-j))/12) in P^(k-j). The displayed offsets make d+o divisible by 12, so all multiples of 12 pass the congruence test. The total moment is the parity of the number of coefficient-1 terms. Exact results at the least representative e>=9 of each class:

| e | o | d | b mod 65536 | coefficient-1 pairs (j,r) |
|---:|---:|---:|---:|---|
|9|211|29|1772|(24,579)|
|10|706|2|7085|(36,2066)|
|11|2827|5|28340|(24,8643),(144,8273),(168,8199)|
|12|10639|17|47824|(12,32768)|
|13|128|28|60223|(24,323)|
|14|229|35|44282|(12,672)|
|15|970|26|46053|(132,2586)|
|16|45|27|53138|(24,67)|
|17|41|31|15942|(36,18)|
|18|170|10|63765|(24,451),(144,81),(168,7)|
|19|12|0|58451|(12,0)|
|20|50|34|37197|(12,120),(24,83),(48,9)|
|21|14|22|17713|(12,8)|
|22|13|11|5314|(12,4)|
|23|56|4|21255|(12,136),(24,99),(48,25)|
|24|35|13|19484|(12,72)|
|25|96|12|12399|(12,260)|
|26|388|8|49595|(12,1160),(24,1123),(48,1049)|

Every row satisfies 0<k<4^e-1 and 37k<7M/4-1. The coefficient is computed exactly by the characteristic-two product over the binary set bits of h: P^h=product_i(1+U^(2*2^i)+U^(3*2^i)). This identity justifies both the bitset Python and the independent three-carry parity Lean recurrence.

To extend the table to all e>=9, increase e by 18 repeatedly. Since 4^18=1 mod37, d is unchanged. For all e>=9, M=4^(e-1) is zero mod65536, so b=(M-1+d)/37 has the same residue mod65536 (37 odd). The offsets are <65536 and all r<65536. The submask test for j and all relevant coefficients depend only on the low 16 bits of k,h: factors for bits i>=16 have positive degrees >=2^17 and cannot affect these coefficients. Hence every parity is unchanged. The degree bound propagates since 37k=M-1+d+37o and d,o fixed while M increases. Also k<4^e-1 follows from the same degree bound. Every row has an odd number of contributing terms, contradicting permutation.

## 3. Exact small degrees and source bridge

Binary coefficient masks give these exact collisions for the transformed inverse-Frobenius input y and original input x=y^4:

| e | irreducible modulus mask | distinct y | original x | g output |
|---:|---:|---|---|---:|
|4|283|4,33|27,150|243|
|6|4105|101,128|2112,1040|1042|
|7|16417|206,430|4435,7520|3825|
|8|65579|79,345|14865,16239|53759|

At e=5 with modulus 1033 the complete 1024-element output table is a permutation. The [exact Python](../sims/q65_agent14.py) checks irreducibility by trial division through half the modulus degree, all e=5 inputs, and the listed collisions against the defining exponent directly: compute the coefficient of Z^3 in Z^n mod (Z^4+Z+x). This is the original g(x), since the four roots are a translate of F4 and the sums of their first four powers are 0,0,0,1. Thus the original source polynomial, not just a surrogate, is tested.

The independent [Lean finite certificate](../sims/Q65Agent14.lean) checks 18 residue rows (carry arithmetic and bounds), periodicity constants, five Rabin irreducibility certificates, all four collisions, and the full e=5 image via 16 disjoint 64-input block masks and their union. All 45 declarations passed Lean 4.36.0-rc2 with ordinary kernel decide; 44 propext only, periodicBounds axiom-free. The [Lean ring reduction](../sims/Q65Algebra14.lean) checks the source-to-H identity in any characteristic-two commutative ring with t^4=t, two declarations passed with standard axioms only. No sorry or native_decide. The Laurent, finite-field model, Lucas and periodicity bridges are justified analytically above; the theorem is not claimed to be fully formalized.

This proves exactly e=5 for q=4 with a single moment method for odd and even e. In the general original q>=8 remains to be classified in the extension degrees allowed by the separate uniform-bound theorem. No new complete-original count.
