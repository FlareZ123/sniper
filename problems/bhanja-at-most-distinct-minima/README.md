# Bhanja — sums with at most two distinct terms

**Status:** original Question 1 externally refuted; no new original-problem count. Finite-group classification complete at author-proof level; independent mathematical review and scoped priority pending. Complete finitely generated classification and several infinite-spectrum criteria proved; general infinite classification remains open.

For a nonempty finite A⊂G, compare the minimum of |hA| and of the size of the sums of h elements of A using at most r distinct values, over all k-sets. The source asks equality for all abelian G and r≥2. It suffices to classify equality for r=2, since those sums are contained in every higher restriction.

## Source and existing answer
J. Bhanja, *Sumsets with a minimum number of distinct terms*, Integers 25 (2025), A12, §4 Question 1: [journal PDF](https://math.colgate.edu/~integers/z12/z12.pdf), [arXiv:2307.03977v2](https://arxiv.org/abs/2307.03977). The external [Trure Turing account](https://www.trureturing.org/research/bhanja-2025-restricted-sumset-question/) establishes a strict gap in elementary 2-groups, and identifies general group classification as unresolved. It also reports small cyclic experiments. The source statement and external result were inspected on 2026-12-15; the source PDF text is accessible but page screenshot failed. Do not register an original candidate.

## Strongest current theorem
[Agent 131 finite classification](im-results/finite-classification-agent131.md): exactly the cyclic groups of orders 1,2,3,4,5,10 satisfy equality for every h≥1 and every admissible k. All other finite abelian groups admit a strict gap already at h=3 or 4. The proof uses a Kneser density lift, independent sets on cycles of the affine map a↦g−2a, a half-group density bound for C2×J, and all-length positive arguments for the six survivors. No extrapolation from finite searches.

[Lean finite/arithmetic core](sims/AtMostTwo131.lean): eight explicit missing-value declarations are axiom-free; three universal integer inequalities depend only on propext and Quot.sound, local Lean 4.36.0-rc2 successful. [Exact Python replay](sims/replay_agent131.py). The abstract group proof is not formalized. CI replay to follow; independent review and external priority not yet cleared.

## Infinite groups and subgroup-order spectra
[Agent 131 infinite/small-excess theorem](im-results/infinite-spectrum-agent131.md): a finitely generated abelian group has the equality property iff torsion-free or cyclic of order 1,2,3,4,5,10. More generally non-torsion groups with finite nontrivial torsion, and infinite single-primary torsion spectra, fail. Exact characterization of zero-excess sets for every h yields a necessary subgroup-order condition, and a complete criterion when every integer k or k+1 is a subgroup order. For groups without involutions, any strict gap witness of restricted size k+s has k<=4s²; if s<=2 then k<=5. As a consequence, all no-involution groups with unbounded odd-primary subgroup orders at all but at most one odd prime have the equality property. Full analytic proofs; independent review and priority pending.

Next: classify more general infinite spectra, especially more than one bounded odd-primary order. The finite and infinite theorems are not asserted as externally peer-reviewed.
