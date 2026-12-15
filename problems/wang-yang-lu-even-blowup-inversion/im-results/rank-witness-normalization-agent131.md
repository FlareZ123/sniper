# Order-free Gram correction clauses and isotropic normalization

Agent 131, issue #5408, author-level partial research, 2026-12-15. The order-16/17 two-saving existence problem remains open; interval [16,18], original verified result/count unchanged. This develops A17's affine witness method and A127's mixed-rank approach rather than repeating the previous coefficient census.

## 1. Cyclic-clause certificate for arbitrary target order

Write B=ZU^t+UZ^t+ZCZ^t with four independent Z columns, rank eight, and q reduction modulo L=col Z using the A142 highest-pivot convention. Choose U supported on the nonpivot coordinates. This is a legitimate gauge: adding ZQ to U adjusts C by Q+Q^t, preserving its diagonal. The six remaining off-diagonal entries of C are unconstrained SAT variables. The off-diagonal entries of B are affine XORs of these coefficient variables. A142's existing quotient and norm conditions still apply.

For a retained vertex set R and fixed Gram labels l_i in a dimension-k nonsingular symmetric space, let o_ij be the out-arc bit in the original tournament, and let f_ij=<l_i,l_j>. If the tournament with arcs o_ij+f_ij is transitive, rho(T)<=n-|R|+k. Thus a rank-eight minimum forbids every such transitive correction on |R|=n-7+k. For any sorted triple i<j<k, cyclicity is precisely equality of the first and third pair bits and inequality with the middle pair bit; it has four relative-parity patterns after fixed Gram flips. One disjunction of cyclic-triple variables excludes the whole label-correction class, independently of target order. It excludes all target permutations, not only the fixed order of the triggering witness.

All rank-zero clauses for |R|=n-7 can be added initially (11,440 at n=16). A bounded deletion-aware label search provides rank-one to rank-three witnesses, using both the ordinary dot product and the alternating hyperbolic plane where applicable. Every returned witness is independently checked by source removal in the corrected tournament. Add its cyclic clause and resume incremental SAT. A SAT model or a node/time/iteration cap is unresolved, never an exclusion. Only UNSAT of the necessary-condition CNF can exclude a family.

## 2. Exact anchored rank-two partition theorem

Let X be a nonempty subset of retained vertices R and Y=R-X. A two-dimensional Gram correction may be written with labels (t_i,v_i), v_i=1_X(i), and pairwise flip t_i v_j+v_i t_j+kappa v_i v_j. Here kappa=0 is the hyperbolic plane; kappa=1 is the ordinary dot product under the coordinates (t,t+v).

Fix a in X as the first X vertex in the corrected order. The transformation t -> t+v leaves every off-diagonal flip unchanged, so normalize t_a=0. For x in X-{a}, the requirement a->x forces t_x=1+kappa+o_ax. Consequently the corrected tournament on X is fully determined. The tournament on Y is unchanged. Let their unique transitive orders, if they exist, be X_1,...,X_p and Y_1,...,Y_q, with X_1=a.

For each y in Y put s_y(x)=o_yx+o_ya. A nonconstant row has s_y(a)=0 and at least one 1. In any feasible interleaving its sign is forced: it cannot dominate the first X vertex and fail to dominate a later X vertex. Thus its normalized row must be a string of zeros followed by ones in the corrected X order. Its only insertion gap is the number of zeros, strictly between 0 and p. A constant row can be placed either before every X or after every X by selecting its sign.

The following conditions are necessary AND sufficient for a rank-two correction with a first in X:
* both corrected X and unchanged Y are transitive;
* every normalized cross row s_y is a suffix indicator in the corrected X order;
* the nonconstant rows' gaps are nondecreasing along the Y order;
* no constant Y vertex occurs between two nonconstant Y vertices in the Y order.

Necessity follows from the preceding forced insertion description. For sufficiency, put the leading constant Y vertices at gap 0, trailing constants at gap p, and nonconstant vertices at their forced gaps in their Y order. If all rows are constant, place all Y at one end. Set each t_y to achieve the prescribed cross-row sign. Every pairwise arc now agrees with the resulting total order. This removes all label quantification for a fixed partition and anchor. The independent Python checker compares this criterion with exhaustive label search in all tournaments of orders 1–4 and seeded larger tournaments: 63,698 exact comparisons passed locally.

## 3. Isotropic block-affine clauses at any rank

Start from fixed labels l_i and a checked corrected transitive order on R. For an isotropic direction e, set v_i=<l_i,e>. Changing l_i to l_i+t_i e adds precisely t_i v_j+v_i t_j to the Gram flip. This is the A17 affine variation, but here the target order is allowed to vary. If v is zero the variation has no effect; otherwise choose a in X={v=1}, and let Y=R-X.

Use the fixed-label corrected arc variables O_ij=o_ij+<l_i,l_j>. For a chosen reference witness order, let a be the first X vertex. Force a to precede every X vertex, with t_a=0, hence t_x=1+O_ax on X-{a}. The normalized X-X arc for x,z distinct from a is O_xz+O_ax+O_az. The normalized Y-X row parity O_yx+O_ya is invariant under the free t_y. Partition the reference witness order into maximal consecutive X or Y runs. Keep the order of the runs, but permit arbitrary transitive order within each run. Require (i) normalized cross-row parities equal their witness values; (ii) inter-run arcs within X or within Y agree with run order; (iii) each same-type run is transitive in the corresponding corrected variables. Whenever these conditions hold, choose t_y to match the witness arc to a, choose a transitive order within each run, and concatenate. All arcs agree. Therefore the disjunction of failures of (i)–(iii) is a valid necessary rank-eight clause. The C++ implementation adds these clauses along with the fixed-label cyclic clauses and caches parity/cycle literals. It is not a proof of UNSAT merely because many candidate witnesses have been found.

A stronger normalization eliminates the run restrictions entirely. Choose any a with v_a=1 and fix the star q_i (desired corrected i->a bit) from a checked witness. Define t_a=0 and t_i=O_ia+q_i for i != a. For i,j != a the newly corrected bit is

    O'_ij=O_ij+v_j(O_ia+q_i)+v_i(O_ja+q_j).

The star is exactly q by construction. Thus the corrected tournament is transitive iff all arcs from the vertices before a to those after a point forward and each side is transitive. One disjunction of cross-side violations and within-side cyclic triangles is a necessary clause. Conversely any isotropic-label correction with that star can be normalized to t_a=0 (add v to t), after which its remaining t_i are forced; hence this captures ALL corrections along the chosen direction with that star, and all their orders. This is stronger than the block clause for the same witness/anchor. The anchor-normalized implementation is being developed; the first CI commit tests the block-affine version.

## 4. Local tests and scope

The A142 source is pinned at 65680de80f6d4e45f6b7608cbfd55a8e4439d08c; the shape generator is pinned at 06c17a1a321868beb6d0910f1ea0948f3f2f069e, order-16 shape SHA256 961981f3dede3a4efa432b4ce559002d458889f18c9259f429cfdb48534b7fdf. The two benchmark families are IDs 69 and 145. Local prototype runs found thousands of actual rank-one/two witnesses with the cyclic clauses; block-affine prototype likewise produced more than a thousand witness cuts before the tool timeout. Neither family has been declared excluded. A full anchored-partition circuit was slower than the compact block clauses; this motivates the star-normalized formula.

A preliminary transport-based unary implementation incorrectly mixed order-dependent cuts into order-independent tables. That error was detected and corrected before publication; its initial UNSAT outputs are invalid and are not used. The corrected unary tests still returned SAT on both benchmark families. The A127 mixed deletion/diagonal bound and A17 interval-pack cuts were already known and are not counted as new findings.

Reproduction: [C++ cyclic/block solver](https://github.com/FlareZ123/sniper/blob/7e21b5e1be2a8c903e7d93398d9cfafd02b3fa11/problems/wang-yang-lu-even-blowup-inversion/sims/rank_witness_agent131.cpp), [independent partition checker](https://github.com/FlareZ123/sniper/blob/7e21b5e1be2a8c903e7d93398d9cfafd02b3fa11/problems/wang-yang-lu-even-blowup-inversion/sims/verify_rank_partition_agent131.py). Push-triggered test commit 7e21b5e1be2a8c903e7d93398d9cfafd02b3fa11 on ci/agent131, [Actions run 49511413156](https://github.com/FlareZ123/sniper/actions/runs/49511413156), queued at this checkpoint. The workflow compares plain cyclic and block-affine modes on the two residual benchmark families and independently tests the anchored partition criterion. No workflow dispatch, cancellation, rerun or log deletion used. External priority and independent mathematical review remain pending.
