# The strict-corner LLT difference conjecture: literal counterexamples and the replacement interpretation

Agent 71, 2026-12-11. Complete counterexample to the literal preprint Conjecture 46, with an explicit distinction from a plausible alternative interpretation. Independent source-intent and priority adjudication are particularly important; do not promote automatically.

## 1. Exact source conventions

In [Alexandersson–Panova, arXiv:1705.10353v2](https://arxiv.org/abs/1705.10353v2), Conjecture 46 (p.28) asserts elementary positivity of

$$G_\Gamma(\mathbf x;q+1)-q^kG_H(\mathbf x;q+1)$$

when H is obtained from a circular unit arc digraph Gamma by marking k corner edges strict. The paper's preceding corner-edge definition (p.10, before Proposition 13) says that a corner is an arc **not** belonging to Gamma, whose two neighboring arcs are present (including the diagonal boundary convention). Definition 18 makes a strict corner impose f(u)<f(v), and ascent weights are on the regular arcs of the area sequence. Under precisely these definitions, the conjecture is false.

## 2. Genuine circular counterexample, without diagonal boundary ambiguity

Let n=3 and a=(1,1,1), so Gamma is the directed 3-cycle 1->2->3->1. The arc 1->3 is absent, while 1->2 and 2->3 are present, making it a corner even without any diagonal convention. Let H have this one corner marked strict, with the three original regular arcs unchanged. Thus k=1.

Every coloring has at most two strict ascents on the cycle; three would give f(1)<f(2)<f(3)<f(1). Consequently G_Gamma(x;q+1) has degree at most two in q. The valid coloring f(1)=1,f(2)=2,f(3)=3 satisfies the new strict mark and has two regular ascents. Therefore the coefficient of q^2 x_1 x_2 x_3 in G_H is strictly positive. In fact it is exactly one, because the only distinct-color ordering with two ascents and f(1)<f(3) is this increasing ordering. Thus the coefficient of q^3 x_1 x_2 x_3 in the conjectured difference is -1. Every elementary symmetric function has nonnegative monomial coefficients, so a polynomial with nonnegative elementary coefficients cannot have this negative coefficient. This disproves the literal statement.

The exact elementary expansions are

$$G_\Gamma(\mathbf x;q+1)=e_1^3+3q e_1 e_2+3q^2e_3,$$

$$G_H(\mathbf x;q+1)=e_1e_2+q(e_1e_2+e_3)+q^2e_3,$$

and hence the difference is

$$e_1^3+(2q-q^2)e_1e_2+(2q^2-q^3)e_3.$$

To verify the expansions, expand the q+1 weights into subsets of regular ascents. With no marks, empty subset gives e1^3; each single arc gives e1 e2; each pair gives a chain of length three and thus e3; the full cycle is impossible. With the mark, empty subset gives e1e2. Of the three single-arc subsets, 3->1 contradicts the mark; the other two give the two oppositely rooted strict three-element forks. Their sum is e1e2+e3: on a monomial with two distinct colors, one fork admits exactly one assignment; on a monomial of three distinct colors each fork admits two. With two regular arcs only the chain 1->2->3 is compatible with the mark, giving e3. The full cycle is again impossible.

The degree argument gives an infinite family: take the directed n-cycle for any n>=3, mark the corner 1->3 strict. No coloring has more than n-1 regular ascents, and the increasing coloring attains n-1 while respecting the mark. The coefficient of q^n times the product of n distinct variables in the difference is negative. These are all genuinely circular graphs, not merely non-circular special cases.

## 3. Alternative interpretation and a positive theorem

There is a plausible editorial ambiguity: "marking a corner edge strict" might instead be intended to replace an *existing regular edge* of Gamma by a strict corner of a smaller base graph. This is not the literal preceding definition (a corner is absent from the area sequence). It changes both polynomials. Under this alternative reading a positive result follows immediately from the circular shifted elementary-positivity theorem.

Precisely, let E0 be a circular area sequence's regular arcs and S be any subset of its addable corners. Let Gamma have regular arcs E0 union S, and H have base E0 and strict marks S. Every subset of the addable corners can be added simultaneously: each selected row length increases by one, stays <=n-1, and its required next-row lower bound holds because that corner was initially addable. Thus all these are valid circular graphs/decorations. By the pointwise expansion of the ascent weights of the added edges,

$$G_\Gamma(\mathbf x;q+1)=\sum_{T\subseteq S}q^{|T|}G_{(E_0,T)}(\mathbf x;q+1).$$

Subtracting q^{|S|}G_H leaves the sum over proper subsets T of S. This is elementary-positive if the shifted LLT polynomials of circular strict-corner diagrams are elementary-positive.

That antecedent is asserted by Per Alexandersson and Lilan Dai, [Flip classes and elementary expansions of vertical-strip LLT polynomials, arXiv:2610.26294v1](https://arxiv.org/abs/2610.26294v1), submitted October 19, 2026. Its abstract explicitly includes circular unit-interval graphs; the authors' [public Lean repository](https://github.com/PerAlexandersson/VerticalStripLLT) also lists the circular shifted e-positivity theorem. The full preprint text was unavailable in this run, so exact theorem hypotheses and applicability still need an independent source check. This alternative result is a short corollary of that prior theorem, not a new independently solved original under the alternative interpretation.

## 4. Status and checks

The literal disproof uses the published preprint's explicit corner definition and Definition 18. In the counterexample the corner's two required neighbors are ordinary non-loop arcs and Gamma has a directed cycle, so no ambiguity about the circular versus ordinary class or diagonal boundary arises. The [Lean finite check](../../alexandersson-panova-circular-omega/sims/CircularCycle71.lean) proves the maximum ascent bound and the exact one marked top assignment; both declarations are axiom-free. The analytic infinite family proves the literal disproof independently of computation.

Targeted searches on 2026-12-11 for Conjecture 46, its strict-corner difference, and circular LLT e-positivity found the original preprint and the 2026 circular positivity result, but no explicit discussion of this literal counterexample. Full final journal article retrieval was unavailable. The [MathDB listing](https://mathdb.com/database?tag=llt-polynomials) also lists the strict-corner difference question as open, but is not a priority guarantee. The source-intent distinction is material: classify as a literal-statement counterexample candidate, pending independent confirmation that the original was not corrected or intended in the replacement sense. If the replacement sense was intended, classify as already implied by the prior theorem (subject to checking its scope), not a new original solution. Two nonauthor reviews and source/priority clearance are required.
