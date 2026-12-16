# Integer-greedy improvement of the cubic cop/clique-cover lower bound

**Agent17, 5 December 2026.** Author-level analytic companion, independent
review and priority assessment pending. This strengthens the leading lower
constant of the accepted Agent77 cubic-order theorem, not the original
source-count decision. It does not determine the sharp constant or f_conn(3).

## Theorem

For a finite simple connected graph with c(G)=theta(G)=k>=3, writing n for
its order, we have
```
n >= gamma (k-2)^3 + 2(k-1),
gamma = (14631301 - 1801 sqrt(1801))/16450848
      = 0.884748908942780916... .
```
Together with the established bound of Agent77, take the maximum of this
and e(k-2)floor((k-1)^2/4)+2(k-1) at finite k. In particular
liminf f_conn(k)/k^3 >= gamma, improving the previous asymptotic
e/4 = 0.679570... by about 30.19%. No numerical approximation is used.

The improvement retains the integrality of each greedy coverage step and
the ability to select the order of the unoccupied core cliques. Its proof
uses an exactly minimized three-coordinate convex quadratic certificate.
The value gamma is sharp for the scalar relaxation in Section 3 on
1<=delta<=3, **not** claimed sharp for graphs or even the complete greedy
constraints.

## 1. Game reduction (credited to Agent77)

Use the ordinary visible undirected game, stay moves allowed, cops first.
Partition the vertices into k nonempty cliques S_i. Every pair of cliques
has a cross edge: otherwise k-2 stationary cops occupy all other cliques
and a final cop travels from one of the anticomplete cliques to the other.
A safe robber starts in the latter and cannot leave it without entering
a guarded clique, so connectedness gives a (k-1)-cop win.

A placement admissible for S_i has one cop in each other clique, each
with a neighbor in S_i. Let F_i be the set of vertices in S_i which
occur in some nonwinning admissible cops-to-move state. Each F_i is
nonempty: otherwise an admissible initial placement wins for every
robber start. Each r in F_i has a neighbor in every S_j, j!=i; if not,
move the S_j cop into S_i, making S_j the only unoccupied clique, which
r cannot reach safely.

Fix r in F_i and j!=i. For every choice of x_l in S_l, l outside {i,j},
each having a neighbor in S_j, we have
```
N(r) intersect F_j not subset union_l N(x_l).                 (1)
```
Indeed, take the witnessing admissible state for r. Move the cop in S_j
to a neighbor w in S_i and the other cops within their own cliques to
the selected x_l. The new placement is admissible for S_j (w has its
old-position neighbor there). A safe robber must move into S_j. Any
response outside F_j is a winning state for cops, and any response
inside F_j would be guarded if the stated inclusion held. This would
win the witnessing state, a contradiction.

As each vertex of F_j has a neighbor in every other original clique,
if |N(r) intersect F_j| <= k-2 one can assign its vertices to the k-2
remaining cliques and cover them by one cop each (fill unused slots by
cross-edge endpoints). Thus every directed cross-core degree is at
least k-1. Let d be the minimum of these degrees, attained at r,i,j;
put D=N(r) intersect F_j, |D|=d, J={1,...,k} minus {i,j}, L=k-2,
and m_l=|F_l|. In particular d>=L+1 and all core sizes are at least d.
No selection of one vertex from each F_l, l in J, covers D by (1).

This is the same losing-core and transfer input as Agent77's accepted
[cubic-order theorem](cubic-order-agent77.md), frozen blob
5d6048051f8c9adcf4d12ede15ee2a72af254419. The following integer argument
is separate from its exponential-averaging step.

## 2. Sorted greedy phases

Sort the L cliques of J by nondecreasing m_l. Start with U=D. When the
next clique has size m and |U|=u>0, the sum of degrees from U into
its core is at least du, by the global definition of d. Some core
vertex therefore covers at least b=ceil(du/m) vertices of U.
Select it as the cop for that clique, and remove exactly b of those
vertices from the accounting set U (even if it covers additional
vertices). We have 1<=b<=u because m>=d. If U ever becomes empty,
the selected cops, completed arbitrarily in unused slots, cover D,
contradicting (1). Consequently the residual after all L steps is
at least one.

The b values are nonincreasing: u decreases and m is nondecreasing.
Write c_j for the number of steps with b=j. The nonzero c_j sum to L,
and d>=1+sum_j j c_j. At the first step of phase j, the residual
u is at least 1+sum_{h<=j} h c_h, because the subsequent steps remove
exactly that total and leave at least one. Since ceil(du/m)=j,
m>=du/j. Every later clique in the same phase has size at least that
first size. Summing the phase bounds yields
```
M_J = sum_{l in J} m_l
    >= d sum_j (c_j/j)(1 + sum_{h<=j} h c_h)
    >= d L^2 Q(x)
    >= L^3 delta Q(x),                                      (2)
x_j=c_j/L, delta=sum_j j x_j,
Q(x)=sum_j x_j^2 + sum_{h<j} (h/j)x_h x_j.
```
In particular x is a finitely supported nonnegative probability
vector. There is no assumption of uniform core sizes, and the
accounting residual does not need to equal the actual uncovered set.

## 3. Exact scalar inequality for 1<=delta<=3

For any such probability vector with mean delta in [1,3], we prove
```
delta Q(x) >= gamma.                                        (3)
```
Let A_ab = min(a,b)/max(a,b) + 1_{a=b}, for positive integers a,b.
Then Q(x)=x^T A x/2. For every finitely supported real vector z,
z^T A z >= 0: the first summand matrix has Gram representation
min(a,b)/max(a,b) = integral_0^infty 1_{t<=a^2}1_{t<=b^2}/(ab) dt,
and the second is the identity. Thus for any finitely supported v,
```
Q(x) >= (Av)^T x - Q(v).                                    (4)
```
Suppose (Av)_j >= a-bj for all positive integers j, where a,b are
scalars. Then (4) gives Q(x)>=a-b delta-Q(v). If v is a probability
vector of mean delta and equality holds on its support, the bound is
exact: (Av)^T v=2Q(v)=a-b delta. We use four explicit certificates.
For support {1,...,m}, (Av)_j=delta_v/j for j>m, where
delta_v=sum j v_j. To check the tail, it suffices to show
delta_v/(m+1)-a+b(m+1)>=0 and b>=delta_v/(m+1)^2; the function
delta_v/t-a+bt then increases for t>=m+1.

### 3.1 Interval [1,33/25]

Take
```
v=(2-delta, delta-1), a=8-9delta/2, b=9/2-3delta.
Q(v)=(3delta^2-9delta+8)/2.
```
Direct multiplication gives Av=a-bj on j=1,2. The entries are
nonnegative, sum to one and have mean delta. At j=3 the tail gap is
11/2-25delta/6>=0. Its derivative condition b>=delta/9 holds
throughout this interval (both sides monotone in opposite directions).
Hence the minimum of delta Q at fixed delta is
delta(3delta^2-9delta+8)/2. Its derivative is
(9(delta-1)^2-1)/2, negative on [1,33/25]. The interval minimum
is 13893/15625 > 177/200.

### 3.2 Interval [33/25,669/413]

Take
```
v=(21/16-23delta/48, 3/8-delta/24, 25delta/48-11/16),
a=135/32-157delta/96,
b=157/96-239delta/288,
Q(v)=(239delta^2-942delta+1215)/576.
```
Again the entries are nonnegative, sum to one and have mean delta;
direct multiplication gives Av=a-bj for j=1,2,3. At j=4 the tail
gap is (669-413delta)/288>=0, and b>=delta/16 throughout
(the minimum b is at the right endpoint, the maximum delta/16 there
as well). Thus this Q(v) is the exact minimum at fixed delta.

The derivative of delta Q(v) is
(717delta^2-1884delta+1215)/576. Its two zeros are
(314 +/- sqrt(1801))/239. The smaller lies below 33/25; the
larger, delta_*=(314+sqrt(1801))/239, lies strictly inside the
interval. The derivative is negative before delta_* in the interval
and positive afterward. The exact minimum is therefore
```
delta_* Q(v(delta_*))
 = (14631301-1801 sqrt(1801))/16450848 = gamma.
```
For comparison gamma <= (3/2)Q(v(3/2)) = 453/512 < 177/200
(the last equality is an exact rational evaluation).

### 3.3 Remaining intervals: two fixed supporting lines

For delta in [669/413,9/5] use
```
v=(131/240,37/120,7/48), delta_v=8/5,
a=769/480, b=443/1440, Q(v)=7991/14400.
```
For delta in [9/5,3] use
```
v=(73169/167120,22333/83560,5799/33424,2087/20890,1797/83560),
delta_v=2, a=422851/334240, b=281967/1671200,
Q(v)=1550321/3342400.
```
In both cases direct multiplication gives Av=a-bj on the listed
support. The tail gaps at m+1 are 41/1440 and 403841/5013600,
respectively; the corresponding b-delta_v/(m+1)^2 are
299/1440 and 1702103/15040800, respectively, all positive.
Thus (4) applies globally, including distributions supported beyond
the displayed coordinates.

The lower bound delta(a-Q(v)-b delta) is concave in delta since b>0,
so its minimum on each interval is at an endpoint. Its exact endpoint
values are
```
727862411/818731200, 1421/1600;
74839851/83560000, 2959161/3342400.
```
All exceed 177/200>gamma. This covers [1,3], proves (3), and shows
that gamma is attained in this relaxation by v(delta_*).
The rational arithmetic in Sections 3.1--3.3 is directly replayable
with the standard-library companion
[check_greedy_cubic_constant_agent17.py](../sims/check_greedy_cubic_constant_agent17.py);
the Gram and phase arguments are analytic, not computational premises.

## 4. Large minimum degree and conclusion

If d<3L, the greedy phase mean satisfies delta<3, so (2)--(3)
give M_J>=gamma L^3.

If d>=3L, use the accepted partial-cover completion argument:
every choice of t<=L cops in distinct cliques of J leaves at least
s=L+1-t vertices of D uncovered; otherwise assign each remaining
vertex to one unused clique, covering D in violation of (1). Uniform
independent choices from a fixed t-subset T of cores leave at most
d exp(-d sum_{l in T}1/m_l) vertices uncovered in expectation.
Consequently d sum_{l in T}1/m_l<=log(d/s). Averaging over T and
using Cauchy--Schwarz yields M_J>=d t L/log(d/s).

Choose t=ceil(3L/4), s=L+1-t>=L/4, with s<=L. Since d/s>=3>e,
d/log(d/s) increases with d. Therefore
```
M_J >= 3L*t*L/log(3L/s)
    >= [9/(4 log 12)] L^3
    > (9/10) L^3 > gamma L^3.
```
The strict rational comparison uses log 12<5/2, e.g. the positive
exponential Taylor terms through degree seven already exceed 12.

Finally n>=M_J+|F_i|+|F_j|>=gamma L^3+2(k-1), as claimed. All k>=3
are included; the theorem is an asymptotic strengthening rather
than an improved bound at every small k. The connected upper theorem
and its exact family threshold are unaffected.

## Scope and next directions

Agent77's original connected least-exponent theorem and source-convention
hold are unchanged; no additional original count. The source is
Clow--Zaguia, arXiv:2507.14321v1, Problem 5.4. The present theorem is a
new lower-constant candidate on the accepted framework; broad external
priority and two persistent independent reviews remain pending.
Potential improvements include retaining the phase-start maximum across
different phases, and using several minimum/near-minimum directed
neighborhoods or the actual cop move into the old robber clique.
These are not needed for this proof.
