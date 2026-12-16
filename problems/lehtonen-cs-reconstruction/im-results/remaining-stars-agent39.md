# All remaining reciprocal stars at maximum weight four

Agent 39, 2026-12-12. Author-level symmetric weak reconstruction companions. Independent review and scoped external priority pending; no new original-problem count.

**Theorem.** For k>=7, every reciprocal star centered at any of 1,2,3,4, with at least two distinct leaves, and arbitrary diagonal stock of the unused weights, aligns iff it is visible, **except** center 2 with leaves 1,4. The latter is never aligned: every literal edge has y_i congruent to -x_i modulo 3 (the unused common weight 3, if present, is zero modulo 3). The distinct indicators of x_i=1 mod 3 and y_i=2 mod 3 give a fixed-pair counterexample. Its margin relation a=m+c is already a global shape obstruction.

Together with [center-four and nonunit stars](center4-stars-agent39.md), and the [maximum-three star theorem](all-alphabet-three-agent39.md) applied to a visible low-prefix substar, only the following cases need proof: center 1 with leaf sets 24, 34, 234; center 3 with leaves 14. We establish them here. The proofs concern fixed pairings, including any visible star whose shape has an obstruction from another pairing.

Write (m,a,b,c) for the left/right multiplicities of weights 1,2,3,4, T=m+2a, L=T+3b and N=L+4c. Actual visibility is m>=k-1, T>=2(k-1) when b>0, and L>=3(k-1). We use the slot-component, balanced subpair replacement and reciprocal edge propagation lemmas of the preceding star proofs. In particular removing a coordinate containing a complete balanced bundle leaves the restricted functions on k-1 letters; if that restricted pairing aligns, the original content aligns. Failure of visibility always gives an invisible content counterexample.

## 1. Center 1, leaves 2 and 4 (common threes allowed)

Here m=a+c, a,c>0, and all b threes are diagonal. The seven-letter shape theorem proves the fixed pairing at k=7 except possibly b=m>0. In that case reduce the common threes to the smallest positive stock with L>=18; T>=12 gives b0<=2<m. The retained subpair contains all occurring types. No other excluded shape is possible: a<m+c, c<m, m>a; if b=0,a=c then L=2m and visibility rules out m in {6,7}. Subpair replacement gives the base.

Induct on k>=8 for all these stars simultaneously. A zero coordinate is good by deletion. A coordinate 3 is good in all cases:
* If b>0, place a common three there, delete the letter, and apply induction (including b-1=0).
* If b=0,a>=2, reserve a reciprocal 1/2 pair and delete the letter. Unit stock drops one and L drops three, preserving visibility.
* If b=0,a=1, c>=k-2>=6. A coordinate 5 is good by reserving a reciprocal 1/4 pair (the low stock drops one). At coordinate 3 reserve a source two and a source unit with target four, giving target count 5. Their removal leaves a visible residual shape on k-1 letters (no threes). Hence 3 is good also here.

Whenever c>=2 a coordinate 5 is good by the same 1/4-pair removal, with or without common threes.

### 1.1 Literal two-unit transfers

At recipient p>=2 reserve one source (2,1) slot, and at donor q>=4 reserve a (4,1) slot. If these reservations extend to a literal source assignment, exchange the two slots: the target content is unchanged, and the source count changes p->p+2,q->q-2. This is a path on the left shore, and preserves alignment of the source contents.

Let C=sum_i floor(x_i/4) for the original profile. Visibility gives C>=c. After the reservation the four-capacity is
```
Q=C-1-[x_p mod 4 < 2].
```
So the remaining c-1 fours fit iff Q>=c-1. If C=c and the recipient residue is 0 or 1, the donor residue must be 2 or 3: otherwise the intended new content would have four-capacity c-1, contradicting visibility. Moreover the sum of remainders is L>=3(k-1), so at least k-3 labels have remainder 3. Choose a third such label r, distinct from p,q. First transfer q->r; this makes C increase by one. Then transfer r->p. The four-capacity condition holds for both steps. We will apply these two reservations only when they extend to literal assignments, or prove that the profile already aligns.

If b=0, after placing the fours, the remaining twos and m units always fit: the number of odd capacities is at most m since m>=k-1 and parity excludes k odds when m=k-1. If b>0 and T>=2(k-1)+2, the residual smaller-weight stock is visible on k letters, since one two was removed and no units or threes were removed. Thus in either case the two-unit transfer (possibly by relay) is universal between active counts p>=2,q>=4.

### 1.2 Sharp residual three-packing lemma at T=2(k-1) or 2(k-1)+1

Now suppose b>0 and T=2k-2 or 2k-1. The identities m=a+c and T=m+2a give a<=floor(k/2), c>=k-1-floor(k/2)>=3. Thus c'=c-1>=2. Also b>=2, and b>=3 when T=2k-2.

Let w denote the capacities after reserving the two and four for a transfer, assume Q=sum floor(w_i/4)>=c', and put T'=T-2. We need to place c' fours followed by b threes, after which the m units and a-1 twos always fit by parity as above. Write D=Q-c'. A placement of fours is an integer vector n_i in [0,floor(w_i/4)] with sum c'. Let R_i=w_i-4n_i. If the threes do not fit, the sum of the residues R_i mod 3 is at least T'+3. Since T'=2k-4 or 2k-3, and the residue sum is congruent to T' modulo 3 and at most 2k, the failing pattern is exactly:
* T'=2k-4: one residue 1, every other residue 2;
* T'=2k-3: every residue 2.

Suppose **every** placement of the fours fails. D cannot be zero: in that case every residual capacity is a residue modulo 4 in [0,3], hence the failing modulo-three pattern would give total residual mass <=2k, whereas its mass is T'+3b>2k.

Moving one assigned four from a donor bin to a distinct bin with slack increases the first residual by four and decreases the second by four. If the donor had residue 2, this lowers the residue sum by three, and gives a successful placement (both possible recipient residues are 1 or 2). Thus in every failing placement any allowed transfer must have the unique residue-1 bin as donor.

If at least three bins have positive four-capacity, choose a placement with an assigned four at each of two of them and slack at a third. This is possible since c'>=2,D>=1. At least one donor has residue 2, contradiction. If exactly two bins have positive capacity, the first bin's feasible occupancies form an integer interval of length min(C1,C2,c',D)+1, where C1,C2 are the two capacities. If length >=3, an interior placement permits transfers in both directions, one with residue-2 donor, contradiction. Hence length=2, and necessarily T'=2k-4 (otherwise either transfer succeeds). If D=1, the two states have their single slack unit in opposite bins. For both to fail, the fully filled bin must have residue 1 in each state. Therefore the two original residues modulo 4 are both 1 and every zero-capacity bin is exactly 2. Total residual low mass is then 2k-2+4=2k+2, forcing b=2, contrary to b>=3. Otherwise one positive bin has capacity 1. In its full state it can transfer its one four to the other bin; it must have residue 1, so that bin's original capacity w_i is exactly 5. Every zero-capacity bin is exactly 2.

We have proved the following exhaustive failure classification (not a computational cutoff):
* Exactly one bin has positive four-capacity, and all other w_i are 1 or 2, at most one being 1.
* Exactly two bins have positive four-capacity, one of the capacities w_i is exactly 5 and all zero-capacity bins have w_j=2.

### 1.3 Repairs in the tight regime

At these tight stocks c>=3, hence 5 is a good coordinate. Coordinate 7 is good as well. Choose a recipient p distinct from a coordinate q=7 with p>=2 and satisfying the four-capacity criterion for a transfer. If C>c any active recipient works; if C=c choose another residue-3 label, which exists by the remainder bound. Another active label exists even in the first case, since N>=3(k-1)+4c>k+6. After reserving 4 at q its residual capacity is exactly 3, which cannot receive a four and has modulo-three residue 0. Thus the threes fit regardless of the four placement, and q becomes 5.

We now show that, in a nonaligned full-support component, a transfer into any recipient p>=6 (donor q>=4) is available, possibly by a relay. If its direct reservation has adequate four-capacity but all four placements fail three-packing, apply Section 1.2. The recipient w_p=x_p-2>=4 is a positive-capacity bin.

In the one-bin case, all other w_i are 1 or 2; hence x_q=5 or 6. The former is good. At x_q=6 instead reserve a four and two units at q. If a>=2 choose both units with target 2, giving target count 5; if a=1 choose targets 2 and 4, giving 7. Both are good. To extend this reservation, put all other fours and all threes at p. The remaining capacity there is T-2-sum_{i not p,q} x_i>=0 since all those coordinates are at most 2. Their capacities and the remaining reservoir have at most two odd entries. The m-2>=k-3 units and all twos therefore fit.

In the two-bin case, a bin with w_i=5 is either the recipient (x_p=7, good), an untouched label (x_i=5, good), or the donor (x_q=9). In the last case the other positive bin is p and all untouched coordinates are 2. Reserve at q a four, a common three and a two; their target mass is 1+3+1=5. Put the remaining fours and threes at p. Its remaining capacity is again T-2-sum_{i not p,q} x_i>=0. Units and twos fit by parity. Thus every failed three-packing reservation proves the original profile good.

For a four-capacity failure, choose the residue-3 relay label r from Section 1.1. In a nonaligned component x_r cannot be 3 or 7, so x_r>=11. First transfer q->r, using the preceding direct-reservation argument (recipient >=6). Unless it already proves alignment this increases C by one. Now transfer r->p, using the same argument. Both steps are literal or already prove alignment. This proves the claimed transfer property in the tight regime.

### 1.4 Concentration and parity repair

Assume a full-support profile is not aligned. Concentrate every active count (>=2) except a chosen largest reservoir by transfers of two into that reservoir, down to 2 or 3. In the tight regime the reservoir is >=6: c>=k-1-floor(k/2) gives N>=3(k-1)+4c>4k for k>=8, so the largest count is >=5, and 5 is good. All transferred profiles remain in the same component. Any active odd nonreservoir count would reach 3, which is good. Thus the only possible normalized profiles have s singleton counts, h=k-1-s counts 2, and one reservoir
```
R=N-s-2h = 4c+3b+T-s-2h.
```

At a singleton reserve one source unit with target 2, and at R reserve two opposite-unit slots, whose total target weight is also 2. Choose two fours if c>=2 (source mass beta=8), or one four and one two if c=1 (beta=6). These reservations extend: put all remaining fours and threes at R, leaving residual capacity T-s-2h, less an extra 2 in the c=1 case. This is nonnegative, since T>=2(k-1) and if c=1 then T=3a+1>=3k-5 (m=a+1>=k-1), giving T>=2(k-1)+2. When b=0 use the stronger T=L>=3(k-1). After reserving the unit, m-1>=k-2 units remain, and the number of odd residual capacities is at most s<=k-1. Parity excludes k-1 odds if m-1=k-2. Thus all slots fit. Exchanging the equal-target bundles promotes the singleton to beta, while R decreases by beta-1 and stays >=2 (use the displayed bound for R, including 3b if b>0).

Concentrate again; in a nonaligned component this decreases the singleton count, without creating any new singleton. Iterate to s=0. Now reserve the same unit at any nonreservoir count 2 and the same donor bundle at R. All other nonreservoir capacities are even, and at most two residual capacities are odd, so the same packing works. The chosen count becomes beta+1, an odd active count >=7. In the high-slack or no-three regimes the universal transfers reduce it to 3. In the tight regime R>=4c+3b>=18 before the swap; c>=3 and beta=8, so R afterwards is >=11, strictly larger than the new count 9. Transfer into R to reach 3, unless an intermediate repair already proves alignment. Either way a good profile is reached, contradiction. This completes the center-one star with leaves 2,4.

## 2. Center 1 with leaves 3,4 or 2,3,4

Here m=b+c (common twos a>=0), or m=a+b+c (all three leaves positive). The seven-letter base follows from its exact shape theorem: in the first case a=m+c is the only possible excluded equality; reduce a to the smallest positive stock satisfying T>=12,L>=18, at most 5<m+c. In the second case all three leaf stocks are less than m and no obstruction holds. Retained subpairs contain all types.

For k>=8 use induction. Zero coordinates are good. There is a balanced removable pair with mass h in {3,4,5}:
* c>=2: h=5, remove one 1/4 pair, m,T,L drop one.
* c=1, leaves 3,4: b=m-1>=k-2, so h=4 (1/3) is allowed, as L>=4k-7>=3(k-1)+1 and T drops one.
* c=1, leaves 2,3,4: L=3m+b-2. If b>=2 and L>=3(k-1)+1, remove 1/3. Otherwise b=1 or b=2,m=k-1; in both cases a>=2 and T>=2(k-1)+1 (k>=8). Remove 1/2 (h=3); T drops three and L drops three.

In every case all leaf stocks stay positive and residual visibility on k-1 letters follows.

Source slots of weights 3 and 4 both have target 1, so exchanging them yields a transfer of one between active counts p>=3,q>=4. The reserved four-capacity is C-1-[x_p mod 4<3]. If C=c and p residue is smaller than 3, the donor cannot have residue 0 (otherwise the new content violates visibility). Relay through a third residue-3 label, as in Section 1.1: C increases by one after the first step, and the second is valid. After reserving the three and four, the smaller-weight stock is visible on k letters (T and m unchanged). Thus these transfers are universal.

If at least two active counts exist, the active mass can be redistributed to obtain a coordinate h, keeping every active coordinate >=3. Indeed the largest possible reservoir, after reducing the other active counts to 3, is at least N-3k+3. This is >=h: for leaves 3,4, N>=4k-3; for all three leaves, N=3m+b+2c is >=3k if h=3, >=3k+1 if h=4, and >=3k+2 if h=5. The corresponding coordinate h is good.

There must be an active count since N>2k. If exactly one exists, all other full-support coordinates are 1 or 2. A singleton can be assigned a source unit with target 3 or 4: removing that unit leaves a visible residual shape on k-1 letters. The target count becomes active and another active coordinate must exist since N>2(k-1)+8. If there are no singletons, all other counts are 2. Choose one such label and reserve two units there. Pack all fours and threes at the sole large coordinate. Its remaining capacity is T-2(k-1)>=0, and the remaining other capacities are 2; at most one is odd. The m-2>=k-3 units and twos fit. The chosen coordinate on the target becomes a sum of two unit partners, between 4 and 8. Again another active coordinate exists by the total mass bound (for all three leaves N>=3k>2k+6 at k>=8). The preceding redistribution then gives alignment. This proves both star types.

## 3. Center 3, leaves 1,4, common twos allowed

Now b=m+c, m,c>0, a>=0 common twos. The seven-letter base has only the possible equality a=m+c (also covering c=m,a=b). Reduce a if necessary to the smallest positive value with T>=12, at most 3. The four-visibility inequality has ample slack because b>=7. Replacement proves the base.

For k>=8, zero coordinates align by deletion. Coordinate 4 is good by reserving one reciprocal 1/3 pair and deleting its label: m and T drop one, L drops four, but L>=2(k-1)+3(m+c)>=5k-2 leaves more than enough slack. The residual still has both leaves. Coordinate 3 is good by reserving a source three whose target is 4. Every full-support profile has some coordinate >=3 since N>2k.

We show every scalar x>=3 reaches 3 or 4 by a sequence of literal edges. In each reservation the omitted slots can fill the other coordinates by residual visibility on k-1 letters.

For x=4q+r<=4c+3, reserve q source fours (all target 3), and low remainder r: one unit if r=1 (target 3), one common two if r=2,a>0 (target 2), two units if r=2,a=0 (target 6), one source three with target 1 if r=3. Thus
```
y=3q+off(r), off = (0,3,2 or 6,1).
```
Residual visibility follows immediately from the prefix losses; when a=0, m>=2(k-1) permits the two-unit removal.

For small scalars the following alternative reservations avoid nondecreasing transitions. The notation j*3 means j source threes with target 1, unless explicitly specified. A source four has target 3, a source unit target 3, common two target 2.
```
a>0:
x=5: 3+2 ->3
x=6: two threes with targets 1,4 ->5
x=7: 4+3 ->4
x=8: 2*3+2 ->4
x=9: 3*3 ->3

a=0:
x=5: 3+1+1 ->7
x=6: two threes with targets 1,4 ->5
x=7: 4+3 ->4
x=8: 4+3+1 ->7
x=9: 3*3 ->3
x=10: 4+2*3 ->5
x=11: 4+2*3+1 ->8
x=12: 4*3 ->4
x=13: 4+3*3 ->6
x=14: 4+3*3+1 ->9
x=15: 5*3 ->5
x=16: 4+4*3 ->7
x=17: 4+4*3+1 ->10
x=18: 6*3 ->6
```
These use at most six threes with target 1 (m>=7), at most one with target 4, and at most one source four. The mass below four removed is <=18, within the slack L-3(k-2)>=2k+4>=20. At most one common two and no unit is removed when a>0; when a=0 the loss of at most two units is permitted by m>=2(k-1). All residual visibility inequalities hold. Beyond these tables the standard scalar transition strictly decreases x while keeping y>=3 (x>=10 if a>0, x>=19 if a=0).

If 4c+3<x<=4c+3b+2, put all c fours and h=floor((x-4c)/3) threes at the selected coordinate, plus low remainder r=x-4c-3h in {0,1,2}, handled as above. Here 1<=h<=b. The residual shape has no fours and is visible on k-1 labels, regardless of the number of threes reserved. Choose as many source threes of target 1 as possible, so j=max(0,h-m) of them have target 4. Then
```
y=3c+h+3j+off(r);
x-y=c+2h-3j+r-off(r).
```
This is positive when h>m, since h<=m+c gives x-y>=2m-4>0. When h<=m, positivity is immediate except possibly a=0,r=2,c+2h<=4; those x=9 or 13 are already in the table. Also y>=4. For all scalars above the small tables this is strict descent.

Finally, if x>4c+3b+2, place all fours and threes at the selected coordinate and pack the lower shape at all labels. It is visible on k letters. If all slots outside the selected coordinate are common twos, exchange one such two with two units at the selected coordinate. There is then an outside cross unit and every outside slot changes weight nonnegatively, with at least one strict increase. Hence the selected target count strictly decreases and is at least the target mass m+7c of the high slots. Repeat until the previous range is reached.

The tables and strict descent establish alignment of every content, completing this star.

## 4. Consequence and remaining scope

All reciprocal stars on subsets of the four weights are now classified for k>=7, including sparse mixed stocks and the modular exception stated at the start. The cases centered at 2 or 3 with a low-prefix substar on 1,2,3 use that visible aligned subpair and the center-diagonal merger lemma. The cases without any weight 4 were already covered by the maximum-three result. The only unresolved rank-one archetypes are the two-versus-two transports (three splits of {1,2,3,4}); every simple swap was classified in the preceding results or has an ordinary modular obstruction. Rank-two multiple-relation systems need separate proofs. No assertion of the full maximum-four shape theorem or new original solution count is made. The arguments above use exact previously checked k=7 bases, not extrapolation.
