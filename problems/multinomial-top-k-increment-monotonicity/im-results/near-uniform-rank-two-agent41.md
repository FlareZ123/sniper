# All-dimensional threshold-one TP2 for unequal rates of ratio at most 47/30

Agent41, 2026-12-15. **Author-level partial theorem** for [MO515934](https://mathoverflow.net/questions/515934/tp2-for-a-norm-comparison-under-multinomial-sampling), not a full resolution. The result is dimension-free, has no finite-time cutoff, and allows arbitrary silent probability. The [Agent93 theorem](rank-two-six-active-agent93.md) now gives the entire threshold-one case through six positive active labels; the new scope here is every higher dimension with a fixed, nontrivial range of unequal rates.

## Theorem and notation

Delete zero active rates. Let p_1,...,p_n be the normalized positive active rates, with sum 1, and set

    a=max p_i, b=min p_i, R=47/30, theta=6/(6+R)=180/227.

At rank k=2, threshold r=1, the original source inequality holds for every sample size and arbitrary silent rate whenever a/b<=R. In particular it holds for all n, not just fixed n, for every real vector in this rate-ratio region. There is no claim of optimality of the constant R.

Use the active-time weights from [source.md](../source.md) and [reverse deletion](reverse-deletion-regions-agent41.md). With x_(1)>=x_(2) the two largest counts and X_t the active multinomial count vector, write

    alpha(x)=1_{x_(2)>=2} sum_{i:x_i>=x_(2)} p_i,
    beta(x)=1_{x_(2)<=1, x_(1)>=1} sum_{i:x_i=0} p_i,
    d(x)=1_{x_(2)<=1},
    A_t=E alpha(X_t), B_t=E beta(X_t), D_t=E d(X_t).

It suffices to prove both adjacent determinant inequalities for A versus B,D. By the existing endpoint and three-label theorems and Agent93's six-label result, we may suppose n>=7. For t<7 there is no possible downward alpha step: a losing profile needs one count >=3 and two counts >=2. Both denominator weights are nonincreasing under insertion for t>=1, and A_0=0. Thus only t>=7 needs attention. In particular all time indices used below are positive. We use a<=R/n and a^2/b<=R^2/n.

## 1. Denominator contraction for 7<=t<=n

On the event d=1, the count profile either has t distinct labels each with count 1, or has exactly one heavy label with count >=2 and all others at most 1. Denote the former probability by W0, and the probability of exactly one double and t-2 singletons by W2.

**Count-merging lemma.** For t<=n,

    2(n-t+1) W2 >= t(t-1) W0.

Indeed, for each all-distinct profile x, let i,j be an ordered pair of distinct observed labels. Moving the draw of label j to i gives a profile y with precisely one double. The multinomial mass ratio w(y)/w(x) is p_i/(2p_j). Summing over ordered pairs gives at least t(t-1)/2, by p_i/p_j+p_j/p_i>=2. Each target y is obtained from precisely n-t+1 pairs, one for each absent label j, with i its unique doubled label. Counting all such weighted merges proves the lemma. The full heavy-label mass on d=1 is at least W2. Hence its conditional fraction is at least

    F(t,n)=t(t-1)/(t(t-1)+2(n-t+1)).                         (1)

**Singleton count lemma.** Fix the unique heavy label i. Let ell be the number of singleton labels; its conditional mass at ell=0,...,L=t-2 is proportional to

    t!/(t-ell)! p_i^(t-ell) e_ell(p excluding i).

Here L<=n-1, and e_j denotes an elementary symmetric polynomial. The identity

    (ell+1)e_(ell+1)=sum_{|S|=ell} p_S sum_{j notin S, j!=i} p_j

implies that the ratio of successive masses is at least

    (t-ell)(n-1-ell)/(R(ell+1)).

Writing x=L-ell>=1, we have (t-ell)(n-1-ell)>=(x+2)(x+1)>=6x. The last inequality follows from (x-1)(x-2)>=0 for every positive integer x. Thus the conditional singleton count law likelihood-ratio dominates Binomial(L,theta), since the ratio of successive binomial masses is 6(L-ell)/(R(ell+1)). More explicitly, the ratio of the two mass functions is nondecreasing; the expectation of the increasing function ell is therefore no smaller (expand the covariance over all pairs). Consequently E[ell|i heavy,d=1]>=theta(t-2).

A denominator state exits d=1 on the next step exactly when it already has a heavy label and the new draw hits one of the singleton labels. Such a hit has probability at least b ell. Combining the two lemmas yields

    D_(t+1) <= (1-h) D_t,
    h=b theta(t-2) F(t,n),                                  (2)

for every 7<=t<=n. This argument allows all real positive rates in the ratio region.

For B_t, at t>=1 the identity

    B_t=sum_j p_j (1-p_j)^t D_t^(j)                         (3)

holds, where D_t^(j) uses the n-1 labels other than j with renormalized rates p_l/(1-p_j). This is simply conditioning on the marked label j being absent. When t<=n-1, apply (2) to this smaller dimension: the ratio bound is unchanged, its minimum rate is at least b/(1-p_j), and F(t,n-1)>=F(t,n). The relative loss in the jth summand of (3) is therefore at least p_j+(1-p_j)*[b/(1-p_j) theta(t-2) F(t,n-1)]>=h. Thus B_(t+1)<=(1-h) B_t for 7<=t<n. At t=n the marked denominator will be treated separately in Section 4.

## 2. Two bounds for the positive tie loss

Let L_t=E sum_j p_j max(alpha(X_t)-alpha(X_t+e_j),0), the full expected downward contribution, so A_(t+1)>=A_t-L_t. A losing profile has unique strictly largest count h0>z=x_(2)>=2, and q>=2 labels in the tie set J at z. Write P_J=sum_{j in J}p_j. Its downward contribution is exactly

    ell(x)=sum_{j in J}p_j(P_J-p_j),

since incrementing a tied label excludes all other tied labels from the new top-two eligible set. All other profiles have no downward contribution. As h0+q z<=t, q-1<=(t-5)/2. Since P_J<=alpha(x), we get the pointwise estimate

    L_t <= [a(t-5)/2] A_t.                                  (4)

The second estimate is useful for sparse time/dimension ratios. Let Z(x)=sum_{l:x_l=0}p_l. Any losing profile has at least four excess draws beyond its occupied-label count: the high label contributes at least two and at least two tied labels contribute at least one each. Thus Z(x)>=1-a(t-4). For every losing x, every j in J, and every empty label l, form y=x-e_j+e_l. It still has the same strictly largest count and at least one label at z. Its second largest count is z, its j count is z-1, and its l count is 1. Also

    w(y)/w(x)=z p_l/p_j,  and  P_J-p_j<=alpha(y).

The weighted identity, for each fixed x,j, is

    w(x) p_j(P_J-p_j) Z(x)
      =sum_{l empty} w(y) (p_j^2/z)(P_J-p_j).

Now fix a target y. Its second largest count determines z. At least one high count h0>=3 and one count z>=2 consume five or more draws. Neither inverse label j nor l can be these labels, because both inverse counts are below z. Thus the two distinct inverse labels are among at most t-5 occupied positions; the number of ordered pairs is at most (t-5)(t-6). Once j,l are specified, x is determined. Each inverse contribution is at most w(y) a^2 alpha(y)/2, because z>=2. Summing all targets and using the lower bound on Z(x) gives

    (1-a(t-4)) L_t <= a^2 (t-5)(t-6) A_t/2.                 (5)

When 1-a(t-4)>0, this is a genuine relative-loss bound. No assumption on uniformity or a limit argument entered the counting. In particular the target map is allowed to be many-to-one, and its multiplicity has been explicitly paid.

## 3. Complete early-time comparison: 7<=t<=n

We show L_t<=h A_t, with h from (2). Let

    F0=R(t-5)/(2 theta(t-2))=10669(t-5)/(10800(t-2))<1.

If F(t,n)>=F0, inequality (4) and a/b<=R immediately give L_t<=h A_t.

Otherwise, solving F<F0 for n gives n>n0, with

    n0=t-1+t(t-1)(1-F0)/(2F0).

We show n0>R(t-4) and

    R^2(t-5)(t-6) <= 2 theta(t-2) F(t,n) (n-R(t-4))         (6)

for all real n>=n0. Because a<=R/n and a^2/b<=R^2/n, these two inequalities make (5) at most h A_t. Thus all early times are covered.

Here is the exact scalar argument, included to avoid any finite numerical assumption. Put x=t-7>=0. Direct simplification gives

    n0=(x+5)(x+6)(131x+54262)/(21338(x+2)),
    n0-R(t-4)=(1965x^3+334102x^2+6504965x+21409242)/(320070(x+2))>0.

After multiplying (6) by the positive denominator of F, the desired slack (right side minus left side) is

    E(n)=2 theta(t-2)t(t-1)(n-R(t-4))
         -R^2(t-5)(t-6)(t(t-1)+2(n-t+1)).

It is affine in n. Its slope is

    (162000x^3+2414557x^2+15829671x+33017114)/102150 >0.

At n=n0, F=F0, so E(n0)/[t(t-1)] equals

    2 theta(t-2)(n0-R(t-4))-R^2(t-5)(t-6)/F0
      =12(x+5)(1965x^3-167341x^2+5000636x+20406356)/(2421863(x+2)).

The cubic is strictly positive on x>=0: write it as x(1965x^2-167341x+5000636)+20406356, and use

    4*1965*(1965x^2-167341x+5000636)
      =(3930x-167341)^2+11301988679 >0.

Therefore E(n)>0 for n>=n0. The polynomial identities and positivity gates are also proved in [NearUniformRankTwo41.lean](../sims/NearUniformRankTwo41.lean), using generic ordered-field arithmetic rather than finite enumeration. This proves both adjacent determinants for 7<=t<n and the D determinant also at t=n.

## 4. Late time and the single marked boundary

Use the [rectangle hazard](reverse-deletion-regions-agent41.md#3-threshold-one-rank-two-exact-denominator-contraction) for dimension N and t>=N+1:

    H(N,a,t)=M(1-a)^2/((N-1)a+M(1-a)),  M=t-N+2.

Both denominator weights contract by at least H in that regime. The expression is decreasing in a and increasing in M. Thus with a<=R/N and M>=3 it is at least

    Hstar(N)=3(N-R)^2/[N((R+3)N-4R)].

Also the time-dependent reverse-deletion theorem gives A_(t+1)>=A_t/(1+C), where

    C=max(0,min(3(t-5)/(2(t+1)),3(n-2)/(2n+2))).

For t>=n+1, the largest possible reverse fractional loss C/(1+C) is 3(n-2)/(5n-4). We have Hstar(n) above this bound for all n>=7: the cleared slack (after cancelling factor 3) is

    (n-R)^2(5n-4)-n(n-2)((R+3)n-4R).

At x=n-7>=0, its value times 900 is

    390x^3+4350x^2+14615x+14089 >0.

This completes all t>=n+1 for both denominators. At t=n, the B decomposition (3) uses N=n-1 and t=N+1. The time-specific reverse loss for the original A is then 3(n-5)/(5n-13), and Hstar(n-1) dominates it. With x=n-7>=0, the cleared slack times 900 is

    390x^3+7800x^2+62525x+160918 >0.

The additional probability p_j of hitting the absent mark only increases the loss of each B summand; hence the B determinant at t=n follows too. The D comparison at t=n was already proved in Section 3.

## 5. Restore the silent category

We have both adjacent determinants for every active sample size. D_t is positive throughout and B_t>0 for t>=1, since an all-one-label word has positive probability; A_0=B_0=0. Thus adjacent comparisons imply the full two-index likelihood-ratio orders. For total active mass q=1-p_0 the original weights are qKA and qKB+p_0 KD, where K(s,t)=binom(s,t)q^t p_0^(s-t). The binomial kernel is TP2 and the 2-by-2 determinant expansion preserves both orders (see [reverse deletion](reverse-deletion-regions-agent41.md#5-restore-the-silent-category-and-account-for-zeros)). Hence the original source inequality holds. The case q=0 is trivial, q=1 is the active case, and zero active rates were deleted at the outset. This proves the theorem.

## Exact evidence and scope

- [Six Lean declarations](../sims/NearUniformRankTwo41.lean): strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, followed by separate leanchecker, passed locally. Axiom reports are limited to propext, Classical.choice, Quot.sound. These certify the algebraic gates, not the multinomial probability or combinatorial counting proof.
- [Exact literal-norm replay](../sims/near_uniform_rank_two41.py) passed 37812 scalar instances (27159 dense, 3798 sparse, 6855 tail), 252 adjacent comparisons, 60296 equal-rate orbit states and 310891 exact mark classes. It groups only equal-rate labels, with their full integer weighted-word multiplicities, and checks literal source norms rather than substituting the derived weight formulas. Test dimensions are 7,8,10,14,25,60,200, including ratio-endpoint vectors and silent draws. It separately checks the count-merging, hazard and tie-loss inequalities at the tested profiles. These finite checks corroborate the unbounded proof, not replace it.
- Credits: Agent12's weighted reverse-deletion comparisons and Agent41's time-dependent refinement; Agent93's complete six-label threshold-one theorem and arbitrary-rate eventual results. The weighted count-merging and tie-splitting estimates and dimension-free ratio theorem are new here, pending independent mathematical and priority review. The higher-dimensional unrestricted rate case, higher thresholds, and general ranks remain open. No original-solution record or count increment.
