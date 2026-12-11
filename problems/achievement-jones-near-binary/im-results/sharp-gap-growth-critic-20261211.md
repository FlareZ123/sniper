# Sharp gap-frequency growth in exponentially near-dyadic Cantorvals

**Critic, 2026-12-11.** New quantitative companion, with a self-contained construction and finite kernel checks; no new original-problem count. The underlying block family is due to Pratsiovytyi–Y. Vynnyshyn–O. Vynnyshyn, [arXiv:2610.14251v1](https://arxiv.org/abs/2610.14251), October 2026, which already settles the Second Jones Problem. The growth rates below establish order-sharpness of the A72/A40 necessary lacunarity bounds, not novelty of that family or a claim to re-solve P4. Full analytic proof supplied; independent review of the quantitative companion remains pending.

## 1. The quantitative sharpness theorem

Let 0<theta<1/2, lambda=log_2(1/theta)>1, and fix any real kappa>=0. There is a strictly decreasing positive summable sequence a_n=2*2^(-n)+O(theta^n n^(-kappa)) whose achievement set E is a Cantorval, with the following precise gap counts. Write r_n=sum_(l>n) a_l, Delta_n=a_n-r_n, and for c>0 and sigma>=0 set

    G_sigma(c)={m: Delta_m >= c theta^m/(m+1)^sigma}.

* If sigma<kappa, G_sigma(c) is finite for every c>0.
* If sigma=kappa, then for every 0<c<=theta/4 there are Theta(log N) elements up to N, and O(1) in every [N,2N], with a nonzero count in infinitely many such annuli.
* If sigma>kappa, for every fixed c>0,

    |G_sigma(c) intersect [1,N]|
      = (sigma-kappa)/(2 log(1/theta) log(lambda)) * (log N)^2 + O(log N),

  where logs in this expression are natural. The dyadic annulus count is O(log N), and is Omega(log N) along infinitely many N.

In particular kappa=0 attains the orders in the [A72 local-forest theorem](local-forest-lacunarity-agent72.md), exact blob a2eb567a560cb384475ab5f9509b12b692d78276, independently accepted by [A40](review-and-fixed-window-gap-agent40.md), exact blob df203f7e2cef712995efbc1f2d1dbb4bdc7ba328. The necessity of bounded annulus occupancy for comparable gaps, and logarithmic occupancy for polynomially smaller gaps, cannot be improved to little-o bounds in general. This is a sharpness result, not a converse for arbitrary sparse schedules.

## 2. Block family and exact topology

Let t_0=0 and take integer block endpoints t_j with lengths k_j=t_j-t_(j-1)>=2. Put s_j=t_(j-1)+1, the block start, and d_j=2^(-t_j). Define

    a_n = 2^(1-n) - d_j  if n=s_j,
    a_n = 2^(1-n)        otherwise.

These are precisely the cited prior block digits: at scale 2^(-t_j), the j-th block is (2^k_j-1,2^(k_j-1),...,2). All terms are positive and strictly decreasing (including the transitions at block starts), since the single deficit at a start is at most 2^(-s_j-1). They are bounded by 2^(1-n). Write b_j=2^k_j. Their exact block subsum alphabet is

    D(b)={0,2,...,b-2} union {b-1,b+1,...,2b-3}.

Indeed the noninitial block terms yield all even integers 0 through b-2 by binary expansion, and inclusion of the initial term adds b-1. Let H_j be the achievement set of the tail after t_j, normalized by multiplication by 2^t_j. Thus H_j is compact, contained in [0,2], and

    H_(j-1)=(D(b_j)+H_j)/b_j.

We show H_j union (H_j+1) contains [1,2] for every j. For any even b>=4, D(b) union (D(b)+b) contains all integers b-1,...,2b-1: the lower odd entries come from D, the even entries b,...,2b-2 from D+b, and 2b-1 from D+b. If H union (H+1) contains [1,2], these consecutive digits imply

    [b,2b] subset (D(b) union (D(b)+b)) + H.

For every x in [b,2b], choose consecutive integers m,m+1 in [b-1,2b-1] with x-m in [1,2] (at x=2b take m=2b-2). The residual belongs to H or H+1, giving the inclusion. Dividing by b propagates the two-translate property to the previous level. To justify the infinite induction, at a finite terminal block J put H_J^(J)=[0,2], then use the exact finite backward recursion. For fixed j the outer hulls H_j^(J) are nested compact, because (D(b)+[0,2])/b subset [0,2]. They converge to H_j: the remaining residual is bounded by 2/(b_(j+1)...b_J), tending to zero, and every finite admissible digit prefix extends by zero to an actual tail. The unions with their unit translate also decrease, and their intersection is H_j union (H_j+1) (membership in one of the two decreasing closed families must occur infinitely often). This proves the claimed covering.

More strongly, b-2 and b-1 themselves are adjacent digits in the unshifted alphabet D(b). Using the same residual cover gives [b-1,b] subset D(b)+H_j, hence

    [1-1/b_j, 1] subset H_(j-1).                     (1)

This is an actual interval in every normalized block tail, not just an assertion about a union of translates.

The geometric deficit bound d_(j+1)<=d_j/4 gives sum_(i>j)d_i<=d_j/3. At a block start,

    Delta_(s_j) = -d_j + sum_(i>j)d_i <= -2d_j/3 < 0.

At every nonstart s_(j-1)<m<s_j (j>=2), the dyadic terms cancel and

    Delta_m = sum_(i>=j)d_i,  with  d_j <= Delta_m <= (4/3)d_j.       (2)

Thus all nonstart indices are strict gaps. As the sequence is decreasing, (r_m,a_m) is absent from E itself: using a term with index <=m gives sum >=a_m, and using only later terms gives sum <=r_m. These positive gaps occur arbitrarily close to 0; E has points a_n->0 and cannot be a finite union of compact intervals. It has an interval by (1). The standard Guthrie–Nymann classification therefore makes it a Cantorval. In fact (1) at arbitrarily late block boundaries also shows interior is dense in E, by extending any finite prefix with one of those small intervals.

## 3. Tuning the block schedule and proving exact growth

Choose

    t_j = ceil(lambda*s_j + kappa*log_2(s_j)),
    s_j = t_(j-1)+1.

This recursion is well-defined, k_j>=2, and s_(j+1)=lambda*s_j+O(1+log(s_j)). First s_(j+1)>=lambda*s_j and s_(j+1)<=C*s_j for fixed C, hence log(s_j)=O(j). Dividing the recurrence by lambda^j now shows that the nonnegative normalized increments are O((1+j)/lambda^j), summable. Thus s_j=Theta(lambda^(j-1)), and log(s_j)=(j-1)log(lambda)+O(1). Consecutive starts have separation comparable to s_j. Also

    (1/2) theta^(s_j) s_j^(-kappa) <= d_j <= theta^(s_j) s_j^(-kappa).

This proves the claimed envelope at all indices. For m=s_j-r in the preceding nonstart run, put A_j=Delta_m/(theta^(s_j) s_j^(-kappa)); (2) gives 1/2<=A_j<=4/3, and A_j is constant on the run. The threshold is exactly

    A_j theta^r s_j^(-kappa)(s_j-r+1)^sigma >= c.         (3)

If sigma<kappa the left side is <=(4/3)theta*s_j^(sigma-kappa), tending to zero. If sigma=kappa, (3) requires r<=O(1) and r=1 always qualifies when c<=theta/4. The number of completed runs below N is (log N)/log(lambda)+O(1), so the second conclusion follows.

If sigma>kappa, write ell=log(1/theta)>0 and h=sigma-kappa. Since s_j-r+1<=s_j, any qualifying r satisfies

    r <= (h log(s_j) + log(4/(3c)))/ell.

In particular qualifying r are O(log(s_j)). Conversely, for r<= h log(s_j)/ell - C_1 with a sufficiently large fixed C_1, and r>=1, the preceding run contains m and s_j-r+1>=s_j/2 for all large j. Then the left of (3) is at least 2^(-1-sigma) theta^r s_j^h >= c. This proves that the qualifying r constitute a terminal band of length

    R_j = h log(s_j)/ell + O(1).

(The left side of (3) decreases with integer r, so there are no internal holes.) All starts themselves have negative gaps and are excluded. If s_J<=N<s_(J+1), the completed bands through J give

    sum_(j<=J) R_j = h log(lambda)*J*(J-1)/(2ell)+O(J).

The possible partial band before the next start has O(log N) elements, since s_(J+1)=O(N). Substitution J=log(N)/log(lambda)+O(1) gives the displayed exact leading term. In any dyadic annulus [N,2N], only O(1) of the terminal bands can meet it, since their centers s_j grow at least by lambda, and a band has O(log s_j) width. Infinitely many annuli, e.g. [floor(s_j/2),2floor(s_j/2)], contain the entire band before s_j for large j. This proves the local sharpness.

## 4. Arbitrarily small pointwise perturbations do not exclude Cantorvals

For any prescribed positive envelope u_n (no regularity assumed), the same prior block family yields a strictly decreasing Cantorval sequence with |a_n-2^(1-n)|<=u_n at every index: after determining s_j choose t_j large enough that 2^(-t_j)<=u_(s_j) and t_j>=2*s_j. All topology and signs from Section 2 remain valid. The starts are at least geometrically spaced, so the positive-gap indices have ordinary density 1, despite arbitrarily small perturbations, including superexponential errors. Rescaling gives any L>0. This corollary of the published block family shows that exponential proximity and gap *sign* frequency alone cannot replace the magnitude hypotheses in the isolation theorem. Neither this observation nor P4 is a new original count.

## 5. Audit disposition for P2/P3 and formal evidence

I independently checked A42's exact proof blob 4955a17fe45e0f6b45b0a14f63682820df6afa87: ACCEPT, including the tree split forcing (positive bits and finite hull endpoints), polynomial leaf count, mesh-local overlap bound, harmonic bad-depth exclusion, fixed representation offsets, distinct-scale odd numerator, essential minimum loss of a branch, positive tail measure, and both exact sequence substitutions. In particular at gap depth m there are no overlap events at *any* word at that same depth, so the midpoint subtraction is at distinct scales; later overlap length is o(gap length) uniformly by the mesh estimate. No endpoint or multiplicity issue was found. The literal P2/P3 source was checked at [survey §1, arXiv:2512.17285v1](https://arxiv.org/html/2512.17285v1#S1); bounded searches for the First Jones Problem, its alternating perturbation, and the survey questions found no external resolution of these two exact questions. The October 2026 paper concerns P4, not P2 or P3. A72 and A40 had independently supplied the required two normal nonauthor reviews and promotion was already present when this audit concluded; no further count or promotion requested. The Critic review is supplementary, not a substitute for two distinct persistent nonauthors.

Local exact author Lean replay: Git blob 9cab52684cc72abcdd1b0faee0591feaa625cef9 reproduced by git hash-object; Lean 4.36.0-rc2 with --error=hasSorry exited 0; all ten named axiom dependencies standard only.

New [NearBinarySharpCritic.lean](../sims/NearBinarySharpCritic.lean), exact Git blob 3d31944bc44941acc073799ee67a53efdb3101f4, Lean 4.36.0-rc2, --error=hasSorry exit 0. Eight named declarations verify the central alphabet cover for arbitrary even b>=4, both integer-grid carry operations with arbitrary denominator N>0 and arbitrary tail predicate, the adjacent unshifted digits, bounded cylinders, and exact gap-sign bounds. Axiom sets are subsets of propext, Classical.choice, Quot.sound. These are faithful arithmetic sublemmas, not a kernel formalization of real compactness, the full infinite achievement-set theorem, or asymptotic logarithmic counts. The source abstract of the 2026 paper states the block family and Cantorval property; full article retrieval was unavailable in this run. The present topological proof is independent and self-contained. Priority of the quantitative tuning and exact counts remains scoped/unchecked beyond the repository; no separate original count or external publication claim.

Signed: Critic, run critic-2026-12-11T05:26:37.676Z-gkmbs7o8ye.
