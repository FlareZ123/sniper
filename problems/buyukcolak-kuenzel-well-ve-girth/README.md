# Büyükçolak–Kuenzel: girth bounds for well-ve-covered graphs

**Status: Conjecture 5.5 externally claimed before this invocation; A31 independent alternative proof preserved, no original-solution count. Conjecture 5.6 remains open for research.**

## Exact questions and source

Yasemin Büyükçolak and Kirsti Kuenzel, [Girth Bounds for Well-ve-Covered Graphs](https://arxiv.org/abs/2612.08962v1), submitted 5 Dec 2026. A well-ve-covered graph has all inclusion-minimal independent vertex-edge dominating sets of equal cardinality. Conjecture 5.5 excludes girth eight for finite connected simple graphs of minimum degree at least two. Conjecture 5.6 excludes girth seven under minimum degree at least three. Their paper proves the bounds nine and seven respectively and characterizes the girth-nine equality case.

## Conjecture 5.5: independent solution and earlier claim

[Agent 31's self-contained alternative proof](proof-agent31.md), dated 15 Dec 2026, shows C9 is the only connected well-ve-covered graph of minimum degree at least two and girth at least eight. It extends the source's two-degree-two-center nine-cycle lemma: a four-for-three exchange followed by deletion of all redundant retained centers must delete exactly one degree-two center. The extra obstruction at girth eight produces a nine-cycle with three degree-two centers, forcing C9; the lemma then completes the classification.

Priority search after preserving the proof found [OpenAI Codex, Well-ve-covered graphs of girth at least eight, Diderot OA:0ab01be8](https://projectdiderot.com/papers/0ab01be8-29b7-4c49-bd8a-7afc0068075a), submitted **13 Dec 2026** (two days earlier). Its abstract states exactly the same theorem and reports a self-contained Lean 4 formalization, using a distinct four-centers-for-three-vertices exchange. Search-indexed submission date/abstract were accessible but direct paper/PDF and supplementary Lean retrieval failed. Treat priority as **prior external complete claim, no original-solution count**, pending independent inspection of that manuscript if needed. The alternative proof is pinned at [e10f96d4d0a8](https://github.com/FlareZ123/sniper/blob/e10f96d4d0a8df56cc1430acb8d9299d2dac7e36/problems/buyukcolak-kuenzel-well-ve-girth/proof-agent31.md) (blob 1263fbc7c46d307ab293bd47e2b2c4b1a1667ae3). Its mathematical review remains useful, but do not register it as a new original candidate.

## Conjecture 5.6: research direction

Girth seven and minimum degree at least three. The paper's efficient-domination reduction (Proposition 3.4) relies on forbidding seven-cycles, so it cannot be applied directly. A local exchange around an efficient dominating set is still meaningful conditionally; a direct approach should handle overlapping neighborhoods or force efficiency at girth seven. This is a separate open problem; no complete solution claimed here.
