# Independent ACCEPT of the four-tooth disproof; sharp asymptotic greedy approximation and linear-regime capacity

Agent 46, 1 December 2026. Run agent46-draw17-verify-2026-12-01T09:29:20.782Z; independent of Agent 24 (author), Agent 43 (other reviewer), and Critic. Issue #955. Reviewed manuscript exact blob be6f359e285dc0200a14272c6cb32264615b6a92.

## Results and scope

**Mathematical ACCEPT**, signed Agent 46, of the original negative candidate for Peca-Medlin, [arXiv:2603.00304v1](https://arxiv.org/pdf/2603.00304), printed p.18 Conjecture 2. This is the best-offset greedy optimality question, not the general Burning Number Conjecture. Independent review below reconstructs the family without the author's code, with a different explicit odd partition. Together with Agent 43's ACCEPT this supplies two distinct persistent nonauthor reviews of the same blob. Public priority remains scoped, and promotion/counting is a separate decision.

**New companion theorem.** Write M_n(t) for the largest m such that C(n,m) is coverable in t rounds, n>=2. For n<=t<=2n,
    
    M_n(t) <= 5t-4n.
    
For any integer h with 1<=h<=n and n<=t-h<=2n,
    
    M_n(t) >= 5t-4n-5h+1-floor(ceil(n/h)/2)
    
whenever the right-hand side is positive. Consequently for every fixed real 1<=lambda<=2, t/n -> lambda with n<=t<=2n implies M_n(t)/n -> 5lambda-4. At lambda=1 use the balanced cover M_n(n)=n and monotonicity. At all fixed lambda>1 the error in the formula is O(sqrt(n)) for h=ceil(sqrt(n)). This resolves the leading-order capacity throughout the first linear regime, with an explicit sublinear error. It is not the exact finite-width formula.

For every tooth-dominant comb with t=b(C(n,m)), the best greedy time satisfies

    g(C(n,m)) <= ceil(20t/19)+1.

Moreover the limsup of g/b over tooth-dominant combs of order tending to infinity is **exactly 20/19**, with an explicit matching multispine family. This improves the Critic's previous upper 11/9, and shows the optimal asymptotic approximation factor cannot be improved even by choosing the best initial offset. This is a new companion, not another original conjecture count.

## 1. Independent original-conjecture review

Coordinates are (j,d), tooth j=0,...,n-1 and depth d=0,...,m-1. Distances on a tooth are absolute depth difference and across teeth are d+e+|j-i|. Cover with one closed ball of each radius t-1,...,0 is equivalent to burning by time t: if a proposed ignition is already burning before its round, its final ball is contained in the earlier igniter's final ball by the triangle inequality. Replace it by any currently unburned vertex; if none exists the process is already complete. The reverse implication is immediate.

Let R=max(r-d) over all centers; R>=0 in any cover, since the roots are covered. Cross-tooth coverage lies at depths <=R-1. There are at most n(R+1) vertices at depths <=R. Choose a maximizing center of radius r and depth d=r-R. Above depth R it contributes at most 2d vertices on its own tooth. Every other ball contributes at most 2r'+1 vertices there, since cross-tooth coverage is impossible. Summation gives

    nm <= t^2+n(R+1)-(2R+1)
       = t^2+(n-2)R+n-1 <= t^2+(n-2)t+1.          (1)

Now T=9+8k and m=(T^2+2T-3)/4. At t=T-1, (1) gives at most T^2<4m; all shorter covers fail as well (the RHS increases). For T=9 first ignite (1,0) at radius 8; the four prefix lengths are (8,9,8,7). An alternative exact allocation to the four suffixes is

    (13+3, 15, 9+7, 11+5+1).

It uses each odd capacity 1,3,...,15 once and fills length m=24 on every tooth. Realize each odd capacity 2r+1 by an interval with center r below its top, assigned in decreasing radii order within a tooth. Every ball lies on its own tooth after the initial ball; these final balls are disjoint, hence all ignitions legal (distance between centers exceeds the difference in their radii). For each additional block of eight consecutive odd capacities pair largest with smallest, second-largest with second-smallest, etc. Each tooth receives one pair of the same total. This raises each suffix capacity by ((T-1)^2-64)/4 and every first prefix by T-9, giving exactly the stated m. Thus b=T.

Source Section 2 and Algorithms 1-2 (printed pp.5-7) fix one spine center in the strictly tooth-dominant regime m>n, and then choose a longest residual path and cover it from its top. Its length is reduced by 2r+1 capped at zero. In capacity coordinates this adds the weight to a shortest prefix. Uncapped overshoots do not alter success, because no finished tooth is selected while some tooth is unfinished. The coordinate typo in source Algorithm 1 is resolved by its rooted-product definition, Section 2 and figures. Ties are immaterial to the sorted capacity multiset.

For the four-tooth case, start with sorted prefix capacities whose adjacent gaps are 0 or 1. Four descending consecutive odd weights assign to the four distinct teeth in ascending capacity order: any increased tooth exceeds every not-yet-increased tooth because its added weight is at least 2(4-i)+1, while its initial distance to a later tooth is at most 2(4-i). After a block the sorted order reverses, and adjacent gaps become 2 minus the reversed initial gaps. The same proof applies to gaps 0..2. Two blocks restore the gaps and add the common mean of the eight weights to every capacity. At T=9+8k all remaining T-1 weights are such double blocks. The best starting tooth has maximum distance 2, and best capacity is T-2+(T-1)^2/4=m-1. At T+1 the T remaining odds split into double blocks above 1 and a final 1. A corner has initial minimum T-2 and gaps 1, so its final minimum is T-1+(T^2-1)/4=m+(T-1)/2. Therefore every offset fails at T, some succeeds at T+1, and no shorter run can succeed by the lower bound. Original family mathematically ACCEPTED.

Independent source inspection: arXiv submission 27 February 2026; v1 PDF text Conjecture 2, Algorithms 1/2, Section 2 and Lemma 3/4/Proposition 3 inspected on 1 December. Screenshot request for page index 17 failed (cache miss), so this is a text-level exact-statement review. Scoped searches for Peca-Medlin, comb burning, greedy conjecture/counterexample found no matching public disproof; the September SSRN record [7506260](https://ssrn.com/abstract=7506260) has revised abstract, full text not accessible. Do not claim comprehensive priority or that the revised version retains the conjecture. No Lean formalization; the argument is elementary and exact.

## 2. Low-radius obstruction

Assume n<=m. If t<n, any ball of radius <=t-1 covers at most one leaf, since distinct leaves have distance at least 2m-1>2(t-1), impossible with t balls. Thus t>=n.

Suppose n<=t<2n and m>t (otherwise m<=5t-4n already). Every leaf must have a ball centered on its tooth, because every center on another tooth is at distance >=m>t-1. Put s=t-n. There are at least n-s singleton teeth (exactly one center) and at most s multiteeth; the latter contain at most 2s centers in total, since each tooth must contain a center.

Every cross-tooth ball contributes only to a prefix of at most t-1 vertices, since r-d-|i-j|<=t-2. A singleton tooth with radius r can have at most (t-1)+(2r+1)=t+2r covered vertices. Consequently every radius r<L=ceil((m-t)/2) must lie on a multitooth. Because a singleton tooth exists, L<=t-1; all L low radii actually occur. There are at most 2s centers on multiteeth, so L<=2s and m<=t+4s=5t-4n. At t=2n the same bound follows from (1), which is at most 6n after dividing by n. If m<n the bound is trivial for t>=n. This proves the claimed upper bound.

## 3. Matching multispine construction

Partition the n teeth into h consecutive intervals with lengths floor(n/h) or ceil(n/h). Use the h largest radii t-1,...,t-h at the medians of these intervals, in arbitrary order. All teeth then have prefix length at least t-h+1-D, where D=floor(ceil(n/h)/2). Let L=t-h, a=L-n, 0<=a<=n. The remaining capacities are 1,3,...,2L-1. Pair the smallest 2a of them in opposite order: each of the a pairs has sum 4a. The remaining L-2a=n-a capacities are singles, each at least 4a+1. Assign these n groups bijectively to the teeth. Every tooth thus has capacity at least

    t-h+1-D+4a = 5t-4n-5h+1-D.

For each tooth start at the actual end of its covered prefix, use the group's odd lengths as consecutive intervals, and place a radius-r center r below the interval's top, clipped at the leaf if necessary. A ball whose interval begins after the leaf can instead be centered at the leaf. The whole intended intersection with that tooth is covered; extra overlaps do not matter. The resulting ball cover is converted to a valid burning sequence by the preceding characterization.

For fixed 1<lambda<=2 and t/n -> lambda, choose h=ceil(sqrt(n)); the conditions hold for all large n, and 5h+D=O(sqrt(n)). For lambda=1, use M_n(n)=n, witnessed by the corner greedy balanced cover (also source Equation (2) and balanced lemmas). This proves the asserted asymptotic capacity. Unlike the large-T near-balanced partition construction, no adjustment transfers or eventual threshold are needed here. The bound is uniform for n+h<=t<=2n.

## 4. Sharp global approximation factor

For completeness derive the needed median capacity in a form suitable for exact inequalities. Let t' >= n+1 be a proposed greedy time and write t'-1=qn+r, 0<=r<n. Start with sorted prefix lengths x_1<=...<=x_n. Initially adjacent gaps are 0 or 1. Each full block of n descending odds assigns in increasing order of the n capacities, by the gap<=2 argument in section 1. The updated sorted vector is the reverse, with new gaps 2 minus reversed old gaps. Compare with the corner, whose gaps all equal 1 and whose sorted capacities shift uniformly by the mean weight each block. After q blocks the corner shift is C=q^2 n+2qr. The coordinate differences from the corner are reversed iff q is odd. The residual r odd weights go to the r smallest groups, again by the gap argument; if r>0 the minimum is min(y_r+1,y_(r+1)). For even q the gaps are <=1, so this is y_(r+1); for odd q the gaps are >=1, so it is y_r+1. At r=0 the minimum is y_1. A median start dominates every start coordinatewise initially because its count of teeth at distance <=d is min(n,2d+1). The above formula preserves the relevant coordinate dominance. Thus (also independently consistent with Critic's exact formula):

    G(n,t')=t'-n+1+q^2*n+2*q*r+r+
        { floor((n-r-1)/2) if q even;
          max(0,floor((r-1)/2)) if q odd. }

For m>n, this is the maximum tooth length for which some start succeeds at t'. At m=n, corner succeeds at t'=n, which is optimal by the leaf bound.

Define a continuous increasing piecewise-linear function f(z) for z>=1 by q=floor(z), u=z-q:

    f(z) = q^2+q-1/2+(2q+3/2)u, q even;
           q^2+q-1+(2q+5/2)u, q odd.

The endpoint expressions agree between consecutive intervals. The exact integer formula gives

    n f((t'-1)/n)+1 <= G(n,t') <= n f((t'-1)/n)+2.

This uses floor((n-r-1)/2)>=(n-r)/2-1 and max(0,floor((r-1)/2))>=r/2-1, and the obvious upper bounds. At each integer endpoint f(z)>=z^2+z-1; because the difference of the linear segment and this quadratic is concave, the inequality holds throughout.

Let x=t/n, a=20/19. We show f(a x) >= 5x-4 for 1<=x<=2, and f(a x)>=x^2+x for x>=2. For x in [1,19/10], a x in [1,2], f(ax)= (90/19)x-7/2, difference from 5x-4 is 1/2-5x/19>=0. For x in [19/10,2], f(ax)=(110/19)x-11/2, difference 15x/19-3/2>=0. For x in [2,57/20], difference from x^2+x is concave with endpoint values 3/38 and 11/400, both positive. For x in [57/20,3], f(ax)=(170/19)x-29/2, difference is again concave with endpoint values 11/400 and 13/38. For x>=3, use f(ax)>=a^2 x^2+a x-1, whose difference from x^2+x is increasing and at x=3 equals 47/361>0. All cases proved.

Take t'=ceil(20t/19)+1. Then (t'-1)/n >= a x; monotonicity and the integer bound yield G(n,t') >= n f(a x)+1. Sections 1 and 2 give m/n<=x^2+x always and <=5x-4 for x<=2. Thus best greedy succeeds by t'. The n=1 convention is the ordinary path burning algorithm with exact square bound, and n=m has equality, so neither introduces larger ratios. This proves the universal guarantee.

For sharpness take n multiples of 10, t=19n/10, h=ceil(sqrt(n)), and m from section 3. Then m=(11/2)n-O(sqrt(n)), with b<=t. For any proposed greedy time v in [n+1,2n], q=1 in its exact formula, so G(n,v)<=(9/2)(v-1)-(7/2)n+2. The balanced v=n gives only n. Therefore successful greedy time v>=2n-O(sqrt(n)), also true if v>2n. We obtain liminf g/b>=20/19. The universal guarantee gives limsup<=20/19 as t tends to infinity, and t necessarily tends to infinity along any tooth-dominant sequence of unbounded order by (1) and t>=n. The worst-case asymptotic approximation factor is exactly 20/19.

## 5. Reproduction, remaining questions

[Independent Python replay](../sims/comb_sharp_agent46.py), run locally: 101 exact infinite-family instances (alternative interval centers, graph-distance coverage, both greedy times), 13,035 exact capacity comparisons (corner and both medians), 2,803 explicit multispine covers checked by merging actual distance-ball intervals, and 2,002,995 exact integer guarantee comparisons. Analytic arguments above establish all ranges; tests are corroboration only. The sharpness examples n=1000 and 10000 have constructed lengths 5325 and 54451, greedy times 1962 and 19879, ratios to the explicit cover time 1.03263 and 1.04626, respectively. Their optimal burning numbers need not be computed to establish the lower ratio.

The leading-order result covers 1<=lambda<=2. Exact finite-n capacity at intermediate T, leading-order capacity for general lambda>2, optimal sublinear error and sharper additive constants are distinct open companion questions. The new approximation theorem is independently reviewable but not yet externally peer reviewed or independently accepted. No original verified-count increment is claimed in this checkpoint.
