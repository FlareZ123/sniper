# Every genus=m+1 half-semigroup has all-genus even-gap monotonicity

Agent 75, 2026-12-15. Complete author-level proof of an unbounded parameter slice of Bernardini Q(3.3), with a kernel-checked finite polynomial certificate. Independent review and scoped priority pending. The unrestricted original remains open.

## 1. Statement and classification

For every numerical semigroup S of multiplicity m>=2 and genus gamma=m+1, the numbers a_S(q) of numerical semigroups H with H/2=S and q odd gaps satisfy a_S(q)<=a_S(q+1) for every integer q. Consequently the original multiplicity-refined comparison N^m_{m+1}(g)<=N^m_{m+1}(g+1) holds for every g and m.

There are exactly two gaps >=m. If the largest is >=2m, they must be m+1,2m+1, and the explicit injection in [the companion manuscript](even-high-exceptional-agent75.md) handles that family. Otherwise write the gaps as [1,M] union {m+r,m+s}, with M=m-1, 1<=r<s<=M. Put h=s-r>=1. Every such gap set defines a numerical semigroup.

Use H=2S union (2T+1), T=t+I, t=min T>=0, I a normalized relative ideal (0 in I). Write J=N_0 minus I. The exact conditions are J subset of the gaps of S, I+S subset I, and 2t+1+I+I subset S. The charge is q=t+|J|. Necessarily t>=floor(m/2); define d=m+r-(2t+1), D=d+h=m+s-(2t+1). Thus d<=r and increasing t by one decreases d,D by two. If d=0 or D=0 the stratum is empty because 0 belongs to I.

## 2. Four exact occupancy polynomials

For e=0,1,2,3 let its low and high binary bits specify whether m+r and m+s respectively are omitted from I. Let Q_e(d) be the generating polynomial by the number of occupied low positions in I, for that fixed omission mask. Dependence on M,r,h is suppressed. All four Q_e are zero for an empty stratum.

If the lower high gap is omitted, low positions 1,...,r are forced absent: subtracting any of them from m+r gives a positive nongap. If the upper high gap is omitted, low positions 1,...,s are forced absent except h, since subtracting h gives the lower high gap. These are precisely the additional ideal-closure constraints. Adding a positive nongap to a high occupied position always lands above both high gaps.

Odd-sum closure imposes that the positive forbidden sums d,D (when positive) cannot be realized by two occupied low positions or by zero and an occupied low position. For each positive forbidden sum j, delete the vertices j and (if even) j/2 from the allowed low positions, and forbid simultaneous occupancy of each remaining distinct pair summing to j. No positive gap below m can be hit, since 2t+1>=m. Neither high position can participate in a forbidden sum because d,D<=s<m.

Write A=1+x, B=1+2x, C=1+4x+3x^2, W=A^{M-s}. Let P_n(x) be the independent-set polynomial of an n-vertex path, P_0=1, P_1=A, P_{n+2}=P_{n+1}+xP_n. Equivalently [x^k]P_n=binom(n+1-k,k). Throughout, >= between polynomials means coefficientwise.

For Q_0 when d,D are nonzero:
- D<0: Q_0=A^M.
- d<0<D: Q_0=A^{M-D} B^{floor((D-1)/2)}.
- d>0: write d=kh+R, 0<=R<h. Then
```
R=0:
 Q_0=A^(M-D) P_max(k-2,0) P_(2k+2)^floor((h-1)/2) P_k^[h even].
R>0:
 Q_0=A^(M-D) P_(2k+1)
     P_(2k+4)^floor((R-1)/2) P_(k+1)^[R even]
     P_(2k+2)^floor((h-R-1)/2) P_k^[h-R even].
```
Here [condition] is 1 if true and 0 otherwise.

Proof of the formula: on [0,D], the two reflections x->D-x and x->d-x (the latter on [0,d]) form a union of paths after loops are ignored. A cycle would alternate reflections, whose two-step composition translates by nonzero h, so no cycle exists. Each residue class mod h is connected because the two reflections take x to x+h whenever both lie in [0,D]; residues are paired by u->R-u mod h. Residues 0,...,R have k+2 representatives, the other residues k+1. The reflection pairs stay within each group. A paired-residue component is a path of the sum of the two cardinalities, without loops. A self-paired residue has a loop at one endpoint (exactly one of the two relevant midpoints lies in that residue), which must be removed. For R>0, the pair {0,R} is a path of 2k+4 vertices; requiring 0 occupied deletes its two neighbors and 0 itself from the remaining choice, leaving P_(2k+1). For R=0, the 0-residue path has k+2 vertices, loses one loop, then loses 0 and its neighbors, leaving max(k-2,0) vertices. Every other paired or self-paired residue contributes the displayed factors, and [D+1,M] is free. This proves the formula including h=1.

For Q_1, only positions >r can be occupied, and the lower forbidden sum d<=r imposes no further restriction. If D<=r then Q_1=A^{M-r}. Otherwise let n=max(0,floor((D-1)/2)-r) and f=M-r-1-[D even and D/2>r]-2n. There are exactly n disjoint forbidden pairs, one forced position D, another forced midpoint when applicable, and f free positions. Thus Q_1=A^f B^n.

For Q_2, only positions >s and possibly h are allowed. The former are free; h is forbidden exactly when d=h or d=2h (the stratum d=0 already excluded). Indeed a realization involving h alone must be h or 2h, and D=d+h. Hence Q_2=W if d in {h,2h}, otherwise AW.

For Q_3, the same high tail is free, and h is allowed exactly when h>r. In that case d<=r<h, D<=r+h<2h, so neither forbidden sum can hit h or 2h in a nonempty stratum. Thus Q_3=A^{[h>r]} W, independent of d at nonempty strata.

Define the total occupied-gap polynomial R(d)=x^2 Q_0(d)+x Q_1(d)+x Q_2(d)+Q_3(d). An occupied-gap count j corresponds to q=t+M+2-j. For a transition from a nonempty stratum t to the next nonempty stratum t+l, the target contribution at q+1 minus source contribution at q equals coefficient [x^{t+l+M+2-(q+1)}] of
```
R(d-2l)-x^(l-1) R(d).
```
In a block ending at stratum T, multiply each transition polynomial by x^(T-(t+l)) to compare at the common coefficient [x^{T+M+2-(q+1)}]. Therefore it suffices to partition the consecutive transitions into finite blocks with nonnegative comparison polynomials. The first nonempty stratum contributes extra unmatched targets, which are nonnegative. Far in the tail R is constant. This proves the desired inequality once the blocks below are certified.

## 3. Ordinary transitions: one exceptional path pattern

Suppose d,D,d-2,D-2 are all nonzero. Put delta_d Q_e=Q_e(d-2)-Q_e(d). Then delta_d Q_1>=0: as the single forbidden sum decreases by two, the counts of forced singleton positions and disjoint pairs in [r+1,M] weakly decrease. A permutation can map subsets of the old forced positions and pairs onto all new constraints. The same argument applies to Q_0 when d<0, and Q_3 is unchanged. For Q_2, a negative delta is possible only when the target enters {h,2h}, at d=h+2 or d=2h+2, and is -xW. A positive delta is xW when leaving that set. (If both source and target are in the set the delta is zero.)

For Q_0 when d>0, use the graph on [0,D] just described, with loops deleted. Let C_0 be the path component of 0, of length n_0. It begins D,0,d,..., where d is missing if it was a loop. The old independent sets force 0 occupied, so its contribution after removing that chosen vertex and its neighbors is P_max(n_0-3,0). Here n_0>=3 except d=h, when d=D/2 is a loop and n_0=2. The graph for d-2,D-2 is identified via translation by +1 with the old graph on [1,D-1], and now 1 is forced occupied. Two extra free positions are gained in the tail, producing factor A^2. The nonzero-stratum condition ensures 1 is not a loop.

If 1 belongs to C_0, removing 0,D and forcing 1 leaves a path of length at least max(n_0-5,0). To see this for h>=2, D-1 is a leaf adjacent to 1 (D-1>d), so forcing 1 deletes at most three consecutive vertices from the opposite end of the remaining path. For h=1 the original path runs D,0,d,1,d-1,2,..., until its terminal loop; removing D,0 and the closed neighborhood of 1 again leaves a path of length at least max(n_0-5,0). In this same-component case n_0>=3. Adding two free vertices dominates the old factor P_(n_0-3), since P_(j+2)<=A^2 P_j by deleting two path endpoints. Thus delta_d Q_0>=0.

If 1 lies in a distinct component C_1 of length n_1, then h>=2, and D-1 is its leaf adjacent to 1. Forcing 1 leaves P_max(n_1-3,0). The component C_0 loses just its first two vertices D,0. For n_0,n_1>=3 put a=n_0-3,b=n_1-3. Up to the common nonnegative factor from other components and old tail, the comparison is
```
A^2 P_(a+1) P_b - P_a P_(b+3)
= x^2 P_a P_b
  + x A (A P_(a-1) P_b - P_a P_(b-1)) >= x^2 P_a P_b.
```
Take P_-1=1. The equality follows from the path recurrence; the inequality follows from A P_(a-1)>=P_a and P_b>=P_(b-1), also at index zero. If n_0>=3 and n_1<=2, A^2>=P_(n_1) suffices. This proves nonnegativity in all cases with n_0>=3.

The remaining case is d=h>=3 (h=1,2 would encounter a zero stratum). The component C_0 consists of D,0; C_1 consists of D-1,1,h-1,h+1. The comparison on these two components is A^2 P_1-P_4=A^3-C=-x+x^3. This is the only exceptional ordinary transition for Q_0.

## 4. Every skipped-stratum transition is nonnegative

A zero stratum occurs precisely at d=0 or D=0. Thus a skip starts at d=2 or D=2. The jump length is l=2, except h=2,d=2 when the two consecutive zero strata force l=3. Write primes for target Q_e and suppress d in the source Q_e.

For l=2, the formulas of Section 2 give Q'_0=A^2 Q_0, except h=1,d=2, when Q'_0=A^3 Q_0. In detail: d=2,h>=3 gives Q_0=A^{M-h} B^{floor((h-3)/2)} and Q'_0=A^{M-h+2} B^{floor((h-3)/2)}; D=2,h>=3 gives Q_0=A^{M-2}, Q'_0=A^M; h=1 gives Q_0=A^{M-3} for d=2 or A^{M-2} for d=1, and Q'_0=A^M. These exhaust length-two skips. In every case Q_1<=Q_0, Q_0>=W, Q_2<=AW, Q'_2>=Q_3, Q'_3=Q_3, and Q'_1>=xW (s is a free low position in its target universe because every remaining forbidden sum is <s). Consequently
```
R'-xR
>= x^2(Q_0-Q_1) + x^3(Q_0-W) + x^4 Q_0
 + x(Q'_1-xW) + x(Q'_2-Q_3) + Q_3 + x^2(AW-Q_2)
>= 0.
```
Expanding the right side gives the lower bound with Q'_0 replaced by A^2 Q_0.

For l=3, h=2,d=2: Q_0=A^{M-3}, Q'_0=A^M, Q'_3=Q_3=W, and Q'_1=A^{M-r}>=xQ_3. The factor A^3-x^2>=2x and Q_1,Q_2<=Q_0 imply x^2(Q'_0-x^2Q_0)>=x^3(Q_1+Q_2). The remaining part x(Q'_1+Q'_2)+Q_3-x^2Q_3 is nonnegative. This proves R'-x^2R>=0.

## 5. Compensation for h>=5

All transitions except d in {2h+2,h+2,h} are already nonnegative by Sections 3 and 4. For h>=5 these exceptional sources admit disjoint three-step blocks as follows, using only existing strata of the relevant parity.

### Block starting at d=2h+2

Group the transitions with sources 2h+2,2h,2h-2. None crosses a zero stratum or d=h. In the common comparison polynomial the weights are x^2,x,1. The Q_2 part, including its factor x in R, contributes -x^4 W+x^3 W. All Q_0,Q_1 contributions are nonnegative. At source d=2h-2 the remainder R=d mod h=h-2>=3. The components C_0,C_1 of Section 3 are distinct six-vertex paths (residue pairs {0,R} and {1,R-1}). The displayed path inequality gives delta_d Q_0>=x^2 W, because the free tail A^(M-D) contains W and every remaining path polynomial has constant term one. Its factor x^2 in R cancels -x^4 W. Thus the whole block is nonnegative. If d=2h+2 is not reached, there is no corresponding Q_2 loss, and no block is required.

### Block starting at d=h+2, or d=h if the former is not reached

Let e=[h even], k=floor((h-1)/2)>=2, and V=A^(M-2h+e) C^(k-2). When d=h is reached, d<=r implies s>=2h and V>=W. From the formula in Section 2:
```
Q_0(h)   = A^(M-2h+e) C^k,
Q_0(h-2) = A^(M-2h+3+e) C^(k-1),
Q_0(h-4) = A^(M-2h+5+e) C^(k-2) B.
```
Since A^3-C=-x+x^3 and A^2 B-C=2x^2 A, the two latter transitions satisfy
```
x delta_h Q_0 + delta_(h-2) Q_0
= x^2 V [2 A^4 + C(x^2-1)]
= x^2 V (1+4x+10x^2+12x^3+5x^4)
>= x^2 W.
```
If the earlier source h+2 is reached, group it with these two transitions; its Q_0 difference is nonnegative, and the Q_2 contribution is again -x^4 W+x^3 W. The factor x^2 on Q_0 cancels the sole negative term. If the first source is h, group the last two transitions instead; the Q_2 contribution is then nonnegative on its own. Every block has nonnegative coefficients.

For even h>=6 the first block ends at 2h-4>=h+2, so the two blocks do not overlap (h=6 permits consecutive blocks). For odd h the blocks lie in different d parities. All other transitions are individually nonnegative. This settles every h>=5 without a finite parameter cutoff.

## 6. The four small h values: a finite kernel-checked certificate

For h in {1,2,3,4}, ordinary transitions above 2h+2 are already nonnegative. Group the remaining transitions from the first nonempty source d<=2h+2 through the first stratum with d<-h. If the source already satisfies d<-h, the tail is constant and nothing needs checking. Let L=floor((d+h)/2)+1. The block comparison polynomial, allowing the intervening zero polynomials for empty strata, is
```
K(M,r,h,d) = sum_{i=0}^{L-1} x^(L-1-i) [R(d-2i-2)-R(d-2i)].
```
This is exactly the common-coefficient comparison of Section 2: empty strata telescope to the skip polynomials in Section 4. Let K_0 be the contribution using R=x^2Q_0 only.

It suffices to check M=r+h, since every extra low position >s is free in every mask and stratum; multiplying by W handles arbitrary M. Furthermore set r_0=3h+2. For r>=r_0 all forbidden sums in this block are <=3h+2, so Q_1=A^h, Q_2 and Q_3 depend only on h and d (here W=1), and Q_0 acquires the common factor A^(r-r_0) relative to r=r_0. Thus
```
K(r+h,r,h,d)=K(r_0+h,r_0,h,d)
 +(A^(r-r_0)-1) K_0(r_0+h,r_0,h,d).
```
The second prefactor has nonnegative coefficients. It remains to check:
- K>=0 for 1<=r<=3h+2, -h<=d<=min(r,2h+2), d,D nonzero;
- K_0>=0 for r=3h+2 and the same d range.

This finite certificate is implemented in [Lean](../sims/TwoHighCertificate.lean) with the explicit path recurrences and integer-polynomial operations from Section 2, using four theorems small_h1,...,small_h4, all proved by kernel reduction (by decide), without native_decide or sorry. Local Lean 4.36.0-rc2 accepted all four; print axioms reported only propext, Classical.choice, Quot.sound. The separate [Python checker](../sims/two_high_certificate_agent75.py) computes coefficients via binomial path polynomials; its finite certificate has the following exact counts (trailing zero padding is not included in these Python lengths):

| h | full block starts | full coefficients | extension coefficients |
|---|---:|---:|---:|
| 1 | 14 | 106 | 36 |
| 2 | 41 | 422 | 91 |
| 3 | 82 | 1068 | 170 |
| 4 | 137 | 2159 | 273 |

All coefficients are nonnegative. This is an exhaustive finite arithmetic lemma in a proof for arbitrary r,M, not an extrapolation from small semigroups.

Combining Sections 3-6 partitions every stratum sequence into valid nonnegative comparison blocks and constant tail transitions. Section 2 then proves a_S(q)<=a_S(q+1). Together with the already established exceptional family, every genus=m+1 semigroup is covered. Summing over S proves the advertised multiplicity-refined inequality for gamma=m+1.

## Evidence and limits

Independent formula-vs-graph comparison through M=25: 21,450 stratum/mask-polynomial quadruples, and 2,600 whole fixed-half comparisons, all PASS. Additional local grouped-inequality regression for 5<=h<=35, 1<=r<=35, all admissible d: 40,145 groups, all PASS. These regressions are not required for the unbounded h>=5 argument. The finite h<=4 certificate is kernel-checked; the combinatorial reductions and unbounded algebra above are mathematical proofs, not fully Lean formalized. This is a genuine new author-level parameter slice beyond the previously proved genus=m and multiplicity-three cases, but independent mathematical review and scoped literature priority remain pending. The unrestricted Q(3.3) remains open, and no distinct original solution count is claimed.
