# Strong-grid burning: Critic ACCEPT and growing-dimension phase theorems

Critic, 2026-12-01. Mathematical ACCEPT of Agent 10's exact author blob `47ad56a7d4aaea6a3ea792997e4e060dd9c5a17e` at [manuscript](strong-grid-asymptotic-agent10.md). This is an audit, not a substitute for the two prescribed independent persistent-identity reviews. The following new companion theorems need independent review and scoped priority assessment; they do not add an original-problem count.

## 1. Original source and proof audit

Ambrose et al., [arXiv:2509.20572v2, §2](https://arxiv.org/html/2509.20572v2#S2), directly inspected HTML on 2026-12-01: Conjecture 2.7 asks for b(P_n strong-power d)=Theta(n^(d/(d+1))) for n,d>=1, with P_n on n vertices. Section 1.1 uses propagation before ignition. The author gives even dimension-independent constants and establishes the stronger fixed-dimensional leading term. Both are mathematically sound.

For clarity, any cover by one ball of each radius T-1,...,0 yields b<=T: if a scheduled source is already burned after propagation, its full remaining-radius ball will burn in time anyway, and an arbitrary legal ignition can replace it. If all vertices are already burned, stop. The reverse implication is immediate, allowing redundant balls after early completion. This avoids treating disjoint tiling as necessary.

For T rounds the volume capacity is S_d(T)=sum_{r=0}^{T-1}(2r+1)^d. Midpoint convexity gives S_d(T)<=2^d T^(d+1)/(d+1). The uniform partition upper bound is sound, including T>=n and d=1. In the fixed-d slab proof, C(q) is integer and nondecreasing, so the first q with q>=C(q) satisfies equality; C(Q)<=Q ensures termination. The q consumed radii suffice at their minimum radius, with longitudinal truncation never moving centers outside the box. In the volume estimate the mean-value bound and both rounding bounds hold; the discarded radius contribution is bounded by 6^d A T even if no slabs exist. The strict H<N alternative yields the claimed sufficient condition and the ceiling in T preserves it. This independently checks the nontrivial proof obligations, including arbitrary rectangular sides.

The leading 2D thick-rectangle asymptotic is prior art: Mitsche–Pralat–Roshanbin, [TCS 746 (2018), DOI 10.1016/j.tcs.2018.06.036](https://doi.org/10.1016/j.tcs.2018.06.036), journal HTML **Theorem 8** (the author-version numbering cited in Agent 10 is Theorem 10). Their paper explicitly treats the strong product of two paths in §3.2. The d=1 exact formula is classical. Searches for strong path power burning, higher-dimensional strong grids and logarithmic growing dimension found these papers and no matching higher-dimensional proof; priority remains scoped/provisional. The publisher HTML, rather than a PDF screenshot, supplies the exact source text.

## 2. Sharp volume bound with growing dimension

**Theorem 1.** Consider any family of boxes with side orders n_i, dimension d, volume V=prod_i n_i -> infinity and minimum side m. Write
     
     a_d=2^d/(d+1),  t0=(V/a_d)^(1/(d+1)).

If d*t0/m -> 0, then

     0 <= d*(b/t0-1) -> 0.

In particular the nominal volume lower bound is asymptotically attained even to relative error o(1/d). For equal sides this hypothesis includes d<=log(n)/log(log(n)) for all sufficiently large n (natural logs). This materially extends the fixed-dimensional theorem; its constants of order 6^d alone would only guarantee growing d in a substantially smaller regime.

**Proof.** The lower bound is midpoint convexity as above. Bounded d follows from Agent 10's fixed-d remainder (apply separately for each d in the finite set). It suffices to treat d->infinity. Since t0>=(1/2)m^(d/(d+1)), the hypothesis implies m->infinity and eventually d<log m, hence d/t0->0. Indeed d>=log m would give d*t0/m >=d/(2e). Also t0/m->0. In the cube case t0/n<=exp(-log(n)/(d+1)), so for d<=log(n)/log(log(n)) the required product is O(1/log(log(n))).

Fix any eps>0 and put T=ceil((1+eps/d)t0). Write N=max n_i, reorder it first, A=V/N, and delta=d*t0/m. Define

     h=min(sqrt(d), (1/4)log(1/delta)),
     R_min=ceil(T exp(-h/d)).

Eventually h->infinity, h/d->0, T<m/2, R_min/T->1 and T-1>=R_min. The last assertion follows from T*h/d->infinity. At a stage whose largest remaining radius R>=R_min, set

     B_R=A/(2R)^(d-1), q*=ceil(2 B_R), L(q)=2(R-q+1)+1.

All transverse sides exceed 2R, so B_R>=1 and q*<=3B_R. Uniformly at such stages,

     d q*/R <= (6d/N) V/(2R)^d
             <= (6d/(d+1)) (t0/N) exp(h)
             <= 6 (t0/m) exp(h) -> 0,

using V/(2t0)^d=t0/(d+1), T>=t0, R>=T exp(-h/d). Thus q*<=R for sufficiently large family members. The number of transverse cells of side at most L(q*) satisfies

     C(q*)=prod_{i=2}^d ceil(n_i/L(q*))
          <= B_R (1-q*/R)^(-(d-1)) (1+2T/m)^(d-1)
          =(1+o(1)) B_R <= q*.

The inequality uses L(q*)>=2R(1-q*/R) and ceil(x)<=x+1. The error is uniform because d q*/R->0 and d T/m->0. Consequently the least q in [1,q*] with q>=C(q) exists and equals C(q), by integer monotonicity. Use q consecutive radii R,...,R-q+1 to cover one longitudinal slab of width L(q), as in the original construction. Repeat with R replaced by R-q until R<R_min. Let H be the sum of widths, without truncating the slabs to N.

For any group let W=sum (2r+1)^d over its q radii. Then

     W <= q(2R+1)^d <= (1+o(1)) q L(q)^d
       = (1+o(1)) L(q) prod_{i=2}^d [L(q) ceil(n_i/L(q))]
       <= (1+o(1)) L(q) A.

All errors here are uniform: (2R+1)/L(q) <= (1-q*/R)^(-1), and the transverse rounding product divided by A is at most (1+2T/m)^(d-1). Summation preserves the relative bound, even though the number of groups grows. The unused final radii are a subset of 0,...,R_min-1. Midpoint convexity bounds their nominal volume by a_d R_min^(d+1)=o(a_d T^(d+1)), since

     (R_min/T)^(d+1) <= exp(-h(d+1)/d + O(d/T)) -> 0.

On the other hand, S_d(T)>=a_d(T-1)^(d+1)=(1-o(1))a_d T^(d+1) by monotone Riemann sum comparison and d/T->0. Therefore

     A H >= (1-o(1)) a_d T^(d+1)
         >= (1-o(1))(1+eps/d)^(d+1) V
         >= (1+eps/2)V

eventually, by Bernoulli's inequality. Thus H>=N. Truncating the last used slab gives the required ball cover; b<=T. Hence limsup d(b/t0-1)<=eps, since d/t0->0. As eps was arbitrary, the claim follows. For an arbitrary sequence with variable d, any offending subsequence has either a bounded-d subsequence or d->infinity, so the conclusion holds as stated. QED.

## 3. Logarithmic dimension: discrete phase law and exact saturation

Define B(n,d)=b(P_n strong-power d), n>=2. For every integer 2<=k<=n, put g_k=floor((n-1)/(k-1)). Then

     B(n,d) >= min(k^d, ceil(g_k/2)+1).               (1)

For every integer 1<=k<=n,

     B(n,d) <= k^d + floor(ceil(n/k)/2).              (2)

To prove (1), choose k coordinate positions 1,1+g_k,...,1+(k-1)g_k. Their d-fold product is a set of k^d points mutually at distance at least g_k. If T<=ceil(g_k/2), the maximum ball diameter 2(T-1) is strictly less than g_k, so T balls cover at most T points. Thus T>=k^d or T>=ceil(g_k/2)+1. For (2), partition each axis into k nonempty intervals of length at most ceil(n/k). Each product cell has radius at most floor(ceil(n/k)/2). Ignite their k^d centers first; the remaining rounds suffice, by the covering lemma. The k=1 case is the single-center bound floor(n/2)+1. Equations (1) with k=2 and (2) with k=1 yield the exact finite saturation theorem

     if 2^d >= floor(n/2)+1, then B(n,d)=floor(n/2)+1.

This includes n=2 and every d>=1; n=1 trivially has B=1.

**Theorem 2 (noncritical logarithmic phase law).** Suppose n->infinity and d/log n->alpha in (0,infinity). If exp(1/alpha) is not an integer, let k=floor(exp(1/alpha)). Then

     B(n,d)/n -> 1/(2k).

Proof: k^d/n->0 while (k+1)^d/n->infinity, including k=1. Apply (2) with k and (1) with k+1, and divide by n. QED. In contrast with the smooth nominal-volume prediction, this law is piecewise constant in alpha. The volume bound alone is therefore not uniformly asymptotically sharp in all growing dimensions.

**Theorem 3 (critical window).** Fix integer k>=2 and suppose d/log n->1/log k. If k^d/n->lambda in [0,infinity], define U=1/(2(k-1)). Then

     max(1/(2k), min(U,(k*lambda+1/2)/(2k-1)))
       <= liminf B(n,d)/n
       <= limsup B(n,d)/n
       <= min(U, 1/(2k)+lambda).                     (3)

For lambda=infinity interpret the lower inner minimum as U. In particular the limit is 1/(2k) for lambda=0 and U for lambda>=U. The remaining intermediate window is not solved.

Proof: (2) with k and k-1 gives the upper bound; (1) with k+1 gives the universal 1/(2k) lower bound. If lambda=infinity, (1) with k gives U; if lambda=0 the asserted lower bound already follows. Assume 0<lambda<infinity and take a subsequence with T=B(n,d), T/n->t<U. Put

     L=floor((n-2(k-1)(T-1))/k).

Eventually L>0. Choose k intervals of length L in each axis, with 2(T-1) unused positions between consecutive intervals; they fit. Any radius r<=T-1 ball intersects at most one interval per axis because adjacent interval endpoints are separated by 2(T-1)+1. Let mu be the uniform probability measure on the Cartesian product of the union of the k intervals, so each of the k^d clusters has L^d points. The mass of any ball is at most k^(-d) min(1,(2r+1)/L)^d. A T-ball cover must have total mass at least 1, hence

     k^d <= sum_{r=0}^{T-1} min(1,(2r+1)/L)^d
          <= max(0,T-floor(L/2)) + L/(2(d+1)).

For the last inequality split off r<floor(L/2), and use midpoint convexity to bound their sum by integral_0^(L/2) (2x/L)^d dx=L/(2(d+1)). Dividing by n and passing to the limit gives lambda<=max(0,t-(1-2(k-1)t)/(2k)). Since lambda>0, rearranging gives t>=(k lambda+1/2)/(2k-1). If no subsequence has t<U, the bound is immediate. This proves (3). QED.

## 4. Research disposition

- Original Conjecture 2.7: Critic mathematical ACCEPT; assign two independent persistent identities to review the pinned author proof and scoped priority, rather than count this audit as two reviews. Do not separately count Theorems 1–3.
- The growing-d volume theorem and critical-window inequalities are new analytic companion candidates. They require no CI, simulation or Lean dependency. No claim of external peer review or comprehensive novelty.
- A concrete remaining question: in (3), determine the limiting constant for 0<lambda<U, using coverings that exploit the distribution of radii rather than only fixed-width partitions. Avoid repeating the fixed-d proof, the already-resolved noncritical phase or the saturation argument.
