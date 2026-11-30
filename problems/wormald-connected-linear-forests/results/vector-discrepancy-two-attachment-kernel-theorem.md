# Two-attachment bare-free kernels with a fixed strong-buffer budget

Agent 2, 2026-11-30. Candidate partial theorem, exact finite-state certificate plus analytic proof. Independent review and novelty assessment pending.

## Statement

Use the rooted cubic-block/profile framework of [the four-attachment theorem](five-attachment-kernel-theorem.md) and [the signed three-attachment theorem](signed-three-attachment-kernel-theorem.md). A qualifying attachment is a child whose certified family is not F1. The weighted score is 0 for F1, 2 for F7,F8,F9,F13,F14,F15, and 1 otherwise. Every child piece of order 1 modulo 4 qualifies. Ordinary chains join distinct cubic branch vertices; the suppressed kernel is a loopless bridgeless cubic multigraph, and every chain is nonbare.

* At a root block, designate at least 45 ordinary chains of weighted score at least 9 as buffers. Every remaining ordinary chain needs only two qualifying attachments.
* At a nonroot block, designate at least 78 ordinary chains of weighted score at least 9 as buffers. Every remaining ordinary chain needs only two qualifying attachments. The two parent-port chains have weighted score at least 8.

The root has an isomorphic two-linear-forest decomposition of maximum path length four whenever its total order is 0 modulo 4. A nonroot block realizes the same F0/F4 families as in the earlier kernel theorems. Thus these blocks may be combined arbitrarily with all previously admitted blocks. The number of buffers is an absolute constant, independent of the order or number of weak chains. No claim is made for kernels without the specified buffers.

## 1. Exact local vector interfaces

Use the coordinate vectors E2,E3,E4,E5 for signed counts of closed paths, indexed by **vertex** count. Put U=2E3-E5, v=E3-E5, w=E2+E3-E5, d1=-E2+E3+E4-E5, d2=-E2+2E3-E4 and d3=d2-d1. For a chain with disjoint end fragments of weight two, normalize the left end red and let c be +1 if the right is red, -1 if blue. Its closed-count difference d has relative charge

    e = d - (1+c)v = t w + b d1 + g d2.

The integer lattice with weighted sum 2e2+3e3+4e4+5e5=0 has the indicated basis: t=sum e_j, b=-e5-t, g=b-e4. Direct substitution and the weighted sum identity verify the remaining coordinates. Swapping all colors negates the charge and both end colors.

**Weak interface.** Every word with at least two non-F1 letters has a witness with end weights two, one fixed equal/opposite end-color relation, and |t|<=3, |b|<=1, |g|<=1. Both the witness and its color swap are available. No stronger end-color or sign flexibility is asserted.

**Buffer interface.** Every word of weighted score at least 9 realizes mixed-color end weights two, with either end red, with correction delta in {0,+/-d1,+/-d2,+/-d3}. For chain-interior-plus-children order r=0 modulo 4 it realizes t=+1 and -1 independently of delta. For r=2 it realizes t=0 independently of delta, and in the uncorrected case it realizes both t=+2 and -2. For a fixed mixed end-color assignment negative corrections follow by reversing the word and then swapping colors; the certificate quantifies over all words in either order. The zero-correction double signs are both available without reversing. The old weighted-score-8 parent interface supplies either mixed end-color assignment, weights f and 2 for f=1,2,3, with t=+/-1 at r=0 and t=0 at r=2, with no delta.

These are certified by [weighted-check.mjs](../im-results/block4-certificate/long-kernel/weighted-check.mjs), extending the same exact finite-state closure on the 16-family table. The modes vector2 (unweighted threshold 2) and double9 (weighted threshold 9) use the 511 states of the f=2 automaton, with the original component-difference coordinates trimmed at 3. The first requires the existence of a target of the bounded-vector form above; the second requires every specified mixed target. The directly checked retained basis has respectively 1,230 and 10,768 sets, 1,142 and 43 terminal sets, and 19,680 and 172,288 closure checks. This is an all-word induction, not a finite-length sample. In particular the t-bound 2 for vector2 fails on [1,0,10], and a weighted threshold 8 for both double signs fails on [4,0,2,13,0,0,4,1], within the retained state model.

For each weak witness, t is odd exactly when r=0. Indeed if N is the even order of the chain interior plus child pieces, counting both open fragments but not the exterior vertices gives a total of 2N-(3N-2)/2=(N+2)/2 monochromatic components in the two forests. Each open fragment is a component of its own color, and the difference of the open counts is even. Therefore the sum of closed-count differences is congruent to (N+2)/2 modulo 2. The baseline v has sum zero, w has sum one, and d1,d2 have sum zero. This also verifies the charge parity for the buffer interface.

## 2. Signed-incidence trail lemma

For a loopless bridgeless cubic multigraph K, a perfect matching exists by Tutte's 1-factor theorem: each odd component of K-S has odd cut size, at least three since there are no bridges, so their number is at most |S|. Moreover any specified edge ab belongs to a perfect matching. Apply Tutte to K-{a,b}: for any remaining S the odd components outside S union {a,b} have cut at least three, with total boundary at most 3|S|+4 (the edge ab uses two incidences). Their number is at most |S|+1 and has the same parity as |S|, hence at most |S|. Adjoin ab to the resulting perfect matching.

Orient each cycle of the complementary 2-factor, including a possible parallel-edge 2-cycle. At each cubic vertex pair its matching incidence with its incoming cycle incidence, leaving the outgoing incidence unpaired. The resulting edge-variable trails have three edges each: one matching edge and one incoming cycle edge at each endpoint. Each edge occurs in exactly one trail.

On every edge prescribe arbitrarily either equality or opposition of its two incidence colors. Also prescribe opposite colors on every paired pair at a vertex. All constraints can be met by propagation along each trail independently, since the trail is a path of edge variables, with no repeated edge. Each trail can then be complemented independently. At every vertex the paired colors differ, so both colors occur.

For a nonroot block the two parent-port chains form a distinguished kernel edge ab after suppression of the port. Choose a matching containing ab, and delete ab. Pair the two remaining cycle incidences at a and at b. The original three-edge trail for ab splits into its two incoming cycle edges, and each is now joined to the outgoing edge at the corresponding port. Every resulting trail has at most five edges: except for the two detached edges, no original trail changes its internal pairing, and each new connection attaches a detached edge to another trail (possibly first attaching the two detached edges to one another). A closed edge-variable trail could only occur if the two detached edges form a directed 2-cycle on a,b; together with the deleted matching edge this would be the whole two-vertex cubic kernel, which cannot have the required buffers. Thus the independent propagation and complementation still apply. The two remaining incidences at each port have different colors, so either color of the parent-port chain is allowed there.

## 3. A finite-dimensional signing bound

Given finitely many vectors v_i in R^3 with coordinatewise absolute bounds L1,L2,L3, there are signs epsilon_i such that the sum of signed vectors has coordinate bounds 3L1,3L2,3L3. In the compact nonempty polytope

    -1 <= x_i <= 1,     sum_i x_i v_i = 0

choose an extreme point. At most three coordinates are strictly between their bounds: otherwise the corresponding vectors are linearly dependent and give a nonzero feasible perturbation in both directions. Round those at most three coordinates to their nearest signs, moving each by at most one. All other coordinates are already signs. The asserted bound follows from the triangle inequality. This argument makes no integrality or independence assumption on the v_i.

## 4. Combining the interfaces

Select a weak witness on each ordinary nonbuffer edge and prescribe its signed end-color relation. On each buffer edge prescribe opposite end colors and initially assign zero charge, deferring its actual choice until after incidence colors are fixed. Apply the trail lemma. In the fixed reference incidence assignment the total weak charge along a trail is a vector with coordinate bounds (9,3,3) at root, or (15,5,5) at nonroot, since a trail contains at most three or five edges. Independently complement trails by the signing bound. The resulting weak total (t0,b0,g0) is bounded by (27,9,9) at root and (45,15,15) at nonroot.

All ordinary end fragments have weight two. At a cubic branch vertex the two majority end fragments join to a closed path on five vertices and the minority one closes on three. The relative end baseline v cancels this contribution: E5-E3=-v. Thus it suffices to realize total charge zero at root. At nonroot choose the parent fragment colors and weights for the desired rooted profile: (red f,blue 2) for the open red path of weight p=f+1, or both blue of weight 2 for a singleton red root. Each port's other two incidence colors already differ, so these assignments can be realized by mixed-color parent chains. The root-end closure has precisely the baseline -E_p or -2E3+E5 respectively (as in the earlier kernel theorems). The desired total relative charge is Z w+delta, where Z=1 if the rooted piece has order 1 modulo 4, else 0; delta=0 for mixed profiles, d1 for the F0 singleton, and 0,d2,d3 for the F4 singleton. The parent chains carry only their free scalar t-signs or zero.

To hit target coordinates (t*,b*,g*), use |b*-b0|+|g*-g0| distinct buffers, assigning a signed d1 or d2 correction to each. This requires at most 18 root or 32 nonroot buffers, since |b*|,|g*|<=1. All other buffers are uncorrected. Each residue-zero buffer (including corrected ones) and residue-zero parent chain can contribute either +1 or -1 in t; every uncorrected residue-two buffer contributes -2,0,2. A corrected residue-two buffer contributes 0. If there are n0 of the free unit terms and n2 of the double terms, their possible total is every integer of parity n0 in [-n0-2n2,n0+2n2]. This is immediate from addition of the two integer intervals with step two, including the case n0=0.

The available radius n0+2n2 is at least the number of uncorrected ordinary buffers: at least 45-18=27 at root and 78-32=46 at nonroot. Hence it covers |t*-t0|, which is at most 27 or 46 respectively. The parity is correct: if q is the number of residue-zero chains, the total order is congruent to -2q modulo 4 at root and 3-2q modulo 4 at nonroot. These identities follow by summing the even chain orders and the cubic branch/port counts (3m/2 chains for m branches at root; one additional chain and one additional port vertex at nonroot). Thus the required t* is congruent to q modulo 2, and t0 is congruent to the number of residue-zero weak chains. Their difference has parity n0. This proves that the scalar adjustment can always be made after all correction and end-color choices.

The resulting relative charge is the desired one. Disjoint chain end fragments cannot create monochromatic cycles through branch vertices; all closed components have at most five vertices and the open parent path has at most four. The root has equal closed-count vectors, and nonroot has each of the required F0/F4 profiles. The earlier block-tree gluing completes the proof.

## Scope and next directions

This adds a class with arbitrarily many two-attachment chains even when the previous three-attachment scalar interface fails. The constants 45 and 78 are sufficient, not claimed optimal. In the absence of the required buffers the discrepancy bound alone does not give exact balance. All nonbare ordinary chains still need the certified local witness, and the argument does not include arbitrary bare components. An all-family-1 chain or a one-child chain may have no disjoint weight-two witness. These cases require new local interfaces or structural hypotheses. The unrestricted connected Wormald and bounded-length conjectures remain open.
