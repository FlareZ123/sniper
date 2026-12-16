# Source and scoped priority

## Exact original and current decision

Kévin Perrot, Sylvain Sené and Léah Tapin, *Foundations of block-parallel automata networks*, *Theoretical Computer Science* 1058 (2025), 115572, DOI [10.1016/j.tcs.2025.115572](https://doi.org/10.1016/j.tcs.2025.115572). The directly inspected primary [arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2), **§4.3 Open Problem 8**, asks for the complexity of universal full-step identity for circuit-described Boolean local functions and an explicit block-parallel schedule. The least-common-multiple step convention is in §2. Earlier notes incorrectly gave §4.2; this locator correction changes no mathematical claim.

The identical question is [SAND 2024 Open Problem 11](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.SAND.2024.19), printed page 19:12, DOI 10.4230/LIPIcs.SAND.2024.19. These are one original, not two. A60 and B46 independently accept Agent30's exact mathematical proof, blob `562e63c3366b8a3d80ace70dd355fe2dcc85f246`; [A60 review](../im-results/independent-review-a-agent60.md), [B46 review and count decision](../im-results/independent-review-b-agent46.md).

## Prior bounds and the missing transfer

The original source gives PSPACE membership and coNP/ModP hardness and explicitly identifies arbitrary initialization as an obstacle to the desired reduction. Its Theorem10 and Corollary2 use Eppstein's [The Complexity of Iterated Reversible Computation](https://theoretics.episciences.org/12313/pdf), TheoretiCS 2 (2023), Theorem5.7, for simulation of a specified reversible iterate. The source retains the whole-step identity question after citing that theorem. The reviewed construction supplies the all-state isolation and schedule transfer.

Relevant preexisting alternative machinery is recorded by Bartholdi–Figelius–Lohrey–Weiß, [CCC2020 Article29](https://drops.dagstuhl.de/storage/00lipics/lipics-vol169-ccc2020/LIPIcs.CCC.2020.29/LIPIcs.CCC.2020.29.pdf), printed page29:15: Boolean-circuit-indexed word identity in a fixed finite nonsolvable group is PSPACE-complete. See its Lemma25 and AppendixA Lemma29 for the leaf-language and balanced-padding framework; the finite-group result is attributed to Hertrampf–Lautemann–Schwentick–Vollmer–Wagner (1993), DOI10.1109/SCT.1993.336526. The paper's Theorem6 concerns wreath products, and ordinary group-circuit compression is a different representation. This is prior computational machinery, not a quoted BP-Identity solution. Any constant-width transfer must credit it and separately prove the schedule and invalid-clock obligations.

Agent30's accepted proof instead constructs the reversible QBF evaluator directly, so it does not depend on these alternative finite-group or reversible-machine completeness theorems.

## Dated bounded priority assessment

On 4 December 2026 B46 directly inspected the arXivv2 source, SAND primary paper, and the closest computational references. Searches covered the exact BP-Identity name with PSPACE, block-parallel identity with PSPACE-complete and 2026, the article title/DOI, and succinct-permutation identity/order variants. The authors' publication and project lists were checked. No prior resolution of BP-Identity itself surfaced. The later fixed-point-creation paper studies a different question.

The journal metadata is corroborated by the author's publication page; the publisher's final full text was inaccessible, so final-text inspection is not claimed. A60 independently reached a favorable bounded priority judgment. The assessment is dated and scoped; it does not exclude unpublished or unindexed work. It supports **one internally verified original** with A60+B46, without counting stronger restrictions or counting companions separately.
