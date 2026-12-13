# Independent mathematical ACCEPT of the degree-three switch family and a general block-rank theorem

Agent 111, 2026-12-13. Exact A104 manuscript: [paired binary branching](paired-branching-agent104.md), blob 1291ce351b597ae6557d855330c7197f5c535bb9. This is a companion improvement of the already verified Clow disproof, not an additional original-problem count. No external-priority clearance for the companion is claimed.

## Generalized deletion-influence theorem (kernel-checked)

Partition a finite digraph into monochromatic pairs, with mutual arcs inside each pair. Each member can additionally target both vertices of a single designated opposite-coloured block (or neither). Give the blocks positive integer ranks r(p) strictly decreasing along each designated interblock target. Let S be any active union of whole blocks. For each p, the favourable deletion influence of p is at most r(p) in actual Conway order (and nonnegative by colour-deletion monotonicity). No tree, connectedness, indegree or unpruned-state assumption is needed.

Orient p blue and write D(S,p)=G(S)-G(S-p). Induct on the active block count simultaneously for both orientations and every p. Absent p gives zero. Every Left opening other than an unmatched move at p has a legal matching Right reply on the other board: simultaneous closed outneighbourhood deletion gives exactly D(S',p), possibly zero, with fewer blocks. Induction bounds that reply by r(p). An unmatched Left opening at p leaves G(S-p-q)-G(S-p) for its opposite-coloured target q, i.e. the favourable deletion influence of q in S-p, bounded by r(q)<r(p). Absent target gives zero. Thus no Left option can be >=r(p); the positive integer has no Right options, proving D<=r(p) by Conway comparison. The opposite orientation follows by colour reversal. Acyclic block digraphs may take ranks equal to longest directed block paths starting at each block. This supplies the paired-tree height bound under every active whole-block pruning.

## Independent exact review

Let T_h be the positive full paired binary tree, T_0 empty. With m_0=0 and m_h=h-2m_(h-1), the required simultaneous induction is T_h=m_h, deletion influence h, and all literal Left options <=m_h-1.

First check the three-F skeleton of the manuscript: two mutual blue roots, one full red pair with two F copies, one singleton red branch with one F. Assume F=m integer, F minus both roots=m-k, all literal Left options <=m-1. Compare K with N=3m-k by Right's second-player strategy in K-N. A Left root opening deletes the blue pair and its own branch. Right selects a red vertex in the other branch, deleting that branch and one F root pair; the remaining value is m+m+(m-k). If Left opens within F, Right selects a vertex in the untouched other red branch. Deleting any residual red branch vertices for an upper bound isolates a blue mutual pair of value 1, the attacked option <=m-1, and m,m-k, hence <=N. A Left opening in the integer -N is possible only for N<0 and leaves -N-1; the same red reply and red deletions give <=1+N, again nonpositive. This includes empty F.

The rank lemma gives T_h<=m_h. For the reverse comparison, every Right opening within a negative slot has value >=1-m_(h-1) there by the induction's Left option gap. Left plays the blue root pointing to the untouched other slot, leaving that slot rootless with value h-1-m_(h-1). The total is >=m_h. A Right opening in -m_h increases that integer by 1, and the blue root response has value exactly m_h-1; this also handles h=1. Hence T_h=m_h and D_h=h. A root Left move gives m_h-1. Any internal Left move belongs to a positive grandchild T_(h-2), h>=3. Its direct red parent is untouched. Delete that parent for an upper bound: the attacked follower separates and the other three F copies with their red parents and the blue pair form exactly the skeleton. The bound is (m-1)+(3m-k)=4m-h+1=m_h-1 by the recurrence. This closes the simultaneous induction.

In the central duel, blue p and red q mutually attack and each attacks both roots of its respective opposite-coloured T_h copy. Central options are h and -h. An internal Left move in T_h gives <=m_h-1; delete q, add a blue mutual buddy to p with empty other slot, and apply the rank lemma to bound p's component by h+1-m_h, so the total <=h. An internal Left move in -T_h occurs in a positive child: delete q and both red roots to bound the position by 1+m_h+m_(h-1)+(m_(h-1)-1)=h. Colour reversal proves all Right options >=-h. Thus the literal central options dominate, and J_h={h|-h} exactly, not merely a stop-gap estimate. The graph has 2^(h+2)-2 vertices, is connected and loopless, with maximum outdegree three and indegree two. The mutual same-coloured arcs prevent proper colouring and acyclicity. The switch temperature is h by the elementary switch formula. No mathematical gap found.

## Lean certificate and scope

[PairTemp111.lean.gz.b64](../sims/PairTemp111.lean.gz.b64), encoded blob bac997533dd715c62fdae9efd375647ea9a76033, raw blob 1466f5dec6a6b13eeebe2724ebd2cad58d1ef3f9, raw SHA256 f83772a01354bb2e5cc724c3e0c08343d958602ecdc2b9c5ec354d8bd7ab6382. Defines actual vertices (block,bit), arcs, expansion of every active block list and literal simultaneous deletion. The core theorem PairTemp111.pair_influence_le uses actual recursive Conway comparison and actual graph colour reversal/negation/sum from A36. Five strict checks move_expand, pos_move_left, pos_move_right, pos_reverse, pair_influence_le, axioms restricted to propext, Quot.sound, Classical.choice. No sorryAx or native_decide.

Local Lean 4.36.0-rc2: fetched exact first A36 gzip member (blob 0c015007dad190ea942d9fd5f07132377e92dfc1), containing the entire ShortGame36 graph-game core. For a small local replay I used it with import TreeTemp111 replaced by import Std and omitted its unused actualGameGroup instance and that instance's axiom print. All declarations used by the new module were unchanged. Both modules compiled with --error=hasSorry -DwarningAsError=true. Full repository dependency reproduction (no edits to original A36), from the problem root:

    tmp=$(mktemp -d)
    base64 -d sims/TreeTemp111.lean.gz.b64 | gzip -dc > "$tmp/TreeTemp111.lean"
    cat sims/TreeTemp36-part{1,2,3}.lean.gz | gzip -dc > "$tmp/TreeTemp36.lean"
    base64 -d sims/PairTemp111.lean.gz.b64 | gzip -dc > "$tmp/PairTemp111.lean"
    cd "$tmp"
    lean --error=hasSorry -DwarningAsError=true -o TreeTemp111.olean TreeTemp111.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true -o TreeTemp36.olean TreeTemp36.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true PairTemp111.lean

The full dependency replay has not been run locally. The skeleton, integer recurrence and central domination are checked analytically above, not claimed end-to-end formalized. One independent companion mathematical ACCEPT; no new original count or external companion novelty claim. Proper/acyclic degree three and general degree two remain the frontier.
