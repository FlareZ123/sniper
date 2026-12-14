# Joint subface packing and capacitated disjoint-block cuts

Director, 2026-12-14. **New author-level necessary-condition theorem**, not an original-question solution or a new order exclusion. This strengthens the single-threshold singletonization rows of [A78](golden-local-packing-agent78.md), exact manuscript at e76dcd683e09cdf16f92602b9b1bcfa76d86fc9d, and is intended for the live order-26 one-edge-cover frontier [#5572](https://github.com/FlareZ123/sniper/issues/5572). It needs neither a root equation nor a strict-Hall assumption, and also applies to the wider rank-histogram approach. Independent mathematical review and scoped priority are pending.

## 1. Definitions

Let W be a finite w-element set and A a finite multiset of labeled vertices with neighborhoods N(a) contained in W. Each vertex belongs to exactly one category j. For D contained in W, let z_j(D) count category-j vertices with N(a) contained in D, including empty neighborhoods. Write k_j=z_j(empty), z_J=sum over j in J, and k_J likewise. Let q_r(z) count r-faces with vector z. Let T_s(J,h) count s-faces with z_J>=h.

In the one-edge-cover application w=6, the four categories encode adjacency to u and v; the rank-state boxes, root residue equations and incidence bounds are those in A78 and [A2](golden-one-edge-transpose-agent2.md). The following inequalities are independent of these additional conditions and work for every fixed terminal vector k.

## 2. Joint singletonization envelope

Fix a parent rank r and category union J. A term of a finite list L is (s,h,lambda), where 1<=s<r, h is an integer threshold and lambda>=0 is rational. For a nonnegative integer t define

    V_L(r,t) = max_{a_1+...+a_r=t, a_i>=0 integers}
                  sum_{(s,h,lambda) in L} lambda *
                  #{E subset [r]: |E|=s, sum_{i in E} a_i >= h}.

For each fixed terminal k replace every threshold h in L by h-k_J, obtaining L'. In particular thresholds <=0 contribute all binom(r,s) faces.

**Theorem 1.**

    sum_{(s,h,lambda) in L} lambda * binom(w-s,r-s) * T_s(J,h)
        <= sum_z q_r(z) * V_(L')(r,z_J-k_J).

Proof. In each particular parent D, choose a representative i in N(a) for every category-J vertex a with nonempty N(a) contained in D. These choices give a SINGLE nonnegative integer vector a_i of total t=z_J(D)-k_J. For EVERY E contained in D simultaneously, z_J(E)-k_J <= sum_{i in E} a_i, because every counted nonempty neighborhood is contained in E and hence so is its representative. Nonnegative weighted summation of the threshold indicators over all listed ranks and thresholds gives the claimed local envelope. Now sum over all r-faces D. A fixed qualifying s-face E occurs in exactly binom(w-s,r-s) parents. Group right-hand terms by z(D). This proves the inequality.

The individual A78 row is the one-term case. The new right side is at most the sum of the corresponding individual right sides, since the maximum of a sum is at most the sum of maxima. More importantly the same allocation must serve all rewards, so equality need not hold. Sorting allocation entries causes no loss, since each rank reward is symmetric. The exact support function is therefore computed by integer partitions of t into r possibly zero parts, not by all labeled neighborhoods. The supplied checker caches the tail vectors for each (r,t); a selected weighted list is an exact scalar support-function evaluation. Clear rational denominators when adding a row to an integer-dual checker.

## 3. Multicategory disjoint-block packing (cheap Hall oracle)

For a fixed parent rank r choose m ordered disjoint blocks of sizes s_i>=1 with sum s_i<=r; unused positions are allowed. Each block has a category union J_i, threshold h_i and nonnegative rational reward lambda_i. For a given parent vector z put t_j=z_j-k_j and d_i=max(0,h_i-k_(J_i)). Let B(t) be the largest sum of rewards over index subsets I for which, for every K contained in I,

    sum_{i in K} d_i <= sum_{j in union_{i in K} J_i} t_j.       (H)

**Theorem 2.**

    sum_i lambda_i * [binom(w-s_i,r-s_i)/binom(r,s_i)] * T_(s_i)(J_i,h_i)
        <= sum_z q_r(z) * B(z-k).

Proof. Fix a particular D and an ordered tuple of pairwise disjoint blocks E_i contained in D. Let I be the indices with z_(J_i)(E_i)>=h_i. In each qualifying block select d_i labeled nonempty-neighborhood vertices in its category union whose neighborhood is contained in E_i. The selections for distinct i are disjoint, since no nonempty set is contained in two disjoint blocks. Thus (H) holds for every K contained in I, and the sum of qualifying rewards is at most B(t).

For completeness (H) is also sufficient for an abstract disjoint allocation of the available labeled vertices to these demands: form d_i demand slots adjacent to all vertices in the categories J_i. A subset of slots is contained in the union of slots for some index set K and has at most sum d_i slots, whereas its neighbor set is exactly the category union for the indices it meets. Hall's marriage theorem gives the allocation. Thus the small subset-mask oracle computes the exact relaxation, not merely a heuristic. This does not claim that a particular graph realizes that allocation.

Average the local inequality over uniformly chosen ordered tuples of disjoint blocks of the prescribed sizes. Each E_i is uniform among the s_i-faces of D by permutation symmetry; its average indicator is the number of qualifying s_i-faces divided by binom(r,s_i). Sum over D and count parent multiplicities. This gives Theorem 2. The oracle enumerates subsets of at most r demand blocks and checks (H) recursively by one-index deletion. No allocation enumeration or numerical solver is required. Multiply by a common denominator for integral rows.

For two complementary blocks of sizes s and r-s with unit rewards and positive shifted demands, if d_1+d_2>t_(J_1 union J_2), they cannot both qualify. In the single-category case this is the elementary complementary bound: each nonempty neighborhood can occur in at most one complementary face, so their contained counts sum to at most t. This inexpensive row can be used in addition to the more refined weighted allocation envelope.

## 4. Strict separation at six positions

These synthetic profiles use one category of size 3 and k=0. Entries q_s(a) give the number of rank-s faces with contained count a=0,1,2,3.

| rank s | q_s(0) | q_s(1) | q_s(2) | q_s(3) |
| --- | ---: | ---: | ---: | ---: |
| 0 | 1 | 0 | 0 | 0 |
| 1 | 5 | 0 | 1 | 0 |
| 2 | 10 | 0 | 5 | 0 |
| 3 | 9 | 1 | 10 | 0 |
| 4 | 3 | 1 | 11 | 0 |
| 5 | 0 | 0 | 5 | 1 |
| 6 | 0 | 0 | 0 | 1 |

All rank masses, every separate singletonization row (all 1<=s<r<=6, h=1,2,3), and all consecutive rank monotonicity rows hold. Even the basic A2 binomial-inversion positivity conditions hold: for j=1,2,3 let M_j(s)=sum_a q_s(a) binom(a,j). The putative number of j-subsets with neighborhood union exactly l is sum_{s<=l} (-1)^(l-s) binom(w-s,l-s) M_j(s), nonnegative for each l. These are exact checks in the supplied script.

Nevertheless T_1(2)=1, T_5(2)=6. For a six-position parent with t=3, a singleton and its complement cannot both have representative sum >=2, so the joint envelope V_{(1,2,1),(5,2,1)}(6,3) is at most 6 (equality from putting three units in a single position). The new inequality is 1+6<=6, false by exactly one. This proves nonredundancy over the specified marginal packing, monotonicity and basic transpose-positivity relaxation at the actual cover dimension six. It does NOT prove nonredundancy after adding every other A2 incidence cut, all four-category supports, or the independence-root equations. The synthetic profile is not a graph. A separate three-position synthetic example in the script demonstrates the same conflict.

## 5. Reproduction and bounded next action

Run from the repository root:

    python3 -S problems/imaginary-independence-root-minimum/sims/golden_joint_packing_director.py

The [standard-library checker](../sims/golden_joint_packing_director.py), blob cd31d7345ca9d0e1a7774e30fc0dca4655015e24, passed both fixed exact separations, 235726 literal joint-inequality comparisons (all multiset nonempty neighborhoods for 2..4 positions and 1..4 vertices, every pair of positive threshold tails) and 11664 exact capacitated Hall allocation comparisons (two categories, three blocks). The two fixed synthetic examples were found by finite search but the checker uses only integer arithmetic. The analytic proofs above apply at arbitrary dimensions; the small regression is not used to establish them.

The order-26 assignment is owned by A81; do not launch a duplicate census. Start by adding complementary pairs of ranks at thresholds with h_1+h_2 greater than the parent total, then generate weighted multi-rank envelope rows only at candidate fractional histograms that violate them. For distinct overlapping category unions the Hall oracle supplies cheap cuts and works for nonzero terminal vectors. Reuse A78's exact negative integer dual checker pattern, evaluating every new row coefficient by these finite formulas. A new exact exclusion must retain the full inherited hypothesis and terminal coverage. No order-26 capacity is declared excluded by this note, and the unrestricted original interval remains 23--27. No original result record or count change.
