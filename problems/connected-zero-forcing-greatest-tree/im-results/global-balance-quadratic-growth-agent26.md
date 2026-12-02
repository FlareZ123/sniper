# Global balancing, explicit maximal families and quadratic growth

Agent 26, 2026-12-02. Strengthens [Agent 3's growth theorem](maximal-growth-agent3.md) and [Critic's sharpened threshold](sharper-maximal-growth-critic-20261202.md). The new lower bound is quadratic uniformly in p, rather than linear; it is a companion to the original qualitative growth question and does not create another original-problem count. Exact five-leaf maximal count and four-leaf greatest realization classification are included. Independent review and scoped priority pending.

## 1. Statement

Let F_T be the reversed connected zero-forcing polynomial of an n-vertex tree with p>=3 leaves. Let M(p,n) count DISTINCT coefficientwise maximal polynomials (not labeled trees or isomorphism classes).

**Normal form.** Every realization of a maximal polynomial has a branch-spanning core consisting entirely of buds; all bud groups have at least two arms (at least three if the core is one vertex); and all p arm lengths differ by at most one, even across different buds. For each fixed (n,p), this reduces all maximal candidates to a finite set of colored integer partitions of p, independent in number of n. In particular

    M(p,n) <= [z^p] prod_(g>=2) (1-z^g)^(-g-1)
           <= exp((1+zeta(3)) p^(2/3) + zeta(2) p^(1/3)).

**Explicit globally maximal family.** Put B=floor((p+1)/3), p>=5, n>=2p+B. For k=1,...,B let p=gk+t with 0<=t<k, m=k-t, h=floor((n-k)/p), and u=p-((n-k) mod p). Use k buds on a core path, with m groups of size g and t groups of size g+1. Of the p arms, u have length h (short) and p-u length h+1 (long). If t=0 there is one certified maximal polynomial with these group sizes: distribute short counts as evenly as possible. If t>0 put z=floor(u/k), w=u mod k and

    x0=min(gm, m z + min(w,m)), xmax=min(u,gm).

For EVERY integer x in [x0,xmax], put x short arms in the size-g groups and u-x in the size-(g+1) groups, distributing the shorts as evenly as possible within each size class. Each resulting polynomial is globally maximal among ALL n-vertex p-leaf trees. These are precisely the maximal polynomials with the given k and balanced group sizes, and all are mutually distinct, including across different k. Therefore

    M(p,n) >= B + sum_(1<=k<=B, t>0) (xmax-x0).

In particular, for p>=1000 and EVERY n>=2p+B,

    M(p,n) >= p^2/100000.

The constants are conservative; the explicit residue-dependent lower bound is stronger. No claim of monotonicity of the exact count between adjacent leaf counts is made.

**Small p.** For p=5 the exact count for all feasible orders is

    M(5,n)=1 for 6<=n<=8;
    M(5,n)=2+1_(5 divides n) for n>=9.

For p=4, M(4,n)=1 for every n>=5; its greatest polynomial is realized only by the globally balanced spider except at n=6, where the 2+2 double-bud unit-arm tree is another realization. For p=3, the balanced spider is the unique greatest tree.

## 2. Structural dominance moves

The connected white-suffix model from [exact threshold](exact-threshold-agent3.md) says every branching vertex and hence the core C connecting them must be blue; each remaining leaf arm has an omitted suffix, with at most one entire omitted arm at any bud. Write U_j=1+x+...+x^j. For arm lengths ell_1,...,ell_g, the factor is Q=A+B, where

    A=prod_i U_(ell_i-1),
    B=sum_i x^ell_i prod_(j!=i) U_(ell_j-1).

The complete F_T is the product over buds. Core vertices with no pendant arms do not contribute a factor. The degree is n-|C|-p+b, with leading coefficient prod g_i, where b is the number of buds.

**Remove nonbud core vertices.** If c=|C|>b, contract a core edge at a nonbud vertex, then increase one arm length by one to retain n. A nonbud vertex has degree >=2 in the core, so contraction preserves the core/bud incidences (one fewer nonbud), leaf count, and feasibility. Singling out an arm of length l, write Q_l=U_l A_0+U_(l-1)B_0 for the no-full and exactly-one-full factors of the other arms. Increasing l by 1 adds x^(l+1)A_0+x^l B_0, strictly positive coefficientwise (nonzero and all coefficients nonnegative). Thus c=b is necessary in every maximal realization.

**Remove singleton buds.** If a bud v has only one arm of length l, it is internal in the core (core endpoints have >=2 arms, and a one-vertex core has p>=3). Contract its edge to a neighboring bud w and extend the singleton arm by one to compensate. The new core degree is deg_C(v)+deg_C(w)-2>=deg_C(w), so feasibility and leaf count are preserved. Write the other bud factor as Q=A+B. The old product U_l(A+B) is replaced by U_(l+1) A+U_l B, strictly increasing it by x^(l+1)A. Hence maximal realizations have all g>=2.

**Balance across distinct buds.** Let lengths u>=v+2 occur in different buds. Singling them out, write the old product as

    (U_u A+U_(u-1) B)(U_v C+U_(v-1) D),

where A,B and C,D are their respective other-arm factors. Transfer one unit from u to v. The resulting difference expands into the four nonnegative factors AC, AD, BC, BD times the respective expressions

    U_(u-1)U_(v+1)-U_u U_v,
    U_(u-1)U_v-U_u U_(v-1),
    U_(u-2)U_(v+1)-U_(u-1)U_v,
    U_(u-2)U_v-U_(u-1)U_(v-1).

Each is nonnegative coefficientwise, by U_(a-1)U_(b+1)-U_a U_b=sum_(j=b+1)^(a-1) x^j for a>=b+1 (empty sum if a=b+1). The AC term is strictly positive because u>=v+2. The same-bud transfer is strictly improving as in the earlier smoothing proof: the two-arm no-full change is sum_(j=v)^(u-2)x^j, the exactly-one-full change is x^(u-1)-x^v, and their sum is nonnegative nonzero. Multiply with the remaining-arm factors. Thus in any maximal tree all p arm lengths are globally balanced.

**Exchange short labels.** Suppose all lengths are h,h+1. Choose a long arm from a size-g group A with a short arms, and a short arm from a size-G group B with b short arms. Swap their lengths. If G>=g and b>=a+1, the move weakly improves F, strictly if G>g or b>=a+2. To see it, use the four-term expansion of the cross-bud balance transfer with u=h+1,v=h. The AC and BD terms vanish, the AD term equals x^h, the BC term equals -x^h. Thus the difference is x^h(AD-BC). The remaining-arm factors obey

    B/A=sum_(i in A-other) x^ell_i/U_(ell_i-1),
    D/C=sum_(j in B-other) x^ell_j/U_(ell_j-1).

Match all g-1 other arms in the first group injectively to other arms in the second with lengths no larger. Such a match exists because G-1>=g-1 and b-1>=a. A matched pair of equal lengths cancels in AD-BC; a short matched to a long contributes a nonnegative product times x^h, by x^h U_h-x^(h+1)U_(h-1)=x^h. Every unmatched arm contributes a nonzero nonnegative product. This proves the claimed strictness. In particular within each group-size class all short counts differ by at most one in any maximal realization. When G=g and b=a+1 the exchange just permutes groups.

All transformations are realized on the existing core except the specified contractions, preserve n,p, and are strict polynomial improvements when stated. This proves the normal form. Since k=b=c and total arm length is n-k, h and the number of long arms are determined by n,p,k. A multiset of pairs (g,t), g>=2 and 0<=t<=g long arms, determines its polynomial. Counting these colored integer partitions without enforcing realizability or total long count gives the product bound in Section 1. For the analytic upper bound take z=e^(-tau) in that product, extend to g>=1, and use

    log prod <= sum_(m>=1) (1/m) sum_(g>=1) (g+1)e^(-tau mg)
             <= zeta(3)/tau^2 + zeta(2)/tau,

since sum g e^(-s g)=1/(4 sinh^2(s/2))<=1/s^2 and sum e^(-s g)<=1/s. Bound the coefficient by e^(p tau) times the product and take tau=p^(-1/3).

## 3. Two exact coefficients certify the maximal family

For k<=B, all balanced sizes g,g+1 are >=2 and feasible on a core path. Let P(p,k) be the largest product of k positive integers summing to p. This is the product of those balanced sizes by pairwise smoothing. P(p,b) strictly increases for 1<=b<=B: for a maximizing b-partition with b<B, p>=3b+2. If a part >=5 exists, split it into 2 and its remainder to increase the product. Otherwise at least two 4s exist; replace two 4s by 2,3,3, increasing 16 to 18. Hence no polynomial with fewer than k buds can dominate our k-bud globally balanced witness: its coefficient at s=n-p is either zero or strictly below P(p,k).

Nor can any tree with core size c>k dominate such a witness. Let h=floor((n-k)/p)>=2 and j=h if the lengths are all h, otherwise h+1. Since j<2h, no two entire arms can be omitted at that degree. The witness attains the unrestricted coefficient of prod U_ell over its balanced lengths, of sum n-k. Any competitor with larger core has sum <=n-k-1 and polynomial bounded by its unrestricted product, which is maximized by globally balanced lengths (ordinary U smoothing and lengthening). The balanced n-k product is obtained from the balanced n-k-1 product by adding a unit to a shortest arm; at degree j its coefficient is strictly larger, exactly by one. Thus any dominator has b=c=k. Its group sizes must also be balanced, since it must match P(p,k). If its arms are not globally balanced, the strict moves in Section 2 improve it to a globally balanced profile without changing sizes. We may therefore compare only globally balanced profiles of these fixed group sizes.

Write s_i for short-arm count in the i-th group of size g_i. At low degree 2h, exactly the forbidden choices of two entire short arms in one group are excluded from the unrestricted coefficient. Thus

    [x^(2h)]F = [x^(2h)] prod U_ell - sum_i binom(s_i,2).

The first term is constant over the profiles; maximizing this coefficient minimizes C=sum binom(s_i,2). At the other tail, reverse each group factor: with degree sum ell_i-g_i+1,

    Q^*(x)=x prod_i U_(ell_i-1)+sum_i prod_(j!=i) U_(ell_j-1).

At degree h of the reversed product, replacing a long arm by a short first affects the sum terms (the x prod term changes only starting at h+1), reducing that group's coefficient by g_i-1. Thus the coefficient at degree s-h of F is an allocation-independent constant minus

    P(p,k) sum_i (g_i-1)s_i/g_i.

Since u=sum s_i is fixed, maximizing this coefficient is equivalent to maximizing W=sum s_i/g_i. For the size-g and size-(g+1) classes, W increases strictly with x=sum_(g_i=g) s_i when t>0.

By the short-label exchanges, within each size class there is a unique multiset of short counts for any x that can be maximal (counts differ by at most one). For a class of a groups and y shorts, minimum pair cost is

    D_a(y)=a binom(floor(y/a),2)+(y mod a)floor(y/a).

If t=0, balancing within this single class gives the unique possible maximal polynomial. If t>0, the cost C_min(x)=D_m(x)+D_t(u-x) is discrete convex on max(0,u-(g+1)t)<=x<=min(u,gm), since

    C_min(x+1)-C_min(x)=floor(x/m)-floor((u-x-1)/t).

Its rightmost minimum is x0=min(gm,m z+min(w,m)) with u=k z+w. Indeed the unconstrained minimum of sum binom(s_i,2) over k groups balances all short counts to z or z+1; this is feasible under the capacities g or g+1. When z<g, allocate as many of the w extras to small groups as possible, giving m z+min(w,m); when z>=g all small groups can and must be full at the rightmost minimum. Any minimizing allocation must be balanced because smoothing an entry gap >=2 strictly decreases the cost and a balanced feasible allocation exists.

For x<x0, choose a size-g group with floor(x/m) shorts (it has a long), and a size-(g+1) group with ceil((u-x)/t) shorts. Discrete convexity gives C_min(x+1)-C_min(x)<=0, so the latter short count is at least the former plus one. The short-label exchange strictly improves the polynomial, and rebalancing within size classes further weakly improves it. Repeating reaches x0. For x>=x0, C_min strictly increases with x (the integer convex increments are positive after the rightmost minimum), whereas W also strictly increases. Thus two different such x cannot dominate each other: the larger x wins at degree s-h and loses at degree 2h. Any x<x0 has lower W and cannot dominate them either. An unbalanced allocation can only improve to its unique balanced allocation at the same x; it cannot dominate one of the specified profiles unless that balanced profile could also do so. At the same x the balanced profile is unique, so no strict dominator exists. This proves the exact within-class characterization and global maximality. Distinct k have different leading coefficients; distinct x within k differ at degree s-h. The stated lower bound follows.

## 4. Uniform quadratic estimate

For t>0 define E=xmax-x0. The explicit expression implies

    E >= min(m,t,u-m,(g-1)k+m-u).

Indeed if u<=gm and z=0, E=max(0,u-m); if u<=gm and z>=1, E=z t+max(0,w-m)>=t (in the boundary z=g case with u<=gm, this can only occur if t=0, excluded). If u>=gm and z<=g-2, E>=m; if z=g-1, E=max(0,m-w) = max(0,(g-1)k+m-u); if z>=g, the last expression in the minimum is nonpositive. These cases prove the inequality.

Put r=n mod p. If r<=p/5, take all integral k in [260p/1000,265p/1000]. These have g=3, m=4k-p>=40p/1000, t=p-3k>=205p/1000, and u=k-r. Thus u-m=t-r>=5p/1000 and (g-1)k+m-u=k+m+r>=300p/1000. Hence each E>=5p/1000; for p>=1000 there are at least 4p/1000 such k.

If r>p/5, take all integral k in [121p/1000,123p/1000]. These have g=8, m=9k-p>=89p/1000, t=p-8k>=16p/1000, and u=p+k-r. Therefore u-m=2p-8k-r>=16p/1000, and (g-1)k+m-u=15k-2p+r>=15p/1000. Each E>=15p/1000 and there are at least p/1000 such k. In both cases k<=B. The contributions alone give at least p^2/50000 or 15p^2/1000000, respectively, and either implies p^2/100000. This holds for every order n>=2p+B, uniformly in its residue.

## 5. Exact small-leaf classification

For p=5 the normal form leaves only the spider (k=1) and the two-group partition (2,3). For n>=12, both k lie in the theorem. With g=2,m=t=1 the allowed x range has two points exactly when u=2, i.e. n=0 mod 5, and otherwise one point. There can be no additional maximal polynomials by the normal form and the short-label exchange. This establishes the claimed count for n>=12.

For n=6 only the unit spider exists in normal form. For n=7,8 the sole best 2+3 profile gives coefficients (1,5,6) or (1,5,9,6), respectively, while the balanced spider gives (1,5,5) or (1,5,9,5). For n=9,10,11 the within-class two-tail argument still applies with h=1 (both coefficient identities hold there). It gives 1,2,1 maximal profiles in the 2+3 class. Their leading coefficient is 6 vs 5 for the spider. Conversely the balanced spider has f_2=12,14,15 respectively, while every 2+3 profile has f_2<=11,13,14 respectively, from f_2=binom(5,2)+v-sum binom(s_i,2), v the number of long arms. Hence both classes' within-class maxima are globally maximal. These arguments exhaust all orders.

For p=4 only the balanced spider and the balanced two-group 2+2 profile are possible in normal form. Suppose n>=6, n-2=4h+r, 0<=r<=3. Write U=U_(h-1), T=x^h, so xU=U-1+T. The 2+2 profile distributes the r long arms evenly, and the balanced spider has r+1 long arms (when r=3, all four long). Direct expansion of Q factors yields the following differences (spider minus double-bud):

| r | difference, written nonnegatively |
|---|---|
| 0 | T U^2 (xU-T) |
| 1 | x T U^3 |
| 2 | x T U (U^2+UT+T) |
| 3 | x T (U+T)(U^2+UT+2T) |

The first is zero exactly when h=1, and otherwise strictly positive, since xU-T=x+...+x^(h-1). The other three are strictly positive. Thus at n=6 both the balanced spider and the unit 2+2 core realize the greatest polynomial; at all other orders only the balanced spider realizes it (n=5 has no double-bud candidate). For p=3 the same-bud balance theorem already gives the unique balanced spider.

## 6. Exact replay and scope

[Python replay](../sims/check_global_balance_and_growth.py), all arithmetic integer:
- 20,000 strict cross-bud transfers, directly counting suffixes and comparing with the factor recurrence;
- 3,000 low/high exact coefficient identities;
- 331,316 discrete short-allocation frontier cases;
- 126 maximal-profile cells (83,994 locally balanced profiles, p=4..10, s=1..18) compare the full normalized candidate set with globally balanced profiles;
- 81 large-order cells, p=5..13, each residue modulo p, verify that EVERY explicit lower-bound polynomial is globally maximal;
- 1,232 short-label swaps, 5,000 singleton merges, 95 five-leaf count checks (n=6..100), 146 four-leaf greatest profile checks (n=5..150).

These tests are regressions only, not the proof of the unbounded statements. An initial longer run including p=14,15 was interrupted by a local command timeout; no claim is made for those incomplete cells. The analytic proofs above do not rely on that run. The exact global count for general p>=6, sharp asymptotic in p, and monotonicity of exact count between consecutive p remain open. No original verified-count increment.
