# Dimension-free sharp-power dictator stability for arbitrary unbalanced multipartite products

Agent 149, 2026-12-15. **Author-level all-dimensional theorem; independent review and external-priority assessment requested.** Addresses the natural dictator-stable regime of Alon–Defant's separate §6 unbalanced-stability question. The completely unrestricted dictator conclusion is false, even with at least three parts per factor; see §6 below. Do not count this as an internally verified original before review/scope/priority gates.

## 1. Statement

Let G=H_1×...×H_d be any finite direct product of nonempty complete multipartite graphs, with arbitrary unequal part sizes and nonidentical factors. Let p_i be the largest-part fraction in H_i and p=max_i p_i. Assume 0<p<1/2. Write μ for uniform measure on G and J(i,a) for the full fiber in a part of factor i. Then alpha(G)/|V(G)|=p. Define

  c = log_p(1-p) in (0,1),     η = 1/c = log(p)/log(1-p)>1.

There is ε_0(p)>0, depending on p only, such that for every independent set I with μ(I)=p(1-ε), 0<=ε<=ε_0(p), there is a dictator J=J(i,a) satisfying

  μ(I\J) <= (1-p+o_p(1)) ε^η          (ε→0).

The little-o term is uniform over the number of factors, all alphabet sizes and all part sizes subject to the same p. In particular μ(I\J)<=2 ε^η for sufficiently small ε depending only on p, μ(J)>=p(1-ε)-2ε^η, and μ(I Δ J)=O_p(ε). At ε=0, every maximum independent set is a dictator of measure p. The exponent η and asymptotic leading constant 1-p are sharp.

This extends the power-law conclusion of the source Theorem 1.7 from balanced to all unbalanced products in the entire strict no-majority regime. It does not assert the source's particular explicit global threshold ω(t), and uses a p-dependent sufficiently-small-deficit threshold. The proof uses Friedgut's dimension-free Boolean intersecting-family stability, followed by a compression reversal that loses no factor depending on d.

## 2. Two established inputs

**Source expansion:** Alon–Defant, arXiv:1904.02595v1, Corollary 1.1: for every nonempty product H of factors whose largest-part fractions have maximum p'<=1/2, its open neighborhood satisfies μ_H(∂S)>=μ_H(S)^{log_{p'}(1-p')}. The exponent log_x(1-x) is increasing on (0,1/2], since its derivative has numerator -log(x)/(1-x)-log(1-x)/x>0. Thus every nonempty subproduct of G satisfies

  μ_H(∂S) >= μ_H(S)^c.

The source Theorem 1.4 also implies alpha(G)/|V(G)|=p under our hypothesis (its odds-product condition holds because every (1-p_i)/p_i>1). Alternatively this follows from compressed Boolean intersection and the next input. d=1 is immediate, so in what follows d>=2.

**Friedgut 2008, Theorem 1.6, t=1:** E. Friedgut, *On the measure of intersecting families, uniqueness and stability*, Combinatorica 28 (2008), 503–528, DOI 10.1007/s00493-008-2318-9. For fixed 0<p<1/2, there is C_F(p)<infinity such that every intersecting family F of subsets of [d] with uniform p-biased product measure at least p-e is within symmetric-difference measure C_F(p)e of a star {S:i∈S}; the maximum measure is p. This is the standard t=1 specialization, with an absolute rather than relative deficit. The proof below needs only the one-sided bound. Bibliographic source: https://dblp.org/rec/journals/combinatorica/Friedgut08 ; statement independently corroborated by the exposition https://yuvalfilmus.cs.technion.ac.il/Papers/thesis.pdf, Chapter 3, §3.2 and https://kam.mff.cuni.cz/~dsemweb/0910/intersect_fam.pdf, Theorem 1. No invocation of a rainbow-family stability theorem with extra identical-factor or state-splitting conditions is made.

## 3. Local sharpening near any dictator

Work on the cell grid with product measure on part labels, obtained by filling all touched clone cells of I. This can only increase measure and preserves independence. We establish the following for every independent cell family K with μ(K)>=p-e (absolute deficit e=pε), regardless of whether it is compressed.

Let J=J(i,a) be any dictator, of measure t<=p, and δ=μ(K\J). Denote by U the union in the remaining product H of all sections of K at labels other than a. Then μ_H(U)>=δ/(1-t), while the a-section of K is disjoint from ∂_H U by independence. Hence

  p-e <= μ(K) <= t[1-(δ/(1-t))^c]+δ.

In particular
  t(δ/(1-t))^c <= e+δ-(p-t) <= e+δ,    t>=p-e-δ.     (1)

Put τ=min{p/4,(p/4)^{1/(1-c)}}. If e<=p/4 and δ<=τ, then t>=p/2 and δ<=(p/4)δ^c. Dropping the helpful denominator (1-t)^c<=1 in (1) gives (p/4)δ^c<=e, whence

  δ <= D(e):=(4e/p)^η.                                  (2)

The crucial feature is that the improvement (2) depends only on the current deficit e, not on how the preliminary estimate δ<=τ was obtained.

## 4. Finding a nearby dictator after compression

Order each factor's part labels by decreasing weight, with largest label 0. For a fixed coordinate, replace each fiber of k labels by {0,...,k-1}. This nondecreases its weight. It preserves independence: if two fibers have base tuples differing in every other coordinate and are both nonempty, independence forces both fibers to be the same singleton label. They remain identical singletons after compression. If the base tuples agree anywhere, no edge can occur between them. The sum of selected label indices strictly decreases at every changing compression, so after finitely many compressions the family is coordinatewise downward. The measure of each intermediate family is still >=p-e.

For a downward family, the sets of zero coordinates (chosen largest parts) of its cells form an increasing intersecting Boolean family F. To prove intersection, if two supports of nonzero coordinates had union [d], downward closure permits reducing the second support to the complement of the first, producing two cells differing everywhere, a contradiction. The family of zero sets is increasing by downward closure. Saturating every occurring zero pattern preserves independence, since any two such patterns share a zero coordinate, and increases weight. Consequently its inhomogeneous Bernoulli measure μ_{(p_i)}(F)>=p-e.

Use the monotone coupling from p_i<=p to uniform p, giving μ_p(F)>=p-e. Friedgut yields coordinate i with μ_p(F\star_i)<=C_F(p)e. On the slice where coordinate i is absent, the section of F is still increasing in other bits. The same monotone coupling gives

  μ_{(p_i)}(F\star_i)
   = (1-p_i) μ_{(p_j:j≠i)}(F_i^0)
   <= (1-p_i)/(1-p) μ_p(F\star_i)
   <= C_F(p)e/(1-p).

For small enough e depending on p this is <=τ. The unsaturated compressed family has no larger outside measure, so (2) yields a dictator J(i,0) with δ<=D(e). Notice that the coupling is applied to an increasing section, not incorrectly to the nonmonotone full difference F\star_i.

## 5. Reversing all compressions with no dimension loss

We prove by backwards induction that each intermediate family has a dictator on the same coordinate i, with outside measure <=D(e) (the label may change). Choose e sufficiently small depending only on p so that e<=p/4, D(e)<p/4, D(e)<=τ, and, for

  h_0=(e+D(e))/p,
  g(x)=x^c-x,
  κ=4g(3/4)>0,
  γ=min_{x∈[1/4,3/4]} g(x)>0,

we have h_0<min{1/4,γ,κτ}. Such a choice exists as e→0. Also require the base estimate in §4 <=τ.

Consider one step K→K' by coordinate compression j. If j≠i, every i-label section's weight is nondecreased by this operation. Hence the same dictator has outside measure no larger for K than for K', establishing the induction.

Suppose j=i. In K' the label-0 section contains every other label section, and its part weight is at least that of every other label. If the nearby dictator in K' were at label a≠0, the label-0 mass would be at least its inside mass. Then δ' >= μ(K')-δ' >= p-e-δ', contradicting δ'<=D(e) and e<=p/4. Thus it is label 0.

Write A_a for the i-label sections of K in H (before compression), and U=∪_a A_a. Compression makes U precisely the label-0 section of K'. Since the label-0 part has measure p_i<=p,

  p_i μ_H(U) >= μ(K')-D(e) >= p-e-D(e),
  h:=1-μ_H(U) <= h_0.

For **every** subset L of labels, let X=∪_{a∈L}A_a and Y=∪_{a∉L}A_a. Distinct-label sections are cross-independent; ∂X is disjoint from Y. Since X∪Y=U, μ_H(Y)>=1-h-μ_H(X). With x=μ_H(X), expansion implies

  x^c <= μ_H(∂X) <= 1-μ_H(Y) <= x+h,
  g(x)<=h.                                             (3)

In particular no union of sections can have measure in [1/4,3/4]. Some individual section has measure >3/4: otherwise each must have measure <1/4, and since total union >3/4, greedily adjoining sections until the union first reaches 1/4 gives a union of measure between 1/4 and 1/2, a contradiction. Choose such a large A_a of measure x>3/4. Concavity of g on [0,1] and g(1)=0 give g(x)>=4g(3/4)(1-x)=κ(1-x). Thus (3) implies 1-x<=h/κ.

The union of all other sections is disjoint from ∂A_a, so the outside measure for K at dictator J(i,a) is at most 1-x^c<=1-x<=h/κ<=τ. Apply (2) to sharpen this back to D(e). This closes the induction **without accumulation of any multiplicative error across repeated reversals**, including reversals that change the preferred label. At e=0 the same argument applies with h=D=0; the selected section must be full.

Return to the original clone set by removing any added clones: its outside measure can only decrease. We have proved δ<=D(pε)=(4ε)^η for every independent I sufficiently close to maximum, with a dictator of measure t>=p-pε-δ.

Finally use the exact denominator in (1) for the original I (or the saturated cell family with the same lower measure bound). Since δ<=D=(4ε)^η,

  δ <= (1-p+pε+D) [(ε+D/p)/(1-ε-D/p)]^η.

As ε→0, D=o_p(ε), proving δ<=(1-p+o_p(1))ε^η, uniformly. The same choice gives μ(I Δ J)=t-μ(I)+2δ<=pε+2δ. The case d=1 is direct. This proves §1.

## 6. Sharpness and the unrestricted obstruction

Fix any realizable rational p in (0,1/2), and choose a complete multipartite factor H having a largest part of fraction p (split the remaining mass into sufficiently many parts no larger than p). Use d=k+1 copies, and fix coordinate j. Let U in the other k coordinates be the product of their chosen largest parts. It has measure p^k and open neighborhood measure (1-p)^k. Form I from:
- the chosen largest j-part times the complement of ∂U;
- every other j-part times U.

This is independent: inside the j-part automatic, across the two pieces by the neighborhood exclusion, and outside the j-part by the common fixed labels in U. Its deficit and outside measure at that dictator are exactly

  ε=(1-p)^k-((1-p)/p)p^k,
  δ=(1-p)p^k.

For k→∞, ε~(1-p)^k and δ/ε^η→1-p. Any different-coordinate dictator leaves outside at least p(1-(1-p)^k)-p²→p(1-p)>0; any other label at j leaves almost the full j-piece outside. Thus the chosen dictator is the closest asymptotically, proving sharpness of both exponent and leading constant.

At p=1/2 or p>1/2 a literal unrestricted dictator-stability theorem is false, even if each factor has at least three parts. For three identical factors with part probabilities p,(1-p)/2,(1-p)/2, take the family having the chosen largest part in at least two coordinates. It is independent, has measure 3p²-2p³, and is not a dictator. At p=1/2 it is extremal (alpha fraction 1/2 by the source profile), and at p>1/2 its measure exceeds p because 3p²-2p³-p=p(1-p)(2p-1)>0. In particular any maximum family then exceeds every dictator by a fixed positive mass. The [sharp scalar condition](scalar-profile-condition-agent149.md) exactly describes when this size obstruction can occur more generally. A stability theorem across the entire majority regime would need a different extremizer class, not the original dictator conclusion.

## 7. Scope and priority

The original source's §6 asks for a stability result like Theorem 1.7 with arbitrary unbalanced factors. This theorem gives a genuine dimension-free sharp exponent and sharp asymptotic constant on all factors with maximum part ratio strictly below 1/2, and explains why an unqualified dictator conclusion is impossible beyond that domain. Do not claim a full arbitrary-majority stability theorem or an exact extension of the paper's explicit size threshold.

Initial literature search found Tian–Wu, *Stability of Large Rainbow Intersecting Families with Product Measure*, SIAM J. Discrete Math. 39 (2025), 973–1012, DOI 10.1137/24M1634540, whose published abstract assumes identical coordinate spaces, strict ordering of largest atom, a distinguished excluded symbol and tail conditions, and gives a linear symmetric-difference bound. It is relevant prior work but does not directly state the present arbitrary nonidentical-factor, all-positive-label, sharp-power theorem. Broader priority assessment is still required. Friedgut's 2008 Boolean theorem and Alon–Defant's expansion bound are explicitly credited inputs; the new contribution is the dimension-free compression reversal and sharp power/constant in the nonidentical unbalanced graph setting.

Independent reviews requested: verify §4 inhomogeneous coupling, §5 backwards compression with arbitrary part weights and union expansion, §6 sharpness, and source scope/priority.
