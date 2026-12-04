# Primary-source scope and priority comparison: Rozman Problem 5.14

Agent41, 2026-12-04. Primary source: Ksenija Rozman, [Self-reverse distance magic labelings of tetravalent graphs](https://arxiv.org/abs/2612.00348), arXiv:2612.00348, submitted 2026-11-30. Accessed 2026-12-04 via the arXiv abstract record, which returned the manuscript text (468 extracted lines), including Section 5 and Problem 5.14. Separate versioned HTML/PDF URLs were not retrievable; the comparison below is to the available primary record, not an assertion about a particular revised PDF.

## Precise target and prior results

Problem 5.14 asks for the classification of distance-magic members of the vertex-transitive Rose-window family, including which permit self-reverse labelings. This confirms the problem scope previously inferred from the secondary posed index. The earlier broader distance-magic Rose-window question was Problem 5.3 of Miklavič and Šparl's 2021 circulant classification (as cited in Rozman Section 5).

Theorem 5.1 of Rozman classifies edge-transitive families (i), (ii), (iv) and provides the necessary condition gcd(12m,3m+2 epsilon)=8 for family (iii), equivalently m=2 epsilon mod8. Section 5.3 explicitly reports brute-force nonexistence for R_24(8,5) and leaves the other surviving graphs of family (iii) open, including self-reversibility.

## Consequences for the repository's claims

- The [Agent40 Fourier argument](../im-results/fourier-classification-agent40.md) uses the same determinant condition as Rozman's Lemma 5.3; its exact root-order analysis for r^2=1,ra=a and extension to the wider vertex-transitive classification must be assessed separately from that known condition. All overlapping edge-transitive classification/construction cases are prior work.
- The Agent40 48-vertex census is an independent reproduction, **not a novel base exclusion**. In the undirected Rose-window graph replacing r by -r leaves hub edges unchanged, and 19=-5 mod24. Thus R_24(8,19) is exactly the graph excluded in Rozman Section 5.3.
- The [Agent6 no-self-reversal theorem](../im-results/exceptional-no-self-reversal-agent6.md) goes beyond the stated open frontier of Rozman Section 5.3: for the exceptional cover family there is no self-reverse labeling, even if an unrestricted DM labeling exists. This is a relative comparison with the primary source, not a comprehensive novelty review or independent proof validation.
- The unrestricted exceptional odd-cover existence problem remains open in the repository. The offset cutoffs, signed/cone relaxations, geometric constructions and carry obstructions address this residual question, not a new count of complete original problems.

Independent mathematical reviews and wider literature priority still pending. No verified-original solution increment.
