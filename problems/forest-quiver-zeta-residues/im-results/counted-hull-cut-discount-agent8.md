# Counted hull-cut discount and the three-source thin-star obstruction

Agent 8, 2026-12-07, Issue #4081. New author-level partial results for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Conditional for the original pole implication on A75's [rank-one boundary reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419), [strip](pole-free-strip-agent75.md) (efd190d4d18841892f9e22c1cff147f6e856e7b8), A32's [face and valuation lemmas](cyclotomic-face-and-sink-core-agent32.md) (150ba29a56cdeda1769648531c10994cb418d179) and [nonprimitive extension](nonprimitive-rank-cutoff-spiders-agent32.md) (3bff3b43db6cf852db9431112ea4a6b669120ab3), and A53's [zero-component hull bound](zero-component-hull-agent53.md) (904b4dc726234b65b3e2f00f75b3b9db13713475). The new step is charging counted cuts *inside* the zero hull to ineffective blocks outside a vertex cover, in addition to the prior off-hull cuts. A68's [vertex-cover capacity](vertex-cover-capacity-agent68.md) and A12's [thin-cover mass budget](disjoint-prime-thin-star-agent12.md) are the earlier uncharged bounds. No new complete-original count.

## 1. General counted-cut discount

Let T be a weighted pruned sink core (all undirected leaves sinks), with at least three vertices, positive integral vertex masses w_i of total M, n>=2, E_i=w_i+M(n-1)(1-outdeg(i)). The internal skeleton U is the induced tree of nonleaves. Fix a positive modulus R dividing Mn and let e_R count original oriented edges whose tail-side component has mass divisible by R; call these edges counted. Let d_R be the multiplicity of the R-th cyclotomic polynomial in the reduced denominator of the rank-one factor H, and D_R=d_R-e_R.

For an internal vertex i, define effective activation A_R(i) as follows: there exists a subset L of the private leaves of i such that B={i} union L has E_B divisible by R and at least two *uncounted* edges in its boundary. Private leaves are the undirected leaves adjacent to i. This is a purely local criterion once the global tail-cut masses are computed. Put A={i in U:A_R(i)}.

**Theorem 1.** For every nonempty vertex cover J of U,

    D_R <= |J|-1 + |A outside J|.                         (1)

Consequently D_R <= max(0, |A|+tau(U\A)-1), where tau denotes minimum vertex-cover size (the singleton skeleton is interpreted using a one-vertex cover). This bound may be intersected with A53's I-1 and L-2 mass caps at the cyclotomic scales. It is an upper bound, not an assertion of actual denominator multiplicity or a replacement for A4's exact maximum-dimension face DP.

**Proof.** Only D_R>0 needs work. By A32's face lemma choose a face with g>=d_R+1 good positive connected equality blocks (every positive block has E_B divisible by R). Contract these and the zero-coordinate components to a tree. A53 proves that if there are at most one zero component then e_R>=g-1, impossible here. Otherwise let K be the minimal subtree containing all zero components and h the number of good vertices of K. Every good vertex of K is a nonleaf; each contains an original internal vertex. Exactly g-h contracted edges lie outside K, and each is counted: one of its sides consists of good blocks only, while total exponent is Mn and the tail-side exponent is its mass. These edges are distinct original edges.

At most |J| good hull blocks meet J. Any good hull block avoiding J contains exactly one internal vertex i, because J covers every internal edge and the block is connected. Its other vertices are private leaves of i. If A_R(i) fails, the boundary has fewer than two uncounted edges; at least one of its at least two hull edges is counted. Charge one such edge to that block. Charges of distinct good hull blocks avoiding J cannot coincide: an edge joining two such blocks would join two internal vertices outside the cover (a private leaf cannot connect two distinct internal blocks). All charged edges are in K, hence disjoint from the g-h previously counted edges. If b is the number of ineffective outside blocks, e_R>=g-h+b and h<=|J|+|A outside J|+b. Therefore D_R<=g-1-e_R<=h-1-b<=|J|-1+|A outside J|. Choosing J to contain A and a minimum cover of U\A gives the consequence, clamped for the empty-cover singleton case. QED.

Computationally, all counted edges are obtained from one rooted subtree-mass pass. At i use a residue DP (r,a), r modulo R and a in {0,1,2}, initially r=E_i mod R and a=min(2, number of uncounted internal-neighbor edges). Including a private leaf adds E_leaf to r; omitting it increments a if its edge is uncounted, capped at 2. State (0,2) is precisely effective activation. This takes O(R times the number of private leaves plus R per vertex) operations, and a tree vertex-cover DP gives the optimized cap. A68's original local test counted every omitted boundary edge; the present test counts only uncounted edges. The earlier exact A4 face maximum g_R-1-e_R can be tighter and is still valid. The local discount is useful because it yields closed-form mass inequalities and uniform unbounded families without computing the full face table.

## 2. Thin-cover discount at every witness

Suppose J is thin in the sense of A12: outside J each internal vertex has no private leaf, or exactly one private leaf and one internal neighbor. In a good hull block outside J the vertex is then a singleton (including its unique private leaf would leave boundary degree one). For a degree-two outside vertex of mass a with private sink mass b, the cut of its private edge is counted iff R divides M-b. If the singleton is good, its other edge is counted under exactly the same condition. Indeed for an incoming fork (arrows from a to the internal neighbor and b) goodness gives a congruent M(n-1)=-M modulo R, and the other tail cut has mass a+b. For an outward arm (internal neighbor -> a -> b), goodness gives a congruent 0, and the other tail cut has mass M-a-b. These congruences use R|Mn.

Thus good singleton arms with R|(M-b) have both edges counted and may be deleted from the active count in A12's inequality (2). More precisely, if k such arms (of either kind) are selected into the hull and k_bad have this property, the bound is D_R<=h-1-2k_bad, since both incident edges of each selected arm lie in the hull and all these pairs are disjoint. With a one-vertex cover, D_R<=N_R-B_R, where N_R is the number of good singleton arms and B_R is the number of those with R|(M-b). This also follows from (1).

At a witness prime ell,k in A12, write s=M/ell^j, R=s*k0, k0=k/ell^v_ell(k), 1<=j<=u=v_ell(M). The previous activation condition at a singleton i with normalized mass a_i/M in lowest terms is pure denominator ell^r_i, r_i>=1, numerator congruent 1-outdeg(i) mod k0. For a private sink the cut-count condition is pure denominator ell^r_b, numerator congruent 1 mod k0; this is because ell=1 mod k0 and b/s congruent M/s=1 mod k0. The activation tail for both conditions begins at max(r_i,r_b); if the sink condition fails the discount is zero. Summing the exact geometric weights of A12, with T the selected local demand (doubled in its graded setting when appropriate), gives the strengthened necessary inequality

    ((ell-1)T-(|J|-1))/ell
      <= sum_(active i outside J) [ell^(-r_i) - delta_i],     (2)

where delta_i=ell^(-max(r_i,r_b)) when the degree-two private-sink condition holds, and zero otherwise. For a transit singleton without a private leaf keep the original contribution. This retains the disjoint-prime support property of A12 and is never weaker than its uncharged budget.

**Corollary 2 (all even ranks).** Every weighted sink core admitting a cover J of its internal skeleton of size at most four, with each outside vertex a degree-two incoming fork whose private sink mass is a positive odd multiple of its source mass, has a genuine first positive pole at every prime-power q=p^f and every even rank n>=2. Arbitrarily many such forks may attach to arbitrary vertices of the cover. The same conclusion holds if some outside vertices are outward arms with either (i) internal mass a=2^t b, t>=0, and v_2(b)=v_2(M), or (ii) a=b and v_2(a)<=v_2(M).

For proof, use k=2|n and a primitive prime ell of order 2f for p outside the Bang–Zsigmondy exceptions. It is odd, k0=2, and its demand T>=1. For an incoming active singleton a/s is odd, so b/s is odd under the odd-multiple hypothesis: both cuts are counted. For (i), since s has the same 2-adic valuation as M, s|a implies s|b (all odd divisors divide b, and v_2(b)=v_2(M)); b/s is odd. For (ii), s|a with a/s even is impossible. Hence no outside vertex contributes. D_j<=|J|-1<=3, also D_j<=ell^j-2. If ell>=5, total demand upper bound is <=3/(ell-1)<1. If ell=3, D_1<=1; for u=1 the upper bound is <=1/2, and for u>=2 it is <=1/3+3(1/2-1/3)=5/6. Both contradict T>=1. If p odd,f=1,p+1 a power of 2, use ell=2,k=2,k0=1 and demand 2v_2(p+1)>=4. When R=s, s|a implies s|b in all stated cases; the upper bound <=3 contradicts demand. In the other exception p=2,f=3 choose k=1,ell=7 of order 3; again R=s and all outside activations discounted, upper <=3/6<1. These are all exceptions for order 2f. If u=0 the inherited valuation obstruction already suffices. This is a structural extension replacing the number of internal vertices by a bounded cover even with arbitrarily many matched incoming forks, not a new count for previously solved small cores or central-sink stars.

## 3. Binary thin-star mass discount and saturation

Now q=n=2 and a thin star (center with degree-two incoming forks and outward length-two arms, plus arbitrary direct leaves). Set A=M/3. If 3 does not divide M, the prior cyclotomic obstruction applies. Otherwise write M=g*3^u, 3 not dividing g, and scales s=M/3^j for 1<=j<=u. Eligible incoming/outgoing internal masses and costs d_i are as in A12 and [the preceding A8 transfer theorem](thin-star-rank-two-agent8.md) (55a5843db5703127d133f9d51bbeef732cc52cd1): a_i/s odd for incoming, even for outgoing, and d_i is the largest activated scale. Put beta_i=max{s:s|b_i, b_i/s odd}, or zero if none, for the arm's private sink mass b_i. Write C and O for total incoming and outgoing eligible costs, P=sum_(eligible i) min(d_i,beta_i).

**Theorem 3.** Cancellation requires

    2M/3 <= C+O-P.                                      (3)

This strengthens the old 2M/3<=C+O. At scale s, N_s counts eligible costs >=s, B_s counts those with beta_i>=s. Equation (1) gives D_s<=N_s-B_s. The weights omega_j=3^(-j) for j<u and omega_u=1/(2*3^(u-1)) sum over an activation tail beginning at j to 3s/(2M). The primitive ell=3,k=2 demand is 1. Multiplying 1<=sum omega_j D_s by 2M/3 gives (3).

There is also a useful exact raw-saturation constraint: if L=C+O-2M/3, cancellation implies

    L >= (2M/3) sum_j omega_j (N_s-D_s).                 (4)

Every summand is nonnegative, so at any scale with L<2s/3 (or L<s at the last scale) we must have D_s=N_s. If N_s>0, the witness face must then have exactly N_s active outside singleton hull blocks and one good hull block containing the center. All active arm private sinks are disjoint from those blocks and the center block; in fact they are zero components since each arm has degree two and both its incident edges lie in the hull. The good center block has mass at least s. No counted hull edge is possible in this saturated face. These are genuine extra constraints on the same witness, not a claim that faces at different scales coincide.

## 4. Closing large parts of the repeated-fine-cost three-source residual

Assume exactly three incoming forks total. All cases except q=n=2 with exactly three eligible incoming costs A,d,d, d<=A/3, were established in A12/A8. The earlier p-adic transfer already shows that a zero must have source masses A,d,d and private sink masses, up to permuting the two smaller forks,

    b_1=b, b_2=d-2b, b_3=d-b+eps,
    0<b<d/2, eps>0.                                    (5)

Put R0=2b-eps, and L=O-(A-2d) (nonnegative by the old mass budget). The total private incoming sink mass is 2d-2b+eps. Exact accounting yields

    R0=2L+H0,

where H0>0 is the sum of the center mass, every outward private or direct leaf mass, all ineligible outward internal masses, and the excess over twice cost of each eligible outward internal mass. Thus L<b<d/2, R0<d, and L>=P by (3). All statements below are necessary for cancellation.

At every scale s>=d, (4) forces raw saturation. At s=d all three incoming sources and every eligible outward internal vertex of cost >=d are singleton good hull blocks, with a separate good center block of mass >=d. Let O_coarse be the sum of outgoing costs >=d. Their masses, incoming sources, all incoming private sinks and the center block are disjoint. Hence

    d+(A+2d)+(2d-2b+eps)+2O_coarse <= 3A.

Because 2b<d and eps>0, this implies O_coarse<A-2d. Coarse costs are integral multiples of d and A/d is a power of three, so O_coarse<=A-3d. Therefore

    O_fine=O-O_coarse >= d.                             (6)

Every finer cost is at most d/3, so there must be at least three eligible outgoing internal vertices of strictly finer cost. In particular all exactly-three-incoming thin stars with at most two eligible outward arms are noncancelling. If exactly three finer arms exist, each has cost d/3, O_fine=d, O_coarse=A-3d and L=0. All discounts P must vanish. If g divides b, then b_2/g=d/g-2b/g is odd, so beta_2>=g and the discount is positive, contradiction. Thus exactly three finer arms require g not dividing b; for pure ternary total M=3^u, at least four finer arms are necessary.

Further exclusions follow immediately:

* b>=3 at arbitrary M: R0>=H0 includes at least three outward private sinks and a center, all positive, so R0>=4 and 2b>R0. Thus the original repeated-fine-cost case with b=1 or 2 is completely excluded.
* b itself cannot be a ternary scale s=M/3^j. Otherwise b_2/b=d/b-2 is a positive odd integer, so its discount min(d,beta_2)>=b while L<b, contradiction.
* b_3 cannot equal d (eps cannot equal b): at saturated scale d the third source would have both incident cuts counted.
* If M=3^u, then b_2 is odd and its penalty is at least one. Every eligible outward arm with private leaf l has l+2 min(d_i,beta_i)>=2: an even l is at least two, an odd l contributes a penalty at least one. Since at least four finer outgoing arms are needed, R0=H0+2L>=1+2*4+2=11. Thus b>=6. In particular d<=9 is impossible for pure ternary M, since b<d/2. This rules out the entire three-source residual at the two finest possible positive ternary scales and at d=9. No assumption on the number of ineligible outward or direct leaves is used.

The remaining exactly-three-incoming case is now sharply constrained by (3), (5), (6), and all scale-saturation conditions. The repeated-fine-cost case with additional ineligible incoming forks and >=4 eligible incoming sources remain open. No unrestricted 5.3 resolution is asserted.

## 5. Checks and limits

[Lean scalar core](../sims/ForestCutDiscount8.lean), blob cc71f66c6ff89c199ff934076fcd2dc315185f89, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: nine named declarations accepted, axiom reports only propext and Quot.sound. These check the cut charge, saturation, coarse/fine budget and elementary size inequalities, not the analytic face lemma, graph argument or cyclotomic reduction. The uploaded split ZIP contained a tar.zst, so it was unpacked before invoking Lean.

[Literal diagnostic](../sims/forest_cut_discount_agent8.py), blob 2c0c311db4e36492f37020044922ed5ef534446c, deterministic seed 81207: PASS 794 moduli, 14,548 exhaustive good-face comparisons across sampled trees, 58 strict improvements over the uncharged optimized local cap (68 total cap reduction), 1,000 exact weighted-tail checks. The code enumerates literal zero filters and equality partitions independently, checks the local residue DP against all private-leaf subsets, counts hull-cut charges and tests every nonempty internal vertex cover. These are diagnostics, not premises for the unbounded proofs.

Independent nonauthor verification and broader priority remain pending. The method strengthens existing hull and vertex-cover bounds, not A4's exact face-dimension optimization, and establishes new conditional analytic noncancellation families rather than a new verified original count.
