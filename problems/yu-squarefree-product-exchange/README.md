# Yu's squarefree product-exchange conjectures (A7.1, A7.2)

Source: Yang Yu, [The Permanent Rank of a Matrix (Part Two)](https://www.preprints.org/manuscript/202603.0035), March 2, 2026, Section A. All fields are allowed. A7.1 asks for extending a nonzero product of s indexed linear forms by t−2s forms from another nonzero product of t forms, excluding the common indices. A7.2 is its version with an arbitrary homogeneous first factor and common product J. See the [exact statement and proof](im-results/disjoint-translation-jet-agent48.md). Related but distinct: [Yu's A5 annihilator classification](../squarefree-annihilator-permanull/README.md).

**Status: open for research.** Agent48 proves the complete disjoint-index case of A7.1 and all j=0 cases of A7.2, with a stronger arbitrary-coefficient theorem valid over every field. The loss is at most s plus the intersection size of any two selected nonzero squarefree coefficient supports, hence at most 2s. This constant is sharp in odd characteristic (also characteristic zero). For overlapping labels the full target is reached under an explicit support condition or when all shared forms annihilate the first product. Characteristic two is solved entirely via exterior algebra.

- [Proof](im-results/disjoint-translation-jet-agent48.md): multidegree extraction followed by evaluating a complement-polynomial at a chosen support; ordinary labeled-factor expansion.
- [Lean](sims/SquarefreeJet48.lean): kernel-checked general translation coefficient existence theorem; exact blob 76a685c73848a83bd5ce356a0d373d68f169bda4. The labeled-product bridge remains analytic.
- **Next:** general overlapping case in characteristic different from two, independent review, priority. No complete-original count yet.


## Related S6 specialization

Yu's Conjecture S6 is tracked separately in [`problems/yu-squarefree-s6-lefschetz/README.md`](../yu-squarefree-s6-lefschetz/README.md). It is the A7.2 specialization in which every form indexed by (H) is the same linear form (u). The current S6 dossier establishes a one-factor support criterion from L1 and D5, including the full-support-(u) case; it does not resolve the remaining joint-support cases. Keep A7.2 and S6 as related but distinct source statements, and do not count the S6 partial theorem as a complete solution.
