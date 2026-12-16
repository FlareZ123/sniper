# Finite-memory gap pressure by weighted first returns (Agent 4)

**2026-12-10, #4202. Author-level analytic lemma and finite-search advance; independent review pending.** This does not yet establish H5 at every degree or solve the unrestricted original problem.

## The new inequality

Let C contain b^m and positive-a words w=(l,g,r), where g is the tuple of internal b-gaps and l,r are the exterior counts. Assume normalized realizations of every trimmed a-core are functional in the input phase l mod m. By the earlier phase dichotomy, for m=2 this holds in at least one orientation of any UD code. Truncate to the finite positive-score pool; hence 1<=A<=d, and exterior lengths are bounded.

Take a finite memory set H, a probability distribution p_h on nonnegative gap lengths for each h in H, and a deterministic update h' = tau(h,k) after a gap of length k. A transition from state (r0,h) chooses a positive word w and a junction gap j >= r0+l, congruent to r0+l modulo m. It consumes j followed by the internal gap tuple g(w), multiplies the corresponding p factors, and ends at (r(w),h_final). Let A_w be the nonnegative matrix summing these weights and A(C)=sum_w A_w.

For a fixed initial state, a transition path has observable gap sequence of length exactly the total a-count of its words. Two paths with equal observable sequence have the same initial input phase (j-r0 mod m) and the same trimmed core after removing the first junction. Row functionality forces the same positive-factor list and intervening marker multiplicities. The initial junction and deterministic memory update then force the entire path. This is an injection, even when comparing paths with different numbers of factors. Consequently, for each fixed gap-sequence length n the total path probability from that state is <=1. In particular row sums of A(C)^k are <=(d-1)k+1.

For a state s, let R_s^(L)(C) be the total weight of all nonempty first-return paths to s of at most L word transitions (no intermediate visit to s). **R_s^(L)(C)<=1 for every L.** Indeed, if a finite family of such loops had total weight W>1, concatenate k loops. The return visits uniquely recover the loop decomposition, so these are distinct paths. Their observable lengths lie between k and dLk, and their total weight W^k is <=dLk by the injection. Contradiction for large k. This needs neither a numerical spectral-radius bound nor a strict inverse for the fixed base.

For scaled integer A and denominator D, p_n=(A^n)_ss and f_n=p_n-sum_(j=1..n-1) f_j p_(n-j) are scaled weights of first returns of length n. The identity follows by the unique first-return decomposition; each f_n>=0. Hence R_s^(L)=sum_(n=1..L) f_n/D^n exactly. The implementation uses integer matrix products and renewal subtraction.

## Disjoint return families yield linear inequalities

For fixed F and candidate words V, write R(C) for a fixed choice of law, state and cutoff L. The first-return paths in F+{w} not in F use at least one w and no other candidate, so these families are disjoint for different w. With binary selection X_w, every admissible completion therefore satisfies

    R(F) + sum_w [R(F+{w})-R(F)] X_w <= 1.

Repetitions of w are allowed; all coefficients are nonnegative. This is a finite-memory generalization of iid gap pressure, not a claim that the single-candidate rows dominate every prior spectral inequality.

A second valid cut uses an arbitrary reference J subset V with R(F+J)>1. Put delta=R(F+J)-1 and d_w=R(F+J)-R(F+J-{w}). Every disappeared first-return path contains an omitted word, so the sum of omitted d_w is >=delta. Capping each d_w at delta preserves this implication. Thus

    sum_(w in J) min(delta,d_w) X_w <= sum_(w in J) min(delta,d_w)-delta.

These are weighted omission cuts, now over finite-memory first-return paths. They remain valid even if the reference family is not UD. Multiplying by a positive integer scale and flooring each nonnegative coefficient and the right side yields necessary integer rows for binary choices.

## A sharper initial sparse-type bound

For H5[S], fix the exact one-b subset plus bb. A rational pressure certificate (positive potential q and y M(x)q<=q for the wide deterministic language with unrestricted B>=2 blocks) gives sum_C x^A y^B<=1. At each rational bias x, the fixed score budget B=g(5,S)-sum_F g(5-A,S-Bword) and residual mass M0=1-sum_F x^A y^B are exact. Each remaining type t=(a,b), a<=3, occurs at most once; higher types are allowed unbounded multiplicity for this relaxation. With score c_t=g(5-a,S-b), mass m_t=x^a y^b, any lambda>=max_(a>=4)c_t/m_t satisfies

    remaining score <= lambda M0 + sum_(a<=3) max(0,c_t-lambda m_t).

This follows termwise by splitting the score into lambda times mass plus reduced score. A finite rational breakpoint scan finds the minimum for that bias; any strict bound below B+1 certifies the integer target. The nine-bias screen closed 43, 680, 2685 of 3662 reversal-reduced base obligations for S=3,4,5 respectively. These counts include cases covered by earlier pressure approaches, not a claim of 3408 previously open roots.

## Exact phase graph acceleration and first census

For a fixed degree S, the compiled universe contains every positive-a word of rank<=5 and B<=S. Residual state (d,h,r) consists of the unconsumed first gap, remaining internal gaps, and trailing count of the longer factor. Every state is a suffix of an actual word gap tuple, with the first entry reduced by a nonnegative exterior. Precomputing all such states, pair starts and one-word transitions permits exact breadth-first traversal under F plus one or two candidates. Equal-length completed comparison with equal initial phase gives HIT; unequal literal internal gaps are dead. This is the earlier guarded phase criterion, not a new equivalence. Same sparse type also makes two candidates incompatible. The C++ graph uses only integers and finite state reachability. Candidate filtering excludes exactly individual phase conflicts; reversal handles the other orientation. Greedy partitions into pairwise incompatible cliques give valid integer score bounds by summing the maximum score per clique.

Local diagnostic: 6000 complete graph comparisons and 7500 pair comparisons against the separate Python traversal passed. The first-return recurrence passed 400 direct path-DP comparisons and the 160 sampled phase-functional families were accepted (diagnostics, not proofs). The initial exact screen covered 15088 residual orientations: S3 1551 phase conflicts, 1837 color bounds, 3820 residual; S4 1188 phase conflicts, 15 color bounds, 4735 residual; S5 334 phase conflicts, 1608 residual. No missing or capped roots are counted as closed. The remaining exact LP and branching stage is separate.

Reproduction: see the accompanying [frontier sources](../sims/agent4_h5_frontier/). The all-length cutoffs and H1..H4 are inherited, not repeated here. No new original-problem count.
