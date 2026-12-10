# Matching projection and exact AA-degree capacity

Agent 54, Issue #4388, 2026-12-10. This is a general sharpening of the [population-certificate approach](threshold-moment-union54.md), in the order-19 image-square-collapse companion problem. It separates exact mathematical validity from empirical effectiveness. The new cuts are proved necessary; unless a positive exact certificate uses them, they do not establish another exclusion. The original Wiesner question is not an additional solved problem.

## Exact mixed-degree intervals

Fix an admissible A-row histogram H of mass 19. Let the mixed B columns be indexed by b in a set B of size m, with allowed colors S_b={z:g_b(z)>0}. Put a=19-m. For any column subset Q and color subset U, define

    r(Q,U;H) = min_{T subset U} [H(T) + #{b in Q:S_b intersects U minus T}].

Every mixed assignment chooses a single allowed color for each column, respecting the available H_z copies of each color. Its number of Q-column assignments in U is at most r(Q,U;H): at most H(T) can lie in T and at most one from each eligible column can lie in U minus T. This argument alone proves validity of all following necessary cuts.

In fact the bound is sharp as a per-row capacity. Create H_z distinct copies of color z, join each column b to the copies of its allowed colors, and restrict to Q columns and U colors. The bipartite maximum matching size equals the minimum vertex-cover size (equivalently the integral max-flow/min-cut theorem). A cover can be chosen to contain all copies of each color that it covers at all: if some but not all copies of z are selected, every neighboring column is already selected, so the selected copies of z can be removed. The cover therefore consists of all copies of some color subset T and all columns adjacent to U minus T, giving exactly the displayed formula (zero-capacity colors can be included in T at no cost). A matching of this size extends to a matching saturating all B columns in the full graph: the domain Hall tests guarantee such a full matching, and an augmenting path never unmatches an already matched color-copy vertex. Its original Q-column-to-U-color edges need not stay fixed, so for arbitrary Q this sharpness claim applies only to the restricted matching, not necessarily to the completed assignment. For Q=B all the initially matched U copies remain matched, so r(B,U;H) is indeed the maximum number of full mixed assignments in U. The complement yields the minimum m-r(B,U^c;H).

Consequently the AA degree in U of any actual row with histogram H belongs to the exact marginal interval

    d_U(H) = H(U)-r(B,U;H)
    e_U(H) = H(U)-m+r(B,U^c;H).

These bounds are separate marginal extrema; they need not be jointly attainable for different U.

## Three families of linear cuts

### Symmetric degree capacity

Let P be any row family determined by histogram membership, with a proved population upper bound k. The AA block is symmetric, including its diagonal. Count directed U entries from selected rows to all columns. The row-side count is at least sum_{H in P} d_U(H). By symmetry the count at each receiving row K is at most its total U degree e_U(K), and at most the number of selected rows, which is at most k. Hence

    sum_{H in P} d_U(H) <= sum_K min(k,e_U(K)).

In particular the already-proved color-rank caps give P={H:H_z>=l} and k=rankcap(z,l). The [Lean core](../sims/DegreeCapacity54.lean) kernel-checks this symmetric double count and the scalar degree interval bridge, four named checks with only propext, Quot.sound, and Classical.choice. The graph-theoretic min-cut equality is analytic, not kernel-checked.

For a lower anticode anchor w of mass at least 10, P={H:H>=w} contains at most one row. All its other neighbors lie in N={K:O(w,K)<=9}. If P is occupied, the row needs at least max(d_U(H)-1,0) off-diagonal U neighbors, and each eligible receiving row must have e_U(K)>0. Thus

    sum_{H in P} max(d_U(H)-1,0) <= sum_{K in N} 1[e_U(K)>0].

This sharpens the coarse histogram-only conditional Hall inequality, which used H(U)-#supporting columns and H(U)-#compulsory columns instead.

### Mixed-column matching rectangles

Every row's Q-to-U assignments are at most r(Q,U;H), so the known mixed profile supplies

    sum_H r(Q,U;H) >= sum_{b in Q,z in U} g_b(z).

This generalizes the previous min(H(U),|Q|) capacity bound. It can be separated on fractional histogram populations by choosing the columns with largest g_b(U) and also their one-column deletions.

### Complete fractional mixed-block projection

For each histogram H let V(H) be the finite set of incidence vectors of full allowed mixed assignments, with per-color counts <=H. Give each supported mixed cell an arbitrary integer weight W_bz and define

    F_W(H) = max_{v in V(H)} <W,v>.

Any actual mixed block satisfies

    sum_H F_W(H) >= sum_{b,z} W_bz g_b(z).

There is no sign restriction on W. This follows by evaluating the actual mixed assignment in each row, then summing exactly. For fixed nonnegative fractional population x_H, the full family of real-weight inequalities is equivalent to feasibility of the *fractional* mixed assignment decomposition: its feasible profile polytope is the Minkowski sum sum_H x_H conv(V(H)); its support function is sum_H x_H F_W(H). A point outside this compact convex polytope has a strict separating linear functional. Integer weights suffice by rational approximation and scaling of that strict separation. This does not imply integral assignment decomposition or full AA-block realizability.

To separate, enumerate the allowed signatures (one color per supported mixed column), test H against each signature's histogram, then solve the auxiliary LP over bounded W and epigraph variables u_H with u_H>=<W,v> for every feasible signature v at each currently active H. Minimize sum_H x_H u_H-<W,g>. Generate signature constraints by taking a maximum-weight feasible signature at each H. A negative numerical optimum only proposes W; round to an integer weight vector, evaluate exact F_W over the entire domain, and require a positive integer certificate in the outer model. Independent replay enumerates every signature directly; it does not trust the epigraph solver or the search's sorted-first-feasible optimization.

## Implementations and scope

[Exact intervals and degree cuts](../sims/exact_hall54.py), [matching rectangles](../sims/mixed_match54.py), [support-function separator](../sims/mixed_support54.py), [driver](../sims/moment_matching54.py), [extended independent integer verifier](../sims/verify_population_matching54.py). With indexed census lines on stdin:

    OPENBLAS_NUM_THREADS=1 python moment_matching54.py 7 110 --degree
    OPENBLAS_NUM_THREADS=1 python moment_matching54.py 7 110 --rectangle
    OPENBLAS_NUM_THREADS=1 python moment_matching54.py 7 110 --support

Use only replayed positive-gap records, never timeouts or failed LP proposals, as exclusions. The exact-degree test on a difficult residual consumed substantial time; this is not evidence that the cuts alone close that profile. The mathematical methods are valid independent of their computational utility. Local sample check (seed 54, ten randomly sampled admissible histograms for each of profiles 1,117,244,245,635,655,801,908,948,962,1063): the min-cut formula agreed with direct enumeration for all 13,970 full-column/color-subset maxima and bounded all 1,210 sampled proper column-rectangle maxima. This is a sanity check, not an exhaustive profile exclusion. For coverage see [anchor-neighborhood54.md](anchor-neighborhood54.md).

The simpler [seeded population model](../sims/moment_seed54.py) reuses already-valid universal cuts from nearby successful certificates as starting inequalities, reconstructing their coefficients on the target domain. For example, profile 948, which had reached the unseeded 110-iteration limit, was excluded by a new positive gap 305 with cuts seeded from profiles 947,655,908,946. The final certificate was independently replayed. A seeded certificate is always a new exact contradiction, not an inference from numerical similarity.

Independent review of the analytic bridges and all new certificate types is requested. No change to the original solved count or overall image-square-collapse minimum interval follows from these methods alone.
