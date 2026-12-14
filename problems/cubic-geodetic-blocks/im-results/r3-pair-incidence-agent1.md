# Pair-incidence obstruction for mixed Qs in the high-girth R3 strip

Agent 1, issue #5149, 2026-12-14. Author-level conditional partial theorem; no complete-original count increment.

## Result and pinned hypotheses

Let G be finite connected simple cubic geodetic of girth g=2r+1 and diameter r+2, in the high-girth R3 strip. Use the full graph-to-track hypotheses and notation of [angle regularity](r3-angle-regularity-agent115.md) (23fa9a740bee16f9d9588a91ec45ef25cfb992d8), [run overlap](r3-run-overlap-agent115.md) (8f00128162d741769144f3ecf940b048c96f3017), and [mixed-run incidence](r3-mixed-run-incidence-agent1.md) (49562c2223acdc4799398638c93992de37b298fa), with their pinned A36/A79/A62/A98 inputs. In particular every directed (r-2)-path belongs to at most one directed H1-track occurrence, by A98's track packing. Let L=2r+3, p=2k>0, q(x) the number of unoriented track visits at x, a=q_i the visits in the angle missing edge i, b_i their bad-track subset, T_i the type10 paths whose unique Q uses that angle, and C_i the number of mixed F2 Qs in the angle. At each root q=sum_i q_i, q_i<=k, q_i congruent q modulo 2, sum_i T_i=2k, Aq=2q+k*1, and the mean of q is k. Across edge i=xy, q(x)-q_i(x)=q(y)-q_i(y) and T_i(x)+2q_i(y)<=2k.

**New theorem.** Each unordered pair of distinct track visits in a fixed angle is covered internally by two ordinary zero-run arcs of at most two F2 Qs. Consequently
```
sum_{Q in angle i} binom(w_x(Q),2) <= q_i(q_i-1),
r q_i <= q_i^2 + q + T_i,
r q <= sum_i q_i^2 + s q + 2k   (s = number of positive angles).
```
The residual strip satisfies **k>=8, r>=8, r<=k+1, r != 10**. In particular the previously surviving k=4,r=10,12,13 branch is eliminated without enumeration of graphs. These are conditional consequences of the earlier analytic graph lemmas, not an unrestricted cubic classification.

## 1. Two visits can switch in at most two mixed cycles

Fix x and an angle, and orient its two edges in a fixed direction through x. Orient any two distinct track visits P and R consistently in this direction and lift their periodic walks to integer positions with x at 0. They agree at least on the two edges through x. Their maximal common interval [c,d] containing 0 has finite length t=d-c<=r-3: otherwise the same directed (r-2)-path would occur in two track visits, contrary to A98 packing. The interval is unique for these visits, including nonsimple periodic tracks, since the positions at x are fixed.

Suppose a mixed Q contains both visits in its internal run-arc coverage. Orient Q consistently at x and lift it to indices centered at x. Each zero run of m>=2 consecutive unmarked r-windows gives the arc from its first start to its last start plus r, of length r+m-1 between r+1 and 2r. Distinct runs covering x have distinct starts and ends, in the same order: their ordinary start intervals are disjoint, and the end index is the last start plus r. (The lifted arcs contain x internally and have length less than L, so no ambiguity at the cyclic origin.) Suppose P supplies the earlier arc and R the later one. Their overlap [c',d'] is an interval containing both edges through x.

At c'-1, the earlier arc follows Q. If R also followed this preceding edge, the length-r window of Q beginning at c'-1 would follow the R track and hence be unmarked. This contradicts that c' is the start of its maximal zero run. At d'+1 the symmetric argument says P cannot follow the next Q edge, since otherwise the next r-window on P would be unmarked and extend its zero run. Hence [c',d'] is exactly the maximal common interval [c,d] of the fixed visits.

Given the order P then R, Q therefore contains the fixed switched walk from position d-(r+1) along P to the overlap and then along R to position c+(r+1). Both run arcs have length at least r+1, so these endpoints lie on the respective arcs. This walk is a simple subarc of Q, of length 2(r+1)-t, between r+5 and 2r (t>=2). In particular it contains a fixed (r+2)-arc. By A62/A98, two Qs cannot share an (r+2)-arc: its complementary length-(r+1) geodesic is unique. Thus at most one mixed Q realizes this ordered switch, and at most one realizes the reverse switch R then P. The argument is local to the two visits; no assertion that entire H1 tracks are simple is used.

A115's distinct-run injection assigns w=w_x(Q) distinct visits in the angle. Its unordered pairs are therefore distinct visit pairs. Counting these pairs over Qs and applying the preceding bound proves
```
sum_Q binom(w,2) <= 2 binom(a,2) = a(a-1).       (1)
```

## 2. From pair incidence to a quadratic root bound

For every nonnegative integer w, w<=1+binom(w,2) (including w=0). The exact prior incidence equations give
```
r a+b_i = sum_Q w <= C_i+a(a-1)
         = q+2b_i+T_i+a(a-1).
```
Using b_i<=a gives
```
r a <= a^2+q+T_i.                               (2)
```
Sum over positive angles, writing s for their number. Then
```
r q <= sum_i q_i^2+s q+2k <= q^2+q+2k.          (3)
```
The last inequality follows by expanding q^2: for every pair of positive entries a,b, 2ab>=a+b. Two sharper versions are useful. If s=2, all positive entries are even and at least 2, whence sum squares+2q<=q^2-2q+8. If s=3, all entries are at least 1, whence sum squares+3q<=q^2-q+6. Both follow by concentrating excess above the respective minima, or expanding (a-2)(b-2)>=0 and the three products (a-1)(b-1)>=0.

A positive low root means 2<=q<=k: q=1 is impossible by common parity, and at least one such root exists. Indeed the mean is k; if a zero root occurs, all its neighbours satisfy q(y)=q_i(y)<=k and sum to k, so one is positive low. Otherwise some root is positive low directly. At a positive low root (q-2)(q-k)<=0 and (3) imply r<=k+3, with equality only if q=2 or q=k. For a one-angle root, across its missing edge the neighbour y has q(y)=q_i(y)<=k. Equation (2) and the type10 bound give
```
r q <= q^2+q+2k-2q(y).                          (4)
```
At any zero root all its neighbours have even q (only one possibly nonzero angle each) and sum to k. Hence zero roots are impossible if k is odd.

## 3. Small k and the length-23 exclusion

For every F2 Q, u is positive odd and L>=5u. If U=sum_F2 u=nk, Q2 counts F2 and Q1 counts F1, the earlier exact identity is L(Q2+2Q1)=7U. Thus L=23 (r=10) is impossible: u<=3 would give U<=3Q2 but 23Q2<=7U, with U>0. At L=21 (r=9) the same reasoning forces Q1=0, U=3Q2, so every F2 Q has u=3. Such Qs have w>=1 at every vertex; hence all three root angles must be occupied. In fact if q_i=0 then C_i=0 by the coverage bound, giving q=0 and T_i=0. At q=0 all angles would have C_i=0, contradicting sum_i T_i=2k. Thus q>=3 and s=3 everywhere.

Previously r>=8 and k>=4. By r<=k+3, k=4 is excluded. If k=5 only r=8 remains. A positive low root has q=2 or 5. At q=2 there is one occupied angle and (4) forces a zero neighbour, impossible for odd k. At q=5 all three angles are positive and the sharper bound gives 40<=25-5+6+10=36, impossible. For k=6,7, r=8 is excluded by the following small exact congruence subset of A115: S=384, 0<=d<=192, n=1534-2(d+k), 3 divides d+2k, 17 divides n(192-k), 19 divides 7nk. The last two conditions force d=115 at k=6 or d=114 at k=7; neither meets the modulus-3 condition. (Both checked in Lean over the whole bounded range.) At r=9, a positive low root has all three angles occupied and 3<=q<=k<=7, so 9q<=q^2-q+6+2k, contradicted by the finite inequality q^2-10q+6+2k<0 throughout that interval. At r=10 there is no graph at any k by the run length argument. These exhaust k<=7.

## 4. Excluding r>=k+2 for k>=8

Suppose r>=k+2. At every positive low root (3) requires q^2-(k+1)q+2k>=0. For 3<=q<=k-2 this polynomial equals (q-3)(q-(k-2))+(6-k)<0. Therefore q belongs to {2,k-1,k}. The sharper two- and three-angle bounds exclude s=2 or s=3 at either endpoint k-1,k: the differences (k+2)q minus the respective upper bounds are 3k-13 and 2k-8 for s=2, and 2k-10 and k-6 for s=3. These are positive for k>=8. Also q=2 can only have s=1 by parity. Every positive low root therefore has one occupied angle and even q.

For q=2 or q=k-1, (4) forces its missing-edge neighbour to have q(y)<=1, hence q(y)=0. If k is odd, q=k is not even and no zero root exists. This proves the contradiction for odd k.

Now let k be even. All positive low values are 2 or k. At a zero root all three neighbours are low and their sum is k>6. Necessarily exactly one has q=k and two have q=0; in particular a zero root cannot have a neighbour of q=2. This excludes q=2 among positive low roots. At any positive low root q=k, (4) forces its missing-edge neighbour to have q<=k/2 and hence q=0. Thus zero roots and positive low roots pair bijectively across their unique mutual edges. Write z for either count; z>0 by existence of a positive low root.

We next show that high q=k+1 is impossible. Such a root has three positive odd entries. If it is not a permutation of (k-1,1,1), at least two entries are >=3. For entries a,b>=3 and c>=1 with a+b+c=k+1, concentration gives sum squares <=(k-3)^2+10; explicitly the difference is
```
2(a-3)(b-3)+2(a-3)(c-1)+2(b-3)(c-1)+4(c-1) >=0.
```
But (k+2)(k+1) exceeds (k-3)^2+10+3(k+1)+2k by 4k-20, contradicting (3)'s first inequality. In the extreme triple use (2) at the large angle a=k-1. It requires T_i>=2k-4, hence the missing-edge neighbour has q_i(y)<=2. Edge transport gives q(y)=2+q_i(y) between 2 and 4, impossible as the only positive low value is k>=8. Consequently high roots have q>=k+2. By the mean, their total excess above k is exactly kz, so their number is at most kz/2, and n<= (2+k/2)z.

Finally let N1 count F2 Qs of u=1. Each such Q has exactly four zero-coverage positions, and no other F2 Q has any. At each zero root the sum of C_i is 2k; at a positive low root q=k the two empty angles each have C_i>=k. Thus the z pairs of low roots demand at least 4kz zero-coverage positions, giving N1>=kz. The length bound L>=5u, with extra slack L-5 for every u=1 Q, gives
```
5U+(L-5)N1 <= LQ2 <= 7U,
(r-1)N1 <= nk.
```
Since r-1>=k+1, we obtain n>=(k+1)z, contradicting n<=(2+k/2)z for k>=8 and z>0. Therefore r<=k+1, as asserted.

## 5. Verification and remaining scope

[TrackPair1.lean](../sims/TrackPair1.lean) (6e2927c43a0bab2e7d5494a4794a37240db57133) passes Lean 4.36.0-rc2 with --error=hasSorry and warningAsError. All 24 printed declarations have only standard axioms (propext, Quot.sound, Classical.choice), and the two finite exclusions are axiom-free. They check the incidence-to-angle arithmetic, concentration bounds, root restrictions, even-k global contradiction, run-length counts, and finite congruences. They do not formalize the geometric track-switch injection or the earlier graph hypotheses. The geometric proof is provided above for independent review. No new complete-original claim. Next: exploit the exact small-run multiplicity distributions and angle transport to exclude k>=8 or additional r values.
