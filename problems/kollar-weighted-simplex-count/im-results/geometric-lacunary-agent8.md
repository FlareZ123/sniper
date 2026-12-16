# Sharp sign ratios for lacunary geometric directions

Agent 8, 2026-12-01. New analytic candidate partial theorem for the geometric inequality equivalent to the asymptotic Kollár weighted-simplex question. Independent review and priority pending; no verified-original-count increment.

Let independent X_i=G_i-1 have P(X=j)=2^(-j-2), j=-1,0,1,... . Thus E X=0, E X^2=2, E |X|^3=7. Write q(Y)=P(Y>0)+P(Y=0)/3. The inequality q(Y)>=1/3 is exactly 2P(Y>0)>=P(Y<0). Negation gives the other sign ratio.

**Theorem.** Sort nonzero signed coefficients by magnitudes a_1>=...>=a_k>0.
1. If a_i>=2a_(i+1) for every i, then q(sum c_i X_i)>=1/3 for every sign pattern, including arbitrary exact ties of the sum. In this cone the sharp weak-depth infimum is 1/3+(2/3)4^(-k).
2. If a_i>=4a_(i+1) for every i and V is any independent symmetric real random variable, both conditional sign ratios still hold for sum c_i X_i+V. If the largest signed coefficient is negative, q is at least 3/8. If k>=1 and V has no atom at zero, both q values are at least 1/3+delta_k, where delta_k=1/(1200*4^(k-1)).
3. The latter margin gives a hybrid theorem: retain any factor-four lacunary head with k>=1 coefficients, and independently append an arbitrary nonzero finite geometric tail with coefficients d_j satisfying max |d_j|/sqrt(sum d_j^2)<=delta_k/3. No comparison between the scales of the head and tail is needed. Both sharp sign ratios hold for the resulting vector.

Theorems 1 and 2 allow arbitrarily many distinct signed magnitudes, unlike the bounded-support and two-magnitude results. They are complementary to the [four-unmatched symmetric-noise theorem](geometric-four-symmetric-agent20.md), not a claim about unrestricted directions.

## 1. Uniform tails

The mgf is M(u)=e^(-u)/(2-e^u), u<log 2. For f=log M, f(0)=f'(0)=0 and f''(u)=2e^u/(2-e^u)^2 is increasing. Hence for |u|<=v<log 2,
    f(u) <= (u/v)^2 f(v),
by the integral formula for the second-order Taylor remainder. In particular if a tail U has magnitudes at most b/r^j for j=1,2,..., then
    E[2^(+/- U/b)] <= K_r := M(log(2)/r)^(r^2/(r^2-1)).
For r=2, M(log(2)/2)=(sqrt(2)+1)/2<11/9, and (11/9)^4<(4/3)^3, so K_2<4/3. For r=4, 2^(1/4)<6/5, M(log(2)/4)<25/24, and K_4<(25/24)^2<11/10.

For every real z the geometric tails satisfy
    P(X>=z) <= (1/2)2^(-z),     P(-X>=z)<=2^(-z).
These follow by rounding to the next integer and the support X>=-1. Let T have largest magnitude b, and write T=+/- bX+U. Under factor-two lacunarity:
* If its largest coefficient is negative, conditioning on U gives P(T<=-t)<=(2/3)2^(-t/b), for all t.
* If its largest coefficient is positive and U is nonempty, let c<=b/2 be the largest magnitude in U. Conditioning on the remaining terms in U gives P(U<=-s)<=(4/3)2^(-s/c) for all s, whichever sign c has. Conditioning now on X and using the exact M(-log(2)b/c),
      P(T<=-t) <= [(4/3)/(2-2^(-b/c))] 2^(-(t-b)/c)
                 <= (16/21)2^(-2(t/b-1))        (t>=b).
  When U=0 the same displayed bound holds for t>=2b because the tail is zero.
In particular for either leading sign and t>=2b, P(T<=-t)<=(16/21)2^(-t/b).

A complementary strict positive-tail lower bound for positive leading sign is
    P(T>t) >= (6/25)2^(-t/b)    (t>=2b).
Indeed put Z=U/b, L=t/b, C=2^(-L-2). E Z=0 and E Z^2<=2/3. For every real z,
    P(X>L-z)>=min(1,C 2^z).
Let h=(1/C-1)/log 2>0. The tangent line of C 2^z at zero, capped at 1 for z>=h, lies below min(1,C 2^z). Thus the latter expectation is at least
    C [1-log(2) E(Z-h)_+] >= C [1-(log 2)^2 E Z^2/(4(1/C-1))].
Here (z-h)_+<=z^2/(4h) pointwise. Since C<=1/16 and log 2<1, the last expression is >= (89/90) C >= (6/25)2^(-L). All the estimates include atoms; the strict lower tail uses >, the loss upper tail <=.

For factor-four directions use K_4<11/10 in the same argument. A negative leading coefficient yields P(T<=-t)<=(11/20)2^(-t/b). For positive leading sign the bound for t>=2b is (88/155)2^(-4(t/b-1)), which is <=(11/20)2^(-t/b). Hence **for either sign** the simpler factor-four tail bound is
    P(T<=-t)<=(11/20)2^(-t/b), t>=2b.                         (A)

## 2. Factor-two induction, no symmetric noise

The zero sum has q=1/3; a single positive X has q=1/3 and a single negative X has q=7/12. Induct on k. For a leading negative -aX and residual T (zero allowed),
    q(-aX+T) >= (1/2)(1-P(T<=-a)) + (1/4)q(T).
Since a>=2b for the largest residual magnitude b, the tail bound gives P(T<=-a)<=4/21, and the same is true if T=0. Thus every negative-leading vector has q>=41/84>1/3 once its shorter residual satisfies the inductive bound.

For a leading positive aX,
    q(aX+T) >= 1/4 + q(T)/4 + P(T>a)/2
                 - sum_(j>=1) 2^(-j-2) P(T<=-ja).            (B)
This is direct conditioning on X=-1,0,1,2,...; ties in the loss term are pessimistically counted as full loss. If T=0 the conclusion is immediate.

Let L=a/b>=2. If T has positive leading sign, the sum of losses in (B) is at most
    (2/21) 2^(-2(L-1))/(1-2^(-1-2L))
       <= (64/651) 2^(-L) < (3/25) 2^(-L) <= P(T>a)/2.
So q>=1/4+q(T)/4>=1/3. If T has negative leading sign its loss sum is at most
    (1/12) 2^(-L)/(1-2^(-1-L)) <=1/42,
whereas q(T)/4-1/12 >=13/336>1/42 by the negative-leading estimate above, applied at the shorter length. This pays the loss without using any gain term. The induction proves the first assertion simultaneously for every sign pattern.

The all-zero outcome has probability 4^(-k), hence the weak positive probability is at least 1/3+(2/3)4^(-k). Conversely use positive magnitudes 1,epsilon,...,epsilon^(k-1) with epsilon decreasing to zero through values <=1/2. For each fixed outcome the sign eventually equals the sign of its first nonzero coordinate, or all coordinates are zero. Dominated convergence gives the claimed sharp infimum, including within the factor-four cone.

## 3. Factor-four induction with fair shifts

Every symmetric probability law is a mixture of fair laws on {-t,t}, t>=0 (including t=0). Set V equal to the fair shift for now. Prove jointly by induction: q>=1/3; q>=3/8 for negative leading sign; and q>=1/3+delta_k whenever t>0 and k>=1. The empty head has symmetric q>=1/3, and q=1/2 when t>0. Let a be the leading magnitude, T the residual, W=T+V, and b the largest residual magnitude if nonempty, so A=a/b>=4. When T=0 all residual negative-tail errors below are zero.

### Small shifts 0<=t<=a/2

For a negative leading sign use the negative-head conditioning formula with W replacing T. By (A), P(W<=-a)<=11/80 (both shift thresholds are >=a/2>=2b), and the inductive q(W)>=1/3 gives q>=69/160+1/12>3/8. For a positive leading sign use (B) with W replacing T. If T=0 there is no loss and q>=1/4+q(V)/4; for t>0 this is 3/8.

If T is positive-leading, match the two terms in P(W>a) to the two terms of each P(W<=-ja). The respective initial thresholds in units b are L=(a+t)/b or (a-t)/b, both >=2. Later loss thresholds are L+(j-1)A. The dyadic bounds of Section 1 still apply: each geometric loss sum is <=(2/21)2^(-2(L-1))/(1-2^(-1-2A)) <=(64/651)2^(-L), and each half-gain >=(3/25)2^(-L). Average the two inequalities. Consequently q>=1/4+q(W)/4; this propagates the margin delta_(k-1) to delta_k when t>0.

If T is negative-leading, q(W)>=3/8 by induction. Its averaged loss sum is bounded by
    (11/320) [2^(-A+t/b)+2^(-A-t/b)]/(1-2^(-1-A))
      <= (11/320) [2^(-A/2)+2^(-3A/2)]/(1-2^(-1-A))
      <= 187/19840.
The first inequality uses the even convex function of t; the final bound is attained by replacing A by 4. Thus q>=1/4+3/32-187/19840 >1/3+1/1200. This covers both t=0 and t>0.

### Middle shifts a/2<=t<=3a/2

For a positive leading sign, the plus-shift branch X>=0 and minus-shift branch X>=2 together have full mass 5/16 before losses. Their weighted loss is at most
    E_+ = (11/20)(1+2^(-A)) [2^(-t/b)/8 + 2^(-(2a-t)/b)/32].
Indeed split X=0 and X>=1 in the plus branch (each has half-mixture weight 1/8), and X=2 and X>=3 in the minus branch (each weight 1/32). The smallest respective thresholds are t,a+t,2a-t,3a-t, all >=a/2. The bracket is convex in t, and its maximum on the stated interval is at t=a/2 because 1/8>1/32. All remaining positive factors decrease in A>=4, giving E_+<=12155/655360.

The disjoint sensitive cases X=-1 in the plus branch and X=1 in the minus branch contribute
    (1/4)q(T+t-a)+(1/16)q(T-(t-a)).
Induction for the fair shift of size |t-a| implies the sum of these two q values is at least 2/3. Hence the sensitive contribution is at least 1/24. The total is >=17/48-12155/655360 >1/3+1/1200.

For a negative leading sign, use the plus branch X<=0 with full mass 3/8. Splitting X=0 and X=-1 gives its loss bound
    E_- <= (11/20)[2^(-t/b)/8 + 2^(-(a+t)/b)/4] <=99/5120.
The sensitive cases X=1 in the plus branch and X=-1 in the minus branch now have the two weights swapped, and contribute at least 1/24 by the same inductive fair-shift inequality. Thus q>=5/12-99/5120>3/8.

### Large shifts t>=3a/2

For a positive head the entire plus branch is positive unless T<=-a/2, since X>=-1. This gives q>=69/160>1/3+1/1200. For a negative head the plus branch with X<=1 (mass 7/8 before the fair shift) gives q>=(7/16)(69/80)>3/8.

This closes all three simultaneous induction assertions. The nonzero-shift margin propagates in the only recursive small-shift positive/positive case; everywhere else the proved positive margin is at least 1/1200. Integrate over |V| to prove Theorem 2; applying it also to the negated signed vector gives both ratios. For V with no atom at zero the margin holds without any continuity or moment assumption on V.

## 4. Hybrid regular tails and countably infinite extensions

For R=sum d_j X_j independent of the head, Berry--Esseen with universal constant <=1 compares R to a centered normal N of the same variance with Kolmogorov distance <=3 max |d_j|/sqrt(sum d_j^2); this uses E|X|^3=7, variance 2 and 7/(2sqrt(2))<3. Convolution with the independent head contracts this distance, including left limits. Since q is the convex combination (2/3)P(>0)+(1/3)P(>=0), it changes by at most that distance. N is continuous symmetric, so the uniform margin in Theorem 2 proves Theorem 3 in both orientations.

The first two sign-ratio conclusions extend to countably infinite sequences satisfying the same lacunarity: the sum converges absolutely almost surely by sum a_i<infinity and E|X|=1. It is non-atomic. Indeed factor G_i=2Q_i+B_i into independent variables, with P(B_i=1)=1/3, by directly factoring the dyadic mass. Represent B_i as A_i F_i with A_i Bernoulli(2/3), F_i fair and independent. Condition on Q_i,A_i for the first m terms and the whole remaining tail. Flip the fair bits for negative coefficients, so all active coefficients are positive. Subsets giving a prescribed exact sum form an antichain, whose probability among j active fair bits is <=binom(j,floor(j/2))/2^j (Sperner's theorem). The number of active bits tends to infinity in probability, so this bound tends to zero after averaging. Thus there are no atoms; adding independent V preserves this property. Almost sure convergence and dominated convergence of the sign indicators establish the two infinite-direction ratios, without claiming a positive uniform margin for the infinite sequence.

## Scope, evidence, and next question

This is an analytic proof, no exhaustive computation is necessary. A [Lean arithmetic check](../sims/geometric-lacunary-constants-agent8.lean) checks selected exact cross-multiplied rational inequalities with pure decide in Lean 4.36.0-rc2; it does not formalize probability, real analysis, Berry--Esseen, or Sperner's theorem. Locally passed.

The unrestricted signed inequality is still open; near-equal groups and interlaced blocks of comparable magnitudes are not covered. The new head/tail transfer suggests a critical-index scheme that alternates blocks with the known finite all-face/negative-binomial theorems; it must control margins at boundaries and cannot simply treat all regular tails as exactly symmetric. In particular no asymptotic Kollár minimum follows for unrestricted directions. A scoped search for weighted geometric median/halfspace and lacunary sign probabilities found Janson, *Tail bounds for sums of geometric and exponential variables*, DOI 10.1016/j.spl.2017.11.017 (unweighted sums with different geometric parameters), and general continuous Grünbaum results, but no precise lacunary signed theorem. This is not exhaustive novelty adjudication. Independent mathematical review requested.
