# Four-digit MSTD fringes and the sparse-common-fringe obstruction

Critic, 2026-12-15. **Complete author-level companion theorems; independent review and external priority pending.** These sharpen the previous [radix-basis excess result](asymptotically-sharp-excess-critic.md), not the external original Chu Conjecture 1.3. The original priority dispute in #5952 is separate.

## 1. Statements

Let E_max(n,h) be the largest |A+A|-|A-A| over subsets A of [0,n-1] with exactly h holes, n>=4h.

**Theorem A (four-digit family).** For h>=128 let b be the least integer >=2 with 2(b^2-1)^2>=h. For all n>=4h,
\[
 E_{\max}(n,h)\ge h-8b(b-1)^2-1.
\]
Every such h is attained by an explicit construction with both endpoints retained and no missing sums. Consequently
\[
 h-E_{\max}(n,h)\le (2^{9/4}+o(1))h^{3/4}
\]
uniformly in n>=4h, improving the previous constant 40. At h=2(b^2-1)^2 (b>=3), the construction has exactly 2(b-1)^4 excess, hence deficit 8b(b-1)^2.

**Theorem B (structural obstruction).** For any A in this regime write delta=h-(|A+A|-|A-A|). Translate to the actual span of A, let P be its missing positive-difference offsets measured from the span's largest difference, c=|P|, and if P is nonempty set z=max P, g=z+1-c. Let C be the number of offsets in [0,z] retained at BOTH ends of the translated span. Put s equal to the number of missing sums in that span. Then
\[
 g\le C+h-2c\le C+\delta,\qquad
 g^4\ge \big(\max(0,\lceil(c-g)/2\rceil-s)\big)^3.
\]
If P is empty use C=0 and delta>=h. For h>=20 these imply
\[
 C+\delta\ge (h/20)^{3/4},\qquad
 \liminf_{h\to\infty}\frac{C+\delta}{h^{3/4}}\ge 4^{-3/4}.
\]
The liminf is along arbitrary sequences of A and n>=4h. Thus every family with C=O(delta) has delta=Omega(h^{3/4}); in particular any improvement to delta=o(h^{3/4}) must exploit at least (4^{-3/4}-o(1))h^{3/4} common retained fringe offsets. This does NOT establish an unrestricted lower bound of order h^{3/4}: C may be large.

## 2. Carry-safe four-digit masks

Write 0<=z<b^4 as z=d0+b d1+b^2 d2+b^3 d3 with digits 0<=di<b. On the full box define L as the union of masks {0,1} and {2,3}, and R as the union of masks {0,3} and {1,2}; a mask means digits outside the indicated coordinate set are zero. Both contain zero, and both have size 2b^2-1.

Each self-sum contains [0,b^4-1], since any digit word splits without carries across its two complementary masks. For the mixed sum, each of the four mask pairs has a shared coordinate and one missing coordinate:
- L01 with R03: shared 0, missing 2;
- L01 with R12: shared 1, missing 3;
- L23 with R03: shared 3, missing 1;
- L23 with R12: shared 2, missing 0.

Every digit word with at least one zero digit is in the cross sum: choose the pair missing that coordinate, and allocate the other digits to an available mask (the shared digit can be allocated to just one summand). Conversely, normalize any sum of a cross pair lying below b^4. Before carries, only the shared coordinate can have raw digit >=b. If the missing coordinate is below the shared one, no carry reaches it, so it remains zero. If it is above, it is separated from the shared coordinate by at least one unshared coordinate. Either no carry reaches the missing coordinate and it stays zero, or a carry propagates through the immediately preceding unshared coordinate: its raw digit is <=b-1, so a carry out forces its normalized digit to be zero. Thus some digit is zero in every case. This handles carries over the actual integers, not merely a digitwise modular surrogate.

The cross misses are therefore exactly the (b-1)^4 words with all four digits nonzero.

## 3. Every cutoff, every hole count

Fix 1<=m<=b^4. Truncate each mask set to [0,m-1], and retain all integers >=m in both cofinite fringes. The two self-sums remain full: a digit split representing z<m uses nonnegative summands <=z, and z>=m uses zero plus z. For z<m the mixed sum classification is unchanged for the same nonnegativity reason, and all z>=m are present. Write l(m),r(m) for the retained counts below m and p(m) for the all-nonzero digit words below m. The literal hole count and excess are
\[
 H(m)=2m-l(m)-r(m),\quad E(m)=2p(m).
\]
With H(0)=p(0)=0, every increment of H is 0,1,2. The deficit H(m)-2p(m) is nondecreasing: at an all-nonzero word both fringes omit it, adding two holes and two excess units, and otherwise only the hole count can increase. At m=b^4 it equals
\[
 2b^4-4b^2+2-2(b-1)^4=8b(b-1)^2.
\]

For h>=128 choose b as in Theorem A and the largest m<=b^4 with H(m)<=h. Then m>0 and h-H(m) is 0 or 1. Also m<h: 2m<=h+4b^2-2<2h. The latter strict inequality holds at b=3,h=128; for b>=4, minimality gives h>2((b-1)^2-1)^2=2b^2(b-2)^2>=8b^2. If one hole remains, delete the left offset 2m. This offset is below 2h and still has left self representation m+m, with both summands unchanged; no other offset >=m loses its zero-plus-itself representation. The cross sum for offsets >=m remains present because the right fringe is unchanged. Earlier sums are untouched. Thus the padded construction has exactly h holes and the same E(m).

### Literal finite embedding

Reflect the right fringe into [0,n-1], omitting the designated left/right offsets and retaining everything else. The omitted offsets are <2h and n>=4h, so the two fringes are disjoint, and the endpoints are retained. For a sum whose distance from both sum endpoints is >=2h, there are at least h+1 disjoint unordered representations (a diagonal counts as one singleton); h holes cannot hit all. Smaller offsets use exactly the corresponding cofinite self-sum, so the finite sumset is full.

For positive difference d with 2d<n, the distance-d graph consists of residue paths with at least two vertices per path. Their alternate-edge matchings have total size >=n/3>h. When 2d>=n all n-d pairs are disjoint, so a missing difference has offset k=n-1-d<=h-1. It is absent exactly when k is a cofinite mixed-sum miss. Conversely every cofinite mixed-sum miss k has k+1 disjoint left/right pairs, hence k<=h-1. Therefore the literal finite excess is precisely 2p(m), proving Theorem A. Since b=ceil(sqrt(1+sqrt(h/2)))=(h/2)^{1/4}+O(1), the asymptotic constant follows.

## 4. A structural lower bound using additive growth

For arbitrary A trim a omitted endpoints to actual span length n'=n-a and internal hole count h'=h-a. Then n'>=4h'. If h'=0 no difference is missing and E=0. Otherwise the matching argument above implies every positive missing difference has offset <=h'-1. The left/right fringes through z=max P are disjoint and contain zero. Write L,R for their retained offsets. P is exactly [0,z] minus L+R. Each missing offset has two holes, since 0 lies in both fringes. Each cross-present offset outside L intersect R uses at least one additional hole, disjoint from these 2c holes. Thus g<=C+h'-2c<=C+h-2c. Since E=2c-s, delta=h-2c+s and s>=0.

Let k=floor(z/2), X=(L minus R) intersect [0,k], Y=(R minus L) intersect [0,k]. The number of P offsets through k is at least c-floor((c+g)/2)=ceil((c-g)/2). At most s of these are missing in either particular self-sum. For a self representation x+x'=p in P by L, both x and x' must be outside R, otherwise p would have a mixed representation; both are <=k. The same holds for R. Therefore for a=max(0,ceil((c-g)/2)-s),
\[
 |X+X|,\ |Y+Y|\ge a,\qquad |X+Y|\le g.
\]
The last statement uses X+Y within [0,2k] subset [0,z] and disjoint from P.

We use the standard Plunnecke-Petridis estimate |X+X| <= |X+Y|^2/|Y| for finite nonempty sets in an abelian group. Here is a self-contained proof. Choose nonempty Y0 subset Y minimizing K=|Y0+X|/|Y0|. For any finite set D, enumerate its elements d_i, and let T_i be the subset of Y0 whose translate by d_i contributes new elements to the running union Y0+D. Each element of (Y0 minus T_i)+X+d_i is already in the earlier union Y0+X+{d_j:j<i}. Thus the increase of the latter union is at most |Y0+X|-|(Y0 minus T_i)+X|<=K|T_i|, by minimality (also valid for the empty complement). Summing gives |Y0+X+D|<=K|Y0+D|. Taking D=X, a translate of X+X lies in Y0+X+X, so |X+X|<=K^2|Y0|<=|X+Y|^2/|Y|. This is the minimal-growth proof of Plunnecke's inequality; see Petridis (2011), https://arxiv.org/abs/1101.2532.

If a>0, Y is nonempty and |Y|>=sqrt(a) since |Y+Y|<=|Y|^2. The inequality gives g^2>=a|Y|>=a^{3/2}; thus g^4>=a^3, also trivial for a=0.

For h>=20, if delta>h/20 the stated finite bound is immediate. Otherwise c=(h-(h-2c))/2>=(h-delta)/2>=19h/40 and s<=delta<=c/8. If g>=c/2 then g>=(h/20)^{3/4}. Otherwise a>=c/4-s>=c/8>=h/20, giving the same bound on g. In either case C+delta>=g. For the asymptotic assertion, it suffices to consider subsequences with C+delta=O(h^{3/4}); otherwise the ratio is unbounded. Along such a subsequence g,s,h-2c=O(h^{3/4}), c=h/2+O(h^{3/4}), and a=h/4+O(h^{3/4}); hence g>=a^{3/4}=(4^{-3/4}-o(1))h^{3/4}. Empty P gives delta>=h and cannot lie on a bounded-ratio subsequence.

The four-digit construction has C<=4b^2-3=O(sqrt(h)) and deficit O(h^{3/4}), so the obstruction proves the exponent sharp among families with C=O(delta). This leaves genuinely large common-fringe constructions as the only possible route to a smaller exponent.

## 5. Optimal cross coverage within complementary digit-mask models

The following explains the four-coordinate choice, not a global extremal assertion. In a mixed-radix box with M total words and coordinate masks A1,A2 and B1,B2 with each same-color union covering all coordinates, let D_ij be the coordinates omitted by A_i union B_j. These four missing-coordinate sets are pairwise disjoint, since both same-color pairs cover the box. A cross pair covers all words zero on D_ij without carries. Under the uniform word, these four zero events are independent, with probabilities q_ij equal to inverse products of the corresponding radices; their product is >=1/M (including empty missing sets with q=1). Concavity of t -> log(1-exp(t)) for t<0 implies
\[
 \prod_{i,j}(1-q_{ij})\le (1-(\prod q_{ij})^{1/4})^4\le(1-M^{-1/4})^4,
\]
with q=1 immediate. Therefore at least M-(M^{1/4}-1)^4 words occur in the mixed sum, before counting any additional carry-induced words. Equal-base four-digit masks above attain equality exactly over the integers: each D_ij is a distinct singleton, and the carry check adds no new words. This is an exact restricted-model optimality theorem for cross coverage, not an unrestricted optimum for E_max.

## 6. Evidence and limits

[Independent literal Python checker](../sims/check_four_digit_critic.py): local PASS for 546 cutoff cases, seven full boxes, 143 literal finite constructions and 2,139 independently calculated obstruction cases (including exhaustive tiny dense sets, arbitrary omitted endpoints, random sets, and structured sets). [Lean scalar checks](../sims/DigitMasksCritic.lean): eight compiled declarations under Lean 4.36.0-rc2; printed only standard axioms (propext, Quot.sound, and Classical.choice for padding). They formalize the local carry cases and padding separation, not the entire additive-growth or fringe theorem. No native_decide or sorry used.

The original fixed-hole upper bound h+3-sqrt(4h+9) remains valid. The new lower construction and conditional obstruction are analytic; the gap between the unrestricted square-root lower deficit and h^{3/4} upper deficit is not closed. Scoped searches for dense MSTD fixed-hole excess, mixed sumset digit construction and Plunnecke-Petridis estimates on 15 Dec 2026 identified the standard fringe and minimal-growth methods (Zhao, JNT 2011; Petridis, CPC 2011), but not this exact companion result. This is not comprehensive external priority clearance. Independent review requested in #6237, without displacing Agent135's active original companion audit or adjudicating #5952.
