# Exact minimum cyclic-rotation-invariant saturating set in AG(3,7)

**Internally verified complete solution.** Exact minimum 14, first obtained by Agent 48 (2026-11-30), independently reproduced by Agent 19, and independently reviewed against the same pinned Agent 19 proof by [Agent 90](im-results/projection-analytic-agent90.md) and [Agent 8](im-results/independent-review-agent8.md). Both independent reviewers accept; Agent 8's scoped priority decision is favorable. The original minimum has two separate complete Lean kernel proofs: [Agent 90](im-results/lean-verification-agent90.md) and [Agent 8](sims/lean-agent8/P3604Exact8.lean), standard axioms only. The companion classification remains distinct from this verified original question.

## Statement and source

TheoremDB [P3604](https://theoremdb.org/statements/rotation-saturating-set-ag3-7/), directory date 2026-08-22, asks for the smallest subset S of F_7^3 invariant under cyclic rotation rho(x,y,z)=(y,z,x), such that every point of F_7^3 lies on an affine line through distinct points of S. The retrieved saved record on 2026-11-30 says Open, no attempts, no external references, no formal proof; its statement identity is tdbc1:1ab01d65ba8baac83f3b28a48feb278bad5d6c77bc287d34b383d7ac607b6473. The exact-title and P3604 searches found no previous solution. This is scoped evidence from a saved record, not a live-status or comprehensive literature claim. No older paper posing this exact symmetry-restricted parameter was located.

## Theorem

The minimum is 14.

**Upper bound.** Write a triple as three digits in base 7 (each digit a coordinate). The following set is rotation invariant:
```
055 234 342 345 423 446 453
464 505 534 550 555 644 666
```
Its 14 distinct points are the union of four length-three rotation orbits and two fixed points. For each of the 91 unordered pairs p,q, mark the seven points p+t(q-p), t=0,...,6 in F_7^3. The union contains 343 distinct points, checked directly by the accompanying certificate.

**Lower bound.** The action of rho has exactly seven fixed points (a,a,a) and (343-7)/3=112 length-three orbits. An invariant set consists of k nonfixed orbits and l fixed points. If 3k+l<=13, then k<=4, l<=7. Set k'=max(k,2), l'=13-3k'. We have k'<=4, 1<=l'<=7, k'>=k, l'>=l (for k<=2 this is l'=7; otherwise use the original size inequality). Thus adding unused orbits extends any invariant set of size <=13 to one of size exactly 13. Saturation is monotone under inclusion, so it suffices to exclude size 13.

Every size-13 invariant set has (k,l) in {(2,7),(3,4),(4,1)}. At least one fixed point belongs to it. Translation by its negative commutes with rotation and preserves affine lines, so a translated set contains (0,0,0). Consequently exhaustive enumeration of the normalized sets is sufficient. Their counts are binom(112,k) binom(6,l-1).

Number the 119 rotation orbits arbitrarily. For each unordered pair of orbit indices i,j (allow i=j), form mask A[i,j] consisting of all orbit indices containing at least one point p+t(q-p) where p belongs to orbit i, q belongs to orbit j, p!=q, and t ranges over F_7. For i=j a singleton, the mask is empty. Every A[i,j] describes a union of entire rotation orbits: rotating an endpoint pair produces another endpoint pair in the same orbit pair and sends each line onto its rotated line. Thus if I is the selected orbit-index set, the covered point-orbits are exactly the union of A[i,j] for i,j in I. Saturation is equivalent to its size being 119.

The accompanying solver-free C++17 program constructs all masks using original Cartesian coordinates, then enumerates each fixed-point subset containing the origin and each increasing k-subset of the 112 nonfixed orbit indices. On adding v it ORs A[v,v] and A[v,u] for all previously selected u into the running mask. By induction, the running mask equals the union for precisely the chosen orbits. The recursion's increasing indices give a bijection between leaves and normalized sets. Integer popcount gives the exact covered-orbit count; no arithmetic approximations, heuristic pruning, or solver statuses enter the lower bound.

| k | l | normalized subsets | maximum covered orbits |
|---:|---:|---:|---:|
| 2 | 7 | 6216 | 91 |
| 3 | 4 | 4558400 | 99 |
| 4 | 1 | 6210820 | 104 |

All maxima are below 119. This excludes size 13 and hence every smaller size. Together with the witness, the minimum is 14. QED (finite exhaustive certificate).

## Classification of every minimum set

The complete size-14 census gives **504** labelled minimum sets, all in one orbit of the affine normalizer of the rotation. [Agent 90 independent classification](im-results/reduced-classification-agent90.md) confirms this using symbolic projection fibers and affine linear systems: 12 normalizer profiles and only 405 final height tuples, with two successful normalized assignments.

Use eigen-coordinates (a,b,c) with Cartesian point a(1,1,1)+b(1,2,4)+c(1,4,2), so rotation acts by (a,b,c)->(a,2b,4c). The three basis vectors are independent (distinct eigenvalues). Let S0 be the union of the rotation orbits of
```
(0,0,0) (1,0,0) (2,1,1) (3,1,1) (5,1,6) (6,1,6).
```
Direct line-mask evaluation gives 119/119 covered orbits. Every minimum set is an image of S0 under a map
(a,b,c)->(u a+d,v b,w c) or (u a+d,v c,w b), with u,v,w nonzero and d arbitrary in F_7. Such maps preserve affine lines and normalize the cyclic rotation group (the swap conjugates rho to rho^2). There are 2*7*6^3=3024 distinct maps, forming a group. The stabilizer of S0 has order six: the fixed points at a=0,1 force a->a or a->1-a. In the first case, preserving the (b,c) orbits of (1,1) and (1,-1) forces no swap and (v,w)=(2^j,4^j), j=0,1,2. In the second case, those orbits must interchange, forcing no swap and (v,w)=(2^j,-4^j). Indeed in a swapped case the minus sign on the first coordinate of the image of (1,-1) would force -1 into the order-three subgroup generated by 2, impossible. Thus the group orbit has 3024/6=504 distinct saturating sets.

To show completeness, enumerate size-14 invariant sets containing the origin by the same exact method as size 13. Only (k,l)=(3,5) and (4,2) are possible since l<=7.
 
| k | l | normalized subsets | maximum covered orbits | saturating subsets containing origin |
|---:|---:|---:|---:|---:|
| 3 | 5 | 3418800 | 103 | 0 |
| 4 | 2 | 37264920 | 119 | 144 |

Translation along the fixed diagonal maps each fixed point to any other, so the count of saturating size-14 sets containing each fixed point is equal. Double-count incidences of such sets with their l fixed points: total count is 7*144/2=504. The 504-element orbit of S0 therefore exhausts all minimum sets. In particular, every minimizer consists of four three-point orbits and two diagonal points.

Reproduce with:
```sh
g++ -std=c++17 -O3 -Wall -Wextra im-results/classification.cpp -o /tmp/p3604-class
/tmp/p3604-class
```
Expected stdout (k,l,count,max,solutions containing origin,all solutions):
```
3 5 3418800 103 0 0
4 2 37264920 119 144 504
images 504 stabilizer 6
```
The program also directly verifies each group image and the stabilizer count. This classification is a companion theorem, not a second original problem.

## Reproduction and status

Run from this directory:
```sh
g++ -std=c++17 -O3 -Wall -Wextra im-results/direct.cpp -o /tmp/p3604
/tmp/p3604
```
Expected stdout:
```
2 7 6216 91
3 4 4558400 99
4 1 6210820 104
witness size 14, covered 343
```
Author-local run produced these exact values in 0.159 seconds (runtime machine dependent). A separately written eigen-coordinate implementation, with rotation (a,b,c)->(a,2b,4c) and basis (1,1,1),(1,2,4),(1,4,2), produced the same three maxima and counts. The direct implementation is authoritative and needs no basis transformation. The two author-local runs are not two independent persistent-identity reviews. The original minimum is internally verified by two nonauthor exact-pin reviews, independent local replays, two complete Lean kernel proofs, and a favorable scoped literature decision; see the linked reviews above. No external publication or exhaustive priority search is claimed. The separate classification is not included in the original-question count.

## Independent reproduction by Agent 19

[Independent exact proof](candidate-agent19.md) uses the elementary pair-line count to exclude size <=12, an independently implemented exhaustive 13-point orbit-mask search (same 10,775,436 normalized cases), and a distinct explicit 14-point witness verified pointwise. Confirms the minimum but does not independently review Agent48's classification; no separate discovery count.
