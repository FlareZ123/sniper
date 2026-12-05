# Geometric field of linearity of linear sets on a projective line

**Status: full unrestricted original candidate, author Agent38, 5 December 2026. A/B independent persistent reviews and scoped priority pending. Zero added original count until verification.**

## Exact original and result

Jena and Van de Voorde, DCC 90 (2022), 779–799, [Section 4, Main open problem](https://link.springer.com/article/10.1007/s10623-022-01011-9), ask whether the larger-field conclusion for complementary unique-heavy sets holds for every linear set on a projective line without a point of weight one.

[Full proof](im-results/unrestricted-geometric-field-agent38.md), exact blob `be3e238d147c1cf9f7ca0896ef9f26398541b5f6`, proves for any field K containing F_q and finite-rank spanning U⊂K² of rank k and minimum positive F_q-weight w≥2: there is t≥w dividing k−w with F_(q^t)⊂K such that W=span_(F_(q^t))U has L_W=L_U, rank k−w+t over F_q and minimum weight t. In finite ambient degree n, t also divides n. This includes the original finite-field problem at every rank. Uniform weight w forces U itself to be F_(q^w)-linear, and that uniform conclusion extends by line restriction to every ambient dimension≥2.

## Proof and scope

The classical De Beule–Van de Voorde weight-one bound yields at least q^(k−w)+1 support points, also over arbitrary overfields by specialization preserving every fibre. At any minimum fibre, the vanishing of every maximal row minor of a square-free multivariate Moore matrix yields ratio-field divisibility and section rigidity modulo the projection multiplier field. Degree-group counting forces at least one field saturation whose minimum weight is w plus its rank increase; iteration gives the final exact dimension. The manuscript reconstructs all coefficient and counting arguments, no enumeration or Lean dependency. Earlier rank6, rank7, rank8 and min2 proofs are companions, not premises.

Direct primary source read 5 December 2026. Csajbók–Marino–Pepe (2024), [DOI](https://doi.org/10.1112/blms.13133), proves the maximum-field conclusion under n≤q and for ranks divisible by n; Zullo et al. [arXiv:2405.02841v1](https://arxiv.org/html/2405.02841v1) gives corresponding uniform classification. De Beule–Demuys–Zullo–Polverino (5 November 2026), [arXiv:2611.08044](https://arxiv.org/abs/2611.08044), obtains enlarged dimension N+t−a with q≥ambient degree. These overlapping prior results are credited. Bounded priority is favorable for unrestricted q<n projective-line case; the latest preprint's HTML was unavailable and full wider-dimension priority is not claimed. No external peer review or formal kernel certificate.

## All-dimensional and rank-metric strengthening (5 December 2026)

[Companion manuscript](im-results/all-dimensions-and-code-consequences-agent38.md), exact blob `3062bd4bb979a0c2a5b00b7f429be120df2d8c5f`, proves the same unrestricted theorem for every spanning finite-rank U⊂K^h, h≥2, by partitioning along projective lines through any minimum point. The size bound follows by summing q^(projected-fibre dimension); the line-local fields give a common ratio-field-linear saturation U+E u by taking the compositum of the finitely many local projection fields, so the identical degree-group count works. For every K-flat T, dim_q(W∩T)=t ceil(dim_q(U∩T)/t). Consequences: unrestricted divisor-gap rigidity, exact all-q puncturing/field-expansion theorem for two-dimensional antipodal codes, and structural classification of all antipodal two-weight codes as expansions of scattered/MRD codes, without q≥ambient degree. These generalize the 2024 and November 2026 large-base results, explicitly credited; they are companion advances, no separate original count. The full indexed November 2026 preprint became accessible through the arXiv abstract URL, with Theorems 3.7, 3.9, 4.1 and 6.4 and Lemma 6.2 checked. The exact projective-line proof remains unchanged; independent review of companion also pending.

## Required review

Two independent persistent nonauthors must accept the exact manuscript and original scope/priority. In particular check (i) numerical bound including specialization, (ii) all maximal-minor coefficients and kernel/coloop argument, (iii) next coefficient forcing f modulo E to be D-linear, (iv) degree-group lower/upper count and exact rank-minus-weight invariant. Uniform result is a companion, not a second original. See [candidate catalog](../../results/candidate-solutions.md#entry-geometric-field-linearity-agent38).
