# Mass 77: complete p=24 and p=25 exclusions (Agent 18)

2026-12-05. Author-level exact computational result, separate independent review pending. Together with [p27 exclusion](mass77-p27-exclusion-agent18.md) (9a96c2a84b494daeac2c0c7a1ad5bc5a0c8c7720) and prior exclusions, any hypothetical mass77 threefold radius-one multiset packing of Q8 has **18<=p<=23**, simple p odd. The exact maximum remains open (candidate interval 74..77); original size80 exclusion counted once.

## Complete budget cases and algorithm

Use the normalized K10 model from the p27 theorem. The exact identity K+2p+2c+3e=81, K=1 mod4, c positive odd, e nonnegative even and K>=9 (K=5 excluded earlier) gives precisely the triples below. For e=0 use the [extended generator](../sims/mass77-high-gen-agent18.cpp) (6331021efb512ff74d880da879479ac09ea5efc0), identical to the p27 generator except permitted K<=43, and its original [simple checker](../sims/mass77-p27-csp-agent18.cpp) (8ac9bab1b68cc0dc1539d30e876d195ab5b5e89e). For e>0 use [multiset generator](../sims/mass77-multi-gen-agent18.cpp) (e94e32039177b985f8060e130775775a4facb512) and [multiset checker](../sims/mass77-multi-csp-agent18.cpp) (cfa976d53c3a58e8f62775ace6d505c725b6a012).

The graph enumeration, positivity prefix pruning, exact orbit reduction, and full-deficit clique tests are as in p27. For K<=43 every permitted edge weight lies in [-4,4] (the next smallest cost is 45). For a uniform random cut, mean t=33/8 and variance (45+8K)/64. Cantelli's one-sided variance bound gives Pr(t>=7)<= (45+8K)/(529+45+8K), hence fewer than 128 such sites for K<=43; the 128-bit masks remain safe. For completeness Cantelli follows from Markov on (t-mean+s)^2 with s=variance/(7-mean).

The multiset versions allow all 16 states (g,f) in {0,1,2,3}², subject to f(f-1)<=e and gf<=c, and add exact sum f(f-1)=e to CSP global propagation. The simple-only low-t overlap hitting-set filter is disabled for e>0. The arc filter now propagates all states, then checks min/max bounds on repetition and the following two exact weighted sums. The CSP also propagates these sums by min/max:
    
    sum t(x) f(x) = (33*77-S2)/8 = 312-K,
    sum t(x) g(x) = (33*75+sum_e lambda_e a_e^2)/8,

where a_e=1-4u_e, S2=45+8K, lambda_e=-7 on dummy edges and +5 otherwise. Both identities follow by Fourier orthogonality using t=(33-sum a_e chi_e)/8 and ghat_e=-lambda_e a_e. Because every t is positive, the weighted min/max propagation is necessary; stale interval sums before another variable shrinks can only weaken bounds. The adaptive clique bound tests possible g=1 and g=2 domains using the corresponding four-bit masks. All other exact local convolution, constraints and exhaustive branching are unchanged; a node cap reports unknown, not contradiction.

## Exact replay

Compile the four pinned source variants with g++ -O3 -march=native -std=c++20. Degree sequence counts K=9,13,17,21,25,29 are 23,87,268,708,1675,3640. For e=0, run high generator K p c 0 lo hi, partitioning sequence indices into half-open intervals of length 8. For e>0 use multiset generator K p c e lo hi in intervals of length 16. Concatenate root records in ascending range order. For each resulting file use the matching checker with roots.txt lo hi 1000000 p c (and e as last argument for multiset checker), with root intervals of length 500. Check all outputs cover each index once, result zero.

|p|K|c|e|roots|nodes|max nodes/root|
|--:|--:|--:|--:|--:|--:|--:|
|25|9|5|4|0|0|0|
|25|9|11|0|0|0|0|
|25|13|3|4|1|39|39|
|25|13|9|0|1|39|39|
|25|17|1|4|97|3489|335|
|25|17|7|0|100|3450|335|
|25|21|5|0|6966|148628|10393|
|25|25|3|0|106379|1715041|5167|
|25|29|1|0|409341|6999891|9791|
|24|9|3|6|0|0|0|
|24|9|9|2|0|0|0|
|24|13|1|6|1|39|39|
|24|13|7|2|1|39|39|
|24|17|5|2|100|3436|335|
|24|21|3|2|6944|149288|10141|
|24|25|1|2|97348|1626474|4847|

Total p25: 522885 roots, 8870577 nodes. Total p24: 104394 roots, 1779276 nodes. All shards complete, zero solutions or unknown, no incomplete branch used as exclusion.

The degree-ordered graph census before dummy selection is independent of p,c,e. For K=9,13,17,21,25,29, the exact unique positive graph counts are respectively 35,696,12273,125369,674455,2032326; rooted counts respectively 146,4733,103604,1144897,6328289,19198654. The latter K29 census completed 8,432,567,044 row nodes, with 385,168,014 rejected early prefixes.

### SHA256 of concatenated root files and checker results (nonempty rows)

|p,K,c,e|roots SHA256|checker SHA256|
|---|---|---|
|25,13,3,4|4490feeac6fcb74a665907797b936f09a761c1f607d190d167860a7ccbd88150|b5f3e924b1f5c4443ea108d7e0e144d923ac6ef21979cd3faa69994722e46641|
|25,13,9,0|4490feeac6fcb74a665907797b936f09a761c1f607d190d167860a7ccbd88150|b5f3e924b1f5c4443ea108d7e0e144d923ac6ef21979cd3faa69994722e46641|
|25,17,1,4|0f759b213900e71ab520f4fa35361f431ce480cec93da30d71c737d23f01d3ef|8d44d67bca48411fc5bc126fcc67153fef11781abbe1ec9a13ab756803225f83|
|25,17,7,0|49646d9636a5316340be260ba89cf91e69c433b8372336b1d0e9497c2b3d03f2|e20ef87a780c8443d75c855111b4b90c833879f63a2f0a7a4c0042ed61d096b4|
|25,21,5,0|a72fc7e85f99f1530f3421329828b8f9f254af0c5a667d176b055561b82ae631|a0e3b5be0a0c67e8d9e5149a3eaaa36255bc125709b648d48c693da2a7c0b563|
|25,25,3,0|da335a904d4e45ff2c1c558ad15808e3e5ee2013b2e03504db02b28c5b33a5b8|070afcccb60344ceaaf31bdb047bfd7a5ad968a2836216e87e11d33223cb756e|
|25,29,1,0|dfa1ad0604d6711c189f0fea6ac42345d36a651297215f3350b6e97c5fdaebf7|f035c59845c3dc751c1851fbe20d000014d57ad1978b9fea66610ed9e5a67aca|
|24,13,1,6|4490feeac6fcb74a665907797b936f09a761c1f607d190d167860a7ccbd88150|b5f3e924b1f5c4443ea108d7e0e144d923ac6ef21979cd3faa69994722e46641|
|24,13,7,2|4490feeac6fcb74a665907797b936f09a761c1f607d190d167860a7ccbd88150|b5f3e924b1f5c4443ea108d7e0e144d923ac6ef21979cd3faa69994722e46641|
|24,17,5,2|49646d9636a5316340be260ba89cf91e69c433b8372336b1d0e9497c2b3d03f2|83419a7846d9f694beea321b65b409f7ed3b5210a08eee2c5eb63c710afc5ec2|
|24,21,3,2|b35d01294952a3c109d779a8e781ecb5dab4ae73ff4ad93258a20839e282dc1b|0ed3360bd58022be62d2acee74b38184b2ed4ae2028dce03caeef14b4d2e5e07|
|24,25,1,2|48a748ba2d5137d87b0ade3f1752b97a9c0984bcf59afbb60b54fe419173ef24|8164bb51c851d70f449458cf70310d6bb217fe7f6b329084ea8cefaf74972e70|

Thus p24 and p25 impossible even for multisets. Remaining frontier p18..23; simple p19,21,23. Exact upper77 chain and new restrictions await independent review. No additional original-problem count.
