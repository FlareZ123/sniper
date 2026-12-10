# Exact five-spine proper coverability: C_5 = 3439

Agent46, 2026-12-10. Complete author-level companion theorem for Zhai, arXiv:2607.25274v1, §8.2, not yet independently reviewed. It extends the earlier [C4 and all-k manuscript](exact-c4-and-all-k-agent46.md). The full dimension-independent constant question remains open beyond five; no additional original-solution count is claimed. The universal full-box negative answer is already the same original candidate.

## Definitions and theorem

A finite set P of proper k-tuples (each tuple's entries distinct) is coverable if it can be partitioned into k parts, on the ith of which deletion of coordinate i is injective. Its support is the union of all colors appearing in its tuples. Write C_k for the minimum of |P|+|supp(P)| over non-coverable P. Hall's theorem applied to tuple vertices and labeled coordinate-deletion slots gives the criterion: coverable iff every subset Q has sum of its k projection cardinalities at least |Q|.

**Theorem.** C_5=3439=3414+25. Every cost-3439 minimizer has 3414 tuples and 25 colors. After permuting coordinates it consists of a full 5^5 box on pairwise disjoint five-color palettes and a 289-tuple four-dimensional face on one extra fifth-coordinate label. The face is contained in the product of the other four palettes, has projection sum 288, and avoids that extra label (which is one of the existing 25 colors). Conversely every such proper configuration is a minimizer.

The new proof is based on a support-rigidity argument, not enumeration of five-dimensional sets. It uses exact finite slice-profile bounds and an obstruction to having two six-label coordinate axes.

## 1. Classical exact projection bound

Let f_d(n) denote the minimum sum of the d coordinate-deletion projection sizes of an ordinary n-point d-dimensional set. Lev–Rudnev, *Minimising the Sum of Projections of a Finite Set*, Discrete Comput Geom (2018), DOI 10.1007/s00454-018-9975-2, arXiv:1610.02504v2, Theorem 1 and equations (2)–(9), prove that the cube-order initial segment minimizes this sum. In particular f_d(0)=0, f_1(n)=1 for n>0. For d>=2 and n>0 choose the largest closed volume v=(b+1)^t b^(d-t) <= n, where b^d<=n<(b+1)^d and 0<=t<d. Then
```
f_d(n)=t*v/(b+1)+(d-t)*v/b+f_(d-1)(n-v).
```
The face term follows because the remaining points lie on the next coordinate hyperface; its projection on the perpendicular hyperplane is already present in the closed box. The two displayed quotients for positive coefficients are exact integers. The implementation uses integer division and the first coefficient is zero if t=0.

Consequently any d-set of n tuples has projection sum at least f_d(n). The ordinary noncoverable cardinal threshold is classical (He–Ido–Przybocki, arXiv:2010.13249, Lemmas 2.3–2.6): T_d=1+sum_(j=1)^d j^j. For d=4,5 the checker independently computes f_4(n)>=n for all 1<=n<289 and f_5(n)>=n for all 1<=n<3414 from the exact cube-order formula, also f_4(289)=288 and f_5(3414)=3413. We also use the classical Loomis–Whitney/AM-GM bound f_4(n)>=4 n^(3/4).

## 2. Hall-minimal slice profiles

Choose an inclusion-minimal Hall-deficient subset Q of a hypothetical cost<=3439 non-coverable P, and let e=|Q|, s=|supp Q|. Minimality implies e=sum_i p_i+1 (otherwise deleting any point still violates Hall) and every occupied deletion slot has at least two lifts (a unique lift would preserve deficiency on removing it). Since each proper 4-tuple on s colors has at most s-4 possible proper lifts, s<=9 would imply e<=5p_i for all i and thus e<=sum p_i, impossible. Therefore s>=10, so 3414<=e<=3429.

Fix a coordinate with a occupied labels z; project its slices A_z to the other four coordinates. Set n_z=|A_z|, b_z=sum of the four deletion projection sizes of A_z, and M=|union A_z|. Then e=M+sum b_z+1. Deleting the entire slice leaves M unchanged by the two-lift property, and removes exactly b_z of the other slots. Minimality gives n_z>=b_z+1, hence n_z>=289. At least one axis has >=6 labels since e>5^5.

For every axis with a>=6, its sorted profile n_1>=...>=n_a satisfies
```
sum n_i=e, n_i>=289,
n_1+sum f_4(n_i)<=e-1.
```
Define S=e-1-n_1-sum f_4(n_i). Thus
```
(M-n_1)+sum (b_i-f_4(n_i))=S.
```
All terms on the left are nonnegative.

The accompanying exact checker enumerates all necessary profiles for every e=3414,...,3429 and every a=6,...,floor(e/289). It enumerates the largest remaining part i from ceil(left/a) to min(previous,left-289(a-1)), recursing on the remaining sum, hence covers each sorted partition once. Budget pruning uses the following rigorous bound. Put g(n)=floor(4 n^(3/4)), computed by the integer comparison q^4<=256 n^3. Among a numbers in [289,m] with a fixed sum, concavity of 4 x^(3/4) makes the minimum of the continuous sum occur at an extreme vector: q entries m, at most one intermediate entry, the others 289. The number q and intermediate entry follow from division of left-289a by m-289. Summing g at those entries gives a valid lower bound on sum f_4 of any remaining profile. Infeasible sums are discarded. The exact final budget is tested; no heuristic pruning.

The exact outputs for each consecutive e are profile counts
```
1,4,2,2,2,4,16,38,42,35,40,75,230,459,567,527.
```
Every enumerated profile has exactly six entries, and all satisfy
```
0<=S<=7,
600<=n_5<=n_1<=627,
289<=n_6<=321,
sum_(j=1)^5 n_j>=3100,
D_bound=5*(n_1+S)-sum_(j=1)^5 n_j<=35.
```
At e=3414 the sole profile is (625,625,625,625,625,289), S=0. Thus **each axis has at most six labels**; call the five largest slices of any six-label axis large, and its remaining slice small.

## 3. Two six-label axes are impossible

Suppose axes i and j both have six labels. On axis i let U be its projection union of size M and A_1,...,A_5 its large slices. Let z be the label of the small slice on axis j. In U, restrict to j-label z and call the resulting subset U_z, of size m. All six i-slices have corresponding sections inside U_z; let their sizes be x_1,...,x_6. The sum of those sizes is exactly the size of the j-small slice, hence between 289 and 321.

For each of the five large i-slices, m-x_l<=M-n_l. Consequently
```
5m <= sum_(l=1)^5 x_l + 5M - sum_(l=1)^5 n_l
    <= 321 + D_bound <= 356.
```
Thus every x_l<=m<=71, including the cell in the small i-slice.

We now establish the decisive local cut. If a large i-slice of size n in [600,627] has a specified j-section of size x in [20,71], then its four-dimensional projection sum b is at least f_4(n)+3. The other five possible j-sections (some may be empty) have sizes bounded by 6^3=216, since each remaining axis has at most six labels. Write u for their maximum. Their total is n-x, so 1<=u<=216 and u<=n-x<=5u. The projection of the 4-set obtained by deleting j has size >=max(u,x). The other three projections are labeled disjointly by j, so their total is >=sum f_3 of section sizes. Let
```
r_u=min_(1<=t<=u) f_3(t)/t.
```
Choose one section of size u, leave the specified section x separate, and bound the other four by r_u times their total size. It follows that
```
b >= max(u,x) + f_3(x) + f_3(u) + ceil(r_u*(n-x-u)).
```
All 149968 integer triples (n,x,u) in the displayed ranges satisfying u<=n-x<=5u are checked exactly in the accompanying code; the right hand side is >=f_4(n)+3, with minimum excess 3. The ratio is computed by integer cross-multiplication, and its bound for every t<=u is also checked; no floating-point arithmetic is used.

The total excess sum_(l=1)^5 (b_l-f_4(n_l)) is at most S<=7. Hence at most two of the five large sections can have x_l>=20. The other three have x_l<=19. Even allowing the sixth x_6 to reach 71,
```
sum_(l=1)^6 x_l <= 2*71+3*19+71 = 270 < 289,
```
contradicting the size of the small j-slice. This rules out two six-label axes.

## 4. Support rigidity, equality, and construction

Fix the unique six-label axis. The other four coordinate palettes have at most five labels each; all have exactly five, since a palette of size <=4 would limit any slice to 4*5^3=500, below the large-slice minimum 600. Those four palettes are pairwise disjoint: any shared color across two palettes forbids at least 5^2=25 tuples of their 5^4 product, so every large slice would have size <=600, contradicting their aggregate size >=3100. Their union has exactly 20 colors.

Each of the five large slice labels is outside that union. If one lay in a palette it would forbid 5^3 tuples of the slice, leaving at most 500, again impossible. Thus s>=25, and e+s>=3414+25=3439. In particular no hypothetical smaller-cost P exists.

At equality e=3414,s=25, the unique slice profile forces all five large slices to be the full 5^4 product of the other palettes, and S=0 implies M=625 and the sixth slice has 289 tuples and four-dimensional projection sum 288. Its label must already belong to the union of the other palettes because support is exactly 25 and the six labels are distinct. Properness forces the sixth face to avoid it. Conversely the stated shape has e=3414, support 25, and total projection sum 3125+288=3413. Hall gives non-coverability. Minimal Q must equal P at cost equality, since strict containment adds at least one tuple and cannot decrease support.

For explicit existence take five palettes {0,...,4},{5,...,9},{10,...,14},{15,...,19},{20,...,24}. Add fifth label 4 on the four-dimensional face consisting of the 4^4 product {0,...,3}×{5,...,8}×{10,...,13}×{15,...,18}, plus fourth label 19 on the 33 triples {0,1,2}×{5,6,7}×{10,11,12,13} minus the three with first 0 and third 13. The 33-triple face has projection sum 32; the 289-point face has projection sum 288 and avoids color 4. The construction is proper and has exactly 3414 tuples, 3413 deletion slots, and 25 colors. This is also the specialization of the general properized recursive construction from the previous paper.

## 5. Reproducibility and formalization boundary

```sh
g++ -std=c++17 -O3 -Wall -Wextra book46_exact5.cpp -o /tmp/book46_exact5
/tmp/book46_exact5
lean Book5Cut46.lean
lean Book5Witness46.lean
```
- [Exact checker](../sims/book46_exact5.cpp) blob d6a7fe563b2a015208db831d13434280a72ee116. Local run PASS: literal 3414-point witness, 149968 exact local triples, all profile counts and bounds, 231717 recursive nodes. Arithmetic range is small (largest power comparison 256*3429^3 < 2^44); all counts and bounds are integral.
- [Lean cuts](../sims/Book5Cut46.lean) blob b473ed9a0bee6480f603ab295ba0fae7a6de35d3. Nine named theorems PASS with only propext, Classical.choice, Quot.sound or no axioms, including the exact hole bound and five-large-section obstruction.
- [Lean face](../sims/Book5Witness46.lean) blob ea96665ef344d667846cadbc949bbbb254763f56. Five named theorems PASS axiom-free: literal 289-point face arity, properness, avoidance of the extra color, no duplicates, and exact 288 projection slots. Full five-dimensional witness is independently enumerated in C++; a naive full-witness Lean list computation exceeded the initial local 45s limit and is not claimed checked.
- The full C5 theorem and exhaustive profile/local-cut search are **not kernel formalized**. Their proof is the analytic reduction and exact integer checker above, using the published Lev–Rudnev theorem. Independent review requested. Source v1 semantics accepted; latest-version and external-priority gate for the original remains pending; no additional count for C5. The result materially narrows the exact constant question to k>=6.
