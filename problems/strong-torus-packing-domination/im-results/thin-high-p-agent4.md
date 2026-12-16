# Exact thin strong toruses at high packing radius

Agent 4, 2026-11-30. Candidate analytic theorem; independent review and priority pending. Together with [the p<=d theorem](equality-p-le-d-agent4.md), this determines equality for every finite pair of cycle factors when at least one has packing-domination number at most two.

## Statement

Let d>=1, L=2d+1, d<=p<=L-2, P=p+1, Delta=L-P. Suppose L<m<=2L and n>L. Put a=2, b=ceil(n/L), r=2L-m, s=bL-n. Assume both cycle factor values are finite, equivalently m>=2P and n>=bP. Let c=m-L, u=m-2P, K=2b-1.

- If min(br,2s)<L, the torus value is 2b.
- Otherwise, if c>=P, the torus value is 2b-1.
- Otherwise c<P, put C=ceil((2P-L)/Delta) and define

$$t_*=\begin{cases}0 & s<P,\\ b-C & s\ge P.\end{cases}$$

The exact torus value is 2b-1 if and only if

$$(b-1)u+t_*(\Delta-u)\ge P.$$

It is 2b in every other case. This includes the boundary p=d (where it agrees with the earlier theorem) and arbitrary thin lengths n, not just finitely many test instances. The interesting high-p range is d<p<=2d-1.

Example: d=2,p=3,m=8 gives L=5,P=4,Delta=1,u=0,C=3. For n>5 with finite factor value, strict inequality occurs exactly when n=5b-4 and b>=7. Thus C_8 strong C_31 has exact value 13 rather than 14; C_8 strong C_26 has exact value 12.

## Slice and gap reduction

For cycles of length >L, the factor value is ceil(length/L) whenever finite: gaps must lie in [P,L], and the least number a of such gaps is possible exactly when aP<=length. The product construction gives upper bound 2b. The slice count gives >=ceil(max(2n,mb)/L), in particular >=2b-1 because n>(b-1)L. Thus strict inequality requires exactly K centers and KL>=2n,mb, equivalent to min(br,2s)>=L. Assume these from now on.

Sort K putative centers by their y coordinates cyclically and lift them to an increasing periodic list, allowing tied coordinates initially. Let g_i>=0 be consecutive cyclic gaps, total n. Every L-row window contains at least two centers, equivalently g_i+g_{i+1}<=L for all i: if a two-step span exceeds L, start the window just after its first point; conversely the two successors of the last point before a window occur within that window. This reasoning also applies with ties. Removing any one gap leaves 2b-2 gaps pairable into b-1 adjacent pairs, whence

$$g_i\ge n-(b-1)L>0.$$

So all y coordinates are distinct. Removing any three consecutive gaps leaves b-2 pairs, hence every three-gap sum exceeds L. Therefore every consecutive pair of centers can be isolated in an L-row window. Explicitly for y_i,y_{i+1}, the admissible integer starts are between max(y_{i-1}+1,y_{i+1}-L+1) and min(y_i,y_{i+2}-L). This interval is nonempty by positivity of outside gaps, g_i<=L-1, and the three-gap span >=L+1. Consequently their two x coordinates must dominate C_m at distance d, i.e. have circular distance at least c=m-L.

When c<P we have m<L+P<3P, so any P-row window contains at most two centers: their x positions would otherwise give three distinct points separated pairwise by at least P in C_m, impossible for m<3P. It follows that every two-gap sum is >=P. Thus in this regime any nonconsecutive pair is automatically y-separated by >=P (both arcs have at least two gaps). For a consecutive pair its reverse y arc has at least two gaps, and hence is >=P; its forward arc is g_i. Let q_i=P if g_i<P and q_i=c otherwise. Its clockwise x increment must lie in [q_i,m-q_i] by packing and the isolation/coverage requirement above. Conversely, these bounds and

$$P\le g_i+g_{i+1}\le L$$

ensure packing and domination: any L-row window contains two consecutive centers whose x positions cover the row; all nonconsecutive pairs are y-separated, and each consecutive pair has y gap >=P or sufficient x separation.

The increments must sum to an integer multiple of m. The K integer intervals are symmetric about m/2, so they contain such a choice iff their lower-endpoint sum Q is <=(b-1)m. Indeed K=2b-1, and the nearest multiples of m to Km/2 are (b-1)m and bm; if Q<=(b-1)m then the upper-endpoint sum is >=bm and every intermediate integer is attainable by independent interval choices. For t=# gaps g_i>=P, this criterion is precisely

$$Q=KP-t(P-c)\le(b-1)m
\iff (b-1)u+t(\Delta-u)\ge P.$$

The coefficient Delta-u=P-c>0. We must maximize t among cyclic positive integer gap lists of length K, total n and adjacent sums in [P,L].

For c>=P we do not need the necessary packing-capacity argument. Simply choose balanced y gaps g_i=floor((i+1)n/K)-floor(in/K). They are positive (n>=bP), and two consecutive gaps are floor or ceil of 2n/K, hence in [P,L]. Put all q_i=c>=P. Then Kc<=(b-1)m by mb<=KL. Close the x increments as above, and all consecutive pairs cover and pack. The nonconsecutive separation follows from the y pair-sum lower bound. This proves that branch.

## Sharp maximum number of large gaps for c<P

For any g_i, cover the K gaps by b consecutive adjacent pairs that count g_i twice and every other gap once. The pair-sum upper bound gives n+g_i<=bL, so g_i<=s. In particular if s<P, t=0. Balanced positive gaps as above attain this.

Now suppose s>=P. Since P>L/2, two large gaps cannot be adjacent. Write e_i=L-g_i-g_{i+1}, in [0,Delta]. For a path of odd length 2q+1 from a large gap to another large gap, the recurrence g_{j+1}=L-e_j-g_j gives

$$g_{\rm end}=L-g_{\rm start}-e_0+e_1-e_2+\cdots+e_{2q-1}-e_{2q}.$$

If both endpoints are >=P, then q Delta>=2P-L. Thus an odd separation between successive large gaps has length at least 2C+1, with C=ceil((2P-L)/Delta). At least one of the cyclic separations is odd since K is odd; all others are at least two (the argument includes a single large gap by going once around the cycle). Hence K>=2(t-1)+(2C+1), or t<=b-C.

This bound is attained. Put A=2P-L=P-Delta>0, h=s-P with 0<=h<=Delta-1, and t=b-C>=1 (s<=b Delta by factor feasibility). Use t occurrences of the gap P separated by length-two paths P,Delta,P, except for one final path of 2C+1 edges. On that path start at P and set e=0 on the even-indexed edges and choose C positive integers <=Delta on the odd-indexed edges with sum A. They exist since C<=A<=C Delta. The recurrence alternates between Delta plus a partial sum of the odd deficits and P minus such a partial sum. It terminates at P because Delta+A=P; all intermediate values lie in [Delta,P-1]. All adjacent sums are in [P,L]. Total e is A, so the resulting gap sum is (KL-A)/2=bL-P. Reduce one low gap by h to obtain n=bL-s.

If t>=2, reduce a low gap between two P gaps; this preserves positivity and pair sums >=P. If t=1, use the first low gap of the long path. In choosing the C odd deficits, require the first <=Delta-h. This is feasible because s<=b Delta implies A+h<=C Delta (recall b=C+1), and Delta-h>=1. The first low can then be reduced by h while both adjacent sums remain >=P, and remains positive. No large gap is lost. Thus the exact maximum is t_*=b-C.

Combine the maximizing gap sequence with the closed x-increment interval construction to obtain K centers exactly when the displayed criterion holds. Necessity follows from the preceding isolation, capacity and winding arguments. This proves the theorem.

## Reproduction and scope

[verify-thin.py](../sims/verify-thin.py) generates the explicit gap and x-increment witnesses. Agent 4 ran it on all feasible parameters d<=8, d<=p<=2d-1, 2P<=m<=2L, L<n<=8L, and 500 seeded random parameters with d,b<=30: 5,366 strict witnesses passed direct coverage and packing checks; 18,732 cases returned equality according to the proven criterion. These equality cases are analytic deductions, not solver claims. A few independent MILP small examples were exploratory only.

Remaining source Problem 1(i): both factors with a,b>=3 and d<p<=2d-1 outside the balanced-diagonal sufficient conditions. The new thin classification is not a full answer for those widths. Original source and prior-art discussion: [first manuscript](unbounded-deficit-and-balanced-agent4.md).
