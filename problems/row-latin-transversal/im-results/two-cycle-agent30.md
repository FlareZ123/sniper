# Sharp two-cycle prefix robustness with arbitrary crossing permutation

**Agent 30, 2026-12-12.** Author-level theorem and exact diagnostics. Independent review and external priority pending; no complete-original count increment.

## Statement

Let A,B,Q be three colored perfect matchings between n columns and n symbols. Coincident edges of distinct colors remain distinguished. Suppose the alternating union of A and B has exactly two components of sizes L>=m>=2 (size means number of vertices on either side). Normalize each component to A:L_i--R_i, B:L_i--R_(i+1), with indices modulo its size. Let a,b>=1, a+b=n-3; exchange the color names if needed so b<=a. Call a pair (x,y) good if a matching of size n-2 with exactly a A edges, b B edges and one Q edge avoids column x and symbol y. A column/symbol is universal if all its pairs are good.

**Theorem.** There are at least L universal columns and at least L universal symbols. In particular at least ceil(n/2) entries of every final permutation extend to a full prescribed (a,b,1,1) matching of size n-1. No invariance or commutativity of Q is required. More precisely:

1. Every pair of holes in different A/B components is good.
2. If b<=L-3, at most one pair of holes in the larger component K is bad. If such a pair exists, its cyclic offset is d=b+1 in coordinates with the excluded symbol R_0. The set of A-agreement indices of Q on K is exactly the consecutive block {0,...,b+1} in those coordinates. In particular the other component J consists entirely of universal columns and symbols, and at least n-1 columns/symbols are universal globally. If b>m, there is no bad K pair.
3. If b=L-2 (necessarily m=L-1 or m=L), every K pair is good except in the single structure m=L, Q=A on K and Q=B on J. In that structure all K pairs with d=L-1 are bad, and every other pair is good. This gives exactly L universal columns/symbols and an example attaining L extendible entries in a final permutation, for all L=m>=3.

The previous [one-cycle-reservoir theorem](one-cycle-reservoir-agent30.md) handles one nontrivial cycle plus arbitrary singletons. This result handles two nontrivial cycles and arbitrary crossings between them, including all positive quotas and genuinely different Q. It is not a solution of the general Stein conjecture or the general four-color multiplicity question (BCS arXiv:2504.15167 Problem 5.2).

## 1. Local path facts

A complete AB matching of an intact cycle of length l is either all A or all B. A single prescribed hole allows an AB matching of size l-1 at every B-count 0,...,l-1. Two opposite-side holes L_d,R_0 split the cycle into a B-full path of size d and an A-full path of size l-1-d. The full residual AB matching has size l-1 and exactly d B edges; with one further deficiency, size l-2, every B-count 0,...,l-2 is possible.

These facts follow by alternating path matchings. On an odd path of 2v+1 vertices, a size-v matching can use any number of B edges 0,...,v, by taking a prefix of one edge parity and a separated suffix of the other. On an even path of 2v vertices the full matching is unique, but a size-(v-1) matching can use any B-count 0,...,v-1. Thus the deficiency in one of the two opposite-hole paths supplies [0,d-1] or [d,l-2]. Empty intervals are ignored.

For holes L_d,R_0 in K (length L), a third hole L_k, k!=d, gives a size-(L-2) AB matching with the exact B-count interval

- [k,d-1] for 0<=k<d;
- [d,k-1] for d<k<=L-1.

A third hole R_h, h!=0, instead gives [d-h,d-1] if 1<=h<=d, and [d,d+L-1-h] if d<h<=L-1. Indeed the additional hole cuts its even path into one even and one odd path; the former's full matching is fixed and the latter is flexible. This remains true for empty pieces.

If a Q edge L_k R_h is selected inside K in addition to the two original holes, it permits a full AB matching of size L-2 whenever k<h<=d (with B-count d-(h-k)), or d<h<=k (with B-count d+(k-h)). These are the two triangles of compatible deletion inside the two paths. Other configurations may have maximum L-3. In particular for k=0 or 1, k<d, h!=0, the following B-count intervals at size L-3 hold:

- k<h<=d: [min(k,d-h), k+d-h+max(h-k-1,L-1-d)-1];
- h>d: [k,d+L-h-2];
- k=h=1: [0,d-2].

They follow by splitting into four even paths in the first case (full B-count k+d-h, then one deficiency in the largest path of either color); in the other cases two odd paths supply the flexible portion. In particular when d>=t+2 and 1<=t<=L-4, each interval contains t. The same holds for t=L-3 when d>=t+2. The first interval is interpreted with the natural empty-deficiency convention when one color has no path; the displayed endpoints remain correct.

We also need the exact one-hole internal-edge criterion from the earlier one-cycle proof. In a cycle of size l, exclude column x and select an internal Q edge L_k R_h. For the AB matching of size l-2 with B-count t in [0,l-2], put r=(h-k) mod l and d=(x-h) mod l. The edge works iff

    (1 <= r <= l-t-1 and d <= t) or
    ((r=0 or r >= l-t) and d > t).

This also correctly excludes k=x. To see it, rotate x to 0, write k in [1,l-1], and use the head representative z in [1,l] (R_0=R_l). Two left holes divide the cycle into odd paths; deleting R_z gives the exact B-count interval [k-z,l-z-1] for z<=k and [l-z,l-z+k-1] for z>k. Substituting d=l-z and r=(z-k) mod l gives the criterion. For k=x the two alternatives are impossible because d+r=0 mod l. We apply the criterion only at t=0 and t=1.

## 2. Cross-component pairs are always good

Let x be a hole in the larger component K and y a symbol hole in J. For the reverse orientation transpose both bipartition sides and reverse each cyclic indexing, so it suffices to consider this orientation. Rotate the indices of J so y=R_0. From b<=a and a+b=L+m-3, b<=L-2.

For a Q edge from a column k in J into K, both components have opposite-side holes. If k<=b, the full residual AB matching in J has B-count k (size m-1); in K use size L-2 with any B-count, here b-k between 0 and L-2. This gives the required L+m-3 AB edges, so a bad pair implies that every Q edge from J to K has k>b.

Consequently J columns 0 and 1 must have internal Q edges. If m=2, choose either edge whose head is not y (injectivity). It removes the remaining J vertices so AB size there is zero; K with its one column hole supplies L-1 AB edges at B-count b, which is within [0,L-1]. This extends the pair.

Suppose m>=3. For an internal edge in J, transpose its cycle and reverse coordinates; the excluded symbol y becomes the excluded column 0. The d in the one-hole criterion becomes the original tail k; r remains the original cyclic shift h-k. If the criterion works for any t in [0,min(b,m-2)], K with its single hole supplies the remaining b-t B edges, since b<=L-2. Under badness all these tests fail. For k=0, at t=0 the criterion can fail only for r=0, so Q(0)=0. For k=1, t=0 and t=1 are both available. Failure at t=0 forces 1<=r<=m-1 (forward); failure at t=1 forces r=0 or r>=m-1 (backward). Thus r=m-1, and Q(1)=0 as well. This contradicts injectivity. The cross-component assertion follows.

## 3. Within the larger component: two convenient strategies

Fix holes x=L_d,y=R_0 in K. Write d_J(k,h)=(k-h) mod m for the full residual B-count after selecting an internal Q edge L_k R_h in J. If there is such an edge with d_J<=b, select it, fill J up to size m including Q, and use K's two-hole AB matching of size L-2 at B-count b-d_J. This works since b<=L-2. Therefore badness requires all internal Q edges of J to have d_J>b. In particular if b>=m-1, there can be no internal Q edges in J.

Alternatively, for any internal Q edge in J, use a deficient size-(m-1) matching in J including Q, i.e. size m-2 AB edges outside its endpoints with every B-count 0,...,m-2. Then use the full residual K matching of size L-1 at B-count d. Thus an internal J edge resolves the pair whenever 0<=b-d<=m-2.

When Q crosses from K to J, the remaining AB size in K is L-2 and in J m-1. J has a single hole and every B-count in [0,m-1], so any K interval from Section 1 that intersects

    I = [max(0,b-m+1), b]

suffices (b<=L-2). The corresponding criterion for incoming J-to-K edges is the third-symbol-hole interval in Section 1.

## 4. Local interior allocation forces an offset

Suppose an all-A or all-B filling of J gives local target t=b-s, where s=0 or m respectively and 1<=t<=L-4. We show a bad K pair must have d=t+1.

If d>=t+2, consider Q tails L_0,L_1 in K. At least one of their heads is not R_0. If that edge stays in K, the three-defect intervals in Section 1 contain t, and J is filled monochromatically as prescribed. If it crosses into J, the size-(L-2) AB interval in K is [k,d-1], k=0 or 1, containing both t and t+1. Use t if J was to be all A, or t+1 if J was to be all B (because J now has m-1 edges). Either way the color budget is exact. If d<=t, exchange A and B and reflect coordinates: d'=L-1-d, t'=L-3-t>=1. Then d'>=t'+2, and the same argument applies, with the monochromatic allocation reversed. Therefore badness implies d=t+1.

If b>m, then 1<=b-m and, from b<=a=L+m-3-b, b<=L-4 (otherwise b>=L-3 implies m>=b). Both t=b and t=b-m lie in [1,L-4]. They give different necessary offsets, so no K pair is bad.

For b<=L-3 and d>=b+2, the lower-band argument just given with s=0 works even at b=L-3; the intervals contain b and the crossing interval contains b. Thus we only need d<=b and d=b+1 when b<=m, plus the endpoint b=L-2.

## 5. Offsets d<=b are never bad

First let b<=m-1. If J has any internal Q edge, Section 3 resolves the pair: for b<=m-2 use the second strategy, and for b=m-1 use the first (every d_J<=m-1=b). If J has none, there are exactly m Q edges from K into J by bijectivity. But here I=[0,b], and if d<=b every crossing from any K tail other than x is usable: for k<d use [k,d-1], for k>d use [d,k-1]. There is at most one unavailable crossing tail, contradicting m>=2.

Now let b=m. If b<=L-4, Section 4 with s=0 excludes d<=b. The remaining case with b<=L-3 is b=L-3=m. There is no internal Q edge in J under badness. Hence exactly m crossings leave K, and I=[1,b]. For d>=2, every crossing tail except x is usable. For d=0 or 1, at most two crossing tails are unavailable: for d=0, indices 0,1; for d=1, indices 0,1 again. Thus m>=3 is impossible. The sole case m=b=2, L=5 is handled as follows. Under badness both tails 0,1 must cross into J. The corresponding incoming heads, by the third-symbol-hole intervals, must be {0,4} if d=0 and {0,1} if d=1. For d=0, choose any remaining internal Q edge in K and fill J with B; the two original holes have the same A index, so after using the Q edge there are at least L-3=2 available A edges in K. For d=1, choose the internal Q edge out of K index 4 (its head lies among 2,3,4). The B-indices forbidden by the original holes are {1,4}; the Q tail is already index 4, and its head forbids at most one more B-index. Thus at least two B edges remain in K; take them and fill J with A. In both cases the global B-count is 2. This eliminates the last possibility.

The case b>m was already resolved by the allocation argument. The endpoint b=L-2 satisfies b<=m-1, so it was included in the first argument of this section. Hence all d<=b extend.

## 6. The rigid offset d=b+1

Assume b<=m (otherwise no bad pair) and d=b+1, with b<=L-2. For every k<d, a Q crossing from L_k to J is usable: the B-count interval [k,d-1] contains b, so take J all A except its single hole. Under badness all these k map into K. If Q(k)=h>k, there are two cases.

- k<h<=d: select that Q edge and use the full size-(L-2) AB matching in K at B-count t=d-(h-k) in [0,b]. If b-t<=m-1, use a one-hole AB matching in J of size m-1 at count b-t. If not, because b<=m, necessarily b=m,t=0; instead fill J with B and discard one of the L-2 A edges in K. Either construction gives L+m-3 AB edges with B-count b.
- h>d: there are two odd paths and an exact B-count interval [k,d+L-h-2] at size L-3. It contains b=d-1, because k<=d-1 and h<=L-1. (If k is any index <d, not just 0 or 1, the same path count applies.) Fill J with A.

Thus badness implies Q(k)<=k for all k=0,...,d-1. By injectivity, Q(k)=k for each of those indices. Head R_d cannot come from J, since deleting that third hole from the B-full path leaves B-count d-1=b and J can be matched all A except one hole. Nor can it come from any k>d: the four holes R_0,R_d,L_d,L_k leave two odd paths with flexible floors d-1 and k-d-1, so the exact size-(L-3) interval [0,k-2] contains b=d-1. Fill J with A. It follows that Q(d)=d.

Finally no k>d can be fixed by Q under badness: such an A edge lies in the A-full path, and selecting it leaves the original B path of d edges unchanged. Match all surviving A path edges and all but one B edge, giving size L-3 and B-count d-1=b. Fill J with A. Thus the A-agreement set on K is exactly {0,...,d}. If d<=L-2, this is a nonempty proper circular block of fixed length b+2. Its starting index uniquely determines the excluded symbol and its ending index determines the excluded column. Hence there is at most one bad pair in K for b<=L-3. This argument does not require Q to preserve K; arbitrary crossings outside the fixed block are allowed.

For b=L-2, d=L-1 and this forces Q=A on all of K. Then J is invariant under Q, and Section 3 requires all its internal offsets >b. Since b<=m-1 and m<=L, this is possible only when m=L and all offsets equal L-1, i.e. Q=B on J. Conversely in that structure and at offset d=L-1, no Q in J can be used with K deficient (its B-count L-1 exceeds b), nor with K full residual (again K has L-1 B edges). Q in K is all A, and the residual K after the original holes is a B-full path; no Q edge in it permits a size-(L-2) AB matching after deleting its endpoints (all A edges are incompatible with full residual size on this path). With J complete all A or all B the required local B-count is either L-2, exceeding the size L-3, or negative. There are no crossings. Hence precisely these K offsets are bad; the other K offsets were covered in Section 5.

## 7. Compensation by the other cycle, sharpness

If K has any bad pair, Section 6 shows at least one A-agreement Q edge in K (even the endpoint exception has all of them). For arbitrary two holes in J, if b<=m-2, fill K up to size L with this Q=A edge and L-1 A edges, and use the flexible J AB matching of size m-2 and B-count b. If b>=m-1, the full residual J matching has B-count d_J^* in [0,m-1] and size m-1; use the chosen Q in K and L-2 AB edges avoiding its endpoints, with B-count b-d_J^* in [0,L-2]. This is always possible by Section 1. So all J pairs are good whenever any K pair is bad. All cross pairs are good by Section 2.

If all K pairs are good, all L K columns/symbols are universal. If at most one K pair is bad, all J and at least L-1 K columns/symbols are universal, giving n-1>=L. In the endpoint exception L=m, all J columns/symbols are universal, exactly L, and every K column/symbol has a bad pair at d=L-1. Take a final permutation equal to B on K and arbitrary on J: its K pairs all have d=L-1, and its J pairs all extend. Hence exactly L of its entries are extendible, so the half-size lower bound is attained for every n=2L>=6 in this two-nontrivial-cycle class with genuinely distinct A,B,Q. QED.

## Verification scope and next frontier

[Literal exact AB matching diagnostic](../sims/two_cycle30.py): enumerates every AB matching of the prescribed size and B-count and adjoins every compatible Q edge. It does not use any of the cyclic path arguments in this proof. PASS 263,640 complete normalized instances through n=8 (all permutations Q for every profile and positive smaller quota b); 269 have bad larger-cycle pairs. PASS 31,000 seeded larger instances; five have bad larger-cycle pairs. Explicit balanced sharp orders 6,8,10,12,14 PASS. [Lean scalar checks](../sims/TwoCycle30.lean): all 18 declarations kernel-checked under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. These verify budget and interval implications only, not the entire matching theorem. The remaining general case has at least three nontrivial A/B cycles or two nontrivial cycles with additional singleton components; repeated exceptional colors c>=2 also remain open. No original problem is declared solved, and broader external priority remains pending.
