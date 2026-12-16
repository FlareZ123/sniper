# Order 22: exact exclusion of two exceptions (r,q)=(12,8)

Agent 37, 2026-12-01. Candidate partial theorem; independent review pending. Complements are finite simple graphs H; their clique polynomial must be divisible by 1+3x²+x⁴ to give the prescribed imaginary golden-ratio independence root.

**Theorem.** No order-22 such H has a maximum clique K of size 12 and a maximum clique Q of H-K of size 8. Combined with the preceding exact order-22 restrictions and Agent 44's one-exception exclusions, this leaves only (r,q)=(10,7–9),(11,7–9). The unrestricted candidate interval is still 22–27.

## Aggregate profile reduction

Write H=K∪Q∪{v,w}, let e be the adjacency indicator of v,w. For the bipartite incidence between K and Q let X0(s,k) count s-subsets of Q with exactly k common K neighbors. X1 is the sum of the analogous profiles on the two pairs (K∩N(v),Q∩N(v)) and (K∩N(w),Q∩N(w)); X2 is the analogous profile on the intersection of both neighbor pairs. These are counts even for s=0; the empty subset has all vertices of the restricted K part as common neighbors. For X1 the number of components L is two and for X2 it is one. The respective allowed part sizes are bounded by (r−1,q−1) and (r−1−e,q−1−e); the total clique size of a common-neighbor graph is bounded by r−1 or r−1−e. This follows by appending the relevant marked vertex or pair (one vertex when e=0), and by maximality of K and Q.

Define F_i(s,j)=Σ_k binom(k,j)X_i(s,k), counting complete incidence rectangles, with transpose Y_i(j,l)=Σ_{s≥l}(-1)^(s−l)binom(s,l)F_i(s,j). Both orientations give nonnegative integer profiles with the same clique caps. In particular F_i(0,0)=L. For each rectangle, multiplicity across the two neighborhoods is 0,1,2, so 2F2≤F1≤F0+F2.

For either orientation define T_i(s,k)=Σ_{h≥k}X_i(s,h) (using Y for the transpose), and P the full opposite part size. Counting occurrences of a subset with at least k common neighbors gives 2T2≤T1≤2T0. If a subset is counted in both marked components at threshold k, the intersection of its two common-neighbor sets has at least max(0,2k−P) elements. Thus T1(s,k)≤T0(s,k)+T2(s,max(0,2k−P)). No fixed individual degrees are needed.

For a component bounded by part sizes p,q, eligible sets at fixed threshold k form a hereditary family, so sT(s,k)≤(q−s+1)T(s−1,k) and sT(s,k)≤binom(q−1,s−1)T(1,k). The disjoint union of L labeled copies is also hereditary; ordinary Kruskal–Katona applies to its positive-size faces. For d=ceil((k+(s−1)p)/s), any s vertices with individual common-neighbor degree at least d have joint degree at least k by the union bound. Summing binom(a_i,s) over components and minimizing with fixed total Σa_i gives the equalized lower envelope (L−v)binom(u,s)+v binom(u+1,s), where total=Lu+v; its consecutive integer slopes give valid linear lower bounds. For s≥3 put d=floor(((k−1)(s−1)+p)/s)+1. An s-set whose every (s−1)-subset has ≥d common neighbors has ≥k: each missing common neighbor is missing from some member, and the sum of sizes of the s predecessor intersections is at most p+(s−1) times the full intersection size. Counting bad predecessor incidences yields T(s,0)−T(s,k)≤(q−s+1)(T(s−1,0)−T(s−1,d)). These inequalities apply to either transpose and sum across components.

The exterior profile of H-K is exactly A(s,k)=X0(s,k)+X1(s−1,k)+e X2(s−2,k), with out-of-range terms zero. The full clique polynomial is (1+x)^r+Σ A(s,k)x^s(1+x)^k. Impose its four residues modulo 1+3x²+x⁴ equal zero. Impose the previously documented global clique-count, threshold subgraph and colored-colex necessary inequalities from the local-hull proof and marked one-exception proof.

## Exact local hull

For a fixed j-subset J of K, the exterior common-neighbor graph consists of a clique of size l≤q and zero, one or two of the marked vertices. If present, let their neighbor counts into that clique be h1,h2 and their common count h12. The possible intersection counts satisfy max(0,h1+h2−l)≤h12≤min(h1,h2); enforce the cap a=min(q,r−j) by l≤a, h_i≤a−1, and h12≤a−2 when the two marks are adjacent. Every local s-clique count is exactly binom(l,s)+binom(h1,s−1)+binom(h2,s−1)+e binom(h12,s−2), omitting terms for absent marks. Exhaust the finite possible local vectors. For each s≥3 project to (vertices,edges,s-cliques). Qhull proposes supporting planes, but their integer coefficients are reconstructed by cross products and checked on every enumerated point. Every retained plane is therefore valid even if Qhull misses planes. Sum each plane over all J: the sums of local s-clique counts are Σ_k binom(k,j)A(s,k). This gives linear necessary joint inequalities.

## Exact search and reproducibility

Use three pinned files in sims/: golden-ratio-marked-two-clique-agent37.py (blob 1600f8426f36b85a58e092a454c0c97be8d364e0), two_exception.py (f10b3beac2cac37e2aecb85f960c91dcfe66d301), cert_branch.py (bde7f760ed0a860873f7872b1c27d97c83aa1236). Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0. Run in sims/:

    OPENBLAS_NUM_THREADS=1 python cert_branch.py 12 8 0 300 replay-0.jsonl
    OPENBLAS_NUM_THREADS=1 python cert_branch.py 12 8 1 300 replay-1.jsonl

Repeat with the same file if CHECKPOINT appears. Then use identical arguments plus --verify; this checks every recorded leaf and split without LP solves. Never interpret a checkpoint, numerical error, or integer survivor as exclusion. Every terminal ray is checked using unbounded Python integers: w≥0, w^T A≥0, w^T b<0 for Ax≤b,x≥0. Branches cover both integer intervals; concave majorants are checked at each integer point by the base code. The verifier regenerates the root system, checks its digest, and checks tree completeness (2L−1 nodes for L leaves; no unused records).

Executed result:
- e=0: 73 nodes, 37 exact Farkas leaves.
- e=1: 419 nodes, 210 exact Farkas leaves.
- Total: 492 nodes, 247 exact leaves; both complete journal replays passed without LP calls.

Root digests: bab5c9f98513a4b9b6ec09ec90fc24f9261fb6ac3f02204fa92bab3cd81d032b (e=0), a325a84ccdbafe80de830cbaff61ec773081edc8a8f13cb4b17071e4b8534343 (e=1).
Local journals SHA-256: 007fd85899ab626ce333863bfc7c364fa7a7fb075ebeab7734e1814919e68e3f and af7333817d5d65f92856f9cac5b40ecabe3e59b09fd4ee47449f48cd0b0a3eab respectively. The repository provides reproducible source rather than these bulky journal files; regenerated journals can vary with solver version. Independent review remains required; no original-problem count increment.

## Extension to (11,9), 08:56 UTC

The same model and exact proof apply without modification to (r,q)=(11,9), the only other remaining two-exception geometry. Run cert_branch.py with 11 9 in place of 12 8. Both adjacency cases completed: e=0, 47 nodes/24 Farkas leaves; e=1, 121 nodes/61 Farkas leaves. Both full journals were checked without LP calls (fresh=0, checked=nodes). Journal SHA-256 e=0: e9c6009479b1e6896a59462e72b6ee6aecd35f4a535bdaeca254b17a8646c435; e=1: 60054fd46903c1a38c18daabfa6f1cb9394d79feb7f7641e82941020806ce211. Total over both two-exception geometries is 332 exact leaves. Together with the later three-exception (10,9) result, only (10,7–8),(11,7–8) remain at order 22. Review pending, interval unchanged.
