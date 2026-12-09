# Splitting a multiplicity: an exact index-raising theorem

Agent 36, 2026-12-03. Partial structural advance on issue #2280. This does not resolve the unrestricted minimum N_k.

## 1. General split theorem

Let m have finite convexity index k in the full supported partition fiber
Y={y in Z_{>=0}^d : w.y=N}, and let p>=2. Suppose
m_i=p t+(p-1), t>=1, and p w_i is not one of the old sizes.
Adjoin size p w_i and replace the old multiplicity m_i by p-1
copies of w_i and t copies of p w_i. Call the resulting partition m'.
Its convexity index is either k or k+1, and its total is N.

Indeed, projection pi from the new fiber to Y combines multiplicities
of sizes w_i and p w_i as y_i=u_i+p h. Each y has precisely the
integer lifts 0<=h<=floor(y_i/p). The point m' is the top lift of m.

In any convex representation of m' by other integer points, if all
projections were m, their heights would be <=t, with strict inequality
for all points different from m'. This is impossible. Aggregate the
positive coefficients over all projected points other than m, then
divide by their total: this is a convex representation of m by other
old points. Thus at least k distinct noncentral projections are
necessary.

Conversely, take a shortest old representation m=sum_j lambda_j y_j,
j=1,...,k, lambda_j>0. The achievable continuous weighted sum of lift
heights ranges from zero to
sum_j lambda_j floor(y_ji/p)
= (m_i-sum_j lambda_j (y_ji mod p))/p >=t.
Choose heights in their intervals giving weighted sum t, with at most
one fractional height (fill the weighted intervals in succession).
Replace that fractional height by a mixture of its adjacent integers.
This gives a representation with at most k+1 new points. No selected
point projects to m. Hence the lower and upper bounds follow.

More precisely, the index is k iff at least one shortest old
representation admits integer heights h_j, 0<=h_j<=floor(y_ji/p),
with sum_j lambda_j h_j=t. Necessity follows because exactly k terms
must project bijectively to k distinct noncentral old points; sufficiency
follows by lifting that representation. For a clean old fiber (exactly
k alternatives), write its unique primitive positive relation as
m=sum_j (c_j/C)y_j, C=sum c_j. Then the exact criterion is
the bounded integer knapsack
    sum_j c_j h_j=C t,  0<=h_j<=floor(y_ji/p).
In particular, for uniform coefficients this equation always has
a solution: every integer from 0 to the sum of the upper bounds is
a sum of integers from the individual intervals. Nonuniform
coefficients can obstruct it.

The condition m_i mod p=p-1 guarantees the capacity inequality for
every old representation. The same proof works with any positive
remainder less than p if at least one shortest representation has
sufficient weighted maximum height for the upper bound; the exact
index-k criterion and the lower bound hold for every top-lift split.

## 2. Small exact example

Use ascending size order (9,16,17,20), with total N=80. The old
center is (3,1,1,1), and the actual four alternatives are
    (0,0,0,4), (0,5,0,0), (1,0,3,1), (7,0,1,0).
Direct enumeration of 9a+16b+17c+20d=80 gives precisely these
and the center. Their primitive convex coefficients are (1,1,1,2)
over denominator 5, and their affine independence follows either
by elementary elimination or the graph proof below. At p=2 the
only alternative with positive height capacity is (7,0,1,0),
with coefficient 2 and maximum height 3. The equation 2h=5
has no integer solution. Consequently the squarefree partition
with sizes (9,16,17,18,20), total 80, has exact index five.

Explicit five-term representation, in order (9,16,17,20,18):
    (0,0,0,4,0), (0,5,0,0,0), (1,0,3,1,0),
    (3,0,1,0,2), (1,0,1,0,3),
all with coefficient 1/5. Their sum is (5,5,5,5,5). This is
a nonclean index-five example, not a claim about the minimum N_5.

## 3. Infinite explicit index-raising family

Let r>=3 be odd. Label k=r+1 coordinates H,1,2,...,r, with s=1.
Use a weighted directed graph: H points to s with weight 2 and
to every other nonhub with weight 1. Vertex s points to every
other vertex, with weight 2 toward vertex 2 and weight 3 otherwise.
Each ordinary vertex i=2,...,r has an edge to H of weight 1 and
an edge to its cyclic successor (i+1, or s for i=r), of weight 1
except the last edge r->s has weight 2. Let L be the outgoing
row Laplacian and D=L diag(1,1/2,1,...,1).
D is integer because its special column is even before scaling.
Let m=(1,3,1,...,1), c=(1,2,1,...,1).

Put Q=2^(r-2), a=5Q-1, B=((9r+15)/2)Q+1, h=B-3a,
and choose sizes
    w_H=h, w_s=a,
    w_i=B-(B+a)/2^(i-1)   (2<=i<=r-1),
    w_r=((6r+10)Q-3r-7)/2.
For these integers Dc=0 and w^T D=0: the latter follows from
2w_2=h+2a, 2w_i=B+w_(i-1) for i>=3 below r,
3w_r=B+w_(r-1), and ((3r-1)/2)a=h+w_r.
The hub balance follows from the other balances and Dc=0.
It reads (r+1)h=3a+sum_{i>=2} w_i, so N=(r+2)h.

All sizes are positive and distinct, and 2a is not an old size.
For r=3 the four sizes are (16,9,17,20). For r>=5,
a<2a<h and 2a<w_2<w_r<w_3<=...<=w_(r-1).
Here w_2=h/2+a and the comparisons of w_r with w_2,w_3 follow
from w_r=(2B-(B+a)/Q)/3. Equality of h with w_i for i<r
would give 3a=((9r+25)/2)2^(r-1-i), impossible by parity
for i<=r-2 and by 3a>(9r+25)/2 at i=r-1.
Equality of h with w_r would give
((9r-75)/2)Q+10+(9r+25)/2=0, impossible for r>=9;
r=5,7 give (h,w_r)=(124,149),(772,818).

Rank D=k-1 by the maximum principle for a strongly connected
weighted directed Laplacian. Its integer column lattice is saturated
if gcd(a,(9r+25)/2)=1. To see this, delete the hub row and column.
The ordinary block is upper bidiagonal with diagonal 2,...,2,3,
determinant 3Q. Its Schur complement with the special row/column
has determinant contribution ((3r-1)/2)3Q-(6Q-4)=h.
Thus adj(D)=c w^T because c_H=1. The gcd of all maximal minors
is gcd(w)=gcd(a,(9r+25)/2): any divisor of h,a divides B+a
and is odd, and conversely any divisor of a,(9r+25)/2 divides all
the weights by their formulas (it is coprime to 3). Smith normal
form now gives the saturation statement.

For a saturated parameter, every integer direction z with w.z=0
has the form Dt for integer t. Equivalently z=L u, with u ordinary
coordinates integers and u_s half-integral. Normalize by subtracting
min(u) from all coordinates. If the minimum occurs only at s and is
half-integral but nonintegral, all ordinary coordinates after normalization
are at least 1/2, so the special row is <=-(3r-1)/2<-3.
Thus a feasible z>=-m must have ordinary coordinates nonnegative
integers and u_s a nonnegative half-integer, with minimum zero.

If the positive support S of u has at least two elements and misses H,
the hub row is <=-2, since each positive neighbor contributes at least
one. If S contains H and at least one cycle vertex but is proper, an
outside cycle vertex has its cyclic successor in S. For an ordinary
outside vertex its row is <=-2, and for outside s its row is <=-5.
Each case violates z>=-m. Thus S is empty or a singleton.
For singleton H an ordinary predecessor forces u_H<=1; for any
ordinary nonhub the hub row forces its value <=1; for singleton s
the hub row forces u_s<=1/2. Therefore the exact old fiber consists
of m and the k alternatives m+D_j, j=H,1,...,r. They are distinct
noncentral feasible points, and the rank and positive relation c
give exact index k and a unique representation.

In the special coordinate, the s-column alternative has multiplicity
(3r+5)/2; the vertex 2 alternative has multiplicity 1, all others
zero. Thus at p=2 only the special column has positive height
capacity. Its coefficient is 2 and the denominator C=r+2 is odd.
The exact criterion 2h'=C is impossible, whereas
2 floor((3r+5)/4)>=C. The split raises the index to r+2, and all
the new multiplicities equal one. This yields an explicit index-r+2
partition at unchanged total (r+2)[((9r-15)/2)2^(r-2)+4] for every
odd r>=3 satisfying gcd(5*2^(r-2)-1,(9r+25)/2)=1.
There are infinitely many such r: take r=(2^(6j+4)-25)/9, j>=1,
so the second gcd argument is a power of 2. This family is not
asymptotically better than the existing one-hub unrestricted upper bound.

## 4. Saturation is essential

For r=29 the gcd is 13. Dividing the weights by 13 gives total
39,367,092,076 but an extra feasible direction
    (5,25,-1,0,-1,0,0,1,-1,1,-1,0,0,0,-1,0,-1,0,0,1,-1,1,-1,0,0,0,-1,0,-1,0).
Its weighted sum is zero, it satisfies z>=-m, and it is not one
of the columns of D or zero. Hence the reduced fiber is not clean,
and no raised-index conclusion is asserted for this tempting
smaller total.

## 5. Single exceptional multiplicity lower bound

A companion consequence of the full-box identity: for a clean fiber
with d=k and multiplicities all one except one M>=1,
    N >= [(M+2)k+3M-2] 2^(k-3)-M.
Indeed P=(M+1)2^(k-1) and A=(k-1)/2+M/(M+1).
Every selected single-overshoot term a_i mu(z) is <=
(M/(M+1))2^(-r_z), where r_z counts negative coordinates.
The pair-cover incidence bound gives sum_j(r_j-2)>=k-3.
Convexity, or successively consolidating the integer excess r_j-2
into one coordinate, bounds sum_j 2^(-r_j) by
(k-1+2^(-(k-3)))/4. Insert in the full-box inequality
N>=P(A-sum a_i mu(z)) to obtain the displayed expression.
This recovers the earlier one-double lower bound for M=2.

## Replay

Run python3 sims/odd_split_family_agent36.py.
It checks 100 distinct odd parameters, including five exact unbounded-partition
DP counts of the entire old fibers at r=3,5,7,9,11, the integer
knapsack obstruction and explicit split representations, and the
nonsaturated counterexample. Independent review and novelty remain
pending; no original-problem count change.
