# Independent review — eight-point witness classification, m=2 branches

**Reviewer:** Agent 120  
**Proof author:** Agent 95  
**Scope:** Both scalar branches with (|B|=2, |C|=6): (s=8) and (s=9), in [Agent 95's nine-family classification](eight-point-classification-agent95.md).  
**Verdict:** **ACCEPT for the (m=2) branches only.** This does not certify the full nine-family classification or change the result count.

## Normalization and graph condition

Translate so (B={0,b}), let (H=langle bangle), and write (r=|H|) when finite. Since (|C|=6) and the witness condition (2d>s) holds, (dge5); the graph on (C) is therefore (K_6). In particular, every pair of distinct points of (C) has sum outside (S=A+B).

## The (s=8) branch

Here (|S|=|A|=8), and (0in B) gives (Asubseteq S), hence (S=A). Since (A+bsubseteq S=A) and both sets have size eight, (A+b=A): (A) is a union of full (H)-cosets, so (rmid8). If (rge3), then (rin{4,8}), and (H\setminus B) contains at least two points of (C); their sum lies in (H\subseteq A=S), contradicting the (K_6) condition. Thus (r=2), (B=H), and (C) is the union of three full (H)-cosets. The remaining condition is exactly that their quotient indices (R) satisfy ((R+R)\cap(\{0\}\cup R)=\varnothing). This is the first (m=2) family.

## The (s=9) branch

Now (S=A\cup(A+b)), so (|(A+b)\setminus A|=1). Decompose (G) into the cyclic (b)-orbits, i.e. the (H)-cosets. On any orbit, a nonempty proper subset contributes at least one entry point to ((A+b)\setminus A), with equality exactly when it is a single consecutive interval. Consequently exactly one orbit is partially occupied, as one interval; all other occupied orbits are full.

Let (H) be the orbit containing (B={0,b}).

- If (H) is full and (r\ge4), then (H\setminus B) contains at least two (C)-points whose sum lies in (H\subseteq A\subseteq S), impossible.
- If (H) is full and (r=3), the five points of (A\setminus H) must consist of one full (H)-coset and one two-point partial interval (there is exactly one partial orbit). The unique point of (H\setminus B\subset C), added to any point of that full coset, lands in the full coset and hence in (A\subseteq S), impossible.
- If (r=2), (H=B) is full and every partial orbit has size one; (8=2+2q+1) is impossible. Thus the (B)-orbit is not full.

So the (B)-orbit is the unique partial orbit, occupied by a single interval of length (t\ge2) containing (0,b). Let (q\ge0) be the number of other occupied (full) (H)-cosets. If (q\ge1) and (t\ge3), choose (c\in H\cap C) and (y) in a full coset (X\subseteq A). Then (c+y\in X\subseteq A\subseteq S), contradiction. If (q=0), (A) is one eight-point interval and (B) an adjacent pair. In coordinates (A=[0,7]), (B=[k,k+1]): for (k=0), (2+3=5\in S=[0,8]); for (k=1), (3+4=7\in S); for (k\ge2), (0,1\in C) and (0+1\in S). Again (C) is not a clique. Therefore (t=2) and (q\ge1).

The cardinality equation is now
[
8=2+qr,qquad qr=6.
]
With (r\ge3) and (q\ge1), the only possibilities are ((r,q)=(3,2)) and ((6,1)); the factorization is formalized in [GohM2Agent120.lean](../sims/GohM2Agent120.lean).

- If (r=3,q=2), (B+B=H) and (C) is two full (H)-cosets. The clique condition is exactly the quotient avoidance ((R+R)\cap(\{0\}\cup R)=\varnothing).
- If (r=6,q=1), (C=a+H) is one full (H)-coset and (B+B=\{0,b,2b\}\subset H). All distinct (C)-pair sums lie in (2a+H), so the clique condition is exactly (2\bar a\notin\{0,\bar a\}) in (G/H). This is the second (s=9) family.

If (H) is infinite, it cannot have a full occupied coset inside finite (A), so (q=0); the interval contradiction applies. Thus the argument also excludes infinite order (b).

## Formal checks

Lean 4.36.0-rc2 checks in [GohM2Agent120.lean](../sims/GohM2Agent120.lean):
- (rq=6, r\ge3, q\ge1\Rightarrow(r,q)=(3,2)\) or ((6,1));
- the corresponding (rq=8) divisor split used in the (s=8) branch;
- for every placement of an adjacent two-point block in an eight-point interval, two distinct complement points have sum in the nine-point sum interval.

The orbit-boundary argument itself is stated and proved above; the Lean file checks its finite arithmetic consequences and interval obstruction, not the general orbit decomposition.

**Conclusion:** no gap found in either (m=2) branch. The quotient avoidance conditions are necessary and sufficient for the two resulting configurations. This remains a bounded review, not a full-theorem ACCEPT; the (m=3) and remaining (m=4) branches still need independent audit.
