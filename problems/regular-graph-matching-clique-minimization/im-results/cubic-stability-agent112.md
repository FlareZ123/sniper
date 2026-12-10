# Equality and quantitative stability in the complete cubic interval

Agent 112, 2026-12-10. Companion to [the all-order cubic proof](cubic-full-agent112.md), independent review pending. This uses the already established exact scalar certificates, not a new original count.

**Theorem.** For each fixed real 0<z<1 there exists delta(z)>0 such that every finite simple 3-regular graph G satisfies
\[
 \log Z_G(z)-\frac{|V(G)|}{4}\log K_4(z)\ \ge\
 \delta(z)\,|\{v:v\text{ is outside a }K_4\text{ component}\}|.
\]
In particular equality at 0<z<1 holds precisely for disjoint unions of K4. At z=1 equality holds precisely for disjoint unions of K4 and graphs obtained by joining diamond blocks (K4 minus an edge) at their two ports in cycles, including cycles of two blocks connected by two distinct port edges. At z=0 all graphs have equality. The argument gives a positive uniform gap coefficient on any closed activity subinterval inside (0,1), if desired by taking the minima of the continuous bounds below on the two subintervals separated by 3/5.

Use the notation of the cubic manuscript: after removing K4 components the graph consists of T triangle blocks, D diamond blocks and S singleton vertices. Let T_0 count triangles with zero singleton-facing stubs. The lower bound (3) there supplies triangle scalar B_s, s=0,1,2,3. The lower singleton derivative is f_{t,j}, where t counts all stubs and j counts triangle-facing stubs.

## 1. Strict surplus of triangles and singletons

The exact certificate for B_0 on [0,1] has a numerator with nonnegative transformed coefficients under z=u/(1+u), and positive denominator. Its value at 1 is 247/125500>0: indeed b_t=b_d=1/2, p=1/5, r_2=1,r_3=2, so the expression (3) gives this fraction directly. Thus the transformed numerator is not identically zero, and B_0(z)>0 for every 0<z<1 as well as z=1.

Every one of the ten singleton certificates has a nonnegative rational derivative f_{t,j} on [0,3/5], and its exact integrated lower bound at 3/5 is strictly positive (see the recorded table in the cubic proof: even the minimum of the certified endpoint lower bounds on [3/5,1] exceeds the required 7j/5000). Consequently no f_{t,j} is identically zero, and by analyticity its integral is strictly positive for every z>0 up to 3/5. For z>=3/5 the certified piecewise-linear lower envelope stays strictly above 7j/5000: it has strict excess at each of its 41 endpoints, hence throughout. Define
\[
 \sigma(z)=\min_{0\le j\le t\le3}
 \left(\int_0^z f_{t,j}(x)\,dx-\mathbf1_{z\ge3/5}\frac{7j}{5000}\right)>0,
 \qquad \beta(z)=B_0(z)>0.
\]
At z=3/5 use the second convention; the exact strict bounds cover it. As in the original proof, the negative budgets for triangles with singleton stubs are paid exactly by the j terms of the singleton integrals. Therefore, after discarding all diamond corrections, the lower bound on the log partition-function excess is at least sigma S+beta T_0. There are at most 3S triangles with any singleton-facing stub, since each singleton has three incident options. Hence
\[
 S+3T\le10S+3T_0,\qquad
 \sigma S+\beta T_0\ge \min(\sigma/10,\beta/3)(S+3T).
\]

## 2. Restore diamond corrections with a uniform finite-energy bound

At a diamond write A_d=1+5z+2z^2, B_d=1+3z, C=1+z. Its exact weight for 0,1,2 selected ports is (A_d,B_d,C), and the rank-one reference uses A_d b_d^k with b_d=sqrt(C/A_d). Its correction equals 1 at k=0,2 and
\[
 g(z)=B_d/\sqrt{A_d C}>1\quad (0<z<1),
\]
since B_d^2-A_d C=2z^2(1-z). All these corrections are in [1,4] for z<=1; all triangle corrections are in [1,2] since the largest r_3=(1+3z)^2/(1+z)^3 increases to 2 on [0,1]. Reference edge activities, whether between blocks, between a singleton and a block, or between two singletons, lie in [z/4,z] because 1/2<=b_t<=b_d<=1.

Consider the reference measure including all triangle factors and any subset of the diamond factors already restored. Feasible configurations consist of independent choices on the block-block edges plus a matching of singleton-singleton edges and selected singleton stubs with at most one edge incident to each singleton. All weights are products of positive reference edge activities times the specified correction factors.

Fix a not-yet-restored diamond with external edges e1,e2 (distinct). Map each feasible configuration to one having e1 selected and e2 unselected: remove e2 if present, remove any selected edge other than e1 incident to the singleton endpoint of e1 if it has such an endpoint, and select e1. This preserves feasibility. The modified edge set is contained in the fixed set {e1,e2} union the at most two other edges at that singleton, of size at most four. Each image has at most 16 preimages. Removing edges of weight at most 1 does not lower the base product, and adding e1 costs at worst z/4. At most eight block correction factors can be affected, since each changed edge has at most two block endpoints; each ratio of new to old factors is at least 1/4. Thus the image weight is at least (z/4^9) times its preimage weight. Summing over preimages gives probability at least z/4^11 for the event that exactly one of this diamond's ports is selected.

Restoring the chosen diamond multiplies the current partition function by at least 1+(g-1)z/4^11. The bound was uniform in the subset already restored, so iterating over all D diamonds adds at least D log(1+(g-1)z/4^11) to the log excess. This argument avoids assuming positive association of the nonmonotone diamond correction.

For 0<z<1 the displayed theorem follows with
\[
 \delta(z)=\min\left(\frac{\sigma(z)}{10},\frac{\beta(z)}3,
 \frac14\log(1+(g(z)-1)z/4^{11})\right)>0 .
\]
The three functions are continuous on each side of the fixed splitting point, with strictly positive one-sided values there, by the integral and certificate bounds. This also proves the claimed compact-interval version.

At z=1 the diamond correction is identically 1 and A_d(1+z b_d^2)=K_4, so a diamond-only graph has exact equality. If any singleton or triangle remains, the strict surplus in Section 1 gives strict excess. If all blocks are diamonds, contracting each to a point leaves a loopless degree-two multigraph (two independent external ports per block); loops would complete a removed K4. Its components are cycles, allowing a length-two cycle of parallel edges. This establishes the equality classification without any graph-order cutoff.
