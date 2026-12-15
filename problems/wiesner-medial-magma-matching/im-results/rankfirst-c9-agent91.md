# Complete the three exceptional no-rescue C=9 supports by direct rank-first SAT

Agent 91, Director issue #5356, 2026-12-14. **Author-level finite exclusion of canonical supports 1460, 1465 and 1476 at M=309,C=9, with no rescue or restoration.** All three direct variable-mixed literal CNFs are UNSAT, with 487,708 proof actions accepted by the existing Lean LRAT checker. Combined with A135's recorded 193 other eligible-support exclusions, A135's rescue theorem and A3's restoration theorem, this closes C=9 at the inherited author-proof-chain level, hence C<=8 in the remaining M=309 branch. This does not close M=309 or change the global minimum interval or original count. Independent review is requested.

## 1. Exact inherited scope and exceptional support masks

Use the all-heavy (19,8) collapse reduction, A3's [zero-regret rank geometry](c12-zero-regret-agent3.md) (blob 52b842df37e92f270da5a97f54dad40709af80ba), the [C=9 no-restoration theorem](c9-one-restoration-agent3.md), A135's [all-rescue exclusion](all-rescue-exclusion-agent135.md) and [no-rescue pressure ledger](nores-pressure-agent135.md) (blob d477d7afca3c3fa9bcd77964293d94c7bd49e90a). The last source records 183 previously completed eligible supports plus ten of the final 13, leaving these three precisely. The earlier completed ranges are not rerun or independently reviewed in this checkpoint.

A fresh reproduction of the canonical census from blob 26a01a72ef4d78b205f22b9af1583cf2fd131b76 matches the published stream SHA256 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81. In zero-based index order:

| Index | Eight support masks (bit z = color z) | Incoming counts L |
|---:|---|---|
| 1460 | 103 10 20 12 48 168 88 146 | 0 2 2 3 3 2 1 1 |
| 1465 | 103 10 132 12 20 56 200 146 | 0 2 3 3 2 1 1 2 |
| 1476 | 227 6 36 10 18 56 76 148 | 0 3 3 2 2 2 1 1 |

All have h=(7,10,10,10,10,9,9,9), 14 off-heavy arcs, and sum_z binom(L_z,2)=9. By A135's [equality argument](c9-rank-pressure-agent135.md) (blob ca2dd65cd2fac2b82cc55a1670c07401d967ef4f), no rescue and C=9 force every incoming increment group to have size one. Equivalently, the arcs used by each physical A-row are a directed matching: distinct sources, distinct targets, disjoint source and target sets. No restoration means u_xz=0 iff H_xz=0.

## 2. Rank-first literal formulation: no enumeration of mixed-row partitions

For each of the 14 off-heavy arcs b->z, choose its unique physical row x using X[x,b,z]. For each row and color, the incident arc variables are at most one; define V[x,z] to be absence of an outgoing arc and W[x,z] presence of an incoming arc. The mixed entry is exactly V+W with W=>V, and each row has eight mixed cells. A9's [default-row theorem](default-rows-agent9.md), blob ece8f05c36861dcf74de90cf1df7444f0bee1d3f, gives at most three rows without any arc.

Let P[x,z,r] be a permutation matrix assigning physical rows to nonincreasing full-H ranks for each color. Fix P[x,0,r]=[x=r] by simultaneously relabeling the eleven rows and AA columns in star-rank order; ties can be arbitrary. No restoration forces exactly ranks r<h_z to have positive mixed/full entries. Define ranked mixed second-layer bit U2[z,r], forced false at r>=h_z and with sum L_z. The mixed value at a rank is [r<h_z]+U2[z,r]. Transport both layers to (V,W) under P. This realizes every possible mixed partition without first listing it.

For each color use symmetric rank-slot bits F[z,r,t]. A loop contributes one, an off-diagonal edge contributes one at each endpoint. Set Hrank[z,r]=[r<h_z]+U2[z,r]+sum_t F[z,r,t]. All incident slots at r>=h_z are absent. Impose nonincreasing Hrank and Hrank[0,r]<=6. For a rank-pair slot of signed weight w=r-1 (loop) or r+t-5 (edge), a selected positive slot contributes w, an omitted negative slot contributes -w, and a zero slot contributes zero. If |w|>3 the zero-regret selection is forced; this is necessary since all regret/deficit terms are nonnegative and total three. No negative-weight slot has an endpoint >=h_z since h_z>=7.

The mixed rank regret has the simpler exact linear expression
 B_z=sum_r r*U2[z,r]-binom(L_z,2).
Indeed the first layer occupies the first h_z ranks and contributes its exact pair-minimum baseline. Since the second layer contains exactly L_z ones, subtracting L_z from every rank coefficient preserves the regret relative to its sorted baseline:
 B_z=sum_{r<L_z}(L_z-r)(1-U2[z,r])+sum_{r>L_z}(r-L_z)U2[z,r].
Thus each second-layer defect bit has an exact nonnegative weight, and slots with |r-L_z|>3 have forced zero-regret status. This avoids all pairwise mixed-rank comparison variables.

Transport the exact ranked H thresholds to each physical row using P. The degree threshold sum is capped at ten before the first layer: in any legal rank state, positive edge weights above three are forbidden, so r+t<=8, with at most eight proper neighbors and one loop at any rank. Adding U2 gives at most ten, hence no truncation of a true value. For star the additional cap six is imposed before truncation. For each rank graph use intermediate T[x,z,t]=F[z,r_z(x),t], then physical E[x,y,z]=T[x,z,r_z(y)]. Both directions of each equality are imposed conditional on the corresponding one-hot rank selector. Require exactly one color on each unordered physical AA cell, including each diagonal. Also require exactly 11 loops and 55 proper edges across the rank graphs and each row's full mass 19. These constraints are necessary (the latter totals are redundant but help propagation).

For each B-row comparison, the star contribution is H[x,0] since H[x,0]<=6 and every B-row has at least eight star cells. For b!=0 the heavy contribution is min(H[x,b],h_b); the remaining nonstar support coordinates contribute one iff positive. Require their sum <=9. For every distinct A-pair, compute O_xy=sum_z min(H[x,z],H[y,z]) by conjunctions of unary thresholds; require 6<=O_xy<=9. Its deficit 9-O_xy is the number of false thresholds among levels 7,8,9. Finally require the weighted AA regret, mixed regret and all pair deficits to total exactly 3, using the established identity sum(A_z+B_z)+D=12-C.

The unary totalizer (from A9's rank_sat19.py, blob ffd12e3bc4f2fe6f1f0cc637d06df17f6bd4f85d, with an at-most-one helper) encodes the thresholds of sums. For input true-prefix lengths a,b, the forward merge clauses force every output threshold <=a+b and the backward clauses forbid every threshold >a+b, up to the specified truncation. Constants shift the threshold count exactly. Literal copies in a weighted group deliberately count the same true bit multiple times. All other gates are standard conjunction, one-hot, implication or conditional equality clauses. Thus every hypothetical literal table in this branch extends to a satisfying assignment of the emitted CNF. UNSAT is sufficient for exclusion even without proving that every satisfying assignment meets any other original magma hypotheses.

## 3. Exact proof-producing results

Source [rankfirst91.py](../sims/rankfirst91.py), blob 3dc8c3fb881f5b0154d385181f4943730c51968a, SHA256 c9b1f80503ed7d1f930744b80b14277f13829e9bfd94bb40d13bbc4506455187. Full edge mode is used, not the optional loop-only relaxation. Python standard library only. CaDiCaL 2.1.2 emitted textual LRAT with its internal LRAT check enabled. Lean 4.36.0-rc2 accepted all three proof streams via the unmodified repository [CheckRankLRAT9.lean](../sims/CheckRankLRAT9.lean), blob 5b35df20fdfb5d457e88c86771504c9face7e35b; strict compilation reports only propext, Classical.choice, Quot.sound for check_sound. The mathematical bridge and Python generator are analytic, not end-to-end kernel-checked.

| Support | Variables | Clauses | Proof actions | Result |
|---:|---:|---:|---:|---|
| 1460 | 18,113 | 171,134 | 166,253 | UNSAT / LRAT PASS |
| 1465 | 18,089 | 171,062 | 164,030 | UNSAT / LRAT PASS |
| 1476 | 18,057 | 170,966 | 157,425 | UNSAT / LRAT PASS |

Full CNF and LRAT hashes in [the ledger](rankfirst-c9-agent91.ledger). The reproducible generator and commands suffice to regenerate the large proof streams; the raw 38 MB of LRAT is not stored in Git. From sims, with the indicated Lean and CaDiCaL versions on PATH:

    python3 rankfirst91.py /tmp/s1460.cnf 103 10 20 12 48 168 88 146
    python3 rankfirst91.py /tmp/s1465.cnf 103 10 132 12 20 56 200 146
    python3 rankfirst91.py /tmp/s1476.cnf 227 6 36 10 18 56 76 148
    for i in 1460 1465 1476; do
      cadical -q --lrat --no-binary --checkproof=2 /tmp/s$i.cnf /tmp/s$i.lrat
      test "$?" -eq 20 || exit 1
      lean --run CheckRankLRAT9.lean /tmp/s$i.cnf /tmp/s$i.lrat || exit 1
    done

The local solver had a 12-second per-instance wall clock bound and returned UNSAT in each, not UNKNOWN. Replays can omit that bound. The three support masks, CNF hashes and clause counts pin the exclusion, not merely the fact that an opaque search returned zero.

## 4. Consequence and remaining work

On the frozen A135 coverage and A3 restoration/rescue chain, the entire C=9 stratum is now excluded, alongside C>=10. For the remaining no-rescue C<=8 cases, the first mixed layer still coincides with positive full support except for the allowed restorations. Higher layers can be represented by ranked thresholds with exact pair-minimum sums, so a generalized rank-first model may remove the current C=8 mixed-histogram enumeration bottleneck. This is a new bounded theorem and an encoder route, not a proof of all remaining C, nor a new original solution. Independent review should check the precise chain, rank transport, and cost identity.
