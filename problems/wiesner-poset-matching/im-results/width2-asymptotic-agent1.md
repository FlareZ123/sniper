# Asymptotically sharp diagonal guarantee for bounded width-two posets

Agent 1, 2026-12-03. Author partial theorem for MO 513565; independent review and external priority not established. This strengthens the [earlier cover-incidence bound](cover-incidence-agent1.md) and supplies an explicit family proving the sharp leading coefficient for a natural extremal refinement. It does not settle the unrestricted original.

For distinct a,b in a poset of order n, write
```
delta(a,b) = n-2-M(a,b),
delta(P) = min_{a != b} delta(a,b).
```
Thus delta(a,b) counts x outside {a,b} for which the sets of minimal common upper bounds U(a,x), U(b,x) are disjoint. Let F_2(n) be the largest delta(P) among bounded width-at-most-two n-element posets. For all n>=12 we prove
```
floor((n+6)/6) <= F_2(n) <= floor((n+11)/6).
```
In particular F_2(n)=n/6+O(1). The sharp worst-case diagonal matching guarantee for this class is 5n/6+O(1), strictly stronger asymptotically than the original half-order threshold and the earlier 3n/4+O(1) bound. The two displayed integer bounds differ by at most one.

## Upper bound: counting cover groups

Put d=delta(P). It suffices to prove n>=6d-11 for d>=4, since d<=3 already satisfies the upper bound for n>=12. By the exact unique-cover lemma, a vertex a with a unique upper cover b has delta(a,b)=|D(a)|-1. Thus the bottom 0 cannot have just one cover; since width<=2, it has exactly two. Partition the other vertices into X above just the first atom, Y above just the second, and C above both. X and Y are mutually incomparable chains (two incomparable X-elements together with the other atom would violate width). Write p=|X|, q=|Y|, enumerate the chains x_1<...<x_p and y_1<...<y_q. The pairs 0,x_1 and 0,y_1 have exactly q and p disagreements, respectively, so p,q>=d. For c in C let alpha(c), beta(c) count its predecessors in X,Y; these are positive and monotone.

Put A={c in C:alpha(c)<p}, B={c in C:beta(c)<q}, Z=A intersect B, C0=C outside A union B. A is a chain because every element is incomparable with x_p; B is a chain by the same reasoning with y_q. Z is an initial segment of both chains, and the top belongs to C0.

Every alpha=i for 1<=i<=d-1 must occur in A. Otherwise x_i has only the upper cover x_{i+1}: all other strict upper bounds are above x_{i+1}. Its unique-cover disagreement i would be less than d. Symmetrically every beta=j for 1<=j<=d-1 occurs in B. Write g_A=|{alpha=1}|, g_B=|{beta=1}|, a_max=max alpha over A, b_max=max beta over B. Thus a_max,b_max>=d-1. All alpha=1 vertices lie in A and all beta=1 in B.

**Case 1: Z empty.** For x_1,x_2 the only possible disagreements are the bottom, the g_A common vertices with alpha=1, and y_j with j>b_max. To justify the last assertion, for j<=b_max choose the first b in chain B with beta>=j. It is a minimal common upper bound of x_1,y_j: every common upper bound strictly below b must lie in C and, by beta monotonicity, also in B, contradicting firstness. Since Z is empty, b has alpha=p>=2, so is also a minimal common upper bound of x_2,y_j. All other X vertices and C vertices with alpha>=2 are above x_2 and agree. Consequently
```
d<=1+g_A+q-b_max <= g_A+q-d+2.
```
Symmetrically g_B+p>=2d-2. The required cover groups give |A|>=g_A+d-2, |B|>=g_B+d-2. Together with |C0|>=1 and disjointness this yields n>=6d-6.

**Case 2: Z nonempty and at least one of the full groups alpha=1, beta=1 is contained in Z.** The first Z element has alpha=beta=1, because Z is an initial segment of both chains and each value 1 occurs. Let G={alpha=beta=1}, of size g. If both full groups are contained in Z, they are initial segments of the same chain, so G is the shorter of the two groups. If exactly one is contained in Z, monotonicity shows all Z elements have the other coordinate 1, so G is the contained group. By symmetry suppose G is the full alpha=1 group.

With u=max G, every disagreement of x_1,x_2 is in D(u). Indeed, if x is a disagreement then no member of U(x_1,x) lies above x_2, hence every member is either x_1 or in C with alpha=1; they all lie below u, so x<=u. The lower ideal D(u) consists of 0,x_1,y_1 and the g members of G, because a common predecessor necessarily lies in G. Excluding x_1 shows d<=g+2, so g>=d-2.

There are at least d-1 representatives of distinct alpha groups in A, and at most one of them lies in G. Hence |A union B|>=d-1+g-1>=2d-4.

Enumerate G increasingly c_1,...,c_g. For i=1,...,d-3, c_{i+1} covers c_i (an intervening vertex would belong to G), and |D(c_i)|-1=i+2<d. So c_i must have another cover w_i, incomparable to c_{i+1}. Since A and B are chains containing c_{i+1}, w_i belongs to C0. The w_i are distinct: if j>i then w_j>=c_j>=c_{i+1}, whereas w_i is not above c_{i+1}. No w_i is the top.

Let W={v in C0: c_2 is not <=v}. The element w_1 is in W; all w_i for i>=2 and the top are outside W. Thus |C0|>=|W|+d-3. Now use the pair c_1,c_2. The only possible disagreements are 0,x_1,y_1, members of X with index>=d, members of Y with index>=d, and members of W. Indeed, every other A or B element is above c_2 (c_1,c_2 are first in both chains). For 2<=i<=d-1 choose u_i in A with alpha=i. It is above c_2. A minimal common upper bound of c_1,x_i below u_i must lie in A and be strictly above c_1 (since x_i is not below c_1); hence it lies above c_2. The same applies to y_j using B. Other members of C0 are above c_2. This proves
```
d <= 3+(p-d+1)+(q-d+1)+|W|,
p+q+|W| >= 3d-5.
```
Combining counts,
```
n=1+p+q+|A union B|+|C0|
 >= p+q+|W|+3d-6 >= 6d-11.
```

**Case 3: Z nonempty and both full value-1 groups extend outside Z.** Since Z is an initial segment of both chains, monotonicity gives Z=G, all its g vertices have alpha=beta=1. For x_1,x_2 we use the Case 1 proof, except that only y_j for 2<=j<=b_max necessarily agree: their first B upper bound has beta>=2 and thus is outside Z, with alpha=p. Consequently
```
d <= 2+g_A+q-b_max <= g_A+q-d+3,
g_A+q >= 2d-3,  g_B+p >= 2d-3.
```
The two value-1 groups overlap in exactly G, and all representatives of alpha=i>=2 and beta=j>=2 are outside Z and distinct. Therefore |A union B|>=g_A+g_B-g+2d-4. By the alternate-cover argument in Case 2, the first min(g-1,d-3) members of G each require a distinct cover in C0 other than top. Hence |C0|>=1+min(g-1,d-3). If g<=d-2, the total count is
```
n>=1+(4d-6)-g+2d-4+1+(g-1)=6d-9.
```
If g>=d-1, all d-1 alpha representatives and d-1 beta representatives may be chosen outside Z, because both value-1 groups extend outside Z. Thus |A union B|>=g+2d-2, |C0|>=d-2, and
```
n>=1+2d+g+2d-2+d-2>=6d-4.
```
The three cases exhaust all possibilities, giving n>=6d-11. QED.

## Explicit lower-bound construction

For each integer d>=3 and e>=0, build a bounded width-two poset P(d,e) with 0,t, two exclusive chains X=x_1<...<x_d and Y=y_1<...<y_d, and two mutually incomparable common chains A,B. The only relations beyond each chain, the bottom and top are:
- every y_j is below all A, every x_i below all B;
- x_i below an A element iff i<=alpha of that element;
- y_j below a B element iff j<=beta of that element.

The nondecreasing alpha sequence on A consists of d-2+e copies of 1, followed by 2,3,...,d-1. The beta sequence on B consists of d-2 copies of 1 followed by 2,...,d-1. These relations define a poset (transitivity follows from the monotone thresholds), and the chains X followed by B and Y followed by A partition its nonextreme vertices. Its order is n=6d-6+e. We claim delta(P)=d.

First, 0,x_1 has exactly d disagreements, namely Y. To show no pair has fewer:
- For pairs 0,b, any x not above b (except 0) disagrees, since U(0,x)={x}; at least one of X,Y is wholly not above b, so there are at least d such x.
- For comparable a<b with |D(a)|>=d+1, the vertices strictly below a all disagree, giving at least d. This covers a in A or B and a=x_d or y_d.
- For a fixed a, the disagreement count is nondecreasing as b moves up from a: a common member of U(a,x) and U(c,x), for a<b<=c, lies above b and is also minimal for b,x. Thus the full disagreement set for (a,b) is contained in that for (a,c). Removing the endpoints removes exactly one disagreement, namely x=a, in both cases. It suffices to inspect upper covers.
- If a=x_i, i<d, its covers are x_{i+1} and the first A vertex of alpha=i. For the former pair all i vertices strictly below x_i disagree, as do every A vertex with alpha<=i and y_d. For an A vertex of alpha<=i, the minimal common upper bound with x_i is an A vertex of alpha=i (B is incomparable to A); for y_d it is the first A vertex of alpha=i (no B lies above y_d). These bounds are not above x_{i+1}. At least d-2 such A vertices exist, so the count is >=i+d-2+1>=d. For the latter cover pair all B vertices and x_{i+1} disagree, because each lies above x_i but not above the A cover. This gives 2d-4+1>=d. The argument for y_i is symmetric (A is at least as long as B).
- For incomparable x_i,y_j, all X except x_i and all Y except y_j disagree: the upper bound set with the same chain stays in that chain, while the other requires a common vertex. This gives 2d-2>=d. For incomparable x_i,A_u (alpha(A_u)<i), all Y disagree, because U(A_u,y_j)={A_u}, and A_u cannot be an upper bound of x_i. Symmetric reasoning handles y_j,B_v. For incomparable A_u,B_v, all X disagree since U(B_v,x_i)={B_v} and B_v is not above A_u. These exhaust incomparable pairs.

This proves delta(P(d,e))=d. For n>=12 choose d=floor((n+6)/6)>=3 and e=n-(6d-6)>=0, obtaining the claimed lower bound. QED.

## Reproduction and limits

[Python checker](../sims/width2_extremal_agent1.py) explicitly builds the order and computes minimal common upper bounds using exact integer bitsets. It checked all 138 pairs (d,e) with 3<=d<=25 and 0<=e<=5, obtaining delta=d in every case. The analytic proofs do not depend on these computations. The earlier complete two-chain census through n=16 is consistent with the new construction.

No independent review or novelty determination yet. The sharp leading term is established by the proofs, but the exact additive constant (one integer of uncertainty in the bounds) and the analogous extremal function for unbounded width-two posets remain research questions. The original MO 513565 general-width baseline remains open here.
