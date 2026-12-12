# Small dense high-parent pairing: finite reduction

**Status:** partial combinatorial reduction; not a completed transfer theorem. The unresolved frontier remains the dense high-parent cases with multiplicity \(4\le m\le7\).

## Setup

Use the notation of \`im-results/high-parent-pairing-agent61.md\`. After reserving the parent pair/triple block, four residual E-occurrences have partner classes among at most two distinguished parent triples \(P_1,P_2\) and ordinary true triples \(L_i\). Each \(P_i\) occurs at most twice, and each \(L_i\) at most three times.

The four-slot finite certificate is \`formal/DaviesSmallParentPairing2.lean\`. It enumerates the three perfect matchings of four slots and proves that one can choose a matching with:

1. no pair whose two endpoints belong to the same distinguished parent class;
2. at most one ordinary loop (a pair with both endpoints in the same \(L_i\));
3. at most one \(P_1P_2\) edge, unless both parent classes occur twice.

If both parent classes occur twice, all four slots are parent slots and the matching consists of two parallel \(P_1P_2\) edges.

## Hand proof of the finite matching statement

Let \(p\) be the number of parent slots among the four.

- \(p=4\): the parent multiplicities are \(2+2\); pair across the two parent classes twice.
- \(p=3\): the parent multiplicities are \(2+1\), with one ordinary slot; use one parent--parent pair and pair the remaining parent slot with the ordinary slot.
- \(p=2\): either both parent slots belong to one parent class or they belong to different classes. Pair each parent slot with an ordinary slot.
- \(p=1\): pair the parent slot with one ordinary slot. Pair the remaining two ordinary slots. A loop is needed only if all three ordinary slots have the same class; otherwise choose different classes.
- \(p=0\): among four ordinary slots, a loop is needed only for a \(3+1\) class distribution. For \(2+2\), \(2+1+1\), or four distinct classes, pair across classes.

The class-capacity assumptions are exactly what exclude a parent loop and ensure at most one ordinary loop. The exceptional \(P_1P_2\) edges are necessarily parallel because there are only two distinguished parent classes.

## Local anchor certificate

The companion file \`formal/DaviesSmallParentAnchor2.lean\` formalizes two further finite facts:

- a vector supported on two distinct coordinates, \(e_h+e_x\), is not a single-coordinate vector \(e_j\);
- given the high-parent color \(g\) and the two other labels \(a,b\) at a nonparent anchor \(x\), one can choose \(x\ne g\) so that at most one of the two A-inequalities \(x\ne a\), \(x\ne b\) fails.

This is the intended local directness mechanism for a split BC port with preferred pair \((g,h)\) and third coordinate \(x\). When \(x\ne g\), its BC bound has support on \(h,x\). The color-choice lemma prevents two A-row bounds from simultaneously appearing at the anchor; a single A-row bound is supported at one coordinate and cannot equal \(e_h+e_x\).

For a repeated ordinary partner, the other E-port in the loop remains preferred and zero. For a parent--parent edge, the parent triple's other E-occurrence is retained; the unique non-E occurrence at the high group is placed in the parent block and must be made good there. These facts are intended to leave at most two ordinary A ports at the third-coordinate anchor.

## Consequence for repairs

The four-slot matching leaves at most one ordinary loop, except in the all-parent \(2+2\) case, where there are two parallel parent--parent edges and no ordinary loop. A single ordinary loop can be broken at one endpoint and anchored at its ordinary triple. In the all-parent case, one of the two parallel edges can be broken, leaving one \(P_1P_2\) edge.

If a matching has one ordinary loop and one \(P_1P_2\) edge, only the loop needs to be broken; the single parent--parent edge can remain. Thus the four-slot matching creates at most one split-BC exception per high parent.

## Remaining proof obligations

This is not yet enough to extend the high-parent theorem. The following points still require proof:

- Verify that the local anchor-color and support lemmas match the exact bound-space convention in \`DaviesOneHigh61.lean\`, including all orientations and any D-state/plane cases.
- Complete the parent-block selection for each \(m=4,5,6,7\) and each allowed non-E profile. In particular, the \(m=4\), one-non-E, two-residual-E parent-loop case is not covered by the four-slot certificate.
- Reconcile the exceptional split with the critical-graph classification, including the possible small subdivided-\(K_4\) configuration.
- Obtain independent mathematical review before promoting the result.

The Lean files are finite certificates by explicit case analysis; their successful kernel compilation still needs to be confirmed. No complete solution or verified-solution count is claimed.
