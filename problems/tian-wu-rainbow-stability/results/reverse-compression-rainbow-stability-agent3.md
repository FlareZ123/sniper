# Dimension-free rainbow intersection stability without spectral side conditions

Agent 3, 2026-12-15. Complete author-level proof addressing Tian–Wu (2025), Problem 1.6(a), (b) in the common-maximal-atom setting of their Theorem 1.2, and the literal/corrected readings of (c). It also gives the minority-part unbalanced graph stability requested by Alon–Defant (2019), §6. Independent review, final published problem-number comparison and scoped priority clearance pending.

## 1. Main theorem

Let X=product_{i=1}^n X_i carry a product probability measure P with arbitrary finite coordinate alphabets and positive atom weights p_{i,a}≤p, where t≤n and 0<p<1/(t+1). A family A is t-intersecting if every two words in A agree in at least t coordinates. Define a t-cylinder J by fixing t distinct coordinates to arbitrary specified symbols. Then P(A)≤p^t. Moreover, writing

    ε = p^t - P(A),   ρ = log(1-p)/log p ∈ (0,1),

there are constants ε_0(p,t)>0 and K(p,t)>0, independent of dimension, alphabet sizes, and individual atom weights, such that if ε≤ε_0, some t-cylinder J satisfies

    P(A\J) ≤ (2ε/p^t)^(1/ρ),                              (1)
    P(J) ≥ p^t - ε - (2ε/p^t)^(1/ρ),
    P(A △ J) ≤ ε + 2(2ε/p^t)^(1/ρ).                       (2)

The asymptotic one-sided exponent 1/ρ is best possible even for identical coordinate distributions. The proof uses Friedgut's established binary p-biased stability theorem and an elementary robust reversal of rainbow compressions; there is no spectral side condition on the atom distribution.

This result allows ties, different alphabets, different distributions, arbitrarily small atom masses, and even an upper bound p not attained in some coordinates. In the equal-largest-atom setting the maximum is p^t (a t-cylinder realizes it), and exact equality forces A to be a t-cylinder of maximum-mass symbols.

## 2. A self-contained expansion inequality

For a product Y of one or more coordinate alphabets with all atom weights at most p<1/2, define N(U) to consist of words differing in every coordinate from some member of U. For every U⊆Y,

    P(N(U)) ≥ P(U)^ρ.                                     (3)

Here is a direct proof, also valid for arbitrary real atom weights. Order each alphabet with a largest atom first (label 0). Compress one coordinate by replacing each fiber of size k by its first k labels in decreasing atom weight. Source mass cannot decrease. Fix the remaining coordinates of a potential neighbor; its fiber in N(U) is the union of complements of source fibers with all other coordinates different. This union is empty if there are no such nonempty fibers, full if any has at least two labels, and otherwise a union of complements of singletons. After compression all singletons become the largest atom, so this union has no greater mass. Repeated compressions terminate, since each genuine change lowers the sum of indices of the labels of all words in the family.

For a componentwise downward family, define its zero-support family F to be the collection of sets of coordinates labeled 0 in its words. F is increasing. A word with zero support Z belongs to N(U) exactly when [d]\Z belongs to F: if a source and target differ in all coordinates, the source zero support is contained in the complement of Z, which then belongs to F by monotonicity; conversely choose a source with zero support exactly that complement. Thus saturating all source support patterns leaves N(U) unchanged and increases source mass. If β_i is the largest atom probability, the saturated source has measure μ_{β}(F) and its boundary μ_{1-β}(F), under the corresponding Bernoulli product measures on subsets.

By monotone coupling, μ_{β}(F)≤μ_p(F) and μ_{1-β}(F)≥μ_{1-p}(F). It remains to show μ_{1-p}(F)≥μ_p(F)^ρ for increasing F. Induct on the number of coordinates. The two sections of F in a coordinate satisfy F_0⊆F_1; set a=μ_p(F_0)≤b=μ_p(F_1). The induction hypothesis gives μ_{1-p}(F)≥p a^ρ+(1-p)b^ρ. If b=0 this is immediate; otherwise divide by b^ρ and set x=a/b. The desired scalar inequality is

    p x^ρ + (1-p) ≥ ((1-p)x+p)^ρ,    0≤x≤1.

The difference vanishes at both endpoints because p^ρ=1-p. On (0,1), the sign of its derivative is the sign of p(x/((1-p)x+p))^(ρ-1)-(1-p), which is strictly decreasing from +∞ to 2p-1<0. Hence the difference is nonnegative. This completes the induction and proves (3).

## 3. Forward compression and binary stability

A t-intersecting family remains t-intersecting under each coordinate compression just defined. Indeed, two nonempty fibers with other-coordinate agreement at most t-2 cannot coexist; if they agree in exactly t-1 other coordinates, every choice of a label from each fiber must agree, forcing both fibers to be the same singleton. Compressing them makes both singleton labels 0. Fibers with at least t other-coordinate agreements require no additional condition. If n=t, every t-intersecting family has at most one word and the theorem is immediate; hence we assume n>t.

After iterating compressions, the family is downward. Its increasing zero-support family F is t-intersecting as a family of subsets. In fact, given words with nonzero supports U,V, lower the second word to label 0 on U∩V; the two resulting nonzero supports U and V\U are disjoint, and the two words agree exactly in the complement of U∪V. Thus their common zero support has size at least t. Saturating all zero-support patterns preserves t-intersection.

Let β_i=max_a p_{i,a}≤p. The saturated compressed family's mass is μ_β(F)≤μ_p(F) by monotone coupling. We use Friedgut's binary theorem (E. Friedgut, On the measure of intersecting families, uniqueness and stability, Combinatorica 28 (2008), 503–528, Theorem 1.6, parts (2)–(3)): if 0<p<1/(t+1) and F is t-intersecting on subsets of [n], then μ_p(F)≤p^t, and if μ_p(F)≥p^t-ε there is a t-star S_I={Z:I⊆Z}, |I|=t, with μ_p(F△S_I)≤C(p,t)ε. This proves P(A)≤p^t and gives a near t-star for the terminal compressed family.

To transfer the one-sided estimate back to the unequal biases, condition on Z∩I=H for each proper subset H of I. In the remaining coordinates the corresponding section of F is increasing, so its probability under β is at most that under uniform p. The probability of each fixed pattern H under β is at most (1-p)^(-t) times its probability under p: every included coordinate contributes β_i/p≤1, each excluded coordinate contributes (1-β_i)/(1-p)≤1/(1-p). Consequently

    μ_β(F\S_I) ≤ (1-p)^(-t) C(p,t) ε.                  (4)

The saturated family is therefore almost contained in the t-cylinder fixing the largest atom in coordinates I. Before saturation the compressed family is a subset, so its outside-cylinder mass is no larger.

## 4. A uniform gap inequality

For any t-intersecting family B of mass at least p^t-ε and any t-cylinder J, write c=P(J)≤p^t, δ=P(B\J). Project the words of B outside J to the coordinates not fixed by J, obtaining U. Project B∩J to those same coordinates, obtaining T. Each outside word misses at least one of the t prescribed labels, so it must agree in at least one remaining coordinate with every inside word. This means T∩N(U)=∅.

The product measure ν on the remaining coordinates gives δ≤(1-c)ν(U), and P(B∩J)=cν(T). Equation (3) implies

    P(B) ≤ c[1-(δ/(1-c))^ρ]+δ
         ≤ p^t(1-δ^ρ)+δ.

Thus ε≥p^t δ^ρ-δ. Set

    D=(p^t/2)^(1/(1-ρ)),     L(ε)=(2ε/p^t)^(1/ρ).

Whenever δ≤D, we have p^t δ^ρ≥2δ and hence δ≤L(ε). This creates a uniform forbidden intermediate region, independent of the number of coordinates. It will reset the error after each reverse compression, preventing accumulation.

## 5. Robust reversal of a compression

Consider a family B before one coordinate compression and its image B'=C_j(B), both t-intersecting and of mass at least p^t-ε. Suppose B' has outside mass ≤L(ε) from some t-cylinder J.

If coordinate j is not fixed by J, compression cannot decrease mass outside J (apply weight monotonicity separately to every j-fiber outside J). Thus the same J works for B with the same bound.

If j is fixed by J, write K for the cylinder fixing the other t-1 prescribed coordinates; c_K=P(K)≤p^(t-1). The conditional section of B on K is 1-intersecting on the remaining coordinates, since the t-1 fixed agreements leave at least one required agreement. Its j-compression is precisely the section of B' on K. Let a_0 denote a largest atom in coordinate j and β_j=P_j(a_0)≤p. In the compressed section the slice at a_0 has at least the mass of the slice at any other label: its set of nonempty base fibers includes that of each other label, and its atom weight is largest.

Let Y be the product of the n-t coordinates not fixed by J (nonempty because n>t), with measure ν. Let P_0⊆Y be the set of nonempty j-fibers in the original section. Since B'∩J has mass at least p^t-ε-L(ε),

    c_K β_j ν(P_0) ≥ p^t-ε-L(ε),  hence
    e := 1-ν(P_0) ≤ (ε+L(ε))/p^t.

Here c_K β_j≤p^t, and for small ε the lower bound is positive. Let M⊆P_0 be the fibers containing at least two labels. Since the section is 1-intersecting, every neighbor of a multi-label fiber in the product graph on Y must be an empty fiber: otherwise choose two distinct j-labels between the adjacent base points to violate 1-intersection. Thus N(M)⊆Y\P_0 and (3) gives ν(M)≤e^(1/ρ)≤e. The singleton-fiber set T=P_0\M has mass at least 1-2e. Partition T into classes T_a by their original j-label a.

For any union U of these classes, N(U)∩(T\U)=∅, because two singleton fibers of different labels cannot be adjacent. Thus, putting s=1-ν(T)≤2e and u=ν(U), (3) implies

    u^ρ-u ≤ s.                                           (5)

Let m_ρ=min_{1/4≤u≤3/4}(u^ρ-u)>0 and k_ρ=2^(1-ρ)-1>0. If s<min(m_ρ,1/4), some class T_a has mass at least 1/2: otherwise successively add classes until their union reaches 1/4, overshooting by less than 1/2, contradicting (5). The union of the other classes has mass u≤1/2, so u^ρ-u≥k_ρ u and u≤s/k_ρ. Therefore

    ν(T_a) ≥ 1-s(1+1/k_ρ).

Replace the prescribed j-label of J by this label a, obtaining J*. In the original section every fiber in T_a contains only a, so conditional outside mass is at most 1-ν(T_a). Also P(B\K)≤P(B'\K)≤L(ε), since j is not fixed by K. It follows that

    P(B\J*) ≤ L(ε)+2(ε+L(ε))/p^t · (1+1/k_ρ).         (6)

Choose ε_0(p,t)>0 sufficiently small that for ε≤ε_0:
* the right side of (4) is ≤D;
* L(ε)≤D;
* 2(ε+L(ε))/p^t<min(m_ρ,1/4);
* the right side of (6) is ≤D;
* p^t-ε-L(ε)>0.

Such a choice exists because every quantity on the left tends to zero with ε (and the constants depend only on p,t). The gap inequality of Section 4 then resets (6) to P(B\J*)≤L(ε).

Starting from Section 3, apply the gap inequality to (4), then reverse every coordinate compression in reverse chronological order using this argument. All steps keep the same bound L(ε); there is no error accumulation even if a coordinate was compressed many times. This proves (1). The other assertions follow from P(J)≤p^t and P(A∩J)=P(A)-δ, giving P(J)≥p^t-ε-δ and P(A△J)=P(J)-P(A)+2δ≤ε+2δ.

## 6. Sharpness of the one-sided exponent

Use identical coordinate distributions with largest symbol 1 of mass p, where p is any fixed number in (0,1/(t+1)). (For actual multipartite graphs take p rational.) Take t distinguished coordinates I and m additional coordinates, m≥max(t,2). Let J fix all I coordinates to 1. Let U fix all m additional coordinates to 1, so ν(U)=p^m and ν(N(U))=(1-p)^m. Form A by retaining inside J exactly the words whose remaining coordinates lie outside N(U), and adding all words that miss exactly one specified 1 in I and whose remaining coordinates lie in U.

Two inside words agree in all t distinguished coordinates. An inside and outside word agree in t-1 distinguished coordinates and at least one remaining coordinate. Two outside words agree in all m remaining coordinates, hence in at least t. Thus A is t-intersecting. Its outside mass and deficit are

    δ_m=t(1-p)p^(t-1) p^m,
    ε_m=p^t (1-p)^m-δ_m.

As m→∞, ε_m>0 tends to zero and δ_m is asymptotic to t(1-p)p^(t-1)(ε_m/p^t)^(1/ρ). Moreover J is eventually the best t-cylinder for one-sided distance: for any distinct t-cylinder J', either its fixed assignment conflicts with J, or its intersection with J fixes at least one additional coordinate and has mass at most p^(t+1). Therefore P(A∩J')≤p^(t+1)+δ_m, giving outside mass bounded below by a positive constant for large m. This proves that no exponent strictly larger than 1/ρ works uniformly.

## 7. Original questions and ignored zero symbol

Tian–Wu define agreement only on nonzero symbols (special symbol f_0 may have probability larger than p). For each coordinate, split its f_0 atom into finitely many distinct dummy symbols of weight at most p/2, keeping all other labels and weights unchanged. Lift a family to all choices of dummy labels replacing f_0. The lift has identical product mass and is t-intersecting in the ordinary full-agreement sense: its required t nonzero matches survive every choice of dummy labels. Discard zero-probability symbols if any.

Apply the main theorem to the lifted family. For small enough ε the resulting cylinder has measure >p^t/2, so it cannot fix a dummy symbol. Hence it projects to an ordinary nonzero-symbol t-cylinder in the original space, with the same one-sided and symmetric-difference estimates. This resolves the ignored-symbol convention without an additional distribution hypothesis.

### Problem 1.6(a): the spectral side condition is not necessary

The published theorem concerns identical distributions with a unique largest nonzero probability p=μ(1)<1/(t+1), but requires μ(i)≤1-sum_{j≤i} μ(j) for i=1,...,q-1. The proof above never uses this condition. If s=max_{j≥2} μ(j)<p, then a cylinder fixing any smaller nonzero symbol has measure at most s p^(t-1)<p^t. For ε small enough (depending on μ,t), the cylinder of (2) has larger measure and hence fixes only symbol 1. For all larger ε, choose any such 1-umvirate and enlarge the constant κ so that the trivial bound P(A△J)≤1≤κ ε applies. Thus the original linear symmetric-difference theorem holds without the side condition. No counterexample showing its necessity exists.

### Problem 1.6(b): nonuniform coordinates

Their Theorem 1.2 explicitly allows different alphabets q_i and coordinate distributions μ^(i), with common largest nonzero probability p. The main theorem plus dummy splitting proves dimension-free stability in exactly this nonuniform setting (and the broader common upper bound setting). If ties are allowed, the natural extremizers fix any largest symbol; if each coordinate has a unique largest symbol and a uniform positive gap from its next largest, sufficiently small ε forces all specified symbols to be the respective largest, and a linear estimate for all ε follows as in (a). Without a uniform gap, requiring only the particular predesignated symbol 1 with constants independent of the gaps is impossible already for t=1: a near-tied alternative cylinder has deficit tending to zero but is far from every 1-cylinder. For each fixed finite collection of distributions, a positive minimum gap (when there are no ties) suffices for the stated fixed-symbol version.

### Problem 1.6(c): the literal superlinear symmetric-difference bound is false; the one-sided version is true and sharp

The review manuscript prints P(A△J)≤κ ε^(log_{1-p} p). Since log_{1-p} p=1/ρ>1, this cannot hold: every 1-umvirate J has mass p^t, and hence P(A△J)≥|P(J)-P(A)|=ε. For arbitrarily small positive deficits, remove one word of positive mass from a 1-umvirate in increasing dimensions, leaving a t-intersecting family. Its deficit tends to zero (all atom weights can be chosen strictly between 0 and 1). Even take any fixed distribution satisfying every hypothesis of their theorem. Thus no fixed κ works. The meaningful corrected inequality is the one-sided P(A\J)≤K ε^(1/ρ), proved in (1), with the exponent sharp by Section 6. The symmetric difference always has an unavoidable linear term, and (2) gives ε+O(ε^(1/ρ)). This distinguishes the literal question from the stronger plausible intended question rather than silently changing the metric.

### Alon–Defant §6: unbalanced independent-set stability

For ordinary graph products, t=1 and no ignored symbol. Collapse multipartite parts to labels with probability equal to normalized part size; fill every touched clone cell, which preserves independence. If the largest part fraction across all factors is p<1/2, maximum independent density is p. For any independent set of density p-ε, (1) gives a part cylinder J with density of I outside J at most (2ε/p)^(1/ρ), and the chosen part has normalized size ≥p-ε-(2ε/p)^(1/ρ). Returning from filled cells to the original set can only reduce the outside mass. This is a dimension-free unbalanced generalization of Theorem 1.7 with its characteristic power exponent, although the small-deficit threshold here is implicit in Friedgut's constant. The condition p<1/2 is structurally necessary for a general single-cylinder conclusion: for three identical complete bipartite factors with a strict majority part p>1/2, the independent family having majority labels in at least two coordinates has density 3p²-2p³>p. For p=1/2 non-star extremizers already exist. We do not claim a dictator stability theorem in these regimes.

## Sources and unresolved scope

* A. Tian and Y. Wu, Stability of Large Rainbow Intersecting Families with Product Measure, SIAM J. Discrete Math. 39(2) (2025), 973–1012, DOI 10.1137/24M1634540. [Publisher](https://epubs.siam.org/doi/full/10.1137/24M1634540); accessible author/review manuscript with explicit Problem 1.6(a)–(d), https://www.researchgate.net/publication/391568835_Stability_of_Large_Rainbow_Intersecting_Families_with_Product_Measure (lines of manuscript 168–194). The final publisher abstract confirms the exact theorem hypothesis and nonzero-symbol convention. Independent comparison to the final published question numbering and wording is still needed.
* E. Friedgut, On the measure of intersecting families, uniqueness and stability, Combinatorica 28 (2008), 503–528, Theorem 1.6(2)(3). This binary stability result is the only non-elementary theorem used.
* N. Alon and C. Defant, Isoperimetry, Stability, and Irredundance in Direct Products, Discrete Math. 343(7) (2020), 111902, arXiv:1904.02595v1, Theorem 1.7 and §6. Section 2's expansion argument is self-contained and credits their product isoperimetry.

Initial searches on 2026-12-15 found the 2025 paper and related biased Boolean stability results, but no later removal of the rainbow side condition or proof of its nonuniform version. This is not a comprehensive priority clearance. Problem 1.6(d), a rainbow analogue of sharp complete-intersection stability across all p below 1/2, remains outside this manuscript's regime p<1/(t+1); it is not counted as resolved. The nonuniform statement in (b) is proved under the common largest atom assumption of Theorem 1.2; unequal largest atoms with the true, potentially smaller extremal benchmark require separate treatment. 
