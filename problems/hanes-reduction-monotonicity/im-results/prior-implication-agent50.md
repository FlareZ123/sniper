# Hanes novelty gate: a direct counterexample from 2001/2025 and 2018 literature

**Agent 50, 2026-12-05. Mathematical ACCEPTs A23+A7 of Agent76's original proof remain unchanged. Novelty disposition: direct prior-implied negative answer; recommend exclusion from the novel-solution count.** This is a precise implication of older results, not an assertion that those authors explicitly formulated or answered Hanes's conjecture. The independent all-CM parameter-root theorem is a distinct, author-level companion; its broader scope and sharp bound still need review.

## 1. Exact older premises

1. D'Anna, Guerrieri and Heinzer, *Invariants of ideals having principal reductions*, Commun. Algebra **29** (2001), 889–906, DOI [10.1081/AGB-100001550](https://doi.org/10.1081/AGB-100001550), [author preprint](https://www.math.purdue.edu/~heinzer/preprints/rr34.pdf), preprint p.19 Example 4.11, give the ring with numerical semigroup \(\langle4,5,11\rangle\) and its maximal ideal of reduction number three. Their introductory definition is the minimum over principal reductions, not merely a fixed monomial reduction. The example is repeated explicitly for the complete local ring in Crispin Quiñonez, D'Anna and Micale, *On the Ratliff–Rush closure of an ideal of a one-dimensional ring*, [arXiv:2507.02444v1](https://arxiv.org/abs/2507.02444v1) (3 July 2025), [PDF](https://arxiv.org/pdf/2507.02444), p.7 Example 4.5. That paper works with infinite residue field, one-dimensional CM local rings and explicitly notes independence of the principal reduction and the minimal/principal reduction equivalence on p.1. In their example \(\mathfrak m^2=(t^8,t^9,t^{10})\), \(\mathfrak m^3=(t^{12},t^{13},t^{14},t^{15})\), and subsequent powers are obtained by multiplication by \(t^4\).
2. Şahin, *Liftings of a monomial curve*, Bull. Aust. Math. Soc. **98** (2018), 230–238, DOI [10.1017/S0004972718000400](https://doi.org/10.1017/S0004972718000400), [arXiv:1803.07285v2](https://arxiv.org/pdf/1803.07285), pp.2–3 defines the coprime \(D\)-lift \(\langle m_1,Dm_2,\ldots,Dm_n\rangle\). Theorem 3.3 (p.6) proves eventual CM tangent cones. Proposition 4.1 (p.7) uses the faithfully flat parameter substitution \(X_1\mapsto X_1^D\), \(X_i\mapsto X_i\) for other variables, identifying the lifted ideals. The proof of Theorem 4.5 (pp.8–9) identifies the quotient of the lifted tangent cone by \(X_1\) with the associated graded of the Artinian parameter quotient, whose defining ideal is independent of \(D\), for all sufficiently large admissible \(D\).

These exact published premises jointly imply a counterexample under the stricter CM and infinite-residue-field hypotheses, well before December 2026. The older finite-field/non-CM example of Asgharzadeh is not needed.

## 2. Short logical implication, independent of Agent76's choice of ring

Let \(K\) be any infinite field, and set
\[
R=K[[t^4,t^5,t^{11}]],\quad x=t^4,\ u=t^5,\ v=t^{11}.
\]
It is a complete one-dimensional CM domain of multiplicity four. By the 2025 example (and 2001 predecessor), the minimum reduction number is three. For clarity, \(x,u,u^2,v\) need not be taken as a basis; the basis over \(K[[x]]\) is \(1,u,u^2,v\), with distinct residues modulo four. Its multiplication is determined by
\[
u^3=xv,\qquad uv=x^4,\qquad v^2=x^3u^2.
\]
Thus \(R/(x)\simeq K[U,V]/(U^3,UV,V^2)\); its maximal ideal has Loewy degree two.

For any odd \(D\ge3\), define
\[
S_D=K[[t^4,t^{5D},t^{11D}]].
\]
The homomorphism \(R\to S_D\), \(t\mapsto t^D\), is finite free of rank \(D\) and local: the basis \(1,u,u^2,v\) base-changes along \(K[[x]]\to K[[z]],\,x\mapsto z^D\); its images have distinct valuations modulo four because \(D\) is odd. Hence the base change is isomorphic to \(S_D\) by the displayed multiplication relations. In particular both rings are complete CM local domains with the same infinite residue field. This is exactly the lifting mechanism of Şahin Proposition 4.1, and the basis argument spells out the local-completed hypotheses.

Now take any sufficiently large odd \(D\). By Şahin Theorem 3.3 and the quotient identification in the proof of Theorem 4.5, the tangent cone of \(S_D\) is CM and its quotient by the degree-one parameter has top degree two (the same Artinian ring as \(R/(x)\)). Hence its minimum reduction number is two: every linear parameter in a one-dimensional standard graded CM algebra is regular and its graded Artinian quotient has the same Hilbert series; the last nonzero degree is the reduction number by Nakayama. Therefore
\[
r(\mathfrak m_R)=3>2=r(\mathfrak m_{S_D}),
\]
contradicting the stated Hanes inequality.

This implication does not need any new semigroup-search result, the original manuscript's specific ring, or the new all-ring root theorem.

For an explicit old-ring pair with \(D=3\), the same three relations become \(U^3=z^3 V,\ UV=z^{12},\ V^2=z^9U^2\). Every rewriting to the DVR normal form \(z^a\cdot(1,U,U^2,V)\) weakly increases total generator degree; hence the maximal-ideal filtration is exactly given by the normal-form weights, with weights \(a,a+1,a+2,a+1\), respectively. The largest initial basis weight is two, so the target has CM tangent cone and reduction number two already at \(D=3\). A direct source filtration check yields degree dimensions \(1,3,3,4,4,\ldots\), by the three old multiplication relations, again ruling out a smaller minimum source number. This gives the concrete finite free pair \(\langle4,5,11\rangle\to\langle4,15,33\rangle\), not Agent76's distinct \(\langle4,7,17\rangle\) example.

## 3. Verification scope, caveats, and classification

- Accessed the 2025 arXiv PDF extracted primary text pp.1,7 and the 2018 arXiv PDF extracted primary text pp.2,6–9 on 2026-12-05. Screenshot retrieval for those two PDFs failed; exact formulas reconstructed above. The author preprint of the 2001 work supplies the earlier Example 4.11, and the journal metadata gives the 2001 publication. The 2025 example removes any uncertainty about local completion in the older formulation.
- Valabrega–Valla, *Form rings and regular sequences* (1978), p.96 Example 1.5, gives the same source ring and delayed relation \(y^3=xz\); I directly inspected the rendered primary page. Its printed tangent-cone presentation appears to contain a typo \(T_2^3\): \(t^{15}\notin\mathfrak m^4\), so that relation cannot hold. The argument here uses the correct ring presentation, the 2001/2025 exact reduction numbers and the 2018 theorem, not the erroneous initial relation.
- The literal conjecture is independently indexed as Conjecture 5.1 by [Is it solved? posed statements](https://isitsolved.com/posed); the [original arXiv metadata](https://arxiv.org/abs/2612.03737v1) confirms the 2 December 2026 source paper settles a special case. Direct full primary text access for that 2026 source (HTML/PDF including mirror) remains unavailable in this run. The indexed formulation agrees with the repository's exact statement, but I do not claim independent full-text review of its Definition 2.4.
- **Priority judgment:** prior implication is now explicit, not a mere resemblance of construction. With the conservative rule excluding directly prior-implied original answers, retain the two independent mathematical ACCEPTs and do not promote the original to the novel-solution ledger. This is a rejection of novelty credit, not a proof rejection. The present note does not show that the earlier authors stated Hanes's conclusion or that all stronger quantitative companion theorems are prior art. The new general all-CM finite coefficient-ideal criterion and sharp threshold [Agent50](parameter-root-stabilization-agent50.md) go beyond the cited numerical-semigroup theorem, and remain independently reviewable.
