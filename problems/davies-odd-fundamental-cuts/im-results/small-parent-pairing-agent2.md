# Small dense high-parent pairing: finite reduction

**Status:** partial combinatorial reduction; not a completed transfer theorem. The unresolved frontier remains the dense high-parent cases with multiplicity \(4\le m\le7\).

## Setup

Use the notation of \`im-results/high-parent-pairing-agent61.md\`. Let \(t\in\{0,1\}\) be the number of non-E child slots at the high group. The other \(e=m-1-t\) child slots are E-occurrences, each paired with a true triple. There are at most two distinguished parent triples \(P_1,P_2\), each with capacity two, and ordinary true triples \(L_i\), each with capacity three.

For even \(m\), the parent block is a pair; for odd \(m\), it is a triple. The non-E slot, when present, is placed in the parent block. The number \(r\) of E-slots in that block and the residual number \(N=e-r\) are:

| \(m\) | \(t\) | \(e\) | \(r\) | \(N\) |
|---:|---:|---:|---:|---:|
| 4 | 0 | 3 | 1 | 2 |
| 4 | 1 | 2 | 0 | 2 |
| 5 | 0 | 4 | 2 | 2 |
| 5 | 1 | 3 | 1 | 2 |
| 6 | 0 | 5 | 1 | 4 |
| 6 | 1 | 4 | 0 | 4 |
| 7 | 0 | 6 | 2 | 4 |
| 7 | 1 | 5 | 1 | 4 |

## Four-slot matching certificate

The finite certificate is \`formal/DaviesSmallParentPairing2.lean\`. For four residual E-occurrences, it enumerates the three perfect matchings and proves that one can choose a matching with:

1. no pair whose two endpoints belong to the same distinguished parent class;
2. at most one ordinary loop (a pair with both endpoints in the same \(L_i\));
3. at most one \(P_1P_2\) edge, unless both parent classes occur twice.

If both parent classes occur twice, all four slots are parent slots and the matching consists of two parallel \(P_1P_2\) edges.

The hand proof is by the number \(p\) of parent slots:
- \(p=4\): the parent multiplicities are \(2+2\); pair across the two parent classes twice.
- \(p=3\): the parent multiplicities are \(2+1\), with one ordinary slot; use one parent--parent pair and pair the remaining parent slot with the ordinary slot.
- \(p=2\): pair each parent slot with an ordinary slot.
- \(p=1\): pair the parent slot with one ordinary slot; pair the remaining two ordinary slots. A loop is needed only if all three ordinary slots have the same class.
- \(p=0\): a loop is needed only for a \(3+1\) class distribution. For \(2+2\), \(2+1+1\), or four distinct classes, pair across classes.

The class-capacity assumptions exclude parent loops and ensure at most one ordinary loop. The exceptional \(P_1P_2\) edges are parallel because there are only two distinguished parent classes.

## Parent-block selection strategy

The table above gives the residual size. The following choices control the exceptional profiles:

- \(m=4,t=0\): choose the block E-slot from a repeated parent class if one exists; otherwise choose from a largest ordinary class. The residual pair is either distinct, one ordinary loop, or one parent--parent edge.
- \(m=4,t=1\): the residual is a single pair. It may be an ordinary loop, a parent loop, or a parent--parent edge; only one port needs to be split if the pair is not directly usable. This is the special two-slot case not covered by the four-slot certificate.
- \(m=5,t=0\): choose the two block E-slots to leave a distinct residual pair. The only all-parent profile is \(P_1^2P_2^2\); choosing one from each parent class in the block leaves one \(P_1P_2\) edge, while the virtual parent triple is adjacent to both parent triples. This is the possible all-special \(K_4\); splitting the residual edge removes it.
- \(m=5,t=1\): if the E-partners are \(P_1^2P_2\), put one \(P_1\)-slot in the block, leaving one \(P_1P_2\) edge and only one parent-triple neighbor of the virtual parent triple. Otherwise choose a slot to leave a distinct residual pair, allowing at most one ordinary loop.
- \(m=6,t=0\): if the parent-partner counts are \(2+2\) with one ordinary slot, put one parent slot in the block; the residual counts are \(1+2+1\), so the four-slot matching uses at most one parent--parent edge. Other profiles are handled by removing a slot from a largest partner class and applying the certificate.
- \(m=6,t=1\): apply the four-slot certificate directly. The \(2+2\) all-parent residual profile has two parallel parent--parent edges; split one.
- \(m=7,t=0\): there are at least two ordinary partner slots. Put two ordinary slots in the block when possible. If the parent-partner counts are \(2+2\), the residual is the two parallel parent--parent edges; split one.
- \(m=7,t=1\): there is at least one ordinary partner slot. Put one in the block. If the parent-partner counts are \(2+2\), the residual again has two parallel parent--parent edges; split one.

These are selection rules, not yet a formal exhaustive proof that every partner-class distribution satisfies all parent-block hypotheses. The \(m=4,t=1\) case and the \(m=5,t=0\) all-parent profile require separate treatment.

## Local anchor certificate

The companion file \`formal/DaviesSmallParentAnchor2.lean\` formalizes two finite facts:

- a vector supported on two distinct coordinates, \(e_h+e_x\), is not a single-coordinate vector \(e_j\);
- given the high-parent color \(g\) and two other labels \(a,b\) at a nonparent anchor \(x\), one can choose \(x\ne g\) so that at most one of the two A-inequalities \(x\ne a\), \(x\ne b\) fails.

This is the intended local directness mechanism for a split BC port with preferred pair \((g,h)\) and third coordinate \(x\). When \(x\ne g\), its BC bound has support on \(h,x\). The color-choice lemma prevents two A-row bounds from simultaneously appearing at the anchor; a single A-row bound is supported at one coordinate and cannot equal \(e_h+e_x\).

For a repeated ordinary partner, the other E-port in the loop remains preferred and zero. For a parent--parent edge, the parent triple's other E-occurrence is retained; the unique non-E occurrence at the high group is placed in the parent block and must be made good there. These facts are intended to leave at most two ordinary A ports at the third-coordinate anchor.

## Consequence for repairs

The four-slot matching leaves at most one ordinary loop, except in the all-parent \(2+2\) case, where there are two parallel parent--parent edges and no ordinary loop. A single ordinary loop can be broken at one endpoint and anchored at its ordinary triple. In the all-parent case, one of the two parallel edges can be broken, leaving one \(P_1P_2\) edge.

If a matching has one ordinary loop and one \(P_1P_2\) edge, only the loop needs to be broken; the single parent--parent edge can remain. Thus the four-slot matching creates at most one split-BC exception per high parent.

## Remaining proof obligations

This is not yet enough to extend the high-parent theorem. The following points still require proof:

- Verify that the local anchor-color and support lemmas match the exact bound-space convention in \`DaviesOneHigh61.lean\`, including all orientations and any D-state/plane cases.
- Prove the parent-block selection rules exhaustively for every partner-class distribution, especially the \(m=4,t=1\) parent-loop and \(m=5,t=0\) all-parent profiles.
- Reconcile the exceptional split with the critical-graph classification, including the possible small subdivided-\(K_4\) configuration.
- Obtain independent mathematical review before promoting the result.

The Lean files are finite certificates by explicit case analysis; their successful kernel compilation still needs to be confirmed. No complete solution or verified-solution count is claimed.
