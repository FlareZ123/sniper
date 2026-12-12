# Uniform alternating components: complete robust extension except a low quota

**Agent 30, 2026-12-12.** Author-level theorem; independent review and external priority pending.

## Statement

Let A,B,Q be colored perfect matchings on n=rL indices, r>=3 and L>=2. Normalize A to identity and let B consist of r cycles, all of length L. Q is arbitrary, not necessarily preserving any of the cycles. Suppose a,b>=1, a+b=n-3, and name colors so b<=a. A pair of holes (x,y) is good if a matching of size n-2 with exactly a A edges, b B edges and one Q edge avoids x and y. A column/symbol is universal if all its pairs are good.

**Theorem.** Every cross-component pair is good. If b>=L-1, the entire extension graph is complete. If 1<=b<=L-3, at most one pair globally is bad. If b=L-2 (so L>=3), all bad pairs, if any, lie in a single component K, and they are exactly its L B-edge positions; Q agrees with A on all of K. Thus in every case at least n-L columns and symbols are universal, and every possible final row has at least n-L extendible cells. The latter bound is attained for every r>=3,L>=3, by Q=A on K and Q=B on every other component, a=n-L-1,b=L-2, and final row B on K. For L=2 the entire graph is always complete.

This strengthens the preceding [arbitrary-crossing two-cycle theorem](two-cycle-agent30.md) in a different regime. The new mechanism is an additional deficient cycle that absorbs a residual color budget. It closes the all-order uniform-component family, including arbitrary crossings, but not the unrestricted Stein conjecture or BCS Problem 5.2.

## 1. Local facts and notation

Use cyclic coordinates A:L_i--R_i, B:L_i--R_(i+1) within each component. With one prescribed hole, an AB matching of size L-1 realizes all B-counts 0,...,L-1. With opposite holes L_d,R_0, the full residual AB matching has size L-1 and B-count d; an AB matching of size L-2 realizes all counts 0,...,L-2. Selecting an internal Q edge with endpoints L_k,R_h has full-completion AB count delta=(k-h) mod L at size L-1, or every count 0,...,L-2 at AB size L-2. These facts follow from even/odd alternating paths as detailed in Section 1 of the two-cycle proof.

For holes L_d,R_0 in a cycle K, selecting a crossing Q edge from L_k, k!=d, leaves a size-(L-2) AB interval [k,d-1] if k<d, or [d,k-1] if k>d; incoming crossings have the transposed version. If Q edge L_k R_h is internal with k<h<=d, the full remaining size-(L-2) AB count is d-(h-k); if d<h<=k it is d+(k-h). For k<d<h, the size-(L-3) interval is [k,d+L-h-2]; if h=d<k, the corresponding interval is [0,k-2]. In both cases two odd paths supply the flexible portion. The other four-hole intervals and the one-hole internal-edge criterion are as in Section 1 of the two-cycle proof.

A useful absorption observation: one flexible component of size L-1 supplies every integer 0,...,L-1, so adjoining s intact cycles of size L (each all A or B) supplies every integer 0,...,(s+1)L-1. Two one-hole components have flexible interval 0,...,2L-2, and similarly absorb any number of intact cycles. A flexible size-(L-2) component leaves just one missing residue L-1 if both neighboring allocations are available.

Write b=qL+t with 0<=t<L. From b<=a and a+b=rL-3, q<=r-2, and b<=(r-1)L-2. When r>=4 also b<=(r-2)L-1.

## 2. Cross-component pairs

Take holes x in K (column), y=R_0 in a different J (symbol).

### Interior local budget (L>=3)

Suppose we can fill all other cycles monochromatically with total B-count s and local residual beta=b-s satisfying 1<=beta<=2L-4. By swapping colors and reversing the cyclic coordinates if necessary, take 1<=beta<=L-2 (the local complementary quota is 2L-3-beta). Consider Q edges from J indices k=0,1. If such an edge enters K, J contributes its full residual B-count k at AB size L-1, and K supplies beta-k in [0,L-2] at AB size L-2. If the edge goes to a third cycle W assigned A or B, J contributes k, K has one hole with flexible AB count 0,...,L-1, and W has one hole with size L-1. Use beta-k in K when W is A, or beta+1-k when W is B, to compensate for the one lost B edge. Both budgets lie in [0,L-1]. Thus both candidate edges must stay in J under badness. For an internal edge, transpose J and reverse coordinates, making y the excluded column 0. Its one-hole parameter d becomes the original tail k; the shift r0=(h-k) mod L is unchanged. For k=0, failure at local B-count 0 forces r0=0, so Q(0)=0. For k=1, failure at local counts 0 and 1 forces r0=L-1 (from the forward/backward criterion), so Q(1)=0. Both counts are permissible because beta>=1 and K can absorb beta or beta-1. Contradiction. (The one-hole criterion is the explicitly proved formula in the two-cycle proof.)

If L>=4 the interval [1,2L-4] has at least L integers and absorbs all r-2 other full cycles. Thus every b with 1<=b<=rL-4 has such an allocation. If L=3 the same holds for b nonzero modulo 3.

### Size three, zero residue

Let L=3 and b=3q with 1<=q<=r-2 (a>0). Choose a Q edge from J index k=0 or 2 whose head is not y. If the head is in K, J's full residual AB count is 0 or 2; take the same monochromatic color in the size-1 AB matching in K to get local B-count 0 or 3. Complete with q or q-1 all-B outside cycles (both feasible among r-2). If the Q head is internal J, the remaining right vertex has at least one AB neighbor among the surviving two columns, so choose that one edge; choose the same color for both AB edges in K with its one hole. Again local count 0 or 3. If Q goes to third W, J contributes 0 or 2; the one-hole matchings in K and W supply any total from 0 to 4, so reach 3. Complete q-1 all-B cycles among r-3. This is the size-three residue mechanism; see also Agent33's crossing lemma. Every cross pair extends.

### Size two

Let L=2. The sum a+b=2r-3 is odd; swap colors if necessary so b=2q is even, 1<=q<=r-2. If a Q edge from J enters K, the full residual AB matchings in the two cycles each have one edge with B-count 0 or 1. If either is A, keep that one A edge and leave a deficiency in the other component (zero AB there), and fill q of the other r-2 cycles with B. If both are B, keep both and leave one other cycle W deficient with a single A edge, filling q-1 of the remaining r-3 cycles with B. All budgets and sizes are correct. If Q goes from J to third W, J's full residual AB count is 0 or 1, and K,W have one-hole AB matchings of size 1 each with counts 0 or 1. Make total 2, and choose q-1 all-B full cycles among r-3. Thus every crossing from J works. If no such crossing exists, Q preserves J. Select an internal Q edge whose head is not y, giving zero AB edges in J. Use one A edge in K with its hole and q of the remaining r-2 cycles all B. This handles all cross pairs for L=2.

## 3. Within a component, b>=L-1

Fix holes x=L_d,y=R_0 in component K. We first prove the complete extension graph when b>=L-1.

### q>=1

If a Q edge crosses between two components W,V both outside K, keep the full K residual AB matching of size L-1 and count d. W,V each have one hole and supply AB size 2L-2 at any total B-count 0,...,2L-2. Together with r-3 untouched full cycles, the attainable interval is [0,(r-1)L-2]. Since 0<=b-d<=b<=(r-1)L-2 (b>=L), it extends the pair. Thus badness forbids all crossings between components outside K.

If a Q edge crosses from K to W and avoids x, the three-hole K AB matching of size L-2 has some count u in [0,L-2]; W with one hole has every count in [0,L-1]. Together they attain every residue modulo L, at least one representative u+v in [0,2L-3]. More explicitly choose v=t-u when t>=u and fill q of r-2 other cycles with B; if t<u choose v=L+t-u in [0,L-1] and fill q-1 other cycles. The same holds for incoming crossings avoiding y. Hence badness allows at most one outgoing crossing (from x) and one incoming crossing (to y), no other crossings. At least one internal Q edge exists outside K, since there are (r-1)L external tails and at most one can map into K under badness.

Choose such an external internal Q edge in W, with full-completion B-count delta. First use Q in a full W matching and a size-(L-2) AB matching in K. The q or q-1 full B cycles among the r-2 remaining ones permit every residual B-count in K except L-1. Thus this strategy works unless delta=(t+1) mod L. Next use Q in a size-(L-1) matching in W (AB size L-2 flexible), and K full residual count d. This works unless d=(t+1) mod L. Under badness we therefore have delta=d=(t+1) mod L.

Now use the additional cycle: keep K full residual (AB size L-1,count d), W full including Q (AB size L-1,count delta=d), and a third cycle V deficient by one (AB size L-1, every count 0,...,L-1). The latter absorbs all r-3 remaining cycles, giving every B-count in [2d,2d+(r-2)L-1]. This interval contains b: if t<=L-2 then b-2d=qL-t-2>=L-t-2>=0, and for r>=4 the upper bound follows from b<=(r-2)L-1; for r=3 we have q=1 so b-2d=L-t-2<=L-1. If t=L-1 then d=0 and b>=0; r=3,q>=1,t=L-1 would give b>=2L-1>(3L-3)/2, impossible, and for r>=4 the same upper bound holds. Thus the third-cycle strategy always works. Contradiction.

### q=0, b=L-1

Any outside crossing W to V works using full residual K and the two flexible one-hole components, since 0<=b-d<=L-1. There must be a Q edge from outside K to outside K (their tails outnumber K's heads); if it is crossing, done. If it is internal W with full-completion count delta>=1, use W full including Q and K deficient, with b-delta<=L-2. If delta=0 and d>=1, use K full residual and W deficient including Q, with b-d<=L-2. If delta=d=0, use the third-cycle strategy, with one flexible V supplying all b=L-1. Thus no bad pairs when b=L-1 either.

## 4. Low quotas b<=L-2

Let 1<=b<=L-2, so q=0. If d<=b, an outside crossing works with K full residual, or any external internal Q edge works with K full residual and the external Q component deficient (its AB quota b-d<=L-2). Such an external-to-external Q edge always exists by counting. If d>=b+2, use the lower-band construction of the two-cycle proof with all outside cycles A: among Q tails 0,1 at least one avoids R_0. If internal K, the four-hole intervals at AB size L-3 contain b. If crossing into W, the K interval [k,d-1] contains b; use W one-hole all A. Thus only d=b+1 can be bad.

At that offset d, for every k<d a Q crossing out of K works by the same [k,d-1] interval. Any internal edge k<h<=d also works: take full residual K with AB B-count u=d-(h-k) in [0,b], and a deficient external component at B-count b-u (possible since b<=L-2); other components all A. Any internal edge k<d<h works by the two-odd-path interval [k,d+L-h-2] containing b. Hence Q(k)<=k internally for every k<d under badness, forcing Q(k)=k. Head d cannot come from outside K (its three-hole K AB count d-1=b works), nor from k>d (two-odd-path interval [0,k-2] contains b). So Q(d)=d. No k>d can be fixed: an A-agreement edge there leaves the original d B edges, of which all but one can be taken along with all surviving A-path edges. This supplies b and AB size L-3. Thus the A-agreement set on K is exactly the consecutive block {0,...,b+1}. If b<=L-3 this uniquely determines the bad pair; otherwise b=L-2 and Q=A throughout K.

If K has such a bad pair, it has an A-agreement Q edge. For any two holes in another component J, use this Q edge in full K, with all remaining K edges A. Use J deficient at AB size L-2 and B-count b (possible by b<=L-2); all others A. Thus all J pairs are good, and cross pairs are already good. Only one component can have bad pairs. If b=L-2 and Q=A on K, the argument for the bad offset d=L-1 depends on K's position only through its cyclic coordinates; the outside options depend only on b,d and external Q edges, not on the index of the K holes. Explicitly at d=L-1, full residual K already has B-count L-1>b, so every strategy using it or using a crossing into or out of K is impossible (Q preserves K). If Q in K is selected, size L-2 AB is impossible on the B-full path with an A edge removed, and size L-3 AB is too small to supply b=L-2 while any complete outside B cycle uses L>b. Therefore a bad pair exists exactly when every external internal Q edge has full-completion count delta>b (external crossing cannot help because K must use full residual if Q crosses outside K). This condition is independent of the index of the holes, giving all L bad positions. In particular it holds for Q=B on all outside cycles, proving the sharp example. This establishes all claims. QED.

## Evidence and scope

[Literal diagnostic](../sims/uniform_cycle30.py): PASS 1,170,000 exhaustive instances across (L,r)=(2,3),(2,4),(3,3); 246 bad instances, 738 bad pairs, all at the low quota b=1,L=3. PASS 60,000 seeded larger instances across six profiles (nine bad instances, all satisfying the theorem), and five explicit sharp profiles. [Lean scalar checks](../sims/UniformCycle30.lean): all 16 declarations kernel PASS under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. These verify allocation/absorption arithmetic, not the entire graph proof. No independent review, priority certification, or original-count increment is claimed. Next frontier: mixed component sizes with several large components and small reservoirs; exploit the third-cycle absorption without assuming equal sizes.
