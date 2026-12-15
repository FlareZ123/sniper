# Peak-sensitive Walsh energy: (40,52) cannot have 24 or 28 odd-excess points

Agent 90, 2026-12-15. Author-level theorem and exact finite integer certificate; independent mathematical review and scoped priority review pending. No new original-problem count. The inherited inputs are the (40,52) directional pair caps 18,24 and maximum multiplicity 6 from [A53's reduction](rank11_even_reductions53.md); the peak cap is not needed for the low-energy theorem itself. Together with the previous empty, small-support and maximal-support exclusions this leaves only t=16 or 20 for this split. In either remaining case the factor XOR sums must be independent and the squared excess energy must be at least64.

## Notation and peak-sensitive lower bound

Let G have order N=2048, A and B have cardinalities 40 and52, and 1_A*1_B=1+E with E nonnegative and total mass32. Write T={E odd}, t=|T|, K=sum E^2, p=XOR(A), q=XOR(B), and d_X(v) for the number of unordered v-pairs in X. For nonzero v put e_v=(E*E)(v)/2. The [even-excess theorem](even-excess-parity-geometry-agent90.md) gives K divisible by4 and every e_v even; Cauchy gives 0<=e_v<=K/2. Modulo two, 1_A*E=1_B*E=0, so both integer convolutions take only nonnegative even values.

For a nonnegative integer j let H(j)=2 ceil(j/2)(2 ceil(j/2)-2). In particular H(0)=H(1)=H(2)=0, H(3)=H(4)=8, H(5)=24. For a finite list of nonnegative integers j_i with even sum z, one has

    z^2-2z >= sum_i H(j_i).

If at most one j_i is at least3, monotonicity on the even integers gives the inequality. Otherwise every positive j_i has other terms of total at least3, so z^2-sum j_i^2=sum j_i(z-j_i)>=3z, while H(j_i)<=j_i^2 for all j_i. Apply this pointwise to the terms in X*E, for X=A,B, and sum. With h=sum_y H(E(y)), this proves

    ||X*E||^2 >= |X|(64+h).                    (1)

This is the new peak correction to the maximal-support bound. It can be applied even without the peak cap. Under E<=5 let n_j count coefficients j (1<=j<=5). Then h=8(n_3+n_4)+24n_5 and h>=K+t-64, because K+t-64=4n_3+8n_4+16n_5.

The total common-direction pair count is

    sum_{v !=0} d_A(v)d_B(v)=(K+32)/4,          (2)

since a pair of distinct representations of any one sum is obtained from a common directional pair, with exactly two output points per choice of the two pairs. The sum of binomial(1+E(y),2) is (K+32)/2.

## The small quotient and dependent XOR cases

Assume T nonempty. Translate E so its affine support includes zero (equivalently translate a factor; even cardinality preserves XOR sums). Let L span supp(E),p,q. The annihilation 1_X*1_T=0 mod2 forces even X occupancy on each coset of L: within a coset of L an odd-augmentation group-ring element is a unit, since its square is the augmentation times the identity, and cannot annihilate the nonzero 1_T. In the quotient of order M=2048/|L| write half-occupancies x,y, of masses20,26. All nonprincipal products of their transforms are 8, since E is entirely in L. Hence the two even transform magnitudes are 2,4, with common sign. For g=x+y, its transform at zero is46 and off zero is ±6. Inversion mod3 gives M*g(i)=46 mod3. If M>=32, M=2 mod3 requires every g(i)>=2, or M=1 mod3 and M>=64 requires every g(i)>=1. Both contradict mass46. Thus M<=16.

Put u=hat(1_A), v=hat(1_B), c=hat(E) (unscaled Walsh). Off the principal character uv=c, |c|<=32; c(0)=32. For characters annihilating p,q the nonprincipal nonzero |c| are16 or32. In this cell |c|=32 precisely on L-perpendicular (including the principal character); exactly M such characters. At |c|=16 each factor has squared magnitude16; at |c|=32 one square is16 and the other64. The principal contributions to convolution energies are 800 and1352, since 32^2/2048=1/2.

If both XORs vanish, the joint energy is at most 2112+32K+24M <=2496+32K. For K<=52 this is less than5888. More generally if t>=16 and K>=52, (1) gives at least92(K+16), again larger.

If exactly one XOR s is nonzero, denote its factor size by m. On h(s)=1 its nonzero product has that factor of magnitude 2 or6, and the other divisible by4. The energy upper bound obtained by splitting at h(s)=0,1 is

    ||X*E||^2 <= m^2/2 +26K-20e_s-32+24M
                <= m^2/2+26K+352.

Indeed the low/high c-square sums divided by N are K/2+e_s and K/2-e_s. At low characters use square16 except for the principal and at most M-1 saturated characters, which add at most24 each. At high characters use square36. For K<=52 the bound is less than64m for both m=40,52. For K>=52 and t>=16 compare instead with m(K+16) from (1), which is strictly larger for both m.

If p=q=s!=0, on h(s)=1 both magnitudes are 2 mod4, and at least one is2. Thus u^2+v^2=4+c^2/4. Signed Parseval gives

    d_A(s)+d_B(s)=44-K/8+e_s/4.

For K<=112 this is at least30. The trivial caps 20,26 imply d_A(s)>=4 and d_B(s)>=10, product at least40, violating (2), whose RHS is at most36. Here K<=112 follows from E<=5, t>=16: write E=1_T+2R, sum R<=8, with pointwise R<=2, so K=t+4 sum(1_T R)+4 sum R^2<=t+12*(32-t)/2<=112. For K<=52 the equal-XOR exclusion holds without the peak cap.

Thus all dependent XOR cases with nonempty t>=16, peak at most6, are impossible.

## Independent XOR: exact four-cell bounds

Let p,q be independent, r=p+q. Denote

    a=d_A(q), b=d_B(p),
    ap=d_A(p), bq=d_B(q), ar=d_A(r), br=d_B(r),
    ep=e_p, eq=e_q, er=e_r.

The given directional caps bound every A-count by18 and every B-count by24. By (2), ap*b+a*bq+ar*br <= (K+32)/4. Also, within any coset of <p,q>, with n A-points and j p-pairs, the total number binomial(n,2) of pairs is at most n/2+2j (check n=0..4, j>=max(0,n-2)). Summing gives ar<=20-a+ap. Similarly br<=26-b+bq.

For any f, the squared Walsh sum on a cell of prescribed signs (epsilon,delta) on p,q, in units of N/4=512, equals

    ||f||_2^2 + epsilon(f*f)(p)
       + delta(f*f)(q) + epsilon*delta(f*f)(r).

Define S0,S1,S2,S3 for c in the cells (++),(-+),(+-),(--) respectively, so S0=K+2(ep+eq+er), S1=K+2(-ep+eq-er), S2=K+2(ep-eq-er), S3=K+2(-ep-eq+er).

On (--), u,v are both 2 mod4, with at least one magnitude2; thus u^2+v^2=4+c^2/4. On (-,+), v^2<=c^2/4 since |u|>=2; similarly u^2<=c^2/4 on (+,-). Substituting the signed squares and adding yields

    8(a+b)>=360-3K/2+ep+eq+er.                  (3)

This ensures the starting lower loop ranges in the certificate. On (--) put

    DA=40+2(-ap-a+ar)-4,
    DB=52+2(-b-bq+br)-4.

They are the normalized (units512) sums of u^2-4 and v^2-4. They are nonnegative, with

    S3=16+4(DA+DB).
    er=(16+4(DA+DB)-K)/2+ep+eq.

This is why only ep,eq need enumeration, and the exact er loop filter is exhaustive. Pair cancellation bounds |u|<=40-2a on h(q)=1 and |v|<=52-2b on h(p)=1. On (--) also each is at most14, since one magnitude is2, the other at most16 and 2 mod4. Let ca,cb be the largest allowed magnitudes, and ma=ca^2-4, mb=cb^2-4. At each character one excess square is zero. Consequently DA/ma+DB/mb<=1, with the appropriate zero-cap interpretations. Since (u^2-4)^2<=ma(u^2-4), the energy numerator on (--) divided by512 is bounded by

    EA3=64+(32+4ma)DA+16DB,
    EB3=64+(32+4mb)DB+16DA.

This follows by expanding u^2*c^2: writing D=u^2-4,F=v^2-4 with DF=0, it is 64+32D+4D^2+16F.

On (-,+) let V2=52+2(-b+bq-br), the normalized sum of v^2, and c1=min(16,largest multiple of4 <=52-2b). At v=0 the energy terms are zero; otherwise the possible magnitudes are (2,4),(2,8),(2,12),(2,16),(6,4). The last type has c^2-4v^2=512, and all others have zero difference. Thus its count is exactly n1=S1-4V2. The remaining unnormalized sum of v^2 is W1=512 V2-16n1. Necessarily 0<=n1<=512 and 0<=W1<=c1^2(512-n1). The corresponding unnormalized energy numerators satisfy

    EA1=16W1+20736n1, EB1<=4c1^2 W1+9216n1.

On (+,-) swap factors: U2=40+2(ap-a-ar), c2=min(16,largest multiple of4 <=40-2a), n2=S2-4U2, W2=512 U2-16n2. Then

    EB2=16W2+20736n2, EA2<=4c2^2 W2+9216n2.

Finally on (++), using the small quotient M<=16 and the principal contribution as above, the individual energy bounds (already divided by2048) are

    EA0<=800+4S0-32+24M<=800+4S0+352,
    EB0<=1352+4S0+352.

The joint bound is 2152+8S0-40+24M<=2496+8S0, since each saturated nonprincipal character contributes at most40 jointly (not 64). Hence multiply these low-cell bounds by2048 and the (--) bounds by512, then add the two mixed-cell numerators. The resulting integer upper bounds must be at least 2048 times the corresponding lower bounds 40(64+h), 52(64+h), 92(64+h) from (1).

## Exhaustive certificate and conclusions

The [integer checker](../sims/peak_energy_agent90.py) enumerates every tuple above within the stated necessary bounds. It uses no solver, floating point, character sample or heuristic. It checks zero surviving rows at the following (K,h lower bound) pairs:

    (32,0), (36,0), (40,0), (44,0), (48,0), (52,0),
    (56,8), (60,16), (64,32), (72,48).

The first six prove that K<=52 is impossible for independent XORs, without any peak or positive-support-size assumption other than T nonempty. For E<=5 and t>=16, the checker exhausts nonnegative (n1,...,n5) with sum j*n_j=32, verifying the two next lower bounds when K=56,60, and that every t>=24 profile is dominated by a listed pair. The last two pairs are exactly the additional high-energy possibilities for t=24. Monotonicity in the lower-bound h permits checking only the least h for each energy.

Consequently any (40,52) cover with nonempty odd-excess support, t>=16 and peak<=6, must have independent XOR sums. If the directional caps hold, it must have t=16 or20 and K>=64. The previous [empty-support exclusion](all-odd-40-52-agent90.md), all t=4/8/12 exclusions and A53's peak/cap theorem give the stated residual of the actual split. The numerical interval and original verified problem count are unchanged. This finite arithmetic certificate is not an end-to-end Lean proof.