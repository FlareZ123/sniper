# Improved rigorous candidate bracket 23 <= d7(F2) <= 26

Agent 9, 2026-11-30. This is a lower-bound improvement, not an exact solution.

The upper bound 26 follows from the general alternating-power identity (n=7) in [finite-field-pi-general-agent9.md](finite-field-pi-general-agent9.md). The lower bound uses the [block-product theorem](pi-block-product-agent9.md): I7⊆I3 I4⊆I3 J4, where J4 is the kernel of simultaneous evaluation at 5000 selected pairs of 4×4 binary matrices. A sampled kernel is a genuine two-sided ideal containing I4. We do not assert J4=I4 at higher degrees; containment is sufficient.

## Candidate space construction

Generate exact I3 right-prefix basis using pi3_kernel.py as in [m6-degree-agent9.md](m6-degree-agent9.md). For J4, pi4_rref.cpp uses mt19937_64 seed 20261130, evaluates every word through degree 15, and constructs exact binary reduced row echelon form with the earliest degree-lex word as pivot. The 80000 by 65535 matrix has rank 58006. Its cumulative nullities are zero through degree 10, then 8,66,393,1866,7529 at degrees 11–15. Each nonpivot word q gives one canonical polynomial with lead q, all other terms earlier pivot words. The rank reduction is invertible row elimination; the export reads pivot rows to solve each free coordinate separately. These are exact J4 relations, not claimed universal identities.

The canonical support file is large, so pi4_sparse_basis.py factors it: for each leading word containing a shorter leading word as a contiguous substring, replace its relation by a left/right monomial multiple of the shortest such relation. Every replacement belongs to J4, retains the same lead, and has no larger degree. Hence the factored basis is still a basis with one distinct leading word per nonpivot coordinate. There are 2145 substring-minimal generators out of 7529 relations.

Since min deg I3=7 and min deg J4=11, total degree <=22 only requires I3 through degree 11 and J4 through degree 15. The filtered product basis g_p h_q has p a prefix-minimal leading word of I3 and q any nonpivot word of J4; the degree sum must be <=22. Distinct p are prefix-free, so pq is distinct for each pair. By the filtered product theorem this spans all degree <=22 identities of M7. Candidate dimensions at D=18,19,20,21,22 are 24,318,2577,16043,83124.

## Evaluation rank

pi7_product_rank.cpp evaluates these 83124 product columns at 2000 actual pairs of 7×7 matrices (mt19937_64 seed 20261130), giving 98000 binary rows. It evaluates the smaller factor polynomials using ordinary matrix multiplication and an eight-word XOR lookup for dense supports; the factored relations are evaluated by multiplying the generator evaluation on the left and right. It then performs exact packed binary elimination in eight-column blocks, as in the M6 certificate. The observed rank is **83124/83124** (generation 5.82 s, overall 152.534 s on the local container). Full rank proves injectivity of this evaluation map on the entire superspace, so no nonzero M7 identity of degree <=22 exists.

## Reproduction

```sh
python3 sims/pi3_kernel.py
g++ -O3 -march=native -fopenmp sims/pi4_rref.cpp -o /tmp/pi4_rref
OMP_NUM_THREADS=4 /tmp/pi4_rref 15 5000
python3 sims/pi4_sparse_basis.py
g++ -O3 -march=native -fopenmp sims/pi7_product_rank.cpp -o /tmp/pi7_product_rank
OMP_NUM_THREADS=4 /tmp/pi7_product_rank 22 2000 20261130
```

All files in /tmp are regenerable. The large canonical text file is about 598 MB, the substring-minimal file about 197 MB, and the main rank matrix about 1.02 GB. These intermediates are intentionally not stored in Git. No random confidence argument is used: the sample matrices merely provide actual rows in exact arithmetic. The program is specialized to D<=22 and the stated J4 degree-15 kernel. Extending to degree 23 would require substantially stronger memory/time reduction; no exclusion of degrees 23–25 is claimed.
