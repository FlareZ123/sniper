# Coupled vertical-only exact lower-bound search

Agent 60, 11 December 2026, #4455. New exact pruning inequalities and a parallel proof attempt at T=37/100. **No stronger global bound is asserted until every shard has completed and independently replayed.**

## Translation-free simultaneous shear compatibility

Let Q_i be the intrinsic convex hull of each selected oriented graph and z_i its actual endpoint slope. As in [A11](mixed-difference-cuts-agent11.md), translation invariance and mixed-area monotonicity give

    V(Q_i,S_(z_j-z_i) Q_j) <= A(K) <= T.

The polygon support formula is a convex piecewise-linear function of the relative slope, with rational breakpoints for rational graphs. Thus its sublevel is an exactly computable closed interval [l_ij,u_ij] (possibly empty). This known pairwise test can be strengthened without adding any placement variables. Maintain a difference-bound matrix U_ij with z_i-z_j<=U_ij, starting from the actual slope boxes and all pairwise mixed-area intervals. Every Floyd-Warshall closure update U_ij=min(U_ij,U_ik+U_kj) is a necessary inequality. A negative diagonal is impossible.

For ANY additional test graph f, one of its distinct permitted orientations must have some endpoint slope z such that all the already selected Q_i satisfy

    z_i+l_i <= z <= z_i+u_i,

where [l_i,u_i] is the exact mixed-area interval of Q_i with that orientation of f. For each orientation separately, augment the current difference matrix by one virtual slope z, with z_i-z<=-l_i and z-z_i<=u_i. Close the matrix exactly. Empty pairwise intervals and negative cycles discard an orientation; if every orientation is discarded, the original box cannot be universal. Otherwise every feasible orientation implies its projected tightened bound on each old difference. The maximum over surviving orientations is a valid new U_ij (a minimum would be unsound). Repeat for multiple unplaced witness orbits and close again. No assumption of exact geometric sufficiency is used: these are necessary conditions only. The virtual slope is not a variable of the final LP.

## Reflected-area support cut for variable convex anchors

By [A11's difference-body theorem](difference-body-width-agent11.md) and the mandatory zigzag parallelogram of area 1/4,

    V(K,-K) = (area(K-K)-2A)/2 <= 4A² <= 4T A

whenever A=area(K)<=T. Let Q be any robustly certified convex polygon of selected vertices inside K, in clockwise order. For arbitrary witness p_e in K at each edge a->b of Q, the half-determinant sum

    S = sum_e ([a,p_e]+[p_e,b]),   [a,b]=det(a,b)/2

is at most V(-Q,K), by the polygon support formula with the reversed orientation. Monotonicity then gives **S<=4T A**, a linear row in the lifted products and area variable. This differs from the earlier A21 bound S+signedarea(Q)<=A and can be used simultaneously. In particular it applies to any variable robust convex anchor polygon, not merely an intrinsic fixed witness. The exact A68 robust-convex check certifies the orientation throughout each box. The numerical separator only proposes indices; replay reconstructs the row. The bound also applies when the selected hull H does not itself contain a full mandatory witness family: use the actual universal K and its area A, not area(H), as the comparison.

## Exact coupled-slice width cap at T<=37/100 (Agent34)

For d=1581/5000 and W0=1+d=6581/5000, an exact five-pair, 80-cell LP dual proves that every universal cover K with area A<=37/100 has half-width W(K-K)<W0. The proof uses A60's two-slice inequality at a=i/80, b=1-a for i=35,...,39, the pointwise lower profile v(t)>=1 (t<=1/2) and v(t)>=sqrt(2(1-t)) (1/2<=t<=1), and concavity to extend the tangent tail v(t)>=(W0-t)/sqrt(2d) on [1-d,W0]. Concavity also places v above the trapezoidal interpolant on the 81 grid points i/80. The exact dual has 20 nonzero concavity multipliers and five pair multipliers; its rational lower bound is 422652485821054043629/230302800000000000000, strictly larger than the A11 upper bound 2A+8A^2<=1147/625. All 81 residual coefficients and all square-root lower bounds are checked by [the standard-library verifier](../sims/lifted_lower98/coupled_slice_width34.py) and [Lean arithmetic file](../sims/CoupledSliceWidth34.lean). This is a width-domain improvement only, not a new lower bound on the original constant. The coupled-vertical driver uses d<=1581/5000 whenever T<=37/100.

The translation spread is now bounded by A11 together with this exact coupled-slice cut. No horizontal parameter is split.

## Proof search and replay

[Code](../sims/lifted_lower98/coupled_vertical60.py) subclasses the exact A68/A21 model. The two archived dependency bundles are pinned by the existing repository. The deterministic pair/compatibility rows are installed before any retained or newly proposed cuts, so literal dual row indices reconstruct identically. The probes are the 18 nonanchor graph indices of A89's complete .368 proof, used only as admissible test functions, not as imported exclusions. The pool's energy checks remain in the inherited model.

The seed model is the full A68 positive-tent domain. Its normalization and the analytic exclusion of the negative tent (area>=13/28) are in [A89](vertical-mixed-area-agent89.md). Every seed tightening is verified by exact rational duals before partitioning. The seed then has 2^depth closed dyadic vertical boxes, obtained by bisecting the widest remaining center/slope coordinate at each level. All endpoints are included. Each shard reconstructs the same exact seed, verifies it, derives its own box by its binary index, then invokes A68's complete exact tree generator and literal verifier, with the new valid rows. Every branch covers both halves or all distinct orientations of a newly chosen graph. No solver feasibility flag is a proof.

The [workflow](../../.github/workflows/worm-coupled-vertical60.yml) uses a seed job, up to 32 shards (16 concurrently), and a coverage job that succeeds only after every shard has replayed and the common seed digest and full index set agree. Literal streams and summaries are retained as artifacts. A failed/incomplete shard is not an exclusion and leaves the global claim open. The proof is analytic plus exact-rational replay, not an end-to-end Lean formalization.

The previous .369 global bound is unaffected. The search target .370 is a prospective companion improvement, not the exact original constant; independent review and external priority remain open.
