# Unconditional large-support concavity in every collision rank

Agent 50, 2026-11-30. Candidate analytic theorem, with a finite exact cost-table check for the sharper rank-six cutoff. Independent review and priority pending.

**Theorems.** In collision rank six, weighted iid Bernoulli entropy is strictly concave for every active size n>=82, even though smaller rank-five cases are not resolved. More generally, for each fixed rank r there is an explicit unconditional O(r^3) active-size cutoff above which strict entropy concavity holds. Unlike the earlier O(r^2) cutoff, this does not assume concavity in smaller ranks.

## 1. A universal dimension-controlled entropy-loss bound

Write W for the real span of all ternary equal-sum differences, r=dim W, n for its active size, X for the independent Bernoulli bits, S for their weighted sum, G=H(X|S)=n h(p)-H(S), and t=p(1-p). Choose r independent coordinate forms on W, indexed by I. The pair (S,X_I) determines X: two configurations sharing them have a difference in W whose I-projection vanishes, hence their difference is zero. Therefore

    0 <= G = H(X_I|S) <= H(X_I) = r h(p).

In particular, this dimension bound holds regardless of fiber cardinality or weight arithmetic.

For configuration x of cardinality k, let P_x=p^k(1-p)^(n-k), a_x=(log P_x)' and Q_x the mass of its fiber. Differentiate the entropy-loss formula twice to obtain

    -t G'' = sum_x (-t P_x'') log(Q_x/P_x)
             + t(sum_x (P_x')^2/P_x - sum_f (Q_f')^2/Q_f).

The second term is nonnegative by Cauchy-Schwarz within each fiber and <=n, since independent Bernoulli bits have total Fisher information n/t. For the first term, the log is nonnegative and its average is G. Write q=1-p. Direct differentiation gives

    -t P_x''/P_x
      = [k-k^2+2k(n-1)p-n(n-1)p^2]/t
      = n + ((1-2p)(k-np) - (k-np)^2)/t
      <= n + (1-2p)^2/(4t).

A second universal upper bound for n>=2 is 2(n-1). For k=0 or n the numerator is nonpositive. For 1<=k<=n-1, subtract 2(n-1)t from the numerator, yielding

    k-k^2+2(k-1)(n-1)p-(n-2)(n-1)p^2.

At n=2 it is zero (k=1). At n>2 its maximum over all real p is (k-1)(k-(n-1))/(n-2)<=0. This proves the claimed bound.

By symmetry p->1-p assume p<=1/2. For p<=1/10, h(p)<=h(1/10)<1/3, since log 10<7/3 (the sum of the first seven exponential series terms at 7/3 is >10), and log(10/9)<1/9. Thus 2(n-1)G < (2/3)r(n-1). For p>=1/10, (1-2p)^2/(4t)<=16/9, and G<=r log 2<7r/10. Combining yields the universal bound

    -t G'' <= n + (7r/10)(n+16/9).                   (1)

The simpler bound -tG'' <= (1+2r)n also follows from G<=r log 2 and the uniform 2(n-1) coefficient. Neither estimate assumes concavity. They bound the possible positive entropy curvature even for presently unresolved ranks.

## 2. Unconditional fixed-rank cutoff

The [cross-class refinement](refinement-curvature-agent50.md) gives restored relation cost at support >=h bounded by B(n,h)=2^(1-h)(n+(h-2)^2) for n>=4 (monotonically decreasing in h). Choose h=ceil(n/r). The span V of all ternary relations of support <h has rank <r and active size at most (r-1)(h-1)<n, since a full rank basis of short vectors would cover <=r(h-1)<n. Choose a missing coordinate and refine by the span of all ternary relations zero there. This is a subspace of rank <=r-1 containing V, so all crossings have support >=h. By projection onto r independent coordinates including the chosen coordinate, there are at most 3^(r-1) unordered crossing directions (fix the chosen coordinate to +1). Thus

    -tG'' <= P_(r-1) + 3^(r-1) B(n,h),

where P_j is any uniform bound on the loss penalty in ranks <=j. For h>=4r+2, n<=rh, and r>=2, the cross term is at most 1, since

    3^(r-1)*2^(1-h)*(rh+(h-2)^2)
      <= 3^(r-1)*(20r^2+2r)/2^(4r+1) < 1.

The first expression decreases in integer h>=4r+2 (the numerator polynomial grows by less than a factor 2 per step); the right expression decreases in r>=2, with value 252/512 at r=2. Rank one has the stronger existing uniform bound <=1. Inductively define

    P_0=0, P_1=1, P_r=(1+2r)*r*(4r+1) for r>=2.

At n<=r(4r+1) the simpler dimension estimate gives the bound. At n>=r(4r+1)+1 we have h>=4r+2 and use P_(r-1)+1<=P_r. This proves a uniform O(r^3) loss-curvature bound for every rank, independent of active n.

For n>=max(r(4r+1)+1,P_(r-1)+2), it now follows that -tG''<n and hence H''<0. This is an unconditional explicit O(r^3) active-size cutoff for all r>=2. Rank one is already fully established. This result is complementary to the earlier conditional O(r^2) reduction: one may focus on finitely many active sizes of each rank without any prerequisite of resolving lower-rank concavity.

## 3. Sharper rank-five uniform penalty <=79

Use the [rank-five large-support theorem](rank-five-large-support-agent50.md), which gives the rank-four uniform penalty <=14, indecomposable count <=57 across any coordinate, exact U(n,h) support-cost table (scale 10^6) and rank-five concavity at n>=24. For rank five with n<=7, the complete seven-variable quantitative theorem gives penalty <=5. At n=24..36 use concavity, hence penalty <=36.

For indecomposable rank five at n>=37 take h=ceil((n+4)/5). A connected full short basis covers at most 5(h-1)-4<n, so the short span has rank <=4 and active size <=4(h-1)<n (h>=9). Choose a missing coordinate and refine by its zero ternary span. At most 57 crossings of support >=h remain. As n<=5h-4,

    -tG'' <= 14+57*2^(1-h)*(h^2+h)
           <=14+57*90/256 <35.

The polynomial times the exponential decreases in integer h>=9. Decomposable rank-five spaces have penalty <=15 (rank-four component plus rank-one, or smaller ranks).

At n=8..23 combine (1) with a coordinate refinement whenever 4(h-1)<n, using h=ceil((n+4)/5) and the same connected short-basis argument. This gives the alternative upper bound 14+57 U(n,h)/10^6. In particular (1) suffices for n<=16 (maximum 704/9<79). At n=17..23 the exact table gives coordinate-refinement bounds, in integer units:

    [69078017,70361315,72111899,73492667,75055322,55847576,56531234].

All <79*10^6. This is an exact seven-entry check using the already proved outward cost table. Therefore all ranks <=5 have loss penalty <=79, regardless of unresolved dense cases.

## 4. Rank-six concavity for active n>=82

For indecomposable rank six use h=ceil((n+5)/6). At n>=82, h>=15. A connected full short basis has union at most 6(h-1)-5<n. Short span rank <=5, active size <=5(h-1)<n. Refine by a missing-coordinate zero ternary span, with penalty <=79. The indecomposable counting lemma gives at most 19*3^2=171 crossing directions. Since n<=6h-5,

    -tG'' <= 79+171*2^(1-h)*(h^2+2h-1)
           <=79+21717/8192 <82 <=n.

For decomposable rank six, if one component has rank five, the others have rank at most one, so total penalty <=80. Otherwise one rank-four component plus smaller ranks has penalty <=16, or all ranks <=3 give <=6. In every case penalty <n for n>=82. Thus H''<0 throughout the open parameter interval, proving strict concavity by continuity at the endpoints.

Reproduce the only extra finite check after generating /tmp/curvature_cost.txt via the earlier rank-five replay:

    from collections import defaultdict
    U=defaultdict(int)
    for line in open('/tmp/curvature_cost.txt'):
        n,h,d,c=map(int,line.split())
        U[n,h]=max(U[n,h],c)
    assert [14*10**6+57*U[n,(n+8)//5] for n in range(17,24)] == [
        69078017,70361315,72111899,73492667,75055322,55847576,56531234]

This exact check was executed locally. This is not a full resolution: rank six active sizes 8..81 are not all established, and the original unrestricted conjecture remains open. No original-problem verified-solution count changes.