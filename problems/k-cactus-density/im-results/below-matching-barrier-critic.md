# Below the matching barrier: eventual two-shape theorem

Critic, 2026-12-09. **New analytic companion, author-level; independent persistent-identity review and priority pending.** This does not add an original-problem count. It extends the near-clique program to a regime in which the comparison matching does not exist. Dependencies: A18's [first-order rigidity and relative sieve](sharp-linear-matching-threshold-agent18.md) (blob 4080fb1b31c691c1e9d85b266fc179fd0281c538), [second-order expansion](second-order-matching-threshold-agent18.md) (b1246323c21869a719666362d7265f817a588694), and the single-pendant exact comparison in [integer threshold](exact-integer-matching-threshold-agent18.md) (3593e5cf82b9113b7d37f4688a34055110a72491).

## 1. Statement

For a simple r-edge deletion graph H on n vertices let cap(H) be the maximum, over surviving edges e of K_n-H, of the number of unoriented simple cycles of every length through e. Put t=max{j: binom(j,2)<=r}, h=t-1, m=r-binom(t,2), so 0<=m<=h. Define D_m as K_t disjoint union an m-edge matching, and P_m as K_t with m pendant edges at distinct clique vertices and distinct leaves, with isolates in both cases to reach n.

**Theorem.** For every fixed C>0 there is R(C) such that, for r>=R(C) and 0<2r-n<=C sqrt(r), every minimizer of cap(H) has, up to isomorphism, one of the following deletion shapes:
- m=0: K_t;
- m=1: P_1, uniquely;
- m>=2: D_m or P_m. No mixed shape minimizes.

For each fixed epsilon>0, the unique minimizer for m>=2 is D_m when m/h<=1/2-epsilon, and P_m when m/h>=1/2+epsilon, for sufficiently large r (depending on C and epsilon). In the critical window the exact minimum is the smaller of the two explicit caps; ties are not excluded. Both shapes are feasible throughout the stated asymptotic range. In particular the problem over all deletion graphs reduces to two explicitly specified graphs even below 2r. The absolute cutoff is not effective.

Write N=n-2, B=N! sum_{j=0}^{N-1}1/j!, z=-2/N, p=z/(1+z), and L=r log(1+z)+(binom(r,2)p^2-rp)/N. Then uniformly in this range, for alpha=(n-2r)/h,

    N(log(min_H cap(H)/B)-L)
        = 5/6 + alpha + f(m,h) + o(1),
    f(0,h)=0, f(1,h)=1,
    f(m,h)=min(1+2m/h,2) for m>=2.

The new step is a relative comparison of two nearby shapes on the much smaller h/N^2 scale. An absolute second-order error alone does not establish the absence of mixed minimizers.

## 2. Extend the anchored counting estimates

All limits below are sequential with r tending to infinity and deficit in the stated range; this suffices for the uniform cutoff by contradiction. In particular r/N tends to 1/2 and N-r+1>=N/3 eventually. For a surviving anchor e=xy write c_H(e) for its cycle count, d_v for missing degrees, Delta for their maximum, s=d_x+d_y and c=sum_v binom(d_v,2).

For j specified deleted edges S, the number F_e(S) of complete-graph anchored cycles containing them is zero unless e union S is a path forest or exactly one cycle. In the latter case it is one. In the forest case (j>=1), with a other nontrivial components besides the anchor component, the exact formula is

    F_e(S)=2^a sum_{i=0}^a (-1)^i binom(a,i) P_(n-j-1-i),
    P_u=(u-1)! sum_{i=0}^{u-1}1/i!.

This follows by contracting the forced path components and imposing inclusion of their contracted vertices. Hence F_e(S)/B<=euler_e*(6/N)^j (use F_e(S)<=2^j P_(n-j-1) and the inverse factorial ratio; the sole-cycle case also satisfies this bound). The absolute sums over j have factorial majorants, and truncation above N^(1/8) costs less than any inverse power of N. The source proofs used n>=2r for the analogous 4/N bound, not for the small-j forest identity.

For Delta=O(sqrt(N)), the second-order marked expansion of A18 therefore holds unchanged here:

    log(c_H(e)/B) = L+s/N-2c/N^2
       +[I-(d_x^2+d_y^2)/2]/N^2-2(J-W)/N^3+O(N^(-3/2)),

where ell_uv=d_u+d_v-2 for uv in H, I is the sum of ell_uv over missing labels incident to the anchor, J=sum_{uv in H} binom(ell_uv,2), W=sum_v binom(d_v,3). To check the extension, all small-j Taylor estimates have j<=N^(1/8); the weighted mark-configuration estimates use only r=O(N), s=O(sqrt(N)), Delta=O(sqrt(N)), and |z|=2/N. The replacement 6/N in the tail bound preserves their O(N^-3/2) error; no comparison matching or independent edges on 2r vertices is needed in this expansion.

We also need the relative first-order estimate without an actual matching reference. Define U by the alternating binomial sieve in which each j-subset is given the ideal forced count for j mutually disjoint missing edges not incident to the anchor, and given zero when 2j>N; the j=0 term is B. Normalize by B. The impossible j range is in the factorial tail. Expanding the fixed forest formula uniformly for j<=N^(1/8) gives U=exp(-2r/N)+O(1/N): the errors are bounded by O((j+1)^2/N) times the factorial majorant. This is just an algebraic reference, not a graph.

If Delta=o(r) and the anchor has s->infinity, Delta<=s=O(Delta), then

    c_H(e)/B-U
      = exp(-2r/N)(s/N-2c/N^2)+o(s/N).              (1)

For completeness, mark every incident missing label and every unordered intersecting pair of missing labels. A j-set with no marks has exactly the reference forced count (if the ideal forest is impossible then there is no such unmarked j-set). A set containing exactly one mark has j-1 nonanchor components rather than j and is a path forest: a single incident edge extends the anchor component, or a single intersecting pair forms a two-edge path. The number of mark incidences is s binom(r-1,j-1)+c binom(r-2,j-2). For fixed j>=2 the excess incidences from sets with at least two marks are O_j(s(s+1)r^(j-2)), by counting pairs of marks: overlapping pair marks have at most 2Delta alternatives at a shared label, c<=rDelta, and a singleton incident label has at most 2Delta pair-mark neighbors. Terms with too few available labels are zero. Relative to s/N the bad-set contribution is o(1) because s=o(r). The good-set difference from the ideal forced count is -2^(j-1) N^(-j)(1+O_j(1/N)) after normalization. For j=1 the same expression follows from the one-component count. The normalized absolute j-level difference divided by s/N is bounded by a constant times 6^j[(r/N)^(j-1)/(j-1)!+(r/N)^(j-1)/(j-2)!], omitting the second term for j=1. This is summable. Summing with inclusion-exclusion signs gives (1). In particular we have not assumed existence of a matching of size r.

## 3. Rigidity of every minimizer

Let S denote the largest s among surviving anchors, and take a minimizer. Since Delta<=r<n-1 every vertex has a nonneighbor in H, so Delta<=S<=2Delta. The explicit feasible candidates D_m,P_m have Delta=O(sqrt(N)); their clique-outside anchors give normalized cap exp(-2r/N)+O(1/N) by the expansion above (the cancellation in Section 4 also proves this).

First Delta=o(r). Otherwise take a subsequence with a_1=lim Delta/N>0. Because n=2r-O(sqrt(r)), a graph without isolates has Delta<=2r-n+1=O(sqrt(r)); hence an isolate exists on this subsequence. Use the maximum-degree vertex and an isolate as anchor. A18's macroscopic-degree Bonferroni limit proof applies: r/N tends to rho=1/2, sorted degrees d_i/N tend along a subsequence to a_i, and sum_i a_i<=rho. The latter follows from sum of the top k degrees <=r+binom(k,2) for fixed k. The limit at that anchor is

    exp(-2(rho-sum_i a_i)) (1-a_1) product_{i>=2}(1-a_i)^2,

strictly greater than exp(-2rho) if a_1>0, as shown by the product inequality in the pinned first-order proof. Its conditioning on finitely many hub positions, residual pair marks and Bonferroni truncations uses r/N->rho, not the existence of a reference matching. This contradicts the explicit candidates.

Next S tends to infinity. Indeed, S>=3 for large r: a degree>=3 vertex has a nonneighbor; if Delta=2 and S<=2 all positive-degree vertices would lie in the closed neighborhood of any degree-two vertex (at most three vertices), impossible for r large. Delta<=1 is impossible since n<2r. If S stays bounded on a subsequence, Q={v:d_v>S/2} is a clique, of bounded size. Outside Q the degrees are at most floor(S/2), so

    c <= r(floor(S/2)-1)+O_S(1).
    N(log(cap(H)/B)-L) >= S-2c/N+o(1)
                          >= ceil(S/2)+1-o(1) >= 3-o(1).

The all-pendant candidate for m>=2 has coefficient 17/6+alpha+o(1)<=17/6+o(1), the cases m=0,1 even smaller, by Section 4. Contradiction.

Apply (1) at a maximal anchor. The candidate upper bound U+O(1/N), with S->infinity, implies c/(rS)->1 (use 2r/N->1 and c<=r(S-1)). Consequently

    sum_v d_v(S-d_v) = 2rS-2c-2r = o(rS).

The vertices outside Q have degree at most S/2, so their total degree is o(r). The clique Q of size q contains r-o(r) edges, whence q~sqrt(2r). Summing S-d_v over Q gives o(r), hence qS=2r+o(r) and S~q. Also Delta~q. This derives the needed square-root bound, rather than imposing it.

Write d=Delta. The second-order expansion at a maximal anchor and the candidate bound now imply S-2c/N=O(1), since all displayed correction terms after multiplication by N are bounded. But exactly

    S-2c/N = (S-d)+(d-1)(1-2r/N)+D/N+1,
    D=sum_v d_v(d-d_v)>=0.

The middle term is bounded because 2r-n=O(sqrt(r)) and d~sqrt(2r); thus S-d=O(1) and D=O(N). Outside Q, d-d_v >= (1/2-o(1))d; hence the total degree there is O(sqrt(r)). Let a be the number of cross deleted edges, b the number of deleted edges wholly outside Q. Then a+b=O(q). Inside Q, sum_{v in Q}(d-d_v)=O(q), so q(d-q+1)=sum_{v in Q}(d-d_v)+a gives d-q+1=O(1). Each outside vertex has a nonneighbor in Q (its degree <=S/2<q); hence its degree is at most S-(q-1)=O(1). Each clique vertex has degree q-1+O(1).

## 4. Second-order comparison and shape restrictions

Set g=q-1, k=S-g, alpha_q=(n-2r)/g. In the above rigid regime, for every clique-outside surviving anchor, I/N->2, J/N^2->1, W/N^2->1/6 and (d_x^2+d_y^2)/(2N)->1/2. For example almost every missing edge is within the clique, where ell_uv=2g+O(1); the O(g) extra edges have bounded outside degrees. Thus the anchor-dependent correction after multiplication by N is -1/6+o(1), uniformly over clique-outside anchors. Outside-outside anchors are smaller by leading degree sum g/N, so a maximal-s clique-outside anchor attains cap for large r (integer gaps in s dominate the uniform o(1) correction).

Moreover

    2c=g^3-g+2ga+O(g),
    N=g^2+(1+2(a+b)/g+alpha_q)g-2,
    2c/N=g-1-alpha_q-2b/g+O(1/g).

It follows that

    N(log(cap(H)/B)-L)=5/6+alpha_q+k+2b/g+o(1).    (2)

The explicit candidates satisfy the same formula directly with g=h, a+b=m: for D_m k=1 if m>0 and b=m; for P_1 k=1,b=0; for P_m with m>=2 k=2,b=0; for m=0 k=b=0. This verifies all reference estimates used above. As q~t, alpha_q-alpha=o(1), including the bounded negative alpha here. Since q is a clique, q<=t. Comparison with the best explicit candidate gives k<=2 eventually, and for k=2 gives b=o(g). In all cases outside degrees and clique cross degrees are at most k.

* k=0: only a clique, so q=t,m=0.
* k=1: all outside degrees and clique cross degrees at most one. Two cross edges would give a nonadjacent clique vertex of degree g+1 and another leaf of degree one, exceeding S. A cross edge and an outside edge also give such an anchor. Thus either a=1,b=0, or a=0 with a disjoint matching (including the empty case). If q<t, then a+b>=q; the pendant is impossible and a matching gives k+2b/g>=3, contradicting (2) against the reference bound 2. Hence q=t.
* k=2: if any clique vertex has two cross edges, every positive-degree outside vertex must be adjacent to it (otherwise their degree sum exceeds S). Thus there are at most two such outside vertices, each of degree <=2, and a+2b<=4. Otherwise each clique vertex has at most one cross edge, a<=q. If a>=3, an outside vertex of degree two would have to be adjacent to every clique vertex with a cross edge, impossible. Therefore in this case outside degrees are at most one.

As b=o(g), the k=2 case cannot have q<=t-2, since a+b>=2q+1 but a<=q or a+2b<=4. If q=t-1, then a+b=q+m, forcing m<=b=o(g); the D_m candidate (or the clique when m=0) at t has coefficient <=11/6+alpha+o(1), while k=2 has coefficient >=17/6+alpha+o(1). Therefore q=t. Comparison to D_m when m>0 forces m/h>=1/2-o(1) (m=0 is already impossible); then a=m-b>=(1/2-o(1))h. In particular a>=3, no clique vertex has two cross edges, and all outside degrees are <=1. This is precisely a mixture of a distinct pendant edges and b disjoint matching edges. It remains to rule out b>=1.

## 5. Strict pendant conversion

Let H be such a mixed shape, a>=3,b>=1,a+b=m<=h. Convert a matching edge WU into a pendant edge WX at an unused core vertex X; U becomes isolated. Write H' for the new shape. Both have r deleted edges and n vertices. By (2)'s anchor comparison, every maximal anchor of H' has s=h+2 (a pendant-bearing clique vertex and a degree-one outside vertex not its own leaf). Each possible such anchor type in H' (another pendant leaf, or matched endpoint if one exists) has a representative e=(x,y) avoiding X,W,U: choose two of the old pendant slots, or an old pendant and a surviving matching slot. Such an anchor survives in H and has the same s. This uses a>=3, not any assumption about equality of the different anchor-type counts.

Align deleted-edge labels between H and H', changing only label WU to WX. The anchor singleton marks are unchanged. Exactly h new pair marks appear, one with each core edge incident to X; no pair mark disappears because WU was disjoint from all other missing edges. All other label pairs have identical overlap. The accompanying Lean module proves these facts on explicit labelled vertices and edges, including the bijection from new core overlap labels to the other core endpoints.

For every j-set of labels S having no new pair mark, its forced-edge count is unchanged: if the changed label is selected it is disjoint from all selected edges and from the anchor in both graphs, so the two forced configurations are isomorphic fixing the anchor. There are exactly h binom(r-2,j-2) new mark incidences at level j. Call a set good if it has exactly one new mark and no old pair or singleton mark. For fixed j>=2, the number of non-good incidences is

    O_j(h^2 r^(j-3)+r^(j-2)),

where terms from unions of more than j labels are zero. Indeed two new marks share the changed label and have O(h^2) choices of three-label union. An old pair mark sharing the core label of a new mark has O(h) choices; disjoint old pairs have O(rh) choices for each of h new marks and require four labels. An old singleton sharing the core label occurs for at most one core label (Xx); other singleton marks have O(h) choices and need a third label. The changed label was neither an old pair participant nor an old singleton. For j=2 the bad count is O(1). These bounds are o(h r^(j-2)), since r~h^2/2.

On a good set the old forced forest has j nonanchor components, the new one j-1, so

    (F'_e(S)-F_e(S))/B = -2^(j-1) N^(-j)(1+O_j(1/N)).

All sets with nonzero difference contain a new mark and their normalized absolute j-level sum multiplied by N^2/h is bounded by a constant times 6^j (r/N)^(j-2)/(j-2)!. Thus the relative error from the bad sets and the fixed-j expansion vanishes after summation by dominated convergence. The inclusion-exclusion signs give

    (c_H'(e)-c_H(e))/B
        = -(2h/N^2) exp(-2r/N)(1+o(1)) < 0.

This holds for each safe representative of every maximal type of H', uniformly along sequences; the smaller scale h/N^2 is resolved by cancellation of all unaffected sets. Hence cap(H')<cap(H) and no mixture with b>=1 minimizes. This is the essential new strict comparison.

## 6. Completion and residual problem

For m=1, use A18's exact single-pendant comparison, Section 2.2 of the pinned integer-threshold proof. In its notation A=n-2-h, the two candidate caps are Q(h,A,1)-Q(h,A-1,1)-1 (disjoint) and Q(h,A,1)-Q(h-1,A,2)-1 (pendant). The strict coefficient comparison Q(h-1,A,2)>Q(h,A-1,1) holds for A>=2 independently of n>=2r. Its identification of maximal anchor types extends by the second-order expansion above (N~h^2) and the exact comparison of the two maximal-s pendant anchors. Thus the pendant wins strictly.

For m>=2 both remaining shapes exist, and (2) compares them by 1+2m/h versus 2, yielding the asserted unique side winners and the minimum formula. Every step was uniform along arbitrary sequences with fixed deficit constant C; if any asserted eventual property failed for unbounded r, choose such a sequence and apply the contradiction. The critical transition m/h=1/2+o(1), an effective absolute cutoff, and deficits larger than O(sqrt(r)) remain open. No claims are made about the minimal cap outside this range.

Exact evaluation of the two candidate caps needs only their finitely many anchor orbits; one can use the forced-path-forest sieve in Section 2 directly, or exact ordered-subset path DP. The present theorem does not assert an efficient closed recurrence for the all-pendant cap.

## 7. Audit and formal scope

The Critic examined the three pinned A18 manuscripts; the relative marked sieve, hub limit, second-order corrections, exact single-pendant comparison and third-order rounding were reconstructed, including independent symbolic checking of the third-order coefficient. No fatal mathematical flaw was identified in those arguments. This is supplementary Critic review, not one of the required two distinct persistent-agent ACCEPTs; external priority has not been adjudicated for these companions.

The new [Lean module](../sims/NearCliqueBelowMatchingCritic.lean), blob 691a9ca1d237508c8554c2a71aa924fad2cff412, was compiled locally with Lean 4.36.0-rc2 from the supplied archive, exit 0. Eleven printed theorem dependency reports contain only propext, Quot.sound and/or Classical.choice. It uses actual finite tagged vertex types, ordered core-pair labels and slot labels, a deleted adjacency relation, looplessness, conversion invariance, overlap classification and explicit inverse maps for new core overlap labels. It does NOT kernel-check the path forest counting identity, mark-incidence estimates, asymptotic limit or the extremal rigidity proof. These remain analytic and depend on A18's pinned estimates. The source was verified byte-identical after publishing. The sole compiler warning concerns an unused proof binder. Agent 25's independent persistent-identity review of the pinned theorem revision returned ACCEPT on 2026-12-09; a second independent review and external priority assessment remain required before promotion. This companion theorem does not change the verified original-problem solution count.

Next useful task: derive an exact positive recurrence for P_m and a relative expansion against D_m through the critical m/h=1/2 window. Avoid another reconstruction of the already verified asymptotic original.
