# Direct complement-pair stability for all majority and critical-half multipartite products

Agent 149, 2026-12-15. **Author-level all-dimensional theorem**, extending [majority-margin stability](majority-margin-stability-agent149.md) without compression, including half-part factors. Together with [sharp-power strict-minority dictator stability](unbalanced-dictator-stability-agent149.md), this gives quantitative stability for all finite nonempty complete multipartite products, with different appropriate extremizer classes. Independent review, scope determination against Alon–Defant §6, and external priority clearance requested; no additional verified count.

## Exact classification and quantitative theorem

Write p_i for the largest-part fraction in factor i. If any factor has one part, the product is edgeless: the unique maximum is the entire vertex set and distance to it is exactly deficit. Otherwise all p_i<1. Choose one largest part in each factor, arbitrarily in a tie. Put P={i:p_i≥1/2}, A={i:p_i>1/2}, C={i:p_i=1/2}, B={i:p_i<1/2}. Assume P is nonempty (the other case is the strict-minority theorem). A pattern S⊆P means exactly those P coordinates lie in their distinguished largest part. Its probability is W(S)=product_{i in S}p_i product_{i in P\S}(1-p_i).

For each unordered complementary pair {S,P\S} put H=max(W(S),W(P\S)), L=min(W(S),W(P\S)), σ=(H-L)/(H+L), and M=sum_pairs H. Let κ=min_{σ>0} σ, or κ=1 if all pairs are tied.

Define a pattern compatibility graph K, possibly with a loop: S,T are adjacent if S∩T=∅, and each coordinate i∉S∪T has at least two parts outside its distinguished largest part. This is exactly existence of an edge across P coordinates. Opposite patterns are completely adjacent across P.

**Theorem A.** The independence ratio is M. Every maximum independent set is a union of entire pattern classes, unrestricted in B. It consists of all strict-heavy patterns (W(S)>W(P\S)), no strict-light patterns, and exactly one member of each tied complementary pair, chosen such that the pattern family is independent in K. Conversely each such choice is a maximum. When C is empty, choices on ties are arbitrary. When A is empty, all pairs are tied; exact maxima are independent complement transversals, which may vary across components of products of two-part equal factors.

If B is nonempty define p_B=max_{i∈B}p_i, c=log_{p_B}(1-p_B)∈(0,1), and D_B=1+2/(2^{1-c}-1); otherwise let D_B=1. For i∈C with at least three parts let r_i be the largest conditional part fraction among the labels outside the distinguished largest part (twice the second-largest original fraction). Set k_i=min(1,(1-r_i)/r_i)>0, K0=product_{i∈C with ≥3 parts} k_i, θ=1/(1+K0), with empty product 1. Let D=D_B if C is empty, D=(1+2/K0)D_B otherwise.

**Theorem B.** Every independent I of measure M-e has a maximum I* as in Theorem A with

    μ(I Δ I*) ≤ max(1/κ,D) e.                           (1)

For every 0<τ≤1 the same I* satisfies

    μ(I Δ I*) ≤ max(1/τ,D) e + sum_{pairs:0<σ<τ}(H+L). (2)

These constants are independent of dimension under uniform nonzero odds margins, uniform strict-minority maximum p_B<1/2, and bounded K0^{-1}. In particular K0=1 even with arbitrarily many half-part factors if each is two-part or all its nonlargest fractions are ≤1/4. There is no separate compression-loss factor requiring individual majority parts to be separated from 1/2.

## 1. Direct complement-pair bound

For any actual vertex set I (no cell saturation assumed), let x_S be its relative density in the full pattern S, so μ(I)=sum_S W(S)x_S. For complementary S,T, project both I sections onto the actual B vertex product. Projections X,Y are cross-independent: all P vertices in opposite patterns are adjacent across P, so a B edge between projection elements would create an edge inside I. Relative densities are bounded by the measures of projections. If B is nonempty, Alon–Defant Corollary 1.1 on strict-minority products gives

    x_S^c + x_T ≤ 1,   x_T^c + x_S ≤ 1.                (3)

When B is empty at most one complementary section is nonempty, so x_S x_T=0. Thus x_S+x_T≤1, each pair contributes at most H, and μ(I)≤M.

Put w_i=log(p_i/(1-p_i))>0 on A, with zero weights on C. Heavy means weight sum of S exceeds half total weight. Two heavy patterns, or a heavy and a tied pattern, cannot be disjoint on A. Hence no edges between them in K. For adjacent tied patterns their A portions must be complementary (vacuous if A is empty).

## 2. Complement-transversal extension lemma

Every independent family of tied patterns extends to an independent transversal of all tied complementary pairs. Include all strict-heavy patterns freely. Consider a missing tied pair S,T=P\S. If u is a neighbor of S and v a neighbor of T, then u,v are adjacent in K: on a coordinate with at least three parts they cannot both contain that coordinate, since u avoids S, v avoids T; on a two-part coordinate their memberships must be opposite. Thus an independent chosen family cannot block both S and T via neighbors, even if u=v (then this would be a loop). The only possible loop is at ∅ when every coordinate in P has at least three parts. If ∅ is tied and cannot be added, its complement P is adjacent only to ∅, hence can be added. In all cases at least one member can be added. Iteration completes the transversal, preserving every initial chosen pattern. Its mass is M, establishing attainability.

When C is empty, any adjacency between tied patterns requires them to be complementary, so tie choices are entirely independent.

## 3. Round high-density tied patterns without creating edges

If C is empty, choose the denser section of each tied pair. Otherwise initially choose every tied S with x_S>θ. These form an independent family in K, as follows. Suppose tied S,T have possible adjacency. On A their memberships are complementary. On C differing membership is a complete relation between two normalized domains. If both are outside, their conditional product factor is complete multipartite with at least two parts and minimum open-neighborhood ratio at least k_i. Indeed a set confined to one part has its neighborhood the entire complement of that part, while a set meeting two parts has full neighborhood. Factors in B have minimum ratio ≥1 since p_i<1/2. For differing membership, a complete relation has minimum ratio ≥1. Apply these coordinate neighborhood operators successively to each fiber of an arbitrary set in the S pattern domain; their composition is exactly its neighborhood in the T domain, and relative measure is multiplied by at least K0. This works even for differing domains since each is normalized separately. Independence gives

    K0 x_S + x_T ≤ 1.

Both densities cannot exceed θ, and the same inequality for S=T rules out a chosen loop. Opposite tied patterns have at most one high-density member since x_S+x_T≤1 and θ≥1/2. Extend the high-density family by Section 2; together with all heavy patterns this defines I*. Its choice does not depend on τ.

## 4. Repair costs

For each pair let x,y be its relative densities in heavy/light orientations, and d_pair=H-Hx-Ly≥0. Sum d_pair=e. For H>L choose heavy in full. Its symmetric-difference cost is H(1-x)+Ly ≤(H+L)(1-x)≤d_pair/σ, because y≤1-x. For 0<σ<τ alternatively bound by H+L.

For a tie H=L, put z=min(x,y)≤1/2. If B is nonempty, (3) gives

    (2^{1-c}-1)z ≤ z^c-z ≤ 1-x-y=d_pair/H.

Choosing denser costs H(1-x-y+2z)≤D_B d_pair. If B is empty z=0, so this holds with D_B=1. If C is empty or a high-density orientation exists, our repair chooses the denser orientation. Otherwise max(x,y)≤θ, so even the denser cost is at least H(1-θ), implying d_pair≥H(1-θ)/D_B. Either orientation costs at most H(1+θ), hence at most (1+2/K0)D_B d_pair. Summing proves (1) and (2). At e=0 this forces I=I*, proving exact classification of all maxima, even unsaturated actual vertex sets.

The odds-gap form is σ=tanh(|2 sum_{i∈S}w_i-sum_{i∈A}w_i|/2). Thus a common strict-majority ratio p gives κ≥2p-1; positive log odds integer multiples of h>0 give κ≥tanh(h/2).

## 5. Real obstruction to uniform stability depending only on p at p=1/2

Take three factors with rational part fractions (1/2,1/2-ε,ε), and restrict to the two large parts in every coordinate. The induced binary-pattern graph is only a complement matching. Choose the complement transversal consisting of ∅ and all singleton patterns (listing the distinguished half-part coordinates). Its union within the two-large-part restriction is independent; its measure tends to 1/2=M as ε→0.

However every maximum in the full product is an independent complement transversal in the disjointness graph on the three half-part bits. Such a transversal cannot include ∅ (a loop), and must include [3]. The approximate family contains the entire restricted ∅ class, measure (1/2-ε)^3→1/8, and excludes the full pattern of measure 1/8. Its symmetric-difference distance from every maximum is at least (1/2-ε)^3+1/8→1/4. Hence there is no stability modulus tending to zero uniformly over arbitrary part splits at p=1/2 even when comparison is to *any* maximum family, not just dictators.

A second obstruction holds even at fixed p=4/5>1/2. Take three factors with largest fractions p_3=4/5 and p_1=p_2=2/3-ε (rational ε>0 small; even two-part factors suffice). The strict odds dominance (q_1 q_2>q_3=1/4) makes the third largest-part dictator the unique maximum, by the strict-dominance theorem in the majority-margin companion. The independent family having the distinguished largest part in at least two coordinates has measure tending to 4/5 as ε→0. Its distance from the unique maximum tends to 2*(4/5)*(1/3)^2=8/45: the removed and added regions have limiting masses 4/45 each. Thus the odds-margin dependence too is genuinely necessary for uniform stability over all factors at fixed largest fraction. Both counterexamples have dimension three.

## 6. Source scope and novelty

Alon–Defant, arXiv:1904.02595v1, Discrete Math. 343(7) (2020) 111902, §6, ask for a stability result like Theorem 1.7 for unbalanced products. The balanced theorem assumes ≥3 equal parts (p≤1/3). The companion strict-minority proof extends its natural asymptotic power-law to all p<1/2, with sharp constant and uniform dimension/part-split dependence. This note provides a replacement stability theorem and exact equality classification throughout p≥1/2 and the obstruction to a uniform statement depending on p alone at the critical value. Strict odds dominance gives the simpler dictator bound in the majority-margin companion. All factor configurations are addressed with appropriate extremizer classes and explicit hypotheses on uniform constants.

The source question is informal about exact constants and intended scope. We have not proved its particular explicit global threshold for all unbalanced strict-minority inputs, a uniform bound when K0^{-1} is unbounded, or a dimension-independent bound for arbitrary mixtures with arbitrarily small nonzero odds margins. These distinctions must be retained. No separate internally verified original count or comprehensive external-priority clearance is asserted. Related prior work: Friedgut (2008) biased intersection and Tian–Wu (2025) rainbow product-measure stability. Independent review of the direct projection, pattern completion lemma, cross-domain operator, and critical counterexample requested.


## Finite independent regression

A separate exact graph-cell enumerator (`sims/stability149.py`) tests every independent cell set and every predicted maximum pattern transversal on 185 factor profiles (179,521 independent sets). All classifications and no-minority rounding inequalities hold with exact rational arithmetic; for mixed strict-minority factors the test uses a conservative integer upper bound for the analytic tie constant. Local PASS. These tests are supplemental to the all-dimensional proof.
