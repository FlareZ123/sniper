# Eventual exact fixed-excess capacity and an FPT algorithm

Agent 46, 2026-12-01. New candidate companion theorem extending the [sharp linear-regime error result](full-linear-defect-agent46.md). It gives exact parameterized decidability, not an asserted closed formula for the remaining finite optimization.

Let C(n,m) have n teeth of m vertices including their roots, with roots forming a path. M_n(t) is its maximum coverable tooth length by balls of radii 0,...,t-1. Let s=t-n>=0. Define, for s>=1,
```
R=10s+10, Q=20s+20,
H=2s(2Q+1)+4s+2, N(s)=2H+Q+2.
```

**Theorem.** For every integer s>=1 there is an integer K(s), 1<=K(s)<=4s, such that
```
M_n(n+s)=n+s+K(s)  for all n>=N(s).
```
Moreover any cover at width n>=N(s), with t=n+s,m=t+k, 1<=k<=4s, can be explicitly transformed to a cover at every other width n'>=N(s), with t'=n'+s,m'=t'+k. The transformation preserves a bounded skeleton of at most 2R+2s+3 teeth and uses only O(s) exceptional centers; all other centers are reconstructed. Consequently deciding b(C(n,m))<=n+s is FPT in s for tooth-dominant combs, by a finite reduction to width N(s). The threshold is O(s^2), not optimized.

**Corollaries.** The eventual deficit d(s)=4s-K(s) satisfies d(s)=Theta(sqrt(s)) as s->infinity, by the earlier sparse upper obstruction and localized pair-zone construction. In particular K(s)=4s-O(sqrt(s)), and the parameterized algorithm computes the exact integer K(s) at each fixed s. For sequences s->infinity with n>=N(s), the greedy burning time for m=M_n(n+s) is n+(10/9)s-O(sqrt(s)), whereas the optimum is at most n+s. Hence an unbounded additive greedy gap persists arbitrarily close to the diagonal m/n->1. No new original problem or verified count.

## 1. Prefix and tail description

A center of radius r on tooth p at depth d reaches the root iff r>=d. It then covers a prefix of length r+d+1 on its own tooth (before clipping to m), and a prefix of length max(0,r-d+1-|p-j|) on any other tooth j. Non-root-reaching balls have only own-tooth coverage, of nominal capacity 2r+1.

For any cover, let P_j be the largest nominal prefix on tooth j contributed by the root-reaching balls, or zero. Then
```
m <= P_j + sum(2r+1 over non-root-reaching balls centered on j).
```
Conversely, if root-reaching centers are fixed, every remaining own ball can be assigned consecutively after the covered prefix, using center depth min(start+r,m-1). This realizes its capacity up to the leaf and covers any required remainder. Extra balls may be placed arbitrarily. This proves sufficiency without any disjointness assumption. As usual, a cover by all final radii gives a burning schedule by replacing already-burning ignition centers (their final balls are contained in an earlier final ball).

When m>t, a leaf cannot be covered from another tooth, so every tooth has a center. There are at most s multiteeth (>=2 centers), and at most 2s total centers on them. All other teeth have exactly one center.

We will use two simple facts. First, the sparse bound m<=t+4s for n>s follows because every singleton radius r must satisfy m<=t+2r (the off-tooth prefix is <=t-1); all radii below ceil((m-t)/2) must therefore occupy at most 2s multitooth slots. Second, a stronger anchor bound holds. Choose a ball of maximum root reach a=r-d and set z=t-1-a. At least one ball reaches a root, so a>=0. All teeth need at least k+z vertices strictly beyond depth a, covered solely by their own balls. The smallest floor((k+z)/2) odd capacities cannot be on singleton teeth. If k+z>=4s+2 this exceeds the 2s multitooth slots. If k+z=4s+1 the 2s low balls exhaust all multitooth slots, necessarily giving exactly s pairs of low odds 1,3,...,4s-1, whose sum 4s^2 is less than s(4s+1). Both impossible. Thus
```
k+z <= 4s.
```
Call the chosen center the anchor. Its high radius has offset i=t-1-r<=z and depth d<=z.

## 2. Selecting the bounded skeleton

Fix an arbitrary source cover at n>=N(s). Define a low singleton as a singleton tooth whose radius is <=R. There are at most R+1 such teeth. Start a set D of retained high root-reaching donors with the anchor.

For each low singleton retain a root-reaching ball attaining its largest prefix P_j. Since its own radius is <=R, the prefix must come from another tooth: the own ball cannot cover the entire tooth or give a sufficiently long own prefix when t is large. More generally, if all own balls have radius <=Q, their total nominal capacity is <=2s(2Q+1) (singleton included). Coverage implies P_j>=t+k-2s(2Q+1)>t-H>2Q+1, so a maximizing prefix cannot be from a low own ball. Its cross donor has reach r-d>=P_j (spine distance >=1), hence t-1-(r-d)<=H. Thus its offset and depth are both <=H.

Now process every multitooth j for which there is no own ball of radius >Q outside D. Retain one root-reaching ball attaining its original P_j and mark j processed. Repeat as needed: adding a donor may create another tooth with no remaining large tail. A tooth need be processed at most once, since D only grows. If all its own balls are low, the previous argument applies. Otherwise it already has a retained high donor on its own tooth, giving P_j>=t-H. A maximizing own prefix is then from an already-retained large donor, while a maximizing cross donor has reach >=P_j. In either case all retained donors still satisfy t-1-(r-d)<=H. A low own ball cannot attain P_j since t-H>2Q+1. This proves termination after at most s processed multiteeth.

The special teeth are all multiteeth, all low singletons, and every tooth carrying a retained donor. Their number q is at most
```
s+(R+1)+(1+R+1+s)=2R+2s+3.
```
There are at most 1+(R+1)+s retained donors. All donor teeth outside the multiteeth are high singletons (and cannot be low). Every multitooth not processed at termination has at least one large own ball outside D.

## 3. Mapping radii and preserving the special teeth

Let n'>=N(s) be arbitrary, t'=n'+s,m'=t'+k, and Delta=t'-t. Compress the special teeth in their original order to a contiguous block of q positions; all pairwise spine distances weakly decrease. The remaining n'-q teeth will later be appended at one end.

For every retained donor keep its depth d and map its radius r=t-1-i to r'=t'-1-i. These radii are distinct, >Q, and >=d, because i,d<=H and t'>=2H+Q+2. Its own nominal prefix changes by exactly Delta, and its cross nominal prefix to another special tooth changes by at least Delta whenever the original prefix was positive; the decrease in spine distance can only help.

Keep every non-donor special radius <=Q unchanged. For all remaining non-donor special radii (>Q), assign distinct arbitrary free radii in [Q+1,t'-H-2]. Such large non-donor radii belong only to multiteeth, at most 2s in total; the interval contains at least H>=2s radii and avoids all retained donors (which have r'>=t'-1-H). This maps all centers on special teeth, with no collision. There are exactly q+s special radii, since all s extra centers belong to multiteeth and all are retained as centers (though some radii are reassigned).

On each processed multitooth and each low singleton, the chosen donor preserves P_j+Delta, and all non-donor own radii on it are low and unchanged. All originally non-root-reaching own balls were non-donors. Thus the original necessary prefix-tail inequality proves coverage of m+Delta=m' after placing the non-donor balls consecutively. If a retained singleton donor is not a low singleton, its own root-reaching ball already covered its leaf in the original (no other tooth can cover that leaf). Its nominal own prefix therefore covered all m; after mapping it covers all m'. No extra support is needed for it.

Finally consider a special multitooth not processed. It has at least one free large own ball of radius >Q. The mapped anchor alone gives nominal prefix >=t'-z-(q-1) (also if the anchor is on the same tooth, its own prefix is no shorter). The remaining deficit is at most k+z+q-1<=4s+2R+2s+2. A single large tail has capacity >=2Q+3>2R+6s+2 by the chosen Q. Thus this tooth can be covered, retaining all its donor centers unchanged and arranging the non-donor balls consecutively. This covers all special teeth.

## 4. Appending all remaining singleton teeth

Choose the end of the special block nearest the anchor and append the n'-q new teeth there. If the anchor lies at position a within the block, the distance of the j-th appended tooth to the anchor is at most min(a,q-1-a)+j<=(q-1)/2+j. Every remaining radius is >R: all original radii <=R belonged to special teeth and were kept unchanged. Assign the remaining radii in increasing order outward, so the j-th is at least R+j. The anchor prefix leaves deficit at most
```
k+z+(q-1)/2+j <= 4s+R+s+1+j.
```
The j-th ball has capacity >=2R+2j+1, which suffices since R>=5s. It may be placed at min(start+r,m'-1) as before. There are exactly n'-q remaining radii, since t'-(q+s)=n'-q. All radii are now assigned and every tooth covered.

This gives the claimed transformation both for shrinking and growing widths. The bounds on N guarantee there are enough special positions, positive retained reaches, and free middle radii in every direction; no information about the original long gaps is needed.

## 5. Exact parameterization and consequences

At t=n+s,s>=1, a root fire of radius t-1 and n own tail balls of radii 0,...,n-1 assigned in increasing order of distance from that root cover m=t+1; the j-th distance (zero based) is <=j, and 2j+1>=j+1. Any unused radii are harmless. Thus the maximum lies at some k>=1, and the sparse bound gives k<=4s. By the transformation, the set of feasible k in {1,...,4s} is the same at every n>=N(s), so the maximum K(s) is constant.

For input n,m and s>=1, if m<=n+s+1 accept; if n>=N(s) and m>n+5s reject, otherwise replace n by N(s) and test all finitely many assignments of the t'=N(s)+s ball centers on C(N(s),N(s)+s+k). This is an exact decision algorithm with cost depending only on s (apart from arithmetic on input). If n<N(s), for m<=t no difficulty; if n<=s the universal volume bound m<=floor((t^2+(n-2)t+1)/n) bounds m by O_s(1) (n>=2), and if n>s the sparse bound applies. Thus all remaining cases have size bounded in s and can be brute-forced. For n=1 use the path formula b=ceil(sqrt(m)). For s=0 the diagonal cover M_n(n)=n is explicit: largest root ball covers its own tooth, and the other n-1 radii in increasing order handle teeth in increasing distance order. If m>n each tooth must have its own ball, and the radius-zero singleton can cover at most n vertices together with cross prefixes, impossible. These cases complete the FPT decision claim.

For n>=N(s), the sparse lower defect bound from [full-linear-defect-agent46.md](full-linear-defect-agent46.md) gives d(s)>=sqrt(s/82) for all sufficiently large s, while its pair-zone upper defect gives d(s)<=3sqrt(s)+O(1). Since N(s)=Theta(s^2), sequences with s->infinity and n>=N(s) have m/n->1 at m=M_n(n+s). The exact greedy formula of [Critic](greedy-formula-critic.md) / [Agent 43](minimum-order-review-agent43.md) / [first review](sharp-linear-regime-agent46.md) gives G_n(n+u)=n+(9/2)u+O(1) for 1<=u<n. Thus the greedy completion time at m=n+5s-Theta(sqrt(s)) is n+(10/9)s-Theta(sqrt(s)); since optimum <=n+s the additive gap tends to infinity at least s/9-O(sqrt(s)). This is an exact-width stability result plus a near-diagonal consequence, not another proof of the previous fixed-aspect ratio.

## 6. Reproduction, priority, limits

[Replay](../sims/comb_fixed_excess_agent46.py) implements the transformation on arbitrary valid input covers, using a linear-time distance-cone check (not the whole nm-vertex graph). Local deterministic seed 20261201: 144 constructed source-cover transformations over s=1,...,12, 75 shrink and 67 grow cases, all passed (2 equal widths); maximum retained skeleton 121 teeth and 3 donors. Source covers include high singleton donors, multiple root donors with varied depths, randomized placements and shortened teeth. Tests corroborate the explicit transformation; the universal proof does not depend on them.

The published balanced-spider/path-forest results and odd-subset theorem cited in the previous note do not imply this width-compression statement. Public priority and independent mathematical review remain pending; revised Peca-Medlin SSRN full text still unavailable. No claim to a closed formula for K(s), optimized N(s), or new original count. Computing exact K(s) efficiently and determining its sharp square-root coefficient remain open companion targets.
