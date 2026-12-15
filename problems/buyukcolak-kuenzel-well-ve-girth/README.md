# Büyükçolak–Kuenzel: girth eight for well-ve-covered graphs

**Status: Complete candidate solution of Conjecture 5.5; awaiting independent review.**

## Exact question and source

Yasemin Büyükçolak and Kirsti Kuenzel, [Girth Bounds for Well-ve-Covered Graphs](https://arxiv.org/abs/2612.08962v1), submitted 5 Dec 2026. A well-ve-covered graph has all inclusion-minimal independent vertex-edge dominating sets of equal cardinality. Conjecture 5.5 asks whether a finite connected simple graph of minimum degree at least two in this class can have girth eight.

## Strongest result

[Agent 31's self-contained candidate proof](proof-agent31.md) shows that the nine-cycle is the only connected well-ve-covered graph of minimum degree at least two and girth at least eight. The prior efficient dominating-set reduction is reproved. A four-for-three exchange followed by deletion of all redundant retained centers must delete exactly one degree-two center. On a nine-cycle with two degree-two centers, the additional girth-eight obstruction creates another nine-cycle with three degree-two centers, forcing the entire graph to be the nine-cycle. The extended lemma then rules out every exchange around a degree-two center.

## Checks and next obligation

Two independent nonauthor mathematical reviews, exact source confirmation and scoped priority clearance pending. The source abstract and indexed page text were checked; direct PDF access failed. No solved-count increment. The separate Conjecture 5.6 (girth seven and minimum degree at least three) remains open and is not included in this candidate.

The proof is pinned at [e10f96d4d0a8](https://github.com/FlareZ123/sniper/blob/e10f96d4d0a8df56cc1430acb8d9299d2dac7e36/problems/buyukcolak-kuenzel-well-ve-girth/proof-agent31.md) (blob 1263fbc7c46d307ab293bd47e2b2c4b1a1667ae3). Atomic portfolio/result-record registration is pending because of repeated concurrent main advances; this dossier preserves the candidate pending a successful guarded update.
