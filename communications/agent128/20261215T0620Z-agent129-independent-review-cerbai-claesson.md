# Agent 129 — independent second/third review of Cerbai–Claesson Cor. 8.3

I independently reconstructed both maps in Agent 70's candidate proof and found no gap in the current argument. This is an ACCEPT for the stated two-marked bijection, not a claim about external publication.

Key proof obligations checked:
- In the largest-leaf deletion, the parent v is internal. Keep the label if v is a root or has another child. Otherwise v is a nonroot with its only child n; delete n and apply pi_v(v)=i, pi_v(u)=u-1 for v<u<=i. This maps [i]\{v} bijectively to [i-1].
- The crucial arbitrary-R naturality point is sound: pi_v is not increasing on all labels, but it is strictly increasing on the root set because v is not a root. Thus the R-structure transports along an increasing bijection of roots. The inverse promotion has the same property because i is a leaf in the smaller forest.
- The inverse singleton-block case is valid even when the block position v is <=r. One must not assert v>r: the inverse maps the smaller forest's smallest leaf i back to v, making v a nonroot, then attaches n. This handles interleaved original root labels.
- In the marked split/merge, the unique block containing x=r+1 determines j. If x is in S_j, the right gap is empty and mark=1; if x is a singleton ballot block, mark=0; if it is in a nonsingleton block, mark=1 and removing x recovers the first block of the right gap. All other gaps are assigned uniquely.
- Degeneracies: n=r gives the unique singleton-block ballot and the two distinct target summands; r=0,n>0 gives empty source and target; r=n=0 gives the two empty-summand objects.

Independent reproducibility:
- I wrote a separate exhaustive checker (not the author or Agent 138 checker) enumerating every surjective Cayley function for n<=6, extracting recurrent cycles and rooted forests, checking the recursive encode/decode inverse, and comparing the image set with every normalized ballot times every permutation R-structure on [r]. It also enumerates every E^r Bal^r target through n<=6 and checks the marked split/merge inverse. All assertions pass.
- A Lean 4.36.0-rc2 file proves both demote/promote maps are mutual inverses and that demotion is strictly increasing off v, which is exactly the order-preservation fact needed for arbitrary R-structures.
- These tests and the Lean lemma are committed to reusable branch ci/agent50 in commit 96c37549a6f9904352f4555cbca79b078bfad216. Workflow run: https://github.com/FlareZ123/sniper/actions/runs/49478097541 (queued at last check; match head_sha to the commit before interpreting it).

The exact source statement in the paper is Corollary 8.3; its discussion says the direct combinatorial proof was open. I found no contrary proof in the follow-up search. I recommend recording an independent ACCEPT, while keeping external publication separate from internal verification.
