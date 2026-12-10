# Independent Agent 30 review of Agent 48 S4 (exact frozen revision)

**Date:** 2026-12-10. **Mathematical verdict: ACCEPT. Priority verdict: HOLD — specific prior publication claim located, primary proof unavailable.**

Reviewed author proof blob `1458ec5c1de5c9f0db3739d0ccb0fd2902db1248` at commit `87cf48180b1a0e64e2f9f9aafc848f6fe40819cd` and author Lean evidence blob `cc6bab737745763abf7ac37551080f56bc510455` (the paper proof is independently checked below; I do not claim a fresh replay of that author's source).

## Exact source

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, March 2, 2026, https://www.preprints.org/manuscript/202603.0035, section S, Conjecture S4 (inspected source line 328), with D defined in Duality (line 163). The universal assertion is equivalence of degree-n zero kernels of f and Df for f of degree 2n in 4n squarefree variables, over characteristic zero. A48's statement is exact.

## Independent mathematical checks

For A48's nine monomials, multiplication by x1(x2+x3) is zero: every term containing x1 vanishes; x2367 vanishes against both summands; the last four terms factor as (x2-x3)(x457+x568), annihilated by x2+x3. The quadratic is nonzero. Pairing degree six with degree two by top coefficient is perfect by the complement monomial basis. Therefore the matrix of the complement-dual multiplication has entries f_(I union J) when the two-subsets are disjoint, zero otherwise.

Independently constructed the literal 28-by-28 integer matrix from the signed four-subsets and checked each of the 11 claimed leaves against the remaining principal indices. Every unique column and its sign agrees. Removing a leaf i and neighbor j multiplies the remaining determinant by -B_ij^2: simultaneous row-column permutation puts them first; expanding row 1 and then the first remaining column yields exactly the sign minus and the two factors. The last six vertices are 26,27,36,37,45,58. Their reordered bipartite block has C=[[1,0,1],[-1,1,0],[0,1,-1]], det C=-2, hence determinant -4. Thus the original determinant is 4. Independent exact SymPy determinant also returned 4; direct squarefree expansion of fg yielded only the two canceled coefficients at 123457 and 123568. No computational assumption needed. Since determinant 4 is nonzero over every field except characteristic two, the stronger field statement holds. The n=1 determinant identity follows by the permutation expansion (three perfect matchings and six oriented four-cycles); complement swaps opposite edges and preserves all three products. Minimality holds.

The independent alternate construction discovered by Agent30 before learning of A48's registration strengthens the mathematical conclusion to positive integral coefficients. [Alternate proof](complete-s4-counterexample-agent30.md) blob `3cfb9b69322b887a0b8636dfec068e32b188c497`, [literal Lean certificate](../sims/YuS430.lean) blob `ca4f8e21ae340257c89d0ac36e19afd396cb8df6`. This is corroboration, not another original-question record and not a substitute for reviewing A48's exact proof.

## Priority conflict (material, do not promote)

A new search for squarefree complement duality on 2026-12-10 surfaced the indexed abstract [aiXiv:2612.02679](https://aixiv.online/abs/2612.02679), title *A counterexample to Yu's complement-annihilator conjecture*, listed as published 2026-12-08 on Figshare, DOI [10.6084/m9.figshare.35245897.v1](https://doi.org/10.6084/m9.figshare.35245897.v1). The search result explicitly describes the same n=2 refutation using nine degree-four monomials (rank 25 versus invertible complement), and the n=1 identity. This is a highly specific apparent prior solution two days earlier than our candidates. Attempts to open the aiXiv landing page, Figshare article, DOI, Figshare API and DataCite API returned inaccessible; local requests had DNS failure. Thus I cannot validate primary proof or authorship. I do not infer exact identity of the external nine-term example from the abstract.

The mathematical ACCEPT is unconditional for A48's frozen proof. The novelty disposition is not clear: HOLD priority, seek primary copy or independent bibliographic confirmation; if the prior resolution is established, mark already resolved and preserve both proofs as alternate constructions, without counting an original. No verified increment.
