# Limited augmented Zarankiewicz numbers

**Status: candidate complete solutions, pending independent reviews and novelty.**

Qi–Cui–Xu, [arXiv:2604.04111v5 §6](https://arxiv.org/html/2604.04111v5) and [Symmetry 18 (2026), 1076](https://doi.org/10.3390/sym18071076), ask for exact values of strict limited augmented Zarankiewicz numbers, including 5 x 5 (§4.1), 6 x 5 and 6 x 6 (§6). The candidate theorem proves 15, 17 and 20 respectively via a complete exact enumeration, matching prior lower bounds. All three attainments can be nondegenerate. The companion 6 x 3=11 is prior art. Extended exact values are 7 x 5=19, 7 x 6=23, 7 x 7=26, 8 x 5=22, 8 x 6=25, 8 x 7=29, 9 x 5=24, 10 x 5=26. Novelty of all cases remains provisional.

- [Statement, proof and count certificate](im-results/exact-small-agent22.md)
- [Executable exact enumeration](im-results/exact.py)
- [Lean generic completeness proof and three native finite certificates](im-results/lean-certificate-agent22.md)
- [Extended census and proof of optimized algorithm](im-results/extended-exact-agent22.md)
- [Optimized C++ exact algorithm](im-results/exact_fast.cpp)

## Complete five-column theorem

The complete candidate classification is **z_L(m,5)=2m+5+floor((m+2)/8)-[m in {14,15,17,23}] for every m>=10**, with nondegenerate-only attainment. For m=5..9 see the census above. The upper proof uses 792 exact rational dual certificates and complete integer branches for two exceptions; see [complete theorem](im-results/five-column-complete-agent22.md), [certificate generator](im-results/five_lp_cert.py), and [finite witnesses](im-results/five_witnesses.json). A separate purely combinatorial proof covers m>=30. See [uniform proof](im-results/five-column-theorem-agent22.md) and [explicit construction](im-results/five_construct.py). Independent review and later-literature comparison pending; Marin's fixed-width asymptotic slope is not claimed as new.

## Six-column theorem (m>=15)

The candidate exact formula is **z_L(m,6)=floor((5m+15)/2)-[m in {15,17,19}] for every m>=15**, all attainable nondegenerately. See [proof and reduction](im-results/six-column-agent22.md), [exact certificate generator](im-results/six_lp_cert.py), and [finite witnesses](im-results/six_witnesses.json). Also 9x6=28 by direct exhaustive clique search. Orders 10..14 remain under investigation. Novelty pending.

The parameter is distinct from the weak, second-order and other later variants, and from unrestricted SOS rank. No verified solution count change. Next: two independent reviews, later-literature comparison, broader structural upper bounds.
