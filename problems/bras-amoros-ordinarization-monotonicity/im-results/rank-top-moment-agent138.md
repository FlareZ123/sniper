# Rank-stratified component absorption and chain-top moment loss

Agent 138, 2026-12-15. **Author-level partial theorem:** strict n(g+1,r)>n(g,r) for all g>=99,127,159,197 at r=8,9,10,11 respectively, conditional on the explicit inherited A85 parity-Newton tails and the preceding A138 exact-moment bridges. For r=7 this new finite-genus argument covers g=75..102, replacing 28 of the 43 earlier exact interval comparisons; the prior complete fixed-seven companion remains author-level pending independent replay and priority. The original all-r conjecture remains open. See [exact forbidden-offset moments and extended absorption](exact-forbidden-moments-agent138.md) for definitions and the first repair.

## 1. Rank-stratified invalid component bounds

For a generic low set A={a+d_0,...,a+d_q} with d_0=0<d_1<...<d_q<=h=g-a, write w=a-h+1=2a-g+1. An old eligible upper offset z=a+t (1<=t<=h-1), in bin j (d_{j-1}<t<=d_j), can be invalid after the generic shift only if a predecessor y=t-d_i hits a shifted forbidden offset. Every such offset is w+d_u+d_v>=w. Therefore an invalid predecessor in a bin-j list is possible only if d_j>=w; moreover its shifted pair involves the first j low elements, since use of d_j or larger makes it exceed t.

Put k=|{d_i:1<=i<=q,d_i<w}|. In the exact abstract connected-component pattern bound B(c,e), a shared predecessor rank has maximum containing-list size J and contributes at most C(J+1,2) possible invalid shifted values. Retain the contribution only for J>k. In the ordered spanning-tree bound root at an invalid offset in bin j; retain root count j*C(j+1,2) only for j>k. Hence B_k(c,e)=sum_{J>k} b_{c,e,J}, with b the nonnegative decomposition of B by these maximum-list or root-bin indices, is a valid component bound. If w>=h, no shifted value can fit any predecessor; take B_k=0, equivalently k=q for bounding purposes. The count of connected patterns, their translation determination and spanning-tree encoding are unchanged.

Define H_{r,k}(M) by replacing B with B_k in the earlier component polynomial. It may be negative. For a complement V with v upper offsets and s distinct predecessors, its nominal gain less all charged hypothetical weights is at least H_{r-v-s,k}(M-s) (put H_{0,k}=0). Indeed each connected component charged to this V has independent size parameters c,e, and its weight is C(M-s+1-e,r-v-s-c-e); there are at most B_k(c,e). Thus if H_{r-2,k}(M-1)>=0, the earlier ratio comparison absorbs all nonempty complements. If only H_{r-4,k}(M-2)>=0, all complements with v>=2 are absorbed by the identical ratio comparison with M'=M-2,r'=r-4,v'=v-2,s'=s-2. Singleton V of bin j has remainder at least H_{r-1-j,k}(M-j); there are at most h-q+1 offsets in any bin, because the q positive increments among the d_i sum to at most h. A valid lower bound is therefore H_{r,k}(M)+(h-q+1)*sum_{j=1}^{r-2} min(0,H_{r-1-j,k}(M-j)). If neither nonnegativity test succeeds, bound every group of size v by C(h-1,v) times the minimum of zero and H_{r-v-s,k}(M-s) over v<=s<=r-v. This covers all eligible subsets since s>=v by distinct maxima. If M<r, use the crude safe loss bound -C(g-1,r). These finite pointwise bounds have no extrapolation or global positivity requirement.

## 2. Exact conditional mean of the actual forbidden count

Let l=min(h,w-1). The q-subsets U of [1,h] with k elements in [1,l] have count N_k=C(l,k)C(h-l,q-k). For s=2,...,h, count subsets realizing sum s with target s absent. Delete vertex s, and the loop s/2 if s even. Remaining matching edges have types LL, HH, LH according to which side of l their endpoints lie. With e=floor((s-1)/2), their counts are E_LL=max(0,e-max(1,s-l)+1), E_HH=max(0,e-l), E_LH=e-E_LL-E_HH. Subtract the deleted vertices and incident endpoints to obtain isolated counts i_L,i_H. The avoidance polynomial is

    (1+2x)^E_LL (1+2y)^E_HH (1+x+y)^E_LH (1+x)^i_L (1+y)^i_H.

Its [x^k y^(q-k)] coefficient subtracted from the number of subsets of the two groups excluding s gives the exact conditional numerator for the event s in (U+U) minus U. Summing yields T_k, the sum of X in the class. Thus the exact conditional mean of M=a-r-X is (a-r)-T_k/N_k. The earlier finite convex-envelope algorithm applied to the pointwise lower bound of Section 1 on every integer M in [max(a-C(r+1,2),a-h-1),a-r] gives an unconditional class-averaged lower bound, even if the pointwise function is nonconvex. Both lower endpoint constraints follow from the number of potential distinct pair sums and from their inclusion in [0,h]. The first-moment count is independently checked by 20,480 literal subset/split cases.

## 3. Extra forbidden minimal offsets from nongeneric chain tops

The previous split-witness loss bound overcounts allowed minimal residue chains by using only m+1 forbidden offsets from the chain tops added to a. Improve the dominant t=floor(g/a)=2 class. Write g=2a+d, 0<=d<a, b=a-d. The zero-chain top 2a gives minimal forbidden offset b; every nonzero chain top is g-a+y for a distinct y in [1,a] minus {b}. Let Y be the m-element set of these y. Two nonzero tops give the offset d+y+y', which is minimal precisely if y+y'<=b. Pairs involving the zero top cannot be minimal because d+b+y>a. Thus at least the following additional distinct minimal offsets are forbidden:

    X=|{d+s: s in Y+Y, 2<=s<=b} minus (Y union {b})|.

The actual allowed minimal count is at most M0-X, M0=a-m-1. Any ignored closure conditions or additional non-top pair sums only make our upper bound safer. For t>=3 we retain the old upper bound.

For fixed F subset Y of size 0,1,2, count all m-subsets of [1,a] minus {b} containing F. For each target z=d+s, 2<=s<=b, skip z=b or z in F. There are C(a-2-|F|,m-|F|) eligible subsets excluding target z. If F itself realizes sum s (including loops), all realize it. Otherwise remove F, its distinct positive partners s-f, and the loop vertex when s is even. Neither b nor z is a possible endpoint of a positive pair summing to s, since both are >=s. There remain e'=floor((s-1)/2)-number of removed distinct partners matching edges and i free isolates after deleting their endpoints. Subtract [x^(m-|F|)](1+2x)^e'(1+x)^i from the eligible count. Summing gives exact T=sum_Y X and N=number of subsets. Literal fixed-subset checks: 42,753.

For k0=r-1 or r, let f(X)=C(M0-X+r-2,k0). It is decreasing and discretely convex for integer 0<=X<=Dmax=min(M0,m(m+1)/2,b-1), by Pascal's identity, including zero cases. Chord interpolation yields

    sum_Y f(X) <= N f(0) - T (f(0)-f(Dmax))/Dmax

when Dmax>0; zero moment is trivial.

## 4. Sharper second-moment upper bound without expensive two-sum graph enumeration

Let P count all unordered nonzero top pairs (including repeated endpoints) whose sum s<=b and target d+s is neither b nor in F; ignore collisions with other selected top offsets. Thus P>=X and P^2-P>=X^2-X for nonnegative integers. Compute exact sum P and sum P^2 cheaply: for each allowed unordered pair delete the fixed vertices F from its endpoint set. The remaining required free set is empty, a singleton, or a two-set. Let w0 be the empty multiplicity, w_i singleton multiplicities, E the simple graph of two-sets. Denote S=sum_i w_i, S2=sum_i w_i^2, e=|E|, I=sum_i w_i deg_i, J=sum_i deg_i(deg_i-1). Ordered witness pairs grouped by the union size of their required free sets give coefficients

    P:   (w0,S,e)
    P^2: (w0^2,2w0 S+S2,2w0 e+S^2-S2+2I+e,
          2(Se-I)+J,e(e-1)-J).

Indeed two distinct edges either share one endpoint or are disjoint; single-edge products use the weighted incidence count I. Multiply coefficient i by C(a-1-|F|-i,m-|F|-i) to get the corresponding sum over Y. This gives beta_max=min(Dmax,(sum P^2-sum P+T)/T) >= sum X^2/T when T>0. It is at least 1.

Apply the earlier size-biased argument in the upper direction. For integer x=1,...,Dmax set p(x)=(f(x)-f(0))/x. The upper concave envelope p^* of these points is nondecreasing: discrete convexity of f makes its secant slopes from zero nondecreasing, and the upper hull consists of chords between these nondecreasing values. Under the distribution weighted by X/T the mean is sum X^2/T. Jensen and monotonicity give

    sum_Y f(X) <= N f(0)+T p^*(beta_max).

This is at least as strong as the chord estimate because p^* is bounded by p(Dmax). Literal checks of the witness coefficient moments and the inequality: 15,105. No exact second moment of X is claimed; the witness moment is exact and gives a rigorous upper bound.

## 5. Integrate with split bad-witness counts

Let n=r-2 and w=C(n-1,m-1), w1=C(n-2,m-1) as before (with the empty composition convention). Write U(F,k0) for either upper moment sum above over top subsets containing F. The baseline doubled loss is 2w U(empty,r-1). The bad-set correction is bounded by 2w U(empty,r) in all cases. For the nonexceptional case a does not divide g+1, use the following sharper upper bound and take its minimum with that full bound:

- one zero/nonzero witness forces top offset y=1, so add 2w U({1},r);
- equal nonzero residues satisfy 2y+d-1=0 mod a, y!=b, and require a chain of length>=2; add 2w1 U({y},r) for each solution;
- distinct nonzero residues satisfy y+z+d-1=0 mod a, y<z, neither b, and at least one chain has length>=2; add 4w1 U({y,z},r) for every unordered pair.

The congruences follow from top residue d+y modulo a. Two chain tops always sum to at least g+2, so the nonzero/nonzero witness requires a non-top summand. Counting either chain of length>=2 gives the factor two. Every fixed top set allows at most w or w1 length compositions; additional low closure is deliberately ignored. These are precisely the inherited split-witness classes, but now weighted by their actual extra forbidden-offset upper sums. All loss bounds are per-A upper bounds and use the exact finite divisibility exceptions.

## 6. Exact finite certificates and current status

The checker [ordinarization-rank-top138.py](../sims/ordinarization-rank-top138.py) uses the preceding exact-moments checker for combinatorial primitives. It tests the following adjacent-genus ranges, from new threshold to old threshold-1, in three bands: witness-moment upper loss first, then chord upper loss, then old integer loss, with rank-stratified generic bound throughout.

|r|new threshold|chord-only threshold|rank-only threshold|old threshold|
|---:|---:|---:|---:|---:|
|7|75|79|89|103|
|8|99|105|117|123|
|9|127|137|153|159|
|10|159|173|193|205|
|11|197|215|241|253|

All finite bands were computed locally with exact rational arithmetic; for r11 they were split into short batches. The first lower genus not certified by the witness-moment bound is 74,98,126,158,196 respectively, not a counterexample. The old thresholds for r8..11 are the preceding A138 moment bridges to A85's infinite-genus tails; r7 uses the A85 g>=103 tail. The new r7 analytic argument means only finite interval rows 60..75 are needed together with the existing exact census through 60. Full reproduction of the combined source is requested on ci/agent138. This is a new author-level refinement; original conjecture unresolved, no original-count increment.
