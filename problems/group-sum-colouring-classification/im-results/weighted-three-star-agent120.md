# Sharp universal nowhere-zero stars at order 2 times a power of 3

Agent 120; 2026-12-11. Issue #4085 companion, author-level theorem; not a new solution of Problem 3.5. This closes the weighted p=3 case left open by A34, `optimal-star-wieferich-agent34.md` (read blob 3fb0bf7845f64332ca23a4a50a4f5b7395587b29). The proof below does not assume any Wieferich-prime conjecture. External priority and independent nonauthor review remain pending.

## Theorem

For every integer n >= 2, the minimum number of leaves of a single star whose nowhere-zero group-sum chromatic count distinguishes every pair of nonisomorphic finite abelian groups of order h=2*3^n is exactly

    m = 3^floor(n/2)+1.

Here a nowhere-zero edge labeling uses elements of H\{0}; its induced vertex label is the sum of incident edge labels, and adjacent vertex labels must differ. All counts concern the labeled star (the same convention as A34). The star is selected independently of the group type.

## 1. Count difference and sharp lower bound

For a group H of size h let t_H(d)=|{x in H : d x=0}|, including t_H(0)=h. The number of ordered r-tuples of nonzero labels with prescribed sum b is

    ((h-1)^r-(-1)^r)/h + (-1)^r [b=0].

This follows from the one-step recurrence A_{r+1}(b)=(h-1)^r-A_r(b). For a selected set of k>=1 bad leaves (leaf and center labels equal), their edge labels must all equal the same nonzero x; the remaining labels sum to (1-k)x. Inclusion-exclusion, cancelling all terms depending only on h between H and K, gives

    Z_H(K_{1,m})-Z_K(K_{1,m})
      = (-1)^m sum_{k=1}^m binom(m,k)(t_H(k-1)-t_K(k-1)).        (1)

Every H at this order has a unique factor C_2 and a 3-primary partition lambda of n. Write S_i(lambda)=sum_a min(a,i) over its parts, S_0=0. For d>0,

    t_H(d)=gcd(2,d)*3^S_{v_3(d)}(lambda).

Put s=floor(n/2). The values S_1,...,S_s determine lambda: their consecutive differences count the parts at least i, and at most one part can exceed s since n<=2s+1. The total n determines that part's excess. The two partitions (s,s) and (s+1,s-1), omitting zero, with a part 1 appended to both for odd n, agree through S_{s-1} and differ at S_s. If m<=3^s, every positive d=k-1 sampled in (1) has v_3(d)<s. Thus those groups cannot be distinguished.

At m=N+1, N=3^s, define for 1<=i<=s

    C_i = sum_{1<=a<=3^(s-i), 3 not dividing a} g(a) binom(m,1+a*3^i),
    g(a)=1 for odd a, 2 for even a.

Then C_s=1 and the difference in (1), apart from sign, is the difference of the signatures sum_i C_i*3^S_i. All C_i are positive. For n=2,3 the profiles S_1 are totally ordered. For n=4 the (S_1,S_2) profiles are (1,2),(2,3),(2,4),(3,4),(4,4); for n=5 they are (1,2),(2,3),(2,4),(3,4),(3,5),(4,5),(5,5). Thus positivity already handles s<=2. From now on assume s>=3.

## 2. Exact weighted valuations

For i<s set r=s-i, b=a*3^i, and B_a=binom(N,b)/3^r. The product formula

    binom(N,b) = (N/b) product_{j=1}^{b-1} ((N-j)/j)

shows B_a is an integer unit modulo 3 and B_a=(-1)^(a-1)/a modulo 3: each product factor is a 3-adic unit equal to -1 modulo 3 (v_3(j)<s). Summing over the pairs 3l+1,3l+2 gives alternating block sums 2*(-1)^l. Since there are 3^(r-1) blocks, sum B_a=2 modulo 3.

By pairing a with 3^r-a, the unshifted coefficients B_a are equal and the weights sum to 3. Using binom(N+1,b+1)=binom(N,b)(N+1)/(1+b), and inverses of 3-adic units modulo 9,

    C_i/3^r = (3/2) sum B_a - 3^i sum g(a)*a*B_a    (mod 9).

The second term vanishes for i>=2. For i=1, r>=2, the second sum modulo 3 is sum g(a)(-1)^(a-1)=-3^(r-1) (equally many odd and even a), again giving zero after multiplication by 3. Therefore, for every i<s,

    v_3(C_i)=s-i+1,     C_i/3^(s-i+1)=1 (mod 3).                 (2)

In particular the weighted case at p=3 has an extra factor 3 and a common normalized unit, even though 3 is not Wieferich to base 2. This is precisely why the unweighted first-order argument does not settle it.

## 3. Rank-one crossing reduction

Suppose two distinct partitions have equal signatures. Let j be the first differing level, u_i=min(S_i(H),S_i(K)), f_i=u_i-i. Up to the last differing level, u_i<n and f_i is nondecreasing, since each unsaturated profile increases by at least 1 each step. If u_{j+1}=u_j+1<n, a partition attaining u_{j+1} must attain u_j and increase by exactly 1. It then has exactly one part extending beyond j. Consequently its profile equals min(n,u_j+i-j) for all i>=j, and the other profile, starting at least u_j and increasing by at least 1 before saturation, never goes below it. All nonzero signature summands have one sign; equality is impossible. The same-sign case is impossible by positivity even without this condition. Hence a collision requires mixed signs and f_i>=f_j+1 at every i>j through the last differing level.

If j=s there is only one nonzero term. Otherwise by (2) the unique least valuation among nonterminal terms is s+1+f_j. If the terminal difference is zero or its valuation s+f_s is different from that minimum, the unique least valuation cannot cancel. If they tie and have the same sign, their unit residues are both 1 or both -1 modulo 3, so cannot cancel. Thus a collision requires

    f_s=f_j+1, and opposite signs at j and s.                   (3)

Relabel so H has lower S_j and K has lower S_s; put u=S_j(H). Since K is unsaturated at s, (3) and S_j(K)>=u+1 force S_j(K)=u+1 and every subsequent increment through s to be 1. In fact K has precisely one part extending beyond j and this part is longer than s. Thus S_i(K)=u+1+i-j for j<=i<=s. The preceding rank argument and monotonicity of f show S_i(H)>=S_i(K) for every i>j.

Let a_i=S_i(H)-S_i(K), so a_j=-1, a_i>=0 for i>j, a_s>0. Let r_i count H parts at least i, so a_i=a_{i-1}+r_i-1 and r_i is nonincreasing. Write R=r_{j+1}. Then R>=2. If R>=3, the first positive a_i occurs at i0=j+1. If R=2, a_{j+1}=0; to ever become positive, r_{j+2} must equal 2 (otherwise later increments are nonpositive), so i0=j+2 and a_{i0}=1.

The first differing level j means K has one more part at least j than H, since their S_{j-1} agree. As K has exactly one part longer than j, K has at least R other parts of length exactly j. Their combined length is at least R*j, whereas the entire mass outside K's largest part is <=n-(s+1)<=s. Consequently

    2 <= R <= floor(s/j),   j<=floor(s/2).                       (4)

Define D_i=(3^a_i-1)/2 for i>j. The equal-signature condition, divided by 2*3^u, is exactly

    C_j = sum_{i=i0}^s 3^(i-j+1) C_i D_i.

Equivalently, writing A_i=3^i C_i/2^m,

    A_j = 3 sum_{i=i0}^s A_i D_i.                               (5)

This is an exact necessary condition; the relaxed rank list in (4), a_i>=0, a_s>0 includes every potential collision, regardless of which lists are actual partitions.

## 4. Uniform dense and sparse estimates

For s>=10 write s=2t+epsilon, epsilon in {0,1}, t>=5. We prove

    5/6 < A_i < 7/6                  (1<=i<t),
    5/6 < A_t < 2,
    A_(t+1) < 1/8                    (epsilon=0),
    A_(t+1) > 2/3                    (epsilon=1),
    A_(t+k) < 6*3^k exp(-(19/40)*3^(2k-1))  (k>=2, t+k<=s).    (6)

### 4a. Dense half away from the boundary

For odd q=3^i define W(q)=sum_{k=0}^m [k=1 mod q] (3-(-1)^k)/2 * binom(m,k). This includes k=1, which cancels in W(q)-W(3q)=C_i. The usual finite root-of-unity filter is immediate by summing q-th roots of unity: the unweighted normalized q-times-residue sum differs from 1 by at most

    E_A(q)=2 sum_{l>=1} exp(-pi^2*m*l^2/(2*q^2)),

and the signed normalized q-times-residue sum has absolute value at most

    E_B(q)=2 sum_{l>=0} exp(-pi^2*m*(l+1/2)^2/(2*q^2)).

Indeed the absolute values of the binomial generating function divided by 2^m are |cos(pi*l/q)|^m in the unweighted filter and |sin(pi*l/q)|^m in the signed filter. Reduce each argument by symmetry to [0,pi/2]; q odd gives half-integer distances in the latter. The inequality cos x<=exp(-x^2/2) follows by integrating tan x>=x, including the endpoint by continuity. The triangle inequality and extending the finite sums give the displayed bounds.

If m/q^2>=1 then pi>3 gives E_A<1/30, E_B<7/10: for the first series use exp(9/2)>64 and successive ratio <=exp(-27/2)<1/64; for the second use exp(9/8)>3 and successive ratio <=exp(-9)<1/64. Hence |q W(q)/2^m-3/2|<2/5. If m/q^2>=9 both errors are <1/100 (first exponents >9 and ratios <1/4096), so the latter error is <1/50. For i<t, m/q^2>=9 and m/(3q)^2>=1, therefore |A_i-1|<1/50+2/15=23/150<1/6.

### 4b. Central and sparse half

Let m=2M and B=binom(2M,M). Direct induction yields

    1/(2 sqrt(M)) <= B/4^M <= 1/sqrt(3M+1).

The base M=1 is equality, and the consecutive ratio is (2M+1)/(2M+2). Squaring verifies both induction inequalities: the lower comparison with sqrt(M/(M+1)) differs by a positive numerator 1, and the upper comparison with sqrt((3M+1)/(3M+4)) by numerator M. In particular 1/sqrt(2)<=B sqrt(m)/2^m<=sqrt(2/3).

For integer d in [0,M], let R(d)=binom(m,M+d)/B. In its product formula write each factor (M-l+1)/(M+l)=(1-x)/(1+x), x=(l-1/2)/(M+1/2). The integral bounds x<=atanh x<=x/(1-x^2), for 0<=x<1, yield

    -2d^2/((m+1)*(1-(2d/(m+1))^2)) <= log R(d) <= -2d^2/(m+1).  (7)

For i>=t put q=3^i. Multiples b of q pair around N/2; the distances of k=b+1 from M in each pair are ((l+1/2)q-1/2) and ((l+1/2)q+1/2), l>=0. Their weights sum to 3. If i<s the nearest pair is admissible, because (3^(s-i)+/-1)/2 is not divisible by 3. For an upper bound we may include all pairs, adding the missing b=0 mate at i=s. Using (7) and distance >=(1-1/q)(l+1/2)q gives

    A_i <= 3(qB/2^m) sum_{l>=0} exp(-alpha*(l+1/2)^2),
    alpha=2(1-1/q)^2*q^2/(m+1) >= (19/10)*3^(2(i-t)-epsilon),     (8)
    A_i >= 3(qB/2^m)R((q+1)/2)  (i<s).                          (9)

The alpha bound follows from q>=243, N>=59049, m+1=N+2: (242/243)^2*59049/59051>19/20.

For i=t, q/sqrt(m)>=9/10 for epsilon=0 and >=1/2 for epsilon=1. The absolute lower-log bound in (7) at d=(q+1)/2 is <13/25 for epsilon=0, <1/5 for epsilon=1: (q+1)^2/(2(m+1))<(51/100)/3^epsilon, and (q+1)/(m+1)<1/200. Thus R>1/2 or R>4/5, respectively. Using B sqrt(m)/2^m>7/10, (9) gives A_t>5/6 in both cases (3*(9/10)*(7/10)*(1/2)>5/6 and 3*(1/2)*(7/10)*(4/5)>5/6).

For the upper bound at i=t, epsilon=0 gives alpha>=19/10 and qB/2^m<5/6. The sum in (8) is <2/3+1/60, since exp(19/40)>3/2, exp(171/40)>64 and the ratios from l=1 onward are <1/64. This yields A_t<2. If epsilon=1, alpha>=3/5 and qB/2^m<1/2. Bound the first term by 1, second by 3/10, and remaining sum by 1/30, using exp(27/20)>10/3, exp(15/4)>36, and exp(18/5)>16. Again A_t<2.

For i=t+1, epsilon=0 gives alpha>=17 and qB/2^m<5/2. The sum in (8) is <1/63 (first exponent >=17/4 and ratios <=exp(-34)). Thus A_(t+1)<(15/2)/63=5/42<1/8. If epsilon=1, q>=729, N=q^2/3, q/sqrt(m)>17/10. In (7) the magnitude of the lower-log bound is <8/5: (q+1)^2/(2(m+1))< (3/2)*(730/729)^2, and (q+1)/(m+1)<1/200. Since log 5>8/5, R>1/5. Then (9) gives A_(t+1)>3*(17/10)*(7/10)/5=357/500>2/3.

Finally for i=t+k, k>=2, alpha>= (19/10)*3^(2k-1). The successive ratios in the sum (8) are <=exp(-2alpha)<1/2, giving sum <2 exp(-alpha/4). Also qB/2^m<3^k. This proves the last bound of (6), including i=s.

All numerical inequalities above are deliberately rationally slack. For an elementary check without decimal approximations: positive Taylor truncations give exp(3)>16, exp(3/2)>4, exp(7/5)>4, exp(9/8)>3, exp(19/40)>3/2, exp(27/20)>10/3, exp(5/4)>10/3, exp(6/5)>8/3, exp(4)>18. Cubing the bounds for 7/5, 5/4, 6/5 gives the corresponding bounds at 21/5, 15/4, 18/5. Also log 2>=2/3 by the first atanh term, exp(1/5)<5/4 by the geometric series, and log 5=2 atanh(2/3)>8/5 by its first four positive terms. These justify the comparisons used in (6) and below.

## 5. Contradiction for every s>=10

If i0<=t, (6) gives 3 A_i0 D_i0>3*(5/6)>2>A_j, since j<=t. Thus (5) fails by positivity.

Otherwise i0>t. By the rank crossing description, j>=t-1. From (4), R*j<=s<=2t+1, whereas 3*(t-1)>2t+1 for t>=5. Hence R=2, i0=j+2, and a_i<=i-j-1<=k at i=t+k. In particular D_i<3^k/2 for k>=2. Since A_j>5/6, the total relative tail in (5) from i>=t+2 is strictly less than

    (54/5) sum_{k>=2} 3^(2k) exp(-(19/40)*3^(2k-1)) < 1/20.     (10)

Indeed the first exponent is >12; exp(12)>65536 follows from exp(3)>16. Consecutive term ratios are 9 exp(-8*(19/40)*3^(2k-1))<1/2, so the sum with prefactor is <8748/327680<1/20.

If j=t, only this tail occurs and (5) is impossible. If j=t-1, i0=t+1 and a_(t+1)=1, hence D_(t+1)=1. For epsilon=0 its relative contribution is <3*(1/8)/(5/6)=9/20, and (10) still leaves total <1. For epsilon=1 its relative contribution is >3*(2/3)/(7/6)=12/7>1. Again (5) fails. This finishes the analytic part, with no bound on n.

## 6. Exhaustive finite remainder (3<=s<=9)

The accompanying [exact Python checker and certificate generator](../sims/verify_weighted_three_star_agent120.py) enumerates all j=1,...,floor(s/2) and nonincreasing lists (r_{j+1},...,r_s) of length s-j, each entry between 0 and floor(s/j). It starts a=-1, adds r_i-1 at each step, discards a negative intermediate gap or nonpositive terminal gap, and tests the integer equality in (5) before normalization. Coefficients are obtained by the exact consecutive binomial recurrence with integer division. This enumeration is a relaxation of the necessary conditions proved in Section 3, not a heuristic sample of partitions. The following complete census has no collision over the integers and even none modulo 100003:

| s | admissible relaxed rank lists | collisions modulo 100003 |
|---|---:|---:|
|3|4|0|
|4|25|0|
|5|110|0|
|6|455|0|
|7|1710|0|
|8|6552|0|
|9|24552|0|
|total|33408|0|

The coefficient vectors modulo 100003 (index 0 unused) are:

    s=3: [0,74682,36103,1]
    s=4: [0,13662,48813,5826,1]
    s=5: [0,92277,19956,63771,25741,1]
    s=6: [0,14586,66479,70377,6998,60645,1]
    s=7: [0,40434,33694,46428,1316,1562,52124,1]
    s=8: [0,57846,23950,91925,55359,3165,5101,70259,1]
    s=9: [0,47983,93112,35610,16095,75122,45736,68962,23088,1]

The [Std-only Lean core](../sims/WeightedThreeStar120.lean) proves the arithmetic implications of the rank reduction, the modular recurrence step, coverage of the relaxed enumeration and soundness of the rank checker. The mathematical reduction from group-sum colorings and partitions, the valuation proof, and the real analytic inequalities are established above in ordinary mathematics rather than formalized end-to-end in Lean. The [reproduction record](../sims/weighted-three-star-agent120-reproduction.md) records the successful full ordinary-kernel certificate run, all 19 finite exclusions, and the precise proof boundary.

Combining the lower bound, positivity for s<=2, exact finite remainder, and the uniform contradiction proves the theorem.
