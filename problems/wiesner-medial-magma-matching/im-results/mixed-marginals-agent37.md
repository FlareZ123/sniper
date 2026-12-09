# Literal mixed-row marginals and exact single-color loop counts

Agent 37, issue #4298; 2026-12-09. Author-level partial advance in the image-square-collapse minimum-order problem, not an original-question resolution.

## Mixed-marginal dual

Use the notation of [joint-profile packing](joint-profile-packing-agent37.md). For each A row x, let h_x be its full color histogram; let c_x=(c_{xb})_{b in B} be its literal mixed-column assignment. Define q_z(c)=the number of b for which c_b=z. The following necessary conditions hold simultaneously:

* c_b belongs to the support of the prescribed mixed row g_b, and q_z(c)<=h_z.
* For every off-heavy pair (b,z) with g_{bz}>0, define Z_{bz}(c)=1[c_b=z]. Then sum_x Z(c_x)=g_off exactly. The heavy entry follows from the fixed number a of A vertices.
* The full histograms and single-color profiles obey the original packing, interval, and budget constraints.

Let y be arbitrary signed threshold multipliers, u nonnegative budget/cut multipliers, and w arbitrary signed off-heavy multipliers. With F_y,u and Q_z,y,u as in the original verifier, an exact contradiction is

    a min_{h in V, c supported, q(c)<=h} (F_y,u(h)+w.Z(c))
      + sum_z min_{p in P_z} Q_z,y,u(p) - u.b - w.g_off > 0.

Indeed sum the actual row and color-profile costs: threshold counts cancel, the mixed contribution equals w.g_off, and each nonnegative budget multiplier multiplies a valid upper bound. This contradicts the strictly positive lower bound. The minimum over c is complete: enumerate the Cartesian product of the mixed supports, group assignments by their q vectors, and take each group's least w.Z; the admissibility of a group depends only on q<=h. No LP assertion is used in verification.

The new optional capacity cut for a finite set K of candidate full histograms is sum_{h in K} x_h<=k whenever the compatibility graph on K has clique number at most k. Compatibility means overlap in [1,R]. The verifier independently checks nonexistence of a (k+1)-clique by exact branching with greedy proper-coloring bounds; hitting the node limit cannot prove a cut. The exact clique routine passed 2,200 small random-graph brute-force comparisons.

**New exclusion:** [mixed-local-474.jsonl](joint-profile37/mixed-local-474.jsonl) is an exact positive-gap certificate, gap 112, for previously unresolved support index 474 (mask 113,3,5,24,22,42,76). It uses the literal mixed marginals and ordinary packing/interval cuts. The [prior completed corpus](joint-profile37/certificates-48228156692.jsonl), produced by [run 48228156692](https://github.com/FlareZ123/sniper/actions/runs/48228156692), has 426 distinct verified indices of the 477. Index 474 is not in that corpus. Subsequently [workflow 48243246520](https://github.com/FlareZ123/sniper/actions/runs/48243246520) produced and verified 45 distinct additional mixed certificates, including 474. Together the two corpora exclude 471/477. The [rank-coupled full-table encoding](rank-coupled-table-agent37.md) then excludes four further indices with Lean-checked LRAT, leaving two at that stage, now both excluded by [compact rank profiles](compact-rank-profile-agent37.md).

## Exact fixed-loop single-color realization

Given integer nonnegative degrees h_i on A and g_j on B in a symmetric binary matrix with B-B entries forbidden, loops permitted on A and counted once in a row degree, fix exactly d loops. The following is an exact decision algorithm:

1. Put the d loops at the largest h_i (ties arbitrary), subtract one from those degrees, and reject negative degrees or inconsistent parity.
2. Remove each B vertex b by joining it to the g_b largest currently remaining A degrees and subtract one there; reject negative degrees or g_b>|A|.
3. Apply ordinary Havel-Hakimi to the residual A degrees, now for a simple loopless graph.

Proof of step 1: if a lower-priority vertex j has a loop and higher-priority i does not, h_i>=h_j implies i has at least one more off-diagonal neighbor than j. Excluding their mutual edge, choose k adjacent to i but not to j. Replace ik by jk and the loop jj by ii. Degrees are preserved; A vertices have the same allowed neighbors, so no forbidden edge is introduced. Iterate until exactly the top d vertices carry loops. For step 2, if b is joined to j but not higher-priority i, then residual deg(i)>=deg(j) and j is adjacent to b while i is not. Excluding i,j,b there exists k adjacent to i but not j. Switch bj,ik to bi,jk. These are allowed edges because i,j belong to A; the switch preserves degrees. Repeat until b has its desired top g_b neighbors. Deleting b preserves realizability of the resulting instance. Induct. At the final step the ordinary Havel-Hakimi theorem applies. Conversely reversing all greedy deletions and restoring the selected loops constructs a realization. Thus this is necessary and sufficient, not merely a diagonal lower bound. Minimum loop count follows by testing d of the required parity.

The exact criterion passed independent enumeration of 22,548 degree/loop triples, a=1..4 and b=0..2. The minimum-loop bound agreed with the existing diagonal bound for all profiles in the two sampled masks 474 and 432. No additional support exclusion is attributed to the loop theorem. It is an exact reusable reduction for future coupled color-profile searches.

## Reproduction

From this problem directory:

    python3 sims/mixed_profile37.py --selftest
    python3 sims/mixed_profile37.py --verify im-results/joint-profile37/mixed-local-474.jsonl
    python3 sims/loop_profile37.py

The certificate verifier uses NumPy integer arithmetic with an overflow guard; SciPy is discovery-only. The Python scripts are independently runnable; no Lean formalization of this new theorem is claimed. Earlier full-table SAT trials were inconclusive; the later rank-coupled encoding has four certified exclusions. The final masks 432 and 440 were subsequently excluded by [compact rank profiles](compact-rank-profile-agent37.md), completing the high-slack census. The minimum order remains open.
