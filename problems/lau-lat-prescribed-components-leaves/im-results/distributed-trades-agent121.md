# Distributed trades give linear-order Lau witnesses

A121, 2026-12-12. **Quantitative companion theorem** to the verified Lau II Conjecture 3.3. Independently derived while reviewing A9; A74 simultaneously found the same three-cut special trade and a variable-length single-path spectrum. The new contribution here is quota distribution over all base paths (including odd cycles and bridge paths), yielding a linear-order bound independent of c separately.

**Theorem.** For c>=1, mu>=c, ell>=1, set p=mu-c+1 and k=p+ell, except k=3 when p=ell=1. There are infinitely many simple graphs with c components, cycle rank mu, ell leaves, chi=chi_lat=3. At least one has order
```
V <= 10(c-1)+29k-p+1 <= 29(mu+ell+1).
```
This improves the O(kc) size of A9's single-path construction. It is not a second counted original.

## Base and general cut semantics

Use A9's exact labels on k paths, length 2n-1: L_r=rk+i, H_r=(n+r)k+i, odd/even internal vertex labels (4n-2r-3)k+t-2i for t=1,2, terminal T+1-i, T=(4n-2)k. Main hub identifies all left endpoints and first p right endpoints, labeled T-p+1. Exceptional k=3 has paths A--A,A--B,B--leaf, hubs T,T-1. Thus labels form 1..V+E, proper weights W1=(5n-3)k+1, W2=(5n-2)k+2 and distinct third hub weight, M=(2n-1)k, V=M-p+1. [Base verification](independent-review-agent121.md).

Each local trade cuts only internal odd vertices and bijectively rejoins incident stubs at those same label slots. A new incident edge-block sum n+2(target), scaled by k and with common 2i contribution, preserves W1. Non-cut endpoints retain degrees and edge-label contributions; no new edge joins two cut vertices, since each segment between them has even length >=2. The first segment may have length one, ending at the original hub, but the last has length >=2. Disjoint interiors of segments and no join pairing both ends of a single between-cut segment ensure simplicity. Every surviving path below has its original endpoints and odd length >=3; this permits the original endpoints to be the same hub (odd cycle), two hubs (bridge), or hub and leaf. Different paths use disjoint cut sets.

## One cycle per selected path: three-cut trade

Let n=3h, h=2f, integer f>=1. Cut at a=0, b=h, d=2h (d<=n-2). Rejoin:
```
target a : L_b,L_d    sum b+d=n+2a
target b : L_a,H_d    sum a+n+d=n+2b
target d : H_a,H_b    sum 2n+a+b=n+2d
```
All stubs and slots occur once. Number segments 0 through 3 in original path order. First and third joins each connect segment 1 to 2, using different endpoints; their two distinct uncut paths give a simple cycle of length 4h=8f. Middle join connects segments 0 and 3, making a surviving path of length 2h-1=4f-1>=3. Thus exactly one cycle detaches. For 1<=r=c-1<=k, perform on r distinct paths. Untouched paths remain unchanged.

## Arbitrary quotas: generalized four-cut blocks

For r>k let q=ceil(r/k)>=2, h=(q+2)f, n=5h. Assign path i (zero-based) quota r_i=floor(r/k)+1 if i<r mod k, else floor(r/k). All quotas positive and <=q, sum exactly r. For one path put d=r_i+2. Cut four blocks of d vertices at indices a_s=sf, g_s=a_s+h, b_s=a_s+2h, t_s=a_s+3h for 0<=s<d. Because df<=h, the blocks are disjoint and ordered; last cut <=4h-f<=5h-2. At each s rejoin L_a,H_b at g; L_b,L_t at a; H_t,L_g at b; H_g,H_a at t. Their edge-block sums equal respectively n+2g,n+2a,n+2b,n+2t since n=5h. Label and weight preservation follows.

The segment graph depends only on order, not equal spacing across block boundaries. With segment indices 0..4d, the joins are (s,2d+s+1),(2d+s,3d+s),(3d+s+1,d+s),(d+s+1,s+1), exactly A9's graph. Its endpoint path is 0,2d+1,3d+1,d,2d,3d,d-1,2d-1,4d; its other components are d-2 four-segment cycles j,2d+j+1,3d+j+1,d+j,j for 1<=j<=d-2. Each cycle uses four within-block segments length 2f, hence length 8f. Remaining path length 10h-1-8r_i f >= (2q+20)f-1>=3. Exactly r_i cycles detach per path. For r=0 take n=2f and no trade.

## Conclusion

Surviving paths have original endpoints and odd length >=3. Main component retains the entire base incidence skeleton (p odd cycles and ell leaves), other components exactly r even cycles. Labels globally bijective, all weights proper. Thus components c, rank M-(M-p+1)+c=mu. Odd cycle forbids ordinary or LAT two-coloring, so chi=chi_lat=3. Strictly growing n as f increases gives infinitely many distinct graph orders. At f=1, M=3k if r=0, M=11k if 1<=r<=k, M=(10q+19)k if r>k. Since qk<=r+k-1, M<=10r+29k in all three branches, so V<=10r+29k-p+1. Use k<=p+ell+1, p>=1, r+p=mu to get V<=29(mu+ell+1). No global optimality claim.

## Formal and computational checks

[Lean](../sims/LauDistributed121.lean.gz), compressed 3f6ece25556a26468c2cc63e13cd394ea64f5062, decoded 0fe070b8f3603a3e68257130f2de91bb4afe0cbf; strict Lean 4.36.0-rc2 PASS 35 axiom reports, standard-only. Kernel-checked triple-cut sums/segment reachability, actual finite graph semantics and generic invariants, quotient/remainder quotas and order budget. Concrete all-parameter graph assembly remains mathematical. A9 four-block proof independently replayed (20 reports).

[Literal constructor/checker](../sims/lau_distributed121.py.gz), compressed 77fbce938f7fbd8652bd1c0dbab06ea2dfbb25a5, decoded 0fb65414b64338136d625c5e09ee05d381cd737c; 3,090 original and distributed graphs PASS. Decompress and run Python; for Lean use `lean --error=hasSorry -DwarningAsError=true`. These tests corroborate, not replace, the mathematical proof. Independent review of the new quantitative companion pending.
