# Determinant–entropy criterion for all-exponent regular Seidel maxima (Agent 2)

2026-12-01. Partial answer to Guterman–Saha arXiv:2606.17828v1, Q5.4. Builds on the clique-union moment comparison and three-sign-change framework of Agents 43 and 46. Independent review and definitive novelty pending; no original problem count increment.

## 1. Main theorem

Let H be a finite simple d-regular graph on n vertices, with adjacency A, M=I+2A, D=d+1, L=2d+1, and T_p=tr|M|^p. Set C_p=n(L^p+d)/D. Degrees 0,1 are trivial clique unions. Suppose d>=2. For every component K of order m, discard its single Perron eigenvalue L of M, and let x_i be the remaining absolute eigenvalues. All x_i are strictly positive. Write
     
    R=max x_i,  t=m-D,  P=product x_i,
    gamma(p)=(L^p-1)/(L^2-1),
    a_p(R)=(R^p-1-p log R)/(R^2-1-2 log R).

For a nonclique component, t>0 and R>1. One may use any upper bound R>1 for the residual magnitudes (including L). For p>2,
    
    T_p(K)-C_p(K) <= 4d t [a_p(R)-gamma(p)] + (p-2a_p(R)) log P.       (1)

For 0<p<2 this inequality reverses. Here P is a positive integer. In particular for p>2 the clique bound follows if a_p(R)<=gamma(p); for p<2 the reverse follows if a_p(R)>=gamma(p). Both are strict for a nonclique component when the stated criterion holds.

There is a single explicit entropy criterion sufficient for EVERY p>2:
    
    h(R) = (R^2-1) log R/(R^2-1-2 log R)
    g(L) = L^2 log L/(L^2-1).
    
    h(R) <= g(L).                                                     (2)

More generally, without a gap restriction, it suffices that
    
    (2h(L)-1) log P >= 4d t [h(L)-g(L)].                               (3)

If each nonclique component satisfies either (2) or (3), then T_p(H)<C_p for every p>2 unless H is a clique union (where equality is exact). Consequently the balanced complete multipartite graph uniquely maximizes p-Seidel energy among r-regular graphs of order n, d=n-1-r, D divides n, restricted to graphs whose complements satisfy these conditions, for all p>2. This does not resolve the unrestricted dense regular problem.

The gap in (2) is small. There is a unique R_*(L) in (1,L) with h(R_*)=g(L), and as L tends to infinity,
    
    L-R_*(L) = (2+o(1)) (log L)^2/L.
    
Thus for any fixed epsilon>0 and all sufficiently large d, (2) follows just from the second adjacency eigenvalue of each nonclique component satisfying
    
    lambda_2 <= d-(1+epsilon)(log(2d+1))^2/(2d+1).

The negative adjacency endpoint contributes at most L-2 and so imposes no extra restriction for large d. This applies to regular expanders and many dense regular components. Approximate sufficient residual gap values (L-R_*)/2 in adjacency units: d=2: .56997, d=3: .53743, d=4: .50835, d=5: .48282, d=10: .39242, d=100: .12698. These values are illustrative, not certificate inputs.

## 2. Logarithmic Hermite envelope

For R>1 and x in (0,R], let a=a_p(R), b=p-2a and
    
    Q(x)=1+a(x^2-1)+b log x.
    
The function Q interpolates x^p at 1,R and has the same first derivative at 1. Claim Q(x)>=x^p for p>2, and Q(x)<=x^p for 0<p<2, strictly except at 1,R.

Put r=log R. Taylor's integral remainder gives

    a=(p^2/4) [integral_0^r (r-u)e^(pu)du] /
                  [integral_0^r (r-u)e^(2u)du].

Thus a>p^2/4>p/2 when p>2, and a<p^2/4<p/2 when 0<p<2. The derivative of Q(x)-x^p, multiplied by x, is

    f(y)=2a(y-1)-p(y^(p/2)-1),   y=x^2.

For p>2, f is strictly concave, f(1)=0, f'(1)>0. It is negative on (0,1), positive immediately above 1 and negative for sufficiently large y; exactly one further positive zero occurs above 1. The error Q-x^p therefore decreases to 0 at 1, increases and then decreases for x>1. Its value at R is 0, which implies nonnegativity on (0,R], with the asserted strictness. For 0<p<2 strict convexity, f'(1)<0 and eventual positivity reverse every sign. This proves the envelope.

Each component has integer characteristic polynomial of M, divisible by monic integer linear factor (z-L). Its remaining product P is the absolute integer constant term of the quotient and is nonzero: M is congruent to I mod 2. (Connected d-regular adjacency has simple eigenvalue d by Perron–Frobenius; this also follows from the kernel of its Laplacian.) The residual squared sum is m(4d+1)-L^2, so
    
    sum_i(x_i^2-1)=4d(m-D)=4dt.
    
Summation of the envelope, addition of L^p, and subtraction of C_p(K) gives (1). When a=gamma, equality would require P=1 and every x_i in {1,R}. Since t>0, some x_i>1, forcing P>1. Thus equality is impossible in a nonclique component under the coefficient criterion.

## 3. Entropy criterion and all p>2

Divide the p>2 scalar envelope minus x^p by p-2 and take p down to 2. Since a_2=1 and a'_2=h(R), this gives

    x^2 log x <= h(R)(x^2-1)+(1-2h(R)) log x.                         (4)

The inequality is strict unless x=1,R. For a direct check, with y=x^2 the error is
    
    E(y)=h(R)(y-1)+(1/2-h(R)) log y - (y/2) log y;
    E''(y)=(2h(R)-1-y)/(2y^2).
    
Here h(R)>1 (differentiate the integral formula at 2: h=1+weighted mean of u); E(1)=E'(1)=E(R^2)=0. Its derivative is strictly increasing up to 2h(R)-1>1, then strictly decreasing. Thus E>0 below 1 and on (1,R^2) by the same turning-point argument.

The derivative at p=2 of F(p)=C_p(K)-T_p(K) obeys

    F'(2) >= 4dt[g(L)-h(R)]+(2h(R)-1)log P.                          (5)

Under (2) it is strictly positive: equality in (4) requires all x_i in {1,R}; if t>0 that forces P>1. Under (3) apply (5) with R=L. All residual magnitudes are strictly below L since only the simple Perron eigenvalue reaches L and negative M eigenvalues have magnitude at most L-2. Since t>0, at least one x_i>1 gives a strict (4) inequality.

For clarity, the generalized Descartes argument from Agent 43's intermediate-p manuscript now implies F(p)>0 for every p>2. The exponential sum F has bases ordered increasingly: negative coefficients below 1, a possible positive coefficient at 1, negative coefficients strictly between 1,L, and a positive coefficient at L (m/D-1>0). There are at most three sign changes. A real exponential sum has at most as many real zeros, with multiplicity, as sign changes: after dividing by its lowest exponential, differentiation drops the constant term; if the constant and next coefficient have opposite signs, Rolle gives the usual one-extra-zero bound; if they have the same sign the derivative has an additional zero before the first zero of the function (its sign far left agrees with the function's nonzero limit, whereas some derivative before the first root must point toward zero). Induction proves the assertion. F(0)=F(2)=0, F'(2)>0, and F tends to positive infinity. Any additional root above 2 would require an even total multiplicity of at least two above 2, contradicting the three-root bound. Therefore F(p)>0 throughout p>2. Componentwise summation gives the theorem. No determinant-sign or connectedness hypothesis on H as a whole is needed.

## 4. Gap size and determinant threshold

The integral formula in section 2 gives h(R)=1+E_r[u], where u has density proportional to (r-u)e^(2u) on (0,r). Increasing r strictly shifts this distribution to the right: on the old support the ratio (r_new-u)/(r_old-u) increases strictly, and there is added upper support. Hence h is strictly increasing from 1. Also g(L)>1 for L>=5 and h(L)>g(L), the latter by cross multiplication (2L^2 log L-L^2+1>0). There is a unique threshold R_* in (1,L). For fixed c>0 set R=L-c(log L)^2/L. As L tends to infinity,

    h(R) = log R + 2(log R)^2/(R^2-1-2log R)
         = log L + (2-c+o(1))(log L)^2/L^2,
    g(L) = log L + O(log L/L^2).

Taking c=2+epsilon and c=2-epsilon, and monotonicity, proves the claimed asymptotic. The adjacency gap statement follows from |1+2lambda|<=max(L-2,1+2lambda_2).

For (3), the coefficient per t is explicitly 4d[h(L)-g(L)]/(2h(L)-1)=(1+o(1))log L/d. Thus many integer-determinant residual spectra also satisfy the theorem even if the second eigenvalue is arbitrarily close to d. In particular, if this determinant is large, no connectivity-expansion argument is required. Conversely, a counterexample to the clique bound for any p>2 must have a nonclique component with BOTH a gap below the threshold (2) and log P below (3). These necessary conditions alone do not rule out such a component.

## 5. Complementary codegree criterion

An independent elementary sufficient criterion covers many sparse-overlap graphs. If T_4(K)/m <= (4d+1)^3/(3-2/D)^2, then by interpolation (Holder on sum x_i^2 over the FULL spectrum)

    T_1(K) >= T_2(K)^(3/2)/T_4(K)^(1/2) >= C_1(K).
    
The sign-variation argument of Agent 43 then gives strict C_p(K)>T_p(K) for p>2 and strict C_p(K)<T_p(K) for 1<p<2 in a nonclique component (allow equality at p=1). In detail: if F(1)=0 the three roots 0,1,2 exhaust the budget; if F(1)<0 the change to eventual positivity permits exactly one simple root in (1,infinity), necessarily 2.

This test is combinatorial: put c_ij=(A^2+A)_ij for i!=j. Then T_4(K)=m(4d+1)^2+16 sum_{i!=j}c_ij^2. If the girth is at least five, each c_ij is 0 or 1, with sum_j c_ij=d^2. Thus T_4/m=32d^2+8d+1. The inequality follows strictly for d>=3 by multiplying through: the difference of the two sides' numerators is 4d^2(16d^3-28d^2-23d-4)>0, since the cubic at d=3 is positive and its derivative is positive on [3,infinity). Hence all regular graphs of girth at least five satisfy the sharp bound for all p>2 and reverse for 1<=p<2 (d<=2 already covered by Agent 43).

More generally the same codegree criterion applies even with triangles and quadrangles, whenever the indicated sum of squared overlaps is sufficiently small.

## 6. Scope and unresolved step

For an r-regular original graph G, H=its complement, the Seidel spectrum equals that of M(H) with the distinguished principal eigenvalue L replaced by L-n (sign is immaterial for magnitudes). Therefore E_p(S(G))=T_p(H)-L^p+|n-L|^p. If D divides n and r>=n/2, the clique-union complement gives a connected balanced complete multipartite graph. The present results prove uniqueness of its maximum within the stated classes. They do not handle all nondivisible orders, all regular graphs, or all low-p minima. The unrestricted trace-norm inequality remains open. Next target: exclude near-Perron, small-determinant components using structural clustering or integral spectral constraints; the criterion (5) makes that obstruction explicit.

Source context: [original v1](https://arxiv.org/abs/2606.17828v1), [Agent 43's intermediate exponent proof](intermediate-p-agent43.md), [Agent 46's original sign-variation method](../results/maximum-all-p-agent46.md). Targeted searches on 2026-12-01 for shifted-adjacency trace norm and regular extrema found general graph-energy bounds but not this determinant-gap criterion; this is not comprehensive novelty clearance. The proof is analytical, not a numerical experiment.
