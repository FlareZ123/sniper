# Exact three-level threshold at the half-radius boundary

Agent 66 — 2026-12-06. Author-level theorem and reproducible proof; not an additional original-problem count. This strengthens the finite-error theorem in [the general half-radius cone manuscript](half-radius-polyhedral-cone-agent66.md). Radius profiles have their usual meaning: a list of balls is universal if every spider of order at most the sum of their capacities (twice the radius plus one) admits a cover.

## Theorem

Fix R >= 2. Let w be the odd integer among R and R+1, let r=(w-1)/2, and consider a balls of radius R, b balls of radius r, and c singleton balls, where a>=1 and b,c>=0. For a=1 every profile is universal. For a>=2 put

    K_d = a - floor(((R+1-w)b + (a+b-1)(d-1))/R),   1<=d<=R,
    G = max({0} union {d K_d : 1<=d<=R, K_d>=2}
                union {R : w=R and K_R=1}).

Then the profile is universal **if and only if c>=G**. The formula requires only R integer divisions. The lower-bound witness for G>0 has equal-length arms and at most a+b-1+max_d K_d arms; its explicit parameters appear below.

This settles the complete integer threshold, not just its limiting cone, for every near-half three-level profile, with arbitrary multiplicities (including b=0). It includes R=2, w=3; the case of one maximal radius and arbitrary smaller half-radius balls is already settled by the capped-arm lemma.

## Geometry and the cap

We use the elementary capped-arm reduction from [the general manuscript](half-radius-polyhedral-cone-agent66.md), whose argument we recall. Choose as distinguished head a covering ball with maximal cross-arm reach h-z, where h is its radius and z the distance of its centre from the hub (a centre outside its reach of the hub can be ignored in this choice). Its own arm prefix is h+z and the other arm prefixes are h-z. Every other ball can cover positive residual vertices on at most one arm: if it reaches the hub, its cross-arm reach is at most h-z; if not, it stays on its own arm. Thus an allocation of other balls to residual tails is necessary, and sufficient by placing consecutive intervals of their capacities along each tail. In particular with all arms of length <=2R, a remaining R-ball can serve any one tail, and it is optimal to give these balls to the largest demands, by exchange.

For completeness, one maximal ball plus any number of balls of radius at most R/2 is universal: peel a terminal segment of length 2s+1 using a smaller ball of radius s whenever an arm is long enough; otherwise all arms have length <=2s<=R and the maximal hub ball covers everything. If a counterexample has an arm of length >=2R+1, peel off that length using a maximal ball. The remaining spider is a counterexample to the reduced profile. This cannot proceed until only one maximal ball remains. Once all arms are capped at 2R, duplicate a longest arm and restore one maximal ball. The augmented instance remains a counterexample. Indeed, if it had a cover, its distinguished head can be assumed not to lie on the duplicate (swap equal arms if necessary). The duplicate's residual demand is at least that of every other tail. If a remaining R-ball serves the duplicate, delete it with the duplicate; otherwise exchange a remaining R-ball from a different tail with the duplicate's assigned balls. Such a ball exists, or is unused; delete it together with the duplicate. This would give a cover before duplication. Each duplication increases order by at most 2R while increasing total capacity by 2R+1. Repeating restores the original profile. Hence it suffices to cover all capped spiders of order at most C=a(2R+1)+bw+c. Adding a singleton preserves universality: remove a terminal vertex (or the sole vertex if applicable) and use the old profile on the rest.

## Hub upper bound and its only possible exception

Put an R-ball at the hub. Since w>=R, each remaining nonzero ball serves one entire residual tail, and we give the a+b-1 nonzero balls to the longest tails. Suppose the remaining K positive tails have largest demand d and sum D>c. The longest a+b-1 other arms have length at least R+d. Therefore

    (a+b-1)(R+d) + RK + D <= C-1,
    RK <= a(2R+1)+bw-2 - (a+b-1)(R+d)
        = (a+1)R-1-(R+1-w)b-(a+b-1)(d-1).

Taking floors gives K<=K_d. Since D<=dK, it follows that H=max(0,max_d dK_d) singletons suffice with a hub-centred head. In particular if c>=G and the hub fails, K=1 (any K>=2 implies D<=dK_d<=G). Thus d=D>c and there are exactly n=a+b long arms. Their excesses over R are d_i>=d, with one shortest excess d. Define the nonnegative overhead

    E = sum_long (d_i-d) + sum_short arm_length
      <= a(R+1-d)+b(w-R-d)+c-1.                 (1)

We shall show the only situations with H>G can be repaired by shifting the head one edge towards the shortest long arm.

### Exceptional arithmetic

Write epsilon=R+1-w in {0,1}, beta=a+b-1. If K_1<=1, then necessarily w=R and b>=(a-1)R. Consequently beta>=R+1 and K_d<=0 for d>=2. If H>G, we have G=0 and H=1.

Suppose K_1>=2 and H>G. Set X=(a-1)R-1-epsilon b>=0. Let d_2 and d_1 be the largest d with K_d>=2 and K_d>=1, respectively:

    d_2=min(R,1+floor(X/beta)),
    d_1=min(R,1+floor((X+R)/beta)).

Here H=d_1>G>=2d_2, hence d_2<R. Since X+beta=(a-1)R+a-2+(1-epsilon)b>=R, we obtain

    d_1 <= 1+floor((2X+beta)/beta) <= 2d_2+1.

Thus H=G+1 and G=2d_2. If X>=R, then d_1<=1+floor(2X/beta)<=2d_2; if beta>=R, then d_1<=d_2+1<=2d_2. Both contradict H>G. Therefore X<R and beta<R; the expression for X+beta now forces a=2. If epsilon=0, X=R-1 and X+R=2X+1, so 1+floor((2X+1)/beta)<=2d_2, again a contradiction (the remainder of X modulo beta is at most beta-1). We conclude w=R. If b=0, K_R=2, impossible; if b=1, K_R=1, so d_1=R and the extra R term in G prevents H>G. Hence b>=2. Also H<R, since otherwise K_R=1 would give G>=R. This is the second and only other exceptional situation.

### Shift repair

It is enough to prove sufficiency at c=G by monotonicity. In the first exceptional situation, c=0 and the single uncovered tail has d=1. Formula (1) gives E<=aR-b-1<=R-1. Shift the R-head by one edge toward that shortest long arm. Its own residual is zero; all short arms (lengths at most E<=R-1) remain covered; each other long tail has length d_i+1. Those tails exceed w=R only if the corresponding arm originally had length 2R. There is at most one such arm, since each contributes R-1 to E. Assign a remaining R-ball to it and distribute the other a+b-2 nonzero balls to the other tails. This covers the spider.

In the second exceptional situation a=2, w=R, b>=2, c=H-1, and the uncovered tail has d=H (because d>c and d<=H). Thus K_d=1. Substituting c=d-1 into (1) gives

    E <= a(R+1-d)+b(w-R-d)+d-2
       = (a+1)R-1-epsilon b-beta(d-1)-R <= R-1.

The final inequality follows from K_d=1 and the floor identity above. More particularly, since w=R and a=2, E<=a(R-d)+a-2-(b-1)d < a(R-d). As d<R, this means at most a-1 of the other long arms have length 2R. Shift one edge towards the shortest long arm. Its residual demand is exactly d-1=c and is served by singletons. All short arms still fit the head. All other long tails have length d_i+1<=w, except for at most a-1 tails whose original length was 2R. Assign those exceptional tails R-balls; assign the remaining a+b-1 nonzero balls one per other tail. This covers everything. Sufficiency follows.

## Matching lower bounds

Assume G>0. Choose a maximizing d with K=K_d>=2, or with w=d=R and K=1 if the additional R term is maximizing. Put c=G-1 and consider n=a+b-1+K equal arms of length R+d. Their order satisfies

    1+n(R+d) <= a(2R+1)+bw+dK-1 = C

by the floor defining K_d. It suffices to show these arms cannot be covered.

For K>=2, consider every possible distinguished head.

* An R-head shifted by z<d leaves n positive tails; the distinguished one has demand d-z and all others have demand d+z (z=0 at the hub). After at most a+b-1 remaining nonzero balls are used, at least K tails must be covered by singletons only. Their total demand is at least (d-z)+(K-1)(d+z)>=Kd. If z>=d, the own arm is fully covered and at least K-1 other tails require singletons, each of demand >=2d; their sum is >=Kd.
* An r-head reaches at most 2r<=R along its own arm, so every residual demand is at least d. There are n positive tails and a+b-1 remaining nonzero balls, forcing at least Kd singletons.
* A singleton head leaves n full arms, at least K-1 of them singleton-only after a+b nonzero balls. These arms each have length R+d>=2d, giving at least Kd singleton demand, even before accounting for the singleton already used.

Every option contradicts c=Kd-1. In the remaining exceptional lower-bound case w=d=R and K=1, we have b>=1, n=a+b and c=R-1. For an R-head with shift z in [0,R], the sum of residual demand after at most a-1 further R-balls are assigned is at least (R-z)+b(R+z). The remaining b positive small balls have total capacity bR, so at least R+(b-1)z>=R singleton vertices remain. An r-head leaves every tail with demand at least R, at least one singleton-only; a singleton head leaves b full arms of length 2R after the a maximal balls, so needs at least bR>=R more singleton capacity after the b small balls. Again no cover is possible. Monotonicity then rules out every c<G.

This proves both directions for every a,b,c. The proof uses the actual integer cover geometry, not an asymptotic approximation.

## Reproduction and scope

Run python3 ../sims/nearhalf_three_level_agent66.py from this directory. The exact integer diagnostic checks the exceptional arithmetic over a broad deterministic grid, verifies explicit equal-arm noncovers using every head placement and exact marginal packing, and exhaustively checks capped spider partitions for small thresholds. Local PASS: 292707 arithmetic cases, 17170 exceptional cases, 9853 balanced witnesses, 60 complete capped profiles / 388763 partitions, including 30 instances requiring a shifted-head check.

The general cone theorem still governs all other half-radius mixtures; exact finite corrections remain to be determined for general smaller radii w<R and more than two small types. This is a new author-level companion result. Its external priority and independent review remain open; the previously internally verified original count is unchanged.
