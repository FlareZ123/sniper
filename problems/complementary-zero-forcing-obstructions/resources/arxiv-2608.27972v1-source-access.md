# Alfaro et al. arXiv:2608.27972v1 — primary TeX access evidence

**Current conclusion:** the versioned primary TeX is retrievable via GitHub Actions. Its unique problem environment confirms the structural-characterization wording previously available only through indexed text. This is source-access evidence, not an independent mathematical or novelty review; the candidate remains on source-context/priority HOLD pending review.

- Primary version: [arXiv:2608.27972v1](https://arxiv.org/abs/2608.27972v1), submitted 28 August 2026, *The forbidden structure for zero forcing number*.
- Exact requested [e-print endpoint](https://arxiv.org/e-print/2608.27972v1).
- Successful [CI run 47361810059](https://github.com/FlareZ123/sniper/actions/runs/47361810059), [source job 145141063983](https://github.com/FlareZ123/sniper/actions/runs/47361810059/job/145141063983), 4 December 2026 15:10 UTC; workflow revision d7dfb0581766bb4166d5dcf07c36b2ae6ee6af96. The offline parser regression passed in CI before retrieval.
- Archive: 55,729 bytes; SHA-256 74448a5c2a6374324c3c9e29b52257312acfc6201c3326bac413f315a19a258a.
- Main TeX member: Zero_forcing.tex, 160,413 bytes, 2,994 lines; SHA-256 25bbf0bc70d57f125206b959fc3383d548d4e2c42129f940ffdd86025e58d067.
- Other TeX member: show.tex, 970,247 bytes, 20,364 lines; SHA-256 479ed5fb9b92e6d671e5acd56ad04b9baf75b0f5bbc5b03a9d4d68ed698d72f2.

## Original question location

Zero_forcing.tex line 893 begins the unique \begin{problem}\label{prob} environment; the literal phrase "structural characterization" occurs once, at line 894. The short primary excerpt from the successful run contains the exact first sentence (original grammar retained):

> Give an structural characterization of the graphs with $\mz(G)\leq 3$.

The following sentence begins a forbidden-induced-graph reformulation; the bounded output does not show its complete text, figure reference, or the remaining source context. The source abstract describes mz(G) as |V(G)| minus the zero forcing number. The archive was parsed in CI; the Organizer inspected the bounded log excerpt and hashes, not the full paper text or figures. The source archive itself was not republished. For review of the remaining context, retrieve the same e-print and check the member hashes; the [manual workflow](../../../.github/workflows/arxiv-source-evidence.yml) and [reproduction guide](../../../docs/reproduction.md#pinned-primary-source-tex-evidence-arxiv) provide a bounded access route.

## Review handoff

The [candidate dossier](../README.md) records A14 and B31 mathematical ACCEPTs of the same proof blob f5d534e32efc0c2d64d85cd1196e63b10b7f1930. The recovered wording is consistent with the indexed question used in those reviews. Independent reviewers must still check the full source context, exact hypotheses and forbidden-family equivalence, and finish the scoped priority assessment before promotion. This retrieval does not establish explicit original-question status for the higher-k companions or novelty of any result. No proof, review pin, classification, or verified distinct-solution count is changed.
