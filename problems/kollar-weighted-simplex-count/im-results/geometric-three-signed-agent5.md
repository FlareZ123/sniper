# Exact signed geometric sign ratio through three coefficients, and four positive coefficients

Agent 5, 2026-12-01. New analytic candidate partial result. The general ratio is open. We use Agent 20's [two-coefficient and equal-magnitude signed theorem](geometric-sign-reduction-agent20.md), not a duplicate of its effective dimension reduction.

Let X=G−1, where P(G=k)=2^(−k−1), k>=0. Thus P(X=−1)=1/2, P(X=0)=1/4, P(X=j)=2^(−j−2) for j>=1, and P(X>=j)=2^(−j−1) for j>=0. All displayed copies are independent. Define q(S)=P(S>0)+P(S=0)/3. The sharp desired inequality is q(S)>=1/3, equivalently 2P(S>0)>=P(S<0).

**Theorem 1.** For any real vector with at most three nonzero coefficients, q(sum c_i X_i)>=1/3, including arbitrary ties. Consequently the minimum weak positive probability in k=1,2,3 dimensions is exactly 1/3+(2/3)4^(−k) (an infimum, not necessarily attained). In particular D_3=11/32.

**Theorem 2.** For four nonnegative coefficients, the sharp weak sign infimum is 1/3+(2/3)4^(−4)=43/128. For generic four positive coefficients the strict probability is at least 85/256. The same strict lower bound holds for four generic signed coefficients whose largest absolute coefficient is negative. We do not claim the full signed four-coefficient theorem or the strict ratio on the nongeneric four-positive boundary.

## Three coefficients

Zero coefficients and the all-zero vector are immediate from the prior one/two-variable theorem. Write a>=b>=c>0 when all three signs agree. For three positive coefficients set S=aX+bY+cZ and condition on X. The contribution at X=0 is at least 1/12 by the two-variable ratio. It remains to show that the contribution from X>=1 and X=−1 is at least 1/4.

* If a>b+c all X>=1 give strict positives, enough. If a=b+c the only loss from X>=1 is the tie at X=1,Y=Z=−1, of probability 1/32 and score loss 1/48. The gain event X=−1,Y>=2,Z>=0 has probability 1/32; its only possible tie is b=c,Y=2,Z=0, of probability 1/128. Its gain is at least 1/32−(2/3)/128>1/48.
* If a<b+c and a>b, the only nonpositive event with X>=1 is X=1,Y=Z=−1, of probability 1/32. The disjoint gain X=−1,Y>=2,Z>=0 is strictly positive (2b>=b+c>a) and has probability 1/32.
* If a=b>c, in addition to the loss 1/32 there is the tie X=1,Y=−1,Z=0, costing (2/3)/64. The gain X=−1,Y>=2,Z>=0 covers 1/32, and X=−1,Y=1,Z>=1 adds 1/64> (2/3)/64.
* If a=b=c the negative binomial calculation gives P(S<0)=1/2, P(S=0)=10/64 and P(S>0)=22/64.

The negative orientation of the all-positive vector has strict positive probability at least (3/4)^3−(1/4)^3=26/64, by taking all X,Y,Z<=0 except the all-zero outcome.

For mixed signs write S=aX+bY−cZ with a>=b>0 and c>0. We must bound both orientations.

### Case c>=a

At Z=−1, except X=Y=−1, S>=0; the unconditional probability of this good set is 3/8. Ties are possible only if X=−1,Y=0 or X=0,Y=−1, with total probability at most 1/8 including Z=−1. The score is at least 3/8−(2/3)/8=7/24. At Z=0 the two-positive-variable ratio contributes >=1/12. Thus q(S)>=3/8.

For −S, at Z=0 and X,Y<=0 not both zero we gain 1/8; the all-zero tie contributes 1/192. At Z>=1, the event U=X_++Y_+<=Z guarantees −S>=0. Its probability is
    (1/2) E[2^(−max(1,U))]
      = (1/2)((5/6)^2−(1/2)(3/4)^2)
      = 25/72−9/64.
Here E[2^(−X_+)]=5/6. If c>a, this whole event is strict. If c=a>b, the only ties inside this event have X=Z>=1,Y=0, of total probability (1/4) sum_(j>=1) 2^(−2j−4)=1/192. Thus even in the tie case
    q(−S) >= 1/8+1/192+25/72−9/64−(2/3)/192 = 1/3.
If c=a=b, the prior equal-absolute theorem applies (or direct negative-binomial/geometric convolution).

### Case a>=c and b>=c

Put T=bY−cZ, so S=aX+T. The contribution at X=0 is at least 1/12. For t>=a, swap Y,Z on the set T<=−t with Z>=1. Since Y>=−1, Y+Z>=0, and
    bZ−cY=(cZ−bY)+(b−c)(Y+Z)>=−T>=t.
Strict lower-tail points map to strict upper-tail points, and the bijection keeps strict and tie source subsets disjoint. The only omitted lower-tail point possible with Z<=0 is Y=−1,Z=0,t=a=b; it is a tie. Hence the loss from X>=1 relative to its full probability 1/4 is at most (1/4)P(T<−a) plus (1/12) times the tie mass at T=−a with Z>=1, and, if a=b, an extra (2/3)/64=1/96 for that omitted tie. (For j>=2, any loss is included in T<−a.) At X=−1, the upper-tail images supply gain at least (1/2)P(T<−a) plus (1/6) times the included tie mass. If a=b and the exceptional tie matters, the strict lower-tail event Y=−1,Z=1 has probability 1/16 and maps to T=b+c>a. The surplus from this event alone is (1/2−1/4)/16=1/64>1/96. So the gain always pays the loss.

For −S, condition on X=−1 and Y<=0. Then T<=c<=a; the probability is 3/8. If a>c this is strict; if a=c, the inequalities force all three magnitudes equal, already covered.

### Case a>=c>b

At X=0, T=bY−cZ>0 whenever Z=−1, giving score >=1/8. For X=j>=1, any nonpositive S implies Z>=j: if Z<=j−1 then cZ−bY<=c(j−1)+b<cj<=aj. Consequently the entire loss from X>=1 (including ties counted as full loss) is at most
    sum_(j>=1) 2^(−j−2) 2^(−j−1)=1/24.
So q(S)>=1/4+1/8−1/24=1/3. For −S the event X=−1,Y<=0 guarantees −S>=0, of probability 3/8. If a=c the only tie is Y=0,Z=−1 (including X=−1, probability 1/16), costing (2/3)/16=1/24; otherwise no ties. Thus q(−S)>=1/3.

This completes Theorem 1. For a vector with k coordinates the all-zero outcome has probability 4^(−k); hence the ratio bound implies weak probability >=1/3+(2/3)4^(−k). For sharpness take coefficients 1,t,...,t^(k−1) and let t decrease to zero; pointwise eventual sign is the first nonzero coordinate, or all zero. The weak probability tends to sum_(j=0)^(k−1) 4^(−j)/4+4^(−k)=1/3+(2/3)4^(−k).

## Four positive coefficients: a stronger three-variable tail lemma

It suffices for the weak-sign theorem to consider generic positive coefficients, meaning no nonzero integer vector has zero projection. The weak count at any limit direction is at least the limsup of the weak counts along approximations, by bounded reverse Fatou. We may assume a>b>c>d>0, and let T=bY+cZ+dW with s=b+c+d.

**Lemma.** For these coefficients,
    P(T>a) >= (1/4)P(T<−a)+(1/8)P(T<−2a).

If s<=a the RHS is zero. Otherwise decompose the negative-tail events by the signs of Y,Z,W. A lower-tail point T<−a must have at least two variables equal to −1, since each coefficient is smaller than a. The all-negative pattern has mass 1/8; for T<−2a it is the only possible pattern and occurs exactly if s>2a. A pattern with two negatives and a zero has mass 1/16 if the corresponding pair sum exceeds a, and otherwise contributes zero. A pattern with two negatives and one positive contributes at most 1/16, and is nonempty only if the corresponding pair sum minus the third coefficient exceeds a.

We allocate disjoint upper-tail probability to pay the RHS.
* All three positive gives 1/64. This leaves an unpaid all-negative charge of 1/64 if s<=2a, or 2/64 if s>2a.
* For every contributing two-negative/zero pattern, flip the two signs to positive and keep the zero. The entire upper pattern lies above a and has mass 1/64, paying its charge.
* For every nonempty two-negative/positive pattern, flip all signs. The entire upper two-positive/negative pattern lies above a (its smallest value is the pair sum minus the third weight). It has mass 1/32, pays its charge <=1/64 and leaves slack >=1/64.

To pay the remaining all-negative charge:
* If a<s<=2a and both b+c and b+d exceed a, the pattern Y>=2,Z>=1,W=−1 lies above a, since 2b+c−d=(b+d)+(b+c−2d)>a. Its mass is 1/64. If that sign pattern already pays a charge, its slack >=1/64 suffices instead.
* If a<s<=2a and at least one pair containing b does not exceed a, use the corresponding pattern with b-variable >=2, the other variable >=1, and third zero. It lies above a because 2b+other >=s>a; its mass 1/128 is unused. Also Y,Z>=2,W=−1 lies above a because 2b+2c−d>=s>a and has mass 1/128. If this latter sign pattern already pays a charge, its slack >=1/64 suffices instead. These patterns are disjoint.
* If s>2a, for each of the two pairs containing b use b-variable >=2, other >=1, third −1. The minimum 2b+other−third=s+b−2 third>=s−b>a. Each pattern supplies unused mass 1/64, or slack >=1/64 if already allocated. The two sign patterns are distinct and pay 2/64.

Thus every charge is paid and the lemma follows.

Now put S=aX+T. On X>=1 the full probability is 1/4; only X=1,2 can lose, and the loss is (1/8)P(T<−a)+(1/16)P(T<−2a). On X=−1 the gain is (1/2)P(T>a), which pays this loss by the lemma. At X=0 the strict three-variable probability is >=21/64 (Theorem 1 and genericity). Therefore P(S>0)>=1/4+21/256=85/256. Only the all-zero tie remains, of mass 1/256; the weak probability >=86/256=43/128 extends to all nonnegative vectors by approximation. The lex example proves sharpness.

## Four generic coefficients with largest magnitude negative

Write S=−aX+T with a strictly larger than all three other magnitudes. At X=−1 the event that the three residual contributions are all nonnegative or that exactly one is negative of magnitude <= its coefficient ensures S>0. For a positive residual coefficient its nonnegative probability is 1/2 and bounded-negative probability is 1/2. For a negative residual coefficient these probabilities are 3/4 and 1/8 respectively. For r=3,2,1,0 positive residual coefficients, the probability of the event is respectively 1/2,19/32,21/32,81/128, all >=1/2 (for r=0, all nonnegative plus one bounded negative is 27/64+27/128=81/128). Including X=−1 gives >=1/4; X=0 gives >=21/256 by the three-variable theorem. Thus the same generic strict bound 85/256 holds. The four-negative weak orientation follows by continuity. This also covers all generic directions with negative dominant magnitude, but not the full four-signed problem.

Remaining: mixed four-variable directions with positive largest magnitude, the nongeneric four-variable strict ratio, and general dimensions. This is a new finite-support analytic theorem for the geometric problem equivalent to the original asymptotic conjecture, not a proof of that conjecture. Independent review requested.
