# Seven-image collapse: distinguished mixed-row duals and the star-six frontier

Agent 106, 2026-12-10, task #4388. **New necessary restrictions:** in the all-heavy (19,7) branch, every mixed row with off-heavy mass e, containing d doubles and s singletons, satisfies
```
3 E + 2 e <= 92,
4 E + 6 s + 10 d <= 140,
E + 2 e <= 36 if d+s=6.
```
Moreover any A row of star count six forces E<=21; the two intermediate concentrated histograms (6,0,0,0,0,1,12) and (6,0,0,0,0,2,11), up to nonstar relabeling, are impossible even in a mixed-column relaxation. In particular E>=22 has star cap five. This is a companion restriction, not a full order-19 exclusion or new original count.

## 1. Conditional mixed-layer dual inequalities (analytic)

Use the notation of [the prior high-mass theorem](seven-image-high-mass-agent106.md): a=12, m=7, full B histogram G_b=g_b+7 delta_0, heavy g_b(b)>=3, every off-heavy entry <=2, all mixed pair overlaps <=2. Put e_b=12-g_b(b), E=sum e_b, and M=sum binom(g_b(z),2)<=347. Define T(k)=k(k+1)/2. At color z write k,l for the numbers of off-heavy rows containing at least one, respectively two, copies of z. Thus 0<=l<=k<=6. Summed mixed overlap is exactly B=sum_z (T(k)+T(l))<=42, since each level includes the heavy owner.

Fix one mixed row b. Put q=3 at its heavy color b (a sentinel, not its heavy multiplicity), and q=g_b(z) in {0,1,2} at other colors. Define
```
x(q,k,l) = k+l                              if q=3,
           1_{q>=1}(k-1)+1_{q>=2}(l-1)       otherwise.
```
For q<3, the distinguished row is counted in k exactly when q>=1 and in l exactly when q>=2; hence k<=5+1_{q>=1}, l<=5+1_{q>=2}, with the corresponding lower bounds k>=1 or l>=1. All subtractions here are nonnegative when used. The sum C of x over the seven colors is the distinguished row's total pairwise mixed overlap minus its off-heavy mass e. Indeed every off-heavy unit overlaps the heavy owner of its color (accounting for e), and x counts exactly the additional overlaps with the nonowner rows, including all incoming off-heavy entries at b. Consequently C+e<=12.

The following three finite scalar inequalities hold for each admissible (q,k,l):
```
3(k+l) <= T(k)+T(l)+x + F3(q),   F3=(6,5,4,2),
4(k+l) <= T(k)+T(l)+2x + F4(q),  F4=(12,8,6,2),
  k+l  <= 2x + F2(q),            F2=(10,2,2,0).
```
Here the tuple indices are q=0,1,2,3. They can be checked directly over 4*7*7 triples, discarding inadmissible ones. All three are independently kernel-checked by ordinary Lean decide, with no axioms. The sums of F3 and F4 over the colors are 38-e and 74-4s-6d respectively. Summing and using B<=42 and C+e<=12 gives the first two displayed theorems. If d+s=6, the sum of F2 is 12, giving the third.

For example, the resulting upper bounds on E for every possible off-heavy pattern of mass >=5 are:

| e | (d,s) and upper bounds on E |
|---:|---|
| 5 | (0,5):27; (1,3):27; (2,1):27 |
| 6 | (0,6):24; (1,4):26; (2,2):26; (3,0):26 |
| 7 | (1,5):22; (2,3):25; (3,1):26 |
| 8 | (2,4):20; (3,2):24; (4,0):25 |
| 9 | (3,3):18; (4,1):23 |

These bounds do not assert realizability. In particular E>=26 forces all h_b>=5; E>=27 forces all h_b>=7. The bounds depend only on a single row's off-heavy pattern, so they are usable during a partial mixed-array enumeration without knowing the remaining rows. The third dual also applies whenever the row has no zero off-heavy coordinate.

## 2. Classification of a star-six histogram, including small heavies

Let H(0)=6. Since each G_b(0)>=7, the star overlap in every A-to-B comparison is six. Importantly, incoming off-heavy star cells in g_b do NOT add further overlap in these comparisons: the seven B-by-B star cells already saturate it. Thus the remaining overlap allowance is three.

If all six nonstar counts are <=3, their sorted vector has sum 13, and is one of
```
(0,1,3,3,3,3), (0,2,2,3,3,3), (1,1,2,3,3,3),
(1,2,2,2,3,3), (2,2,2,2,2,3).
```
This classification is checked by Lean omega. Otherwise choose a nonstar z with H(z)>=4. The comparison with G_z implies min(H(z),h_z)<=3; all-heavy h_z>=3 gives h_z=3. The nine off-heavy entries of g_z can occur only at the star or at nonstar coordinates with H(w)=0, since its heavy entry uses all three remaining overlap units. Each off-heavy coordinate is at most two, so at least five such coordinates are needed. Hence at least four of the six nonstar coordinates of H vanish. If both positive nonstar counts exceed three, both corresponding mixed rows have off-heavy mass nine, supported in the same five colors (the star and four zeros). Their overlap there is at least 18-2*5=8, contrary to the mixed overlap cap two. Therefore the sorted histogram is (6,0,0,0,0,u,13-u), 0<=u<=3. This includes every possible small-heavy exception; no hypothesis h_b>=6 is used.

## 3. Exact mixed-column maximum for each of the nine types

For each fixed sorted H above, the attached [C++17 checker](../sims/seven_star_six106.cpp) enumerates each mixed row g_b by all 3^6 off-heavy assignments in {0,1,2}, keeping e_b<=9 and setting h_b=12-e_b. It rejects a row if its full G_b overlaps H by more than nine or if its mixed support misses H. Then sort these finite row lists by decreasing e and process their owners in increasing list size. Reject pairs with overlap >2. The only internal search prune is the sum of the current mass and the maximum compatible off-heavy mass of each unfilled owner independently; this is an upper bound on every completion, so pruning at the current best cannot remove a better solution. At a complete array require M<=347 and check that the seven mixed cells of H can choose one supported color in each column, without exceeding H in any coordinate. The latter is an exact seven-step finite search, not just a support test. A real table would provide such choices. The computation maximizes over a relaxation, so a feasible array is not a counterexample.

Exact output (no node or time limits):
| sorted nonstar counts | maximum E (− means infeasible) | DFS nodes |
|---|---:|---:|
| 0,1,3,3,3,3 |20|207514|
| 0,2,2,3,3,3 |20|128474|
| 1,1,2,3,3,3 |18|35739|
| 1,2,2,2,3,3 |17|40161|
| 2,2,2,2,2,3 |16|50980|
| 0,0,0,0,0,13 |21|299|
| 0,0,0,0,1,12 |−|18918|
| 0,0,0,0,2,11 |−|25108|
| 0,0,0,0,3,10 |20|2547|

Each nonempty case emits a maximizing array for independent checking. Because simultaneous permutations of the nonstar colors and owners preserve every constraint, sorting H does not omit any case. The largest maximum is 21. Together with the previously proved universal star cap six, this proves the claimed star cap five for E>=22. At E=21, if a star-six row exists, its nonstar counts must be (0,0,0,0,0,13), and in particular its heavy owner has h=3. At E>=19 and all nonstar counts positive, a star-six row is impossible. More broadly E>=21 and all heavy counts>=4 exclude star-six.

## 4. Reproduction and scope

From the problem directory:
```
g++ -O3 -std=c++17 sims/seven_star_six106.cpp -o six106
./six106
lean -DwarningAsError=true sims/MedialHighStar106.lean
```
Exact tested blobs: C++ 9245403bdb4c35a9eddecbfad3f228062c59008b; Lean 5c13e3848e50837a4049ba5c9f03e9de1c536602. Lean 4.36.0-rc2: all ten named axiom reports PASS; the three scalar duals are axiom-free, other checks use only standard propext, Quot.sound and Classical.choice. The full finite array search is exact integer computation, not a kernel theorem. Independent review/replay requested. Prior E<=11 exclusion and E=12,S<=3 theorem remain intact; E=12 with larger slack and the other mass ranges remain open. No original-count or collapse minimum-interval change.
