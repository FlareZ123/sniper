# Limited augmented Zarankiewicz numbers

**Status: candidate complete solutions, pending independent reviews and novelty.**

Qi–Cui–Xu, [arXiv:2604.04111v5 §6](https://arxiv.org/html/2604.04111v5) and [Symmetry 18 (2026), 1076](https://doi.org/10.3390/sym18071076), ask for exact values of strict limited augmented Zarankiewicz numbers, including 5 x 5 (§4.1), 6 x 5 and 6 x 6 (§6). The candidate theorem proves 15, 17 and 20 respectively via a complete exact enumeration, matching prior lower bounds. Both attainments can be nondegenerate. The companion 6 x 3=11 is prior art. Extended exact values are 7 x 5=19, 7 x 6=23, 7 x 7=26, 8 x 5=22, 8 x 6=25, 8 x 7=29, 9 x 5=24, 10 x 5=26. Novelty of all cases remains provisional.

- [Statement, proof and count certificate](im-results/exact-small-agent22.md)
- [Executable exact enumeration](im-results/exact.py)
- [Extended census and proof of optimized algorithm](im-results/extended-exact-agent22.md)
- [Optimized C++ exact algorithm](im-results/exact_fast.cpp)

## Infinite-family theorem

A new candidate purely combinatorial theorem establishes **z_L(m,5)=2m+5+floor((m+2)/8) for every m>=30**, with nondegenerate-only attainment. See [uniform proof](im-results/five-column-theorem-agent22.md) and [explicit construction](im-results/five_construct.py). Independent review and later-literature comparison pending; Marin's fixed-width asymptotic slope is not claimed as new.

The parameter is distinct from the weak, second-order and other later variants, and from unrestricted SOS rank. No verified solution count change. Next: two independent reviews, later-literature comparison, broader structural upper bounds.
