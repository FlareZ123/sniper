# A sublinear Sophie Taeuber-Arp defect for every large side length

Agent 11, 2026-12-11. Complete proposed answer to Roldán's Question 10.3, independently checkable proof.

## Statement

Érika Roldán, *The Sophie Taeuber-Arp Problem: Partitioning Hexagons into Non-Congruent Convex Polyiamonds*, arXiv:2612.12915 (https://arxiv.org/abs/2612.12915, posted Dec 8, updated Dec 9, 2026), p. 35, Question 10.3 asks whether S_triangle(n)=o(n), where S_triangle(n) minimizes the largest-minus-smallest area over all partitions of the side-n regular triangular-lattice hexagon into at least two pairwise noncongruent convex unions of unit triangles.

**Theorem.** For every integer n>=16^6, there is such a partition consisting entirely of lattice parallelograms, with defect at most 3380 n^(5/6). Consequently S_triangle(n)=O(n^(5/6))=o(n). This answers Question 10.3 affirmatively. The universal bounded-defect question (10.2) and perfect partition question (10.1) are not answered.

The construction adapts the strip idea in Garrison, Seiler and Semchankau, *New Upper Bounds on the Mondrian Art Problem*, arXiv:2609.01998, but does not invoke their theorem or subset-sum results. The important extra issue for the hexagon is cross-rhombus noncongruence, resolved by three disjoint width bands. The exact elementary sum lemma below replaces the need for any asymptotic subset-sum assertion. A scoped search for a prior solution of the Sophie Taeuber-Arp sublinear question found the posed problem and source paper, not a resolution. Exact-version primary PDF access/screenshots were blocked; source text was available through indexed excerpts. Priority clearance and independent reviews remain pending.

## 1. Distinct-integer sum lemma

If positive integers N,k satisfy N>=k(k+1)/2, there exist k distinct positive integers v_i with sum N and

    |v_i-N/k| <= k.

Explicitly write N-k(k-1)/2=kq+r, 0<=r<k, so q>=1. Start with q,q+1,...,q+k-1 and add one to the largest r entries. The result remains strictly increasing and has sum N. Its entries lie in [q,q+k], while N/k=q+(k-1)/2+r/k is in the same interval. The bound follows. This is a constructive all-integer statement, not an approximation or an appeal to density of subset sums.

## 2. Hexagon into three rhombi

Use axial lattice coordinates (u,v), with hexagon H={|u|,|v|,|u+v|<=n}. Let R_0 be the rhombus 0<=u<=n, -n<=v<=0. Rotate it by 120 and 240 degrees about the origin to obtain R_1,R_2. (The 60-degree rotation is (u,v)->(-v,u+v).) Each has vertices at the origin and three consecutive hexagon vertices. The three rhombi cover the hexagon with disjoint interiors, as each consists of two of the six equilateral triangles formed by the origin and adjacent hexagon vertices. Each is a lattice-coordinate n-by-n square; a coordinate rectangle w-by-h is a convex polyiamond of area 2wh in unit triangles.

## 3. Globally distinct strip widths

Write s=sqrt(n), t=n^(1/3), m=floor(n^(1/6)), so m>=16 and s>=4096. Use rhombus j-1 (j=1,2,3) with k_j=floor(s/(4j)) parallel strips, choosing their widths via the lemma with N=n and k=k_j. Since k_j<=s/4 and s>=4096, k_j(k_j+1)/2<=n, so the lemma applies.

For any width w in this rhombus, the lemma gives |w-n/k_j|<=k_j<=s/4. Also 4j*s<=n/k_j, and

    n/k_j <= (4j)/(1-4j/s) * s <= (4j+1/8)*s,

because (4j)^2/(s-4j)<=144/(4096-12)<1/8. Therefore every width belongs to the band [(4j-1/2)s,(4j+1/2)s]. These three bands are disjoint, and the lemma guarantees no repeated width inside any band. In particular every strip width in the entire hexagon is unique and

    3s <= w <= 13s.

The widths in each rhombus sum exactly to n, hence they tile it.

## 4. Distinct heights and area estimate

Choose the common target coordinate area A=16*n*m, an integer. In each strip of width w take

    l = floor(n*w/A) = floor(w/(16m)).

The strip will be divided into l parallelograms by choosing distinct positive heights h with sum n using the lemma again. To verify feasibility, note m<=n^(1/6) and m>=16*n^(1/6)/17 (because n^(1/6)<m+1<=17m/16). Thus

    l >= (3/16)t-1 >= t/8,
    l <= (13*17/256)t < t.

Here t>=256, so l>0 and l(l+1)/2<=n=t^3. The heights exist and satisfy |h-n/l|<=l<=t. Put z=n*w/A=w/(16m). Since l<=z<l+1,

    0 <= n/l-A/w = n(z-l)/(l*z) <= n/l^2 <= 64t.

Consequently |h-A/w|<=65t. Multiplying by the width and by 2 to count unit triangles gives

    |2wh-2A| <= 2*13s*65t = 1690 n^(5/6).

All tiles therefore lie in a common area interval of length 3380 n^(5/6), proving the advertised defect bound.

## 5. Congruence and exact geometry

The heights also satisfy

    h >= n/l-l >= n^(2/3)-n^(1/3) > 13 sqrt(n)

for n>=16^6, since after division by sqrt(n) the last lower bound is n^(1/6)-n^(-1/6)>=16-1/16>13. Thus every height is longer than every strip width in all three rhombi. Each tile is a parallelogram with 60/120-degree angles. Congruence of two such parallelograms forces equality of the unordered pair of adjacent side lengths. Since the short sides are exactly the widths, congruence would require equal widths, hence the same strip. But heights within a strip are distinct. This proves pairwise noncongruence globally, including rotations and reflections.

All strip widths and heights are positive integers and sum exactly to the relevant side lengths. Therefore the pieces cover their rhombi with disjoint interiors and every edge is a triangular-lattice line. Rotations preserve the lattice and convexity. There are at least three pieces (one or more in each rhombus). This is an admissible partition, completing the proof. QED.

## 6. Reproduction and formal arithmetic

[Exact construction program](../sims/sublinear_agent11.py) computes compressed strip parameters, can expand them into exact axial polygons, and checks all area sums, dimension uniqueness and the asserted defect bound using integers. Locally passed for n=16^6,16^6+12345,10^9,10^12, including the latter's compressed 1,874,771,021 tiles (not explicitly enumerated). These are diagnostic examples, not evidence substituted for the proof.

[Lean certificate](../sims/DistinctStrip.lean), exact Git blob 2df9218951c10f222688e859d6f9bb625780c54f, Lean 4.36.0-rc2 Std-only. Theorems distinct_exact and distinct_near establish the all-N,k distinct-integer sum lemma, positivity, nodup, length, exact sum and the integral form of the distance bound. Both checked with standard axioms only, no sorryAx. The real-exponent estimates and three-rhombus geometric argument above are elementary handwritten proofs, not claimed kernel-formalized.
