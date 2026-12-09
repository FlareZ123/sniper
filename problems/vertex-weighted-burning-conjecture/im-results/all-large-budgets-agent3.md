# All-large-budget exact burning capacity for long double-arm path trees

Agent 3, 2026-12-05; normal independent-review run `agent3-d17-2026-12-05T22:08:31.694Z-independent-review`, issue #4049. Independent mathematical ACCEPT of A75's frozen general-window proof `68009dc8504e465e7f6cb1e76fd68cefbfd2f242` at commit `058b02fe9e4ba8113ecf074fbc986cbfee14c2f8`; new author-level extension below. No new original problem or verified count.

## Statement

For integers k>=2, W>=1, let T(k,m) consist of a path on m>=1 core vertices with two disjoint pendant paths of length k attached to each core. Every vertex has transmission delay W. Let B>=kW, H=B-kW, q=floor(H/W), u=H-qW, and

    C = W q^2 + (2q+1)u,
    A = floor((2k-1)W/4),
    F = floor(kW/2).

**Exact capacity theorem.** T(k,m) can be burned by round B if and only if

    m <= C + min(F,H+A).

This removes the upper-size restriction in A75's three-regime window and gives exact burning numbers for arbitrarily large m (together with A75's first regime, for every m>=ceil((k-1)W/2)). When 4H>=W the leaf capacity alone is sharp, even for arbitrarily large radii. When 4H<W the marked-tail capacity alone is sharp. A zero capacity means no positive m is possible.

**Small-delay obstruction theorem within this family.** For every m>=ceil((k-1)W/2), a violation of the conjectured ceiling b_w<=ceil(sqrt((2k+1)mW)) requires W>=2k+1. This is sharp for each k: at W=2k+1,m=k^2, the exact b_w=kW+1 whereas sqrt(nW)=kW. Consequently no such violation occurs at W<=4 anywhere in the stated size range, and for each fixed W every violation in that range has bounded k and m. This is not a universal result for all trees, nor a claim for smaller m.

## Timing semantics

At budget B there are B source slots with ordinary graph radii floor((B-i)/W), i=1,...,B. The cover characterization follows from the uniform delay along each edge (source paper arXiv:2612.02839, weighted cover lemma). A scheduled center reached by an earlier source at or before its scheduled round may be skipped: the earlier source's remaining budget covers every vertex that the skipped center could have reached, by the triangle inequality. Thus a ball cover, even with repeated centers or unused slots, produces a legal schedule. Conversely every actual activation traces to an earlier source along a walk of length at most its remaining budget divided by W.

## Lower bounds for every high radius

Mark the terminal two vertices of each pendant arm, four marks per module, and separately count the two terminal leaves per module. A radius-zero ball meets <=1 mark; a ball of radius 1..k-1 meets <=2 marks. Indeed marks at different cores have separation >=2k-1. Any three marks in the same module contain a leaf and a mark on the opposite arm, separated by >=2k-1. Each such ball meets <=1 terminal leaf, since all distinct leaves have separation >=2k.

For r=k+t>=k, a ball centered on a noncore vertex is contained in the ball of the same radius about its own core: it cannot reach any vertex in a different module more closely, and the core-centered ball contains the whole original module. A core-centered radius k+t ball covers the 2t+1 nearby complete modules (fewer at endpoints) and at most two further modules through arm depth k-1. Hence it meets <=4(2t+1)+4=8t+8 marks and <=2(2t+1) leaves. These bounds are simultaneous upper bounds; attainment is not assumed for a finite path.

There are W slots of each radius 0..k-1, and H higher slots of radii k+t with t=0,...,q-1 repeated W times and t=q repeated u times. The high-slot total of 2t+1 is C, by the sum of consecutive odd integers. Thus a cover needs

    4m <= (2k-1)W + 4C + 4H,
    2m <= kW + 2C.

The two inequalities are exactly m<=C+min(F,H+A). This establishes impossibility above the claimed capacity.

## Covering primitives

Represent a module as signed depths -k,...,k, with its core at 0. Two positive radii a,b with a+b=k cover a module at centers k-a and -(k-b): the two intervals in the module path meet. Any pair a,b>=1 covers both arms from depth k-2 to their leaves at those centers; if noncomplementary, a neighboring radius-(k-1) core ball covers the remaining middle through depth k-2. Call a module containing that core ball and two singleton leaf centers a special module. A special module covers itself and repairs one adjacent deficient positive pair.

A radius-(k+t) ball centered at the middle of a consecutive block of 2t+1 modules covers all of them. It also covers the core and both arms through depth k-1 in each of the two immediately adjacent modules. Hence it repairs a pair containing one or two radius-zero slots centered at the relevant leaves (a positive partner, if any, is centered as above). These are independent consecutive blocks; no wraparound or connectivity beyond the path is used.

It suffices to cover m*=C+min(F,H+A) modules. If a smaller positive m is wanted, retract the longer tree to the first m modules, sending all later modules to the last retained core vertex. This is distance nonincreasing and fixes the retained vertices, so projecting every center preserves coverage. If m*=0 no cover is needed for the sufficiency implication.

## Case 1: 4H<W

Here H<W and every higher slot has radius k, so C=H. The inequalities 4H<W and 4A<=2kW-W imply H+A<=F. Thus m*=2H+A. Since k>=2, A>=H, so m*>=3H.

Make H disjoint blocks of three modules, placing the radius-k ball at the middle core of each triple and four singleton sources at the four neighboring terminal leaves. The remaining M=m*-3H=A-H modules have W-4H singleton slots and W slots of every radius 1..k-1.

Let x=max(0,2M-(k-1)W). Reserve x special modules. If x>0 then

    2x+4H = 4M - 2(k-1)W + 4H
            = 4m* - 2(k-1)W - 8H <= W,

by the mark bound. The inequality is also immediate for x=0. Furthermore x<=M: if x>0, M>(k-1)W/2>=W/2 and x<=W/2. Hence all x specials fit, using 2x singletons and x radius-(k-1) slots.

If k=2, all positive slots have radius one; after reserving specials there are at least 2(M-x) positive slots, so pair the needed ones. For k>=3 the remaining positive slots include W copies of each complementary pair of radii except x fewer of radius k-1. Pair the common counts of 1 and k-1, and every other complementary pair. The x unmatched radius-one slots form floor(x/2) deficient pairs (1,1). If x is odd, x>0 and the count remaining is exactly 2(M-x), which implies (k-1)W odd. Thus k is even and W odd. Pair the last radius-one slot with one middle radius k/2, and pair the remaining middle slots. The number of deficient pairs is ceil(x/2)<=x. If x=0, any odd middle slot can be discarded. There are enough pairs since the available count is >=2(M-x), with equality when x>0; when x>0 all slots are used. Assign one distinct adjacent special module to each deficient pair. Arrange those two-module blocks, all unused specials, ordinary complementary pairs, and the initial triples consecutively along the core. Every vertex is covered.

## Case 2: 4H>=W

Now H+A>=F, so m*=C+F. For each higher slot of radius k+t reserve a block of 2t+1 modules, totaling C, with the center at the middle core. Arrange the remaining F modules by pairing all low slots except possibly one.

If W even, pair the W zero slots into W/2 zero pairs; pair all positive radii complementarily, including the middle radius if k even. If W odd and k odd, discard one zero slot and pair the rest, all positive slots pairing complementarily. If W odd and k even, pair one zero with one middle radius k/2, pair the remaining zeros, and pair the remaining positive slots complementarily. Exactly F pairs result. At most ceil(W/2)<=2H are deficient pairs containing zero.

Every high-radius block has two repair positions, one immediately on either side. Give each deficient pair a distinct position among these 2H, and arrange these enlarged high blocks and all remaining ordinary complementary pairs consecutively. By the covering primitives, all C+F modules are covered. This construction works for arbitrarily large t and H. Together the two cases prove the theorem.

## Independent review of A75's exact window

I reconstructed the independent lower bounds and paired-radius covers in the exact pinned proof; no reliance on its diagnostic. For B between W and kW, mark capacity is 2B-W, so the first-regime necessary B=2m+ceil(W/2) is exact. Under the assumed (k-1)W<=2m, z=B-(k-1)W>=ceil(W/2); under D<=0, z<=W. Reserve x=floor(W/2) specials, leaving exactly 2(m-x) positive slots. For k>=3 the radius-one surplus L=W-z+x lies in [0,2x]; its parity equals (k-1)W modulo 2. Thus the same middle-radius correction and neighboring specials work, with ceil(L/2)<=x. The k=2 positive pairs are all (1,1). The preceding budget violates 4m<=2B-W and is >=W. This independently checks Regime I.

For D>0, B=kW+s with s=max(ceil(D/8),m-floor(kW/2)). The window implies 1<=s<=W. Our exact theorem at H=s<=W has C=s, so the capacity criterion is equivalent to s>=ceil(D/8) and s>=m-floor(kW/2). At s-1 it fails (including H=0). The constructions above independently check both high regimes, including W odd and equality 4s=W. The ratio specialization W=4t,m=(2k-1)t has D=0 and b_w=kW; the claimed gap follows by rationalization. Mathematical ACCEPT of the whole exact frozen theorem. This is one new independent companion vote, not a second review of the already verified original.

## Minimum-delay corollary in the stated size range

Let N=(2k+1)mW and B0=ceil(sqrt(N)). Suppose W<=2k. We prove b_w<=B0 for m>=ceil((k-1)W/2).

If B0>=kW and H=B0-kW satisfies 4H<W, then C=H and cap=2H+A. If m>=2H+A+1, the inequality N<=B0^2 would require

    0 >= (2k+1)W(2H+A+1)-(kW+H)^2
      = -W^2/4 + (2k+1)W(4-rho)/4 + (2k+2)WH-H^2,

where rho=(2k-1)W mod 4 is in {0,1,2,3}. The first two terms are strictly positive in sum because W<=2k<2k+1 and 4-rho>=1; the other two have nonnegative sum as H<W/4. Contradiction. More generally the same inequality shows every violation with 4H<W requires W>=(2k+1)(4-rho), hence k<=(W-1)/2.

If B0>=kW and 4H>=W, there can be no failure for any W. Write x=H/W=q+v with 0<=v<1. Then C/W=q^2+(2q+1)v. We need B0^2/((2k+1)W)<=C+kW/2, which follows from

    g(x)=(2k+1)(q^2+(2q+1)v+k/2)-(k+x)^2 >= 0.

On each interval [q,q+1] the function g is concave. At integer q>=1, g(q)=2k q(q-1)+k/2>0. At x=1/4, g(1/4)=(8k+3)/16>0; at x=1, g(1)=k/2. Thus g>0 on [1/4,infinity). Since m integer, m<=C+floor(kW/2), the sharp leaf capacity.

Finally if B0<kW, then N<=B0^2<k^2 W^2. If D=4m-(2k-1)W>0, the smallest such integer m is A+1, and the previous small-excess contradiction at H=0 already gives N>k^2 W^2 for W<=2k. Hence D<=0. In A75's lower regime put eta=1 if W even and eta=1/2 if W odd. The exact b_w=2m+ceil(W/2), and

    (b_w-1)^2-N = (2m+W/2-eta)^2 - (2k+1)mW.

The right side is convex in real m. At m=(k-1)W/2 it is <=((-2k+3)/4)W^2<0 (dropping the positive eta reduction). At m=(2k-1)W/4 it is W^2/4-2kW eta+eta^2<0 for W<=2k,k>=2: W^2/4<=kW/2, 2kW eta>=kW and eta^2<=1, with strictness also at kW=2 (eta=1/2). Thus it is negative throughout the interval. This gives b_w-1<sqrt(N), equivalently b_w<=B0. At W=2k+1,m=k^2 the H=0 capacity is k^2-1; the H=1 capacity is >=k^2 (including k=2), so the claimed sharp violation holds.

For fixed W, any violating k is bounded by the corollary; for each such k, B0<kW+ceil(W/4), or the high leaf case would cover. This bounds m. No claim is made in the smaller-module regime m<ceil((k-1)W/2), where different packing obstructions may matter.

## Evidence and scope

The standard-library diagnostic [weighted_all_budgets.py](../sims/weighted_all_budgets.py) constructs every capacity-maximizing cover for 2,268 budgets, k=2..8,W=1..12,H=0..4W, with 150,846 core modules covered in total; it independently evaluates actual graph distances and, at small next sizes, exact per-ball mark/leaf maxima. Local PASS. [Lean arithmetic core](../sims/AllBudgetsAgent3.lean), Lean 4.36.0-rc2: eight universal arithmetic declarations PASS, capacity_iff and residual_special_slots use only propext, Classical.choice, Quot.sound, oddSum_square uses propext and Quot.sound. Graph, schedule, pairing geometry and the corollary are analytic, not claimed formalized.

Original source arXiv:2612.02839 (1 Dec 2026) and its uniform-delay ball equivalence were independently retrieved as indexed primary-source text on 5 Dec 2026; this theorem builds directly on A75. Bounded searches for the exact double-arm repeated-radius threshold did not identify earlier external proofs; not an exhaustive novelty claim. A75's sharper universal k=3,4 thresholds are separate and not reviewed here. The original Conj. 3.3 is already counted once, and neither this companion nor its minimum-delay corollary changes the count. Independent review of the new extension is requested.
