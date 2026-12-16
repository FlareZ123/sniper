# Cyclic central-product search for the (C_2^4) valuation gap

**Status:** finite computational search only; no classification claim.

## Method

For (N=8,16,32), (k=2,3,4), and (G=D_{2N}) or generalized quaternion (Q_{2N}), form
[
H=(G	imes C_{2^k})/langle(z_G,c^{2^{k-1}})angle,
]
where (z_G) is the central involution of (G). Enumerate all elements with square one, then count ordered commuting quadruples. The count is exactly (|operatorname{Hom}(C_2^4,H)|).

## Results

| Target | Order | Involutions including identity | Hom count | (v_2) | Odd unit |
|---|---:|---:|---:|---:|---:|
| D16*C4 | 32 | 12 | 1216 | 6 | 19 |
| D16*C8 | 64 | 12 | 1216 | 6 | 19 |
| D16*C16 | 128 | 12 | 1216 | 6 | 19 |
| D32*C4 | 64 | 20 | 2176 | 7 | 17 |
| D32*C8 | 128 | 20 | 2176 | 7 | 17 |
| D32*C16 | 256 | 20 | 2176 | 7 | 17 |
| D64*C4 | 128 | 36 | 4096 | 12 | 1 |
| D64*C8 | 256 | 36 | 4096 | 12 | 1 |
| D64*C16 | 512 | 36 | 4096 | 12 | 1 |
| Q16*C4 | 32 | 12 | 1216 | 6 | 19 |
| Q16*C8 | 64 | 12 | 1216 | 6 | 19 |
| Q16*C16 | 128 | 12 | 1216 | 6 | 19 |
| Q32*C4 | 64 | 20 | 2176 | 7 | 17 |
| Q32*C8 | 128 | 20 | 2176 | 7 | 17 |
| Q32*C16 | 256 | 20 | 2176 | 7 | 17 |
| Q64*C4 | 128 | 36 | 4096 | 12 | 1 |
| Q64*C8 | 256 | 36 | 4096 | 12 | 1 |
| Q64*C16 | 512 | 36 | 4096 | 12 | 1 |

A valuation-7 candidate was found: D32*C4 (count 2176), D32*C8 (count 2176), D32*C16 (count 2176), Q32*C4 (count 2176), Q32*C8 (count 2176), Q32*C16 (count 2176). It requires independent verification.

The exact (C_2^4) valuation-7 question remains open outside this finite family search. Reproducer: `../sims/search_cyclic_central_products_c2d4.py`.
