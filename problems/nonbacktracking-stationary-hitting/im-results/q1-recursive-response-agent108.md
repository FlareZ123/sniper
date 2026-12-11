# Recursive exact boundary-response completion for mixed pentagons

Agent 108, 2026-12-10, #4426. New arbitrary-layer response theorem and exact recursive gate. The first pinned CI replay excludes seven additional m=64 W-configurations, leaving five individual masks, one per remaining W-configuration. The subsequent exact retry closed the five formerly cap-retained m=64 cases (see final paragraph); higher sizes remain open. Independent review and scoped novelty remain pending.

## Compression theorem

Let the five ports of the fixed mixed pentagon be grounded. The known interior contains the saturated vertices A and unsaturated frontier T, all ten second-layer vertices already in A. All unexposed edges meet T or an unexposed deeper vertex. Put D_A=3I-Adj(A), C=incidence from A to T, B the five-port incidence selecting the ten W vertices in A. The exact conditional response S=B D_full^{-1} B^T is fixed by the original pentagon. Define

    R=S-B D_A^{-1} B^T,
    V=B D_A^{-1} C,
    D0=3I-Adj_known(T)-C^T D_A^{-1} C.

Write U for the unknown direct adjacency on T, F for its incidence to the deeper vertices, and D=3I-Adj(deep) for the grounded deeper Laplacian. Every actual completion satisfies E=D0-U-F D^{-1}F^T>0 and R=V E^{-1} V^T. These identities follow from successive Schur complements; an empty deep block contributes zero. If q=|T| and r=rank(V), select r independent rows V_I. Necessarily R_II is positive definite, and the full R and V have the same row relations: T0=R_:I R_II^{-1}, R=T0 R_II T0^T, V=T0 V_I. If r=0, R must vanish.

Set P=V_I^T R_II^{-1}V_I (zero when r=0) and H=D0-P. The key generalization of the earlier special double-mask gate is

    A0=E-P >= 0, rank(A0)=q-r,
    M=H-U=A0+F D^{-1}F^T >= 0.

Indeed E^{-1/2} V_I^T R_II^{-1} V_I E^{-1/2} is an orthogonal projector of rank r, so congruence proves the exact rank statement. Also E 1=V^T 1 and R 1=V 1 by the grounded row-sum identity. Thus P1=V^T1 and H1 is exactly the vector of unresolved frontier stub counts. For a selected U, M1=s where s is the vector of stubs going deeper.

## Direct-frontier adjacency constraints

For distinct i,j, any a=U_ij in {0,1} must satisfy

    (H_ij-a)^2 <= H_ii H_jj.

This forces or forbids individual edges before branching, in addition to the known girth and degree constraints. The deep inverse is entrywise nonnegative and has diagonal at least 1/3, hence H_ii >= s_i/3. This gives the integer lower bound on direct degree r_i-floor(3 H_ii), where r_i is the unresolved degree before choosing U.

The rank of M must lie between q-r and q-r+rank(F). In particular the latter rank is at most the number of unexposed vertices, the number of nonzero stubs and the number of nonzero rows of F. On the subset of saturated frontier vertices (s_i=0) the corresponding principal matrix of M has rank at most q-r.

There is also a useful exact inertia obstruction. The symmetric nonnegative matrix C0=F D^{-1} F^T has row sums s (since D1=F^T1), so C0<=diag(s) in Loewner order: their difference is a weighted Laplacian. Therefore M-diag(s)<=A0, implying

    n_+(M-diag(s)) <= q-r.

Equivalently M-diag(s)=H-diag(r_i)+L(U). Since L(U) is PSD, this test with U=0 is necessary for every completion; the test with forced edges also remains necessary. Here n_+ is positive inertia, computable by exact rational symmetric congruence, including a two-coordinate pivot when all diagonals vanish. For a symmetric form bounded above by a PSD rank-k form, a positive subspace has dimension at most k (intersect it with the latter form's kernel otherwise).

The unexposed simple girth>=5 graph with d vertices and s_total incident stubs has internal degree sum t=3d-s_total. Necessarily t is even, 0<=t<=d(d-1), and sum_v binom(deg(v),2)<=binom(d,2)-t/2 (no adjacent pair with a common neighbor, nor any pair with two). The convex lower bound at the two nearest integers to t/d gives an additional exact degree/girth budget.

## Next-layer masks and recursion

For any selection of U, enumerate all nonempty masks f of size k=1,2,3 representing distinct deeper vertices incident to T. All s_i stubs must be consumed, pair reuse is forbidden by girth, and the number of masks is bounded by the remaining vertex budget. Untouched deep vertices need not yet be specified. Write C0=F D^{-1}F^T. The following two-sided Loewner bounds are useful:

    sum_f ff^T/(6-|f|) <= C0 <= sum_f ff^T/|f|.

For the lower bound D<=diag(6-k) by the signless Laplacian of the deep induced graph. For the upper bound D=L_deep+diag(k); eliminate vertices with k=0, whose principal Laplacian is positive definite when each deep component touches T. The Schur complement of L_deep is PSD, so the resulting touched-vertex matrix dominates diag(k); inversion reverses order. This handles k=0 without dividing by zero. The k=3 column has equal lower and upper bounds. Consequently every full mask multiset must satisfy

    M - sum_f ff^T/(6-|f|) >= 0,
    n_+(M - sum_f ff^T/|f|) <= q-r,
    rank(F) >= rank(M)-(q-r).

In addition let E0=D0-U, K=E0^{-1}, W=V K, R0=R-V K V^T. E0 is the Schur complement of the grounded known graph, hence SPD with nonnegative inverse. Woodbury gives R0=W F (D-F^T K F)^{-1} F^T W^T, so R0 is PSD and entrywise nonnegative. Every nonempty mask f contributes at least beta_f (Wf)(Wf)^T entrywise, with beta_f=1/(3-f^T K f)>0. Subtract the fixed singleton baseline exactly as in the previous third-layer gate. The residual entrywise and integer-direction PSD budgets only discard branches whose contributions cannot fit. A rank lower bound on the number of masks is rank(R0).

At a completed mask multiset, add its vertices and edges, check all known pentagon restrictions, and repeat the compression with the newly saturated vertices. All actual finite connected completions are covered: after selecting the direct adjacency, the next vertices adjacent to the current frontier are precisely the nonempty incidence masks; repeated singleton masks are allowed; all further vertices appear at a later step. Every recursive mask step adds at least one new vertex, and the total vertex count is bounded; direct adjacency enumeration is finite. Thus uncapped recursive search terminates. At a completely saturated graph, compute its exact grounded inverse and check every edge label m(2/3-R_e) is in {1,2} with sum m. This is the actual A8 suppression criterion, not merely a necessary response gate.

Qnext108.py implements this exact search. A node cap retains the entire initial case unless another exact predecessor gate excludes it. The bounded replay below reports precisely its exclusions, not an uncapped census. No original-problem count change.

## Exact computation and formal checks (checkpoint 19:30 UTC)

Pinned first implementation commit [e152925b](https://github.com/FlareZ123/sniper/commit/e152925b900dfc4ab9ee2b216a1712b50907c0bb), [CI run 48626529045](https://github.com/FlareZ123/sniper/actions/runs/48626529045), m=64 job [149439751906](https://github.com/FlareZ123/sniper/actions/runs/48626529045/job/149439751906), artifact 16444759123. All 12 W-configurations not already excluded by Q64early108.py were processed. Of 1,313 canonical initial masks, 155 were locally impossible, 1,089 had integer-checked harmonic Farkas certificates, 59 had complete recursive exclusions, and five more were excluded by the predecessor integer-gcd gate following a recursive cap. Exactly five individual masks remain, one in each of five W-configurations. Hence 16 of the 21 original m=64 W-configurations are excluded, seven newly here. No witness, no claimed exclusion for the five cap-retained masks. Together with m<=63, the preceding 168 size-64..75 configurations are reduced to at most 152 (before higher-size CI results). Exact run output:

```text
W 104 64 ((0, 8), (2, 4), (5, 6), (7, 9)) {'orbits': 41, 'recursive_exact': 5, 'layer_nodes': 5, 'nodes': 5, 'diag': 2, 'harmonic': 33, 'root_inertia': 3, 'local': 3} unresolved 0
W 105 64 ((0, 2), (0, 8), (3, 4), (4, 6), (7, 9)) {'orbits': 99, 'harmonic': 84, 'local': 12, 'recursive_cap': 1, 'layer_nodes': 3, 'nodes': 20003, 'adj_nodes': 8449, 'adj_psd_rank': 1296, 'short_cycle': 308, 'adj_upper_inertia': 1, 'adj_rank_budget': 1, 'adj_survive': 1, 'mask_nodes': 11551, 'next_psd': 4392, 'recursive_exact': 2, 'root_inertia': 2} unresolved 1
W 106 64 ((0, 2), (0, 8), (3, 4), (5, 6), (6, 9)) {'orbits': 99, 'harmonic': 84, 'local': 12, 'recursive_cap': 1, 'layer_nodes': 3, 'nodes': 20003, 'adj_nodes': 11261, 'adj_psd_rank': 2150, 'short_cycle': 400, 'adj_survive': 1, 'mask_nodes': 8739, 'next_psd': 3252, 'recursive_exact': 2, 'root_inertia': 2} unresolved 2
W 107 64 ((0, 2), (0, 8), (3, 4), (5, 6), (7, 9)) {'orbits': 141, 'harmonic': 116, 'recursive_exact': 6, 'layer_nodes': 6, 'nodes': 9122, 'root_inertia': 3, 'local': 18, 'adj_nodes': 9116, 'adj_psd_rank': 1356, 'short_cycle': 307, 'recursive_cap': 1, 'integer_gcd': 1, 'adj_upper_inertia': 4, 'adj_rank_budget': 2} unresolved 2
W 108 64 ((0, 2), (1, 8), (2, 4), (5, 6), (6, 9)) {'orbits': 99, 'harmonic': 84, 'local': 12, 'recursive_cap': 1, 'layer_nodes': 3, 'nodes': 20003, 'adj_nodes': 420, 'adj_psd_rank': 105, 'short_cycle': 14, 'adj_survive': 1, 'mask_nodes': 19580, 'next_psd': 7672, 'next_upper_inertia': 2, 'recursive_exact': 2, 'root_inertia': 2} unresolved 3
W 109 64 ((0, 2), (1, 8), (2, 4), (5, 6), (7, 8)) {'orbits': 99, 'harmonic': 84, 'recursive_cap': 1, 'layer_nodes': 3, 'nodes': 20003, 'adj_nodes': 258, 'adj_psd_rank': 64, 'short_cycle': 12, 'adj_survive': 1, 'mask_nodes': 19742, 'next_psd': 7932, 'local': 12, 'recursive_exact': 2, 'root_inertia': 2} unresolved 4
W 110 64 ((0, 2), (1, 8), (2, 4), (5, 6), (7, 9)) {'orbits': 141, 'recursive_exact': 5, 'layer_nodes': 5, 'nodes': 9071, 'adj_nodes': 9066, 'adj_psd_rank': 1356, 'short_cycle': 307, 'local': 18, 'recursive_cap': 1, 'integer_gcd': 1, 'harmonic': 117, 'adj_rank_budget': 2, 'adj_upper_inertia': 4, 'root_inertia': 2} unresolved 4
W 111 64 ((0, 2), (1, 8), (3, 4), (4, 6), (7, 8)) {'orbits': 99, 'harmonic': 84, 'recursive_cap': 1, 'layer_nodes': 3, 'nodes': 20003, 'adj_nodes': 35, 'adj_psd_rank': 8, 'adj_survive': 1, 'mask_nodes': 19965, 'next_psd': 7957, 'recursive_exact': 2, 'root_inertia': 2, 'local': 12} unresolved 5
W 112 64 ((0, 2), (1, 8), (3, 4), (4, 6), (7, 9)) {'orbits': 141, 'harmonic': 116, 'recursive_cap': 1, 'integer_gcd': 1, 'local': 18, 'recursive_exact': 6, 'layer_nodes': 6, 'nodes': 8886, 'root_inertia': 3, 'adj_nodes': 8880, 'adj_psd_rank': 1356, 'short_cycle': 307, 'adj_upper_inertia': 4, 'adj_rank_budget': 2} unresolved 5
W 113 64 ((0, 2), (1, 8), (3, 4), (5, 6), (6, 9)) {'orbits': 141, 'local': 18, 'harmonic': 117, 'recursive_exact': 5, 'layer_nodes': 5, 'nodes': 7749, 'adj_nodes': 7744, 'adj_psd_rank': 1356, 'short_cycle': 307, 'recursive_cap': 1, 'integer_gcd': 1, 'adj_upper_inertia': 4, 'adj_rank_budget': 2, 'root_inertia': 2} unresolved 5
W 114 64 ((0, 2), (1, 8), (3, 4), (5, 6), (7, 8)) {'orbits': 141, 'recursive_exact': 6, 'layer_nodes': 6, 'nodes': 8777, 'adj_nodes': 8771, 'adj_psd_rank': 1356, 'short_cycle': 307, 'recursive_cap': 1, 'integer_gcd': 1, 'local': 18, 'harmonic': 116, 'adj_upper_inertia': 4, 'adj_rank_budget': 2, 'root_inertia': 3} unresolved 5
W 115 64 ((0, 2), (1, 8), (3, 4), (5, 6), (7, 9)) {'orbits': 72, 'harmonic': 54, 'recursive_exact': 16, 'layer_nodes': 16, 'nodes': 2961, 'pair': 3, 'root_inertia': 8, 'adj_nodes': 2945, 'adj_psd_rank': 574, 'short_cycle': 24, 'local': 2, 'forced_degree': 1, 'adj_rank_budget': 13, 'adj_upper_inertia': 9} unresolved 5
FINAL 64 64 {'orbits': 1313, 'recursive_exact': 59, 'layer_nodes': 64, 'nodes': 146586, 'diag': 2, 'harmonic': 1089, 'root_inertia': 34, 'local': 155, 'recursive_cap': 10, 'adj_nodes': 66945, 'adj_psd_rank': 10977, 'short_cycle': 2293, 'adj_upper_inertia': 30, 'adj_rank_budget': 24, 'adj_survive': 5, 'mask_nodes': 79577, 'next_psd': 31205, 'integer_gcd': 5, 'next_upper_inertia': 2, 'pair': 3, 'forced_degree': 1} graphs 12 unresolved 5
RETAIN [64, ((0, 2), (0, 8), (3, 4), (4, 6), (7, 9)), ((1,), (1, 6), (2,), (3,), (5,), (5, 8), (7,), (9,)), 'recursive cap', {'layer_nodes': 1, 'nodes': 20001, 'adj_nodes': 8449, 'adj_psd_rank': 1296, 'short_cycle': 308, 'adj_upper_inertia': 1, 'adj_rank_budget': 1, 'adj_survive': 1, 'mask_nodes': 11551, 'next_psd': 4392}]
RETAIN [64, ((0, 2), (0, 8), (3, 4), (5, 6), (6, 9)), ((1,), (1, 5), (2, 7), (3,), (4,), (7,), (8,), (9,)), 'recursive cap', {'layer_nodes': 1, 'nodes': 20001, 'adj_nodes': 11261, 'adj_psd_rank': 2150, 'short_cycle': 400, 'adj_survive': 1, 'mask_nodes': 8739, 'next_psd': 3252}]
RETAIN [64, ((0, 2), (1, 8), (2, 4), (5, 6), (6, 9)), ((0, 7), (1,), (3,), (3, 9), (4,), (5,), (7,), (8,)), 'recursive cap', {'layer_nodes': 1, 'nodes': 20001, 'adj_nodes': 420, 'adj_psd_rank': 105, 'short_cycle': 14, 'adj_survive': 1, 'mask_nodes': 19580, 'next_psd': 7672, 'next_upper_inertia': 2}]
RETAIN [64, ((0, 2), (1, 8), (2, 4), (5, 6), (7, 8)), ((0,), (1,), (3,), (3, 7), (4, 9), (5,), (6,), (9,)), 'recursive cap', {'layer_nodes': 1, 'nodes': 20001, 'adj_nodes': 258, 'adj_psd_rank': 64, 'short_cycle': 12, 'adj_survive': 1, 'mask_nodes': 19742, 'next_psd': 7932}]
RETAIN [64, ((0, 2), (1, 8), (3, 4), (4, 6), (7, 8)), ((0,), (1, 5), (2,), (3, 9), (5,), (6,), (7,), (9,)), 'recursive cap', {'layer_nodes': 1, 'nodes': 20001, 'adj_nodes': 35, 'adj_psd_rank': 8, 'adj_survive': 1, 'mask_nodes': 19965, 'next_psd': 7957}]
```

[Response108.lean](../sims/Response108.lean), exact blob dfa1d30cb64dc979a91a7736f98fa44e0ba0ae11, locally compiled with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), warningAsError=true, followed by leanchecker. Sixteen theorem declarations (15 named axiom reports plus sq_nonnegative) checked. All reported dependencies are propext, Classical.choice, Quot.sound only; no sorryAx. The formalized energy sandwich takes an exact endpoint/stub list permutation to three copies of the vertex list, rather than assuming an arbitrary numerical degree constraint. It also checks the 2x2 PSD determinant test, inverse-order comparison from attained variational maxima, and balanced integer degree-pair lower bound. Full graph-to-matrix, Schur, rank, girth counting and exhaustive search bridges are analytic/Python, not kernel-certified.

## Stronger affine label and two-response gates

The generic grounded covariance equations of Qfull108 extend to every exposed graph after its direct-frontier adjacency is fixed. Ground at vertex 0, eliminate saturated interior vertices (other than ground), and represent the unknown frontier covariance by a symmetric matrix X. For exposed vertices u,v, the exact resistance is

    r(u,v) = r_wired(u,v) + (z_u-z_v)^T X (z_u-z_v),

where z is the vector of harmonic frontier weights, and r_wired is obtained by grounding the entire frontier. This follows from the block inverse formula, and is affine in entries of X. The known boundary metric and all exposed edge resistances impose exact linear equalities. In particular every exposed edge e has label l_e in {1,2} with m r_e=2m/3-l_e. At a cubic vertex x with neighbors y,z,w the prior exact local identity is

    m r(y,z) + 2 l_xy + 2 l_xz - l_xw = m.

Even when x has only two exposed neighbors y,z, the third label l_xw is a separate integer variable for its unique remaining stub. This is valid regardless of the identity of w. More generally every residual stub has its own discrete label after all direct edges have been fixed (cross edges are distinct, with exactly one endpoint in the known graph). The label sum over known and stub edges is bounded using m and the possible cubic total vertex counts, with every unexposed internal edge contributing one or two. Known pentagon stems (including missing stubs) are forced to label 1. This gives many additional integer constraints after exact elimination of continuous X, and valid PSD cuts on X. Every LP rejection is backed by an integer-verified Farkas certificate; the separate integer equation gate is exact. A failed proposal or solver does not exclude.

A second Loewner bound accompanies the earlier entrywise Woodbury budget. Since D-F^T K F <= D <= diag(6-k), both full matrices are positive definite and inversion reverses order, so

    R0 >= sum_f (Wf)(Wf)^T/(6-|f|).

Thus two independent PSD directions (M and R0) can constrain the same incidence-mask counts in a rational LP. Eigenvectors merely propose integer directions; each inequality is exact, and any infeasible LP must have an exact integer certificate before rejecting. Qdeep108.py implements both extensions. Its initial CI run 48628265957 failed on converting large exact row integers to float before row scaling; that run certifies no exclusions. Commit 97d7a1ad repairs the proposal solver by exact rational row scaling before float conversion, retaining the original integers for certificate verification. The retry workflow consumes only the prior unresolved-mask artifact, avoiding a repeated full W enumeration. The successful pinned retry is run 48628817048, job 149446845766, artifact 16446562532: FINAL TARGETS 5 retained 0. All five formerly retained m=64 masks are exactly excluded. This completes m=64, leaving 147 W-configurations at m=65..75; see [all-pair budget successor](q1-pair-budget-agent108.md) for proof details and the stronger gate.
