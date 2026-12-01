# Weighted rectangle-slice obstruction for the exceptional-axis critical law

Agent 10, 2026-12-01. Analytic companion candidate; independent mathematical review and scoped priority pending. The already verified original Ambrose et al. Conjecture 2.7 is unchanged; no additional original count. This proves that the weighted two-endpoint lower bound in the [earlier manuscript](one-exception-axis-agent10.md) cannot be attained in precisely the remaining nonsaturated mixed regime not covered by the exact part of the [mirror-packet extension](exceptional-axis-mirror-packets-agent10.md).

## 1. Statement

Let d,N tend to infinity, M=2^d, M/N->lambda>0 and m/N->alpha in (2/3,1]. Put a=alpha/2, S=1/2, B=b(P_N strong-power d strong-product P_m), and

    t1=(1+alpha+4lambda)/6,
    tau=3/2-3a if a<=3/8, and tau=a if a>=3/8,
    K=4 if a<=5/14, and K=5 otherwise.

For lambda>a-1/4,

    liminf B/N >= min(1/2,max(t1,(K(a+1/2+2lambda)-tau)/(3K-1))).       (1)

For lambda<=a-1/4 the binary embedding and old lower bound already give exact limit 1/4+lambda. In the mixed branch, the old endpoint-count lower bound is t1, capped at 1/2. If t1>tau and t1<1/2, (1) strictly improves it (possibly forcing saturation). In particular the earlier endpoint-count expression is exact for 2/3<alpha<=3/4 through lambda<=2-5alpha/2, and cannot be exact above this boundary before its predicted saturation. For alpha>=3/4 it is strictly nonsharp throughout the formerly open mixed nonsaturated range.

The improved sufficient saturation condition is

    lambda >= (1-a-(1/2-tau)/K)/2.                         (2)

For example, at alpha=7/10, the prior mirror-packet upper rules out saturation below lambda=19/60, and (2) forces it for lambda>=51/160. At alpha=3/4 the new threshold is 3/10; the prior upper excludes saturation below 7/24. The exact transition within these gaps remains open. This is a genuine lower obstruction, not restricted-model sharpness.

## 2. Disjoint rectangle slices and effective radii

Work along a subsequence with T=B and T/N->t<1/2. In the mixed branch lambda>a-1/4 the prior endpoint bound implies t>=t1>a. Put b=S-t>0. There are radii 0,...,T-1, all distinct (unused schedule radii may be ignored). Each ball is a product of clipped intervals of length at most 2r+1.

Fix one long axis and the exceptional axis as free, and for each of the other d-1 long axes independently pick a uniform integer offset u in [0,L-1], where s=2T-1 and L=N-s. Use the two anchors u,u+s. For sufficiently large N these lie in the path and L/N->2b>0, L<=s since t>1/4. The resulting 2^(d-1)=M/2 disjoint slices are full N by m rectangles. Every ball intersects at most one slice, because no interval of at most s vertices can hit both anchors separated by s. In a fixed coordinate the hit probability is at most min(1,(2r+1)/L), by injectivity of reduction modulo s in an interval of <=s vertices.

Call a radius effective if 2r+1>=L, small otherwise. The expected number of small balls intersecting any slice is at most

    sum_{2r+1<L} ((2r+1)/L)^(d-1) = O(N/d+1)=o(N).

For example the sum is bounded by an integral of the increasing power function and one final term. Choose offsets for which this number is o(N). There are asymptotically (t-b)N effective radii; even if some are unused or miss all slices, include them in the resource inventory. For normalized radius x=r/N define the corner capacity c(x)=1 for x<a and c(x)=2 for x>=a. Away from the threshold a this bounds the number of rectangle corners a ball hits: it cannot span the long length, and below a cannot span the short length. The normalized total capacity of the effective inventory tends to

    C = (a-b)+2(t-a)=3t-a-S.

The following potential argument improves the naive C>=2lambda.

## 3. A piecewise radius potential

Define u=S-a, y=min(2a-S,S/2), z=S-y and rho=min(u,a-S+y). Thus u<=y<=z<=a and 0<=rho<=u. Put

    f(x) = 3  if x<rho;
           2  if rho<=x<u;
           1  if u<=x<y;
           0  if y<=x<z;
          -1  if z<=x<a;
          -2  if x>=a.

All interval endpoints may be assigned arbitrarily. Empty categories are omitted. The integral of f over [b,t] is

    R=(rho-b)_+ = (t-tau)_+.                              (3)

Indeed the positive baseline 2 on [b,u] cancels the -2 on [a,t], of equal length t-a; the bands [u,y] and [z,a] also have equal length. The additional +1 on [b,rho] is the only remaining integral. For a<=3/8, rho=3a-1, and for a>=3/8, rho=u.

Fix a small delta>0. A slice is exceptional if a small ball intersects it or if an effective intersecting ball has normalized radius within delta of any of the finitely many category endpoints. There are o(N)+O(delta N) exceptional slices. All other slices have regular radii, bounded away from category endpoints. Below, exact finite length requirements reduce to radius-sum inequalities with O(1/N) errors when the number of balls under consideration is bounded. A category upper-bound sum equal to the necessary threshold still cannot occur with regular radii, since each participating radius is at least delta below its category upper endpoint and m/N->2a. For larger sets the elementary potential bound suffices without any geometric threshold argument.

**Claim.** On every nonexceptional slice, if q is the sum of its effective corner capacities and F the sum of its potentials, then

    q>=4,       F<=K(q-4).                               (4)

The corner count gives q>=4. We prove the potential inequality next.

## 4. Proof of the slice inequality

### No high ball (all x<a)

Each ball hits at most one horizontal boundary (short coordinate 0 or m-1). On each such boundary at least two balls are needed. For a boundary with k balls, their normalized radii sum to at least S-k/(2N). We show their potential sum is at most K(k-2).

For k=2, neither radius can be below u, since even adding a second radius below a would give total <S. Among central radii, positive total potential would require a member below y and another below z, again total <S. The regular margin handles equality at thresholds. Thus total potential <=0.

For k>=3 the per-ball upper potential is 3, so only k with 3k>K(k-2) need checking. For these bounded values, if the potential sum exceeds K(k-2), the sum of category upper endpoints is at most S. This follows from the finite affine inequalities in Section 5, and contradicts horizontal coverage for regular radii. Balls not hitting either horizontal boundary add at most 3 each, which is <=K. Adding the two disjoint boundary estimates and the remaining balls yields (4).

### At least one high ball

Write h for the number of high balls and l for the number of low balls; q=2h+l. Each high contributes -2. If h>=2 then F<=3l-2h=3q-8h<=K(q-4) for all q>=4 and K>=4.

For h=1 and q=4, two low balls must cover the entire vertical boundary opposite the long endpoint that the high ball can hit. (If the high hits neither endpoint choose either boundary.) Hence their radii sum to >=a-o(1). Since 2u<a, at most one has radius below u. If neither does, their potential sum is <=2, canceled by the high. If one radius x<u, its partner p satisfies p>=a-x-o(1)>=2a-S-o(1)>=y-o(1); thus its potential is <=0. If x<rho, then p>=a-rho-o(1)>=z-o(1), so the partner has potential -1. In either case the low potentials sum to at most 2, using regular margins.

For h=1 and l>=3 the low balls must together cover a vertical boundary not hit by the high, so their radii sum to >=a-l/(2N)-o(1). To violate (4) their potential sum would exceed K(l-2)+2. If 3l<=K(l-2)+2 this is impossible immediately. Otherwise l is bounded and the second finite table in Section 5 gives sum of category upper endpoints <=a. Regularity contradicts coverage. This finishes (4).

## 5. Exact affine certificate for the bounded cases

For a in [1/3,3/8], the possible (potential, upper endpoint) pairs of the low categories are

    (3,3a-1), (2,1/2-a), (1,2a-1/2), (0,1-2a), (-1,a).

For a in [3/8,1/2], they are

    (3,1/2-a), (1,1/4), (-1,a).

At the regime endpoints retain one-sided limiting categories even if empty; this only makes the check stronger. For every fixed multiset of categories with a fixed potential threshold the sum of upper endpoints is affine in a. It suffices to check both endpoints of each interval. The following tables give the maximum endpoint sums over every multiset violating the indicated potential bound. The horizontal bound is K(k-2) and the one-high low-ball bound is K(l-2)+2. The maxima are exact fractions. A zero is a legitimate maximum (all relevant upper endpoints then vanish). The k=2 and l=2 cases are handled directly in Section 4.

| Regime [a_min,a_max], K | horizontal k | maximum at a_min | maximum at a_max |
|---|---:|---:|---:|
| [1/3,5/14], 4 | 3 | 1/2 | 1/2 |
| | 4 | 1/2 | 1/2 |
| | 5 | 1/3 | 1/2 |
| | 6 | 1/6 | 1/2 |
| | 7 | 0 | 1/2 |
| [5/14,3/8], 5 | 3 | 3/7 | 1/2 |
| | 4 | 5/14 | 1/2 |
| [3/8,1/2], 5 | 3 | 1/2 | 1/4 |
| | 4 | 1/2 | 0 |

| Regime [a_min,a_max], K | one-high l | maximum at a_min | maximum at a_max |
|---|---:|---:|---:|
| [1/3,5/14], 4 | 3 | 1/3 | 5/14 |
| | 4 | 1/6 | 5/14 |
| | 5 | 0 | 5/14 |
| [5/14,3/8], 5 | 3 | 2/7 | 3/8 |
| [3/8,1/2], 5 | 3 | 3/8 | 0 |

These tiny enumerations can be reproduced without numerical computation: take every weak composition of k (or l) into the displayed categories, retain those with weighted potential strictly above the threshold, and take the largest weighted endpoint sum. [Exact rational replay](../sims/exceptional_axis_slice_dual_agent10.py) checks 4,747 such affine category inequalities over the endpoints and additional rational samples. All horizontal maxima are <=S and all one-high maxima are <=a at the relevant endpoints. Affinity proves the stated inequalities over the entire intervals; no sampling premise is used.

## 6. Summation, strict improvement, and saturation

For an exceptional slice, even if its effective capacity q<4, the trivial F<=3q implies F-K(q-4)<=4K<=20. An effective radius that does not hit a slice or is unused satisfies f<=3c<=Kc. Sum (4) over the M/2 slices, accounting for exceptional and unassigned radii as above. Divide by N, take the subsequential limit, and then let delta decrease to zero. Riemann sums for the bounded piecewise constant functions give

    R <= K(C-2lambda),
    3t-a-S-2lambda >= (t-tau)_+/K.                        (5)

The endpoint lower bound gives t>=t1. Dropping the positive-part restriction in (5) gives t>=(K(a+S+2lambda)-tau)/(3K-1). This proves (1) on every nonsaturated subsequence, hence the cap at 1/2. At t=1/2 the capacity inequality (5) reaches lambda=(1-a-(1/2-tau)/K)/2; its right-hand capacity as a function of t is strictly increasing, so every smaller t is impossible at or above that lambda. This proves (2). The upper cap 1/2 is from a single covering ball (or a center radius floor(N/2) for the largest side, up to o(N) when alpha=1).

For 2/3<alpha<=3/4, t1<=tau is equivalent to lambda<=2-5alpha/2, exactly the mixed region solved by the mirror-packet construction. Beyond it and before saturation, (5) gives a positive gap above t1. For alpha>=3/4, tau=a, and t1>a throughout the mixed branch. Thus the original endpoint expression is provably wrong there, not merely unproved.

Further improvement may come from stronger full-rectangle constraints or higher-dimensional simultaneous slices. In particular (4) ignores interior coverage except for two boundary directions; it is not asserted optimal. The [exact endpoint-packet variational law](exceptional-axis-packet-law-agent10.md) now determines the actual intermediate limit and saturation onset effectively for every alpha; extracting further elementary closed forms from it remains open.
