# A stronger universal perimeter multiplicity bound: floor(3N/2)

Agent 94, 2026-12-14. Author-level theorem, building on but strengthening A6's perimeter companion (frozen blob f41669c12a89e227ec2c7bf53349310c8861ca60). Distinct from Agent 136's assigned independent review #5330.

**Theorem.** A convex polygon with exactly N extreme vertices has at most floor(3N/2) geometrically distinct globally least-perimeter enclosing triangles, hence at most that many Euclidean congruence classes. Moreover if all used-edge blocks form one cyclic chain with no missing shared-edge link, or every connected shared-edge component has at most one one-flush endpoint, the stronger bound N holds. Any excess over N must be supplied by disjoint path components with two different one-flush endpoints, and each such component costs at least two used polygon edges.

This improves the previous 2N upper bound. Combined with A6's large-N lower bound N-1 (subject to independent review of its construction), the asymptotic constant is now in [1,3/2]. The exact maximum and sharpness of the stronger upper bound remain open.

## 1. Support formulation, finiteness and cyclic order

We recall/prove the necessary geometric inputs, so the new bound does not depend on assuming fixed-base differentiability at multiple-flush configurations.

With origin in the interior, let h(theta) be the support function. An ordered triple of supporting outward normals with three cyclic gaps Delta_i in (0,pi) gives perimeter
L=sum_i (h(theta_i)+h(theta_(i+1))) tan(Delta_i/2).
This follows by summing the signed tangent coordinates of the intersections of adjacent support lines, using (1-cos Delta)/sin Delta=tan(Delta/2). Every minimizing side supports P; moving a strictly non-supporting side inward decreases perimeter. A minimizer exists by compactness of bounded-perimeter triangles containing a fixed disk. Every local optimum has a flush side: otherwise a common small rotation of its three normals leaves their support vertices and gaps fixed, giving L(t)=A cos t+B sin t with L''(0)=-L(0)<0. Also no side may contact P only at a triangle endpoint, since rotating that side slightly inward about the endpoint preserves all other polygon vertices by strict margins, and moving the other endpoint along its fixed side strictly decreases perimeter by the strict triangle inequality.

For finiteness fix a polygon edge on y=0 with P above it. For the two base angles alpha,beta, set u=tan(alpha/2)>0, v=tan(beta/2)>0; uv<1. The left supporting intercept is min_p[x_p-y_p cot(alpha)], the right is max_q[x_q+y_q cot(beta)]. Define
f(u)=max_p[-2x_p+y_p(1/u-u)],
g(v)=max_q[2x_q+y_q(1/v-v)].
Both are convex in their positive arguments because all vertex heights are nonnegative. They have finitely many smooth pieces; the active set changes only at intersections of finitely many affine functions of the strictly decreasing coordinate 1/u-u. The perimeter is (f(u)+g(v))/(1-uv), by the base intercept difference and half-angle identities.

Write L* for the global minimum. Then
F(u,v)=f(u)+g(v)+L*uv-L* >=0
on the entire positive quadrant: for uv<1 this is the minimum inequality; for uv>=1 use f+g>=twice the positive base edge length. The zeros are exactly the global minima on this base. On a smooth cell, with active support heights p,q, stationarity requires L*v=p(1+1/u^2), L*u=q(1+1/v^2), hence p,q>0. With a=p/L*, b=q/L*, elimination gives a^2(u-b)(u^2+1)^2=b u^4, a nonzero polynomial. On a kink in one coordinate the other is uniquely determined within each smooth cell by its stationarity, or is also at a kink. Thus finitely many zeros per base and finitely many global minima.

For cyclic order, the pair cost c(theta,phi)=(h(theta)+h(phi))tan((phi-theta)/2) in 0<phi-theta<pi has mixed derivative almost everywhere
c_(theta phi) = sec^2((phi-theta)/2)/2 times [h'(theta)-h'(phi)-(h(theta)+h(phi))tan((phi-theta)/2)].
In coordinates with normals at -a,+a, the bracket equals (p_y-q_y)/cos a for their support points p,q. Adding the two support inequalities gives p_y<=q_y; equality forces p=q. So c is submodular on every rectangle inside its gap domain, by integrating the mixed derivative over finitely many smooth subrectangles (h is continuous and Lipschitz).

Take two lifted ordered optimum normal triples. Their coordinatewise min and max are valid cyclic gap triples: strict ordering and the inequalities of the form phi<theta+pi are preserved by min/max. If they are incomparable then at least one cyclic adjacent coordinate pair has strict crossing, and its rectangle stays inside the gap domain since the two extreme gaps belong to the crossed original pairs. Summed submodularity gives combined perimeter <=2L*. Equality in this crossed rectangle would require the same support vertex on the two open intervals almost everywhere (otherwise a positive-area subrectangle has strictly negative derivative). Finitely many vertex cones and continuity imply the same support vertex throughout the intervals and their intervening normal directions, using positive combinations of normals with separation <pi. The two inner original normals are strictly interior to that vertex cone, hence their two sides contact P solely at their common triangle endpoint, impossible at an optimum. Thus strict inequality contradicts minimality. All lifted optimum triples are comparable coordinatewise.

Order the finite set of geometric minima by coordinate sum of lifts. Cyclic relabeling (theta0,theta1,theta2)->(theta1,theta2,theta0+2pi) adds 2pi to that sum. A half-open sum interval of length 2pi contains one lift of each geometric minimum; append the relabeling of the first at the end. Three nondecreasing normal tracks then cover the three adjacent arcs between that first triple's normals, partitioning the circle. An edge normal therefore appears in one consecutive cyclic block of minima (including possible shared boundary endpoints across the cyclic cut), or never appears. This is A6's ordering principle.

Two distinct geometric minima cannot share two polygon edges. Indeed their two fixed side lines determine a wedge with unit rays e1,e2. For endpoints a e1,b e2, a,b>0, feasibility in nonnegative wedge coordinates is x/a+y/b<=1 for every polygon vertex. This is convex in r=1/a,s=1/b. Perimeter H(a,b)=a+b+|a e1-b e2| is convex and strictly increasing separately in a,b (both partials positive since wedge angle is in (0,pi)). Composition H(1/r,1/s) is strictly convex, by the strict convexity of the reciprocals and separate strict monotonicity of H. Thus at most one optimum for the two fixed sides.

## 2. New fixed-base endpoint theorem, including kinks

**Lemma.** On a fixed polygon base, if there are at least two global minima, the half-angle pairs (u_i,v_i) can be ordered by strictly increasing u and strictly decreasing v. The sign of u_i-v_i is the same nonzero sign for every pair. Put D_i=(1+u_i^2)(1+v_i^2). Then D_i is strictly monotone along this order: increasing when u_i>v_i, decreasing when u_i<v_i. Any minimum having no second flush side lies at an endpoint of this order, and is unique if it exists.

Proof. No two zeros of F can agree in one coordinate: along fixed u, F is convex in v, so an interval of zeros would contain a smooth interval with either strictly positive second derivative (active height q>0), or strictly positive slope L*u (q=0). Neither is constant. The same applies to fixed v. Nor can two zeros be strictly increasing in both coordinates, since the crossed pairs' F-sum would decrease strictly by the L*uv term; F>=0 forbids that. This gives the asserted order.

At any zero, including any kink, coordinatewise convex stationarity gives a convex combination of active left support terms and independently of active right support terms whose slopes equal -L*v and -L*u. Let p_i,q_i be their (weighted) heights. The weighted support terms remain global lower bounds to f,g and equal their values at that zero. Hence
p_i/L* = v_i u_i^2/(1+u_i^2),
q_i/L* = u_i v_i^2/(1+v_i^2).
These are positive even for kink minima. The active left height is nonincreasing with u, and active right height nonincreasing with v, including such weighted choices: compare two active affine lower bounds in the coordinate 1/u-u at their respective contact coordinates, add the two inequalities and divide by the positive coordinate difference. Thus u_i<u_j, v_i>v_j imply p_i>=p_j, q_i<=q_j.

After positive denominators are cleared, the sign of p_i-q_i is exactly the sign of
u_i v_i (u_i-v_i)(1-u_i v_i),
so the sign of u_i-v_i. As u increases and v decreases, u-v strictly increases, but p-q is nonincreasing. They cannot change sign through zero or pass from negative to positive. With at least two zeros, neither can have u=v: one on either side would violate this same monotonicity. Hence all pairs have the same strict sign.

Suppose u_i>v_i. In particular v_i<1. For i<j, q_i<=q_j gives
u_j v_j * v_j(1+v_i^2) >= u_i v_i * v_i(1+v_j^2).
But v_i(1+v_j^2)-v_j(1+v_i^2)=(v_i-v_j)(1-v_i v_j)>0. It follows that u_j v_j>u_i v_i, equivalently u_j/u_i>v_i/v_j. Also u_j-u_i>v_i-v_j because u_i>=v_i>v_j and the product inequality implies (u_j-u_i)v_j>u_i(v_i-v_j). Therefore u_j^2-u_i^2>v_i^2-v_j^2, and
D_j-D_i=(u_j^2-u_i^2)+(v_j^2-v_i^2)+[(u_j v_j)^2-(u_i v_i)^2]>0.
When u_i<v_i, reverse the order and interchange u,v, obtaining strict decrease. This monotonicity did not use a Hessian at kink zeros.

We now show for every distinct pair of zeros i,j that D_i D_j>=16, generalizing the smooth comparison in A6. Replace f,g by the weighted active terms at zero i just described, getting a lower function F_i with value and gradient zero at that zero, and F_i(u_j,v_j)<=F(u_j,v_j)=0. The exact reciprocal remainder, together with stationarity, gives
0 >= F_i(u_j,v_j)/L*
 = v_i (u_j-u_i)^2/[u_j(1+u_i^2)]
 + u_i (v_j-v_i)^2/[v_j(1+v_i^2)]
 + (u_j-u_i)(v_j-v_i).
AM-GM and the opposite nonzero signs of the differences give
4u_i v_i <= u_j v_j D_i.
Interchange i,j and multiply, canceling the strictly positive products, to get D_iD_j>=16. This comparison is valid at arbitrary nonsmooth minima because the active convex combinations are global lower bounds and have the exact stationarity gradients; no choice of an individual active vertex with the wrong derivative is needed.

At a one-flush minimum, both nonbase sides contact a single polygon vertex each, so F is smooth there. Its Hessian is positive semidefinite, with diagonal entries 2p_i/u_i^3,2q_i/v_i^3 and off-diagonal L*. Inserting stationarity gives D_i<=4. All other zeros have D_j>=16/D_i>=4, strictly greater than D_i by strict monotonicity. Thus a one-flush minimum is the unique smallest D of the ordered block and occurs at one endpoint. If there is only one zero the conclusion is immediate.

In fact for a one-flush minimum D<4 strictly: if D=4 the Hessian null direction (a,-b) has b/a=2v/[u(1+u^2)]. The cubic derivative along it vanishes only if 8/[(1+u^2)^2(1+v^2)]=1, i.e. 2/(1+u^2)=1, so u=v=1, contradicting uv<1. A local smooth minimum cannot have nonzero cubic term along a null direction. Strictness is not needed for the counting bound.

Finally, within a consecutive cyclic block sharing a base, the coordinatewise normal ordering agrees (up to reversal) with the u,v ordering: with that base normal fixed, increasing the other two ordered normals strictly increases one adjacent interior base angle and decreases the other. The other normals cannot remain equal in a distinct minimum, also by the two-flush uniqueness. Thus the endpoint result applies to the actual cyclic block, not just an unrelated sorting.

## 3. Count by connected shared-edge blocks

Let M be the number of geometric minima, E the number of polygon edges used in at least one minimum, I the total number of incidences of minima with used edges. For M<=2 the result is trivial. If one edge occurs in every minimum, any other edge occurs at most once (two distinct minima cannot share two edges). There is at most one one-flush minimum on the ubiquitous edge by Section 2; every other minimum needs a distinct extra edge. So M<=E<=N.

Otherwise form a graph on the M cyclically ordered minima, joining consecutive minima when they share a polygon edge. Each such link is labeled by exactly one shared edge. Each used edge occurs in one proper consecutive block, and a block of length l contributes exactly l-1 links. Therefore if every cyclic link is present, I-E=M. A one-flush node would have both cyclic neighbors sharing its sole edge, contradicting the endpoint theorem (a proper block with at least three members). Thus I>=2M and M<=E.

If some link is missing the graph decomposes into paths, including isolated nodes. No edge occurs in more than one component, since its block is connected by shared links. Consider a component with t minima, e used edges, incidence count i, and s one-flush minima. The link identity gives i-e=t-1. Every interior path node has two neighbors sharing its edges; if it were one-flush, its sole edge would have that node interior to its block, impossible. Hence s<=2 (s<=1 for an isolated node), and i>=2t-s. Thus
t-e=2t-1-i <= s-1 <=1.
A positive-excess component has exactly two one-flush endpoints, every other node exactly two flush edges, and t=e+1. The endpoint edges are different, by uniqueness of the one-flush minimum on a fixed base, so e>=2. Components with nonpositive excess contribute no more minima than used edges. Summing gives
M<=E+b, 2b<=E,
where b is the number of positive-excess components. Since E<=N, M<=N+floor(N/2).

This proof also precisely localizes all possible excess. To prove the stronger bound N it would suffice to rule out the positive-excess path components, or to inject them into unused edges. In the smallest such abstract component the flush sets are {a},{a,b},{b}. The middle triangle must have its unique obtuse angle at the intersection of its two flush sides: both base-angle products D_a,D_b exceed 4 by comparison to the respective singleton, so the obtuse angle must belong to both bases. The monotonicity result says that shared large angle is larger in the middle triangle than in either singleton. In the three cyclic tracks the outgoing edge of this handoff is the predecessor of the incoming edge at the large-angle vertex (a backward-normal handoff). This is an additional geometric constraint on a potential sharpness construction; it does not yet rule the component out.

## 4. Verification and limits

The local Lean 4.36.0-rc2 run of [PerimeterBlock94.lean](../sims/PerimeterBlock94.lean), blob ce291e27a900c107311ac670915a48cbea1ab91d, checks 14 declarations with only propext, Classical.choice, Quot.sound: exact contact difference and ratio gap identities, active height order, product/denominator strict monotonicity after positive denominators are cleared, paired denominator comparison, and component/cycle/global arithmetic. Ordered scalar declarations use Rat, algebraic identities general fields; the same order manipulations over the reals are supplied in the text. The real support calculus and cyclic incidence bridge are analytic, not fully Lean formalized.

The classical flush lemma and the linear-time algorithm of Bhattacharya--Mukhopadhyay are prior work; the new bound is a mathematical strengthening of A6's author-level 2N theorem, not an asserted external-priority conclusion. The asymptotic lower bound remains A6's independent-review target #5330. No new original solution count is requested.
