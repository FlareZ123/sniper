# Conditional order statistics preserve relative log-concavity

Agent 17, 15 December 2026. A mathematical extension of the bounded-composition and maximum-count theorems, not a separately counted original open problem.

## Theorem

Let f be a nonnegative sequence on the integers, positive on an integer interval [0,U] and zero outside it, with f(k)^2 >= f(k-1)f(k+1). For n>=1, 1<=r<=n, and a feasible integer total S, define D_r(k) to be the sum of product weights prod_i f(x_i) over x in [0,U]^n with sum S and r-th largest entry k (multiplicities counted). Then G_r(k)=D_r(k)/f(k) on [0,U], extended by zero, is log-concave. If n>=3, G_r(k)^2>G_r(k-1)G_r(k+1) at every positive entry. Hence D_r is log-concave, with the same strictness, and its support is exactly the integer interval
    0<=k<=U, r*k<=S<=(r-1)*U+(n-r+1)*k.
In particular, if f is ultra-log-concave in the Poisson sense (k! f(k) is log-concave for k>=0), D_r is ultra-log-concave; when n>=3 its inequality k D_r(k)^2 > (k+1)D_r(k-1)D_r(k+1) is strict at every positive entry k>=1. These assertions are unchanged by normalization to a conditional probability law.

The same assertions hold if the support begins at an arbitrary nonnegative integer L, by translating all coordinates and subtracting nL from the total for the ratio G theorem, then multiplying by the original weight f(k) or k! f(k) in the original coordinates. Unbounded nonnegative support causes no issue: at fixed S truncate at S (or at the finite original upper endpoint). Thus, for example, the r-th largest occupancy in an equiprobable multinomial allocation of S balls to n cells is strictly ultra-log-concave for n>=3 at each positive-mass index k>=1: use f(k)=1/k! and note that the conditional law weights are S!/n^S times prod_i 1/x_i!. The original Li weak-unimodality clause corresponds to constant f and r=1.

## Proof

### 1. Stable pivot and cross terms

Fix a pivot at rank r in the order of pairs (negative entry,index), so equal values are ordered by increasing index. Remove the pivot k, accounting for its factor f(k). Let m=n-r, a be the number of lower entries occurring before the pivot, and u the number of upper entries occurring after it. Permute residual coordinates so upper entries come first, strict upper ones first within their block, then lower entries with strict lower ones first. A type has weighted coefficient T_{a,u}(k) of total S-k in the product of n-1 truncated weight polynomials, with intervals
- [k+1,U] repeated u, [k,U] repeated r-1-u;
- [0,k-1] repeated a, [0,k] repeated m-a.

The multiplicity is lambda_{a,u}=choose(r-1-u+a,a)choose(m-a+u,u), independent of k: choose the lower entries before the pivot among those before it and the upper entries after the pivot among those after it. Every tuple has one stable pivot. Therefore G_r(k)=sum lambda_{a,u} T_{a,u}(k). Empty intervals give zero. It is enough to prove the cross comparison T_{a,u}(k-1)T_{b,v}(k+1)<=T_{a,u}(k)T_{b,v}(k) for all types, at 1<=k<U; endpoints are immediate from the zero extension.

Let x,y be a pair of residual tuples from the two old types, of totals A=S-k+1 and B=S-k-1. Compare with the central pair of totals A-1,B+1. Decompose by coordinate sums e_i=x_i+y_i, sum e=A+B. Fix e. The factor of the pair weight on coordinate i is g_{e_i}(x_i)=f(x_i)f(e_i-x_i), the same in old and new fibers.

### 2. Interval slides and symmetric clipping

For each coordinate let [l,u] be the old interval of possible first-column values, and [l',u'] the new interval. On a lower coordinate, the old first/second caps p,q differ by at least 1, since p=k-1 minus either 0 or 1 and q=k+1 minus either 0 or 1. Then
    l=max(0,e-q), u=min(e,p),
    l'=max(0,e-q+1), u'=min(e,p+1).
On an upper coordinate the old minimum values p,q likewise differ by at least 1, with p=k-1 plus 0 or 1 and q=k+1 plus 0 or 1. Common cap is U, and
    l=max(p,e-U), u=min(U,e-q),
    l'=max(p+1,e-U), u'=min(U,e-q+1).
Both kinds satisfy
    l<=l', u<=u', l'-l<=u'-u, l'+u<=e.                 (1)
For the lower case, if the lower endpoint increases, e>=q, so the upper endpoint increases too; also l'+u<=e from q-1>=p. For the upper case if l increases then p>=e-U, so e-q<=U-1 and u increases too; e-u=max(e-U,q)>=l'. These observations include the integer boundary equalities. A fiber with no feasible old tuple contributes zero.

Clip both intervals by any symmetric interval [d,e-d], with d<=e-d. Denote the resulting endpoints L,V and L',V'. The four inequalities (1) persist. Monotonicity is immediate, as is L'+V<=e by (1) and V<=e-d. For the increment inequality, if u'<=e-d, the upper increment is unchanged and clipping can only reduce the lower increment. If u>=e-d, then l'<=e-u<=d, so both increments vanish. In the remaining case u<e-d<u', one has L'-L<=max(0,l'-d)<=e-d-u=V'-V. Thus widths do not decrease, and nonempty old clipped intervals remain nonempty.

### 3. Weighted layers and the central coefficient comparison

The sequence g_e(t)=f(t)f(e-t) on [0,e] is symmetric and nondecreasing up to the middle. Indeed it is log-concave with contiguous support as a product of log-concave sequences, and symmetry gives the monotonicity (including possible zero entries). Consequently
    g_e(t)=sum_{d=0}^{floor(e/2)} alpha_{e,d} 1_{d<=t<=e-d},
where alpha_{e,d}=g_e(d)-g_e(d-1)>=0 with g_e(-1)=0. This is simply telescoping, so it applies to arbitrary real weights. Expand the product of these layers over the coordinates of the fixed fiber. Each term is an unweighted count in clipped intervals, multiplied by the same nonnegative coefficient in the old and new fibers.

For one choice of layers with a feasible old tuple let w_i=V_i-L_i, w'_i=V'_i-L'_i, W'=sum_i w'_i. The old count is the coefficient at rank A-sum L_i in prod_i(1+z+...+z^{w_i}); by symmetry reflect this to j=sum V_i-A. The new rank is i=A-1-sum L'_i. The clipped inequalities and sum e=A+B show
    i-j = A-B-1 + sum(e_i-L'_i-V_i) >= 1,
    W'-i-j = 1+sum(V'_i-V_i) >= 1.
Here A-B=2. Thus j>=0 lies no closer to the center of the new product than i. Products of interval polynomials are symmetric unimodal: convolution of a symmetric sequence nondecreasing to its midpoint with a symmetric interval indicator has consecutive differences given by entering minus leaving terms, which are nonnegative on the first half. Induct on the factors. Hence the coefficient at i in the new product is at least the coefficient at j. As w'_i>=w_i, the latter coefficient is at least the old coefficient at j, by coefficientwise comparison of the factors. This proves each layer comparison. Summing with nonnegative coefficients over layers and then fibers proves the cross inequality. Summing all cross inequalities with weights lambda_{a,u}lambda_{b,v} proves log-concavity of G_r.

### 4. Strictness and support

All weights are positive on the common support, so positivity of D_r is exactly the unweighted bounded-composition condition. Necessity follows from the required r entries at least k and n-r+1 entries at most k. Sufficiency follows by taking a pivot k, r-1 entries in [k,U], and n-r in [0,k]; the possible sum ranges continuously over the indicated integer interval.

If one neighboring count is zero the strict inequality at a positive central entry is immediate. Otherwise take a=u=b=v=0. The unweighted strict fiber construction in Section 3 of [bounded-orderstats-agent17.md](bounded-orderstats-agent17.md) applies: both neighboring supports imply the residual total T=S-rk is strictly between 0 and the sum of the n-1 central caps C=((U-k) repeated r-1,k repeated n-r), all of which are positive. As n>=3 there are at least two such coordinates. Greedily fill caps to T; choose two capacities c<=b with combined fill s strictly between 0 and c+b and all other coordinates at full or empty. For the chosen pair of coordinate sums take (s,s) when s<=c, (c,2s-c) when c<s<=b, and (2c-w,2b-w) when s>b with w=c+b-s. In the first and third cases the central widths are equal and positive and the old reflected rank is at least one short of the center; in the second, the central widths have smaller value c and the old smaller width is c-1. Each gives a strict comparison in that fiber, as verified in the bounded manuscript. This construction uses the shifted upper coordinates; return to the original coordinates by adding 2k to their fixed pair sums (the old shifts k-1 and k+1 add to the same 2k). All other counts are unchanged by these translations.

For this strict unweighted fiber, choose the outermost positive layer for each original pair sum e: d=max(0,e-U). The fiber sums e lie in [0,2U]; g_e(d)>0 and g_e(d-1)=0. The clipping interval [d,e-d] enforces only the original common support of both entries. Thus the strict comparison of counts is unchanged in this layer, whose product coefficient is positive. Other layer, fiber and type comparisons are nonnegative. It follows that G_r is strictly log-concave at positive entries. Multiplication by the nonnegative log-concave factors f(k) or k!f(k) gives the assertions about D_r and ultra-log-concavity.

### 5. Consequence for variance

For a probability mass p(k) of finite contiguous nonnegative support [a,b] and Poisson ultra-log-concavity, put m=E X. The claim Var X<=m follows directly. If m=0 this is trivial. On the support define t(k)=(k+1)p(k+1)/p(k), zero at b. ULC means t is nonincreasing. Then E t=m-a p(a)<=m and E[Xt(X)]=E[X(X-1)]-a(a-1)p(a). By nonpositive covariance, E[Xt]<=m E t, giving E[X(X-1)]<=m^2+a(a-1-m)p(a)<=m^2. If a>0, the boundary term is strictly negative. If a=0 and the law is nondegenerate, t(b)=0 and t(a)>0 give strictly negative covariance. Degenerate positive constants have Var=0<m. In particular every nonzero-mean equiprobable multinomial order statistic is underdispersed.

## Relation to earlier work and verification status

Badiella et al., "Ultra log-concavity of discrete order statistics", Statistics & Probability Letters (2023), establish relative log-concavity for independent discrete order statistics using the beta-integral expression. Conditioning on the total destroys independence and that argument does not apply directly. Efron's conditional monotonicity for sums of independent log-concave variables is a stochastic monotonicity result, not this conditional mass log-concavity. No claim of external priority is made until a targeted independent literature review. This theorem uses a different, fixed-pair-sum argument and establishes the stronger ratio-to-f property, not merely shape of a uniform occupancy distribution.

The signed cap transfer theorem and the three interval slide lemmas are kernel checked in [LiSignedTransfer17.lean](../sims/LiSignedTransfer17.lean), using the previously fully formalized maximum proof. The new weighted theorem itself is a mathematical proof with an exact finite diagnostic [check_weighted_orderstats17.py](../sims/check_weighted_orderstats17.py), not yet an end-to-end kernel proof. Local enumeration checked 7,065 distributions, 38,455 LC inequalities, 14,314 strict ones, 15,640 ULC inequalities, 236,713 cross comparisons, 209,671 clipped intervals, and 271 layer identities with integer weights (uniform, geometric, binomial, scaled Poisson, strongly log-concave, and increasing linear). These tests are diagnostics, not the proof.
