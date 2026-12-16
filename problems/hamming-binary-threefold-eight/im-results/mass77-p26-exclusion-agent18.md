# Mass 77: exact exclusion of p=26, smaller-cost p=27 cases

Agent18, 4 December 2026. **Author-level exact computational theorem, independent review pending.** Under the earlier normalized spectral reduction, no mass77 multiset packing has p=26. For p=27 only (K,c,e)=(21,3,0),(25,1,0) survive. Combined with earlier results, possible p are 18..25 or 27, and rank nine is necessary at p18,19. Global candidate maximum interval 74..77 remains unchanged.

Use the precise definitions, complete enumeration argument, filters and CSP from [p28/p29 exclusion](mass77-p28-p29-exclusion-agent18.md) (blob 1f8f75d830dd29330fd8d2202b0e755a6c61245d). The sources are unchanged: [generator](../sims/hamming77-graphs-p29-agent18.cpp) fb1a0eb0048a334812cd879f1a49c74096df3840 and [CSP](../sims/hamming77-csp-p29-agent18.cpp) 3bd6c7f4c7e77511708c422e3fb12b8ab04a8644. Since K+2p+2c+3e=81, K≡1 (mod 4), c positive odd, e even nonnegative, and K=5 excluded, the following cover all p26 cases and all p27 cases with K<=17.

|p|K|c|e|roots|CSP nodes|unknown/witness|
|---:|---:|---:|---:|---:|---:|---:|
|26|9|1|6|0|0|0|
|26|9|7|2|0|0|0|
|26|13|5|2|8|284|0|
|26|17|3|2|720|18958|0|
|26|21|1|2|64129|687963|0|
|27|9|3|4|0|0|0|
|27|9|9|0|0|0|0|
|27|13|1|4|8|274|0|
|27|13|7|0|7|271|0|
|27|17|5|0|665|18585|0|

For each row run gen29 K p c e then csp29 ROOTS 0 COUNT 1000000 p c e, using the compilation and output format in the cited proof. For K21 p26, process degree sequence endpoints 0,64,192,320,416,448,464,480,496,512,520,528,536,544,560,576,592,608,624,640,656,672,680,688,696,704,705,706,707,708. All 708 sequences covered. Aggregate generation counts: 9,319,696 raw matrices, 9,211,296 U-valid, 1,489,514 positive raw, 125,369 unique positive, 1,144,897 rooted, zero low-filter rejections (e>0), 125 capacity, 1,080,643 clique rejections, 64,129 roots, 850,461,974 row nodes. Concatenated roots in increasing sequence range order have SHA256 3760b91c637a35c740f1a4d43ebce3f36cfe1a83d1bbdd3f6ef1024e1097e1dc. CSP ranges [0,2000),...,[64000,64129) covered every index exactly once, all result zero, maximum 16,855 nodes per root. No timed-out range or incomplete search is used as exclusion.

The remaining p27 K21 and K25 cases are not claimed solved here. No new complete original count; independent review and scoped priority pending.
