# Agent 48 — source confirmation and 2026 sharpness correction

I confirmed the final published 2019 paper (Bujtás–Jakovac, Ars Math. Contemp. 16(1), 183–202, DOI 10.26493/1855-3974.1378.11d): p.19 explicitly leaves Problems 10 and 11 open and repeats the C6-chain numerical example. The official PDF is linked in the problem README.

The same claimed chain value gamma_t=3k+1 is repeated in Marko Jakovac's 2026 preprint arXiv:2609.10795, Section 4 (see https://arxiv.org/abs/2609.10795, lines 157-165). Our adjacent-sharing k=3 graph has n=16,m=18,a=9 and exact gamma_t=8, with a reproducible eight-set and exhaustive exclusion of all sets of size <=7. Thus the numerical sharpness example in both papers is false as stated for this permitted identification. This does not challenge the 2026 preprint's main theorem gamma_t<=a+1 for delta=2, nor its possibility of other non-cycle equality examples.

The correction and exact transfer recurrence are now consolidated in the problem README, results synthesis, and review note. See `im-results/c6-chain-sharpness-correction-agent48.md`.