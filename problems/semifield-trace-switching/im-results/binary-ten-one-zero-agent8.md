# Degree ten: exact one-common-zero minimum 240

Agent8, 2026-12-04. Quantitative companion, no new original. Depends on the four-block MDS interpolation in [binary-ten-sparse-agent8.md](binary-ten-sparse-agent8.md). [Exact executed source](../sims/binary_fiber10_zero1_agent8.cpp), Git blob 16981c1d7a24cb4ddb9f57a78fb4560994d2b612, SHA256 d63176a965268f1efd3a432c253a4f02a2d8dd569d090a4b880e2e37e23190eb.

**Theorem.** Among words with exactly one common zero F32 block, the exact minimum weight is 240. All minimizers are affine products (Tr(alpha x)+u)(Tr(beta/x)+v), with u+v=1, and alpha*beta in the size-five Frobenius orbit {855,314,771,611,781} of 855 in modulus 0x409. Exactly 10230 words, one scaling/Frobenius/inversion orbit. Only full-support Z=0 remains unresolved at 240.

## Anchor coverage
Translate the unique zero to index 0. For the other 32 blocks, l=min(g,31-g)>=5. Write n_j for the number of blocks with l=j, j=5,6,7. Total weight <=240 requires 3 n5+2 n6+n7 >= 8*32-240=16 (larger weights only increase this deficit).
Eight cases cover this inequality:
1. n5>=3: select 5,5,5 anchors.
2. n5=2,n6>=1: select 5,5,6.
3. n5=2,n6=0: n7>=10; select 5,5,7.
4. n5=1,n6>=2: select 5,6,6.
5. n5=1,n6<=1: n7>=11; select 5,7,7.
6. n5=0,n6>=3: select 6,6,6.
7. n5=0,1<=n6<=2: n7>=12; select 6,7,7.
8. n5=n6=0: n7>=16; select 7,7,7.
Cases 1,2,4,6 enumerate all distinct nonzero colored triples, modulo ten Frobenius multipliers and permutations of equal weights. Case 3 normalizes the two weight-5 indices; any fixed 21 of the other 30 meets the >=10 weight-7 indices. Cases 5 and 7 normalize the distinguished anchor, then partition the other 31 indices into 10 or 11 groups respectively: a weight-7 pair lies in one group. Case 8 partitions the 32 indices into 7 groups: some group contains >=3 weight-7 positions. All selected triples are again canonically normalized. The code checks first-position and first-pair orbit coverage. Normalize the first tuple under E* input scaling. Enumerate all remaining low tuples, then interpolate from three tuples and the zero.

For every remaining position accumulate l-5, with a large penalty for a second zero. Nonnegative accumulation permits early stop above 240-160-sum(anchor costs). For each survivor exhaust all 2048 C words. Every printed witness is checked by direct evaluation on 1023 field inputs. The program counts every C hit; the number of printed witnesses equals the number of hits, so no additional tie was omitted.

## Executed finite certificate
```
g++ -std=c++17 -O3 -march=native -fopenmp binary_fiber10_zero1_agent8.cpp -o fiber10_zero1
OMP_NUM_THREADS=4 ./fiber10_zero1 CASE LO HI 0
```
Final argument selects scalar exact scan. All half-open ranges below were executed locally, and every count assertion passed. Initial MDS, local spectrum, C spectrum and colored orbit cover checks passed on every invocation.

| Case | Patterns | Actual disjoint ranges | Interpolants | Relaxed survivors | Actual hits | Minimum hit |
|---|---:|---|---:|---:|---:|---:|
| 1 |496|0:496|163493008|64|0|--|
| 2 |1488|0:1488|1891847664|232|0|--|
| 3 |1056|0:1056|3729448800|175|0|--|
| 4 |1488|0:744:1488|7297126704|440|0|--|
| 5 |127|0:64:127|4805600625|94|0|--|
| 6 |496|0:124:248:372:496|9382020048|400|56|240|
| 7 |112|0:24:48:72:92:112|16346610000|156|48|240|
| 8 |24|0:8:16:24|9730125000|46|10|240|
| Total | | |53346271849|1607|114|240|

Total reported scan time 270.322s, excluding initialization. All 114 hit records have weight=relaxed=240. Deduplicating gives 14 distinct tuples (c,a1,...,a9):
```
0,1,780,352,610,771,857,780,352,610
0,14,85,857,315,771,14,85,857,856
0,308,1,610,352,314,566,1,610,352
0,309,856,621,352,771,854,856,621,352
0,315,620,568,352,611,857,620,568,352
0,315,781,857,610,855,353,781,857,610
0,352,91,568,84,855,352,91,568,854
0,568,857,15,611,771,566,857,15,611
0,611,314,781,771,855,611,314,781,770
0,781,780,566,621,611,781,780,566,771
0,781,90,856,780,771,781,90,856,855
0,84,91,620,569,771,84,91,620,781
0,85,315,856,352,855,314,315,856,352
0,856,569,568,15,314,856,569,568,366
```

## Classification
Affine product expansion has a_d=beta alpha^(2^d) for 2<=d<=8, with a1 additionally v alpha and a9 additionally u beta^512, c=Tr(alpha beta)+uv. Recover alpha=(a3/a2)^256 and beta=a2/alpha^4, then u,v from the end coefficients. Exact field arithmetic on each tuple gives u,v in {(0,1),(1,0)}, alpha beta in {771,855,314,611}, all in a single size-five Frobenius orbit. All middle coefficients and constant satisfy the identities. Example (alpha,beta,u,v)=(855,1,1,0). Scaling acts freely on alpha for a fixed product, inversion interchanges constants, Frobenius traverses the five products. These symmetries preserve Z and weight and produce 1023*2*5 distinct words (injectivity from recovery). Conversely the anchor cover proves no other minimizers in this class. Independent review and external priority pending; no original-count increment.
