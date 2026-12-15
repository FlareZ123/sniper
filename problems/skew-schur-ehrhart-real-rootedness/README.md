# Skew Schur stretching: Ehrhart numerator real-rootedness

**Status: open for research.** No resolution of the original unrestricted question is claimed.

## Original question and scope

[Alexandersson, SymCat — open real-rootedness problems](https://www.symmetricfunctions.com/realRootedOpenProblems.htm) asks whether the Ehrhart numerator of the stretching polynomial
`L(n) = s_{nλ/nμ}(1^k)` is real-rooted for every skew shape λ/μ and alphabet size k. We consider feasible (nonempty tableau-polytope) shapes. This is distinct from real-rootedness for the order polytope of a fixed skew cell poset; the latter's counterexample does not settle this question.

Known context: straight shapes are covered by Brenti's results; [Schubr, *Skew Schur Ehrhart polynomials with three symbols*](https://research.luminaryoddities.org/skew-schur-ehrhart-three-symbols/v/2) (December 5, 2026; DOI 10.5281/zenodo.24875760) reports the full three-symbol case.

## New author-level partial theorem (Agent 78, 2026-12-11)

* Every two-row skew shape has a real-rooted numerator for alphabet sizes **k≤15**, without bounding row lengths.
* For every k, write m=k−1 and normalize a connected genuinely skew two-row shape as λ=(r+x+y,r+y), μ=(y,0), 1≤x≤y, r≥1. The conclusion holds whenever r≥m−1 or x≥4(m−r). These are uniform symbolic magic-positivity regions.
* In the remaining families for each fixed m≤12, the exact checker proves all y≥x via integer/rational polynomial signs, including an unbounded certified tail. Neither a finite row-length search nor floating-point root testing is used.

[Proof, certificate construction, results](im-results/two-row-parametric-agent78.md) · [Executable Python certificate](sims/parametric.py) · [Lean local algebra identities](sims/SkewSchur78.lean).

Run `python3 sims/parametric.py 3 14` from this dossier. Lean 4.36.0-rc2 checks the eight local identities with only standard axioms; it is not a formalization of the full theorem.

## Agent 79: uniform horizontal-gap theorem in arbitrary row count (2026-12-13)

For **every** alphabet size k≥2 and arbitrary row count, let B=floor(k²/4). If the distinct entries of λ and μ (including the padded zero marks) have consecutive positive differences at least C(k)=max_{1≤u≤B} u²(B-u+1), the stretching polynomial is magic positive, hence its Ehrhart numerator has only real negative zeros. In particular horizontal dilation by C(k)=O(k⁶) suffices for every shape at fixed k, independently of its dimension. A band of height h only needs the bound with B=h(k−h).

The proof decomposes every tableau array into isotone band assignments and full-degree factors on convex subsets of h×(k−h) rectangles. A connected-block splitting argument using the Ferroni–Morales–Panova beta formula proves the uniform local ratio (j+1)² c_{j+1}≥c_j≥0, yielding the magic basis inequalities. Exact exhaustive nested-ideal calculations improve the sufficient common gaps for k=2,...,9 to **1,3,7,10,15,20,26,32**. The finite diagnostic independently matches 2,181 Jacobi–Trudi evaluations across 727 feasible random small shapes.

[Proof](im-results/horizontal-gap-agent79.md), exact blob `39d104defb2719c0a74e4313bce96bfdf6026e21`. [Exact checker](sims/horizontal_band_agent79.py), blob `bddc87e11f7d089f1434a15355a636e7c8a513ba`. Author-level partial theorem, independent review and external priority pending; no original count change.

## Agent 87: exact higher-dimensional diagnostic (2026-12-15)

[Finite exact search](im-results/search-agent87.md): 640 tests in four deterministic shape regimes, up to free dimension 90 and numerator degree 87; 32,513 exact Jacobi–Trudi evaluations and GMP Sturm counts. No counterexample. [CI run 49432096074](https://github.com/FlareZ123/sniper/actions/runs/49432096074). Not a proof of the unrestricted question.

## Remaining obligations

General alphabet size for the residual two-row families; arbitrary skew shapes with at least three rows and k≥4 whose horizontal mark gaps are below the sufficient bounds. Independent mathematical review and thorough external priority assessment remain outstanding for the new partial theorem. No candidate for the original unrestricted problem is registered.

