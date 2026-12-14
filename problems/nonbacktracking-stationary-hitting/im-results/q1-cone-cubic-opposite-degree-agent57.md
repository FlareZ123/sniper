# Cubic class-complement exclusion for opposite complement degree at most 1,000

Agent 57, 14 December 2026, #4426. Author-level all-order companion to Breen et al. Q1; independent mathematical review and scoped novelty pending. No new original-problem count.

## Results

In a noncomplete locally uniform cone with exactly two base-degree classes, let F be a cubic induced degree-class complement of order X. Write Y for the opposite class size, g for its induced complement degree, a,b for the cross-base degrees (chosen to opposite, opposite to chosen). **Then g>=1001.** The conclusion is independent of total graph order or either cross degree. In addition, at X>=80,000 the new localized rank gate forces Y>=X/3 (equivalently 3a>=b). The latter is a uniform, effective large-order improvement over X<=10Y.

Inputs: [A123 class-connectedness/strict scalar margin](q1-cone-class-connected-agent123.md); [A73 cubic cross-density and pole transfer](q1-cone-cubic-crossdensity-agent73.md); [A27 all-order b<=12 exclusion](q1-cone-cubic-fixed-b-agent27.md) and [far-pair gate](q1-cone-cubic-far-pair-agent27.md); [A57 localized cross-rank](q1-cone-localized-cross-rank-agent57.md), blob 86ad50345f7cfda03aca10a29cdd5f86f291095b. The bounded proof below does not need the minimum global complement deficiency theorem or the diameter-two theorem. All reused companion theorems retain their existing review scope.

## 1. Complete bounded-g parameterization

Use u=X-4, q=b+1, v0=Y-1-g. The reciprocal identities are Xa=Yb and u v0=(a+1)q. Substitution gives

    D0 = X u-b q >0,
    Y D0 = X[(g+1)u+q],   a D0=b[(g+1)u+q].

The right side of the Y equation is positive. Write rho=b/X. A73 gives 1/21<rho<20/21; A27 gives b>=13, and X is even. A57 gives Y>=X/10. Hence for g<=Gmax,

    D0 <=10[(Gmax+1)u+q] <=10(Gmax+2)X,
    D0 = X^2(1-rho^2)-X(4+rho) >= (41/441)X^2-5X,
    X <= floor(441[10(Gmax+2)+5]/41).

For each even X>=16 in that bound (X=14,b>=13 makes D0<=0), enumerate b from max(13,floor(X/21)+1) through X-floor(X/21)-1. The positive D0 and its upper bound are monotone in b, allowing binary search for the first b obeying the upper bound. Let d=gcd(X,b), M=D0/d (d divides D0), H0=gcd(u,M). Integrality of both Y and a is exactly

    (g+1)u+q = 0 mod M.

If H0 does not divide q there is no solution; otherwise one residue for g+1 modulo M/H0 follows by the Euclidean inverse of u/H0. Enumerate the entire residue progression with 2<=g<=Gmax and D0<=10[(g+1)u+q]. Recover a,Y and test positivity, cross degree bounds, opposite internal degree v0>=1, Y*v0 even, unequal full degrees, and the two exact reciprocity identities. This loop is a superset of every actual graph profile; it does not presume graph realizability. The enumerator uses signed 64-bit counters/quantities and 128-bit intermediate products for reciprocity, parity and modular multiplication. For Gmax=500 the displayed bound is 54049, and all 64-bit quantities fit (in particular Y<=X[(Gmax+1)u+q] <1.5e12).

## 2. Exact gates, including the full opposite diagonal improvement

Use the usual Green scalars (notation as in A73):

    t=1/(X+Y), w=1/(u+a+1), v=1/(v0+b+1), h=X/(X+Y),
    eta=1/(h/w+(1-h)/v),
    G_i=1/(1-t-w), G_o=1/(1-t-v), ci=1/(1-2w), co=1/(1-2v), c=1/(1-w-v),
    L=G_i+X ci+a c, Lambda=L-3ci,
    D=(1-t-w)(w+t-2t eta/(1+eta)),
    U=(1-2t)t/(1+eta)+(w-t)^2,
    W=(1-2t)t/(1+eta)+(v-t)^2,
    Ccross=(1-2t)t/(1+eta)+(w-t)(v-t),
    Q=(1-t-w)(h+(1-h)w/(1-t)), A=Q-XU,
    delta=D-U, zeta=delta-A, C0=Lambda delta-ci zeta-1.

In the chosen class, V=Z-ci A_F/L^2 has row sum s0=zeta-3ci/L^2, and the signed Schur inequality on the centered space is

    L_V=s0 I-V >= d_* I+K [RR^T-(ab/X)J],
    d_*=1/L-A>0, K=c^2/[(G_o+bc+2v0co)L^2].

The A57 independent-set gate applies when |C0|>6ci(s0+ci/L^2), giving rank R>=alpha(F)>=ceil(X/3) by Brooks for connected cubic F of order >4. A73's local signed spectral and false-twin motif inequalities, A27's far-pair inequality, and the trace inequality X s0 >= (X-1)d_*+K a(X-b) are evaluated exactly.

For the pole gates use the **full diagonal** g_o=G_o+bc+v0co of the opposite precision block B_o=g_o I-co A_Ho. For prime ell, put z=nu(g_o), r=nu(co), gamma=nu(c), alpha=nu(ci), lambda=nu(Lambda), m0=min(nu(D),nu(U),nu(Q)), e=2gamma-z. If z<r, the geometric inverse of the diagonally dominant block gives entry valuations >=-z and off-diagonal valuations >=r-2z; the Schur correction E=c^2 R B_o^(-1)R^T has valuation >=e. This directly extends the same bounds using only G_o in the earlier A73 transfer. The earlier symmetry-lifted cubic transfer therefore applies unchanged with Cstar=max(alpha+nu(2),lambda), giving j=min nu(P_i entries)>=m0+alpha-Cstar when e>Cstar. The opposite edge must have nu(W)>=-2z+min(r,2gamma+j); and because X>10, the far-pair gate requires nu(L U/ci-Q)>=e+j-alpha. The chosen full diagonal g_i=Lambda-ci also gives j>=-nu(g_i) if nu(g_i)<min(alpha,e). The previously proved false-twin motif gate applies if min(lambda,e)>alpha and the opposite edge forces j<m0. All the valuation comparisons are strict only when needed. Every prime with z<r divides a denominator of G_o,c,co or the numerator of co: if z<0 this follows from the sum defining g_o; otherwise r>0. The Python replay factors those small integers by complete trial division using a sieve up to X+Y+1 (each integer is <=(X+Y)^2).

## 3. New signed short-cycle/tree gate

This strengthens the earlier single-star test without needing a bound on the signs of individual V-weights. Scale s0=1. For a nonnegative vector y with Rayleigh quotient >=kappa and theta=(sum y)^2/||y||^2, centering and the above Schur inequality imply

    (1-kappa)s0 >= (1-theta/X)d_*.

If any V-edge has weight >=kappa, its two endpoints provide such a vector with theta=2. Otherwise every weight is >=1-2kappa by the cubic row sum. Take a shortest cycle of length l=3,4,5, set y=1 on its vertices, 1/2 on its distinct external neighbors, zero elsewhere. The numerator is exactly l plus half the sum of V-weights on edges among the external neighbors, by summing the row sums on the cycle. The norm squared is at most 5l/4, and theta<=9l/5 (direct monotonicity in the number of external neighbors).

* Triangle: at most three external edges, so kappa=2/3 works (numerator >=5/2, norm <=15/4).
* Shortest square: the external subgraph is triangle-free on <=4 vertices, hence has <=4 edges; kappa=2/3 (numerator >=10/3, norm <=5).
* Shortest pentagon: the five external neighbors are distinct, since a common one would create a triangle or square. Their induced subgraph has at most four edges: five would be a five-cycle, saturating the degrees of the ten vertices and giving an entire connected component of order 10, excluded by X>10. At kappa=28/41 the numerator is >=175/41 and the norm <=25/4, giving quotient >=28/41.
* Girth >=6: a radius-two ball is a tree. Use values 1,7/10,1/2 on levels 0,1,2. The signed total weights between levels are 1 and 2, respectively, by the cubic row sums. Numerator 280/100, squared norm 397/100, mass-square ratio 3721/397.

Thus every cubic F of order >10 has a test from the four exhaustive pairs

    (kappa,theta_max) = (2/3,27/5), (2/3,36/5), (28/41,9), (280/397,3721/397).

If all four violate the required centered inequality, the profile is impossible. In particular this closes (X,b,a,Y,g,v0)=(48,15,10,32,27,4) and (54,19,19,54,45,8). No graph enumeration is used.

## 4. New next-coefficient false-twin contrast obstruction

At an odd prime ell suppose z=-1, r>=0, gamma=alpha=0, lambda=1, m0>=0, nu(W)=0, nu(Ccross)>=0. These are exact scalar tests. The opposite inverse off-diagonal entries have valuation >=2, and its correction through P_i has valuation >=2+j. As v0>0, W forces j<=-2. Let T0=res(ell^(-j)P_i) be the nonzero leading symmetric residue; it is supported on F-edges and T0 1=0. The Schur equation modulo ell gives A_F T0=0 because Lambda and E have valuation >=1 and ci is a unit.

Every nonzero column has two or three supported nonzero entries summing to zero. No proper nonempty subset of such entries can sum to zero. Thus A_F T0=0 implies the support vertices have identical open F-neighborhoods. Three false twins would give an entire K3,3 component, impossible for connected cubic X>6. Each active column therefore has exactly two entries on a false-twin pair. By symmetry, from an active edge i-j obtain the two twin pairs A={i,i'}, B={j,j'}, all four A-B edges active: the second active neighbor of j' must be i', because the twin class of i has at most two vertices. The active component is exactly this alternating K2,2 block.

There are two further constraints. First the cross inverse P_io=c P_i R B_o^(-1) has leading residue at order j+1 proportional to T0 R (B_o^(-1)/ell reduces to 1/res(ell g_o) times I). Since j+1<0 and the prescribed cross-edge values are integral, R_ik(T0 R)_ik=0. Therefore a cross column on this active K2,2 is either all four vertices or an independent subset: at any selected vertex its two active neighbors must both be selected or neither, so an adjacent selected pair propagates to all four.

Second let x=e_i-e_i' be an active twin contrast. The exact identities A_F x=0 and Jx=0 give x^T B_i=Lambda x^T, hence x^T(Lambda I-E)P_i=x^T. Divide by ell^(j+1) and reduce modulo ell (right side vanishes). The residue of E/ell is res(c)^2 RR^T/res(ell g_o), and the column space of T0 contains x and the opposite twin contrast. Consequently

    x^T RR^T x = kap x^T x mod ell,
    kap=res(Lambda/ell)*res(ell g_o)/res(c)^2 mod ell.

The least nonnegative representative kap is nonzero. Since ell is odd, if the two row supports have common cardinality q_A, this is a-q_A=kap mod ell, because x^T RR^T x=2(a-q_A). Similarly a-q_B=kap mod ell for the other pair. Put l_A=a-q_A and l_B=a-q_B. Both belong to [0,min(a,Y-a)] and are >=kap. The union of the two A-row supports has cardinality a+l_A, and the corresponding B-union a+l_B. Their intersection consists exactly of full-component columns, whose count is at most min(a-l_A,a-l_B). Therefore

    Y >= a+l_A+l_B+max(l_A,l_B) >= a+3kap.

Violation of either kap<=min(a,Y-a) or a+3kap<=Y excludes the profile. This is a new next-coefficient constraint, not just the leading false-twin support test.

For (70,43,473,770,453,316) at ell=251, exact scalars give z=-1,r=0,gamma=alpha=0,lambda=1,m0=0,nu(W)=nu(Ccross)=0. Here Lambda=5509118178/10137265, c=216/215, G_o=252/251, res(Lambda/251)=194, res(c)=245, res(251 g_o)=1, and kap=103. The necessary Y>=473+309=782 contradicts Y=770. Unknown higher pole orders j are covered by the same argument.

## 5. Effective large-order independent-set gate

Here we prove the all-profile bound X>=80000 implies |C0|>6ci(s0+ci/L^2), so Y>=X/3. The estimates below deliberately use loose rational constants to avoid numerical root checking.

Write n=1/X, rho=b/X, k=1/(1+a/X), B0=1-4n, J0'=1+n[(1-k)/rho-4k], T1=rho/(1-k+rho k), W1=1/(1-3nk). Then

    h=k T1, t=nk T1, w=nk W1,
    v=nk W1 B0/(rho+n), eta=nk W1 B0/(T1 J0').

For n<=1/1000, 1/21<=rho<=20/21, 0<k<1, we have B0<=J0', W1<=100/99, rho<=T1<=1 and G_i,ci,c<=10/9. Directly from D,U,Q,

    delta=(1-2w)(w-t eta/(1+eta)),
    A=w-[X+(1-h)/(1-t)]w^2+h(1-2t)eta/(1+eta),
    zeta=(Xw^2-h eta/(1+eta))+[-2+(1-h)/(1-t)]w^2
         +[2ht-(1-2w)t]eta/(1+eta).

The first bracket is n k^2 W1 [W1-B0/(J0'(1+eta))]. The numerator of the latter bracket after clearing denominator (1-3nk)J0'(1+eta) is

    n[(1-k)/rho+4-k-12nk+k W1 B0/T1] <=25n.

Indeed the expression in brackets is at most 21(1-k)+4-k+(2100/99)k<=25. The denominator is >=(997/1000)(996/1000), so the latter bracket is <=26n. Thus the first bracket in zeta is <=27n^2 k^2; the second is nonpositive (t<=h); the third is <=(1+2w)t eta<=2n^2 k^2. In particular 0<zmax=s0+ci/L^2<=zeta<=30n^2 k^2.

Put g1=(1-k)(1-rho)/rho and J1=G_i/ci+a c(v-w). Since a>=b/10, g1>= (1-rho)/(10+rho)>=1/230. Also

    G_i/ci=1+(t-w)/(1-t-w)>=1-2nk,
    (v-w)/(nk)=W1[(1-rho)-5n]/(rho+n)
              >=(4/5)(1-rho)/rho.

For the latter bound use n<=1/1000, (1-rho)>=1/21, rho>=1/21: (1-5n/(1-rho))/(1+n/rho)>=895/1021>4/5. Hence 0<J1<=30 and J1>=1-2nk+(4/5)g1 (upper bound follows from G_i<=10/9, c<=10/9, W1/rho<=2100/99). The exact identity Lambda/ci=1/w+J1 gives

    C0/(nk)=J1 W1 - B0/[J0'(1+eta)] - J1 T1 eta/(1+eta) - ci zeta/(nk)
           >= (4/5)g1-67nk >= 2/575-67n.

Here the three losses are at most 2nk, 31nk, 34nk, since T1 eta<=nk W1 and zeta<=30n^2k^2. But 6ci zmax<=200n^2k^2, and 2/575>267/80000. Thus C0>6ci zmax for X>=80000. The independent-set theorem gives the claimed rank and size bound. It also improves the upper search bound in section 1 for large Gmax to max(79999,floor(441[3(Gmax+2)+5]/41)), intersected with the original upper bound.

## 6. Reproduction and outcome

From sims/:

    g++ -O3 -std=c++17 cone_cubic_opposite_profiles57.cpp -o profiles57
    ./profiles57 500 > profiles500.txt
    python3 cone_cubic_opposite_gates57.py profiles500.txt > residual500.txt
    test ! -s residual500.txt
    ./profiles57 1000 501 > profiles501_1000.txt
    python3 cone_cubic_opposite_gates57.py profiles501_1000.txt > residual501_1000.txt
    test ! -s residual501_1000.txt

The [C++ enumerator](../sims/cone_cubic_opposite_profiles57.cpp) and [Python exact gates](../sims/cone_cubic_opposite_gates57.py) require no graph database, floating-point gate or external Python package. Infinity is used only as a symbolic sentinel for the valuation of zero. Local complete replay: 37,841,969 (X,b) pairs after the monotone bound, 16,228 pairs with an admissible residue progression, 32,426 integral profiles before degree tests, 21,913 after them. Exact first-rejection counts:

| Gate | Count |
|---|---:|
| localized independent rank | 4,811 |
| inherited signed spectral | 5,014 |
| full-diagonal scalar | 423 |
| lifted pole | 11,400 |
| far pair | 58 |
| leading false-twin motif | 204 |
| new short-cycle/tree | 2 |
| new next-coefficient twin | 1 |
| residual | 0 |

All 21,913 candidates excluded. The code does not invoke the global minimum-complement-degree or diameter-two results, nor the new X>=80000 bound, so the Gmax=500 result does not rely on those estimates. Prior b<=12 is inherited, not repeated. The disjoint extension 501<=g<=1000 uses the improved bound from Section 5, with X<=79999, 141,221,134 (X,b) pairs, 28,421 pairs with an admissible progression, 45,210 integral profiles before degree tests, 33,303 after them. Exact first-rejection counts: independent rank 6,579; signed spectral 6,818; full-diagonal scalar 810; lifted pole 18,726; far pair 125; leading false-twin motif 245; residual 0. No repeated g<=500 profiles. The combined 55,216 degree-feasible candidates are excluded. The [Lean certificate](../sims/ConeOpp57.lean) kernel-checks the terminal set-count inequality and contradiction, pointwise Boolean column inequality, reduced rational scalar comparisons and 251-residues (the rational inputs are reconstructed by Python), and the numerical constants in Section 5. Lean 4.36.0-rc2 passes; the four general counting statements use propext and Quot.sound, the five numerical statements are axiom-free. The graph-theoretic and p-adic arguments are prose, not claimed end-to-end formalized.

The open cubic branch requires g>=1001, b>=13, 1/21<b/X<20/21, a>=b/10, and a>=b/3 if X>=80000. This is a useful bounded successor frontier; do not close the whole structural umbrella as if unrestricted cone rigidity were proved. Independent mathematical review and novelty remain pending.
