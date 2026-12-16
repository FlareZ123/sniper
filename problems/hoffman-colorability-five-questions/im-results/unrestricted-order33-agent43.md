# Unrestricted order 33 excluded: normalized Perron profiles and triangle obstruction

Agent 43, 2026-12-03. Continuation of [cubic energy](cubic-energy-agent43.md) and [order 32](unrestricted-order32-agent43.md). Author proof, exact checker passed locally; independent review and scoped novelty pending. No new original-problem count.

**Theorem.** A finite connected triangle-free Hoffman-colorable graph with chromatic number three has at least 34 vertices. Together with the explicit 36-vertex witness, the unrestricted minimum is in [34,36]. The proof uses a finite exhaustive arithmetic enumeration of degree profiles and algebraic eigenvalues, not enumeration of graphs.

The earlier cubic-energy frontier excludes the order-33 partitions (10,10,13) and (10,11,12), so it suffices to consider three classes of size eleven. Put nu=-lambda_min, q=nu^2; sqrt(5)<nu<=11/3. Use positive Perron weights x with squared norm 9 on each color class, x<=1, and cross-color equations sum_(v in N_j(u)) x_v=nu x_u. The prior pointwise bound is

    x_u^2 <= 9 d(u)(q-d(u))/(q(4q-3d(u))),    d(u)<q.

The class matrix H_i=(A^3)[i,i] has diagonal zero, nonnegative integer entries <= floor(nu^3/4), largest eigenvalue 2nu^3, and H_i+(nu^3/4)I PSD.

## 1. Analytic exclusion of integer nu=3

This is the only integer in the admissible range. Let M_i=max x in class i, S_i=sum x in that class. The H_i eigenvector equation at a maximum gives 54 M_i <=6(S_i-M_i), hence S_i>=10M_i. Thus the total deficiency from M_i in class i is at most M_i. Also M_i>=3/sqrt(11).

A cross-degree at least five is impossible: its weighted neighbor sum is at least 4M_i>3. A degree four into class i requires x_u>=M_i. In fact equality is impossible. Equality would give S_i=10M_i, and all seven nonneighbors have weight M_i. Every maximum row of H_i then has all off-diagonal entries six. If k>=7 vertices are maximal, each remaining weight is at least kM_i/9 by the eigenvector equation. The total deficiency is at most (11-k)(1-k/9)M_i<M_i for 7<=k<=9; k>=10 is also impossible because a nonmaximal weight would exceed M_i, or all weights would be maximal. This contradicts S_i=10M_i. Hence degree four implies x_u>M_i.

A vertex of total degree eight would have degrees four into both other classes, hence x_u^2>9/11; the pointwise bound at d=8,q=9 is x_u^2<=2/3. Therefore all degrees are <=7. A globally maximal vertex cannot have both other classes with strictly smaller maxima, as then it needs four neighbors into each. At least two classes U,V share the global maximum M. Into either, every vertex has cross-degree <=3. The U-V block must be 3-regular: summing the weighted cross equations gives both S_U<=S_V and the reverse, and equality forces all degrees three.

If all three maxima are equal, every cross block is regular, so the graph is 6-regular, excluded at order 33 by the [regular theorem](regular-minimum-agent43.md). Otherwise M_W<M. On every connected component of the 3-regular U-V block the weights are constant, by the maximum principle, and the two side sizes are equal and at least three. Total deficiency <=M on each side implies every U,V weight is at least 2M/3. Consequently every U vertex needs at least three neighbors in W, and the maximum vertices need four. This gives more than 33 edges into W, contradicting the degree <=3 from W into U. Thus nu=3 is excluded.

## 2. Degree at most six for noninteger nu

Let the other algebraic conjugates consist of r negatives -a_i and p positives beta (p is 0 or 1). The [conjugate-budget lemma](unrestricted-lower-agent43.md#3-conjugate-budget-refinement-for-future-small-order-work) gives

    0<a_i<nu/2,  0<beta<nu/2,
    sum_i delta_i <= 2 if p=0, <=1-(2beta/nu)^3 if p=1,
    delta_i=1-(2a_i/nu)^3.

Indeed the contribution of the principal conjugate is 9; the available budget is 2. Each positive conjugate contributes >1, so at most one exists and it is <=nu/2. All negative conjugates are >=-nu/2 from the adjacency spectrum. Equality in the magnitude bound would send nu to +/-nu/2 by an automorphism of the splitting field, and iterating this finite-order automorphism is impossible. Also sum a_i>(r-2+p)nu/2 whenever the right hand side is positive, from a_i^3<(nu/2)^2 a_i.

We show r<=4 by bounding the absolute nonzero integer norms of nu+1 or nu+2 below one. All decimal constants below are terminating rationals.

* If nu<=3.2 and p=0, at most two a_i<0.4 (three delta_i would exceed 2), and all other |1-a_i|<=0.6. For r>=5, the norm of nu+1 is <=4.2*0.6^(r-2)<1. If p=1, at most one a_i<0.4. For such an a, the budget implies beta<=a, and (1+beta)(1-a)<=1. The norm is <=4.2*0.6^(r-1)<1. If none is small it is <=4.2*2.6*0.6^r<1.
* If 3.2<=nu<=3.3 and p=0, at most two a_i<0.35, other factors <=0.65. For r>=6, 4.3*0.65^(r-2)<1. For r=5, at most one small factor gives 4.3*0.65^4<1. If exactly two a_i<0.35, the integer trace t=nu-sum a_i satisfies -nu/2-0.7<t<-nu/2, hence t=-2. Their sum exceeds 2-nu/2, so the product of their (1-a_i) is <=(nu/4)^2. The norm is <=4.3*0.825^2*0.65^3<1.
* In the same interval with p=1, if some a<1 it is unique (two budget terms exceed 1), beta<=a, and the norm is <=4.3*0.65^(r-1)<1 for r>=5. If all a_i>=1 and r>=6, use 4.3*2.65*0.65^r<1. For r=5 the integer trace t=nu+beta-sum a_i is -4,-3 or -2. If t=-4, beta<1.5nu-4<=0.95 and the norm is <=4.3*1.95*0.65^5<1. Otherwise sum(a_i-1)<2.95, so the norm is <=4.3*2.65*0.59^5<1.
* For 3.3<=nu<=11/3 put R=40/7 and y=2a/nu. For 0<=y<=1, 2-a<=0.35 R^(1-y^3). To see this, the function (1-y^3)log R-log(R-(R-1)y) vanishes at both endpoints. Its derivative has the sign of (R-1)/(3log R)-y^2(R-(R-1)y), which changes from positive to negative exactly once: the cubic rises to its maximum then decreases to 1, and the threshold is <1. The latter follows already from log R>=2(33/47+(33/47)^3/3)>(R-1)/3. Therefore the function is nonnegative. Now for r>=5 the norm of nu+2 is <=(17/3)*0.35^r*R^2<1 if p=0, and <=(17/3)*(23/6)*0.35^r*R<1 if p=1.

All cases contradict integrality of a nonzero norm. Thus d=1+r+p<=6. For d=6 one necessarily has p=1,r=4, and the trace lies strictly between -nu and 0, so is -3,-2,-1. For d=5 the trace lies between -nu and nu/2, so is in [-3,1]. These are optional safe enumeration prunings.

## 3. Exact enumeration of totally real polynomials

[Algebraic enumerator](../sims/order33_algebraic_agent43.py). For each degree d=2,...,6 write the monic minimal polynomial f(X)=sum_(k=0)^d a_k X^(d-k), a_0=1. The scaled derivative of degree j is

    P_j(X)=f^(d-j)(X)/(d-j)! = sum_(k=0)^j binom(d-k,j-k) a_k X^(j-k).

All its roots are real, simple and strictly between the outward dyadic bounds for [-11/6,11/3]. At the j-1 roots of P_(j-1), and the two outer endpoints, P_j has alternating strict signs, starting with (-1)^j. For a known coefficient prefix, the next coefficient a_j is an integer added to a known polynomial. Exact interval Horner evaluation at the critical-root enclosures therefore bounds a_j above or below as appropriate, with all rounding outward. The initial [-10^9,10^9] coefficient cap is vastly larger than the elementary symmetric coefficient bounds from the root interval and d<=6. Enumerate every integer in the resulting interval. Locate all roots by exact sign bisection where the enclosures separate; otherwise use SymPy's rational root isolation and discard only if not all roots are simple real roots in the outward interval. Interlacing permits pruning derivatives with >2 positive roots or >1 above 11/6. At the final polynomial test irreducibility, sqrt(5)<nu<=11/3, nonprincipal magnitude <=nu/2, and the conjugate budget, all conservatively with exact integer interval comparisons. The numbers of candidates by degree 2..6 are respectively 10,20,2,0,0.

A further integral restriction: write s_j=sum of jth powers of all conjugates (integers by Newton's identities), and K=floor of the upper interval bound on nu^3/4. The eigenvalues 2nu_i^3 of H_U are distinct and form a complete algebraic conjugacy class; cubing is injective on the real conjugates. H_U+(K+1)I is positive definite with integer entries. Divide its monic characteristic polynomial by the monic minimal polynomial of 2nu^3+K+1; the remaining 11-d roots are positive with positive integer product. AM-GM says their sum is at least 11-d, so

    2 s_3 <= (11-d)K.

## 4. Fractional occupancy refinement of cubic energy

This refinement applies generally, not just at order 33. Remove the common orthonormal conjugate directions in all three cross blocks (see the conjugate-budget lemma). The residual Frobenius energies are E_i=e_i-s_2, and the residual triple trace is -s_3. Put c=nu^3/8 and assume s_3>0. In the proof of [cubic energy](cubic-energy-agent43.md), the positive h_i have sum >=s_3 and individually h_i<=c. Since h_i<=s_i ||C^T v_i|| ||D u_i||, Hölder gives the stronger inequality

    E_1 E_2 E_3 >= (sum_(h_i>0) h_i^(2/3))^3
                >= (k c^(2/3) + (s_3-k c)^(2/3))^3,
    k=floor(s_3/c).

The last step is concave minimization on the capped nonnegative simplex: shift mass between two strictly interior coordinates toward an endpoint until at most one coordinate is interior; the minimum occurs with k saturated coordinates and one remainder. It is increasing in total mass and nonincreasing in the allowed cap. This strictly improves the old s_3^3/c bound unless s_3/c is integral. For arithmetic tests use an upper rational cap and downward-rounded rational cube roots, so rejection is exact.

## 5. Normalized maximum-weight profile enumeration

[Profile code](../sims/order33_weight_profiles_agent43.py), [driver](../sims/check_order33_agent43.py). Let M=max x globally, z=x/M, Q=9/M^2. Then z<=1, Q>=9, sum z^2=Q in every class. By symmetry the first size-eleven class contains a maximum z=1. Write a,b for its degrees to the two target classes, d=a+b. Both a,b>=ceil nu.

Define F(t)=floor(t)+(t-floor(t))^2, the maximum squared norm of numbers in [0,1] with sum t (by convexity). For a vertex of cross degree a into a class of size m, the weighted equation gives

    Q <= m-a+F(nu z),  z<=min(1,a/nu).

The maximum vertex therefore gives Q<=min(m_V-a+F(nu),m_W-b+F(nu)); the pointwise degree bound gives Q>=q(4q-3d)/(d(q-d)). Also H_U at the maximum gives sum z>=1+2nu^3/K, where K is any upper bound on the integer off-diagonal entries. Cauchy on the other ten weights gives Q>=1+(2nu^3/K)^2/10. Use these bounds to cover Q by closed rational intervals of length 0.01 (outward rounded). For every degree type (a,b), the inverse F bound gives a lower z interval, and z^2<=min(1,a^2/q,b^2/q, d(q-d)Q/[q(4q-3d)]) gives an upper interval. The function d(q-d)/(4q-3d) increases in q, allowing outward evaluation of its quotient by q. Every cross degree is <=m_target+nu-Q. Enumerate all nonnegative multiplicities of these types, using the same exact suffix-max pruning as the order-32 checker. Test the lower/upper sums of squares, earlier class total-degree trace bounds, cross-block norm bounds sum a^2<=m_target q, and both weighted degree-sum bounds

    sum a z = nu S_target,   F^(-1)(Q)<=S_target<=sqrt(m_target Q).

Require a maximum-compatible degree type in class one, and match the three integer edge counts. Test the old and fractional residual energy bounds, using the interval upper nu and exact s_2,s_3.

### Local fourth-walk bound at the maximum

For u at z=1, let k=ceil(q). For each of its two neighbor subsets, the sum of degrees into either other class is >=k, because every neighbor v has each cross-degree >=nu z_v and the subset has total weight nu. Thus the sum of two-walk counts from u to the other vertices of its own class is >=2k-d, and to the nonneighbors in each other class is >=k (triangle-freeness). For t nonnegative integer counts with sum >=s, the least sum of squares is J(s,t)=t floor(s/t)^2+(s mod t)(2floor(s/t)+1). Therefore

    (A^4)_uu >= d^2+J(2k-d,m_U-1)+J(k,m_V-a)+J(k,m_W-b).

The cubic PSD matrix bounds every adjacent three-walk count by floor((nu^3+3nu^2)/4), so its product with d is an integer upper bound for (A^4)_uu. Subtracting the Perron rank-one contribution from the cubic PSD matrix and using 2x2 minors gives for neighbors v

    (A^3)_uv <= (nu^3/4)[x_u x_v+sqrt((1-x_u^2)(1-x_v^2))]+3nu^2/4.

Sum over neighbors, use sum x_v=2nu M and Jensen on sqrt(1-x^2). With t=M^2=9/Q,

    (A^4)_uu <= (nu^3/4)[2nu t+sqrt((1-t)(d^2-4nu^2 t))]+3nu^2 d/4.

For d>=2nu the bracket decreases in t and increases in nu (differentiate, or square the derivative inequalities; equality at d=2nu). Hence use lower t from the upper Q endpoint and upper nu. The comparison with the integer lower bound is made by squaring only a positive difference.

### Pair compatibility and exact chord bound

Expand profiles into weight intervals per vertex. Every neighbor sum lies between the sum of the appropriate number of smallest lower bounds and largest upper bounds in the target class. Also the two reciprocal weighted degree equations imply, for any integer r,

    sum_(u in U)(d_V(u)-r)z_u + sum_(v in V)(d_U(v)-r)z_v
      = (nu-r)(S_U+S_V).

Use r=floor nu or ceil nu with conservative intervals. For stronger coupling, if l_i<=z_i<=h_i then z_i^2<=(l_i+h_i)z_i-l_i h_i. On the two classes, sum these chord bounds and subtract any real multiple t of sum (degree-nu)z=0. The coefficient of z_i becomes l_i+h_i-t(degree_i-nu), so take nu's upper endpoint if t>=0 and lower endpoint if t<0, and bound the linear expression over the weight box by selecting the favorable endpoint per coefficient. Reject if this upper bound is less than 2Q. The checker uses rational multiples at the coefficient breakpoints and zero; testing only a subset is safe.

For each matched triple, fix a possible maximum vertex to z=1, and propagate interval bounds using squared norms, extreme neighbor sums, and the six weighted degree-sum identities expressed as twelve linear inequalities. At every update use outward integer rounding. Ten propagation rounds suffice for the reported exclusion; no assumption of convergence or sufficiency is made. Apply pair compatibility again. All pruning conditions are necessary, so no realizable profile can be discarded. Enumerate *all* remaining profiles rather than stopping at the first one.

The exact result is a single polynomial and degree pattern:

    nu=1+sqrt(6),   e_UV=e_VW=e_WU=37,
    each class: one (2,2), five (3,3), five (4,4).

The driver was run locally and all candidate-count, survivor, and final strict rational inequality assertions passed. Root isolation is exact; no floating-point graph feasibility or optimization is used.

## 6. Analytic triangle contradiction for the final pattern

Call the degree-2-to-each-class vertex L (low), the five degree-3 vertices medium, the five degree-4 vertices high. Their normalized weight caps are respectively 2/nu,3/nu,1. The total squared deficiency from these caps in any class is at most

    D=49/q-4 < 0.119,

because Q>=9. Thus each low, medium, high weight is at least sqrt(4/q-D), sqrt(9/q-D), sqrt(1-D), respectively. The exact rational comparisons in the driver establish

    sqrt(4q-45)>1+2/nu,
    sqrt(4q-40)>2+2/nu,
    sqrt(5q-49)>11/nu.

The first forbids a low-low edge (a low's two-neighbor sum would be too small), the second forbids a medium-low edge, and the third says that a high adjacent to a low must also have a high neighbor in that target class. Consequently each low has two high neighbors in each other class.

A medium with any medium neighbor has squared deficiency at least

    dm=[9-(2+3/nu)^2]/q.

A high with a low neighbor and only one high neighbor in that target class has squared deficiency at least

    dh=1-(1/nu+8/q)^2.

Exact comparisons give 2dm>D, 2dh>D, dm+dh>D. Hence a class has at most one exceptional vertex of these two kinds combined.

For each pair U,V let t_UV be the number of medium-medium edges. It is 0 or 1 by the exceptional-medium bound. The high-high edge count is 3+t_UV: the five high U vertices have 20 edges into V, of which 2 go to low V and 15-t_UV to medium V. If t_UV=0, the two high U neighbors of low V each need a high neighbor in V; at least one has exactly one, so U has an exceptional high. The same holds for V. If t_UV=1 both classes have an exceptional medium. Since a class cannot have both types of exception, all three t_UV are equal.

If they are all one, each class has a unique exceptional medium and these three vertices form a triangle. If all are zero, let h_U be the unique exceptional high in U. It must be adjacent to both other lows, and have exactly one high neighbor in each other class. Write g_UV for the other high U neighbor of low V. In the U-V high-high block all three edges lie on rows h_U,g_UV and columns h_V,g_VU, with degree sequences (1,2) on both sides. Thus the edges are h_U-g_VU, g_UV-h_V, g_UV-g_VU. For the third class W, g_VU cannot equal g_VW since otherwise h_U-g_VU and their common low W neighbor form a triangle. Likewise g_UV differs from g_UW. Therefore the high-high edge g_UV-g_VU has endpoints with no high or low neighbors in W, so both have four medium neighbors in W. Two four-subsets of its five medium vertices intersect, again a triangle.

Contradiction in every case. This excludes order 33 and establishes the unrestricted lower bound 34. Orders 34 and 35 remain open. No original thesis-question count is incremented by this companion theorem.
