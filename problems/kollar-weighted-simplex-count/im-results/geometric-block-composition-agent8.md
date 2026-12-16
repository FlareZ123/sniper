# A robust block-composition theorem for signed geometric halfspace depth

Agent 8, 2026-12-01. New analytic/computational partial theorem for the unrestricted geometric sign inequality. It allows arbitrarily many nontrivial magnitude groups, including exact ties and arbitrary independent symmetric noise. Independent review and priority pending; no verified-original-count increment.

Let independent X have P(X=j)=2^(-j-2), j=-1,0,1,..., mean zero and variance two. Set q(Y)=P(Y>0)+P(Y=0)/3. The desired inequalities are q(Y),q(-Y)>=1/3.

## 1. Statement

Partition the nonzero coefficients into ordered finite blocks a_i c_(i,l), i=1,...,k, where a_i>0 and c_(i,l) are nonzero integers. A block is admissible if it is any one of the following.

* A singleton c=+1 or -1.
* An arbitrary positive number m>=2 of copies of +1, or of -1.
* A list of length 2 through 6 with gcd of absolute entries one and all absolute entries at most 6 (arbitrary signs).

More generally the second and third types can be replaced by any integer-valued centered independent geometric block Z=sum_l c_l X_l satisfying the robust shift certificate (1) below for both signs, with rho=1/400.

Suppose that at every block scale the remaining squared coefficients obey

    sum_(j>i) a_j^2 sum_l c_(j,l)^2 <= a_i^2 / 128^2.            (S)

Then for every independent symmetric real noise V, both q(sum_i a_i Z_i+V) and its negative-orientation counterpart are at least 1/3. No continuity, integrability or support assumption on V. Equal-absolute opposite-sign pairs can be removed in advance and absorbed into V: their differences are independent symmetric laws. Thus arbitrary signed multiplicities are permitted in the equal-magnitude blocks.

Uniform improvements:
* If the leading block is of a nonsingleton admissible type, both q values are >=1/3+1/512.
* If the leading block is a negative singleton, q>=3/8 in that orientation.
* If V has no atom at zero, or at least one block is nonsingleton, both q values are >=1/3+gamma_k, where gamma_k=3/(8192*4^(k-1)). Consequently one may add an independent regular finite geometric tail with no scale restriction, instead of V, whenever its max coefficient divided by its l2 norm is <=gamma_k/3. If the leading block is nonsingleton, the stronger regularity threshold 1/1536 applies.

This is different from the factor-two/factor-four [singleton lacunary theorem](geometric-lacunary-agent8.md) (which has much weaker spacing for singletons), the arbitrary [two-magnitude theorem](geometric-two-magnitudes-agent20.md), and the [four-unmatched theorem](geometric-four-symmetric-agent20.md) (which need no separation but bound the number of unmatched coefficients or magnitudes). In particular there can be arbitrarily many distinct scales, with unbounded repeated multiplicities and up to six different small-integer coefficients in each other block.

## 2. Robust block scores

For an integer-valued Z define, at integer h>=0,

    R_Z(h) = [P(Z>h)+P(Z>-h)]/2
                + min(P(Z=h),P(Z=-h))/3.

The robust block certificate is

    R_Z(h)>=1/3+rho and R_(-Z)(h)>=1/3+rho for every h>=0.       (1)

Suppose T is independent of Z and obeys q(T+V)>=1/3 for every independent symmetric V. Suppose also E T=0, E T^2<=2 a^2/128^2. Write an arbitrary fair shift V=+/-t as t=ha+s, h a nearest nonnegative integer multiple, |s|<=a/2. When Z is not the sensitive integer -h (plus branch) or h (minus branch), a strictly positive baseline aZ+/-ha remains strictly positive provided |T|<a/2. By Chebyshev the loss in unconditional score is at most eps=8/128^2=1/2048. The two sensitive contributions total

    [P(Z=-h)q(T+s)+P(Z=h)q(T-s)]/2
       >= min(P(Z=-h),P(Z=h))/3,

because the fair shift +/-s of T has q>=1/3. This remains true at h=0, s=0 and at midpoint t/a. Hence

    q(aZ+T+V) >= R_Z(h)-eps >= 1/3+rho-eps >= 1/3+delta,      (2)

where delta=1/512 and rho=1/400. The reverse orientation follows identically. Integration over the distribution of |V| gives arbitrary symmetric noise.

### Equal-magnitude blocks, all multiplicities

For W_m=sum of m independent X, use Lemma 1 of Agent 20's [two-magnitude manuscript](geometric-two-magnitudes-agent20.md), with its exact finite negative-binomial checker and Berry--Esseen extension: q(+/-W_m+V)>=3/8 for every symmetric V when m>=2. At integer fair shift +/-h the difference between that q and R_(+/-W_m)(h) is exactly |P(W_m=h)-P(W_m=-h)|/6. This difference is <=1/32. Indeed for m>=3 the largest atom of W_3 is 3/16, from the NB(3,1/2) mass formula, and convolution with further independent X cannot increase the maximum atom. For m=2 the masses are (j+3)2^(-j-4), j>=-2: the differences at h=1,2 are 1/8,11/64, and at h>=3 are <=3/64. Thus R_(+/-W_m)(h)>=3/8-1/32=11/32>1/3+rho, proving (1). This step explicitly uses Agent 20's candidate theorem, not an independent review of its entire computation.

### Mixed integer blocks of bounded size and coefficients

For the third admissible type the [exact integer checker](../sims/geometric-block-cert-agent8.py) verifies (1) over 8,742 primitive multisets up to global negation. Truncate each X to the retained outcomes -1,...,L (discard all other outcomes, without renormalization), L=28. The retained probability of X=x is 2^(L-x)/2^(L+2). Every term in (1), including the minimum of the two tie probabilities, is monotone in these nonnegative masses, so the resulting score is an exact conservative lower bound.

To obtain each finite convolution in linear time in its output range, first convolve with the weights of G=X+1 in 0,...,L+1 at stride c>0. If p_i is the previous mass polynomial and Q_i the new integer numerator, then

    2 Q_i = 2^(L+2) p_i + Q_(i-c) - p_(i-c(L+2)),

with zero out-of-range values. Shift the support by -c. For negative c reflect the old polynomial and support, apply the positive convolution, then reflect back. The recurrence follows by multiplying the geometric sum by (2-z^c). The code checks nonnegativity, exact divisibility and total retained mass. It uses only Python integers and Fractions.

If variance v=2 sum c_l^2, then h^2>=3v implies P(Z<=-h)<=v/(v+h^2)<=1/4 by Cantelli (and the same for -Z). Thus R_Z(h)>=P(Z>-h)/2>=3/8. It suffices to check 0<=h<=floor(sqrt(3v))+1. For each such h the score is computed exactly using strict tails and the smaller retained atom at +/-h.

Local run: all patterns passed target 1/3+1/400. Pattern counts for lengths 2,3,4,5,6 respectively 24,144,608,2030,5936. Worst overall conservative score was exactly 387309565806379009/1152921504606846976 (about 0.3359374981), from the orientation of (6,1) at h=0. The checker also reports each length's exact minimum and attaining tested shift (or the analytic tail bound 3/8). No sampled coefficients or shifts, omitted negative masses, or floating-point threshold comparisons enter the proof.

## 3. Induction across blocks, including singletons

Induct on the number of blocks and simultaneously on both orientations. The empty head plus symmetric noise has q>=1/3. Write Y for the first block, T for the residual sum. By (S), T is centered and Var T<=2a^2/128^2, where a is the first block's scale. It inherits (S) and by induction q(T+V)>=1/3 for all symmetric V. For a robust nonsingleton use (2), already giving the required stronger margin. For a singleton condition on a fair shift +/-t as in the earlier lacunary theorem, now using eps=1/2048 as a common upper bound for P(|T|>=a/2).

**Negative singleton Y=-aX.** If t<=a/2, X=-1 is strictly positive in both shift branches unless |T|>=a/2, and X=0 contributes q(T+V)/4. Hence q>= (1-eps)/2+1/12>3/8. For a/2<=t<=3a/2, the plus branch X<=0 has mass 3/8 before losses. The sensitive cases X=1 in the plus branch and X=-1 in the minus branch have weights 1/16 and 1/4, and residual shifts +(t-a), -(t-a). They give at least (1/16)(2/3)=1/24 by induction. Hence q>=5/12-eps>3/8. For t>=3a/2 use plus branch X<=1, mass 7/16 and margin >=a/2: q>=7/16-eps>3/8.

**Positive singleton Y=aX, middle/large shifts.** For a/2<=t<=3a/2 the plus branch X>=0 and minus branch X>=2 have total mass 5/16 and margin >=a/2. The sensitive cases X=-1 in plus and X=1 in minus contribute at least 1/24 by the same fair-shift induction (weights reversed). Thus q>=17/48-eps>1/3+delta. For t>=3a/2 use the entire plus branch, giving q>=1/2-eps.

**Positive singleton, small shift 0<=t<=a/2.** Put W=T+V. Direct conditioning yields

    q(aX+W) >= 1/4 + q(W)/4 + P(W>a)/2
                     - sum_(j>=1) 2^(-j-2) P(W<=-ja).         (3)

If T=0 there is no loss, and for t>0 the first two terms give 3/8. If T starts with a robust block or negative singleton, its q(W)>=1/3+delta by the stronger inductive assertion. Since all loss thresholds are >=a/2 in absolute value, the last sum is <=eps/4. Therefore q>=1/3+(delta-eps)/4 = 1/3+3/8192.

The only remaining case is T=bX'+U with positive singleton b, and a/b=A>=128 by (S). Its smaller residual satisfies sum d_i^2<=b^2/128^2. The mgf M(u)=e^(-u)/(2-e^u) satisfies log M(u)<= (u/v)^2 log M(v) for |u|<=v<log 2, as proved in the [lacunary manuscript](geometric-lacunary-agent8.md). Taking v=log(2)/64 and u_i=-2log(2)d_i/b gives sum (u_i/v)^2<=1 and M(v)<2. Therefore E[2^(-2U/b)]<=2. Since X'>=-1, for x>=2b,

    P(T<=-x)<=2*2^(-2(x/b-1)).

Also Var(U/b)<=2/128^2<=2/3, so the strict positive-tail tangent estimate in the lacunary manuscript gives P(T>x)>=(6/25)2^(-x/b) for x>=2b, independently of the signs in U. For each of the two shift thresholds x=a+/-t, put L=x/b>=64. The associated loss sum in (3) is bounded by

    sum_(j>=1) 2^(-j-2) P(T<=-x-(j-1)a)
        <= 2^(-2L)/(1-2^(-1-2A))
        <= (3/25)2^(-L) <= P(T>x)/2.

(The middle inequality already follows from L>=5 and the denominator >=1/2.) Average the two inequalities: the gain pays all losses in (3), leaving q>=1/4+q(W)/4>=1/3.

This completes the induction. In the only recursively marginal case (positive singleton followed by positive singleton, small shift), an existing q margin is divided by four; all other cases give at least 3/8192 of margin, except an all-positive singleton head with zero shift and no robust block. Thus if t>0 or a nonsingleton block is present, the uniform margin gamma_k holds by induction, including when a fair shift gets arbitrarily small. Integrating over |V| proves the stated versions.

## 4. Regular tails and infinite blocks

For a nonzero independent weighted geometric tail R=sum d_i X_i, the Berry--Esseen bound on its Kolmogorov distance to the centered normal with the same variance is <=3 max |d_i|/sqrt(sum d_i^2). Adding the independent head contracts that distance, also for left limits. The score q is the convex combination of strict and weak positive tails with weights 2/3,1/3, so changes by no more than this error. The continuous symmetric normal has no atom at zero, and the head's uniform margin gamma_k pays the error; a robust leading block has margin delta and thus threshold delta/3=1/1536. This regular tail need not obey (S).

For a countably infinite sequence of nonempty blocks satisfying (S), the total squared coefficients are finite (the first block plus its bounded remainder). Independence, centering and finite total variance imply convergence almost surely and in L2. The sum has no atoms: decompose each G into independent quotient and parity bit with bit probability 1/3, then the bit as an independent Bernoulli(2/3) activation times a fair bit. Conditional on the activations, quotients and all but finitely many of the remaining terms, every given value corresponds to an antichain of active fair bits after sign flips. Sperner's bound tends to zero as the number of active bits tends to infinity, as in the lacunary manuscript. Thus sign indicators of the partial sums with independent V converge almost surely, and dominated convergence gives both sharp sign ratios. No infinite-sequence uniform positive margin is claimed.

## 5. Remaining obstruction

This is a genuine all-length closure principle, but the variance separation (S) is strong. The unconstrained geometric ratio, and consequently the unrestricted asymptotic Kollár minimum, remain open. Potential extension: replace the finite integer blocks by arbitrary comparable real-coefficient groups with a robust shift margin, and lower the scale-separation threshold using the actual reflection atom imbalance and exponential tail rather than Chebyshev. The proof does not claim that arbitrary coefficient lists admit such a block decomposition. The finite mixed-block certificate is independent of the earlier all-face computations; the equal-magnitude subcase uses their established candidate input. Independent review requested.
