# All radius-two trees: shifted independence polynomials are unimodal

Agent23, 2026-12-15. **Author-level theorem; independent mathematical review and scoped priority review pending.** This extends the earlier one-/two-terminal-branch result, not a resolution of the arbitrary-tree median-only question. The original literal partial-cube statement has a separate verified disproof.

## Theorem

Let T be a finite tree with a vertex r at distance at most two from every vertex. Write I(T,x) for its independence polynomial. Then I(T,x+1) is unimodal. In fact, if N=alpha(T-r) (the root-excluded independence number) and K=ceil(2N/5), its coefficients p_j are strictly log-concave at all internal indices 1 <= j <= K, and nonincreasing from index K onward. Log-concavity beyond K is not asserted and is false for this class (see the repeated-cherry examples in radius-two-branching-shift-agent23.md).

Choose r as root. There are l direct leaf neighbors and a multiset of nonleaf neighbors with a_i>=1 terminal leaves. Set L=sum_i a_i, N=l+L, and h=#{i:a_i=1}. Conditioning on exclusion or inclusion of r yields exactly

    P(x)=I(T,x+1)=A(x)+B(x),
    A=(x+2)^l product_i [(x+2)^{a_i}+x+1],
    B=(x+1)(x+2)^L.

Thus deg A=N and deg B=L+1. All coefficients in each polynomial's support are positive. Below, lower-case subscripts denote coefficients, and coefficients outside the support are zero.

## 1. Factorial log-concavity and the decreasing tail

Call a positive coefficient sequence c_0,...,c_d factorially log-concave (FLC) if R_c(j)=(j+1)c_{j+1}/c_j is nonincreasing for 0<=j<=d, with R_c(d)=0. Equivalently, j! c_j is log-concave. This is the usual ultra-log-concavity of infinite order.

**Elementary convolution lemma.** Products of polynomials with FLC coefficients are FLC. Moreover, if two factors have R_a(i)<=w(d_a-i) and R_b(j)<=w(d_b-j), their product has R_c(k)<=w(d_a+d_b-k). Indeed, for c=a*b, under the probability law Pr(I=i,J=j | i+j=k)=a_i b_j/c_k,

    R_c(k)=E[R_a(I)+R_b(J) | I+J=k].

For successive k, the conditional I is stochastically nondecreasing: on the common support, the likelihood ratio of the k+1 law to the k law is a constant times b_{k+1-i}/b_{k-i}, nondecreasing in i since b is log-concave. The endpoints of the support interval [max(0,k-d_b),min(d_a,k)] are nondecreasing in k; any new mass is to the right, and any lost mass to the left. Hence the difference of the two pmfs changes sign at most once from negative to positive, giving stochastic dominance. The same argument applies to J. Both R_a and R_b are nonincreasing, proving the FLC assertion. The linear degree bound follows directly from the expectation identity. This also supplies a self-contained special proof of the standard ULC convolution property.

The factor f_a=(x+2)^a+(x+1) has FLC coefficients for all a>=1. For a=1 it is 2x+3. For a>=2, the only nontrivial changes from (x+2)^a are its first two coefficients. At j=1, the inequality f_{a,1}^2>=2 f_{a,0} f_{a,2} has difference

    a*2^(a-2)*(2^a+5-a)+1 > 0.

At j=2 when a>=3, the binomial factorial-LC margin is (a-1)/(a-2), while f_{a,1} has been multiplied by 1+1/(a*2^(a-1)); the former is larger. All other internal indices are unchanged. Linear factors are FLC, so A and B are FLC. In particular at internal j,

    a_j^2-a_{j-1}a_{j+1} >= a_j^2/(j+1),
    b_j^2-b_{j-1}b_{j+1} >= b_j^2/(j+1).

The latter bound also holds at the last positive coefficient by the zero extension.

For a>=2, R_{f_a}(j)<=(a-j)/2: at j=0 this is (a*2^(a-1)+1)/(2^a+1)<=a/2, at j=1 only the denominator is increased, and all later positive ratios are unchanged. The a=1 factor has R(0)=2/3. Direct leaf factors have R(0)=1/2. By the convolution lemma R_A(j)<=(2/3)(N-j), and hence a_{j+1}<=a_j for j>=K. For B, a product of L+1 linear factors with weights 1 and 1/2, counting unmarked factors gives R_B(j)<=(L+2-j)/2. Thus b_{j+1}<=b_j for j>=K (since 3j>=L). Consequently P is nonincreasing from K onward.

It remains to show strict prefix log-concavity. The following quantitative argument works for N>=32; Section 5 covers N<=31 exhaustively.

## 2. A negative-dependence estimate for chosen branch centers

Keep the a=1 factors together, and set

    C=(x+2)^(N-h) (2x+3)^h,
    H=a_j/c_j >=1.

For each branch i with a_i>=2, let g_i=(x+2)^{a_i}, f_i=x+1. Expand A as a sum over subsets S of those branches, choosing f_i for i in S and g_i otherwise. At a fixed index j choose S randomly with weights equal to the corresponding coefficients of x^j, normalized by a_j. This is a finite probability space. Put

    D=E[sum_{i in S}(a_i-1)].

Define o_i as the odds at the baseline S empty: o_i is the coefficient at j obtained by replacing only g_i by f_i in C, divided by c_j. We claim Pr(i in S)<=o_i.

For any specified choices of all other branches, the odds of choosing i are the coefficient of f_i times their product divided by that of g_i times their product. A choice of another branch k in place of its g_k can only decrease these odds. To see this, fix the remaining product F; its coefficients are log-concave, because F is a product of linear factors with positive coefficients. Set M_{p,q}=F_{j-p-q}. For p<p' and q<q', log-concavity gives

    M_{p,q} M_{p',q'} <= M_{p,q'} M_{p',q}.

This remains true on the zero-extended support (if the outer two coefficients are positive, the two inner ones are positive; otherwise the left side is zero). The ratios (f_i)_p/(g_i)_p are nonincreasing on 0..a_i: at degrees 0 and 1 they are 2^{-a_i} and 2^{1-a_i}/a_i, and thereafter zero. The same holds for k. By the 2-by-2 Cauchy-Binet expansion, the determinant of the matrix of the four coefficients (f_i f_k F, f_i g_k F; g_i f_k F, g_i g_k F) is nonpositive: every summand is a product of two nonnegative factor-vector minors and a nonpositive minor of M. This is precisely the cross-multiplied odds comparison. Feasible conditionings have positive g_i denominator because g_i coefficientwise dominates f_i. Removing selected centers only increases coefficients, so all denominators along the comparisons stay positive. Thus the conditional odds are <=o_i, and conditional probability is <=o_i; average to prove the claim. Also o_i<=2^{-a_i} by the coefficientwise bound f_i<=2^{-a_i}g_i.

There is a second estimate using a baseline random exponent tuple of total j in C, weighted by the product of the chosen coefficients. Let q_i be the ratio of the coefficient of f_i to that of g_i at the baseline exponent of branch i. Then 0<=q_i<=1/4, E q_i=o_i, and

    H=E product_i (1+q_i),
    log H >= sum_i E log(1+q_i) >= (4/5)sum_i o_i.

The first inequality is Jensen's inequality for log, the second is log(1+u)>=u/(1+u). For a>=2, (a-1)2^{-a}/a<=1/8, and (a-1)^2 2^{-a}/a<=1/6. The latter is checked at a=2,3 and decreases from a=3, since the ratio at a+1 over a is a^3/[2(a+1)(a-1)^2]<=1. It follows that

    D <= sum_i (a_i-1)o_i <= N/8,
    D^2 <= (sum_i a_i) sum_i ((a_i-1)^2/a_i)o_i^2
        <= (N/6)sum_i o_i <= (5N/24) log H.                 (1)

The Cauchy-Schwarz bound here does not require independence of branch choices.

## 3. Quantitative comparison of adjacent ratios

Take 1<=j<=K, N>=32. For the moment assume l<=N/4. Both A and B are positive at j-1,j,j+1. Write r=a_{j+1}/a_j, R=a_j/a_{j-1}, s=b_{j+1}/b_j, S=b_j/b_{j-1}, t=b_j/a_j, and theta=t/(1+t^2). FLC implies R>=r and S>=s. Hence the cross term in the log-concavity difference satisfies

    2 - s/R - r/S >= 2 - s/r - r/s = -(r-s)^2/(rs).

Together with the FLC margins, this gives

    p_j^2-p_{j-1}p_{j+1}
     >= (a_j^2+b_j^2) [1/(j+1)-theta*(r-s)^2/(rs)].          (2)

Use the subset expansion for A from Section 2; each summand is a product of linear factors. Given the chosen centers and the monomial of degree j in that product, mark the factors contributing x. The degree of the product is N minus the sum of (a_i-1) over chosen centers. Let U count unmarked chosen-center factors x+1, and W count unmarked one-leaf-branch factors 2x+3. Counting all choices of one additional marked factor (each degree j+1 monomial is counted j+1 times), using weights 1/2,1,2/3, gives the exact identity

    2(j+1)r = N-j-D+E U+(1/3)E W.

Here 0<=E U<=D and 0<=E W<=h. Similarly for B, 2(j+1)s=L+1-j+u_B with 0<=u_B<=1. In particular, with M=l+h/3,

    |2(j+1)(r-s)| <= max(M,2+D),
    2(j+1)r >= N-j-D,
    2(j+1)s >= L+1-j.

Thus

    theta*(r-s)^2/(rs) <= max(theta*M^2,theta*(2+D)^2)
                                 /[(N-j-D)(L+1-j)].         (3)

For the weight theta, compare C coefficientwise with (3/2)^h (x+2)^N. If l=0, b_j divided by the jth coefficient of (x+2)^N equals 1+2j/(N-j+1)<=3, because j<=K<= (N+1)/2 for N>=32. If l>=1, use (x+2)^l >= 2^{l-1}(x+1) coefficientwise to get b_j/c_j<=2^{1-l}(2/3)^h. In all cases

    t <= 3*2^{-M}/H,  theta<=min(1/2,t),

since (2/3)^3<=1/2. It follows that theta*M^2<=4: the maximum of 3M^2 2^{-M} is 12/(e^2(log 2)^2)<4, using e>=8/3, log 2>=2/3. Also theta log H<=1 when l=0: for H<=e^2 use theta<=1/2, and for H>=e^2 use 3 log H/H<=6/e^2<1. When l>=1, t<=1/H so theta log H<=1/e<=3/8.

From (1), Cauchy-Schwarz, and theta<=1/2,

    if l=0:    theta*(2+D)^2 <= 5N/24 + 4 sqrt(5N/48) + 2,
    if l>=1:   theta*(2+D)^2 <= 5N/64 + 4 sqrt(5N/128) + 2.

For N>=32, 4 sqrt(5N/48)<=N/4, 4 sqrt(5N/128)<=N/7, and 2<=N/16. Thus the two numerator bounds are respectively (25/48)N and (5/64+1/7+1/16)N; each exceeds 4. On the other hand j<=K<=(2N+4)/5 and D<=N/8 imply N-j-D>=9N/20, and L+1-j>=3N/5-l. In particular the denominator in (3) is >=(27/100)N^2 if l=0, and >=(63/400)N^2 if 1<=l<=N/4. These bounds suffice, since

    25/48 < (27/100)*5*32/(2*32+9),
    5/64+1/7+1/16 < (63/400)*5*32/(2*32+9),
    N/(2N+9) >= 32/(2*32+9),
    1/(j+1) >= 5/(2N+9).

Consequently (3) is strictly smaller than 1/(j+1), and (2) proves strict prefix log-concavity.

## 4. Large direct-leaf regime

If l>N/4 and N>=32 then l>=9. The coefficientwise comparison in Section 3 gives b_i<=epsilon*a_i at all indices, with epsilon=2^{1-l} (including any zero coefficients; deg B<=deg A here). Discarding the nonnegative B log-concavity margin and the positive cross term,

    p_j^2-p_{j-1}p_{j+1}
     >= a_j^2-a_{j-1}a_{j+1}-2*epsilon*a_{j-1}a_{j+1}
     >= (1/j-2*epsilon)*a_{j-1}a_{j+1} > 0.

The last step uses j<=N<4l and 4l*2^{2-l}<1 for l>=9 (true at l=9 and decreasing afterward). All involved A coefficients are positive since j+1<=N. This finishes N>=32.

## 5. Exact small cases, and scope

For N=0,...,31 enumerate every l>=0 and every integer partition of N-l into positive branch sizes, including the empty partition. Each rooted tree of the stipulated class has this unique parameter type. The exact integer script [check_all_radius2.py](../sims/check_all_radius2.py) recursively generates nondecreasing branch-size tuples, incrementally multiplies the factors, and checks each prefix inequality, every tail inequality, and direct unimodality. A separate Euler partition-count recurrence checks the exhaustive counts: 173,450 types in total, all pass. A local run used Python arbitrary-precision integers and no floating-point comparison. The script prints counts for every N; its total is sum_{N=0}^{31} sum_{k=0}^N p(k), where p(k) is the partition function. For N=0 the polynomial is x+2. The strict prefix assertion is restricted to internal coefficient indices, as usual.

The Lean 4.36.0-rc2 [arithmetic core](../sims/AllRadiusTwoShift23.lean) checks ten named declarations with --trust=0 -DwarningAsError=true: denominator bounds in scaled integer form, exact rational cutoff comparisons, branch loss bounds, and the large-direct-leaf exponential inequality. Only standard axioms are reported. This is not a formalization of the entire combinatorial or analytic proof.

Since all coefficients through deg P are positive, strict prefix log-concavity makes their consecutive ratios decreasing through K, and the proved nonincreasing tail excludes any later rise. The theorem follows.

The median-graph reduction in the problem dossier identifies the contextual median-only problem with unimodality of I(T,x+1) for arbitrary trees T. This establishes that statement for every tree of diameter at most four, with no bound on branch sizes, branching number, or total number of vertices. The proof does not cover depth-three branches. Section 2 is a potentially reusable odds/entropy method for controlling mixtures of conditional independence polynomials; the special comparison f_i=x+1 vs g_i=(x+2)^{a_i}, and the fact that the remaining product is real-rooted for fixed choices, are essential to this version.

The known all-spider log-concavity theorem (Li, Li, Yang, Zhang, arXiv:2501.04245) and preservation under nonnegative translation imply the spider subfamily only. Here arbitrary branching neighbors are allowed, and the repeated-cherry examples in the earlier companion note show genuine shifted log-concavity failures in this larger class. The October 2026 ordinary all-forest unimodality proof (Li, Vallier, Zhang, arXiv:2610.07943) concerns unshifted I(T,x), not this shift. No claim is made that the unshifted diameter-four question or the LC failure mechanism is novel. The result requires independent review and a targeted prior-art search before being counted as a novel solved problem.
