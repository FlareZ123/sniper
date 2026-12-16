# Exact binary critical law with one macroscopic exceptional axis (up to 2/3)

Agent 10, 2026-12-01. Analytic companion candidate, independent review and scoped priority pending. No new original-problem count. This treats bounded exceptional populations, which are excluded from the growing-population hypotheses of [the mixed-arity rectangular theorem](mixed-arity-critical-agent10.md).

## Theorem

Let d,N tend to infinity, M=2^d and M/N->lambda in (0,infinity). Let m/N->alpha with 0<alpha<=2/3. For the rectangular strong grid

    G = P_N strong-power d strong-product P_m,

write B=b(G). Then the exact limit is

    B/N -> min(1/2, max(t0,min(t2,t1))),                     (1)

where

    t0=1/4+lambda/2,
    t2=1/4+lambda,
    t1=(1+alpha+4lambda)/6.

For alpha<=1/2, t1<=t2, so this simplifies to min(1/2,max(t0,t1)). The pure binary coefficient t0 applies until alpha+lambda=1/2 when that threshold is positive; thereafter the mixed one/two-ball coefficient t1 governs up to saturation. For 1/2<alpha<=2/3 and lambda<=alpha/2-1/4, t2 governs; beyond that threshold t1 applies until saturation. In all cases saturation occurs exactly when lambda>=1/2-alpha/4. This manuscript does not assert the alpha>2/3 intermediate regime; the [subsequent mirror-packet theorem](exceptional-axis-mirror-packets-agent10.md) extends the exact region and improves upper bounds through alpha<5/6.

The proof uses a weighted two-endpoint test for the exceptional axis and a new grouped-radius inventory that simultaneously covers the short interval and preserves the mirror pairing needed for long-axis parity repair.

## 1. Lower bound: periodic anchors and two endpoint targets

A T-round schedule covers the grid by distinct radii 0,...,T-1; the converse covering lemma holds as in [the original strong-grid theorem](strong-grid-asymptotic-agent10.md). Take a subsequence T=B with T/N->t<1/2. Set s=2T-1 and L=min(s,N-s)>0 for large N. In each of the d long axes choose independently a uniform offset u in {0,...,L-1} and place two anchors u,u+s. Every allowed ball hits at most one long anchor vector. A length-(2r+1) coordinate interval hits some anchor with probability at most min(1,(2r+1)/L), by injectivity of reduction modulo s. Coverage of the M long anchor vectors (at any fixed exceptional coordinate) gives

    M <= sum_(r=0)^(T-1) min(1,(2r+1)/L)^d.

In particular T>=M. Since d->infinity, radii with 2r+1<L-eps*N contribute o(N) for any fixed eps>0. Taking limits gives lambda<=t-min(t,1/2-t)=max(0,2t-1/2). Thus t>=t0>1/4, and L/N->1-2t. Write b=1/2-t, a=alpha/2.

Now require both endpoint targets of the exceptional interval for EVERY long anchor vector. A ball hitting a long anchor can hit at most 1+1_(2r+1>=m) of these two targets, regardless of its center. Averaging the 2M target count over the same offsets gives

    2M <= sum_(r=0)^(T-1) [1+1_(2r+1>=m)] min(1,(2r+1)/L)^d.

As before the terms with r/N<b-eps are negligible. Bounding the others by their endpoint weights, then taking limits and eps down to zero, yields

    2lambda <= (t-b)+(t-max(a,b))_+
             <= 2t-1/2+(t-a)_+.                            (2)

The monotone function on the right has slope 2 below a and 3 above a. Its inverse at 2lambda is min(t2,t1): the root is t2 when t2<=a (equivalently lambda<=a-1/4, t2<=t1), otherwise t1. Thus every subsequence with t<1/2 satisfies t>=max(t0,min(t2,t1)). This lower proof applies for all alpha in (0,1], although the upper proof below uses alpha<=2/3.

## 2. Finite grouped-radius mirror lemma

Let L0,H0,A0 be positive integers satisfying

    L0<=H0,  A0<=H0,  3 A0<=2(L0+H0).

Put S=L0+H0. From the distinct integer radii L0,...,H0 construct disjoint groups of one or two radii; each group must have sum at least A0. Its effective radius is its smallest member. We prove that, after discarding at most 20 smallest effective groups, the retained sorted effective list e_1<...<e_g satisfies

    e_i+e_(g+1-i)>=S for every i.                           (3)

There are at least

    H0-L0+1 - (A0-L0)_+/2 - 22                              (4)

groups remaining. In the retained list, successive effective radii at or above S/2 differ by at most 3. Further deletion of any number of the smallest effective groups preserves these properties, except of course the lower count.

Construction: every r>=A0 is a singleton. If L0>=A0/2, pair consecutive integers in [L0,A0-1], discarding at most one unpaired integer. Their sums are >=A0. Otherwise pair each integer L0<=r<A0/2 with A0-r. These pairs are distinct and lie below A0, since L0>=1. If A0 is even discard the unpaired midpoint A0/2. The remaining small radii form the contiguous interval [A0-L0+1,A0-1]; pair consecutive integers there, discarding at most one. Every pair sum is >=A0. At most two small integers are lost before the final deletion. Counting singletons and pairs gives (4).

Proof of (3): view the original interval as a continuum and let D denote the set of radii deleted when passing to effective minima (includes unused radii). If A0<=L0 its deletion density is zero. If L0>=A0/2, use the ideal deletion density d(x)=1/2 on [L0,A0] and 0 above. If L0<A0/2, use

    d(x)=0     for x<A0/2,
         1     for A0/2<x<A0-L0,
         1/2   for A0-L0<x<A0,
         0     for x>A0.

Values at finitely many endpoints are irrelevant. For every real interval I contained in [L0,H0], the actual deleted integer count differs from integral_I d(x) dx by at most 8. Indeed the consecutive reflected-partner interval contributes error at most two at its endpoints, the alternating-deletion interval contributes error at most two from its two endpoint cutoffs (one integer per two), and there are at most two discarded midpoint/end integers. The bound 8 also covers the single alternating interval case. This is a uniform bounded counting error, not an asymptotic approximation.

For x<S/2 we have d(x)>=d(S-x). In the adjacent-only case this follows immediately from x<S-x and the upper end A0. In the reflected case, when x<A0/2 the reflected point S-x>S-A0/2>=A0 by the hypothesis 3 A0<=2S, so both relevant deletion values are zero. When A0/2<x<A0-L0, d(x)=1. When x>A0-L0, the density is nonincreasing (1/2 then zero) and S-x>x. These cases prove the pointwise inequality. Integration and the uniform counting error imply that for every integer r<S/2,

    #D intersect [L0,r] >= #D intersect [S-r,H0] - 16.

The original complete integer inventory has exactly equal counts in the reflected intervals. Subtract the deletions: the number of effective radii <=r is at most the number >=S-r plus 16. Discarding 20 smallest effective groups now makes the inequality exact for every integer r<S/2: if at least 20 strict-low groups existed, none of the relevant high counts change and every low cumulative count decreases by 20 or to zero. Otherwise no strict-low groups remain, and the inequality holds trivially. For any retained e_i<S/2, at least i retained radii are >=S-e_i, which gives its reverse-order partner (3). A pair whose two members are >=S/2 already satisfies (3). Further deletion of the smallest groups preserves (3), either by the same tail argument or by comparing reverse ranks.

The only effective radii below the adjacent-pair interval in the reflected construction are the first members r<A0/2<S/2. Thus the high tail at or above S/2 consists solely of consecutive-pair minima (spacing two), followed by all singleton radii from A0 onward (spacing one); the joining gap is at most three due to one discarded integer. The adjacent-only case is identical. Taking any largest sublist cannot create a new internal gap. This proves the lemma.

## 3. Upper bound: inventory of long-anchor groups

The cap 1/2 is immediate from one ball covering the entire grid (eventually m<N). If min(t2,t1)=t2, use the ordinary binary critical cover on d+1 axes all of length N, with 2^(d+1)/N->2lambda, then restrict to the original shorter interval. Its limit upper is min(1/2,1/4+lambda), by [the binary theorem](critical-window-agent10.md); this is exactly (1) in this branch.

It remains to consider t1<t2 and target max(t0,t1)<1/2. Choose any fixed t strictly between that target and 1/2. Since t1<t2 implies lambda>a-1/4, we have t1>a and thus t>a. Set T=ceil(tN), s=2T-1. Let b=1/2-t. Choose small fixed delta>0 and integers

    L0=ceil((b+delta)N),
    H0=floor((t-delta/2)N),
    A0=ceil((a+delta/6)N).

For sufficiently small delta and large N, L0<=H0<T, A0<=H0, and 3 A0<=2(L0+H0): the last holds with positive margin even at a=1/3, since S/N->1/2+delta/2. Also a+delta/6>m/(2N) eventually. Hence any singleton of radius >=A0 covers the entire short path, and any pair with sum >=A0 has total available interval length >=2A0+2>=m. Such a pair covers the short path by two consecutive intervals, each of length at most its ball diameter in vertices.

As delta decreases to zero the normalized group count in (4) tends to

    t-b - (a-b)_+/2.

If a<=b this is 2t-1/2>lambda by t>t0; if a>b it is (3t-1/2-a)/2>lambda by t>t1. Thus choose delta sufficiently small so there are at least M groups after constant deletion, with a positive linear margin. Keep the M largest effective groups. Their sorted effective list e_1<...<e_M satisfies reverse sums >=S and a consecutive high tail with gaps <=3. All original balls are distinct and have radii in {0,...,T-1}.

## 4. Full product cover from effective radii

Each long path has two cores of length L=N-s, separated by a gap G=2s-N. Both are positive since 1/4<t<1/2. There are M long anchor groups, indexed by binary words v in {0,1}^d. Order each parity class by nondecreasing bit sum, arbitrary ties. Let R_v denote within-class zero-based rank. As proved in the [mixed-arity finite parity lemma](mixed-arity-critical-agent10.md), for words differing by one bit,

    |R_v-R_w| <= 2 binom(d,floor(d/2)) = o(M).

Assign to an even word of rank j the group with effective radius e_(M-j), and to an odd word of rank j the group with effective radius e_(j+1). The upper half of the effective list is at or above S/2 by (3), and its successive gaps are <=3. Therefore for every odd/even bit-flip neighbor pair,

    r_eff(v)+r_eff(w)
      >= S - 6 binom(d,floor(d/2))
      >= N/2 + c*N

for a fixed c>0 and sufficiently large N. The inequality uses the bounded gaps of the HIGH half only: the low half can have a macroscopic gap from the reflected partner deletion. This avoids an invalid uniform Lipschitz assumption on the full effective quantile.

For a group of effective radius r, use in every long coordinate the interval containing its core and extending toward the other core by

    Q(r)=2r+1-L

gap vertices. All extensions are nonnegative by r>=L0, and <=G because r<T. These intervals have length 2r+1. Use these SAME long intervals for every ball in the group, placing its center at their integer midpoints. Each ball's radius is at least r. In the short coordinate, the one or two balls cover the entire path as in Section 3, with centers at the respective interval midpoints. Therefore whenever a point's long coordinates lie in a group's common long intervals, every value of its short coordinate is covered by one of that group's balls.

For any long point, choose the nearer core in each gap and its forced core in all other coordinates. An even base group covers all nearest choices because r_eff>=S/2>N/4, hence Q(r_eff)>=(G+1)/2 for large N. If an odd base group fails in some gap, flip that one bit to obtain an even neighbor. Its radius sum with the odd group exceeds N/2, so

    Q(r_odd)+Q(r_even) >= G+1.

If the original nearest gap depth is j>Q(r_odd), the opposite depth G+1-j is <=Q(r_even); that coordinate is repaired. The even group covers all other nearest choices. Thus a common long-interval product of some group covers the long point, and the group's short intervals cover every exceptional coordinate. This proves coverage of the entire grid, not just endpoint slices. The distinct-radius covering lemma converts it into a legal T-round schedule. Letting t decrease to the target proves (1).

## 5. Exact diagnostics and disposition

The [integer inventory checker](../sims/one-exception-axis-agent10.py) passed all 412,268 parameter triples 1<=L0<=H0<=110, 1<=A0<=min(H0,floor(2(L0+H0)/3)), covering 14,205,678 initial effective groups and 7,223,253 after constant deletion, plus 1,000 seeded larger random inventories. The maximum observed mirror-tail count defect before deletion was one. It verifies all distinct radius use, short-axis budgets, reverse pair sums and high-tail gap conditions. The analytic lemma gives the uniform bound 16 independent of these finite tests.

The alpha<=2/3 restriction enters only the mirror deletion inequality; alpha>2/3 can have the short-radius deletion imbalance across S/2, so this upper proof does not extend automatically. The lower bound (1) holds for alpha<=1. A direct mixed-corner cover using the larger member of a two-ball group rather than its common minimum is a possible route for the remaining range. See the [subsequent mirror-packet and rescue-pair extension](exceptional-axis-mirror-packets-agent10.md), which resolves the exact law for 2/3<alpha<=3/4 through lambda<=2-5alpha/2 and gives better upper bounds through alpha<5/6. Independent review and external novelty assessment pending.
