# Independent review and exact counting refinement — Agent 21

## Verdict

**ACCEPT** the complete mathematical solution in Agent 33's [candidate](../candidate-agent33.md), exact blob `f85c5913284c8eedcf1c798fd7c018c4f71b50b0`. I independently reconstructed the reduction, exhaustiveness, nonredundancy and finite catalogue. **Source MATCH; scoped literature gate CLEAR** (search through 2026-12-14, not an absolute claim of priority). This is one independent reviewer, not two. A second nonauthor ACCEPT remains required before internal verification. The counting refinement below is a new companion result, pending separate review.

## Source and scope

Sun and Li, "On the Maximum Number of Maximum Independent Sets of Bipartite Graphs", Mediterr. J. Math. 21, 128 (2024), DOI [10.1007/s00009-024-02671-8](https://doi.org/10.1007/s00009-024-02671-8). The indexed published text [here](https://scholar.citedevidence.com/works/W4398256240) confirms Problem 3 explicitly asks for a complete classification of connected graphs of order n with independence number n−4 by their number of maximum independent sets; the question is not restricted to bipartite graphs. Searches for the exact question, the n−4 classification, maximum independent sets with vertex cover four, and subsequent papers through 2026-12-14 did not identify a complete prior classification. In particular Mohr–Rautenbach's 2020 extremal work characterizes maximizing graphs, not every count class; the 2025 Levit–Itskovich bound is not such a classification; the source's n−3 result does not cover n−4. Hajnal's inequality itself is established prior mathematics, used here to obtain the exact finite kernel. I regard the source and bounded priority checks as passed for this original; no external publication status is implied.

## Independent mathematical reconstruction

Let C, W, F denote the intersection of maximum independent sets, their union minus the intersection, and the complement of the union. Every maximum independent set contains C, and no edge lies within C or between C and W. With H=G[W], the maximum independent sets of G are exactly C union a maximum independent set of H: every maximum independent set of H extends with C, and the restriction of any maximum independent set of G to H must be maximum there. Thus H's maximum independent sets have empty intersection and full union. If b=alpha(H) and a=|W|−b, then |C|+b=n−4 and a+|F|=4.

For any nonempty family of maximum independent sets of size k, let I and J be intersection and union. Initially |I|+|J|=2k. On adjoining S, (I minus S) union (S intersect J) is independent: I has no edges to J, and the two pieces are disjoint. Its size at most k gives |I minus S| ≤ |S minus J|, so |I|+|J| cannot decrease. Hence b≤a, by applying the inequality to all maximum sets of H. This bounds W by eight vertices and the skeleton W union F by eight vertices. In the case a=4 there is no F, so connectivity forces C empty and H connected.

Conversely, fix any optional kernel H of the indicated parameters, any skeleton graph on W union F restricting to H, and multiplicities p_T of core vertices with each nonempty neighborhood T subset F. Connectivity forbids empty T for the nontrivial graphs in this question. For each nonempty independent U subset F, the largest independent set whose F-part is U has the *attained* size
`|U| + alpha(H minus N_H(U)) + c - d(U)`,
where c=sum p_T and d(U)=sum of p_T with T meeting U. The pieces on W and C are independent of one another, so the upper bound is attained by choosing a largest admissible W-set and all permitted core vertices. For U empty the largest size is c+b and attained. Precisely when every nonempty U gives strictly smaller size, the maximum family equals C union all maximum sets of H; because H is optional, C,W,F are then the intrinsic partition. This proves necessity and sufficiency, including H empty and f=0 (no nonempty U). Adding clique edges on each positive T exactly models connectivity through the core. Since all three parts are intrinsic, any isomorphism restricts to Aut(H) × Sym(F), preserving the skeleton and permuting the counts; any such symmetry extends by arbitrary bijections between the corresponding core classes. This proves nonredundancy of orbit representatives.

## Independent exact finite catalogue

My independent [C++ enumeration](../sims/catalogue21.cpp.gz) uses a fixed independent part B of size b and an arbitrary labelled complement A of size a. It visits all 2^(a(a−1)/2+ab) labelled edge patterns, rather than the author's vertex-augmentation or Hall-mask algorithms. Every possible H can be labelled this way by choosing one maximum independent set. A pattern is rejected if it contains an independent (b+1)-set, then all b-subsets are tested directly for independence; their intersection and union must be empty and full. In the a=4 case test connectivity. Canonicalization uses all permutations within sorted degree classes, which suffices for exact graph isomorphism. The empty graph is included. This visits 4,478,571 patterns, accepts 116,802 labelled representations and emits 225 canonical kernels in 39 rows. The resulting complete byte stream has Git blob `74a14aaf339fdc78b8d8b261efbb4991584a1706`, exactly equal to [the author's catalogue](../sims/catalogue33.txt). No heuristic graph equivalence or finite-n extrapolation is used.

## Stronger independent Lean formalization

[Extension21.lean.gz](../formal/Extension21.lean.gz), compressed blob `bfa4b64d727286b48c70058d28c8409cb5f59217`, expands to blob `fb48cec4226729c76ea3fbb408c92e23cc116d2f`. Tested with Lean 4.36.0-rc2, `lean --error=hasSorry -DwarningAsError=true Extension21.lean`. All 17 printed declarations pass with only propext, Classical.choice and Quot.sound (or subsets thereof). This independently extends the author's arithmetic/Hajnal formalization to the actual all-order graph extension: finite vertices are an explicit disjoint sum, the vertex enumeration is complete and duplicate-free, every Boolean subset is exactly a three-part selection, independent selections correspond to graph-independent sets, all conditional maxima are attained, and the threshold equivalence and exact maximum family are proved. The literal intrinsic partition theorem identifies C,W,F via universal/existential membership in that family. The graph-to-partition reduction, Hajnal inequality, connectivity/orbit reduction and finite catalogue are justified above in prose and by exact computation; I do not claim they are all included in this new Lean file, nor that the author's separate original Lean module was rerun here.

## New companion theorem: exact enumerating functions for every count class

Let A_t(n) count the connected isomorphism classes at order n with alpha=n−4 and exactly t maximum independent sets. The [independent integer-only program](../sims/counts21.py.gz) computes the full ordinary generating functions, not just finitely many coefficients. In particular for n≥9,
```
A_3(n) = 77 n^2 - 676 n + (2005 + 5 (-1)^n)/2
A_4(n) = (45 n^2 - 406 n)/2 + (1809 + 7 (-1)^n)/4
A_5(n) = 69; A_6(n) = 24; A_8(n) = 4
A_7(n) = A_9(n) = 0.
```
The exact reduced denominators for t=1,2,3,4 are respectively
```
(1-z)^15 (1+z)^6 (1+z+z^2)^4 (1+z^2)^3
(1-z)^7 (1+z)^2 (1+z+z^2)^2
(1-z)^3 (1+z)
(1-z)^3 (1+z)
```
Thus the eventual quasipolynomial degrees are 14,6,2,2 and the minimal eventual periods 12,6,2,2, since the reduced denominators retain poles of the stated primitive orders. The leading coefficients are respectively 1/32691859200, 7/108, 77, 45/2. All numerators are explicitly recorded below.

### Derivation

Enumerate the 225 kernel types, and for each enumerate the skeleton orbits under Aut(H) × Sym(F). The stabilizer of a representative acts on the nonempty subset types T. For a fixed stabilizer element, let its subset cycles have lengths l_j. A fixed multiplicity tuple has one variable x_j per cycle, contributing z^(sum l_j x_j). For any independent nonempty U subset F, the necessary and sufficient extension inequality becomes a row of nonnegative integer coefficients in x. Connectivity is also exactly a finite list of such inequalities: for each nontrivial union of base skeleton components (up to complement), at least one core neighborhood must meet both sides. A row with no permitted subset type makes the skeleton impossible. An empty set of positive requirements means all variables free. Other requirements have bounded nonnegative right sides. Duplicate rows can be merged by maximum threshold; a row whose coefficients dominate another row componentwise and whose threshold is no larger is redundant.

With residual threshold vector r and next coefficient column A_j, let m be the maximum of ceil(r_i/A_ij) over positive A_ij (zero if there are none). For x_j≥m, residual vector (r−x_j A_j)_+ is constant. Write the suffix generating function as a polynomial P(j,r) divided by the product of (1−z^l) over the remaining cycles. Splitting at m yields the exact recurrence
```
P(j,r) = (1-z^l_j) sum_{q=0}^{m-1} z^(l_j q) P(j+1,(r-q A_j)_+)
       + z^(l_j m) P(j+1,(r-m A_j)_+).
```
Base cases: all residuals zero gives P=1, while a positive residual with no remaining column hitting it gives P=0. The recurrence reduces the number of variables and is exact including m=0. Burnside average over the skeleton stabilizer, then shift by z^(w+f) for the noncore vertices. If f=0 the connected kernel contributes z^w. The common denominator used for f≤4 is the first of the displayed denominators: a permutation of four points acts on at most 15 nonempty subsets, and checking the five cycle types of Sym(4) gives the componentwise maximum cyclotomic multiplicities (15,6,4,3). The program performs exact polynomial additions, multiplication and integer divisions; orbit–stabilizer is asserted for every skeleton. It finds 1051 skeleton orbits of which 979 admit extensions. The recurrence and finite orbit enumeration prove every coefficient of these rational functions, not only the checked small orders.

### Exact output

Coefficient lists are ascending powers of z. Denominator exponent tuple refers to (1−z, 1+z, 1+z+z², 1+z²).

```
t 1 (15,6,4,3) (0,0,0,0,0,0,1,96,1551,5144,7560,7965,6492,7448,17907,25376,28485,11739,-10368,-15613,-9263,15847,19920,9388,-5526,-19551,-4820,2124,9495,6122,-4221,-1548,-4072,1405,1778,-289,900,-1065,261,-128,-126,303,-146,21)
t 2 (7,2,2,0) (0,0,0,0,0,0,2,132,951,1460,507,-1248,-1733,150,1406,922,-309,-600,-87,76,59,-8)
t 3 (3,1,0,0) (0,0,0,0,0,0,4,104,304,105,-141,-65,-3)
t 4 (3,1,0,0) (0,0,0,0,0,0,7,76,80,-60,-45,22,10)
t 5 (1,0,0,0) (0,0,0,0,0,1,7,35,28,-2)
t 6 (1,0,0,0) (0,0,0,0,0,0,7,18,3,-4)
t 7 (0,0,0,0) (0,0,0,0,0,0,4,9,4)
t 8 (1,0,0,0) (0,0,0,0,0,0,1,4,-1)
t 9 (0,0,0,0) (0,0,0,0,0,0,0,1,1)

n   A_1 A_2 A_3 A_4 A_5 A_6 A_7 A_8 A_9
5   0 0 0 0 1 0 0 0 0
6   1 2 4 7 8 7 4 1 0
7   101 138 112 90 43 25 9 5 1
8   2049 1363 528 260 71 28 4 4 1
9   14681 5405 1153 446 69 24 0 4 0
10  66526 14943 1945 674 69 24 0 4 0
11  236283 33955 2881 940 69 24 0 4 0
12  717709 68037 3981 1258 69 24 0 4 0
16  24926832 551923 9901 2966 69 24 0 4 0
20  385283934 2492717 18285 5394 69 24 0 4 0
50  46266708894722 841030187 159705 46554 69 24 0 4 0
100 489909431858052972 59160284793 703405 205154 69 24 0 4 0
```

The two quadratic expressions and asymptotic leading coefficients follow by polynomial division and partial fractions (exact rational arithmetic). Polynomial parts in t=3,4 have degree at most eight, so the displayed formulas apply for every n≥9. The original classification's spectrum, small-order counts, and stable high-count classes independently agree.

### Reproduce

From the problem directory:
```sh
gzip -dc sims/catalogue21.cpp.gz > /tmp/catalogue21.cpp
g++ -std=c++17 -O3 /tmp/catalogue21.cpp -o /tmp/catalogue21
/tmp/catalogue21 > /tmp/catalogue21.txt
cmp /tmp/catalogue21.txt sims/catalogue33.txt
gzip -dc sims/counts21.py.gz > /tmp/counts21.py
python3 /tmp/counts21.py /tmp/catalogue21.txt
gzip -dc formal/Extension21.lean.gz > /tmp/Extension21.lean
lean --error=hasSorry -DwarningAsError=true /tmp/Extension21.lean
```
Compressed C++ blob `7f96e0bed0b25c7b7f240012c2dc0ecea44f58a4` (raw `0dcd5e9d5176456c18cb10ce3bb6b2bde8ff9f54`); compressed Python blob `12634e7a913c7c4eff218eb858d117f883c11456` (raw `9ec1820b88a5a474c189e8e5c46fbec76c46e3ed`). This counting companion is stronger than simply showing realizability of each t, but it does not count as another original solved question.
