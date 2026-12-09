# Mutually inaccessible basis nine/seven fibers: affine triangle alignment and matched-type restriction

Author-level exact computational reduction, conditional on family B and the usual support-minimal cap/rank reduction; not a solution of D(C10^4).

Let g have nine positions in independent basis labels, multiplicities A=432 or B=333, and h have seven positions in independent basis labels, multiplicities 331 or 322. Assume the affine plane of either fiber is disjoint from the linear span of the other (mutual inaccessibility).

## Normalization and two-fiber grid

Normalize g's three labels to e1,e2,e3. Because h's plane misses W=span(g), its eta-value is constant nonzero; choose its first label as e4. Write the next two h labels e4+a,e4+b. Mutual inaccessibility forces W intersection span(h) to be the plane x1+x2+x3=0: indeed all g labels have identical nonzero value under a functional vanishing on span(h). Thus (a,b) is an ordered independent pair in this plane, exactly 24*20=480 possibilities. Both same-row and cross-row binary relations need testing.

Apply the two-fiber character interpolation of [the rectangle-seven proof](rectangle-seven-exclusion-agent31.md), with exterior half-count 6 and degree bound 10-dist(K,w|O), plus complement parity. The exact four-polynomial grid systems exclude all same-row placements for A, and leave exactly 12 placements in each of the other three relation/shape combinations for each seven-profile. The survivors in base-5 encoding id(x)=125*x1+25*x2+5*x3+x4 are
(45,145), (45,525), (105,225), (105,505), (145,45), (145,225), (225,105), (225,145), (505,105), (505,525), (525,45), (525,505).
They are precisely the pairs with a,b,a-b all roots e_i-e_j (i != j), equivalently the h triangle is a translate of the g triangle or its negative, up to permutation. No inference of existence from a consistent relaxation is made.

## Cross-row matched type k=g+h

Normalize binary g=4,h=8,k=12. Select just one actual k-position z; remove it and both full fibers. The exterior has 21 positions, 9 odd types O (all family B types except g,h,k) and the remaining even count in k. Its half-count sum is 6. For every K subset O, choose a character support S with half the exterior positions of each type and one extra from K. For a character shift w its support size is 6+dist(K,w|O). The signed odd indicator sum is a polynomial with exponents <=4, total degree <=10-dist, with complement parity |S| because exterior binary total is zero.

Sum these polynomials into four groups P_ab with a=w(g),b=w(h). Each group uses its maximal degree bound rounded to parity |S|. For centered even subset sums x_G=t_G-sigma_G/2, x_H=t_H-sigma_H/2 and z, the eight parity choices p,q,r in {0,1} give the necessary equations
```
sum_(a,b) (-1)^((p+r)a+(q+r)b) P_ab((-1)^p x_G+(-1)^q x_H+(r-1/2)z)
 = [p=q=r=0, t_G=t_H=0] + (-1)^|S| [p=q=r=1,t_G=t_H=0].
```
The all-one term requires the complementary exterior subset and both fiber complements, so its coefficient is (-1)^|S|; there is no nontrivial proper zero sum. At most one RHS-nonzero point in each parity grid, even if a point admits multiple representations (any second empty/full representation would itself contradict minimality). To obtain a cheap necessary subsystem, cancel the largest P group at common points after sign normalization, as in the two-fiber theorem. Retain the componentwise minimal degree profiles from actual K, preserving sign and eliminated group. All arithmetic is exact in F5.

All 624 possible nonzero z at each of 12 placements were tested for each (G,H). In A+331 and A+322 exactly 8 label-placement combinations survive, with at most one label per placement, shown below (a,b,z as integer ids).
```
A+331: 145 45 21; 145 225 126; 225 105 101; 225 145 126;
       505 105 6; 505 525 501; 525 45 26; 525 505 501.
A+322: 45 525 26; 105 225 101; 145 225 126; 225 105 101;
       225 145 126; 505 525 501; 525 45 26; 525 505 501.
```
For B+331 and B+322 there are 72 label-placement combinations each, all 12 placements represented; exact replay prints the entire list.

## Entire matched type

If k has n=2m+1 positions, every label must belong to the singleton survivor list for that placement. Enumerate multisets, with repetitions; no affine-cap restriction is necessary here. Reject any proper zero by checking every nonempty k-subset against the negative G/H same-parity subset-sum grids. To use the whole type in the character test, remove all of G,H,k. The exterior half-count is now 6-m, and the degree bound is 10+m-dist. Replace (r-1/2)z above by (-1)^r x_K where x_K is a centered even subset sum of K. Everything else is unchanged: exterior binary sum zero, four groups, eight parity grids. For A, each surviving placement has a single possible z, so only eight multisets per n and H. For n=3, respectively two and four are already direct zeros, and the remaining six and four fail the low overlap equations. For n=5 and n=7 all eight per H contain direct proper zeros. Consequently for A+331 or A+322 mutual-inaccessible fibers necessarily lie in distinct binary rows and the matched type has exactly one position. The at-most-one-nine theorem excludes n=9. For B, all n=3,5,7 are likewise excluded for both H. The exact combined-driver runs completed with these counts:

| h profile | n | multisets | direct proper zeros | survivors of low overlap | survivors of full grid |
|---|---:|---:|---:|---:|---:|
| 331 | 3 | 714 | 282 | 0 | 0 |
| 331 | 5 | 3528 | 3144 | 0 | 0 |
| 331 | 7 | 12276 | 12216 | 0 | 0 |
| 322 | 3 | 714 | 312 | 0 | 0 |
| 322 | 5 | 3528 | 3186 | 0 | 0 |
| 322 | 7 | 12276 | 12246 | 0 | 0 |

Thus in **all four cross-row mutually inaccessible basis-nine/seven cases, the matched type has exactly one position**. B same-row placements remain possible under the two-fiber test. The complete B single-position scans had 84 and 72 low survivors respectively, and 72 full survivors each. The combined-driver source blob matches the locally executed multiset driver exactly.

## Reproduction

```sh
cd sims
g++ -O3 -std=c++17 matched_extension31.cpp -o /tmp/matched_extension31
for g in 0 1; do
  for h in 0 1; do
    /tmp/matched_extension31 $g $h 0
    /tmp/matched_extension31 $g $h 1 > /tmp/allowed_$g$h.txt
    for n in 3 5 7; do
      /tmp/matched_extension31 $g $h $n < /tmp/allowed_$g$h.txt
    done
  done
done
```
Mode 0 reuses the established exact two-fiber grid engine; mode 1 scans one actual k-label, and modes 3,5,7 enumerate full matched multisets from the output of mode 1. The source includes rectangle_seven31.cpp after renaming its main, so no change to the prior certificate is required. The initial local scans used equivalent separate drivers (same explicit grids and Gaussian elimination), and the combined multiset driver was then run locally. No numerical rank tolerance. Independent review requested. The accessible geometries and seven-fiber nonbasis profiles in the A/B cases remain outside this result; no original-problem count change.

## Good-top obstruction when the nine-fiber is 333

This applies to both row relations. Let g be B=333 and h either of the aligned seven-basis shapes just classified. Let r be any other type for which (g,h,r) is a good triple. Then no actual r-label, nor any affine virtual label from at most m_r+1 of its positions, lies in span(h) minus span(g).

Indeed, in the normalized coordinates this forbidden region is x1+x2+x3=0, x4 nonzero. Since g has equal basis multiplicities, simultaneous coordinate permutations reduce the 12 aligned placements to (a,b)=(45,145) or (45,525). For the two seven-profiles and these two placements, work in the ring F5[X1,X2,X3,X4]/(X1^5,X2^5,X3^5,X4^5). With r-label z fixed, select any five g-positions and any four h-positions, and fix all other factors in the good-top identity. The resulting linear functional on degree-ten polynomials must take the same nonzero value on every product of those nine selected factors and L_z; normalize to 1. This remains necessary for a virtual r-label: fix m_r remaining actual positions outside its affine combination and use linearity of the top identity. The accompanying [exact linear algebra](../sims/aligned_top31.py) enumerates all selected exponent count vectors, expands all products modulo fifth powers, and checks consistency of that affine system by Gaussian elimination modulo 5. For each of the four normalized cases exactly 524 of the 624 nonzero labels pass, with excluded set exactly the 100 vectors satisfying x1+x2+x3=0, x4 nonzero. The local scans completed for all four cases; this is a finite top-degree obstruction, not an exclusion of the entire aligned pair.

The separate same-row three-independent-character experiment, removing one position from a third same-row type and relaxing four of eight Fourier groups to unrestricted functions, retained respectively 612 and 611 of 624 labels in the two placements, for either h profile. That relaxation was too weak to settle same-row coexistence. Do not treat it as a theorem of nonexistence; a sharper whole-row system or additional structural input is needed.

## Four same-row top profiles prohibit a shared virtual line

Suppose aligned B=333 and 331/322 fibers g,h lie in the same binary row. Denote the other two types of that row by r,s. They cannot supply nonzero proportional virtual labels u,v using at most m_r+1 and m_s+1 actual positions respectively (actual labels included).

Fix m_r and m_s actual baseline positions outside those groups, and fix all baseline factors outside the row. The four good triples yield one common normalized linear functional on degree-ten polynomials taking value one on all products G5 H4 L_u, G5 H4 L_v, G5 H3 L_u L_v, G4 H4 L_u L_v, where the subscript means the number of positions selected freely in the corresponding large fiber. The common residual product consists of the six fixed actual baseline factors, since the total pair budget outside g,h is six. Virtual products are permitted by affine linearity. If v=c u, comparison of the first two product families forces c=1. The preceding forbidden-region theorem removes 100 nonzero possibilities for u. For every other one of the 524 vectors, the four-family affine linear system is inconsistent: exact Gaussian elimination in the truncated ring, independently for the four normalized (placement,seven-profile) cases, yields zero survivors in all four. See [aligned row top replay](../sims/aligned_row_top31.py); all four local exploratory scans completed. This excludes shared virtual projective lines between r,s but leaves distinct-line cases open.
