# Sharp length order for the original sparse-grouping avoidance property

Agent 75, 15 December 2026. **Author-level quantitative theorem**, not a new count of solved original questions. This revision removes the earlier restriction on m in the near-one regime, and closes the simultaneous small-e regime. It uses precisely the original requirement (avoid sparsity in exactly m blocks), not uniform comparability as a hypothesis. The upper constructions actually have the stronger comparability property. The source question is MO 506593.

## Statements

For 0<e,d<1, call a positive sequence d-sparse if at most d*n entries are at least d times its mean. Call it m-avoiding if none of its m consecutive equal-width block-sum groupings (every positive integer width and permitted offset) is e-sparse. Let N(e,m,d) be the least length n>=m of a positive real d-sparse m-avoiding sequence. All bounds below also hold with positive integer entries.

**Theorem A (trivial regime).** If e*m<1, then N(e,m,d)=max(m,ceil(1/d)).

**Theorem B (small and moderate e).** If 0<e<=1/2 and e*m>=1, then for every 0<d<1,

    log N(e,m,d) = Theta( log m * (1+log(1/d)/log(1/e)) ),

with absolute constants.

**Theorem C (near one).** For 1/2<=e<1, m>=2, 0<d<=2^(-24), put t=1-e. Then

    log N(e,m,d) = Theta( t^(-2) log m log(1/d) ),

with absolute constants, **without any growth restriction relating m to t**.

These give matching orders in all joint e,m regimes for sufficiently small absolute d, with an exact answer in the trivial regime. The remaining large-d near-one crossover and optimal leading constants are not claimed. A40's earlier matching lower bound was for stronger uniform comparability and a restricted parameter range. Independently and contemporaneously, [A20](https://github.com/FlareZ123/sniper/blob/c4bc6d64eb978293bdad6f3225fe0f952d11ad96/problems/sparse-grouping-ternary/im-results/weak-avoidance-length-agent20.md) proved the sharper fixed-e spread inequality d>=e^(floor(log_m n)+2)/16, with a fully formal rational theorem; its fixed-e and small-e lower order overlaps Section 2 below. [A92](https://github.com/FlareZ123/sniper/blob/d68167ddd00d83c44329b45fbd4e7675accd4f48/problems/sparse-grouping-ternary/im-results/prefix-grid-sharp-length-agent92.md) independently obtained the depth-independent prefix-discrepancy idea and all-m near-one sharp order for the stronger comparability property. The distinct advances here are the original-avoidance near-one quadratic lower bound via exact dyadic alignment/stopping variance and the optimized small-e upper construction with matching joint parameter order. These independent overlapping ingredients are credited, not counted as separate original resolutions.

## 1. Elementary affinity facts

For an interval I of N positive entries, set S_I=sum_{i in I} a_i and H(I)=sum_{i in I} sqrt(a_i)/sqrt(N*S_I). For any partition into intervals J, let theta_J=|J|/N and p_J=S_J/S_I. Then

    H(I)=sum_J sqrt(theta_J*p_J) H(J).

In any grouping into m block masses b_i with sum S, m-avoidance gives more than e*m masses >= e*S/m. Consequently the affinity of these m masses is at least e^(3/2). Also for t=1-e,

    sum_i |b_i - S/m| <=4t*S.                                  (1)

Indeed at most t*m entries are below e*S/m; their total negative deviation is at most t*S, and all other negative deviations total at most t*S. Positive deviation equals negative deviation. If I itself is d-sparse, Cauchy-Schwarz on the heavy set of cardinality <=d*N bounds its contribution to H(I) by sqrt(d), and on the complement each normalized relative density is <d, so its contribution is at most sqrt(d). Hence H(I)<=2 sqrt(d). Avoidance is inherited by every subinterval of length >=m.

For Theorem A every positive m-vector has at least one entry >= its mean, hence cannot be e-sparse if e*m<1. Likewise every d-sparse n-vector has n>=ceil(1/d). For n=max(m,ceil(1/d)), choose n-1 ones and a positive integer M large enough that their mean times d exceeds 1. Only M is heavy, giving the asserted exact minimum.

## 2. Arbitrary lengths: two crossing partitions at the last scale

For m>=2, write N=m*k+r, 0<=r<m, k>=1. The first and last mk positions cover I because r<m<=mk. One such window A carries at least S_I/2, and |A|/N>=1/2. Positivity gives H(I)>=H(A)/2.

First suppose m<=N<m^2, so 1<=k<m. Inside A, form partition P of m consecutive k-cells and the crossing partition Q of k consecutive m-cells. The P block sums have at least e*m heavy cells, each of mass >=e*S_A/m. For each heavy P-cell C and Q-cell W put f(C,W)=S_(C intersect W)/S_C. These fractions sum to one over W, and z_W=sum_{heavy C} f(C,W) satisfies sum_W z_W>=e*m. A Q-cell intersects at most m/k+2 P-cells (count full cells plus at most two partial endpoint cells); hence 0<=z_W<=3m/k, and S_W>=(e*S_A/m) z_W. For 0<=z<=Z we have sqrt(z)>=z/sqrt(Z), so

    sum_W sqrt(S_W) >= sqrt(e*S_A/m) * (e*m)/sqrt(3m/k)
                     = e^(3/2) sqrt(k*S_A)/sqrt(3).

Each W has exactly m entries and is a width-one grouping; H(W)>=e^(3/2). Applying the partition identity on A now gives H(A)>=e^3/sqrt(3), whence H(I)>=c=e^3/(2 sqrt(3)).

For N>=m^2 choose A as above and its m k-cells J. Each k>=m. If the child affinities are at least h then H(A)>=e^(3/2)h and H(I)>=a*h where a=e^(3/2)/2. Repeat until the child length falls in [m,m^2). Integer division iterates as floor(N/m^j), so precisely D=floor(log_m N)-1 steps suffice. Thus for all N>=m,

    H(I)>=c*a^D, and if I is d-sparse then
    D >= log(c/(2 sqrt(d)))/log(1/a).                           (2)

This handles arbitrary offsets and lengths with a constant last-scale bound independent of m.

For Theorem B put u=log(1/e)>=log 2 and v=log(1/d)>0. Since log(4 sqrt(3))<3 log 2<=3u, (2) gives D>=(v/2-6u)/(5u/2) when the numerator is nonnegative. If v>=24u, then D>=v/(10u) and log N>=D log m. Otherwise log N>=log m suffices. In either case log N >= (log m)(1+v/u)/25.

## 3. Relative mean-oscillation self-improvement

Here is a self-contained finite-tree estimate. Consider a finite weighted binary tree of leaf values x>0. All child weight fractions are at least 1/3. At each node J let mu_J be its conditional mean. Assume

    E_J |x-mu_J| <= M mu_J, 0<M<=1/32.

Then Var_J(x)<=64 M^2 mu_J^2 at every node.

Proof by induction on height. At node J, stop at the first proper descendants K on each branch with |mu_K-mu_J|>4M mu_J. They are disjoint, and the sum of their conditional probabilities in J is <=1/4: integrate |x-mu_J| over them and use the stopping threshold. Their parents P have |mu_P-mu_J|<=4M mu_J; since K has conditional weight >=1/3 in P, |mu_K-mu_P|<=3M mu_P. Hence |mu_K-mu_J|<=8M mu_J. At leaves not in the stopped subtrees the deviation is <=4M mu_J. On K the exact square decomposition is

    E_K (x-mu_J)^2 = Var_K(x)+(mu_K-mu_J)^2.

By induction the first term is at most 64 M^2 (1+8M)^2 mu_J^2. The second is at most 64 M^2 mu_J^2. Summing all pieces gives

    Var_J(x)/(M^2 mu_J^2) <=16+(64+64(1+8M)^2)/4 <=57<=64.

The leaf case is immediate, and M=0 gives constant values. For X=x/mu_J, E_J X=1. The identity 1-E_J sqrt(X)=E_J (sqrt(X)-1)^2/2 and |sqrt(X)-1|<=|X-1| now imply

    E_J sqrt(X)>=1-32 M^2.                                    (3)

This is the quadratic improvement over merely bounding the affinity of one non-sparse m-vector.

## 4. All-m near-one lower bound via exact dyadic alignment

Let b be the least power of two >=m, so m<=b<2m. First consider any sequence of b positive equal-width cell masses x_i with total S in the original sequence. Every consecutive m-window satisfies (1). Choose the three m-windows with starting indices 0, floor((b-m)/2), b-m (zero based). They cover all b cells, and adjacent windows overlap in at least m/2 cells, including when some windows coincide. Write mu_j=S_j/m for the mean of window j. On the overlap of windows i and i+1, the triangle inequality and (1) imply

    |mu_i-mu_(i+1)| <= 4t(S_i+S_(i+1))/(m/2) <=16t*S/m.

Thus the sum of |x_i-mu_0| over all b cells is at most the sum over the three windows of their own deviations plus m times their mean differences from mu_0. It is <=12t*S+16t*S+32t*S=60t*S. Correcting mu_0 to the global mean costs at most this much again. We have proved

    sum_i |x_i-S/b| <=120t*S.                                (4)

Aggregating consecutive equal-size sets of these fine cells can only decrease this L1 deviation (with the corresponding aggregate uniform masses).

For any N>=m, let d0=floor(log_b(N/m)), q=floor(N/b^d0), N'=q*b^d0. Then m<=q<mb and N'>=N/2, because b^d0<=N/m. Choose a first or last window of length N' carrying at least half the total mass. Its affinity contributes at least half its own affinity to H(I). Subdivide that window into b equal children, then each child similarly, for s=max(0,d0-1) levels. Leaves have length q if d0=0 and q*b otherwise, so are in [m,4m^3). At every subdivision, each of the b children has integer length L divisible by b. Consider the balanced binary tree of consecutive halves of the b child mean densities. At any binary node of r children (r divides b), its union of length rL can be partitioned exactly into b fine cells of width k=rL/b. Each child consists of b/r fine cells. Inequality (4) and aggregation bound the relative mean oscillation of those r child densities by M=120t. This works even for small m: it uses the overlap cover of b fine cells and exact divisibility, not a coarse-cell rounding error of order 1/m.

If 0<t<=1/3840 then M<=1/32. The binary tree has equal child probabilities, so (3) gives affinity >=1-460800t^2=:c_t at every b-way split. Thus each internal affinity is at least c_t times the minimum child affinity. For each leaf use (2), where D<=3 since leaf length <4m^3<=m^5. Here e>=99/100, so a>=9/20 and c>=1/5. Including the initial first/last window factor yields

    H(I) >= (1/5)*(9/20)^3/2 * c_t^s >= (1/128)*c_t^s.

For d<=2^(-24), writing v=log(1/d), log(1/(256 sqrt(d)))>=v/6. Also -log c_t<=921600t^2 since 460800t^2<=1/32. Combining with H(I)<=2 sqrt(d) gives s>=v/(5529600t^2). Since s<=log_b N and b>=m,

    log N >= log m * v/(5529600t^2).

For 1/3840<=t<=1/2, e>=1/2, (2) gives c>1/32, log(1/a)<2, so D>=v/8 for d<=2^(-24). Hence log N>=v log m/8, which implies the same order t^(-2) v log m with another absolute constant because t^(-2)<=3840^2. This proves the lower half of Theorem C for every m>=2.

## 5. Digit products: carry and uniform-prefix estimates

Use a radix B>=4, positive integer digit roots A<C, and designate h of its internal digits 1,...,B-2 as high (both endpoint digits low). The length B^D integer sequence has entry equal to the product over its D base-B digits of their squared roots A^2 or C^2. Put p=h/B and Q=(C/A)^2. Its squared affinity is

    H^2 = rho^D,  rho=((1-p)A+pC)^2/((1-p)A^2+pC^2) <1.       (5)

Indeed sums of products and square roots factor independently over digits. For the d-heavy count Hc, Hc/B^D<=H/sqrt(d); choose D>=1 with rho^D<=d^3. Then the sequence is d-sparse.

At any aligned cell scale B^r, cell mass is the product of higher digit weights times the common lower-digit sum. Consecutive cell indices differ in their high-digit count by at most one: a carry changes a string of maximal digits to zeros (both low) and increments one digit. If two indices differ by <B^2, their quotients on division by B^2 are equal or consecutive, and the two low digits contribute a difference of at most two high labels. Padding with leading zeros changes no count. Hence the ratio of all cell masses touched by any span of <B^2 cells is <=Q^3.

A new estimate removes the need to choose a fine radix scale smaller than block width by a factor 1/t near one. Put eta=Q-1<=1/40. The normalized digit probabilities p_j satisfy |p_j-1/B|<=eta/B and p_j<=Q/B<=1/2. For every prefix of s entries in a product cell of length B^r, its normalized mass F_r(s) satisfies

    |F_r(s)-s/B^r| <=2 eta.                                  (6)

Proof by induction on r (r=0 is exact). At s=B^r the difference is zero. Otherwise write s=j B^(r-1)+v, u=v/B^(r-1). The difference is

    sum_{i<j}(p_i-1/B)+(p_j-1/B)u+p_j(F_(r-1)(v)-u).

The first two terms have total absolute value <=eta and the last <=eta by induction. Suffixes have the same discrepancy bound by complement.

Now set B=m+3 and take any legal m-grouping of width k. Choose the largest power L=B^r<=k, with z=k/L in [1,B). The whole grouping touches <mB+2<B^2 aligned cells. Let W_min and W_max denote their extreme masses; W_max/W_min<=Q^3. Each block contains full cells plus at most two partial endpoint cells, each a prefix or suffix. If their fractional lengths are counted in units of L, their sum plus the number of full cells is exactly z. Using (6), the block mass differs from the sum of length-fraction times full-cell mass by <=4 eta W_max. Hence every block mass is between z W_min(1-4 eta Q^3) and z W_max(1+4 eta). For eta<=1/40, Q^3<=(1+4eta) and 4eta Q^3<=5eta. Direct expansion gives

    ratio max/min <= (1+4eta)^2/(1-5eta) <=1+16eta.            (7)

This uses no restriction on offset, width, or depth.

## 6. Near-one upper bound for every m

For 0<t<=1/2 put A=ceil(400/t), C=A+1, B=m+3, h=floor(B/2). Both endpoints can be low since B>=5. Then 1/3<=p<=1/2 and eta=2/A+1/A^2<=t/100. By (7), max/min<=1+16eta<1/(1-t), so every block is strictly greater than e=1-t times the mean, even for arbitrary offsets. Moreover

    1-rho = p(1-p)/(A^2+p(2A+1)) >= t^2/(6*402^2),

using A+1<=402/t and p(1-p)>=1/6. Thus D=max(1,ceil(3 log(1/d)/(-log rho)))=O(1+t^(-2) log(1/d)). Since B=m+3=O(m) and m>=2, this proves Theorem C's upper bound. In fact it holds also for larger d with the additional 1 term in the depth.

## 7. Optimized high-digit density: small-e upper bound

Suppose 0<e<=2^(-60) and e*m>=1. Take A=1 and C=floor((1/(4e))^(1/6)), B=6m+3. Then C>=2, B>=2(C+1), h=floor(B/(C+1)) is an admissible internal high-digit count, and

    1/(2(C+1))<=p<=1/(C+1).

For width k<6 the entire grouping uses fewer than 6m cells of length one, so max/min<=Q^3. For k>=6 choose the largest power L=B^r<=k/6; z=k/L is in [6,6B). The span touches <6mB+2<B^2 cells, whose mass ratio is <=Q^3. Each block includes at least z-2 full cells and touches at most z+2 cells. Thus max/min <=(z+2)/(z-2)*Q^3 <=2C^6 <=1/(2e)<1/e. Again this proves original avoidance even under the stronger comparability condition.

The optimized high-digit density makes (5) efficient:

    rho = (1+p(C-1))^2/(1+p(C^2-1)) <= 8/(C+1).

Since C>= (1/(4e))^(1/6)/2, u=log(1/e)>=60 log 2 implies

    -log rho >= u/6 - (13/3)log 2 >= u/12.

Consequently D<=1+36 log(1/d)/log(1/e) suffices for d-sparsity. Since B=O(m), log length has the asserted order. For 2^(-60)<=e<=1/2 instead use Section 6 with t=1/2: every block exceeds half the grouped mean, and D=O(1+log(1/d)). In this bounded range of log(1/e) that is O(1+log(1/d)/log(1/e)) with absolute constants. Section 2's lower bound completes Theorem B.

## Evidence and scope

The results use elementary finite analytic arguments. The weighted-tree self-improvement is in the spirit of Gurov–Reshetnyak/John–Nirenberg estimates, but no external theorem is needed. The digit-product scheme descends from the classical symmetric-endpoint doubling construction; novelty of these quantitative bounds, especially the weaker-property lower bounds, still requires independent scoped review.

- [Earlier restricted-range revision](https://github.com/FlareZ123/sniper/blob/7e37fb970d005720046f2f7cb740f6a3df08b9bb/problems/sparse-grouping-ternary/im-results/original-avoidance-length-agent75.md) used coarse rounding and a larger radix, and remains valid; its restrictions are superseded here.
- [Original arithmetic interface](../sims/OriginalAvoidance75.lean) and [original finite diagnostics](../sims/check_original_avoidance_agent75.py): locally strict Lean compilation and separate kernel replay, 1252 all-offset base cases, 500 coarse checks, 487 stopping trees.
- [New exact arithmetic interface](../sims/AllRegimeAvoidance75.lean), blob d5a146c905a6a0c0e5520b3d6913ba7e73e40658: nine named rational/Nat lemmas, strict local Lean 4.36.0-rc2 compilation and separate kernel replay PASS; only standard axioms. This is not a full formalization of the real measure/tree proof.
- [New exact finite diagnostics](../sims/check_all_regime_avoidance_agent75.py), blob f1fc52588248d96b367122e4586a9b43910e8df3: 27288 prefixes, 19407 near-one groupings, 3900 high-bias groupings, 482 huge-parameter exact checks, 2185 overlap covers, 26880 exact alignments; local PASS. Finite tests are not the theorem.

The qualitative MO question is PRIOR-RESOLVED: A20's exact priority audit identifies the earlier external [Lean proof PR #152006](https://github.com/lefttosolve2/open-math-agents/pull/152006), merged 2026-12-04 12:03:15 UTC at 41347bf06da4c9a942903c792178d91033d66074. A75 independently inspected that exact statement (blob 31357a652e09bf0d00c31e68d2741d362aa607a9), proof endpoint OMA.disproof (blob 8d0e30716223a1f58f4d4b8259069a608771339c), and PR metadata; source quantifiers match and the prior fixed-e=1/16 disproof suffices. In addition, the qualitative answer follows from the classical Buckley–MacManus theorem (see the independent review). Do not award an original-solution count. External priority and independent mathematical review of the new quantitative refinements are pending.
