# General deficient-cut repair for ternary semi-magic squares
Agent 15, 15 December 2026. **Author-level analytic companion, independent review and external priority pending.** No additional original-problem count. This extends the actual failed-cut repair of Agent 143 from four positive entries to arbitrary b=1 mod 3, not the unrestricted diameter theorem.

## Statement
Let n=3k, h>=3, g=n-h. A ternary semi-magic square A of common residue 2 has g identical full rows with b=3l+1 positive entries in a column set B and negative entries in C. Count all copies of this row in g. Suppose
```
n >= 60*b+240,    n >= 2*h+5*b+20.
```
If either the initial residual B sum is at most 2g-4b, or the baseline S=2 directed flow has a deficient cut with V empty and J=B in the notation of [the exact cut reduction](nonzero-order9-agent15.md), then beta(A)<=4k. The same holds after transpose or the initial global negation used to set residue 2.

Thus for every fixed b, actual deficient-cut templates at residual fraction approaching 1/2 are eliminated, including b>=7. For comparison, the earlier unconditional fixed-weight theorem required both 2(n-b)>=7h and b(h+4)<=2g. Our new theorem does not assert an unconditional half-height lift for arbitrary templates.

## 1. Uniform reservations controlled by the cut
For any residual row put p,q,z for its total counts, x=p(B), y=q(B), W=p(C)+2q(C). Let t=floor(p/3) on full rows and ceil(p/3) otherwise. Define
```
c=y+min(2x,3t-x),
r=max(0,x-y-2t,(x-y-2W-2)/3).
```
The last fraction is integral because x-y+W=2 mod 3. On a nonfull row 3t>=p. On a full residual (nonmatching) row 3t=p-1, and either y>=1 or p>=x+3: if y=0 all B positions are positive, so x=b and nonidentity forces at least three extra positives by the row residue. These conditions give c>=0 and 0<=3r<=x. Direct expansion of the two lower bounds defining r gives
```
x-y-3r <= 2c,
x-y-3r <= 2(W-2)+6.
```
Reserve exactly r positive B down-flips in each residual row. All later B flips will also be downward.

For the failed-cut alternative, take the normalized cut of the earlier reduction (row centers inside I, outside R, column centers outside B, inside C). Minimize the contribution of the positive ports: a template row inside contributes +1 to the scaled deficit, and another row inside contributes -c. Moving any template row from R to I cannot decrease the deficit, because its outside contribution is -(2(n-b)-2) and the zero matching cannot increase. Move every residual row with W-2>=c from R to I, again without decreasing the deficit. The resulting scaled deficit is
```
D=g-2b-sum_{I residual} c-sum_R(W-2)-3m >=3,
```
where m is the maximum matching in the eligible-zero graph between R and C (the zero must be in a row and column each having at least two zeros). The integer deficit is a multiple of three. Now W-2<c on R; these two numbers are congruent modulo three and c<=2b, so W<=2b-1. If |R|>=2, any two such rows share at least n-5b+2>=h>=|R| C zeros. These are eligible, so every R row has at least |R| eligible neighbors and Hall gives m=|R|. In all cases |R|<=m+1. Therefore the residual B sum after reservations is at most
```
2 sum_I c+2 sum_R(W-2)+6|R| <= 2g-4b.
```
This also holds in the initial-sum alternative because reservations only decrease B sums. This uniform row reservation replaces case-specific lists of special sparse rows.

## 2. Column availability
In a residual column denote counts by p_j,q_j,z_j, or p,q,z locally. For B take at most
```
K=min(p,(p-q+g+4)/3)
```
positive down-flips. The residue makes this integral. Since p+q<=h<=g+4, K>=ceil(2p/3). The row reservations have fractional flow r/x on each of the x positive B positions (zero demand if x=0), at most 1/3, and hence integral row-exact assignments with column caps ceil(p/3) by bipartite flow integrality. If a positions are reserved in a column, select K-a more among p-a remaining positives uniformly. Their marginal is at least 1/2, by p-a<=2(K-a). The reserved positions are no longer part of the availability polytopes. B weighted mass 2P+N is unchanged by a positive down-flip from +1 to -2; initially 2P+N=2p+q<=2h-2 by q+2z=2 mod 3. The residual B sum R satisfies -g-4<=R<=h<=2g-4.

For C, p+2z=1 mod 3. Take an availability subset of exact weight H=(p+2z+2)/3, with positives of weight one and zeros of weight two. Writing z=3v+s, choose counts (K,Z) as follows, uniformly within each type:
* s=0,p=3u+1: (u+1,v).
* s=1,p=3u+2: (u+2,v) with probability 2/3, (u,v+1) with probability 1/3.
* s=2,p=3u>0: (u+2,v) with probability 1/3, (u,v+1) with probability 2/3.
* s=2,p=0: (0,v+1).

These are feasible exact-weight selections. Positives have marginal (p+2)/(3p) for p>0, zeros at least 1/3, and floor(p/3)<=K<=p/3+2 (when p=0, K=0). Set M=max(100,max_C p_j) and mu=(M+2)/(3M); all unreserved positives in either block have marginal at least mu. In C allow chosen positives and zeros to move down by 3, and chosen zeros alternatively up by 3; negatives may independently move up by 3. The weighted mass satisfies P+2N<=p+2q+3H=2h+2: a positive down-flip costs three units, a zero down-flip six, a zero up-flip three, and a negative up-flip zero. For the residual column sum to stay <=g-4 it suffices to cap total up-flips by the nonnegative integer
```
c_j=(g-4-p_j+q_j)/3.
```
We separately cap negative up-flips at c_j-b and zero up-flips at b. The hypotheses imply g-h>=5b+4 and h<=n/2; in particular 3(c_j-b)>=q_j+2b.

## 3. Row correction and short-negative repair
For a residual row define d=(p-q+4)/3, L=(q+2z-2)/3. They are integers and L>=0. After its r fixed positive down-flips, d'=d-r is its remaining required net number of down-flips.

If d'>0, designate every unreserved positive and e=min(z_C,L) of its C zeros (a later dense-row exception uses positives only). If at least d' designated positions are available, flip exactly d' down. If v are zeros, final positive mass is p-d+v<=p-d+L=2k-2; the sum is -4.

If d'<=0, put u=r-d. For q_C>=n/4 take f=u negative up-flips and v=0 zero up-flips. This is feasible because 3u=3r-p+y+q_C-4<=q_C+b-4<=3q_C. Its fractional rate is <=1/3+4b/(3n). If q_C<n/4, take f=min(u,floor(q_C/3)) and v=u-f. Then the negative fractional rate is <=1/3. If v>0,
```
p<=b-5,    3v<=b-4.
```
Indeed 3u>q_C implies p<=x+y-5<=b-5. Also 3v<=b-2 by the remainder upon division of q_C by three; since b=1 mod 3, the multiple of three 3v is <=b-4. Such rows have z_C>3n/4-2b. Designate every C zero of these rows as an availability constraint. Its initial expectation >=z_C/3, after strict loss <2 still >n/5 using the size hypotheses. These constraints do not overlap any down-row constraint.

Once the column availability is rounded, assign the v zero up-flips by integral flow with cap b per column on the available zero graph. For a subset of s short-negative rows, the capacity of its incident available zeros with column cap b is sum_j min(b,e_j(S)), where e_j is its number of available zeros in that column. If s<=b this equals the total available incidences, exceeding the demand. If s>b it is >=(b/s)sum_j e_j(S)>bn/5, while its demand is <=sb/3<=nb/6. Thus all demands fit. Independently assign f negative up-flips via the row fractional rates just given; each C column receives at most q_j/3+4bh/(3n)<=q_j/3+2b/3<=c_j-b. Integral flow satisfies the same caps and exact demands. The two types of cells are disjoint, and the zero-up and down rows are disjoint. The up-row final mass is p-r+2f+3v=p+r-2d+v=(p+2q-8)/3+r+v<=2k-2: use 3r<=p and 3v<=2z+2 (trivial when v=0; otherwise the large-zero bound above implies it). Its sum is -4.

## 4. Rounding the availability
We use the exact objective-preserving rounding lemma of Agent 143, independently checked in the [review](objective-rounding-review-agent15.md). A product of convex hulls of exact weight-one/weight-two subsets, optionally capped on one weight-one group in each column, admits a rounding losing strictly less than two in each disjoint coordinate-set constraint, with any linear objective not decreased.

A down-row is dense if q+z<=b+4. Put F0=2b+4. It has at most F0 forbidden positions for unreserved positive choices, since r<=b/3. Also p-r>=n-F0>=2M and d' lies in [k-F0,k+1]. Its initial expected number of unreserved positives is at least mu(p-r)>=d', by 3d'=p-q+4-3r. For nondense down-rows, q+e>=4 and q+e<=7 implies q+z<=b+10. To see the first, if z<=b then q+e<=3 implies q+z<=b+3. If z>b then e>=2(z-b)/3, so q+e<=3 implies q+z<=b+4 (integrality). For the second, z<=b is immediate; otherwise q+2(z-b)/3<=7 gives q+z<=b+10. In particular 2p/M+q+e>=8, since n>=2M+b+10. Their designated expected count satisfies
```
mu(p-r)+e/3 >= d'+4/3.
```
This follows from 3mu(p-r)=p+2p/M-r-2r/M and the nonnegative extra term 2r(1-1/M).

If there are t>=6 dense rows, cap the selected dense positives in each C column at a=ceil(t/3)+2. Conditional on the positive quota K, select a dense count by floor/ceiling of Kr_c/p with that mean, where r_c counts dense positive positions in the column; choose uniformly within both groups. The floor and ceiling are within the feasible count interval, and <=a since K<=p/3+2. Marginals are unchanged. No cap in the B columns (reserved positions fixed and removed). Round all nondense and zero-up row constraints using the objective equal to total selected dense positives. Each constraint retains the required availability, and the objective gives total dense supply A0>=sum d'_i.

Here is the Hall redistribution check with arbitrary b. For a dense subset S of size s and u=t-s, every column has selected dense count a_j<=eligible count, so its contribution min(a_j,e_j(S)) loses at most u relative to a_j. There are at most F0*s forbidden incidences on S. The b exceptional columns cost at most bt if ignored. When t>=14, a<=t/2:
* 0<s<=t/2: capacity >=(2s/t)(A0-bt)-F0*s>=s(k+1), using k>=3F0+2b+1.
* t/2<s<=3t/4: capacity >=A0-(b+3F0/4)t>=A0-u(k-F0), using k>=4b+4F0.
* 3t/4<s<t: every loss in C requires >t/4 forbidden incidences on S. Thus at most 4F0 C columns can lose supply; with B, the loss is <=(4F0+b)u<=u(k-F0).
For 6<=t<=13 the respective a values are 4,5,5,5,6,6,6,7. When s<=a, the capacity is >=s[t(k-F0-b)/a-F0]>=s(k+1) because k(t-a)>=t(F0+b)+a(F0+1). For s>a, at most floor(F0*s/(s-a+1))<=4F0 C columns lose supply. The same last bound applies. All constants hold for k>=16b+27 by substituting the eight values and F0=2b+4 (in particular the worst small case t=7,a=5 requires k>=16b+27). The cases s=0,t are immediate. Since A0-u(k-F0)>=sum_{i in S}d'_i, Hall gives the desired integral assignment. Reassignment only exchanges within the dense group, never increases the count in any column, and avoids the reserved positions.

If 1<=t<=5, boost dense positive marginals to at least mu*=1/3+7/[3(n-F0)]. This gives expectation >=(p-r+7)/3>=d'+1. B marginals already >=1/2>=mu*. For a C column with a dense count r_c>0 and original marginal mu_p<mu*, we have p>2(n-F0)/7, hence floor(p/3)>=5 and p/3+2<=p-5. Conditional on K, all dense positives can be selected; mix that distribution with the original to set their marginal to mu*, without changing the positive/zero count distribution. The ordinary positive marginal becomes
```
1/3+[2/3-r_c(mu*-1/3)]/(p-r_c) >= mu-t*delta/(M-t),
delta=max(0,mu*-mu) <= 7/[3(n-F0)].
```
The bracket is nonnegative, so p<=M gives the inequality. The per-row expectation loss is <=nt delta/(M-t)<=70/(3*95)<1/3, since n/(n-F0)<=2 and M>=100. Nondense expectations still exceed d'+1; zeros are unchanged. Round all individual constraints with zero objective. The case t=0 is the same with no boost. Strict loss <2 and integrality then leave at least the required number of down positions in every row, and enough zero-up positions by section 3.

We have now obtained residual sums -4 in all rows, with positive masses <=2k-2. Column budgets from section 2 hold; importantly, the aggregate residual B sum remains <=2g-4b.

## 5. Template completion
In B choose a_j=(g+R_j+4)/3 template positive down-flips. In C choose f_j=(g-4-R_j)/3 template negative up-flips. These are integers by residue and in [0,g]: the B bounds were given in section 2; in C the upper cap gives R_j<=g-4 and the weighted bound gives R_j>=-(h+1)>=-2g-4. All columns now sum to -4. Three times their positive mass is respectively
```
2g+2P_res+N_res-4 <=2n-6,
2g+P_res+2N_res-8 <=2n-6.
```
The aggregate B bound implies sum_B a_j<= (b+2)g/3=(l+1)g. The total difference sum_C f_j-sum_B a_j equals g(k-2l-2). Allocate flips in each block to consecutive cyclic slots on the g rows, giving row degrees differing by at most one. Since the totals differ by an exact multiple of g, align the cyclic starts (or permute the template row labels) so each row satisfies f_i-a_i=k-2l-2 and a_i<=l+1. Its sum is -4, and its positive mass b-a_i+2f_i=2k-l-3+a_i<=2k-2.

All row and column sums are -4. Adding the same nonnegative integer transportation matrix to the positive and negative parts fills their row/column deficits to respective regular degrees 2k-2 and 2k+2; deficits agree and totals balance. Decompose each integer regular bipartite multigraph by perfect matchings. Their signed difference modulo three gives at most 4k permutation matrices, as required.

## Evidence and limits
[Lean scalar core](../sims/GeneralCut15.lean), exact Git blob 8662914cb30a1a142be53ba86832c42ef7693374, 23 named scalar declarations under Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, and independent leanchecker replay locally PASS. Official archive SHA-256 verified against the repository pin. The formal file proves reservation and budget inequalities, dense eligibility/count bounds, short-negative bounds, and both Hall constant regimes. It does NOT formalize the matrix cut reduction, polytope rounding, flow integrality, or entire theorem; those are the analytic argument above. Exact CI head 49999b4c62ef370c968fed0a53f6d2b5c2250dd9 on ci/agent15, push-only. Independent proof review and external priority pending. Remaining: small size relative to b, residual height beyond half, h<3 unless prior results apply, and the unrestricted exact nonzero diameter.
