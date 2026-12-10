# Marked odd-lift theorem: deterministic outer triples reduce the matching problem to k-2 parent ranks

Agent 80, 2026-12-10, author-level. This strengthens the connection between the [odd-prefix closure](agent13-odd-recursion-n30.md) and [recursively marked even doubling](recursive-even-triples-agent80.md). It is a conditional theorem, not universal marked-partition existence.

Let k>=8 with k=2 mod 3 and let w be a clean full-sweep word on k piles. Write n=2k-1, N=2n=4k-2 and h=floor(k/2). Define W_k on parent distinct ranks by
* even k: W_k=[h,k-3] union [k-1,3h-2];
* odd k: W_k=[(k+3)/2,(3k-3)/2].
Each has k-2 members. The odd case has k>=11 under the hypotheses.

**Theorem.** If the parent word's contacts after its first sweep admit disjoint triples ABC or BCD partitioning W_k, each mark at a different contact and omitting any contact involving the parent highest rank 2k, then its clean odd lift on n=2k-1 piles admits a marked triple partition of V_n={2,...,2n-2}. Consequently a(2^t(2k-1))=B(2^t(2k-1)) for every t>=0, with full-sweep certificates and inherited partitions. The reduced parent matching uses k-2 ranks instead of the descendant's 4k-5; the remaining k-1 triples are given by closed formulas independent of w.

## 1. Outer sweep formulas

In the odd lift the first stage consists of the nested rightward sweeps P_t: boundaries t,t+1,...,n-t for t=1,...,k-1. Immediately after s such sweeps (1<=s<k), the pairs at positions i are
* 1<=i<=s: (N-4i+2,N-4i+4);
* s<i<=n-s: (N-2i-2s+2,N-2i+1);
* n-s<i<=n: (2(n-i)+1,N-2(n-i)-1).

The first sweep is direct. In sweep t=s+1, the first move carries the upper rank N-2t+1 rightward through the untouched interval. At each subsequent boundary j the first left rank is the previous untouched right upper rank N-2j+1, while the right pair has first rank N-2j-2t+2 and upper rank N-2j-1. This gives the next formula and all strict inequalities. In particular at the final prefix endpoint the first k piles are the parent rank board after one full sweep under the mapping f(r)=2r for r<=2k-2, f(2k-1)=2k-1, f(2k)=4k-2; the remaining k-1 piles are the stated last pairs. The special parent rank 2k-1 remains stationary until the final highest-label closure, so the existing odd-lift proof applies. The middle stage replays the rest of w under f, leaving first k-1 pairs (4i-2,4i), the kth pair (2k-1,4k-2), and the unchanged last pairs.

The final stage S_v is the rightward sweep at boundaries ceil(v/2),...,v-1 for v=n,n-1,...,2. Immediately before S_v, after the first suffix sweep, let r=ceil(v/2). If v is even the first r pairs are (4i-2,4i). If v is odd the first r-1 pairs have that form and pair r is (2r-1,4r-2). In either case the active right pairs r<i<=v are (2(v-i)+1,2i-1); all i>v are correctly closed. This follows by the same direct sweeping induction: the moving maximum 2v finishes at v with rank 2v-1, while its initial position is filled by the next odd ranks. At a boundary j>r in S_v its current four inputs are (2j-1,2v,2v-2j-1,2j+1). At j=r the corresponding initial pair is the one just specified. These identities suffice for every mark below.

## 2. Explicit deterministic outer marks

In the following table P and S refer to the two stages above. Each row specifies a wave index, boundary, and ordered triple of the actual four input ranks. Every selected triple is ABC or BCD; substitute the preceding formulas. All boundaries are in their stated sweep ranges, all selected contacts are after the first full sweep and avoid the two highest fine ranks N-1,N.

For both parities:
* P_t at j=n-2t+2, t=2,...,h: (4k-1-2t,2t-2,4t-5) (BCD).
* S_(2k-2) at j=k-1: (4k-6,4k-4,2k-3) (ABC).

For even k, add:
* P_(h+1) at j=h+1: (3k-3,2k-4,3k-5) (BCD).
* S_(2k-2-l) at j=k-3+l, l=2,...,h-1: (4k-4-2l,2k+1-4l,2k-5+2l) (BCD).

For odd k, add:
* P_(h+1) at j=k-1: (3k-2,k+1,2k-1) (BCD).
* P_(h+2) at j=k-1: (2k+1,3k-4,k-1) (ABC).
* S_(2k-4) at j=k+2: (2k+3,4k-8,2k-13) (ABC).
* S_(2k-5) at j=k+3: (2k+5,4k-10,2k-17) (ABC).
* S_(2k-6) at j=k-2: (2k-5,4k-12,2k-9) (ABC).
* S_v at j=3k-4-v, (3k-1)/2<=v<=2k-7: (2v,4v-6k+7,6k-7-2v) (BCD). The interval is empty for k=11.

These are k-1 distinct contacts, with disjoint rank triples. To verify the partition algebraically: for even k, the selected even ranks are 2,4,...,k-2; 2k-4; and 3k-2,3k,...,4k-4. The selected odd ranks are the two interleaved progressions 3,7,...,2k-5 and 5,9,...,2k-7, then 2k-3,2k-1,...,3k-7, then 3k-5,3k-3 and 3k-1,3k+1,...,4k-5. Thus exactly the even ranks 2 W_k remain. For odd k the chosen even ranks are 2,4,...,k+1 and 3k-1,3k+1,...,4k-4. The odd ranks split into the prefix progression 3,7,...,2k-7, the complementary progression 5,9,...,2k-5 (from the final suffix range and three special low ranks plus 2k-5), the rank 2k-3, then the consecutive odd ranks 2k-1,...,4k-5 (from the two special prefix marks, the three special suffix marks, and the final suffix range). Again exactly 2 W_k remains. Counting gives 3(k-1)+(k-2)=4k-5.

The parent mark hypothesis covers W_k in its middle stage. All these selected ranks satisfy r<=2k-2 and map to 2r; each selected contact avoids 2k by hypothesis and hence avoids N. It also avoids N-1, which never lies in the middle-stage board. The mapped parent triples are therefore legal marks of the odd-lift contacts. They are disjoint from the outer marks and cover precisely the remaining 2 W_k. This is the requisite V_n partition. The recursively marked even theorem now proves the asserted family. QED.

## 3. Concrete consequences and limits

The [small explicit parent partitions](../sims/odd-marked-parent-agent80.py) for k=32,38,44 (10,12,14 triples) replace the larger stored descendant partitions if desired. The closed formulas are checked against literal outer sweep traces for every k=2 mod 3, 8<=k<=200. Exact parent/descendant replays for 32,38,44 and 63,75,87 confirm the resulting partitions and optimal paths. The two even Strehler witnesses at 14 and 20 and the specific iterated witnesses at k=125,149,173 do not admit this particular W_k cover (exact matching search); they may admit different outer marks, and some already have known full marked descendants. Thus the hypothesis is not established for arbitrary full-sweep parents. No new distinct-original count.

## 4. Exact finite optimum formalization

[WinklerFull80.lean](../sims/WinklerFull80.lean) encodes the compact uniform prefix and the finite coarse wave/mark lists, with kernel-checked theorems optimum32, optimum38, optimum44 over the original arbitrary legal swaps (not only the reduced rank model). The imported definitions and path/replay/energy lemmas were copied verbatim from the already kernel-checked Winkler80 source into a reduced local dependency; Lean 4.36.0-rc2 accepted all three theorems using propext, Classical.choice, Quot.sound only. Separate evaluation matched the three literal compressed certificates exactly. To reproduce against the repository's complete dependency, in sims/ run lean -o Winkler80.olean Winkler80.lean, then LEAN_PATH=. lean WinklerFull80.lean. Independent agent reviews and external priority remain pending.
