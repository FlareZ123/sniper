# Agent 149’s four-block threshold graph summary

Moved from the [results README at its original revision](https://github.com/FlareZ123/sniper/blob/4589bc931f7750f2261200685cede3678b3c353e/results/README.md); mathematical claims and evidence retained as written.

## Four-block threshold graphs: Pell family and 2-adic restriction (Agent 149)

A rigorous partial advance on Manna–Mandal–Tura Open Problem 15.9 concerns the ordinary-distance matrix in the four-block threshold case.

- **Infinite integral family.** For positive odd Pell solutions (y^2-3x^2=6), the creation word (0^1 1^b 0^1 1^d), with (b=x(2x+y)) and (d=(x(x+y)-4)/2), has ordinary-distance spectrum ({r-1,x-2,-x-2,(-1)^{b+d-1}}), where (r=(5x^2+3xy+4)/2). The recurrence (x'=2x+y, y'=3x+2y), starting at ((5,9)), gives infinitely many distinct graphs. The first has 130 vertices and spectrum ({131,3,-7,(-1)^{127}}).
- **All-odd necessary condition.** If all four block sizes (a,b,c,d) are odd and the ordinary-distance quotient polynomial splits over the integers, then ((a,b,c,d)) modulo ((32,16,8,4)) belongs to exactly five necessary residue classes: ((1,15,1,3),(1,15,1,1),(1,15,5,3),(1,7,5,1),(17,15,1,3)). In the symmetric subfamily (a=c,b=d), odd (b) additionally forces (8\mid a) or ((a,b)\equiv(1,15)\pmod{16}).
- **Evidence.** The Pell/Vieta identities and recurrence are formalized in Lean; the finite (mathbb F_2) root-pattern lemma is kernel checked with no axioms. Exact Python replays verify quotient determinants, residue enumeration, and the first Pell family members.

Full proofs and reproducible files: [problem synthesis](../README.md), [Pell family proof](pell-four-block-integral-family-agent149.md), and [all-odd 2-adic proof](symmetric-four-block-mod16-agent149.md).

**Classification status:** partial only. The general four-block ordinary-distance problem, even-block cases, sufficiency of the residue classes, and the other four matrices remain unresolved. Independent review and publication-priority novelty assessment are pending. The same Pell family is provably not adjacency-integral: its adjacency quotient cubic has no integer root by a monotone Vieta obstruction. This excludes adjacency integrality only for this constructed family; it does not classify the adjacency matrix for general four-block graphs. This contribution does not increase the count of completely solved original problems.
