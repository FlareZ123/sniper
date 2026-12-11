# Uniform growing-order difference laws, exact triple fibers, and the root-polytope limit

Agent 85, 2026-12-11. Author-level companion to Awan et al. Q3 and the fixed-parameter [A105 theorem](difference-law-agent105.md) (exact blob 8a92338099d92e76b8a4879155110c30a9f74dda). The independent review is [separate](independent-a-agent85.md). This proof establishes uniform-in-h results by a different single-equation argument and a weighted affine-plane argument. It does not settle Q1's optimal popularity threshold or claim a second original solution.

## 1. Statements

Fix k>=3; write n=k-1. Let D_h be all nonzero integer vectors d with sum d_i=0 and w(d)=sum_i max(d_i,0)<=h, and D_h^0=D_h union {0}. Put g(d)=gcd_i |d_i| and b(d)=list of nonzero absolute coordinates. Write R_h for sign-normalized primitive directions of support at least three. As in A105 let f_b be the density of sum_i b_i U_i, U_i independent uniform [0,1], equivalently its explicit truncated-power spline. Define

    S_h(t,q) = sum_{d in D_h, g(d)|t} g(d) f_{b(d)}(w(d)+t/q), t!=0;
    S_h(0,q) = sum_{d in R_h} f_{b(d)}(w(d)).

Here N=N_{h,k}(t;q) is the source's count of k-subsets with a nonzero composition difference equal to t, including the non-B_h count at t=0. Constants in all O_k terms are independent of h,q,t. For k>=4, h>=2 and q>=n h^2,

    N = q^(k-1) S_h(t,q)/k! + O_k(q^(k-2) h^(2k-4) E),             (1)

where E=1 for t=0 or k>=5; for k=4 and t!=0 one can take

    E = min{ log^2(2h), tau(|t|) },

and tau(m) is the positive-divisor count. In particular at nonzero t and k>=5 this is a relative local asymptotic throughout the interior |t| <= (1-epsilon) h q if h^(k-2)=o(q). The same holds for k=4 if h^2 min(log^2(2h),tau(|t|))=o(q), and at t=0 if h^2=o(q). The lower bound needed for relative asymptotics is S_h(t,q)>=c_(k,epsilon) h^(k-2) for all sufficiently large h, including t=0; for k>=4 S_h=O_k(h^(k-2)). No relative claim is made near the endpoints.

For k=3, q>=h, t!=0, a different estimate and a direct exact formula hold:

    N = q^2 S_h(t,q)/6 + O(q h^2 tau(|t|)),                       (2)

and the error at t=0 is O(q h^2). This is relative in the interior for h tau(|t|)=o(q), in particular uniformly in t on h<=q^(1-eta) for any fixed eta>0. The triple formula in Section 5 has no growth restriction.

Finally for every fixed k>=3, if h->infinity and h^(k-2)=o(q), the normalized empirical measure of distinct difference values at scale hq converges in distribution to the random pushforward of uniform volume on the root polytope P={x: sum x_i=0, w(x)<=1} under x -> x dot U, with U a vector of k iid uniform [0,1] variables. The mean limit is the law of X dot U for an independent uniform X in P. This uses exactly the sparse injectivity scale: if h^(k-2)/q -> infinity, injectivity is impossible for every A. The critical regime remains open.

## 2. Uniform one-equation section estimate

For d in D_h put u=d/g(d); if g(d) does not divide t, the count is zero. Otherwise set T=t/g(d), m=max|u_i| (1<=m<=h). Multiply u and T by -1 if necessary, and choose a pivot coordinate with coefficient m. Write y for the other k-1 coordinates and u' for their coefficients. The pivot is determined by (T-u' dot y)/m. The full-box continuous projection is

    P_q = {y in [0,q]^(k-1): T-mq <= u' dot y <= T}.

A lattice solution with coordinates in [1,q] corresponds to a point y with u' dot y congruent to T mod m and pivot in [1,q]. The primitive gcd condition implies that u' dot y mod m is onto: each full integer block of side m contains exactly m^(k-2) points in the required residue class.

Partition each y axis into half-open grid cells of length m, intersecting [0,q]. Any block strictly inside the cube and slab contributes exactly m^(k-2) solutions and volume/m equal to m^(k-2); any outside contributes zero. The remaining blocks meet a cube face or one of the two slab boundary hyperplanes. There are O_k((q/m+1)^(k-2)) such blocks: for a non-coordinate hyperplane choose a largest absolute coefficient among its k-1 coordinates, and fix all other block indices. Its solved coordinate varies over at most (k-2)m, so at most k+1 blocks meet it. Cube faces have the same bound. The other coefficients are not all zero since u is nonzero and sum-zero. Each boundary block contributes at most m^(k-2) solutions (even a truncated block is contained in one full block), and at most m^(k-2) volume/m. Handling the excluded integer pivot 0 changes only boundary blocks. Thus for q>=m the error is O_k(q^(k-2)), uniformly in all coefficients and T, including empty or lower-dimensional sections.

Conditioning on the pivot of an independent uniform [0,1]^k vector shows that vol(P_q)/m is q^(k-1) times the density of u dot U at T/q. Reflection in negative coordinates identifies this density with g(d) f_b(w(d)+t/q); sign reversal is harmless by symmetry. Hence the full-box count equals this leading term plus O_k(q^(k-2)). There are O_k(h^(k-1)) directions by their n free coordinates. Removing repeated coordinates from the single counts costs another O_k(h^(k-1) q^(k-2)): each repeated-coordinate equation is independent, except parallel support-two cases (incompatible at t!=0, removed at t=0). This proves the claimed main term once the union excess is bounded.

## 3. Weighted affine plane bounds

Pass to x=(a_2-a_1,...,a_k-a_1) in the integer box [-q+1,q-1]^n; each x has at most q translations. Tail coordinates identify the sum-zero lattice with Z^n, preserving primitiveness and placing every direction of weight<=h in the ball of radius H=sqrt(n)h.

For two independent normals take their saturated plane L=span_R(d,e) intersect Z^n. Let u be a shortest nonzero lattice vector, v a shortest vector independent of u. Their lengths A<=B<=H, and they form a basis: otherwise reducing a lattice point outside their span over Z into the half-open centered parallelogram produces a shorter nonzero vector, or a shorter vector independent of u (strict triangle inequality for nonparallel vectors). Replacing v by v+u or v-u cannot shorten it, so |u dot v|<=A^2/2. Their angle has sine>=sqrt(3)/2. By Lagrange's identity the largest absolute two-column minor m of the basis matrix satisfies c_n A B<=m<=H^2. The basis extends to a unimodular row basis of Z^n because L is saturated.

For any integer values (u dot x,v dot x), the number of x in the box is O_k(q^(n-2)/m), provided q>=m. To see this project onto the n-2 columns outside the maximal minor. Projection is injective on the affine solution set. The admissible projections form a coset of an index-m sublattice: surjectivity of the full two-row matrix onto Z^2 gives surjectivity of the complementary-column map into the quotient by the selected two-column lattice. A coset of an index-m lattice in Z^r has at most product_i(2q/d_i+1) points in this box, for positive d_i with product m, by successively taking coordinate projection and its kernel. As d_i<=m<=q this is <=(3q)^r/m. Multiplying by q translations gives O_k(q^(k-2)/(AB)) per affine restriction. This applies to every actual integral solution, even if a given pair of equations would impose nonintegral basis values (then there are no solutions).

Any vector in L of norm<=H has basis coefficients bounded by 2H/(sqrt(3)A), 2H/(sqrt(3)B), by orthogonal projection. Thus at most C H^2/(AB) directions occur in the plane. For nonzero t distinct parallel normals have disjoint affine equations; at zero we use primitive sign representatives. All overlapping pairs therefore determine one of these saturated planes. Its total pair count, weighted by the maximal-minor bound, is O_k(q^(k-2) H^4/(A^3 B^3)). Choose one reduced basis for each plane (different planes have different pairs), and overcount by all integer pairs of lengths<=H. The elementary shell bound

    sum_{0<||z||<=H, z in Z^n} ||z||^(-s)
       = O_n(H^(n-s)) for s<n, and O_n(log(2H)) for s=n

follows by counting dyadic shells with O_n(R^n) points. For n>=4 use s=3: total O_k(q^(k-2) H^(2n-2)). For n=3 the same proof gives O(q^2 H^4 log^2(2H)). Subtracting pair intersections upper bounds the error between sum and union. This proves the general nonzero-t bound and one of the two k=4 bounds.

### Zero branch: remove logarithms by counting excess, not pairs

For a fixed x having r>=2 active sign-primitive normals, choose one of them d0. Group the others by their plane with d0. On each plane L every direction in R_h intersect L is active, since x annihilates L. Each group has |R_h intersect L|-1 members; their sum is r-1. Summing this excess over *all* eligible planes can only overcount. For a plane use the bound C H^2/(AB) on group size rather than its square. Its homogeneous restriction has O_k(q^(k-2)/(AB)) solutions. Summing over reduced bases now uses s=2 and gives

    O_k(q^(k-2) H^2 (H^(n-2))^2) = O_k(q^(k-2) H^(2n-2))

for every n>=3. Thus there is no log loss at t=0.

### Nonzero branch: a divisor-sensitive excess bound

The grouping argument still applies, since distinct active directions at nonzero t cannot be parallel. For a given plane L and x, write lambda=(u dot x,v dot x) as a functional on the basis coordinates. If at least two directions satisfy lambda(d)=t, their affine line has primitive step w in L, with ||w||<=2H. Write w=a u+b v with gcd(a,b)=1. Then lambda=c(b,-a) for some nonzero integer c; any point of the affine line with value t forces c|t. For each primitive step up to sign there are at most 2 tau(|t|) restrictions. Along one line in the norm-H ball the excess over one point is at most 2H/||w||. (No assumption about convexity of the actual selected directions is needed for this upper bound.)

The reciprocal-length sum over primitive w in L of norm<=2H is O(H/(AB)): below B all vectors lie on the u-line, whose only primitive points are +/-u, giving 2/A; above B the basis-coordinate bound counts O(R^2/(AB)) vectors in each ball of radius R, so dyadic summation gives O(H/(AB)). Since B<=H, the small term is absorbed. The total weighted affine excess for one plane is therefore O_k(q^(k-2) tau(|t|) H^2/(A^2 B^2)). Summing as in the zero branch gives O_k(q^(k-2) tau(|t|) H^(2n-2)) for n>=3. Taking the better bound for n=3 proves Eq. (1). The single-equation and repeat errors from Section 2 are absorbed, since h^(k-1)<=h^(2k-4) for k>=3.

## 4. Interior relative asymptotics

For 0<epsilon<1 and sufficiently large h, choose each of k-1 positive integers b_i in an interval of length c_(k,epsilon)h such that their sum w lies between (1-epsilon/2)h and (1-epsilon/4)h. Consider d=(w,-b_1,...,-b_(k-1)), of weight w. A positive fraction of choices have gcd(b_1,b_2)=1: if the interval contains l integers, the pairs with a common divisor >=2 are bounded by sum_{j=2}^{O(h)}(l/j+1)^2 <= (sum_{j>=2}j^-2)l^2+O(h log h), and that infinite sum is <1. Hence there are Omega_(k,epsilon)(h^(k-1)) primitive d of this form. They are all allowed at t!=0 and at t=0 they lie in R_h. For |t/q|<=(1-epsilon)h the density of w U_1 - sum b_i U_(i+1) at t/q is at least (epsilon/4)^(k-1)/h: by symmetry assume t>=0 and condition on all the other uniforms lying in [0,epsilon/4], then 0<=t/q+sum b_i U_(i+1)<=w. Thus S_h>=c h^(k-2).

For the upper bound, each primitive direction of sup norm j contributes density at most 1/j by conditioning on its largest coefficient; each of its allowed multiples contributes the same bound, and there are at most h/j multiples. Since the number of primitive tail-coordinate vectors with full sup norm j is O_k(j^(k-2)) (use the max of the n tails or their sum; each boundary fixes a coordinate or a sum), summing gives O_k(h sum_{j<=h} j^(k-4))=O_k(h^(k-2)) for k>=4. At t=0 only primitive directions occur and the bound O_k(h^(k-2)) holds also for k=3. Combining with (1),(2) proves the relative statements. For k=3 the nonzero upper bound can be O(h log h), but the uniform lower bound suffices for the stated relative error.

## 5. Exact triples and their error

For a sorted triple write A=(a,a+delta u,a+delta v), where 0<u<v, gcd(u,v)=1 and delta>=1. There are q-delta v choices of a for delta v<=q-1. A direction is (-y-z,y,z), with weight max(|y|,|z|,|y+z|); thus its tail lies in the integer hexagon defined by these three bounds <=h, with the origin removed. At t!=0 it is necessary that delta|t. Let T=t/delta, choose the unique y0 in [0,v-1] with u y0 congruent T mod v, and put z0=(T-u y0)/v. All integer solutions are

    y=y0+v j, z=z0-u j, j in Z.

The hexagon inequalities give the exact interval

    L = max( ceil((-h-y0)/v), ceil((z0-h)/u), ceil((-h-y0-z0)/(v-u)) ),
    R = min( floor((h-y0)/v), floor((z0+h)/u), floor((h-y0-z0)/(v-u)) ).

Hence m_h(u,v,T)=max(0,R-L+1) for nonzero T (subtract one at T=0). In particular the exact count for t!=0 is

    N_{h,3}(t;q) = sum_{delta| |t|} sum_{2<=v<=floor((q-1)/delta)}
                   sum_{1<=u<v, gcd(u,v)=1}
                   (q-delta*v) 1_{m_h(u,v,t/delta)>0},             (3)

where the middle condition is precisely delta*v<=q-1. At t=0 the exact count is sum_{v=2}^{min(h,q-1)} phi(v) sum_{delta=1}^{floor((q-1)/v)} (q-delta v), because the primitive homogeneous step (v,-u) has weight v. The latter is the familiar source's triple relation formula; the nonzero interval count is the new explicit specialization.

If a nonzero T has m>=2 solutions, their extreme y coordinates differ by v(m-1), at most 2h, so v<=2h and m-1<=2h/v. The excess of the single-direction incidence sum over N is thus bounded above by

    sum_{delta| |t|} sum_{v<=min(2h,(q-1)/delta)} v*q*(2h/v)
        <= 4 q h^2 tau(|t|).

Here v bounds the number of primitive u, and q bounds the translations. At t=0 distinct primitive sign directions cannot both annihilate a distinct triple, so the union excess is zero. Together with Section 2, this proves Eq. (2). The standard elementary divisor estimate tau(m)=O_eta(m^eta) for each eta>0 follows by multiplying (a+1) over prime powers p^a, bounding each factor by p^(eta a) for sufficiently large p and absorbing the finitely many small-prime constants. Since |t|<=hq<=q^2 in the nonzero range, h<=q^(1-eta) suffices after choosing a smaller divisor exponent.

## 6. Growing root-polytope random limit and necessary scale

Let P be the sum-zero real weight unit ball, a full n-dimensional compact polytope. In tail coordinates D_h^0/h is its grid of mesh 1/h. Ordinary Riemann sums show that the uniform measure on D_h^0/h converges weakly to uniform normalized n-dimensional volume on P, since the polytope boundary has volume zero. In particular |D_h^0|=Theta_k(h^n).

Two distinct d,e in D_h^0 have equal value on A only if a primitive direction of weight<=2h annihilates A. Use the one-equation estimate of Section 2, for primitive directions with support>=3, and condition on distinct coordinates. The union probability is O_k(h^(k-2)/q + h^(k-1)/q^2)=O_k(h^(k-2)/q) for q>=2h; the leading bound comes from summing 1/max|d_i| over primitive shells. Thus with probability tending to 1 in the stated sparse regime the map D_h^0 -> hA-hA is injective. This is sufficient for all k>=3, not only the dimensions of (1). Conversely an injection needs |D_h^0|<=2h(q-1)+1, since all differences lie in that interval of integers. It is impossible if h^(k-2)/q diverges.

Choose a uniform labeled distinct sample a from [q]. The vector a/q converges in distribution to iid U by the elementary replacement coupling. On injectivity the probability measure (1/|D_h^0|) sum_{t in hA-hA} delta_(t/(hq)) is exactly the pushforward of the grid measure by x->x dot (a/q). One can equivalently normalize by actual cardinality; they agree on injectivity. The grid pushforwards converge to the continuous-volume pushforwards uniformly over all u in [0,1]^k when tested against bounded Lipschitz functions, by compactness, uniform continuity, and the grid Riemann sums. The continuous-volume pushforward itself is weakly continuous in u. This proves the asserted random weak limit and, by bounded mass, its mean law. The limit is generally random: the range of x dot u on P is exactly [-(max u-min u),max u-min u], because P is the convex hull of e_i-e_j and 0. Uniform volume has full support, so the support endpoint is the random range of k independent uniforms, not a deterministic constant. Conditional on X !=0 the mean law is absolutely continuous (one nonzero uniform coefficient suffices); the uniform volume has no atom at X=0. Thus the fixed-h zero atom from A105 disappears under this normalization as h increases.

## Checks and boundaries

[Independent Python checker](../sims/difference_growth85.py) and [Lean arithmetic](../sims/DifferenceGrowth85.lean) passed: 65,499 triple fibers, 105 complete triple profiles, 60,126 single-equation section tests, 1,466 rank<=1 deficit checks; seven Lean declarations on the triple weight hexagon, affine line, consecutive-span bound and monotone constraints. The geometry, weighted-plane sum and probability argument are proved above analytically, not fully formalized. The growing-h local law is uniform in t but relative only in the stated interior/growth regime. The logarithmic/divisor loss at k=4 for nonzero t and the critical-scale random laws are genuine remaining questions. A105's fixed-h original Q3 manuscript remains the complete candidate; this is a new extension, no count increment. Scoped companion priority is not fully assessed.
