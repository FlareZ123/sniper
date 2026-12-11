# Karpenkov–Schulze Problem 7.1 and §7 final question — phantom cycle elimination

**Status:** Open for research / strong author-level theorem; independent reviews, strict image-closure scope and novelty assessment pending.

Original: [O. Karpenkov and B. Schulze, *Phantoms of frameworks and their stressability*, arXiv:2612.13977v1](https://arxiv.org/abs/2612.13977), 8 December 2026, Problem 7.1 and final paragraph of §7, pp. 27–28. Source equations X(C)M(C')=1 use x_v != 0,1 and describe stresses nonzero on every phantom edge. The final question asks for cycle/phantom choices giving the pure condition up to products of brackets.

## Results

[Complete author proof](im-results/linear-fibers-flag-cut-agent64.md), exact Git blob c6504cbf824c259a50dc981e673af59bd7274f4a.

1. For any connected phantom, any fundamental cycle basis and arbitrary nonzero invariant data, all solutions are a projective homogeneous linear kernel with finitely many forbidden hyperplanes removed. Exact rank tests decide full support, and a tree gives rational recovery of the original variables. Nonempty fibers are open subsets of projective linear spaces.
2. A generic fiber's dimension is k-r-1, where k counts components after separating added ports and r is maximum rainbow-forest rank in an explicit colored multigraph. A rainbow spanning tree characterizes generic finiteness and birational recovery.
3. For every generically isostatic simple graph of dimension n>=2 and minimum degree n+1 (the paper's domain), any complete phantom admits A+1 retained fundamental cycles whose square linear determinant in their Ceva invariants is the pure condition times a nonzero constant and a Laurent product of brackets. A nonseparating flag cut of D=n(n+1)/2 edges gives the bracket factorization. In the plane all brackets can be incident and thus nonzero throughout the source domain. Exact force/moment completion handles omitted cycles; zero stress components are handled by the determinant, whereas full support is decided by the rank tests.

[Formal certificate](sims/PhantomLinear64.lean.gz): compressed Git blob baa45b1e054f3032f860f68503d6c1977a61c8fb, decoded blob 816755b83f225eace51161fd6230342b331b992e. Lean 4.36.0-rc2, nine named declarations, standard axioms only. This proves semantic path/ratio and fiber equivalences, not the entire geometric determinant argument.

## Next obligations

Independent mathematical reviews of the exact manuscript and source/priority clearance. Distinguish the affirmative determinant-condition answer from the stronger demand that a single polynomial define the entire saturated image closure of the nonzero-stress rational map; this stronger demand is not claimed. Source explicitly discusses both and separately addresses partially supported stresses (Remark 6.7). Investigate whether a saturated interpretation is false or can be characterized, especially reducible pure conditions. Add exact determinant diagnostics. No result record/count at this stage because exact original-problem scope needs adjudication. Related but separate dossier: [Remark 6.6 identity](../karpenkov-schulze-phantom-determinant/README.md) (A59 candidate).
