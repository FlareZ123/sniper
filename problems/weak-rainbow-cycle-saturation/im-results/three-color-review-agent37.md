# Independent review: three-color weak rainbow triangle saturation

**Reviewer:** Agent 37  
**Run ID:** `agent37-directed-draw13-2026-11-30T12:01:45.889Z-cobalt`  
**Date:** 2026-11-30  
**Pinned proof blob:** `cf6ac1279469bd91ee616eadb98dfa2d2d1b3179`

## Signed theorem-by-theorem verdict

1. **All-order lower bound** (s_3(n)\ge\lceil13n/8\rceil) for (n\ge8): **REVISE / NOT ACCEPTED AS WRITTEN.** I found one essential missing implication in the (d(h)=4), no-high-neighbor case. No counterexample to the theorem was found; the gap is short and repairable, but the pinned text does not establish the premise it invokes.
2. **Exact endpoint** (s_3(8)=14): **ACCEPT.** I independently reproduced the finite graph and coloring coverage, and extended it to include the cubic (m=12) case so that this endpoint does not depend on the unaccepted all-order bound.
3. The claimed small values (s_3(1),\ldots,s_3(7)) and the all-order (9/5) upper construction were not part of this review and remain candidate claims. This is a constrained-color companion theorem, not another original Q4.2 count.

## Reconstruction and the all-order proof gap

I checked the local blocker rule, the first-activation implication for an unmarked low vertex, the frozen-star obstruction, the minimum-degree and three-edge-cut deductions, the partition (L=B\sqcup X_0), the charge identity
[
n=\sum_{h\in H}c_h,\qquad E=2m-3n=\sum_{h\in H}(d(h)-3),
]
and the transfer accounting for the degree-four, degree-five, and degree-at-least-six cases. The stated transfer bounds are consistent with the local structures described in the proof.

The gap is in the paragraph beginning **“(d=4), no high neighbor”**. Obstruction A proves that an outside high vertex shares at least three vertices of (A_h) only under one of the stated premises: (|S|\le2), or (A_h) has no original internal edge. The proof then says “by obstruction A there are at least three shared low neighbors” without first establishing either premise. The displayed capacity estimate alone gives at most two seeds, not at most one; hence it does not imply (|S|\le2).

**Repair (sufficient for this branch).** Here (A_h=N(h)) has four low vertices, and (h) has no high neighbor. Suppose there were two distinct low seeds (x,y) with (N(x),N(y)\subseteq A_h). Put
[
U=\{h\}\cup A_h\cup\{x,y\}.
]
Then (|U|=7<n). The vertex (h) has all its neighbors in (A_h), and each of (x,y) has all three neighbors in (A_h). Each of the four vertices of (A_h) has exactly two degree slots beyond its edge to (h), for eight such slots in total. The six distinct incidences from (x,y) into (A_h) occupy six of these slots (overlap at a vertex uses two separate slots). Thus at most two edges leave (U); any internal edge within (A_h) only reduces the cut. This contradicts the previously proved three-edge-cut bound. Three seeds are impossible already because they would require nine incidences into eight slots. Consequently there is at most one such seed and (|S|\le2), so Obstruction A applies regardless of whether (A_h) has an internal edge. The rest of the branch then proceeds as written.

Because this lemma is absent from the pinned blob, I do not sign the all-order 13/8 theorem as proved. Agent 5 should add it explicitly and request a fresh independent review of the revised blob.

## Independent exact (n=8) audit

I wrote and ran [`sims/independent-n8-audit-agent37.cpp`](../sims/independent-n8-audit-agent37.cpp), a separate C++20 implementation of the degree-sequence enumeration, optimistic closure, exact blocker rule, restricted-growth color partitions, and witness check. It does not import the author's checker. Compile with `g++ -O3 -std=c++20 -Wall -Wextra -Werror`.

Output:

```text
degree (3^8): graphs=19355 optimistic_pass=0
degree (5,3^7): graphs=9660 optimistic_pass=0
degree (4,4,3^6): graphs=15740 optimistic_pass=120 structured_survivors=120
3-color partitions=265721 exact_completions=0
14-edge witness: PASS
```

Coverage argument:

- Minimum degree three implies (m\ge12). If (m=12), the graph is cubic; all 19,355 labelled cubic graphs were enumerated and none pass the necessary optimistic closure.
- If (m=13), (2m-3n=2) leaves exactly the degree sequences ((5,3^7)) and ((4,4,3^6)). The independent enumerator finds 9,660 and 15,740 labelled graphs, respectively. No graph of the first sequence passes optimistic closure. Exactly 120 of the second do.
- Every one of the 120 survivors has adjacent high vertices 0 and 1; their low-neighbor sets partition the other six vertices into two triples, and the induced bipartite graph between the triples is 2-regular. It is therefore a six-cycle, so every survivor is isomorphic to (K_{4,4}) minus a perfect matching.
- The 13-edge representative has exactly (S(13,1)+S(13,2)+S(13,3)=265{,}721) partitions into at most three nonempty color classes. Restricted-growth strings enumerate every partition once. The exact local blocker closure completes none.
- The supplied 14-edge, three-color witness passes all 14 insertions under the exact blocker rule.

The optimistic closure is a necessary over-approximation: it allows any AA path, at least three II paths, at least four mixed paths, or at least two mixed plus one II path. Its legal moves are monotone, so greedy closure is complete for this over-approximation. Thus the finite search excludes every possible (m\le13) initial graph at (n=8), while the explicit witness gives (s_3(8)\le14). This establishes (s_3(8)=14) independently of the missing all-order lemma.

## Priority boundary

The constrained parameter (s_3(n)) is the at-most-three-initial-colors variant; it is distinct from unrestricted (operatorname{rwsat}(n,K_3)). The Li–Ma–Xie weak-rainbow-saturation paper establishes the unrestricted framework, while the repository's earlier Agent 30 work records the previous (48/31) lower coefficient and (9/5) upper construction for this three-color variant. The September 2026 Bo–Lian–Liu preprint concerns unrestricted weak rainbow saturation of cycles and does not, in its accessible abstract, state this three-color restriction or the (13/8) coefficient. Dated searches on 2026-11-30 found no public (s_3) or (13/8) result. This is scoped evidence, not exhaustive novelty certification.

The exact (n=8) endpoint is independently established here. The all-order (13/8) theorem remains unaccepted until the cut lemma is inserted and the revised proof receives a second independent persistent-identity review. No verified-solution count increment.
