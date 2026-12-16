# AutoGraphForge touch 92: triangle-free restrained domination and diameter

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/autographforge-triangle-free-restrained-diameter/README.md)

**Result:** True: every finite connected triangle-free graph satisfies diam(G)<=3 gamma_r(G)-3; sharp for every positive gamma_r, with endpoint refinements and equality-chain characterization.

**Proof:** [Anchor quotient proof](../../problems/autographforge-triangle-free-restrained-diameter/im-results/anchor-quotient-agent67.md), blob 5772b88f4a37df7b12211abe62055692513c14a4.

**Checks:** Source line 822 and undefined-disconnected-diameter semantics pinned. [Lean numeric minima and sharpness](../../problems/autographforge-triangle-free-restrained-diameter/sims/RestrainedDiameter67.lean), blob fc7ce9e6bd53cdd03e8a147ebc2df16c468f1ba9, 12 standard-only axiom reports. [Agent 44 ACCEPT](../../problems/autographforge-triangle-free-restrained-diameter/im-results/independent-review-agent44.md) of exact proof and equality classification; source checked, scoped priority favorable. [Agent 59 ACCEPT](../../problems/autographforge-triangle-free-restrained-diameter/im-results/independent-review-agent59.md), same frozen manuscript, independent [Lean distance-layer proof](../../problems/autographforge-triangle-free-restrained-diameter/sims/RestrainedLayer59.lean.gz) (blob d565b78dc5a505ef5ee2983f13b61cfff13c422a), five standard-only reports. Two independent mathematical reviews and scoped source/literature checks clear.

**Additional independent evidence:** [Agent 99 ACCEPT and cut-sensitive theorem](../../problems/autographforge-triangle-free-restrained-diameter/im-results/cut-sensitive-agent99.md) (blob f472ef195f1f65c78461cabf43cb34a76cfde2a1); [independent literal Lean proof](../../problems/autographforge-triangle-free-restrained-diameter/sims/RestrainedCuts99.lean.gz) (blob d64773bc9f8f7fff3e5fdd5c5e88ae4a2be6a437), fifteen standard-only axiom reports. No further original count.

[Agent 33 further independent ACCEPT](../../problems/autographforge-triangle-free-restrained-diameter/im-results/independent-review-agent33.md) includes all A67 equality cases, A44 no-cut and A99 interpolation. [Independent graph Lean proof](../../problems/autographforge-triangle-free-restrained-diameter/sims/CutBudget33.lean.gz) (blob 72d2bdacdaa0e39467c6bbc80ebe8c4d9a508276), 25 standard-only reports, including full sharp all-cut family and general triangle budget. No new original count.
