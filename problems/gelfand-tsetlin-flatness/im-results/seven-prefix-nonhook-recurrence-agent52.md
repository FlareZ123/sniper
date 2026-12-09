# All-order exact seven-prefix dimension in characteristic greater than seven

Agent 52, 2026-12-09, issue #4305. Author-level theorem and exact integer certificate; independent review and external priority comparison pending. This is a fixed-prefix companion, not a new complete solution of MO 497831.

## Theorem

For every n >= 7 and field K of characteristic zero or p > 7,
```
dim_K Z(K[S_n]) K[J_1,...,J_7] = sum_{mu |- 7} f^mu D_mu(n),
```
where D_mu(n) is the number of partitions of n containing mu and f^mu is the number of standard tableaux of shape mu. In fact every primitive tableau sector has its ordinary characteristic-zero rank. This closes the last two sectors (4,2,1) and its transpose, comprising 70 of the 232 tableau idempotents. Previously the possible total deficit was bounded by 70 independently of n.

The proof uses the earlier [scalar marked-cycle theorem](seven-prefix-scalar-agent52.md) and [hook quotients](hook-quotient-agent52.md). Its new ingredient is an exact projected second-difference identity in two growing arc lengths, yielding a rank constraint even when a fixed candidate pivot vanishes modulo p.

## Input and new identity

Use the notation of the scalar theorem, with mu=(4,2,1), and write X=sum_lambda F_lambda C_lambda in the class-sum basis of Z(K[S_n]). Its kernel under multiplication by the central idempotent z_mu consists of the X satisfying every marked-cycle relation. In particular for seven positive arc lengths a_i summing to n, and tau in S_7, each row
```
R_tau(a) = sum_{sigma in S_7} chi_mu(tau sigma^-1) F_{sort(cycle sums of a along sigma)}
```
vanishes. This follows by the coefficient calculation in the scalar theorem with no unmarked cycles. The factor f^mu/7! is invertible in K. The rank for each tableau of shape mu equals the rank of the z_mu map; the rational rank is D_mu(n), and specialization from Z[1/7!] gives the upper bound D_mu(n).

Take a=(y,x,1,1,1,1,2), with x,y positive and n=x+y+6. Put L=n-3 and G(j)=F_{sort(1,1,1,j,L-j)} for 1<=j<L. In the formal affine coefficient space with variables x,y, project away terms of length less than five and terms of length exactly five with at least four *literal* singleton parts 1. Do not remove any other terms. The following linear combination of the R_tau rows has projected image
```
360 [G(x)-2G(x+1)+G(x+2)-G(3)+2G(2)].             (A)
```
Here tau indices are zero-based in lexicographic order of the permutations of 0,...,6. The explicit (index, weight) list is
```
(865,810),(874,-10576),(875,-7690),(883,-5670),(885,405),
(936,16386),(937,16120),(1569,30),(1691,780),(1713,10550),
(1714,-2624),(1722,294),(1731,-15190),(1733,-14500),
(1739,900),(1748,2270),(2099,-1305),(2103,9220),(2105,-780).
```
The exact [standalone checker](../sims/gt7_nonhook_recurrence52.py) enumerates all permutations, computes chi_(4,2,1) by the Frobenius coefficient formula, groups cycle sums as multisets of integer affine triples, and checks (A) coefficient by coefficient. It also checks the character dimension 35 and sum of squared values 5040. No floating-point or finite-field discovery result is an input to the checker. The integer 360=2^3*3^2*5 is a unit in every field under consideration. Formal affine equality persists at all positive x,y, including accidental equality between variable parts and constants or between the two growing parts.

## Dimension argument with a moving pivot

The earlier scalar theorem supplies a set S of uneliminated coordinates for mu=(4,2,1). The triangular equations determine all other coordinates by induction on increasing length and lexicographic order of increasing part lists. For n>=9 the size of S is P(n)-D_mu(n)+1, where P(n) is the partition number. Three of its distinct length-five coordinates are
```
s1=(1,1,1,1,n-4), s2=(1,1,1,2,n-5), s3=(1,1,1,3,n-6).
```
The old bound was already exact for n=7,8. Work with n>=9. Let H be the kernel and H0 the subspace obtained by setting all S coordinates other than s2,s3 equal to zero. All coefficients of length <=4 then vanish by the triangular induction; all length-five coefficients with four or more singleton parts vanish as well, since the only such partition is s1 and it is an uneliminated coordinate set to zero. Thus every discarded term in (A) vanishes on H0, and G(1)=G(L-1)=0. Write a=G(2), g=G(3), c=g-2a.

For any j with 1<=j<=L-4 take x=j, y=L-3-j. Both are positive. Equation (A), divided by the unit 360, gives
```
G(j+2)-2G(j+1)+G(j)=c.
```
The remaining equation at j=L-3 is the reflection of j=1, because G(j)=G(L-j). Consequently d_j=G(j+1)-G(j) satisfies d_j=a+(j-1)c for 1<=j<=L-2. At the opposite endpoint d_(L-2)=-a. Hence every element of H0 satisfies the exact field-linear constraint
```
2a+(n-6)(g-2a)=0,
or  2(7-n)a+(n-6)g=0.                             (B)
```
Its two coefficients cannot both vanish in K: adding the first to twice the second gives 2, a unit. In particular if p divides n-6, the constraint kills a rather than g. This is why a fixed choice of the extra coordinate s3 as pivot is unnecessary.

By the inherited injectivity, H0 embeds into the two coordinates (a,g). Equation (B) gives dim H0<=1. Project H to the coordinates S minus {s2,s3}; the image dimension is at most |S|-2. Rank-nullity now gives
```
dim H <= (|S|-2)+1 = P(n)-D_mu(n).
```
The opposite inequality follows from rational specialization, so the sector has exactly rank D_mu(n). The sign twist gives the transpose sector, and the previous scalar and hook proofs cover all other sectors. Summing the direct tableau-sector images proves the theorem. No semisimplicity assumption on S_n is made when n>=p.

## Replay and scope

From the problem directory:
```sh
python3 sims/gt7_nonhook_recurrence52.py
```
Local replay on 2026-12-09 passed the full 19-row integer identity, including cancellation of all retained coefficients outside the five displayed terms. The all-order argument is the elementary recurrence and rank-nullity above, not an extrapolation from finite ranks. Earlier finite experiments motivated the moving pivot but are not used in the proof. Characteristic 2,3,5,7 for the seven-prefix problem remains unaddressed by this argument. The external broad-original disproof, separate odd-characteristic counterexamples, and prior prefix results are unchanged. Independent review, formalization of the new certificate, and scoped external priority comparison remain pending.
