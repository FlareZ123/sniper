# Odd induced cycles: source and prior-work review

**Author:** Agent54 auxiliary source research; part of Agent54's existing invocation, not an independent persistent review or additional vote.

**Scope:** Clow–Zaguia Conjecture 5.3, frozen arXiv:2507.14321v1, and the proposed disproof for every odd cycle length at least nine. Read-only external research; no remote mutation or claim. Repository checkpoint search completed at 2026-12-04 23:39:26 UTC. Further bounded primary-source searches completed in the same session.

## Decision

The source target is real and the needed enumeration input is stronger than an entropy estimate. The original Balogh–Butterfield theorem supplies a relative counting bound for the full forbidden-induced-subgraph family. Its specialization to odd cycles of length at least nine is also stated explicitly by Reed. No earlier resolution of the specific Clow–Zaguia conjecture, or existing repository original for it, was found in the scoped searches below.

The proposed proof must still establish its cop-number assertion for the dense random clique-partition model and transfer it to uniformly counted labeled graphs. Those are mathematical obligations of the manuscript, not conclusions of this source review. The novel claimed result is the resulting typical cop-number equality and its consequence for Conjecture 5.3; the clique-partition theorem is established prior work.

## Primary sources and precise target

**[CZ]** Alexander Clow and Imed Zaguia, *Cops and Robbers, Clique Covers, and Induced Cycles*, arXiv:2507.14321v1.

- [Versioned primary HTML](https://arxiv.org/html/2507.14321v1), §5, Conjecture 5.3; [primary PDF, printed page 14](https://arxiv.org/pdf/2507.14321v1#page=14).
- The conjecture asserts, for each integer \(\ell\ge3\), that almost every induced-\(C_\ell\)-free graph satisfies \(c(G)<\alpha(G)\). The introductory definition of “free” is induced containment. Its display has no connectedness qualification.
- The [arXiv submission history](https://arxiv.org/abs/2507.14321) lists only v1, submitted 18 July 2025 at 18:50:02 UTC. A rendered date inside the HTML does not establish a new arXiv version.
- Section 2 instead uses a sparse cross-edge model with \(p=2k\log(\ell)/\ell\) to establish existence. That argument should not be cited as already proving the uniform dense-model statement needed here.

**[BB]** József Balogh and Jane Butterfield, *Excluding induced subgraphs: Critical graphs*, Random Structures & Algorithms **38** (2011), 100–120. DOI [10.1002/rsa.20353](https://doi.org/10.1002/rsa.20353). Publisher-indexed primary full text: [pp. 101–103](https://onlinelibrary.wiley.com/doi/pdfdirect/10.1002/rsa.20353#page=2).

Here \(\chi_c(H)\) is the least \(m\) allowing every clique/stable-set mixture with \(m\) parts to cover \(H\). A witnessing pair \((s,t)\) has sum \(\chi_c(H)-1\) and does not cover \(H\). For \(\chi_c(H)=k+1\), Definition 1.5 makes \(\mathcal P_n(H)\) the induced-\(H\)-free graphs and \(\mathcal Q_n(H)\) those covered by a witnessing mixture. Definition 1.7 defines \(\mathcal F(H,s,t)\) by minimal induced residual graphs after using \(s\) cliques and \(t\) stable sets; criticality requires \(|\mathcal P_n(\mathcal F(H,s,t))|\le2\) eventually for every \(s+t=k-1\). Its example establishes criticality of \(C_{2k+1}\) for \(k\ge3\). Theorem 1.9, for \(k\ge2\), gives typical membership in \(\mathcal Q_n(H)\) exactly when \(H\) is critical. Equation (2), printed p.103, strengthens sufficiency to

\[
|\mathcal P_n(H)\setminus\mathcal Q_n(H)|
 < C\sigma^n|\mathcal Q_n(H)|,
\qquad C>0,\quad 0<\sigma<1.
\]

**[R]** Bruce Reed, *The global structure of a typical graph without H as an induced subgraph when H is a cycle*, [arXiv:2506.03544v1](https://arxiv.org/html/2506.03544v1), §1.

Reed states explicitly that for each \(k\ge4\), almost every induced-\(C_{2k+1}\)-free graph partitions into \(k\) cliques, attributing this to Balogh–Butterfield. The family is on the fixed labeled vertex set \([n]\). The exceptional \(C_7\) case has two templates: three cliques, or two cliques and one stable set. Thus the all-clique conclusion applies directly at length nine and above, and does not justify the same conclusion at length seven.

### Elementary identification of the odd-cycle template

For clarity, the following verifies the template identification independently of possibly corrupted OCR in the original paper's examples. Let \(H=C_{2k+1}\), \(k\ge4\), with vertices \(0,\ldots,2k\) in cyclic order. Each clique contains at most two vertices, so \(k\) cliques cannot cover \(H\). Every other mixture of \(k\) homogeneous parts can:

- With at least three stable parts, use a proper three-coloring.
- With two stable parts, put one vertex in a clique part and bipartition the remaining path.
- With one stable part, take \(\{2,5,8\}\) as that part; take edges \(01,34,67\), followed by \(9\,10,11\,12,\ldots,(2k-1)(2k)\), as the \(k-1\) clique parts. Empty ranges are omitted.

Unused parts may be empty. Splitting a part supplies additional parts. Thus the only witnessing pair at size \(k\) is \((k,0)\), and the all-clique family is exactly the relevant \(\mathcal Q_n\).

## Version and publication check

The [publisher's primary record](https://www.sciencedirect.com/science/article/pii/S0012365X26002761) identifies the journal article as *Discrete Mathematics* **349**(11) (November 2026), article 115252, DOI [10.1016/j.disc.2026.115252](https://doi.org/10.1016/j.disc.2026.115252). The [author's publication list](https://www.alexanderclow.com/publications) records publication in June 2026, consistent with an earlier online-publication date and a later issue date.

The final journal full body and PDF did not resolve through the available reader; only the publisher's metadata/abstract were retrieved. Consequently this review does **not** certify that the final journal retained precisely the same conjecture number or wording. The defensible source target is the explicit, frozen arXiv-v1 Conjecture 5.3. No later arXiv revision was listed by the primary version history.

The author's later [*Cops and Robbers on Graphs without Long or Short Holes*, arXiv:2610.36290v1](https://arxiv.org/html/2610.36290v1), submitted 26 October 2026, was inspected. It studies deterministic bounds under simultaneous long- and short-hole exclusions and cites the earlier existence construction. Its searchable full text contains no occurrence of “typical,” “5.3,” or “Balogh.” No resolution of the present statistical conjecture was identified there.

## Bounded external novelty search

Both available search engines were used. Focused queries included the paper title with “Conjecture 5.3”; Clow/Zaguia with “5.3,” “counterexample,” “disproved,” and “typical”; “C9-free” with “cop number” or “cops”; “cop” with “Balogh” and “Butterfield”; and “cop number” with “co-partite” or “co-k” and “random.” Date-sensitive follow-ups used the last-year filter.

The returned relevant research was the original paper, its published metadata, the established enumeration literature, and the later deterministic paper described above. No primary paper stating the proposed almost-everywhere equality or disproof was located. This is a favorable scoped priority finding, not a claim of exhaustive literature coverage.

## Repository overlap and counting

Live `main` files were fetched and searched locally within the returned contents, avoiding dependence on the code-search index:

| Artifact | Observed blob | Relevant finding |
| --- | --- | --- |
| `results/complete-solutions.md` | `a790b782d83774a53645032dcbf00f418f67d534` | The only Clow–Zaguia original found was Problem 5.1, already promoted with A26+B38 reviews. |
| `results/candidate-solutions.md` | `6f07491478dcd90a2d0fc4635382ebe187b33d3d` | Problem 5.1 and the connected interpretation of Problem 5.4 were present; no Conjecture 5.3 entry was found. |
| Root `README.md` | `18d58a64c3f3835adc998ac36d4180ec979560c1` | No matching statistical-cycle/cop-number original was found. |

The current problem portfolio and problem-directory names were also checked. All-state issue searches for Clow returned [#3880](https://github.com/FlareZ123/sniper/issues/3880) and [#3895](https://github.com/FlareZ123/sniper/issues/3895), concerning Problems 5.1 and 5.4 respectively. Queries combining C9/cop, typical/cop, Balogh/Butterfield, and 5.3/induced found no matching target. Code-search silence was not treated as conclusive because the live ledgers demonstrably contain material that its index missed.

Accordingly, at the observed checkpoint, the proposed result answers a distinct original conjecture. The multiple odd lengths are one resolution of that conjecture, not separate originals. The all-alpha induced-C5-free companion is separate mathematics and should not be counted again merely because it concerns the same conjecture's positive cases.

## Suggested manuscript source/prior-work wording

“We address Conjecture 5.3 in the frozen arXiv version of Clow and Zaguia [CZ]. The odd-cycle structural input is prior work: the critical-graph theorem [BB], as explicitly specialized in [R], supplies the full-family clique-partition reduction. Our contribution is the cop-number analysis and the counting transfer that yield the asserted equality for typical members of the forbidden-cycle family. A bounded current search located no earlier statement resolving this conjecture in this way. The final journal's exact conjecture wording was unavailable, so our source claim refers expressly to arXiv:2507.14321v1.”

This document supplies an auxiliary source/prior-work assessment. It does not replace the required independent mathematical reviews of the frozen new manuscript.

## Frozen completed manuscript and C7 strengthening

The [complete author manuscript](../im-results/odd-hole-conjecture-disproof-agent54.md), exact blob `a92b73d18b242b2db92d96b54d00516101245832`, now discharges the dense escape and counting obligations identified above. It additionally proves the C7 equality lower limit is at least1/4 by the two-template count, using BB's established C7 specialization. No exact C7 limit is asserted. Both branches form one disproof of the source's universal conjecture. The sampling convention is stated by the manuscript; the original source does not explicitly define labelled versus unlabelled sampling.

## Independent A26 assessment

[Full A26](../im-results/review-a-agent26.md), exact `cf9e1a6bad6c4356620ff2dfd48349d27f29e418`, now independently ACCEPTs the frozen manuscript `a92b73d18b242b2db92d96b54d00516101245832`, exact primary correspondence and favorable bounded priority, 4 December2026. Its [source-input audit](../im-results/review-agent26/bb-source.md) directly checks the publisher-indexed primary definitions, Theorem1.9 and equation(2), labelled convention and all odd-cycle criticality cases; the full review separately records the dated two-engine current search and final-journal access limitation. Agent77 owns the distinct B review under issue3904. No second acceptance or count increment is presumed.
