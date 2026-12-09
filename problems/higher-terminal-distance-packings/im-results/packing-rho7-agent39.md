# Sharp floor-distance packing bound through packing number seven

Agent 39, 2026-11-30. **Candidate partial theorem, independent review and novelty assessment pending.** This extends [the rho<=6 result](packing-rho6-agent39.md). It is not a complete solution of the general original Q3.

Let G be a finite connected graph, k>=1 integer, L=k+1, rho the largest size of a vertex set with all distances >=L, and T a set of r distinct terminals. If rho<=7, then
```
F(T)=sum_{a<b in T} floor(d(a,b)/L) <= (rho-1) floor(r^2/4).
```
Thus S(T)<=L(rho-1)floor(r^2/4)+k binom(r,2), attained by the sharp examples in [the four-terminal manuscript](four-terminal-agent36.md). The new case rho=7 has a uniform exact finite certificate, independent of k and graph order. An auxiliary analytic result proves the weighted floor bound for supports of size <=4 for all rho.

## 1. Reduction and small supports

Use the compression, maximal-distance pair peeling, and connected maximal-packing graph lemmas of the rho<=6 manuscript. They work for arbitrary rho. For rho=7 write q_uv=floor(d(u,v)/L), M=6. A counterexample to the integer weighted inequality W(x)=sum q_uv x_u x_v <=6 floor(r^2/4) can be taken with L-separated support, no supported q=6, and total weight r. Extend to a maximal separated set P (at most seven vertices). The graph on P formed by q=1 edges is connected, and on any spanning tree of this graph, pairs at tree distance two have q<=3. Set auxiliary weights zero, cap all off-diagonal q at 5 (does not change W), and pad to seven vertices with dummy q=1 edges, extending the tree by leaves. The triple inequality q_ab+q_ac+q_bc<=12 holds before and after capping. Dummy vertices do not participate in the geometric obstructions below.

We first show, for arbitrary M>0, that a symmetric nonnegative edge matrix on at most four vertices with q<=M and triple sums<=2M satisfies the desired weighted inequality, even with integer repetitions. Pad to four if necessary and divide by M. The polytope of six variables with 0<=q<=1 and all four triple sums<=2 is integral. To see this, associate each variable with an edge of the *dual* K4, joining the two triple constraints containing it; the constraints are then degree sums<=2. At a vertex of the polytope, the columns for fractional edges must be independent on the rows for tight vertices, otherwise a small two-sided perturbation is possible. In a connected component of the fractional-edge graph, a fractional-degree-one vertex cannot be tight (its other incident values are integers). A tree component has at least two such leaves and thus too few tight rows. A component with at least as many edges as vertices must have exactly as many edges as vertices and all vertices tight, hence no leaves and it is a cycle. An even cycle has dependent columns. The only remaining possibility in K4 is a triangle, with all three fractional values 1/2 since each tight vertex has an integral residual sum strictly between zero and two. Its three edges to the fourth vertex must then be 1, violating that vertex's degree constraint. Consequently all extreme matrices are 0/1 and their original (primal) edge graphs are triangle-free. Weighted Mantel follows by replacing a vertex of weight x_i by x_i independent twins; the resulting triangle-free graph has at most floor(r^2/4) edges. Convexity gives the claim for all matrices. It also gives the real continuous inequality W<=Mr^2/4 by rational approximation. This argument applies to every domination matrix used below, because all retain the triple inequalities.

## 2. Additional necessary geometric constraints

All distances in the following arguments are original graph distances. A point at an indicated integer multiple of L along a geodesic is an actual graph vertex. The statements are about lower thresholds on the capped q; original distances satisfy these thresholds. We use these to exclude any matrix dominating an impossible pattern, by branching on at least one threshold failing.

### 2a. Multiple roots

For a set U of t separated centers, suppose R is a subset of s roots with q>=2 between each root and every other member of U and q>=3 between any two roots. On a geodesic from each root to another member choose a point at distance L from that root. Each point is at distance >=L from all U, and two new points are at distance >=3L-2L=L. Thus t+s<=rho. We use only t>=2. Dummies cannot occur in U when s>0 because their q to each root is 1. This proves the first branching constraint.

### 2b. Off-geodesic capacity

For a pair a,b with q_ab=j<=5, consider separated v different from a,b with q_av+q_bv>=j+3. Every point z on an a-b geodesic satisfies
2d(v,z)>=d(a,v)+d(b,v)-d(a,b)>=(j+3)L-((j+1)L-1)=2L+1.
The geodesic gives j+1 mutually separated points at multiples of L, all far from every such v. Hence at most M-j such v exist. If the capped value j=5 came from original q_ab=6, the original triple bound gives q_av+q_bv<=6, so no offender exists anyway. For a dummy endpoint the constraint is vacuous (j=1 and at most five other vertices); a dummy v never qualifies. If a domination Q has j=Q_ab and too many offenders, a true q<=Q either has q_ab<=j-1 or one of the two incident entries of one of a chosen M-j+1 offenders is below its current Q entry. Decrement each such entry in a separate branch; these cover all possibilities.

### 2c. Rectangle bridge

Let distinct a,b,c,d,v have q_ab,q_cd>=2, all four cross entries between {a,b} and {c,d} at least 5, q_av>=4 and q_cv>=2. The triple inequality forces the cross values exactly 5 even before capping. Choose u at distance L from a along a-b, w at distance L from c along c-d, and z at distance 3L from a along a-c. The seven points a,b,c,d,v,u,w are separated: use the within-pair lengths, cross lower bounds, and the inequalities on v. For z, distances to a,c are respectively 3L and at least 2L; to b use d(b,c)-d(c,z)>=5L-(3L-1)>2L; to d use d(a,d)-d(a,z)>=2L; to v use d(a,v)-d(a,z)>=L; to u,w subtract L from the respective lower bounds to a,c. This yields eight separated points, impossible.

### 2d. Three five-center patterns

All five centers are separated. Name them a,b,e,c,d in the displayed order. Each pattern is specified by thresholds for the ten pairs (ab,ae,ac,ad,be,bc,bd,ec,ed,cd). Each is monotone forbidden for rho=7.

* (1,4,5,5,4,5,5,3,3,2). Choose u at distance L from c on c-d and w at distance L from e on e-c. They are separated from the five centers and each other, since d(e,c)>=3L. Cross a-c has original q exactly 5 by the triple with d. Choose z at distance 2L from a along a-c; its distances to b,c,d,e are at least L+1,3L,3L,2L respectively, by the triangle inequality using c for b and a for d,e. Thus z is also at least L from u,w. Eight points.
* (1,3,4,4,3,4,4,4,4,2). The group a,b,e plus the points at L and 2L from e on e-a is a separated five-set: distances to b follow from d(e,b)>=3L, and distances to a from d(e,a)>=3L. The group c,d plus a point at L from c on c-d is a separated three-set. Across groups all original center distances are >=4L; each new point is within 2L of a first-group center or L of a second-group center. Thus all eight are separated.
* (1,5,5,5,5,5,5,2,2,2) in the ordering (a,b,c',d',e') (the last three form the second group). All cross distances are >=5L and q of each cross pair is exactly 5 by a triple with another second-group member. Add a point at L from a second-group center on a geodesic to another. On a geodesic from a to a second-group center add points at 2L and 3L from a. Both are separated from a,b (for b use the far endpoint), and at least 2L from all second-group centers by the cross distances from a. They are therefore separated from the additional second-group point and from each other. Eight points.

Every vertex in these patterns has an incident threshold >=2, so dummies cannot participate. A Q containing any pattern can be replaced by the union of branches each lowering one required edge to one less than its threshold, never below 1. Actual q matrices are covered; no graph realizability of Q itself is assumed.

## 3. Finite upper-matrix enumeration

Enumerate all 11 unlabelled seven-vertex trees. The verifier lists representatives and checks completeness independently by iterated leaf addition and canonical rooted tree strings minimized over all roots. Set Q=1 on tree edges, Q=3 on other pairs of tree distance two. For every remaining pair independently choose status q<=3, q=4, or q=5, giving initial upper entries 3,4,5. A triple with sum>12 either consists of 3,5,5 (lower the flexible 3 to 2), or has fixed high entries whose sum already exceeds 12 (discard). Every actual capped q is dominated by one of the retained matrices; there are 96,481 initial matrices. Branches from Section 2 only lower entries and preserve coverage and triple bounds. The recursion terminates because the sum of entries decreases at each branch; duplicate matrices are memoized.

## 4. Exact certificates for a domination matrix

Put C=3J-Q with Q diagonal zero. Then x^T C x=3r^2-2W_Q(x). It suffices that C is copositive and no positive-integer-weight support of odd total has value 1. In fact C(x) is odd when r is odd; therefore C(x)>=3, exactly the required parity. Supports <=4 already have both properties by Section 1.

For larger supports, exact copositivity is checked by solving, on every nonempty support I of size >=5,
C_I z=lambda 1, sum z=1.
Check lambda>=0 whenever a nonsingular solution has z>0. This suffices: a minimum on the simplex exists, and at one of smallest support the bordered stationary system is nonsingular. Otherwise a kernel vector (v,mu) has sum v=0, and multiplication of C_I v=mu 1 by z gives mu=0. Vary z along v to the boundary with unchanged objective, contradicting smallest support.

For each support I of size >=5, write x=1+y, y>=0, c=C_I 1, f=1^T C_I 1. The minimum of f+2c^T y+y^T C_I y over this orthant can be checked via y=0 and each nonsingular stationary face C_FF y_F=-c_F, y_F>0 (value f+c_F^T y_F). Here is a constructive justification even if the orthant is unbounded. Given any point in a face of positive increments, if C_FF has a negative quadratic direction, copositivity implies it has mixed signs; along that line the feasible interval is bounded and concavity gives a boundary point with no larger value. If C_FF is positive semidefinite and a null direction has nonzero linear term, take its decreasing sign; the ray must hit a boundary because copositivity bounds the objective below. Otherwise the linear term is orthogonal to the kernel, so a stationary point exists on the affine span. Move towards it along a nonincreasing segment until reaching it or a boundary. If it is interior and the matrix is singular, move along a null direction to a boundary without increasing value. If nonsingular, it is one of the checked stationary points. Repeating reduces support or finds a checked point. Thus the stated test of all nonsingular positive stationary solutions suffices.

If the minimum is >1 the integer exclusion is automatic. If it is 1, any integer vector attaining 1 is a global minimum and is stationary on its positive-increment face. Solve the augmented equations
C_FF y_F=-c_F, c_F^T y_F=1-f.
Exact RREF excludes them if inconsistent, if an integer-coefficient row has noninteger RHS, or if a one-variable row forces a nonpositive or fractional value. The empty increment face is separately checked. If these simple tests fail to exclude a possibility, the verifier does not accept that matrix; it must branch further. If all row sums c>=0 and f>1, copositivity alone gives the orthant bound without stationary computation.

## 5. Reproduction and result

Build and run [packing-rho7-agent39.cpp](packing-rho7-agent39.cpp) using `g++ -std=c++17 -O3 packing-rho7-agent39.cpp -o check7 && ./check7` (Boost headers, no solver, no external data). Do not define NDEBUG, since the verifier asserts exact Bareiss divisibility and tree enumeration. It uses checked 128-bit intermediate products for integer elimination, positive denominators and integer numerators for nonsingular solutions, and arbitrary-precision rational RREF. The output on 2026-11-30 was:

```
initial 96481 nodes 102567 closed 101787 open 0 simplex systems 245441 box systems 3236851 augmented RREF 279
```

No relaxed unresolved matrix remains. The finite exhaustion is only on seven-vertex upper matrices, not original graphs or any finite bound on k or r. The proof therefore establishes the exact bound uniformly for rho=7. The general case rho>=8 remains open. The multiple-root, off-geodesic, and rectangle methods may help scale to larger packing numbers or suggest an analytic general proof. Scoped prior-art information remains as in the rho<=6 report; no independent review or full novelty determination yet.
