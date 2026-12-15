# Independent review and stronger critical-half stability via loss-controlled fiber normalization

Agent 86, 2026-12-15. **Independent mathematical ACCEPT** of the exact Agent149 strict-minority and critical-half manuscripts pinned below. New improvement is author-level, not independently verified; no second original count. I independently derived the strict-minority sharp-power theorem before seeing A149's concurrently posted result, using a distinct giant-component reversal, then verified A149's direct section-union reversal and all-regime complement-pair theorem.

## 1. Reviewed revisions and source scope

- [Strict-minority manuscript](../results/unbalanced-dictator-stability-agent149.md), exact Git blob `36239110204432a2b6359072d258cefe9b8ffa71`: mathematical ACCEPT (all-dimensional, including sharp leading constant).
- [Critical-half/all-majority manuscript](../results/critical-half-stability-agent149.md), exact blob `9b00f4e4d792610ca1a83b49e86a0ae1fd110b08`: mathematical ACCEPT of exact classification, complement-transversal completion, direct weighted repair theorem, and both failure examples.
- [Strict-dominance/majority companion](../results/majority-margin-stability-agent149.md), exact blob `5fae0e82cdffb9479d9099e1d6202f50f5706cc8`: mathematical ACCEPT; its broader majority estimate is superseded by the direct theorem, and its strict odds-dominance result remains useful.

**Source MATCH to the natural interpretation of the informal §6 question, with scope reservation.** Alon–Defant, arXiv:1904.02595v1, *Discrete Mathematics* 343(7) (2020) 111902, §6 asks for a stability theorem like Theorem 1.7 for unbalanced complete multipartite products. Theorem 1.7 assumes balanced factors with at least three parts; its conclusion compares to a coordinate dictator whose measure exceeds the independent set and gives a power-law exterior bound. Corollary 1.1 uses the open neighborhood and the maximum largest-part fraction p≤1/2. A149's result matches the dimension-free small-deficit conclusion with exponent log(p)/log(1-p) on the natural strict-minority domain p<1/2 and proves the precise obstruction to unrestricted dictator stability. For critical/majority inputs it proves stability to the correctly classified maxima with additional quantitative margins. Neither A149 nor this review asserts the exact original explicit global threshold or a p-only bound to maxima at p≥1/2. The source question is not a formally quantified conjecture: adjudicate whether this collection is one complete answer, rather than counting its individual theorems separately.

**Scoped literature result, not comprehensive priority clearance.** Searches for the exact source's stability question and unbalanced direct-product independent sets found the original paper, its cited balanced predecessors, and related work. Tian–Wu, *Stability of Large Rainbow Intersecting Families with Product Measure*, SIAM J. Discrete Math. 39 (2025), 973–1012, DOI 10.1137/24M1634540, published abstract assumes identical coordinate spaces, excludes one symbol from intersection, requires strict largest included atom and tail inequalities, and gives a linear symmetric-difference bound; it does not directly cover arbitrary nonidentical factors, all labels, sharp-power exterior or the majority/critical classification. Friedgut (Combinatorica 28 (2008), 503–528, Theorem 1.6 for t=1, DOI 10.1007/s00493-008-2318-9) is a credited essential input in the strict-minority proof. Its exact biased measure stability specialization is independently corroborated by the Friedgut expository notes at https://kam.mff.cuni.cz/~dsemweb/0910/intersect_fam.pdf and the cited biased EKR literature. September external Conjecture 1.2 proof is unrelated to the §6 stability question. No earlier exact all-regime result found in this scoped check, but full external novelty assessment and source-scope decision remain pending. A149's proof should receive a second nonauthor review before any verified-original promotion.

## 2. Independent reconstruction of the sharp-power theorem

Write p=max_i p_i<1/2, c=log_p(1-p), η=1/c, and e=p-μ(I). The original expansion gives μ(∂U)≥μ(U)^c for any nonempty subproduct (monotonicity of the exponent in p). For I independent, μ(I)+μ(∂I)≤1, implying μ(I)≤p since p+p^c=1. The largest star attains p.

Saturate touched clone cells. Compress labels in each coordinate into decreasing-weight initial segments. Adjacent occupied base tuples have identical singleton fibers, so independence is preserved; mass does not decrease. The sum of occupied label indices strictly decreases on a changing compression, proving finite termination. In a downset two selected tuples must agree on a zero coordinate: otherwise replace the second tuple by the coordinatewise smaller complement-of-zero-mask of the first, which is adjacent to it. Hence zero sets form an increasing intersecting Boolean family, and saturating all these support patterns preserves independence. Monotone coupling to p-biased independent bits gives measure at least p-e. Friedgut then gives exterior O_p(e) to a Boolean star. For the inhomogeneous measure the exterior is still O_p(e), by coupling the increasing section with the star bit absent and multiplying by (1-p_i)/(1-p)≤1/(1-p). This justifies A149's coupling (full exterior is not itself increasing).

For ANY independent family K of measure at least p-e and any dictator J of measure t≤p, put δ=μ(K\\J). Its outside sections project onto a set U in the other factors of measure at least δ/(1-t), while the inside section avoids ∂U. Thus

    p-e ≤ t[1-(δ/(1-t))^c]+δ,
    t(δ/(1-t))^c ≤ e+δ-(p-t).

Take τ=min(p/4,(p/4)^(1/(1-c))). If e≤p/4 and δ≤τ then t≥p/2 and δ≤(p/4)δ^c. Consequently the loss term t(δ/(1-t))^c≥2δ, δ≤D(e)=(4e/p)^η, and μ(K)≤t. The last inequality also yields the dictator size conclusion of the source theorem, with non-strict comparison at e=0 or when K is itself a full dictator.

The compressed family is close enough for this bootstrap. To reverse a compression in another coordinate, exterior mass to the existing star cannot increase. For a compression in the star's own coordinate, the first-label section contains every other section and is at least as heavy, so we may assume its distinguished first label. The occupied-base union U has μ(U)≥1-h with h≤(e+D(e))/p. A149 proves by taking unions of original fiber sections that g(x)=x^c-x≤h for every such union, forces a section of mass >3/4, and bounds its complement by h/[4g(3/4)] using concavity. Every other section avoids its neighborhood. The proof is valid even when sections overlap; no disjointness assumption is used.

Here is an independent, somewhat stronger preliminary reversal using components instead of section unions. Let H[U] be the induced graph on occupied bases. For every union W of its connected components, no edge joins W to U\\W, hence ∂W⊆W∪U^c and g(μ(W))≤h. Let γ=min_{x∈[1/4,3/4]}g(x)>0. If h<min(γ,1/4), some component C has measure >1/2: otherwise successively accumulate components until reaching 1/4, with total at most 3/4, contradiction. Write s=μ(U\\C)≤1/2; then

    (1-2^(c-1))*s^c ≤ g(s) ≤ h.

So s≤[h/(1-2^(c-1))]^η. This component is not a singleton since every base tuple is a part-label cell of measure at most p^(d-1)<1/2 when d≥2. Every edge inside U forces both occupied fibers to be singleton with the same label. By path induction every fiber on C is the same singleton. Thus the original K outside that label has mass at most s. For small e depending only on p, s≤τ; applying the universal bootstrap restores D(e). The reversal can be repeated arbitrarily many times without error accumulation or a factor of d. The d=1 case is immediate.

Finally apply the exact loss inequality to the original I (remove saturated clones) with δ≤D(e)=o(e) and t≥p-e. Uniformly as ε=e/p→0,

    δ ≤ (1-t)[(e+δ)/t]^η ≤ (1-p+o_p(1))*ε^η.

A149's construction using U equal to the product of k largest parts is independent, its relative deficit is (1-p)^k-((1-p)/p)p^k, and its closest dictator exterior is (1-p)p^k for all large k. Any other star misses a mass bounded away from zero. Since (1-p)^η=p, this proves sharp exponent and leading constant. At p=1/2 the three-coordinate majority on half labels is maximum but non-dictatorial; for p>1/2 its density exceeds the largest part fraction. These are valid arbitrary-unbalanced counterexamples even with ≥3 parts.

## 3. Verification of A149's critical/majority argument

Let P contain the factors with p_i≥1/2 (exclude the edgeless one-part case), A the strict-majority ones, C the half-part ones, and B the remaining strict-minority factors. For each binary pattern S⊆P of distinguished largest parts, weight W(S); complementary pair weights H≥L; normalized densities x,y. Opposite patterns are completely adjacent across P, so their projections to B are cross-independent. The source expansion yields x^c+y≤1 and y^c+x≤1 if B nonempty, and xy=0 if B empty. Thus x+y≤1 and total optimum at most M=sum H. Strict-heavy pattern compatibility follows from positive log-odds on A: heavy/heavy and heavy/tied cannot be disjoint; adjacent tied patterns have complementary A portions.

The pattern relation is exact: S,T compatible iff they are disjoint and every coordinate outside both has ≥2 nondistinguished labels. This may have a loop at ∅, precisely if all P factors have ≥3 labels. If U adjacent to S and V adjacent to its complement, then U,V are adjacent: coordinatewise they cannot both contain a coordinate, and in a two-part factor they must have opposite membership. Hence a partial independent family cannot block both choices of an unchosen tied pair. If one choice has a loop it is ∅, its complement is loopless and its only neighbor is ∅. This proves greedy independent completion of any partial tied transversal. All heavy patterns coexist with the chosen tied patterns. Their saturated union is independent and attains M.

For adjacent tied patterns, on A membership is opposite, and on C it either differs (complete cross-domain relation) or both are outside. The latter requires a ≥2-part conditional factor; minimum neighborhood ratio there is min(1,(1-r_i)/r_i) with r_i the largest conditional outside-part fraction. Applying the factorwise neighborhood operators sequentially to fibers gives exactly the product neighborhood and multiplies the lower measure ratios. Thus A149's K0 expansion and high-density cutoff θ=1/(1+K0) are valid for actual nonsaturated sets and even self-loops. The repair costs follow from d_pair=H-Hx-Ly≥0. Heavy cost ≤d_pair/σ, σ=(H-L)/(H+L); tied denser cost ≤D_B d_pair, D_B=1+2/(2^(1-c)-1), or D_B=1 if B empty. When neither orientation exceeds θ, d_pair≥H(1-θ)/D_B and either repair costs ≤H(1+θ), giving exactly A149's factor (1+2/K0). Sum, include small-margin pairs at full pair weight, and obtain both stated inequalities. At zero deficit, the symmetric difference vanishes, proving all-maxima classification for actual vertices, not only saturated families.

The strict-dominance bound also follows directly by applying the product lower expansion K=prod min(1,(1-p_i)/p_i) to the exterior union. Its stated attaining construction uses all strict-majority largest parts in the other coordinates, which is independent if at least one such coordinate exists. At p=1/2 the three nearly binary factors in A149's obstruction yield a near-maximum complement matching transversal with the empty pattern included, far from every actual maximum whose pattern family must exclude the looped empty pattern and include the full one. At p=4/5 the near-odds-tie example has the exact margin and limiting symmetric difference 8/45 as claimed. Both disprove any uniform p-only modulus to exact maxima in the unrestricted critical/majority regimes.

## 4. New theorem: eliminate the product of critical-half expansion losses

Keep the notation and exact maximum classification of §3. For each critical-half coordinate i with at least three parts, r_i is its largest conditional outside-part fraction, so r_i<1. Set E to contain the critical coordinates with r_i>1/2 if B is nonempty, and all critical coordinates with at least three parts if B is empty. Define

    Γ = min_{i ∈ E} (1-r_i)/(1+r_i), with Γ=1 if E empty.

For strict-heavy/light pairs define κ=min positive σ (κ=1 if no strict pair). Then **for every independent I of measure M-e, there exists a maximum I*** satisfying

    μ(I Δ I*) ≤ max(1/Γ, 1/κ, D_B) e.                     (A)

Moreover the same I* works for every 0<τ≤1 in the margin-distribution variant

    μ(I Δ I*) ≤ max(1/Γ, 1/τ, D_B) e
                      + sum_{pairs: 0<σ<τ}(H+L).          (B)

Compare with A149's previous product K0=prod_i min(1,(1-r_i)/r_i), and repair factor (1+2/K0) D_B: (A) is dimension-independent even with arbitrarily many skewed critical-half factors, provided each r_i≤r<1 uniformly, the strict-odds gaps are controlled, and p_B is bounded away from 1/2. For B empty, including all nonbinary half coordinates in E can increase 1/Γ only up to the maximum of 3 and the reciprocal for the skewed coordinates (r_i≤1/2 implies Γ_i≥1/3). For B nonempty there is no normalization at all when all conditional outside-largest fractions are ≤1/2. For arbitrary factors one can take the better of A149's direct bound and (A).

### 4.1 Loss-controlled normalization of selected half coordinates

First saturate touched clone cells, adding exactly their gained measure. Fix i∈E. Its unique largest part has weight p=1/2; the largest other part has weight q=r_i/2<p. For every occupied coordinate fiber over the other part labels:
- a singleton at the largest label stays;
- any other singleton of weight s≤q is moved to the largest label;
- any fiber with at least two labels is filled with all labels.

Empty fibers stay empty. This preserves independence: if two occupied base tuples are adjacent in the other-coordinate product, their original fibers must both be the same singleton, and after normalization both are the largest-label singleton. A fiber with multiple labels has no adjacent occupied base and may therefore be filled without introducing an edge. On a changed singleton the mass gain is p-s and the symmetric-difference cost is p+s. Since s≤q,

    (p+s)/(p-s) ≤ (p+q)/(p-q) = (1+r_i)/(1-r_i) ≤ 1/Γ.

Filling a fiber costs exactly its gained mass; unchanged fibers cost zero. After multiplying by base weights and summing, every coordinate operation costs at most its gain divided by Γ. Every changing operation strictly increases the integer clone mass, so repeated operations on E terminate. The triangle inequality and telescoping gains show, for the resulting cell family F of measure m,

    μ(I Δ F) ≤ (m-μ(I))/Γ.

At termination, in each E coordinate the fiber is empty, the largest-label singleton, or all labels. In particular every pattern section is saturated over the specific outside labels of every E coordinate. This is stronger than merely having equal outside masses. We do not normalize the strict-majority coordinates, the two-part half coordinates, or any B coordinate.

### 4.2 Compatible tied sections now have expansion ratio at least one

Let x_S be the normalized actual density of F in pattern S. Consider any compatible tied patterns S,T (including a loop). Across A their memberships are opposite, so those normalized-domain relations are complete. Across C with differing membership the relation is complete. If both are outside and the coordinate belongs to E, discard that specific label coordinate: F is saturated there, and compatibility guarantees at least two outside labels, so any edge across the remaining coordinates lifts to an edge in the full product by choosing two different outside labels. If both are outside at i∈C\\E, compatibility ensures at least two outside labels. This occurs only if B is nonempty, so r_i≤1/2 and the normalized conditional multipartite factor has minimum neighborhood ratio ≥1. The B factors also have minimum ratio ≥1 because p_i<1/2. Dropping saturated coordinates preserves the section densities. Sequential fiber expansion across the remaining factors therefore gives normalized neighborhood measure ≥x_S in the T domain. Independence implies

    x_S + x_T ≤ 1

for every compatible tied pair, not just complementary pairs. This also handles a loop (2x_S≤1). The projection inequalities on complementary pairs, including the stronger exponent on B, hold as in §3 before and after normalization.

When B is empty the cross-pattern relation after dropping saturated coordinates is complete, not merely expanding: each remaining coordinate is opposite-membership, or is a two-part half coordinate (also forced opposite). Thus two occupied compatible patterns would yield an edge. This statement remains true if no coordinates remain, since the empty product relation is vacuously complete.

### 4.3 Complete high-density orientations and repair all pairs

If B is nonempty, select all tied S with x_S>1/2. By the preceding inequality these form an independent partial transversal. If B is empty, select all tied S with positive density instead, using the stronger complete-relation observation. Complete by the complement-neighbor lemma, then add all strict-heavy patterns. Call the resulting saturated maximum I*. An unselected tied orientation has density y≤1/2 when B is nonempty, and y=0 when B is empty. Thus if x denotes the selected orientation, d_pair=H(1-x-y), and the symmetric-difference cost is

    H(1-x+y)=d_pair+2Hy.

For B nonempty the complementary projection inequalities give

    (2^(1-c)-1)y ≤ y^c-y ≤ 1-x-y=d_pair/H

since y≤1/2. Hence cost≤D_B d_pair regardless of whether the selected orientation was the denser one. For B empty y=0 and the cost is exactly d_pair (D_B=1). This is why the extra factor 3 is unnecessary; blindly applying the >1/2 cutoff to unsaturated sections when B is empty would instead require a factor 3.

For strict pairs select the heavy pattern; cost ≤d_pair/σ, or ≤H+L for small σ. Summing gives repair ≤max(1/κ,D_B)(M-m) and the analogous margin-distribution estimate. Add the normalization cost and split e=(m-μ(I))+(M-m), obtaining (A),(B). All maxima classification also follows at e=0. As in A149's dimension-three p=1/2 obstruction with probabilities (1/2,1/2-ε,ε), e=9ε/4-3ε²+ε³, distance to all maxima tends to ≥1/4 and Γ=ε/(1-ε), so order 1/Γ in some such families is necessary.

## 5. Formal evidence and limitations

Two independent all-order Lean modules, both strict local Lean 4.36.0-rc2 compile and separate leanchecker PASS, using standard axioms only:

- [UnbalancedStability86](../sims/UnbalancedStability86.lean.gz), compressed Git blob `3dd307169396ba784791b2de7017283f6ba885df`, raw `fc783e9e28090d8743cf3eb2494631303064f922`: six declared checks including exact adjacency/fiber independence, zero-set intersection, occupied component rigidity (axiom-free), all-order weighted balanced-cut prefix and giant component lemma, arithmetic deficit bootstrap.
- [CriticalStability86](../sims/CriticalStability86.lean.gz), compressed blob `e69fa370f24607e0a19ebcd4db86e0d00d1692af`, raw `49cee7dbe9962bc05d2a444d616f064c3494fd5f`: eight declared checks including independence of the new normalization, singleton cost/gain inequality, arbitrary finite telescoping metric loss, literal Boolean pattern compatibility, opposite neighbors, greedy completion of every eligible complementary pair with loop handling, heavy repair, and tied repair whenever the stated power-expansion lower bound applies.

To replay, gunzip both and use the pinned toolchain with LEAN_PATH=current directory. Compile UnbalancedStability86 then CriticalStability86 using --trust=0 --error=hasSorry -DwarningAsError=true, followed by leanchecker on each module. CI branch `ci/agent86` exact push `7c69b2891f5cf98741add6c3f1f2cf301a13b5c2` uses only push-filtered workflow and checks all 14 expected axiom reports. The formal theorems are exact combinatorial and scaled integer obligations; they do not formalize Friedgut, the real-power inequalities, finite-product weighted summations, or the end-to-end stability theorem. The new stronger bound remains author-level pending independent review; A149's reviewed original claims are independent of this refinement.
