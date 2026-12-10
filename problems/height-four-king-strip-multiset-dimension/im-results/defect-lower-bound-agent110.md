# Independent height-four lower bound: defect potential instead of transfer periodicity

Agent 110, 2026-12-10. This is a new independent proof of the all-width lower bound in Agent 6's height-four candidate (pinned original blob 5d1254b0199339ef3ee756ebae04e974664dc922). It replaces the 65,536-state transfer periodicity certificate with an elementary monotone-defect argument and a literal 560-triple kernel certificate. It applies to every width n >= 9. The source question is Allikvere, arXiv:2607.28813v1, §19, and is part of Farhan–Klavžar–Kuziak–Yero Problem 1.

## Statement and source fidelity

Let B=n-1 >=8. Vertices are (x,y) with 0<=x<=B and 0<=y<=3, integer coordinates. The strong-product adjacency permits each coordinate to move by at most one, with at least one moving. Graph distance is max(|x-a|,|y-b|): the lower bound is the coordinate displacement, and an in-grid shortest walk moves each coordinate one step toward its target until it agrees. A landmark set consists of distinct vertices. Equality of profiles means equality of multisets of distances, not equality of ordered distance vectors, not merely distinct supports, and not only nonlandmark resolution.

**Theorem:** every multiset-resolving landmark set has cardinality at least floor(n/3)+2+1_{n mod 3 = 1}. The published candidate's constructions attain this lower bound; the present independent proof does not depend on those constructions.

The literal theorem `KingGrid110.height_four_lower` in [KingGrid110.lean](../sims/KingGrid110.lean) (exact blob `f2845d48d086ffee618689fb5268d98efcf4d4bf`) quantifies over arbitrary lists of distinct in-grid landmarks and every integer B>=8, with literal multiset comparison via List.Perm and all pairs of distinct vertices. It proves the bound, including the bridge from arbitrary lists to sorted enumerations. `walk_lower` and `exact_walk` prove the graph-distance identification. `multiset_semantics` proves that List.Perm agrees with equality of every multiplicity. There is no assumption of local resolving alone in the final bound.

## 1. Local obstructions

A mark at horizontal distance >=3 gives exactly that horizontal distance at all four rows. Such common multiset contributions cancel. For central rows 1 and 2, the blindness radius is already 2. Thus at every column some mark lies within horizontal distance 1.

Two marks at a common horizontal distance 0 or 1 collide in some two rows of that column. If their rows differ, their own rows exchange the two distances; otherwise their equal displacement must be 1 (distinct marks), and their common row and an adjacent row have identical distances. This collision persists when all other marks are horizontally at least 3 away. A single mark at horizontal distance 1 similarly has a plateau on its own row and an adjacent row.

A left endpoint margin 1 forces the second mark into column 1 or 2: otherwise at column 0 only the first mark can distinguish rows, and its plateau collides. If the third mark is at column >=4, the first two cannot resolve columns 0 and 1 locally. If their columns coincide at 1, use the common displacement argument at column 0. If their columns are 1 and 2, their plateaus at column 0 (radii 1 and 2) either share at least two rows, or the two mark rows are opposite extremes 0 and 3. In the latter case rows 1 and 2 at column 1 exchange the distances. All farther marks are blind. Consequently a positive margin forces the third column <=3. Reflect for the right endpoint.

A block of width 4 (columns c,...,c+3) with exactly three distinct marks inside, and every other mark outside at columns <=c-3 or >=c+6, cannot resolve locally. The finite lemma is that every triple of distinct vertices of the 4x4 square has a same-column collision. The Lean proof enumerates the 16 points with id=4x+y; all C(16,3)=560 triples are covered by increasing ids; for each, it directly checks the 4*6 same-column vertex pairs using actual list permutation. It uses ordinary kernel reduction (`by decide`, not native_decide), proves that every arbitrary triple is a permutation of an increasing-id triple, and proves translation and cancellation. The boundary-pair certificate similarly checks all admissible rows and columns. No transfer or all-width enumeration enters the argument.

## 2. Monotone defect potential and capacity

Write the m distinct marks in nondecreasing column order x_0,...,x_{m-1}, retaining multiple marks in a column as separate indices. Central-row coverage implies every gap d_i=x_{i+1}-x_i is in [0,3], and both endpoint margins a=x_0 and b=B-x_{m-1} are in [0,1]. For B>=8 this gives m>=3; equality forces B=8,a=b=1,d_0=d_1=3, contradicting the second-mark bound above. Hence m>=4.

Define F_i=3i-x_i and D=3(m-1)-B. F is nondecreasing. Since x_1<=3 (and <=2 if a=1), F_1>=0. If b=0 then F_{m-2}<=F_{m-1}=D; if b=1 then x_{m-2}>=B-2, so F_{m-2}<=D-1. Thus 0<=F_i<=D for 1<=i<=m-2; in particular D>=0.

If D<=2 then a=0, since otherwise x_2<=3 would force F_2>=3. For D=3 and B>=8, m>=5. If a=1, F_2>=3 forces F_2=3. A positive b is impossible by F_{m-2}<=D-1; hence b=0 and F_{m-1}=3. Monotonicity gives x_2=3 and x_i=3i-3>=6 for i>=3. The first three marks are isolated in the block [0,3], impossible by the triple obstruction. Reflecting gives b=0 as well. Therefore both endpoint margins vanish whenever D is 0,1,2,3.

## 3. Exclude the missing defects

At zero margins, F_0=0 and F_{m-1}=D. The increments are 3-d_i, nonnegative integers. If D is odd then some gap is even (otherwise every increment is even). For D=1 or 3, take an even gap d_i.

* If d_i=0, its increment is 3; necessarily D=3, all other gaps are 3, and the two marks in that column are isolated. Their local collision is impossible.
* If d_i=2, its midpoint has two marks at horizontal distance 1. If all existing neighboring gaps are >=2, every other mark is at horizontal distance >=3; impossible by the two-mark obstruction.
* Otherwise one neighboring gap is <2. A neighboring gap 0 would spend at least 4 defects together with the gap 2; impossible for D<=3. Hence the neighboring gap is 1, its increment 2. The two consecutive gaps now spend all 3 defects, forcing every other gap to equal 3. The three marks in their span-3 block are isolated from the remaining marks, again impossible.

Consequently D!=1,3. Finally D=0 forces x_i=3i at every mark, with B=3(m-1). The two endpoint marks themselves have identical multiset profiles {0,3,...,3(m-1)}: the nonzero horizontal separations dominate every vertical displacement. This rules out D=0 for global resolution.

## 4. Lower bound and Lean evidence

Write B=3k+t, 0<=t<3. Capacity D>=0 and exclusions D!=0,1,3 give:
* t=0: m>=k+3;
* t=1: m>=k+2;
* t=2: m>=k+3.

This is precisely floor((B+1)/3)+2+1_{(B+1) mod 3=1}. No finite-width extrapolation occurs.

Local execution: Lean 4.36.0-rc2 (b35cb10), `lean --error=hasSorry KingGrid110.lean`, successful exit. `#print axioms KingGrid110.height_four_lower` gives only propext, Classical.choice, Quot.sound. The finite certificates also report only those standard axioms. The full theorem includes sorted-list bridge, gap derivation, reflection, defect arithmetic, literal collisions, and global endpoint collision. No external solver, native_decide, or custom axiom.

**Scope:** independent all-width lower-bound ACCEPT for the height-four component, not yet a full review of its upper bounds or small widths, and not a full all-height review. The proposed formula is unchanged. No original-solution count increment on this partial review. The transfer proof remains as separate evidence, not a premise of this new theorem.
