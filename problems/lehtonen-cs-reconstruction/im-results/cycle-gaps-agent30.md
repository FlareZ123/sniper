# Closed three-cycle boundary: gaps and rotated-carry necessity (A30)

Status: new analytic companion to [A81's exact equal-multiplicity decision](triple-equal-agent81.md) (blob ad1b56379728aec2b66fd65df28a59755ac52b50). Together with the marked-transposition theorems [ladder](marked-ladder-agent30.md) and [junction](marked-junction-agent30.md), this removes the remaining count-graph algorithm from the whole equal-multiplicity symmetric binary deck. No new original-problem count; independent review and external priority pending.

## 1. Closed test

Assume 2<=a<b, a does not divide b, and A81's two sharp unit-swap conditions U:
```
gcd(a+1,b)=gcd(b+1,a)=1,
s >= s_A=a-1+floor(b/(a+1)),     s >= P(b,a,s).
```
Here P is as defined by A81. Put A=b-a^2, B=ab-1, D=gcd(A,B). The three-cycle F(i+aj+bk)=G(ai+bj+k) aligns iff D divides a-1 and the following additional test passes.

If s>s_A, it passes automatically (A81). Otherwise write
```
b=(a+1)q+r,   1<=r<=a,   s=s_A=a+q-1,
k=a-q-1.
```
Under U, 1<=q<=a-1. In the nondivisible case k=0 is impossible. The exact boundary rule is:
* k=1 and r>=3: fail.
* k=2 and r>=4: pass iff r<=D.
* All remaining cases: pass.

This includes the exceptional nondivisible b=2a+1 with q=1: only a=3 fails, consistent with k=1,r=3. In the k=2,r>=4 case, D=gcd(a-1,r-5), so passing is equivalent to r=5 and a>=6. One may use the stated gcd form directly. If a divides b, the marked exchange already fails throughout the boundary s=s_A under U, so it is unnecessary to decide that separate cycle here for the whole deck.

## 2. Exact missing starts

Use A81's radix quotient on Z/BZ: the common minor factors through h(T) where T=ai+a^2 j+k; the left fibres identify interior T's modulo B, and the right fibres add precisely the undirected A-shift edges starting at t in
```
union_{j=1,...,s} [a^2*j,a^2*j+C] mod B,    C=(a+1)s-b.
```
Every assignment constant on the resulting components, with arbitrary endpoint values, defines an actual common minor and F,G. If D does not divide a-1, A81's modular witness gives failure. When D divides a-1, all D-classes are cycles under A-shift, and at most one missing directed start per class suffices for alignment. We prove that in the relevant nondivisible boundary this hole test is also necessary.

At s=s_A put P=a^2, write b=ha+e with 1<=e<=a-1, so B=hP+delta, delta=ae-1. Here C=P-1-r. The start intervals occupy residues 0,...,P-1-r within each of the consecutive P-blocks j=1,...,s, omitting the final r positions of each block. Also s>=a and b<=as by U. Since b is not divisible by a, h<=s-1. Every cyclic residue has its first lift t0 in [P,P+B-1], which comprises h full blocks j=1,...,h and a last partial block j=h+1 with residues [0,delta-1]. All these blocks are within j<=s. The partial block never contains a gap because delta<P-r (using e<=a-1 and r<=a).

Except when e=1,r=a, we have r<=delta<P-r. If a first lift is a gap position t0=(j+1)P-v, 1<=v<=r, then t0+B lies in block j+h+1 at residue delta-v, which is within [0,P-1-r]. Thus the second lift covers it iff j+h+1<=s; if not, all later lifts are beyond the occupied blocks. The exact holes are therefore
```
t=(J P-v) mod B,
s-h+1 <= J <= h+1,  1<=v<=r.                         (1)
```
Empty J-ranges mean no holes; distinct first lifts give distinct residues.

At this boundary q<=a-1 by A81 (its unit criterion implies a^2>=a q+2r). With k=a-q-1, we have
```
s=2a-2-k,    b=a^2-1-(a+1)k+r.
```
If r>=k+2 then h=a-k,e=r-k-1; if r<=k then h=a-k-1; r=k+1 is the excluded divisible case. The number of gap blocks in (1) is max(0,2h-s+1), namely max(0,3-k) or max(0,1-k), respectively. For k=0 and nondivisible r>=2, the smaller-fixed unit threshold gives P(b,a,s)=2a-1>s: indeed b-1-s=a(a-2)+r with r<=a/2 from a^2>=a q+2r. Thus k=0 is excluded. Generic holes occur only for k=1,r>=3 (two gap blocks), or k=2,r>=4 (one gap block). In these cases h=a-k and the J values are a-1,...,a-k+1.

The only nongeneric possibility e=1,r=a has q=1, b=2a+1, h=2,s=a. Since gcd(b+1,a)=1, a is odd and >=3. The first lift gaps are in blocks j=1,2. For v<a, a second lift covers the gap iff j+3<=a. For v=a the second lift remains in the gap at residue P-1 of block j+2; the third lift has residue a-2 in block j+5 and covers it iff j+5<=a. Consequently a>=7 has no holes. At a=5 exactly t=(2P-a) mod B and (3P-a) mod B are holes (45 and 16 modulo 54), one in each class modulo D=2. At a=3 the six holes are 4,5,6,15,16,17 modulo 20; D=2. This completes the exact hole count without enumerating the quotient graph.

## 3. Why two holes in one class really obstruct

We show that if the cycle comparison aligned for every common minor, every assignment h constant on its original A-shift components would have to be constant along *all* A-edges, including the missing ones. The critical new fact comes from the symmetry of the aligned function, not an assumed connectivity criterion.

If F=G, the common minor H(i,j,k)=F(i+aj+bk) is invariant under the cyclic rotation (i,j,k)->(k,i,j), since the comparison's right count is precisely that rotated tuple's left count. Conjugate the ordinary left carry (i,j,k)->(i-a,j+1,k), whenever legal, by cyclic rotation. This gives invariance under (i,j,k)->(i,j-a,k+1) when j>=a,k<s. The latter carry changes T by -(a^3-1). The lower T-values, obtained after the carry, are precisely
```
1 <= T <= R_0 = a^2(s-a)+(a+1)s = (a^2+a+1)s-a^3.
```
Indeed the lower j ranges from 0 to s-a, lower k from 1 to s, i from 0 to s. For each fixed j, ai+k fills [1,(a+1)s] since s>=a; these intervals at successive j overlap because their length exceeds a^2. The upper T-values are <= (a^2+a+1)s-1, so all both lower and upper are interior. Modulo B, a^3-1 is -aA. Thus alignment of every minor forces every such h to satisfy
```
h(t)=h(t-aA)    for every 1<=t<=R_0.                 (2)
```
At the boundary R_0=B-ar+q lies strictly between 0 and B.

Let t be a hole. If t,t+A (represented modulo B) both lie in [1,R_0] and z=t-aA is a nonhole, (2) transports both ends of the missing edge to the known edge at z, forcing h(t)=h(t+A). The same holds if z=t+aA is a nonhole with z,z+A both in [1,R_0], transporting in the reverse direction. We show that every relevant hole admits one of these repairs.

For generic k=1,2 put P=a^2, h=a-k, HP=hP, T_*=a-e, E_*=a T_*; then A=-(k-1)a-T_*, R_0=HP-k(a+1)-2. Here r=e+k+1<=a implies T_*>=k+1, and
```
(k+1)a <= E_* <= P-a,    T_*<=a-1.
```
For generic k=1, a>=4 (the only a=3 hole case is exceptional); for k=2, a>=5 (a=4 would give b=9 and violate gcd(b+1,a)=1). In both HP>=3P and P>=2a+4.

* For k=1 there is a high gap t=HP-v, 1<=v<=r, and a low gap t=E_*+1-v. Repair the high gap using z=t+aA=HP-v-E_*. The bounds above give 1<=z,z+A=z-T_*<=R_0, and E_*<z<HP-r. Hence z lies strictly between the two hole blocks and is a nonhole.
* Repair the k=1 low gap using z=t-aA=2E_*+1-v. We have 1<=t,t+A=t-T_*<=R_0 and E_*<z<HP-r, again a nonhole.
* For k=2 only the low gap t=E_*+1-v occurs. Take z=t-aA=P+2E_*+1-v. Then 1<=t,t+A=t-a-T_*<=R_0 and E_*<z<HP. It is not in the low gap and lies within [0,B).
These are ordinary integer inequalities, for example the lower bound in the third case is E_*+1-v-a-T_*>=3a+1-a-a-(a-1)=2; the other bounds follow by substituting the displayed extremes. They are also kernel-checked in [Lean](../sims/CycleGaps30.lean).

For the exceptional a=3, A=-2, B=20, R_0=12. The high holes t=15,16,17 repair with z=t+3A=9,10,11, with z+A in [1,12]; the low holes t=4,5,6 repair with z=t-3A=10,11,12, with t+A in [1,12]. The exceptional a=5 already has at most one hole per class, so needs no repair argument. (Its two holes also satisfy a repair direction.)

Thus whenever a relevant D-class has at least two holes, an arbitrary component-label assignment with different values on its separate paths cannot satisfy every repaired equality. Such an assignment is an actual common minor by A81's quotient, so at least one of its F,G must differ. Equivalently a Boolean witness can be obtained by labeling a disconnected component; if every such labeling aligned, (2) would force every missing adjacency, contradicting disconnection. The A-cycle length B/D exceeds 2 because D<=a-1 and b>a. Deleting two distinct starts in such a cycle disconnects it. This proves necessity of the hole criterion in the nontrivial cases, not just sufficiency.

## 4. Scalar rule

For generic k=1 the two gap blocks have J=a-1 and a. Their starts JP-v and (J+1)P-(v+1), for any 1<=v<r, are distinct modulo B and equal modulo D since D divides a-1 and P=1 modulo D. There are two holes in the same class, so fail.

For k=2 there is one block of r consecutive starts, so at most one per D-class iff r<=D. With D dividing a-1 it equals gcd(a-1,b-1): the former divides b-1 because D divides b-a^2, and any divisor of a-1,b-1 divides both A and B. At k=2, b-1 is r-5 modulo a-1, giving D=gcd(a-1,r-5). Thus r<=D is possible exactly when r=5 and a>=6.

All other generic cases have no holes. The exceptional a=3 fails and a>=5 pass; these agree with the rule in Section 1. Above s_A A81 already proved full coverage. The complete result follows.

## 5. Evidence and limits

[Exact Python diagnostic](../sims/cycle_closed30.py) compares the formula for holes to literal interval marking, checks each transport direction, and compares the closed criterion against A81's original residue-component plus all-count alignment test. For 2<=a<=32 and all boundary U-positive, nondivisible, D|(a-1) instances: **2,952 cases, 5,654 hole repairs, 262 cycle failures**, all checks pass. This finite sweep is not a premise.

[Lean](../sims/CycleGaps30.lean), Lean 4.36.0-rc2 with Std, checks transport-equality implication, all three generic repair interval bounds, gap-block arithmetic, and the generic delta bounds. The exact quotient and the rotated-carry coverage are analytic. No end-to-end formalization claimed. With the marked and unit tests, the whole deck now admits a graph-free arithmetic decision; a direct stock-threshold simplification of the near-multiple inequalities is the next natural step. No additional original-problem count.
