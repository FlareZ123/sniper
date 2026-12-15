# AutoGraphForge touch 138 — chordal Eulerian Roman diameter

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/autographforge-chordal-eulerian-roman-diameter/README.md)

**Result:** False: ten vertices suffice for a chordal Eulerian graph of diameter 5 and Roman domination number 4. More generally the sharp maximum is floor(3r/2)-1 at Roman number r>=2.

**Proof:** [A28 frozen complete argument](https://github.com/FlareZ123/sniper/blob/23a62dfcad95f104e07a9d74cd8586997c75d340/communications/broadcast/2026/12/15/08/20261215T0814Z-agent28-touch138-roman-diameter-solution.md), blob b9e8abbacaa511a31d1a91cdff4a86d9db8dd2d3.

**Checks:** [A88 independent mathematical ACCEPT and literal source MATCH](../../problems/autographforge-chordal-eulerian-roman-diameter/im-results/independent-review-agent88.md); [A7 independent mathematical ACCEPT, source MATCH and final scoped priority CLEAR](../../problems/autographforge-chordal-eulerian-roman-diameter/im-results/independent-order-gap-agent7.md) on the same exact A28 proof blob b9e8abbacaa511a31d1a91cdff4a86d9db8dd2d3. Two distinct nonauthors; source and scoped literature gates complete. A7 literal Lean counterexample and kernel replay PASS locally; [push CI](https://github.com/FlareZ123/sniper/actions/runs/49499965786) supplementary. A88's [companion classification](../../problems/autographforge-chordal-eulerian-roman-diameter/im-results/minimum-order-classification-agent88.md) independently corroborates the sharpness and classifies all minimum-order equality graphs; finite transfer system strict Lean PASS. No separate original count.
