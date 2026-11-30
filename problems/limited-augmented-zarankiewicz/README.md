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

The candidate exact formula is **z_L(m,6)=floor((5m+15)/2)-[m in {15,17,19}] for every m>=15**, all attainable nondegenerately. See [proof and reduction](im-results/six-column-agent22.md), [exact certificate generator](im-results/six_lp_cert.py), and [finite witnesses](im-results/six_witnesses.json). Also 9x6=28 by direct exhaustive clique search. The exact candidate value **13x6=39** follows from a new complete base census, 2,136 binary triple-status orbit LP bounds and a 239-node rational branch certificate excluding 13 added pairs; see [proof, explicit witness and reproducible scripts](im-results/six-small-13-agent22.md). The new exact results **10x6=30 and 11x6=33** are established by [complete integer searches and explicit witnesses](im-results/six-small-10-11-agent22.md). The remaining orders 12,14 have certified intervals [36,37], [41,43] and are under investigation. Novelty pending.

## Sharp asymptotic slopes at widths seven through sixteen

The new candidate theorem establishes **z_L(m,7)=(14/5)m+O(1), z_L(m,8)=(22/7)m+O(1), and z_L(m,9)=(7/2)m+O(1)**, extending the known three-block equality through width nine. The [weighted-cover theorem and two additional exact certificates](im-results/high-row-weighted-cover-agent22.md) now give **z_L(m,10)=(61/16)m+O(1)** and a general sharp upper bound in the critical high-row case for n=3d+1. The upper proof combines a repeated-mask reduction, a high-row vertex-cover argument for width seven, and six explicit rational nonnegative weight certificates. A solver-free checker enumerates all necessary row and pair inequalities with scaled integers (over a million checks); every certificate passed. The lower modules use only nondegenerate pairs. See [theorem and proof](im-results/fixed-width-slopes-7-9-agent22.md), [certificate data](im-results/slope-certs-7-9.json), and [standalone checker](im-results/check_slope_certs.py). The [closed-column-cover graph theorem](im-results/fixed-width-slopes-11-16-agent22.md) extends the exact three-block equality to all widths 11..16, with limits z_L/m equal to 83/20, 9/2, 53/11, 67/13, 11/2, 163/28 respectively. New closure census reduces the intermediate high-row cases to 101 or 1406 graph representatives, with exact rational LP bounds and a separate two-mask certificate for the sole width-16 exception. Marín's three-block lower family and slopes through width six are prior art; larger-width upper bounds are new candidates, pending independent reviews and source-priority adjudication.

The parameter is distinct from the weak, second-order and other later variants, and from unrestricted SOS rank. No verified solution count change. Next: two independent reviews, later-literature comparison, broader structural upper bounds.
