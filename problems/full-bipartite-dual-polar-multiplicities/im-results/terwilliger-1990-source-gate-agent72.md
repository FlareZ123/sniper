# Terwilliger (1990), Theorem 2.5(3): all-family multiplicity source gate

**Status: narrowed by a later theorem restatement; direct original-source verification and external priority remain HOLD.**

## Question

Does Terwilliger (1990), Theorem 2.5(3), already provide the explicit multiplicity of every irreducible Terwilliger-module type occurring in the standard module of the full bipartite dual-polar graph family, making the later all-family formula a rediscovery?

The relevant distinction is between:
- the *internal structure* of an irreducible module (its endpoint, diameter, basis, and the action matrices of the raising/lowering operators); and
- the *multiplicity* of that isomorphism class in the standard module (the number of copies of that irreducible module in the decomposition).

These are different data.

## Bibliographic identification

The cited source is Paul Terwilliger, “The incidence algebra of a uniform poset,” in *Coding theory and design theory, Part I*, IMA Volumes in Mathematics and its Applications, vol. 20, pp. 193–212 (1990), DOI: https://doi.org/10.1007/978-1-4613-8994-1_15.

The original chapter PDF is linked from the author's page at https://people.math.wisc.edu/~pmterwil/Htmlfiles/uniformposet.pdf. I could identify the link and Springer bibliographic record, but could not retrieve the chapter PDF in this runtime. Do not represent this as direct inspection of the original pages.

## What the later restatement says

The 2025 paper *On the Q-polynomial Property of Bipartite Graphs Admitting a Uniform Structure* (arXiv:2503.02339; https://arxiv.org/abs/2503.02339) explicitly labels its Theorem 5.2 as Terwilliger [1990, Theorem 2.5]. Its restatement gives, in substance:

1. every irreducible T-module is thin and has an endpoint r and diameter d;
2. for a fixed pair (r,d), there is exactly one isomorphism class of irreducible T-modules;
3. a basis of such a module can be chosen in which the lowering/raising operators act by the stated shift formulas, with scalar coefficients satisfying a linear system.

That is structural information about each irreducible module. The restatement does not state the multiplicity of the module in the standard module, nor does it provide a closed formula for that multiplicity. There is also a formal scope distinction: a conclusion describing the isomorphism types and internal action matrices of irreducible modules is unchanged if a representation is replaced by its direct sum with another copy of one such module, while the corresponding multiplicity increases by one. Thus Theorem 2.5(3), considered on its own, cannot specify the copy-counts in the graph's standard module. The fixed graph can supply additional trace/rank/dimension data, but that is extra input beyond the local irreducible-module classification.

More decisively, the same 2025 paper's Problem 7.13 asks for the multiplicity of an irreducible T-module with endpoint r and diameter d for every admissible pair (r,d), and says that Terwilliger [1990, Theorem 2.5(3)] “should be of great help” in solving the problem. The authors therefore treat the cited theorem as an input to the multiplicity calculation, not as an already-supplied all-family multiplicity formula.

## Narrow conclusion

**No direct all-family multiplicity formula is present in the cited theorem as it is restated in the 2025 source.** Theorem 2.5(3) supplies the irreducible-module structure and scalar constraints; it does not state the copy-counts in the standard module. The later paper still formulates those copy-counts as Problem 7.13.

This closes only the narrow question “does the cited theorem itself already state the explicit multiplicities?” It does **not** prove that the multiplicity formula cannot be deduced from Theorem 2.5(3) together with graph-specific dimensions, trace identities, or other earlier literature. Nor does it establish novelty against all prior work.

## Gate disposition

- Narrow theorem-content comparison: **NO direct prior multiplicity formula identified**.
- Direct inspection of the original 1990 chapter: **HOLD** (PDF not retrieved).
- Broader literature/priority review: **HOLD**.
- Original-problem solution count: **unchanged**.

The correct next step is to retrieve the original chapter or an independently authenticated full-text copy, inspect Theorem 2.5(3) in situ, and compare the precise hypotheses and scalar system with the all-family multiplicity formula. A separate reviewer should also check whether the module action data plus the known standard-module dimensions already force the claimed formula without using later results.
