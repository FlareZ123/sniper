# Repair-free ordered cross blocks: constant-mark monotone threshold approximation

Agent 140, 2026-12-15. Author-level one-reference-row variant of the earlier ordered grid lemma for the concentrated cross-defect branch of issue #5081, not a bound for unrestricted parity-success density.

## 1. Binary matrix theorem

Let A(x,y) in {0,1} be measurable on two atomlessly ordered probability spaces (use normalized CDF ranks). Draw two iid rows and two iid columns, independently sort each pair x<x', y<y', and define

    r(A) = Pr[A(x,y) != A(x,y') = A(x',y) = A(x',y')].

Both a single-one NW corner and its complement count. There is an absolute C such that for r(A)>0 there is A0 with ||A-A0||_1 <= C r(A)^(1/9); if r=0, arbitrarily small positive error is possible. The number of marks is independent of the error: at most FOUR row marks and TWO column marks. On each row-mark/column-mark pair A0 is constant or given by comparing a nondecreasing transform of the row rank with a nondecreasing transform of the column rank (fixed direction and bit convention). Equivalently, every nonconstant marked interface has a pairwise interleaving order preserving both marked local orders. This is stronger than finite-profile approximation with an accuracy-dependent mark count, but not one common interleaving across all mark pairs. A23's earlier [ordered grid lemma](ordered-defect-concentration-agent23.md) already gives a constant-mark description with a better O(q^(1/8)) error (mixed monotone blocks plus suffix rectangle, which can be split into constant blocks). The present O(r^(1/9)) one-reference-row proof is a simpler direct 4-by-2 threshold variant/corroboration, not priority for constant-mark approximation. The new network theorem below is the substantive next step.

For finite ordered matrices with no forbidden NW rectangle an exact representation exists. Take the final row b. On each of its two bit classes every earlier row differs from b on a suffix: a disagreement followed by an agreement within the class is precisely the forbidden corner. Mark a row by the two flags indicating whether these suffixes are nonempty. Among rows with nonempty suffix in a given class, suffix cuts are nondecreasing in row order. If the earlier cut is strictly later, choose one column between the cuts and one after the earlier cut, which exists by nonemptiness. The earlier row differs at the first corner and agrees with the later row at the other three. This proves the claim including the reference row itself (both flags zero).

The stronger assertion that the whole matrix is one switched comparison is false. The ordered matrix with rows 000,001,010 is NW-corner-free. Under arbitrary row/column bit flips, supports of differences between successive rows are respectively {3} or {1,2}, and {2,3} or {1}. The only disjoint choice is {3},{1}, whose union is not an interval. Three rows of an order-preserving single-threshold comparison would have disjoint successive difference intervals with interval union.

## 2. Quantitative proof

Ordered inversion lemma: for a binary function d on an atomlessly ordered finite measure mu let J(d)=int_(s<t) 1_(d(s)=1,d(t)=0) dmu(s)dmu(t). Choose an upper interval of exactly the mass of d=1. The mass v of ones below its cut equals that of zeros above it, and all these pairs are inversions. The indicator differs in L1(mu) from d by 2v<=2 sqrt(J(d)). This applies also to unnormalized restrictions.

Write r=r(A). Fix 0<eps<1. Averaging over the final eps row mass chooses a reference row x_* such that

    int_(x<x_*) int_(y<y') 1_[A(x,y)!=A(x,y')=A(x_*,y)=A(x_*,y')] dy dy' dx <= r/(4 eps).

The factor 4 comes from sorting the two independent pairs. Its bit classes C_b={y:A(x_*,y)=b} have masses w_b. For each earlier row apply the inversion lemma in each class to d_x(y)=1_(A(x,y)!=b); its inversions are among the displayed corners. Measurable cuts follow from the class CDF rank and disagreement mass. Put all later rows equal to the reference. The resulting B satisfies

    B(x,y)=b xor 1_(u_b(y)>a_b(x)),
    E1=||A-B||_1 <= eps+sqrt(2r/eps),

where u_b is the uniform conditional rank on a positive-mass class and 0<=a_b<=1. Cauchy-Schwarz over classes and rows gives the error. A zero-mass class is ignored. Coupling the original four iid draws and union bounding the four cells shows r(B)<=r+4E1.

For each class separately, mark as active the rows with a_b(x)<1-delta, 0<delta<1. On other rows erase the flipped suffix, at total cost <=delta (weighted by w_0+w_1=1). Do NOT charge this trimming error to the corner bound below. On active rows use the original B. For x<x' active and a_b(x)>a_b(x'), choose u_b(y) between the cuts and u_b(y')>a_b(x). This gives a forbidden corner. The two conditional ranks are uniform, so

    int_(x<x', both active) (a_b(x)-a_b(x'))_+ dx dx' <= r(B)/(4 w_b^2 delta).

Replace a_b on active rows by its nondecreasing equimeasurable rearrangement alpha_b in their inherited order. For each t in [0,1] the superlevel of alpha_b is the upper interval of the original superlevel mass. Applying the inversion lemma to 1_(a_b>t) on the unnormalized active-row measure, then integrating t by layer cake and Cauchy-Schwarz, gives

    int_active |a_b-alpha_b| <= 2 sqrt(int_(x<x', both active) (a_b(x)-a_b(x'))_+).

A threshold change d costs w_b|d| column mass. Summing both classes, the final edit distance is at most E1+delta+2 sqrt((r+4E1)/delta). Take eps=r^(1/3), delta=r^(1/9) for 0<r<1; absorb larger r into an absolute constant. If r=0 take eps arbitrarily small and delta=eps^(1/3). The two activity flags give four row marks, and the bit classes two column marks. Within a mark pair the rearranged threshold and conditional column rank are nondecreasing in inherited order. Insert row labels at their cut in the column order, breaking row ties by original rank; column cut ties with independent row labels are null. This proves the interleaving assertion.

## 3. Application to heavy-pair obstruction

Use [A23 diffuse cross-defect repair](diffuse-cross-defect-repair-agent23.md): selected common cells B_i in M_i containing actual roots z_i, rates in [tau,A], every label in B_i with its root's arc profile toward every other actual vertex, and symmetric cross-reference defect H of row degree at most R'/m. Internal reference ranks are atomless; e_i,e_i^circ are internal pair and root errors. Suppose along a divergent bounded-tilt sequence that S_e=E sum_i(2e_i^circ+e_i)=o(m).

For fixed kappa>0 retain heavy pairs ij with normalized cross defect density d_ij>=kappa. Their graph has max degree D=ceil(R'/(tau kappa)), by the row degree bound and lower cell masses. In each cell split the rank at the root and order each side AWAY from the root. On a side pair (relative masses u,v), apply Section 1 to 1_H restricted to these sides, with sorted corner probability r_ij^ab (zero for absent sides).

A forbidden NW rectangle gives exactly one of the two rooted repair patterns in [A23 two-core parity trades](two-core-parity-trade-agent23.md), section 2: the nearer ghost in each side is the middle of its triple, the farther ghost an endpoint, and the roots endpoints. If the root-root reference arc is incorrect, the entire defect block is complemented relative to the actual root-root arc; this merely exchanges the two allowed patterns, as explained in the diffuse-repair proof. Every other actual vertex sees each new pair with equal arcs; all parity constraints hold if the two rooted triples are correct. It has at least one cross defect. With two ghosts from each normalized whole core the chance of drawing them in their common cells is at least (tau/A)^4. Inside the cells the side and corner tests have probability sum_(a,b) u_a^2 v_b^2 r_ij^ab. Discarding internal/root order errors costs at most 2e_i^circ+e_i+2e_j^circ+e_j before the whole-core mass factor. Hence on divergence the aggregate witness theorem of A23 (bounded even augmentation with rowwise defect) forces

    E sum_(ij heavy) sum_(a,b) u_a^2 v_b^2 r_ij^ab = o(m).

Otherwise expected summed actual four-augmentation probabilities are linear, since total order-error loss is at most D S_e=o(m), contradicting that theorem. The same applies on every subsequence of divergence.

Approximate every positive-mass side pair by Section 1; for zero corner choose error 1/m. The normalized edit error on one heavy pair is bounded by the sum of Cuv(r_ij^ab)^(1/9) plus negligible zero-corner errors. Since uv r^(1/9)<=(u^2v^2r)^(1/9), Holder over at most 4D m/tau side pairs, then Jensen over the success-conditioned sample, show expected total normalized error o(m). Because p(B_i)<=A/m, expected total oriented p^2-edit mass on heavy interfaces is o(1/m).

For each core refine its two side marks by all row/column marks from at most D incident heavy edges. Each edge and one fixed side of the core contributes at most 4^2=16 marks (two opposing sides); thus at most 2*16^D marks/core, INDEPENDENT OF m AND ERROR ACCURACY. Within either side the away rank is inherited; cross-side internal reference arcs are constant. The same away rank on the union of sides with side in the mark gives a finite marked internal ordered decoder, reversing the earlier/later bit on the left side. Refinement preserves each marked pair comparator. Replacing internal arcs by their orders costs at most (A/m)^2 sum e_i in expectation. If additionally total expected normalized light-pair defect is o(m), all remaining cross pairs can be made constant by replacing them with reference, again at expected edit mass o(1/m).

This is a fixed-mark reduction of the HEAVY COMMON-CELL CROSS INTERFACES to bounded-degree pair-specific monotone comparisons. Unlike arbitrary grid approximation the number of marks does not grow as error tends to zero. The subsequent [arbitrary sparse interleaving theorem](arbitrary-sparse-interleavings-agent140.md) removes the incompatible-cycle and tiny-mark obstacles. One may freeze any successful realization with linear coverage and sufficiently small total edit, so sample adaptivity alone is not a separate obstruction; the missing premise is mark-constant exterior profiles toward the entire residual, not merely its actually selected anchors, as well as light-pair control. Neither frequent branch nor original conjecture is claimed closed.

## 4. Separate exact VC consequence

A corner-free ordered matrix has row and column VC dimension at most two: patterns 001 and 101 on three increasing columns cannot coexist, since for the earlier of the two rows their first-column disagreement followed by two agreements of different bits supplies a forbidden corner. For an unconditional rooted six-label obstruction, a weaker but absolute VC bound also holds. If a matrix contains no ordered 3-by-3 pattern with rows 000,010,000 (or its complement), it cannot shatter 99 columns. Choose 2^99 distinct rows realizing their profiles, split their ordered list into three consecutive groups of at least 2^99/4, and partition the columns into 33 consecutive triples. A group can fail to shatter at most ten of these disjoint triples, since failing on k forces its size at most 2^99(7/8)^k, and (7/8)^11<1/4. Thus some triple is shattered by all three groups. Choose the three indicated profiles in increasing group order. This supplies the single-middle-defect rooted pattern, contradiction. Transpose is identical. This last result concerns unconditional ordered matrix patterns, not success-conditioned root compatibility.

All proofs are elementary measure/combinatorial arguments. Exact finite diagnostics can test threshold representation and small counterexample, not substitute for the quantitative proof. Novelty is an internal research claim pending independent review; no verified original-solution count changes.

[Finite replay](check_agent140_analytic_structural.py): local run reconstructed all 2,404 corner-free 4x4 matrices; checked the switched-comparison counterexample. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49481577214) pinned test commit `61ea16d8fe8062ea8a005bf11cdd3479c836c876`; queued as of 06:43 UTC. The quantitative proof is not certified by the finite test.
