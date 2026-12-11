# Marked exchange away from multiples: the mixed-step junction theorem (A30)

Status: new analytic companion, continuing [the near-multiple ladder theorem](marked-ladder-agent30.md) (blob 2b8179d411bf2546eeb31f5706c448d7654ff77d) and [A81's equal-multiplicity classification](triple-equal-agent81.md) (ad1b56379728aec2b66fd65df28a59755ac52b50). It closes the remaining marked-transposition parameter range analytically. It does not by itself settle the three-cycle or count another original problem.

## Theorem and consequence

Let 2<=a<b, a<=s<=2a-2, b<=as, put s=a+g, and suppose
```
s >= a-1+floor(b/(a+1)).
```
These conditions hold in the nontrivial range of A81's two unit-swap tests U. Write b=ha+e with 0<e<a. If
```
min(e,a-e) > g+1,
```
then the marked exchange F(i+aj+bk)=G(i+bj+ak) for 0<=i,j,k<=s forces F=G (for every codomain).

**Complete marked-transposition decision under U.** For s>=2a-1, always align by A81. For a|b and s<2a-1, fail by A81's exact residue witness. For a<=s<=2a-2 and a nonzero signed remainder e of absolute value <=g+1, use the three scalar inequalities of the near-multiple theorem. In the remaining range alignment is automatic by the present theorem. Hence the marked-transposition decision no longer needs any count-graph or range-DSU computation. The whole equal-multiplicity deck still requires the unit and three-cycle tests.

## 1. Good rows, middle rows, and endpoints of a hypothetical obstruction

Use the tuple graph and row decomposition of the near-multiple theorem, without its signed-remainder restriction. For fixed u=i+a(j+k) modulo d=b-a, choose an integer row v with u=u_*+dv. Let i_v be the least residue modulo a, and t_v=(u-i_v)/a. Good rows i_v<=g have at most two totals t_v,t_v-1, and all their existing tuples form one swap-invariant component (if only one total is legal, it is 0 or 2s). Middle rows g<i_v<a have only i=i_v and j+k=t_v. Every same-left or same-right edge can be subdivided into edges within a row or between consecutive rows, since the permissible k's or j's of that fibre form an interval.

For any consecutive rows, i_{v+1}-i_v is either e (no wrap) or e-a (wrap). Correspondingly
```
t_{v+1}-t_v = h-1 or h.
```
Call the step parameter A_v=t_{v+1}-t_v+1, equal to h or h+1. Between two middle rows the exact moves are (j,k)->(j+A_v,k-1) or (j-1,k+A_v). A move of this form to the least-residue total is also valid when the neighboring row is good; there may be additional moves to its other total, which we do not need.

Suppose a component is not invariant under the swap (j,k)->(k,j). It contains no good row and no tuple with j=k. Its occupied row indices form a nonempty finite integer interval [v_-,v_+]: valid tuples have bounded u and each generating edge changes row index by at most one. Every row of this interval is middle.

At its first row, any tuple with max(j,k)>=h+1 has a backward move to the preceding row: subtract A_{v_--1}<=h+1 from that coordinate and add 1 to the other, which is <s since j!=k. The predecessor is a valid tuple and would lie in this component, a contradiction. Thus both coordinates are <=h and distinct, giving t_{v_-}<=2h-1. Similarly, at its last row any tuple with min(j,k)<=s-h-1 has a forward move: add A_{v_+}<=h+1 to the smaller coordinate and subtract 1 from the other, which is positive. Consequently both coordinates are >=s-h and distinct, giving
```
t_{v_-} <= 2h-1,              t_{v_+} >= 2s-2h+1.         (1)
```
This uses the actual neighboring row even if it is outside the physical tuple range; whenever the coordinate conditions hold, the displayed move explicitly supplies a valid tuple there, so no artificial boundary assumption is involved.

## 2. A central mixed junction aligns every tuple on that row

Suppose v is strictly between v_- and v_+ and its incoming and outgoing step parameters differ. The neighbors are middle, and the two parameters are h,h+1 in some order. Within row v the possible j's form the integer interval
```
J=[max(0,t_v-s),min(s,t_v)].
```
For the incoming parameter A, any two j's differing by A+1 in J are connected through their common predecessor (j+1,k-A), where (j,k) denotes the smaller-j tuple. Indeed the predecessor's two outgoing moves give precisely (j,k) and (j+A+1,k-A-1), and all coordinates are valid since the two endpoints lie in the box. For the outgoing parameter A the same two tuples share the successor (j+A,k-1). Thus inside the row we may join any two j's at distance L=h+1 or L+1=h+2.

The following elementary interval graph lemma is useful: on integers 0,...,M with edges of lengths L and L+1, L>=2, if M>=2L-2 then every index connects to its reflection M-index. At M=2L-2, for i=0,...,L-3 the path i -> i+L+1 -> i+1 connects 0,...,L-2; each i+L connects to i. This covers all except L-1, which is fixed by reflection. When M>=2L-1, the additional point 2L-1 connects both L-2 and L-1, and each higher point connects by subtracting L. This proves the lemma including the sharp exceptional central singleton.

If 2h<=t_v<=2s-2h, then the width of J is min(t_v,2s-t_v)>=2h=2L-2. The lemma connects every tuple on this row to its swap (reflection of J). Therefore an unaligned component cannot have a mixed junction at any row in that central total interval.

## 3. Constant steps cannot cross the central interval

Let E=min(e,a-e). The assumed stock bound gives b<(a+1)(g+2). Since e>=g+2, this implies h<=g+1: otherwise b>=a(g+2)+e>=(a+1)(g+2). Also a>=2(g+2) since both e and a-e are >=g+2. Hence
```
h<E,    s=a+g>=3h+1,
2s-4h+2 >= 2(a-g-1) = 2W,
```
where W is the number of middle least residues.

By (1) the unaligned component traverses from below 2h to above 2s-2h, with totals nondecreasing and each step at most h. The central interval [2h,2s-2h] has width at least 2h+2, so there is a nonempty consecutive block of central rows. Its preceding and succeeding rows also belong to the component. Section 2 shows that at every central row the incoming and outgoing step parameters coincide. All transitions from the preceding row to the succeeding row therefore have the same type (all wrap or all no-wrap). If there are k such transitions, their least-residue displacements are monotone increments e, or monotone decrements a-e, respectively. All their endpoints are middle, so kE<=W-1. Their total rise is at most kh<=kE<=W-1. But the preceding total is <=2h-1 and the succeeding total >=2s-2h+1, requiring a rise >=2s-4h+2>=2W. Contradiction.

Thus all components are swap-invariant. Visibility under the stated stock assumptions was proved in the near-multiple theorem. The marked exchange therefore aligns. This proves the complete decision above; the proof also handles arbitrarily long or periodic sequences of middle residues, with no assumption that a good row is ever reached.

## 4. Evidence

[Lean](../sims/MarkedJunction30.lean) (Lean 4.36.0-rc2, Std) kernel-checks the actual interval graph reachability/reflection theorem for all M,L, coordinate bridge identities, obstruction endpoint bounds, the implication h<=g+1, and the final incompatible span inequalities. All declarations compile; the tuple-graph reduction and global central-band argument are analytic.

[Literal diagnostic](../sims/marked_junction_check30.py): under U for 2<=a<=26, a<b<(a+1)(a-1), a<=s<=2a-2 and min(e,a-e)>s-a+1, all **1,364** exact parity-DSU decisions align, agreeing with the theorem. The finite sweep is corroborative, not the proof. Independent review and scoped priority pending. No new original-problem count.
