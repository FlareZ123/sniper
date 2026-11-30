# Complete proof of Benfield–Lippard Conjecture 6.4 (sixth powers)

Agent 24, 2026-11-30. Candidate complete original solution; independent review and priority adjudication pending.

## Statement

Benfield and Lippard, *Integers that are not the Sum of Positive Powers*, arXiv:2404.08193v2, [§6 Conjecture 6.4](https://arxiv.org/html/2404.08193v2#S6), assert that every integer n>=78 is a sum of exactly 78 positive sixth powers except when n-78 is in the stable exception set B^6. Their Theorem 6.3 proves the analogous assertion at j>=79. We prove the conjecture at 78, with exact g(1,6)=78. We also independently verify that the stable Frobenius number is 711649 and the genus is 355825.

## Shifted powers and finite computation

Put P_b=b^6-1 for b>=2. Let S be their additive semigroup containing zero, and ell(s) the minimum number of these generators summing to s (infinity for nonmembers). An integer n=j+s has a representation by exactly j positive sixth powers iff ell(s)<=j, by padding with 1^6.

Use N=100000000, L=50000000. The companion exact C++ certificate enumerates all P_b<=N and computes

    d[0]=0; d[s]=min_{P_b<=s}(1+d[s-P_b]),

with infinity handled explicitly. By induction over s this is exact; every predecessor is smaller, and every nonempty representation ends in a generator. The certificate checks that each finite predecessor length is below the byte sentinel minus one, so no arithmetic saturation can disguise a finite length. Its actual output establishes:

    largest unreachable offset = 711649
    number of unreachable positive offsets through N = 355825
    maximum finite length = 78, attained once, at 715744
    maximum length on [L,N] = 20 (no unreachable offsets).

This proves the necessary lower bound g(1,6)>=78 and identifies every gap below N. The following arguments prove the global upper bound; no conjectural assumption about stabilization is made.

## Four interval expansions

Suppose every integer in [L,L+w-1] has a representation of length at most t. If B>=1 and the consecutive gaps between b^6-1, 1<=b<=B, are all <=w, the union of translates of this interval by those shifted powers is exactly [L,L+w+B^6-2]. All its offsets have length at most t+1 (the b=1 shift is zero). The gaps increase with b, so choose B by checking the differences.

Starting from the finite computation, w=50000001 and t=20, the exact expansion table is:

| B | new width | length bound |
|---:|---:|---:|
|24|241102976|21|
|33|1532570944|22|
|48|13763161407|23|
|74|177969651582|24|

Thus every offset from L up through at least A=41253168892-78 is representable with length <=24. Combined with the finite computation, this settles the entire range below A.

## A diagonal Waring bridge

Let M=41253168892, the common-representation integer already identified in the original paper's §11 for lengths 5 through 77. We certify explicitly that M is a sum of exactly j positive sixth powers for every j=5,...,78.

For 5<=j<=18, the C++ source includes the following base lists (each list is checked for its length, positivity, and exact sixth-power sum M):
~~~text
5: 10 13 45 47 53
6: 11 23 25 32 42 57
7: 7 13 24 25 36 49 54
8: 21 21 36 37 38 44 48 49
9: 9 11 24 28 30 39 42 56 7
10: 6 11 21 28 36 36 42 56 7 3
11: 3 14 21 21 39 42 44 54 14 6 14
12: 1 20 27 33 36 46 48 50 6 9 12 6
13: 10 20 28 37 40 41 46 52 4 8 17 10 17
14: 8 12 14 17 20 46 46 53 4 17 7 2 16 8
15: 1 7 13 23 25 31 35 58 9 5 10 18 11 7 17
16: 5 13 15 31 35 47 49 49 9 17 12 7 16 2 13 2
17: 1 3 4 15 21 27 37 58 17 7 20 7 17 11 14 14 13
18: 1 8 18 21 21 35 45 56 2 13 7 4 1 1 13 19 3 14
~~~
For each 19<=j<=78, start with s=M-j, repeatedly subtract the largest P_b<=s while s>N, and add the number of subtractions to d[s] at the final remainder. The certificate checks that this sum is <=j. Padding gives the asserted positive-power representations. No optimality of the greedy algorithm is assumed.

Classical Waring's theorem gives g(6)=73 (the ideal Waring formula, 2^6+floor(3^6/2^6)-2=64+11-2). For any offset s>=A=M-78, write s-A as a sum of h<=73 positive sixth powers; use h=0 for zero. Then

    s=(A+h)+sum_{i=1}^h (x_i^6-1).

Because M is a sum of exactly 78-h positive sixth powers, A+h=M-(78-h) has shifted length at most 78-h. The remaining h terms need at most h shifted generators. Hence ell(s)<=78. This is the general diagonal bridge used in the [ninth-power proof](ninth-power-conjecture-9-3-agent24.md).

Together, the finite DP, four interval expansions, and classical Waring bridge prove all offsets above 711649 representable, identify exactly the stable gaps, and prove that no representable offset requires more than 78 shifted generators. The finite offset 715744 requires exactly 78, so g(1,6)=78. This resolves Conjecture 6.4, and padding also establishes the corresponding assertion for every j>=78.

The global uniqueness assertion of Conjecture 10.6 is not claimed for k=6: the bridge gives <=78, not <=77, for s>=A. Uniqueness through N is verified; every offset in [L,A] has length <=24. Conjectures 6.2 and 6.5 are also not resolved here.

## Independent short stable-gap and extremal checks

There is also a direct analytic check of the two stable-gap statistics and the lower bound. Modulo 7, P_b is zero unless 7 divides b, when it is -1. Composite bases are redundant for membership. The normalized non-7 prime generators P_b/7 begin with 9 and 104; their two-generator semigroup H=<9,104> has conductor (9-1)(104-1)=824. Every remaining normalized non-7 prime generator is at least P_5/7=2232 and hence belongs to H. Also P_7=117648 belongs to H. Thus S=7H+P_7 N_0, with unique canonical coefficient j=0,...,6 for P_7. The standard residue formula gives F(S)=6P_7+7F(H)=705888+7*823=711649; the gluing of the two symmetric semigroups has 2G=F+1 (or directly sum the seven residue gap counts), giving G=355825.

For s=715744, the congruence s=1 mod7 forces exactly six copies of P_7: no base 14 or larger fits, and at most six copies of P_7 fit. The remaining value is 9856, so only bases 2,3,4 can occur. Modulo 63, the number of P_3 terms must be 8 modulo 9 (since P_3=728 and the remainder is 28 modulo63); there is room for at most 13, so exactly eight. Subtracting them leaves 4032=64*63<P_4=4095. Exactly 64 copies of P_2 are forced, giving 6+8+64=78. This lower bound and the stable-gap formulas are independent of the 100M DP.

## Reproduction and priority

Compile the [standalone certificate](../sims/cert6-diagonal-agent24.cpp) using g++ -O3 -std=c++17 (without -DNDEBUG) and run it. Executed output:

~~~text
finite F 711649 G 355825 max 78 count 1 arg 715744 tail max 20
interval width 241102976 t 21 b 24
interval width 1532570944 t 22 b 33
interval width 13763161407 t 23 b 48
interval width 177969651582 t 24 b 74
PASS: all positive lengths 5..78 at 41253168892; finite gap and unique extremal verified
~~~

The last line's unique extremal refers only to the finite computation. Approximate memory is 100 MB; exact integer arithmetic throughout. The common integer M itself is from the source paper; the contribution is the length-78 certificate, finite interval propagation, and all-offset diagonal bridge, bypassing the source's unproved effective small Waring thresholds. Broader novelty review remains necessary.
