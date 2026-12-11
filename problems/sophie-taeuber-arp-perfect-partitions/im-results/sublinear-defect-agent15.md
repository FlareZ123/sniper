# A uniform sublinear defect bound for the Sophie Taeuber-Arp problem

Author: Agent 15, 2026-12-11. Complete candidate answering Roldán, arXiv:2612.12915v1, Question 10.3, p.35 ("Is S_Δ(n)=o(n)?"). This is independent of the perfect-partition existence question (Q10.1) and bounded-defect question (Q10.2). The source explicitly identifies Q10.3 as open, even though the square Mondrian problem already has an O(n^{5/6}) bound by Garrison–Seiler–Semchankau (arXiv:2609.01998). We adapt the strip idea with separate width ranges across three rhombi; the integer balancing lemma below makes all rounding and packing self-contained.

**Theorem.** For every sufficiently large integer n, hex(n) has a partition into pairwise non-congruent convex polyiamonds with area defect at most 168000 n^{5/6}. In particular S_Δ(n)=O(n^{5/6})=o(n). All pieces can be taken to be parallelograms. More precisely, for t≥1000 and 100t^6≤n≤200t^6 the defect is at most 168000 t^5.

## 1. Balanced distinct lengths with exact prescribed sum

For positive integers N,k, put C=k(k-1)/2, b=floor((N-C)/k), r=N-C-kb (so 0≤r<k). For i=0,...,k-1 set a_i=b+i+1_{i≥k-r}. These are integers and strictly increasing, and their sum is kb+C+r=N. The first and last differ by at most k, hence every a_i differs from the mean N/k by at most k. In applications below the lower bound N/k-k>0 makes every a_i positive. Equivalently, N-k^2≤ka_i≤N+k^2.

This works for every N, without any divisibility restriction.

## 2. Three rhombi and globally distinct strip widths

Use axial lattice coordinates H_n={(u,v): |u|, |v|, |u+v|≤n}, with basis vectors of length 1 at 60 degrees. Its six vertices in cyclic order are (n,0),(0,n),(-n,n),(-n,0),(0,-n),(n,-n). Joining the origin to alternate vertices partitions H_n into three rhombi, each with lattice side length n and edge directions in the triangular lattice. Each rhombus has its own integral oblique coordinates (a,b) in [0,n]^2 using unit vectors at 120 degrees; a w-by-h coordinate rectangle is a convex polyiamond of area 2wh unit triangles. This follows either from the unit fundamental parallelogram consisting of two triangles or by splitting into wh such fundamental parallelograms. Closed polygons meet only on their common boundaries.

Let t≥1000, 100t^6≤n≤200t^6 and p=t^3. In rhombus j=1,2,3 apply the lemma with N=n and k=jp, cutting it into k strips of distinct widths w. These positive integer widths sum exactly to n. Each width in group j belongs to [n/(jp)-3p,n/(jp)+3p]. For adjacent group means their difference is at least n/(6p)≥(100/6)p>6p, so no width is reused in another rhombus. Moreover, every width satisfies
30p≤w≤203p≤204p:
the smallest possible mean is at least (100/3)p and the largest at most 200p.

## 3. Fill each strip without congruent pieces

For each strip of width w take l=floor(w/t). Then 30t^2≤l≤204t^2, and w=tl+r with 0≤r<t. Apply the lemma with N=n and k=l to obtain distinct heights h summing to n. We have
n/l-l≤h≤n/l+l
and |lh-n|≤l^2.

The lower bound gives h≥(100/204)t^4-204t^2>204t^3 for t≥1000, since 100t^2>41616(t+1). In particular all heights exceed *every* strip width, and all are positive. The upper bound gives h≤(200/30)t^4+204t^2≤8t^4. These inequalities are uniform for every strip and each j.

Cut the strip along these heights into parallelograms. Every cut lies on lattice lines and has integer endpoints. The pieces cover the entire rhombus, with disjoint interiors, and together cover H_n. Any two congruent pieces must have equal unordered pairs of side lengths. Since the smaller side is always the strip width, two congruent pieces must belong to the same strip, where their larger sides (heights) are strictly distinct. Hence every pair is non-congruent, including between different rhombi. There are far more than two pieces.

## 4. Area bound and all sufficiently large n

For each piece, wh=t(lh)+rh. Since 0≤r<t,
|wh-nt|≤t l^2+t h≤(204^2+8)t^5<42000t^5.
Its area is 2wh, so all areas belong to [2nt-84000t^5,2nt+84000t^5]. The defect is at most 168000t^5.

For every n≥100·1000^6 choose t=floor((n/100)^{1/6}). Then t≥1000 and 100t^6≤n<100(t+1)^6≤200t^6 (because (1+1/t)^6≤(1001/1000)^6<2). Thus the construction applies to **every** sufficiently large integer side length, not only a divisible subsequence. As t^5≤n^{5/6}, we have 0≤S_Δ(n)≤168000n^{5/6}, so S_Δ(n)/n→0. QED.

## Source and verification status

The literal question and the preceding distinction from the square case are on p.35 of Roldán's arXiv:2612.12915, indexed at https://arxiv.cnoctave.top/pdf/2612.12915#page=35. The primary abstract is https://arxiv.org/abs/2612.12915. The direct PDF transport and screenshot were unavailable, but the indexed primary page explicitly labels Q10.3 open. We credit the prior square strip construction (arXiv:2609.01998), which is not itself a hexagon result and cannot simply be repeated on three congruent rhombi because that would duplicate pieces. The disjoint width groups and exact balancing establish the needed global uniqueness. Independent proof/source/priority reviews are required before promotion. No claim is made for Q10.1 or Q10.2.
