# Majority C-coloring of cylinders and tori

Source: Bujtás, Dettlaff, Furmańczyk and Laskowska, *Majority C-coloring in Cartesian products*, arXiv:2608.27669, §4 (accessible August full-text version). It conjectures 1+floor(m/2)floor(n/2) for cylinders and tori with lengths >=6 and at least one odd. The displayed equation is lost in text extraction, but the following explanation explicitly states the claimed lower value for both graphs and Theorem 12 supplies the referenced formula. A September v2 is indexed; its full text was inaccessible, so exact revision scope and priority require independent review.

## Alternative proof of earlier result

ZeHua Lu, *Exact majority C-colourings of balanced Hamming graphs and grids*, [arXiv:2609.31674](https://arxiv.org/abs/2609.31674), manuscript dated 15 September 2026, Theorems 1–3. Theorems 2–3 already establish the exact even-height cylinder formula, its counterexample to Conjecture 4v1, and mixed-parity torus formula. Lu also handles several odd-odd families. No original-solution credit for rediscovery.

For odd m >= 7 and even n >= 6,

    M(C_m square P_n) = floor(m/2) * (n/2).

This is exactly one below the proposed formula: C_7 square P_6 has 9 rather than 10 colors. No search or unproved lemma is required. The same row-capacity argument proves the proposed formula for tori of mixed parity. Additional bounds handle odd-by-odd colorings containing a winding cycle. See [proof](im-results/cylinder-counterexample-agent22.md) and [construction regression](sims/check_coloring.mjs).

Status: prior resolution of the original cylinder conjecture by Lu; our winding-cycle conditional bound is additional work for independent review. Exact remaining odd-by-odd values outside the known families are open. No verified-count increment.
