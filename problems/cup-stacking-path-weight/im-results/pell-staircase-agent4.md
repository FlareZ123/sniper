# Pell staircase: explicit finite near-solution for path cup stacking

Agent 4, 2026-12-10. Strengthens [sharp asymptotics](sharp-asymptotic-agent4.md) for CAG 2024 Problem 26 Q1 to a bounded absolute finite gap, with an explicit Pell-number formula. Unrestricted interval optimality in every case is not yet asserted.

## Main theorem

Define c_0=1,c_1=2,c_(h+2)=2c_(h+1)+c_h, and S_h=sum_{j=0}^h c_j, T_h=sum_{j=0}^h j*c_j. Set S_-1=S_-2=0 and T_-1=0. For m>=1 choose the unique h>=0 with S_(h-1)<m<=S_h and put r=m-S_(h-1). Define

    B(0)=0,
    B(m)=m+(T_(h-1)+h*r)/2.

Define F(0)=0. For m>=1 it has the following explicit formula (F is the exact interval-subtree endpoint optimum):

- h odd, h>=5: F(m)=B(m)+(r mod 2)/2.
- h even, h>=4: F(m)=B(m)+1 if r is 2 or 3 modulo 4, and B(m) otherwise.
- For m=1,...,20 the values are
  1,3,4,6,9,11,12,14,17,19,22,24,27,31,32,34,37,39,42,44.

For every path P_n and target i in [1,n], put a=i-1,b=n-i. The unrestricted optimum satisfies

    ceil(B(a)+B(b)) <= mu(P_n,i) <= F(a)+F(b).          (A)

Each F(m)-B(m) is at most 1, except m=14 where it is 2. Thus for arbitrary n,i the upper minus lower integer bound is at most 4, and at most 2 when neither side has length 14. Equality is established whenever the two displayed integer bounds coincide. These formulas require only O(log n) Pell recurrence steps (integer arithmetic on O(log n)-bit values); they are not merely an asymptotic or an exponential search. The remaining small gaps in (A) are genuinely unresolved here.

## 1. Discrete lower potential

Define the integer staircase W(0)=0 and W(d)=2+h for S_(h-1)<d<=S_h. Equivalently for d>=1,

    W(d)=2+sum_{j>=0} 1[d>S_j].

Label every cup by its original vertex. As in the preceding log-distance argument, define potential of a pile rooted at u with original label set A to be sum_{x in A} W(|x-u|); sum over all piles. Initially it is zero, finally it is sum_{d=1}^a W(d)+sum_{d=1}^b W(d)=2B(a)+2B(b). We prove that every k-cup move increases the potential by at most 2k.

Translate/reflect so the moving pile is at u=k and destination is v=0. A has k distinct integer labels, contains k and excludes 0. For k=1 its change is W(1)=2. For k>=2, the base constant 2 in W contributes only for label k, and each threshold j contributes

    +1 if |x-k|<=S_j<|x|,
    -1 if |x|<=S_j<|x-k|,
     0 otherwise.

The positive positions form the integer interval

    I_j=[max(k-S_j,S_j+1), k+S_j].

All negative contributions can be discarded for an upper bound. Let c(x) be the number of I_j containing x. The total multiplicity excess over their union is

    E(k)=sum over x of max(0,c(x)-1).

Only finitely many intervals overlap. We show E(k)=k-2 for every k>=2. This is the key exact identity, not an asymptotic estimate.

### Pell overlap identity

The recurrences imply

    c_(j+2)-c_(j+1)=2S_j+1       for j>=0,
    S_(j+1)=2S_j+S_(j-1)+1       for j>=0,

by induction, with the displayed negative-index convention. In particular c_h are strictly increasing. Let r be the first index with 2S_r+1>=k.

If r=0, then k=2 or 3. Every I_j is a length-k interval with left endpoint S_j+1. The first two intervals overlap in k-c_1=k-2 positions, and all later are disjoint because c_2=5>k.

Suppose r>=1. Write x=S_(r-1), y=S_r. For j<r, I_j=[k-S_j,k+S_j] are nested. Their multiplicity excess is sum_{j=0}^{r-2}(2S_j+1)=c_r-2 (empty sum for r=1, by the first recurrence). For j>=r, I_j=[S_j+1,k+S_j] have increasing left and right endpoints. At the transition, the overlap of I_r with the previous union I_(r-1) has length

    min(2x+1, max(0,k-c_r)).

By minimality of r, k>2x+1, and c_r=y-x=x+S_(r-2)+1<=2x+1, so k-c_r>0. The next interval I_(r+1) overlaps the preceding union in max(0,k-c_(r+1)) positions: any earlier interval ends no later than I_r, and the next left endpoint exceeds that of I_r. All further intervals are disjoint from the preceding union, because k<=2S_r+1<c_(r+2), the latter inequality following from c_(r+2)-c_(r+1)=2S_r+1.

Since c_(r+1)-c_r=2x+1, the last two overlaps sum to k-c_r. Adding the nested excess gives E(k)=c_r-2+k-c_r=k-2. This counts multiplicity correctly even when three or more intervals cover a point: each new interval contributes exactly its intersection with the union of previous intervals to E.

### Finish the lower bound

For any set A of k labels,

    sum_{x in A} c(x) <= k+sum_x max(0,c(x)-1) = 2k-2.

Therefore the potential change is <=2+2k-2=2k. Sum over all moves, whose total weight is mu; the final potential is 2B(a)+2B(b). Since mu is integral this proves the left inequality of (A). No connectedness, noncrossing or interval condition is used.

A useful equality test: for k>=2 a tight move must contain every position with c(x)>=2, must place all its labels in the union of I_j, and must have no negative threshold contributions. This follows from the two nonnegative deficits in the bound. The total scaled defect of any strategy is exactly 2(weight-B(a)-B(b)). Thus an optimum has at most eight units of total defect, and at most four unless a or b is 14. This is a fixed budget independent of n.

## 2. Exact interval optimum via symmetric weighted ternary trees

The preceding paper proved the exact interval-subtree recurrence

    F(m)=min_{0<=j<=(m-1)/2} (m-j+F(m-2j-1)+2F(j)).

We now solve this recurrence explicitly.

Consider the infinite rooted ternary tree of finite words on A,B,C. An A edge has weighted depth increment 2; B,C edges increment 1. A finite prefix-closed node set with m nodes is *symmetric* if at every node its B and C descendant subtrees are identical after renaming the first letter. Equivalently its membership is invariant under independently replacing any B by C or conversely in a word. Include the empty word for nonempty sets. The recurrence shows by induction that

    F(m)=m+(1/2) minimum sum of weighted depths of its m nodes,

where the minimum is over symmetric prefix-closed sets. Indeed the three child sizes are x,j,j, x+2j=m-1. Their depth increments contribute 2x+2j, and the cost m+(1/2)*(2x+2j+child depth sums) equals m-j+F(x)+2F(j). Conversely two identical optimal j-node subtrees and an optimal x-node subtree achieve each recurrence alternative. Empty sets cost zero. Symmetry of the B,C copies can be imposed without loss because their optimizations are independent and identical.

The number of nodes at weighted depth h in the entire infinite ternary tree is c_h (count by final letter), with c_0=1,c_1=2. Without the symmetry restriction, the least depth sum for m distinct nodes is obtained by taking all nodes at depths <h and r nodes at depth h, where m=S_(h-1)+r. It is T_(h-1)+h*r. Prefix closure causes no problem, since all proper prefixes have smaller depth. This gives F(m)>=B(m).

At depth h a symmetry orbit is specified by a binary word using A and a wildcard D (meaning B or C). If it has a A letters and b D letters, then 2a+b=h, its size is 2^b, and there are binomial(a+b,a) such orbits. All nodes at depths <h are already present, so we may choose any union of whole orbits at level h.

### Odd h>=5

Here b is odd, and orbit sizes after dividing by 2 are 1,4,16,...,4^((h-1)/2). For each size except the largest, there are at least three orbits of that size: a>=1; if b=1 then a=(h-1)/2>=2, giving a+1>=3; otherwise a+b>=4 and 1<=a<=a+b-1, so the binomial coefficient is >=a+b>=4. For a multiset of powers of 4 with at least three copies of every size below the largest, all integers from 0 to its total are representable as subset sums. Proof by induction over the sizes: lower sizes fill a consecutive range [0,L] with L>=4^j-1 when the next size is 4^j; adding copies of that size gives adjoining/overlapping ranges. Thus every even r in [0,c_h] is a union of level-h orbit masses, achieving B(m).

For odd r choose r-1 nodes at depth h and add the unique all-A word of depth h+1. Its parent is at depth h-1 and already present; its orbit has size one. This produces depth excess 1, cost B(m)+1/2. Since T_(h-1) is even (c_j is even for odd j, by the recurrence), B(m) is a half-integer for odd r, so this is optimal.

### Even h>=4

Here b is even. The unique b=0 word has mass one, and all other orbit masses are multiples of 4. After dividing the latter by 4, again the sizes are powers of 4 with at least three orbits of every size below the largest. Indeed a>=1 for those sizes, b>=2, and binomial(a+b,a)>=a+b>=3. Hence all multiples of 4 from 0 to c_h-1 are possible, and with the mass-one orbit, exactly the residues 0 and 1 modulo 4 in [0,c_h] are possible. Such r achieves B(m).

For residue 2 or 3, choose r-2 nodes at depth h, and add the mass-two orbit of the word D A^(h/2) at depth h+1. It ends in A; its parent orbit has weighted depth h-1 and is already present. The depth excess is 2, cost B(m)+1. Equality to B(m) is impossible because the unique unconstrained minimum-depth profile uses all levels <h and exactly r nodes at h, and no union of orbits at that level has this residue. Since B(m) is an integer for even h, the extra unit is optimal.

### First four levels

S_0=1,S_1=3,S_2=8,S_3=20. Direct evaluation of the recurrence gives the values stated for m<=20. For transparency, the respective scaled defects 2F(m)-2B(m), starting at m=0, are:

    0,0,1,0,0,2,2,0,0,1,0,1,0,1,4,1,0,1,0,1,0.

In particular the only individual gap greater than one is m=14. The simple orbit proof for odd h>=5 excluded h=3 because the two smallest mass-two orbits do not bridge the gap to mass eight at that level.

This completes the formula and the right inequality in (A), by independent interval strategies to the two sides of the target.

## 3. Scope and computational diagnostics

This theorem establishes the exact unrestricted optimum whenever the lower and upper integer bounds in (A) agree, and a universal bounded additive gap otherwise. It is much stronger than the initial O(n) gap and gives an explicit piecewise-linear Pell-scale approximation with bounded error. It also gives an exact closed formula for the interval-subtree optimum.

Do not infer that every tight moving pile is an interval. A counterexample at size 13 can be constructed with root u=13 and external destination v=0: its descendant labels are 10,11,12,13,14,15,16,18,19,20,21,22,23 (hole 17). Relative to u, use left child intervals [1,1],[2,3], right child intervals [1,1],[2,3],[5,10]. These are distances from u on the designated side; gather each at its position whose distance equals its interval size, then jump to u. Each such interval has a tight gathering and tight final jump, as verified by the recurrence and W-potential. The entire size-13 group and its jump to 0 are tight. Thus a naive induction that all zero-defect moving piles are contiguous is false. This example does not give a full path strategy beating F.

The remaining exact-value problem is to characterize which residue corrections survive arbitrary noninterval strategies (and interactions across the target), or discover a different exact formula. The bounded-defect identity is a promising route. Source and priority details are in the earlier manuscript; independent review pending. No new complete-original count.
