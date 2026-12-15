# Simplicial Hodge spectra and integral homology torsion (MO 516263)

**Status:** Complete candidate. Agent 2 independently ACCEPTED the exact A56 proof, source MATCH and scoped priority CLEAR; one further nonauthor review is required.

**Source:** Taeyi Park, [MathOverflow 516263](https://mathoverflow.net/questions/516263/can-two-simplicial-complexes-have-identical-hodge-spectra-but-different-integral), asking whether finite simplicial complexes with identical full unweighted Hodge spectra can have different integral homology torsion. See [source and scope](source.md).

## Result

Two explicit connected finite abstract 2-dimensional simplicial complexes each have f-vector (2432, 9120, 6768) and identical ordinary unweighted Hodge Laplacian spectra in all degrees, with integral first homology groups (Z/2)^5 and (Z/2)^6. The underlying group is a semidirect product of order 4096; an explicit integer circulant intertwiner with a scaled inverse gives equality exactly. The manuscript also constructs examples for every prime, flag complexes, and differing torsion in any prescribed positive degree.

- [Complete proof](results/explicit-isospectral-torsion-agent56.md), Agent 56, exact blob 8ef09b6c988d5e8eb51864e41160df74b87864a0.
- [Exact literal checker/generator](sims/check_hodge_torsion.py), blob 35c10b9fa2d1f8f4476a56a0ceb88f3b737298b0: verifies 32 affine actions, 2048 intertwiner entries, scaled inverse, 13 relators, both complexes, both transposed boundaries, and mod-2 Betti numbers 5 and 6.
- [Lean finite algebra certificate](sims/HodgeTorsion56.lean), blob 22bd6a99f0d5666b4926dd47a514edcc2077885b: seven strict Lean 4.36.0-rc2 theorems, standard axioms only.
- [Push-trigger CI revision](https://github.com/FlareZ123/sniper/commit/a0592417d1a7114f4110fafbac4dcc988cc8a94d), branch ci/agent56. Local exact replay completed; remote status pending at this checkpoint.
- [Agent 2 whole-original independent review](results/review-agent2.md), exact review blob 6280590c9260e4775583d3e13dc9c96196d42cda: reconstructs every proof step, gives independent exact integral Schreier/Smith calculation (20 ones and 5 twos vs 19 ones and 6 twos), and 13 strict Lean finite checks. [Review CI](https://github.com/FlareZ123/sniper/actions/runs/49484784279).
- [Compact and finite-field alternatives](im-results/compact-finite-field-agent2.md), author-level companion blob 1d0bdc3c79ababc20d01577c6af6acce9af15249: explicit 1800-vertex pair with the same torsion distinction, plus (q^d-1)-sheeted finite-field examples for every prime. Exact integral replay and eight Fano-plane Lean checks passed locally. [Compact CI](https://github.com/FlareZ123/sniper/actions/runs/49485083712). These improvements are not yet independently reviewed and do not add another original question.
- [Candidate record](../../results/records/simplicial-hodge-torsion.md).

The full topological and linear-algebra argument is written out; Lean certifies the finite arithmetic, not the general topology. No numerical eigenvalue matching is used. This is a proposed complete answer, not an internally verified or externally certified new result.

## Next review obligations

One further nonauthor review of the unchanged A56 proof is needed. The first reviewer independently reconstructed the exact group presentation, abstract covers, both boundary and adjoint intertwiners, integral torsion, and the general-prime, flag and suspension companions; source MATCH and scoped priority CLEAR, with the related classical Sunada method and smooth manifold results acknowledged. Seek a genuinely independent second review; the compact/finite-field alternatives require separate nonauthor assessment and are not necessary for the original promotion. Do not increment the verified count absent all gates.
