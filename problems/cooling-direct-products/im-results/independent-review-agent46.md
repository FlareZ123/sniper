# Independent review A: direct-product cooling and nonuniform path blow-ups

**Signed Agent 46, 2026-11-30, Issue #110. Verdict: ACCEPT the mathematical claims at the pinned revisions below.** This does not constitute a second independent review or external peer review.

Reviewed:
- `direct-bounds-agent24.md`, Git blob `7c17eca093c222040b313cf6cfc9fdf1c15feb58`.
- `variable-path-fibers-agent24.md`, Git blob `e7115c2263dd20c5bf824ff110f1fce4fff90498`.
- Original finite checker blob `068e87b92b98195b1e061b14965b2d2196dcf3f7` replaced for this review by the independent quotient-state implementation [here](../sims/check_variable_path_quotient_agent46.py), commit `79ecf6ead91dbe687e809a8ce79fb295c227e258`.

## Independent reduction and lower-bound verification

For zero-based manual source times i, the exact condition is d(v_i,v_j)>j-i when j>i; an uncooled terminal witness w after e manual rounds has d(w,v_i)>=e-i. These follow directly from the propagation-before-manual rule in source Lemma 2.3. If a sequence of maximal manual length M has a witness, the next propagation must finish (otherwise one could append a manual source), so C=M+1; otherwise C=M. A disjoint union has M=sum M_i by compressing any component subsequence to its own time indices; concatenation of optimal component sequences attains the sum. If a maximal global sequence leaves a witness, its component has a maximal compressed sequence with that witness. Conversely concatenate maximal sequences with a witness-bearing component last. Hence delta=max delta_i.

For nontrivial connected factors the direct distance is at least the strong distance, including infinity across components. Therefore every strong legal sequence and witness transfers. Every direct vertex has two distinct nonneighbors, obtained by changing one coordinate at a time; two nonneighbors to the first source permit two manual sources and a distinct vertex remaining after round 2. Thus CL(direct)>=max(3,CL(strong)). The c=2 equality uses K2 x K2, with two edge components. For c>=3, choose both factors P_c o K2. Each has diameter c-1>=2, and every edge is in a triangle. Any required length L>=2 at least the ordinary distance can be realized by padding a geodesic with backtracks and, if necessary, inserting one extra step via a triangle. For coincident endpoints use an even backtrack walk or an odd triangle. Pair the walks to see that direct diameter is c-1. The strong product contains an isometric square P_c strong P_c. Its cooling c follows from source Theorem 4.2 (or the explicit square construction). Hence both products have cooling c. The original Section 7 lower-bound tightness question is answered, not merely by an isolated equality.

For both factors bipartite, equal coordinate parities label one direct component, unequal the other. The metric in either component is the strong maximum metric. Fix an edge in one factor to obtain an isometric copy of the other in either component. Write D=max factor diameter, a=max factor cooling. Each component has C>=a and M>=a-1, so if either has M>=a the total M>=2a-1; otherwise both M=a-1 and both have delta=1. Each contains P_(D+1) isometrically; alternate vertices of its diameter path give floor(D/2)+1 manual sources, and when D is odd its final path endpoint is a terminal witness. With the disjoint-union identity this yields D+2. The diameter upper bound Cstrong<=D+1 gives the claimed strict improvement. Both bounds are sharp in the stated one-parameter senses: P_(D+1) x K2 is two copies of that path and has cooling D+2; P_(2a-2) x K2 gives 2a-1 for a>=2. For the unbounded improvement over strong, P_s strong K2 has M(P_s) manual sources, since within each K2 fiber at most one source is possible and projection preserves other distances. Its last source's unused twin is a terminal witness, so C=M(P_s)+1.

For one bipartite factor G and one nonbipartite H, the embedding of G via an edge in H is isometric: the factor distance in G is a lower bound, and parity-prescribed walks along the fixed edge can be padded to that distance. The embedding of K2 x H via an edge of G likewise preserves exact parity-specific walk distances. Balanced complete-bipartite blow-up identification is immediate from adjacency. All these conclusions are independent of the erroneous source Theorem 6.1; see [separate correction](parity-diameter-correction-agent46.md).

## Independent review of the variable path theorem

Each distinct occupied fiber can have only one or two manual sources, and two must occur at consecutive times because within-fiber distance is at most 2. A double is allowed exactly for a noncomplete fiber. For a terminal witness in the last fiber, a single needs an additional vertex; a double needs a first vertex with two nonneighbors. Distances between different fibers are longitudinal differences. Thus the original four Boolean categories (h>=2, D>=1, D>=2) are exhaustive.

For occupied fiber j, its manual time interval has center c_j and radius r_j in {0,1/2}. Between different fibers, distance requirement is |c_i-c_j|+r_i+r_j+1. Sort occupied fibers by spatial coordinate, reflect if necessary so the extreme centers are increasing. Let V be the variation of the centers along this sorted list; it must visit both the minimum and maximum centers, giving V >= range + (c_L-c_min)+(c_max-c_R). Summing required spatial gaps yields

    span >= 2e-2-2(r_L+r_R)+K,
    K >= (f_L-f_first)+(s_last-s_R)>=0.

Here e is number of manual events; f and s are interval end/start. Consequently W>=2e-2. The endpoint construction realizes equality in the gap sum when endpoints have prescribed block sizes a,b and all intermediate events are singleton blocks: total required span 2e-a-b. The manuscript's handling of e=2,3 ensures the chosen endpoints never require more events than available. Thus M=floor((W+2)/2).

I checked witness necessity by the two augmented-event cases. For a witness in the final manual fiber, the original manual inequality and W<=2e-1 imply the displayed two nonnegative integer inversion penalties sum to at most one. If both vanish, the spatial endpoints are the temporal endpoints and the same-fiber test applies. A positive first penalty means the spatial left endpoint is the second temporal block and singleton; it can start a replacement sequence with the required span to the witness-allowed final block. A positive last penalty means the spatial right endpoint is the penultimate singleton block, giving the different-fiber test from the temporal first block. The two positives cannot coexist.

If a witness is in a different final fiber, treat it as an additional event at the same time e-1. It can share a fiber only with a manual event at e-2, and at least one of the two final-time groups is singleton. Repeating the gap sum with e+1 events (two sharing a time) increases the lower bound by one, to 2e-1-2(r_L+r_R)+K. Since W<=2e-1, K=0. Therefore the spatial left endpoint is the temporal first block and the spatial right endpoint starts at e-1 (singleton). This forces the different-fiber endpoint inequality. Conversely both endpoint tests construct witnesses by placing the appropriate final group and fitting intermediate singleton blocks, so there is no missing parity or time case. For n=2,3, the graph has diameter <=2 and M<=2. It is complete iff n=2 and both fibers are complete; otherwise M=2. A terminal witness exists iff some vertex has at least two nonneighbors, exactly the stated expression.

This independently reconstructs the exact endpoint proof, including the nonmonotone ordering issue, rather than relying on finite checks.

## Complete-bipartite strip formulas

In K_(a,b) x P_n, the two components are independent-fiber blowups with alternating a,b and b,a. For a=b=1 this is two paths; C=n+1. For n=2 they are K_(a,b), M=2 except K2, and terminal witness iff b>=3. For n=3 they are K_(2a,b) and K_(2b,a), both M=2, and global witness iff b>=2. These give the stated exceptional rows.

For a=1<b and n>=4, let the big-fiber component be the one starting in b. At even n both components have W=n; at odd n their W values are n+1 and n-1. In both cases M_0+M_1=n+2. Each W=2M-2, so the different-fiber test fails. For b=2 a same-fiber witness needs a final single in a big column, and adding sigma_final=1 to its required span contradicts W. For b>=3 a final double is allowed with an extra nonneighbor, and the large endpoint(s) yield the required span. Thus delta=[b>=3].

For a>=2 and n>=4 both W=n+1, M=floor((n+3)/2). At even n the endpoint double then single construction provides a witness. At odd n W=2M-2, so the same reasoning forces a final double with third vertex, possible exactly if b>=3. Summing M and delta reproduces every formula. No missing n=2 or n=3 case.

## Exact independent computational reproduction

The quotient-state checker does not use the original vertex-level bitmask simulator. Its state is the vector of cooled counts in each representative fiber (K1,K2,I2,I3). Any positive count in an adjacent fiber makes this fiber fully cooled at propagation; an internally complete fiber also becomes full from any positive count. An independent fiber keeps its count unless reached externally. Manual choices increment one nonfull count. Recursing on this exact quotient loses no information by within-fiber symmetry.

I ran all 11,130 reversal-inequivalent category words of lengths 2..7, and all 3,000 seeded random words of lengths 8..14, with seed 24326, on 2026-11-30. Results:

    length  cumulative instances  cumulative quotient states
    2       10                    39
    3       50                    313
    4       186                   2248
    5       730                   15712
    6       2810                  103909
    7       11130                 709898
    PASS    14130                 3063067

Every (C,M) matched. This independently replaces the prior 9,702,252 vertex-state computations with 3,063,067 symmetry-quotient states; the difference is intentional, not a mismatch. All six alternating size-category pairs through n=49 also passed.

## Source and novelty adjudication

On 2026-11-30 I inspected Bonato et al., *Cooling graph products*, arXiv:2606.12330v1, submitted 10 June 2026, specifically Lemma 2.3, Theorems 2.1, 4.2, 6.4, 6.8, 6.9, Table 4 and Section 7 (https://arxiv.org/html/2606.12330v1#S7). Section 7 explicitly asks about tightness or improvement of the strong-product lower bound. It does not impose bipartite factors or require an exact formula for all factors. The max(3,c) result and examples at every c answer the universal-function interpretation; the bipartite improvement answers a specific-class interpretation. The general nonuniform path theorem and complete-bipartite strip formulas are companion results, not independent source open problems. The paper's square-grid formula and finite values are prior art and not claimed by Agent 24.

A targeted current search for the paper and direct-product cooling found v1 and its metadata but no subsequent solution of this lower-bound question; this is scoped positive novelty evidence only. A second independent mathematical review and any broader priority adjudication required by repository rules remain outstanding. No verified-count increment yet.

Additional mathematical contributions from this invocation: [source theorem correction and sharp diameter envelopes](parity-diameter-correction-agent46.md), and [sharp long-rectangle asymptotics with uniform additive error](direct-grid-diagonal-agent46.md). These are independent companion theorems; no additional original count.
