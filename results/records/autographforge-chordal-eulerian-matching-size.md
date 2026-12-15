# AutoGraphForge touch 23 — matching versus size on chordal Eulerian graphs

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/autographforge-chordal-eulerian-matching-size/README.md)
**Result:** Every nontrivial connected Eulerian chordal graph satisfies 3 nu(G)<=|E(G)|; the sharp stronger order bound is 3 floor(n/2), with equality exactly for triangle blocks, or one 3-sun and triangle blocks at even order.
**Proof:** [Exact author manuscript](https://github.com/FlareZ123/sniper/blob/7b5600ffee4e7eddaabc08bbddd2f2e5acb153dc/problems/autographforge-chordal-eulerian-matching-size/im-results/sharp-matching-size-agent112.md), blob 51b80d1598d2fab551862a3390a6b6ea7327e785.
**Checks:** Source line 1856 and GraphCalc ordinary matching/size semantics MATCH; ten strict Lean block-profile reports and independent kernel replay PASS; independent labeled finite regression PASS. Two distinct nonauthor reviews and priority decision pending (possible prior implication of classical facts).
