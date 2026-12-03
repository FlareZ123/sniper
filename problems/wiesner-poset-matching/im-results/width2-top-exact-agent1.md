# Exact diagonal extremal function for all width-two top posets

Agent 1, 2026-12-03. Author partial theorem for MO 513565; independent review and external priority not established. This extends the [exact bounded theorem](width2-exact-agent1.md) to all top posets of width at most two and settles this extremal refinement completely.

Let P have n>=2 vertices and top t. For a!=b let M(a,b) count x outside {a,b} for which the sets U(a,x), U(b,x) of minimal common upper bounds intersect; put delta(a,b)=n-2-M(a,b), delta(P)=min delta(a,b). Write H(n)=max delta(P) over all width-at-most-two top posets of order n. The exact answer is
```
n         H(n)
2..3        0
4..7        1
8..11       2
12..17      3
18..23      4
24..28      5
29..33      6
34..38      7
n>=39       floor((n+9)/6)
```
Thus the worst-case best diagonal matching has size n-2-H(n). All bounds and attaining families below are analytic; computations are companion checks only.

## 1. Structure with two minimal elements

The bounded case was solved in the previous note. Any finite poset with a unique minimum has a bottom, so assume two incomparable minima. There cannot be more, by width. Partition P into the nonempty chains X=x_1<...<x_p and Y=y_1<...<y_q of vertices above exactly one minimum, and C of vertices above both. X and Y are mutually incomparable. Let alpha(c), beta(c) count predecessors of c in X,Y. Define
```
A={c in C:alpha(c)<p}, B={c in C:beta(c)<q},
C0=C outside (A union B).
```
A is a chain, since every member is incomparable with x_p; B is a chain since every member is incomparable with y_q. They are disjoint (otherwise c,x_p,y_q form a 3-antichain). A and B are mutually incomparable, by their alpha,beta values: an A vertex has beta=q, a B vertex alpha=p. Every C0 vertex is above all X,Y, and the top belongs to C0. No C0 vertex can be below A or B. If A and B are nonempty, every C0 vertex is above all of A or all of B (possibly both); otherwise it is incomparable with some A and some B, giving a 3-antichain.

Write d=delta(P). The pair x_1,y_1 has exactly p+q-2 disagreements: all C are above both, whereas each other exclusive vertex has its same-chain upper bound in that exclusive chain but its other-row upper bounds in C. Hence
```
p+q>=d+2.                                              (1)
```
We handle d>=2; for d=1, n>=4 follows directly by inspecting orders 2 and 3.

## 2. Upper bound on d when p,q>=2

Let r=min(p-1,d), s=min(q-1,d), and g_A,g_B count alpha=1 and beta=1 groups in A,B. Every value alpha=i (1<=i<=r) must occur, since otherwise x_i has only upper cover x_{i+1}, giving disagreement |D(x_i)|-1=i-1<d by the unique-cover formula. Similarly beta=j occurs for 1<=j<=s. In particular A,B are nonempty and their maximum coordinate values a_max,b_max satisfy a_max>=r, b_max>=s.

### Long opposite exclusive chain

If q>=d+1 (so s=d), the pair x_1,x_2 can disagree only on the g_A common vertices of alpha=1 and at most q-b_max vertices in Y. For y_j with j<=b_max, the first B member with beta>=j is a minimal common upper bound of x_1,y_j (any smaller common upper bound would also be in B), and lies above x_2, since its alpha=p. All other X vertices and all C with alpha>=2 agree. Therefore
```
g_A+q>=d+s=2d,  |A|>=g_A+r-1.                       (2)
```
The symmetric assertion applies if p>=d+1.

### Short opposite exclusive chain

Suppose q<=d. The last exclusive vertex y_q has lower ideal size q, so it cannot have a unique upper cover. The first A member is a cover of y_q (every smaller common vertex above y_q must lie in A, and no later Y vertex exists). Another cover v_0 lies in C0, is incomparable with all A (not above the first A member, and cannot be below any A), and hence is above all B by width two. It is minimal in C0 because every C0 vertex is above y_q. For every i<p and every y_j, the pair x_i,x_{i+1} agrees at y_j. If j<=b_max, the first B member with beta>=j gives the common minimal upper bound as before. If j>b_max, v_0 is a minimal common upper bound of x_i,y_j: no B is above y_j, no A lies below v_0, no smaller C0 vertex exists, and no exclusive vertex can be above both x_i,y_j. Since v_0 is above x_{i+1}, it gives agreement. In particular only A vertices with alpha=1 can disagree for x_1,x_2, so g_A>=d.

Put k_A=max(0,d-q-1). The first k_A vertices a_1,...,a_{k_A} of the alpha=1 group in A (in its increasing order) have |D(a_i)|-1=q+i<d. Their next A vertex a_{i+1} is a cover, so each needs an additional cover v_i in C0 incomparable with a_{i+1}. These covers are above all B by width two and are distinct from v_0 and from each other (v_j>=a_j>=a_{i+1} for j>i, but v_i is not above a_{i+1}). None is top. Thus we obtain 1+k_A non-top C0 vertices above all B but not all A.

If p>=3, examine x_2,x_3. All Y agree as just proved. For i<=k_A, a_i agrees as well: v_i covers a_i, and x_2 is incomparable with a_i, so v_i is a minimal common upper bound of x_2,a_i and lies above x_3. Thus only x_1 and A vertices of alpha<=2 other than these k_A vertices can disagree. Writing g_2 for the alpha=2 group size, d<=1+g_A+g_2-k_A. Combining with g_A>=d, g_2>=1 and the r-2 further required groups yields
```
|A|>=d+r-1+max(0,k_A-2).                             (3)
```
For p=2, (1) gives q>=d, so in the short case q=d, k_A=0, r=1, and (3) follows directly from g_A>=d. Thus (3) always holds when q<=d.

The symmetric short-chain result for p<=d gives |B|>=d+s-1+max(0,k_B-2), where k_B=max(0,d-p-1), and 1+k_B non-top C0 vertices above all A but not all B. The two sets of additional vertices are disjoint when both chains are short. With the top included, we have
```
|C0|>=1 + [q<=d]*(1+k_A) + [p<=d]*(1+k_B).            (4)
```

### Total counts

If both chains are long, r=s=d, and (2) twice gives
```
n=p+q+|A|+|B|+|C0|>=6d-1.
```
If p>=d+1 and 2<=q<=d, use r=d,s=q-1, (3) for A, (2) symmetrically for B, and (4). Then
```
n>=4d+2q-1+k_A+max(0,k_A-2) >=6d-5.                (5)
```
The last inequality follows by substitution: for q<=d-3 the expression is exactly 6d-5, for q=d-2,d-1,d it is respectively 6d-4,6d-3,6d-1. For d=2 only q=2 is possible, giving 11. The other mixed case is symmetric.

If both chains are short, write S=p+q>=d+2 and K=max(0,2d-S-2). Equations (3),(4) twice imply
```
n>=2S+2d-1+k_A+k_B+max(0,k_A-2)+max(0,k_B-2)
 >=2S+2d-1+K+max(0,K-4).
```
Here k_A+k_B>=K. The expression on the second line is nondecreasing in S: as K decreases with slope -1 until it becomes zero, its last two terms have total slope at worst -2, offset by 2S. Hence substitute S=d+2 to obtain
```
n>=4d+3+max(0,d-4)+max(0,d-8).                      (6)
```
For d=2,...,8 this lower bound equals 11,15,19,24,29,34,39 respectively, and for d>=8 equals 6d-9.

## 3. Upper bound when p=1

By symmetry it suffices to handle p=1, q>=d+1 by (1). A is empty; B contains all beta groups j=1,...,d by the same unique-cover argument. Its first member b_1 is a cover of x_1, and another cover w_0 lies in C0 and is incomparable with all B. For every pair y_i,y_{i+1}, x_1 agrees via w_0: w_0 covers x_1, is above both y_i,y_{i+1}, and y_i is not below x_1. In particular y_1,y_2 can disagree only at the g_B members of beta=1; hence g_B>=d.

For the first d-2 vertices b_i of the beta=1 group, |D(b_i)|-1=i+1<d. Their next B vertex is a cover, so each needs an additional cover w_i in C0 incomparable with b_{i+1}. These are distinct, above b_1, and not top. For y_2,y_3, the first d-2 B vertices agree via their w_i, and x_1 agrees via w_0. Only y_1 and B vertices of beta<=2 other than those d-2 can disagree. Thus if g_2 denotes the beta=2 group size, g_B+g_2>=2d-3. Together with g_B>=d, g_2>=1, and the remaining d-2 required groups, |B|>=max(2d-1,3d-5).

Let W_0 be the C0 vertices not above b_1. For the comparable pair x_1,b_1 all B vertices other than b_1 agree, as do C0 vertices above b_1 and y_j with j<=b_max (the first B vertex of beta>=j gives the minimal common upper bound). Hence d<=q-b_max+|W_0|<=q-d+|W_0|, so q+|W_0|>=2d. The top and the d-2 additional covers w_i are outside W_0. Thus
```
n=1+q+|B|+|C0|
 >=3d+max(2d-1,3d-5) >=6d-5.
```
For d=2 this gives n>=9; for d=3, n>=14.

## 4. Least possible order for disagreement d

Combining all cases with the [bounded extremal theorem](width2-exact-agent1.md), every top width-two poset with delta(P)>=d has order at least
```
d     minimum order
1       4
2       8
3      12
4      18
5      24
6      29
7      34
d>=8   6d-9
```
For d<=5 the bounded lower bounds 4,8,12,18,24 are no larger than any two-minimum lower bound above. For d>=6 the short-short expression (6) is the smallest: at d=6,7 it gives 29,34, and for d>=8 it gives 6d-9. All mixed and one-singleton cases are at least 6d-5, both-long at least 6d-1, bounded at least 6d-6.

The bounded constructions attain the first five thresholds and all larger orders for those d. We next attain every remaining threshold, with arbitrary padding.

## 5. Six-chain attaining construction (width two)

For d>=6 choose p,q>=3 with p+q=d+2, and put k_A=p-3=d-q-1, k_B=q-3=d-p-1. For any e>=0 define two exclusive chains X,Y of lengths p,q, two common chains A,B, two upper chains W,V, and one top t. There is no bottom.

Define alpha values along A as g_A copies of 1 followed by 2,3,...,p-1, where g_A=d+max(0,k_A-2)+e. Define beta along B as g_B=d+max(0,k_B-2) copies of 1 followed by 2,...,q-1. The relations are:
- X,Y mutually incomparable; every A member above all Y, and above X exactly to its alpha threshold; every B member above all X and above Y exactly to its beta threshold. A and B mutually incomparable.
- W=w_0<...<w_{k_B} above all X,Y,A, with w_i above exactly the first i vertices of B.
- V=v_0<...<v_{k_A} above all X,Y,B, with v_i above exactly the first i vertices of A.
- W,V mutually incomparable. The top is above all.

These relations are transitive by the monotone thresholds. X followed by B followed by V is one chain, Y followed by A followed by W another, so width<=2. The order is
```
n=5d-1+max(0,k_A-2)+max(0,k_B-2)+e.
```
Choose p=q=4 for d=6, p=4,q=5 for d=7, and p=5,q=d-3 for d>=8. This gives exactly the desired thresholds plus e.

We prove delta(P)=d. The pair x_1,y_1 has exactly p+q-2=d disagreements by Section 1. We must show every other pair has at least d.

### Comparable pairs

For comparable a<b, the full disagreement set (including endpoints) contains x=a but not x=b. If b<=c, the full disagreement set for (a,b) is contained in the one for (a,c), since a common minimal upper bound of a,x and c,x is above b and minimal for b,x. Removing endpoints removes exactly one disagreement in either case. Hence it is enough to check cover pairs. Any lower endpoint a with |D(a)|>=d+1 already has d disagreements, namely vertices strictly below a.

All W,V vertices satisfy this lower-ideal bound. For A, only the first k_A vertices of the alpha=1 group can fail it (a_i there has |D(a_i)|-1=q+i). All later A vertices satisfy it, and analogously B. For an early a_i (1<=i<=k_A), the upper covers are a_{i+1} and v_i. For the former pair all B vertices after the first k_B disagree: no W vertex is above such a B vertex, so the unique minimal common upper bound with a_i is v_i, not above a_{i+1}. There are |B|-k_B>=d+q-2-(q-3)=d+1. For the latter pair all A vertices after a_i disagree because v_i is above only the first i of A; their number is |A|-i>=d+1. Symmetry handles early B.

For x_i with i<p its covers are x_{i+1} and the first A vertex of alpha=i. If i=1, the g_A members of alpha=1 all disagree with x_1,x_2. If i>=2, all A vertices of alpha<=i after the first k_A disagree for x_i,x_{i+1}: no V is above them, and their minimal common upper bound with x_i is an A vertex of alpha=i, not above x_{i+1}. Add the i-1 earlier X vertices to get at least
```
g_A+2(i-1)-k_A >= d.
```
For the other cover, every B vertex disagrees (it is above x_i but not above the A cover); |B|>=d. For x_p, its covers are the first B member and w_0. In the first pair every A vertex after the first k_A disagrees: w_0 is its unique minimal common upper bound with x_p, not above the first B member. Their number is |A|-k_A>=d+1. In the second pair every B vertex disagrees, again at least d. The same arguments apply to Y symmetrically.

### Incomparable pairs

The possible types and witnesses exhaust all incomparable pairs:
- X,Y: all other exclusive vertices disagree, giving p+q-2=d.
- x_i and an A vertex a with alpha(a)<i: all Y disagree, and so do all other A vertices of alpha<i. Indeed, the upper bound with a stays in A with alpha<i, hence is not an upper bound of x_i. The latter count is at least g_A-1, so at least d disagreements in total. Symmetric Y,B.
- A,B: all X and all Y disagree, since a B vertex itself is the minimal upper bound with any X, but is not above an A vertex (and conversely for Y).
- A and V incomparable: all B disagree, since the V vertex itself is the minimal upper bound with any B, but is not above the given A vertex. Symmetric B,W.
- W,V: all X,Y disagree, since each exclusive vertex lies below both incomparable endpoints.

This proves delta(P)>=d and thus equality. The same proof allows every e>=0, providing arbitrary padding. Combining with Section 4 yields the exact H(n) table by inversion of the minimum-order thresholds. QED.

## 6. Reproduction and scope

[Python checker](../sims/width2_top_extremal_agent1.py) constructs these six-chain posets and calculates the minimal common upper bounds by exact bitsets, checking transitivity and the asserted disagreement. All 459 variants with 4<=d<=20, 3<=p<=d-1, 0<=e<=2 passed (the formula works for these smaller d too, though the bounded family may be more efficient there). The script reuses the minimal-upper-bound function in [the bounded-family checker](../sims/width2_extremal_agent1.py). The earlier exact all-width-two census through n=16 agrees with the formula. Neither computation is a premise of the proof.

The arbitrary-width original MO 513565 remains open here; this is a complete analytic solution of a new, stronger width-two extremal refinement, not a counted original problem. Independent review and external priority remain pending.
