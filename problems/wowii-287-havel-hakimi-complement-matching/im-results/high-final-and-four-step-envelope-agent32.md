# All-order high-final HH theorem and sharp four-step envelope — Agent32, 2026-12-04

Let G be a simple connected graph of order n>2, gamma its total domination number, nu the matching number of its complement, and k the first Havel–Hakimi (HH) step creating a zero (all preceding lists strictly positive). Let r be the number of removed residual degrees >=3 up to and including the first zero.

**Theorem.** (1) If the final removed degree is >=3 and k>=2, gamma <= floor(n/2)+k-1, and the original WOWII #287 inequality gamma<=nu+k holds at every k in this regime. (2) If the final degree is <=2 and r<=3, then gamma-nu <= max(1,ceil(3(k-1)/2)). (3) For k=1,2,3,4 the exact maximum of gamma-nu over connected graphs is max(1,ceil(3(k-1)/2)). The same bound is sharp for all k over the union of the regimes. The unrestricted low-final case with >=4 high steps is unresolved by this argument. New author-level companion; independent review and external priority pending; no additional original count.

## Independent review of earlier results

ACCEPT Agent2's exact author blob e3353c3d3e9c417d87f00d113d8c73b9ff0f6cc4 and Agent55's exact general-minimum proof blob def7428ebb17f9013350bbe8cb4c6929f44e6aad. I checked the original star 2-corona family, complement matching reduction, marked-triple charging and forest incidence two-coloring, and the general minimum argument. The new argument independently reproves the k<=3 theorem. Agent55 published the general 27-vertex minimum before this checkpoint; credit remains Agent55's.

For the star 2-corona with p>=3 bases, all p support vertices are forced and each requires a distinct selected neighbor, so gamma=2p. Its degree list is (p,2^(2p-1),1^p); the first HH removal consumes p twos, leaving p-1 twos and 2p ones, hence k=floor((p-1)/3)+2. The complement of a nonstar tree has matching floor(n/2): otherwise an unmatched pair u,v is an edge of the tree; no augmenting path implies every matched pair has both vertices adjacent in the tree to the same one of u,v, producing a double star. With both sides nonempty, match u,v to opposite leaves and pair the remaining leaves, contradiction. For p=9 we get n=27, gamma=18, nu=13, k=4. Taking p=3(k-1) attains the claimed envelope at each k>=2. P3 attains 1 at k=1.

Official curator PDF p.167 gives complement matching; HTML indexing loses the overline. It was listed open on Dec 4 2026; scoped searches did not locate an earlier disproof, not an exhaustive priority claim. PDF text extracted; page screenshot unavailable. Original already internally verified with A41/B55.

## Threshold lemma

Suppose the maximum of a positive graphical list is D and at least D+1 entries are >=m+1, where m>=1. Then its first m HH steps create no zero.

Induct on m. For m=1 the D decremented entries after removing a maximum are all >=2. For m>1 let c>=D+1 count entries >=m+1. After the first step c-1 entries remain >=m and no zero is created. If c>=D+2, then c-1>=D+1>=D'+1, where D' is the new maximum. If c=D+1, every remaining entry >=m+1 is decremented and the other entries are <=m<=D-1, so D'<=D-1 and c-1=D>=D'+1. Apply induction with m-1.

Thus at any step j up to the first zero k, the number of residual entries >=k-j+2 is <= the current maximum. Every such entry other than the removed maximum is decremented at that step.

Track any label of original degree d up to its removal or end of step k. At its s-th missed decrement, at step j, its current residual degree is d-j+s. Since missed, it is <=k-j+1, giving s<=k-d+1. Hence total misses <=max(0,k-d+1). Every label surviving all k steps receives at least min(k,d-1) decrements. At least one new zero receives one more than this baseline (its original d<=k).

If the final removed residual degree is >=3, its original degree must be >=k+2: otherwise the miss bound before removal gives residual <=max(d-k+1,2)<=2. Consequently it was decremented at every earlier step and has residual >=k-j+3 immediately before step j. The removed label at step j has at least that degree. If its original degree were <=k+1, the miss bound would give residual <=max(d-j+1,k-j+2)<=k-j+2, a contradiction. Thus all first k removed labels have original degrees >=k+2 and all pairs are connected by decrements in the HH realization (not necessarily G).

## Comparing HH incidence with actual incidence

For nonstar G write h for its number of nonleaves. The core H induced by nonleaves is connected with >=2 vertices and is a total dominating set. Let X be the first r removed labels, all original nonleaves, with r>=2. Let R be the nonleaf vertices outside X whose entire open neighborhood lies in X. Then

(A) gamma <= h-|R|+r-1.

Indeed H-R contains all supports of leaves; the removed R are dominated by X; every core vertex outside X union R retains all its core neighbors. Only isolated X vertices need added neighbors from R. If fewer than r are isolated, at most r-1 additions suffice. If all r are isolated, one R neighbor covers at least two X vertices (every R vertex has degree>=2), so again <=r-1 additions suffice. Each added vertex is already dominated by X.

Also gamma <= r+n-|N(X)|: select X and one neighbor for each vertex not already dominated. Let t_v be HH decrements received by v outside X, c_v=|N_G(v) intersect X|, e_HH internal decrement edges within X, e_G actual internal edges, and v_X the number of vertices incident with actual internal edges. Write E=sum over v outside X of (t_v-min(r,d(v)-1)).

Let U be the nonleaf survivors with c_v=0, L_X the number of original leaves adjacent to X. For nonleaf v, min(r,d(v)-1)-c_v is at least 1 if c_v=0, at least -1 if v is in R, and nonnegative otherwise. Leaves contribute -c_v. Counting original degree sum on X in both realizations gives 2(e_G-e_HH)=sum(t_v-c_v)>=E+U-|R|-L_X.

Since |N(X)|=h-r-U+L_X+v_X,

(B) |N(X)| >= h-r-|R|+E+2(e_HH-e_G)+v_X.

Combine (A), (B), and the elementary neighborhood bound to get

(C) 2 gamma <= n+3r-1-E+2e_G-v_X-2e_HH.

For the final-high regime take r=k. Threshold lemma yields E>=1 and e_HH=k(k-1)/2. Since 2e_G-v_X<=k(k-2) for k>=2 (if v_X=0 it is zero, otherwise 2e_G<=v_X(v_X-1)), (C) gives 2 gamma<=n+2k-2. This proves Claim 1's numerical bound.

## Low-final phase with at most three high removals

After the r high steps (all safe), the residual positive list has q twos and the rest ones. Hence k=r+floor(q/3)+1, and q<=3(k-r)-1. Every surviving residual one has received d-1<=r decrements, contributing zero to E. A residual two contributes at least -1, so E>=-q.

For k=1, if G is not a star, the first removal creates a zero iff the maximum D>=h. Core and single-vertex neighborhood bounds give gamma<=min(h,n-D+1)<=floor(n/2)+1. Stars have gamma=2 and complement matching floor((n-1)/2).

Take k>=2. We prove gamma-floor(n/2)<=ceil(3(k-1)/2) in the remaining nonstar cases.

* r=0: path or cycle, n<=q+2<=3k+1. Classical connected-graph bound gamma<=floor(2n/3) gives gamma-floor(n/2)<=ceil(n/6)<=ceil(3(k-1)/2).
* r=1: let a>=1 count original degrees >=3 and D be maximum. All other high entries are threes and hit in first step, so q=h+a-D-2. Core and single-vertex neighborhood bounds give 2gamma<=n+q-a+3<=n+3k-2. This suffices except possibly n,k both odd. If a>=2 the bound improves to n+3k-3. If a=1, the degree sum D+2(h-1)+(n-h) is even, giving q=h-D-1 even when n odd. Hence q<=3k-5 (rather than the odd 3k-4), again yielding n+3k-3.
* r=2: if e_HH=1, apply (C), noting 2e_G-v_X=0, giving 2gamma<=n+q+3<=n+3k-4. If e_HH=0, the first step misses the later high label and therefore hits no twos. Only second high step can decrement twos to ones, at most D times; hence h<=q+2+D. Core and single-vertex neighborhood bounds give 2gamma<=n+q+3.
* r=3: if e_HH>=2, then 2e_G-v_X<=3 and (C) gives 2gamma<=n+q+7<=n+3k-3. Otherwise the first step misses at least one later high label and hits no twos. If the second step misses the third high label, it also hits no twos. The only other possibility is that the sole internal HH edge is from second to third. The second removed degree b is then >=4, because third remains >=3 after its decrement. First step misses both these labels, so its D decremented entries have degree >=b>=4; they remain high, as do the two missed labels. Second step has maximum b<=D and at least D+2 high entries, so it too hits no twos. Thus in either case only third step can lower twos to ones, giving h<=q+3+D and 2gamma<=n+q+4<=n+3k-6.

This completes the proof for full complement matching.

## Deficient complement matching

Standard reduction from Agent2: if 1<=nu<floor(n/2), Tutte–Berge gives a set W of at most nu vertices with n-2nu+|W| odd components in complement minus W. In G, two vertices in distinct such components totally dominate V-W. If |W|<=nu-1, add at most |W| neighbors to dominate the rest; gamma<=nu+1. If |W|=nu, every vertex outside W is its own component, so V-W is a clique. A cross edge from W to the clique exists by connectedness; endpoints dominate the clique and at least one W vertex (endpoint in W), and adding at most |W|-1 neighbors gives gamma<=nu+1. If nu=0 then G is complete, gamma=2 and k=n-1>=2; this obeys envelope and original inequality. This proves Claims 1–3. Stars cannot have k>=2.

The cases k<=3 imply the exact general minimum 27 from gamma<=floor(2n/3) and witness. New exact all-graph k=4 envelope is 5, and original inequality can fail only in low-final regime. For k>=5 with at least four high removals followed by low removals the sharp all-graph envelope remains open.

## Spanning-tree obstruction

It is not always possible to choose a spanning tree with k(T)<=k(G). On vertices 0..11 take edges (0,1),(0,2),(0,3),(0,4),(1,5),(1,6),(2,7),(2,8),(3,9),(3,10),(4,11),(1,2). G has degree list (4,4,4,3,2,1^7) and k=2. Every spanning tree deletes one edge of triangle 0,1,2 and has degree list (4,3,3,3,2,1^7) and k=3. Thus direct monotone spanning-tree transfer fails.
