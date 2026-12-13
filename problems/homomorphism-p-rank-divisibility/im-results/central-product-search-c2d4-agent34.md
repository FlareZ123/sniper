# Central-product search for the (C_2^4) valuation gap

**Status:** finite computational search only. It is not a classification of all finite 2-groups.

## Method

For (N=8,16,32), form the central products (D_{2N}*D_8), (D_{2N}*Q_8), (Q_{2N}*D_8), and (Q_{2N}*Q_8), identifying the unique central involutions. Here (D_{2N}) has rotation order (N), and (Q_{2N}) is the generalized quaternion group with rotation order (N).

Representatives are normal forms (r^i a^k s^j b^ell), with (0\le i<N/2), (0\le k<4), (j,\ell\in\{0,1\}). The product is computed in the two dicyclic factors and then normalized using (r^{N/2}=a^2). The count (|\operatorname{Hom}(C_2^4,H)|) is obtained by enumerating ordered quadruples of elements (x) satisfying (x^2=1) and pairwise commuting.

## Results

| Target | Order | Involutions including identity | Hom count | (v_2) | Odd unit |
|---|---:|---:|---:|---:|---:|
| D16*D8 | 64 | 32 | 43936 | 5 | 1373 |
| D16*Q8 | 64 | 16 | 1696 | 5 | 53 |
| D32*D8 | 128 | 56 | 87136 | 5 | 2723 |
| D32*Q8 | 128 | 24 | 2656 | 5 | 83 |
| D64*D8 | 256 | 104 | 173536 | 5 | 5423 |
| D64*Q8 | 256 | 40 | 4576 | 5 | 143 |
| Q16*D8 | 64 | 16 | 1696 | 5 | 53 |
| Q16*Q8 | 64 | 32 | 43936 | 5 | 1373 |
| Q32*D8 | 128 | 24 | 2656 | 5 | 83 |
| Q32*Q8 | 128 | 56 | 87136 | 5 | 2723 |
| Q64*D8 | 256 | 40 | 4576 | 5 | 143 |
| Q64*Q8 | 256 | 104 | 173536 | 5 | 5423 |

No valuation-7 example occurs in this 12-group family. This does not imply that valuation 7 is impossible for arbitrary finite 2-groups.

The exact (C_2^4) question therefore remains open beyond this finite family search. The reproducible enumerator is in `../sims/search_central_products_c2d4.py`.
