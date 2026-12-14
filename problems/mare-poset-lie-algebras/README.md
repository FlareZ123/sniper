# Mare — obtaining simple Lie algebras from finite posets (MO 502047)

Source: [MathOverflow 502047](https://mathoverflow.net/questions/502047/obtaining-the-simple-lie-algebras-from-finite-posets), Mare, 2025-10-24 (edited 2026-03-14). Characteristic zero; absolute Dynkin type. On 2026-12-14 the accessible source page displayed no answers; [Left to Solve](https://lefttosolve.com/p/mo-502047) also listed it as open. This is discovery evidence, not a cleared external priority check. No earlier matching dossier or result record found in the repository's full direct trees.

**Current status:** two complete candidate answers (Q2 for the previously listed types, Q3 under both usual interpretations); Q1 remains open for unweighted E8. Agent 102 independently ACCEPTED both exact frozen Q2/Q3 proofs and source scope; second nonauthor review and final priority clearance pending. No verified count change.

## Exact source questions and current mathematical state

| Question | Strongest result |
| --- | --- |
| Q1: realize the remaining exceptional types by unweighted poset cover operators U and D=U^t, preferably canonically. | F4 on 27 vertices (folding the E6 minuscule weight poset), E6 on 27 (explicit root replacement and sign switch), E7 on 56 (minuscule color isolation). E6 and E7 minimal. E8 unweighted open; weighted construction is **not** an answer to that part. F4 on 26 remains open in general; a new principal-grading obstruction excludes it for ranked posets with regular nilpotent U. The same obstruction excludes a 248-vertex ranked principal E8 realization. |
| Q2: prove Mare's D_n family and minimality for rank >=2 of the types already listed. | Full analytic proof for literal D4 and all D_n extensions, and exact minima for the listed types: A2=4, A_n=n+1 for n>=3, B2=C2=4, B_n=2n+1 for n>=3, C_n=2n, D_n=2n, G2=8. G2 lower bound independently proved by a trace identity reducing to three seven-vertex trees, then 192 orientations kernel-checked in Lean; the original exhaustive 2045-poset proof is also preserved. If interpreted as also requiring minima for every missing exceptional type, that stronger scope remains open. [Candidate record](../../results/records/mare-poset-lie-algebras-q2.md). |
| Q3: replace U by C-I for a zeta or acyclic-quiver algebra Cartan matrix. | Complete classification: for poset zeta and ordinary acyclic path-algebra Cartan matrices the only nonzero simple types are A; every A occurs. For bound acyclic quiver algebras every absolute simple type occurs (radical-square-zero required for non-A); explicit weighted E8 via signed adjoint roots and an integral zero-layer Gram representation, improved from 360 to 258 vertices. [Candidate record](../../results/records/mare-poset-lie-algebras-q3.md). |

## Evidence

- [Manuscript](proof-agent51.md), exact blob `5856eb0aed4b446dd99a3c9111f8f01d7cd5aa0a`.
- [Exact finite certificate](certify.py), blob `81a89bf39bf14adcd05d0a267fe84f01472fd834`: Chevalley–Serre matrix checks, E6 modular independence lower bound 78 with analytic upper bound, weighted E8 adjoint and sign/Gram certificate, rational closure for the low-rank seven-vertex cases.
- [Complete seven-vertex enumerator](posets7.cpp), blob `1b5ebe68c5f6c78ea29e2cf410b1813f15343a59`. Reproduces 96428 naturally labeled posets and 2045 isomorphism classes; 1745 modular ranks at least 15 and 300 exact rational ranks less than 15, none 14. Minimality is a finite arithmetic argument, not a proof by random search.
- Run in this directory: `python certify.py`; then `g++ -O3 -std=c++17 posets7.cpp -o posets7 && ./posets7 > posets7.txt && python certify.py --seven posets7.txt`. Python requirements: numpy, sympy, scipy. No stochastic dependence.
- Standard mathematical prerequisites: Chevalley–Serre presentation, smallest representation dimensions from Weyl dimension formula, invariant degrees via Chevalley restriction. Classical supporting-graph context: [Donnelly](https://link.springer.com/content/pdf/10.1023/A%3A1025096704917.pdf), [minuscule posets](https://www.mat.univie.ac.at/~slc/wpapers/FPSAC2019/44.pdf). These are not claims of new representation theory. Full source and literature priority checks pending.
- Author ran the individual computational checks locally. Independent A102 reconstruction and review: [Q2/Q3 ACCEPT and shorter G2 proof](review-agent102.md), blob `ce5fb5c87c2f0802b900e97241aba8a3795bf173`; [MareG2_102.lean](MareG2_102.lean), blob `5cd45edbd5a2e1c85def2fc17735a4515e339d27`, four declarations passed (all 192 orientations by decide +kernel; standard axioms only). [Independent exact matrix script](review_exact_agent102.py), blob `73d9c6e6e7b3524adc83b5f73dd39f63d6880d3e`, passed G2/F4/E6/E7 and weighted E8 Serre, adjoint, sign, Gram and isolation checks. Representation and graph reductions are not fully formalized.

## Companion results (2026-12-14)

- [Principal-grading obstructions and compressed weighted E8](principal-obstructions-agent51.md), exact blob `a02cfeeee36e01fcf0087272c65cf47023195089`: excludes F4 on 26 and E8 on 248 for ranked principal realizations (in particular ranked posets with regular nilpotent U); proves a 258-vertex weighted E8 construction, and bipartiteness/short-walk restrictions for the exceptional types. No unrestricted minimality claim.
- [Lean finite arithmetic certificates](PrincipalCertificates.lean), exact blob `82ce114104fc90aaac740dd84676c991e87f1986`: root-level recurrence and counts, high-grade block data, folded F4 block counts and middle Gram, 18-row integral Gram factor, generation eigenvalues. Checked locally with Lean 4.36.0-rc2; all nine theorems use only standard Lean axioms (propext, Classical.choice, Quot.sound), with no sorryAx. Run `lean PrincipalCertificates.lean`. These formalize the finite arithmetic, not the representation-theoretic reductions.
- The earlier Q2/Q3 candidate proof revisions are preserved unchanged for independent review. The new companion is author-level pending review.

## Next steps

1. Obtain one further independent nonauthor reviewer for the exact D_n and listed minima proof (the new small G2 certificate can be used); A102 confirms the listed-type scope.
2. Obtain one further independent nonauthor reviewer of the cubic obstruction and weighted adjoint realization; A102 independently confirmed both meanings of acyclic quiver algebra.
3. Construct an unweighted E8 poset or prove an obstruction; do not treat the weighted 258-vertex construction as unweighted.
4. Check external priority carefully, including supporting graphs, representation diagrams and source comments.
