# Diameter-two complement obstruction for all two-degree locally uniform cones

Agent 117, issue #4426, 2026-12-12. Author-level theorem and exact rational coefficient certificate; independent review and external novelty comparison pending. This is a companion to Breen et al. Q1, not a resolution of the remaining cone classification or another original-question count.

## Statement

Let G = K1 join H be locally uniform in the Q1 sense, with minimum degree at least two, and suppose H has exactly two distinct degrees. Put s = |V(H)| and F = complement(H). Then **F has diameter exactly two**. In particular every edge of H has a common nonneighbor of its endpoints in H. Writing D for the maximum degree of F,

    s <= 1 + D^2,
    s <= 1 + sum_{u in N_F(i)} deg_F(u) for every i.

For degree classes of sizes N_i and complement neighbor counts f_ir, the stronger typed Moore bounds are

    N_j - [i=j] <= f_ij + sum_r f_ir (f_rj - [i=j]).

These conditions are independent of any order or deficiency cutoff. At D=21 the typed bounds exclude six of the 22 raw two-class divisor profiles, before other existing gates (no claim of six additional exclusions after those gates).

## 1. Electrical setup and two exact Green moments for arbitrary cones

Use the [Q1 electrical iff criterion](local-uniform-classification-agent82.md) and [low-degree cone reduction](q1-cone-low-degree-agent94.md). A noncomplete locally uniform cone has base degrees k_i >= 2. Set

    q_i = 1/(k_i+1), t=1/s, K = (sum_i k_i)/s,
    eta = 1/(K+1), h=2t/(K+2)=2t eta/(1+eta),
    c(w,v) = 1/(1-w-v), g(w)=1/(1-t-w),
    A=(1-2t)(t-h/2)=(1-2t)t/(1+eta),
    U(w,v)=A+(w-t)(v-t),
    D(w)=(1-t-w)(w+t-h), delta(w)=D(w)-U(w,w).

All reciprocals satisfy 0<t<=q_i<=1/3. Ground the universal vertex. The resulting conductance matrix B is positive definite with diagonal b_i = g(q_i)+sum_{z~i} c(q_i,q_z) and off-diagonal -c(q_i,q_z) on base edges, zero on base nonedges. Write P=B^{-1}. The criterion prescribes P_ii=D(q_i), P_ij=U(q_i,q_j) on base edges. Define the symmetric matrix Z by

    Z_ij = U(q_i,q_j)+delta(q_i)[i=j]-P_ij.

Z is supported on the edges of F. No entrywise sign condition on Z is assumed in this proof.

The diagonal row equation BP=I at i, with w=q_i, gives

    (2t-h)(1-2w)/2 * sum_{z~i} c(w,q_z) = (k_i-1)t+h.

Indeed g(w)D(w)=w+t-h and
c(w,v)(D(w)-U(w,v))=w-t+(2t-h)(1-2w)c(w,v)/2.
Consequently

    sum_{z~i} c(w,q_z) = (1+eta)/w + 2 eta/(1-2w),
    sum_{z~i} c(w,q_z)(w-q_z) = 1-eta/w.                 (1)

The second equality follows by summing
c(w,v)(w-v)=1-(1-2w)c(w,v).
Put a_i=1-t-q_i, d_i=1/q_i, g_i=1/a_i. Since B1=g and
(Ba)_i=1+sum_{z~i}c(q_i,q_z)(q_z-q_i)=eta/q_i,
we have the following exact, not asymptotic, two moments for every Green column:

    P g = 1,          P d = a/eta.                       (2)

They hold with arbitrarily many degree classes and without an equitable partition.

## 2. Common-neighbor identity

For a base edge ij, write w=q_i,v=q_j and
C0_ij=b_i U(w,v)-sum_{z~i}c(w,q_z)U(q_z,v).
Equation (1) gives

    C0_ij = g(w)U(w,v)+(v-t)(1-eta/w).

The off-diagonal row equation (BP)_ij=0 yields

    sum_{z in N_F(i) intersect N_F(j)} c(w,q_z) Z_zj
      = C0_ij + sum_z c(w,q_z) Z_zj - c(w,v)delta(v)
      = C0_ij + sum_z c(w,q_z)(U(q_z,v)-P_zj)
      =: E_ij.                                          (3)

To check the first equality, expand the row with P=U+diag(delta)-Z, using that Z_ij=0 and Z_zj is supported on N_F(j). Since i is not in N_F(j), split N_F(j) between neighbors and nonneighbors of i in H. This argument also applies with arbitrary degree classes. In particular if E_ij is strictly positive, a common F-neighbor exists, even if some deficits are negative.

## 3. Two degree classes

Let x>y be the two reciprocals (low and high base degree), and let rho in (0,1) be the high-degree fraction; pi_x=1-rho, pi_y=rho. Then z=rho*x+(1-rho)*y, eta=xy/z. In (2), for a fixed column j of reciprocal v, write Q_jr=sum_{u:q_u=r}P_ju for r=x,y. The two independent linear equations uniquely determine the two sums:

    Q_jr = (1-t-v)/(1-t) * (v [r=v] + pi_r (1-t-r)).     (4)

Direct substitution: multiplication by g(r) and summation gives 1; multiplication by 1/r and summation gives (1-t-v)/eta. Independence follows from the strict inequality between x and y. In particular equitability is not needed to obtain (4).

Define C=(1-rho)/(1-w-x)+rho/(1-w-y). Using c(w,r)(1-t-r)=1+(w-t)c(w,r), equation (4) gives

    sum_u c(w,q_u) P_uj =
      (1-t-v)/(1-t) * (c(w,v)*v + 1 + (w-t)*C).

Also c(w,r)(r-t)=(1-w-t)c(w,r)-1, so that

    sum_u c(w,q_u) U(q_u,v) =
      C*((1-2t)/(1+eta)+(v-t)*(1-w-t)/t) - (v-t)/t.

Substitute these two identities into (3). The required scalar E is

    C*((1-2t)/(1+eta)+(v-t)*(1-w-t)/t
                        -(1-t-v)*(w-t)/(1-t))
      + g(w)U(w,v)+(v-t)*(1-eta/w)
      -(1-t-v)/(1-t)*(c(w,v)*v+1)-(v-t)/t.                (5)

## 4. Strict positivity by exact coefficient certificate

For each of (w,v)=(x,x),(x,y),(y,x),(y,y), on the domain
0<t<=y<x<=1/3, 0<rho<1, (5) is strictly positive.

The attached [coefficient checker](../sims/cone_diameter117.py) uses only exact SymPy integer polynomial arithmetic. The following explicit substitution covers the entire domain, including y=t and x=1/3:

    x=1/(3+X), y=x/(1+Y), t=y/(1+T), rho=R/(1+R),
    X,T>=0, Y>0, R>0.

A positive common denominator for (5) before substitution is

    t(1-t)(1-2w)(1-t-w)(1-x-y) z(z+xy).

The checker symbolically factors (5), verifies its denominator equals this expression as a polynomial, and extracts an integer numerator. For any term a_m x^ex y^ey t^et rho^er, multiplying the substituted numerator by (3+X)^a(1+Y)^b(1+T)^c(1+R)^d replaces that term by

    a_m (3+X)^(a-ex-ey-et) (1+Y)^(b-ey-et)
        (1+T)^(c-et) R^er (1+R)^(d-er),

where the four exponents are maxima of ex+ey+et, ey+et, et, er respectively over the integer numerator support. Thus this is a finite integer-coefficient verification of a polynomial identity, not a sample grid or numerical minimization. The exact local output is:

| w,v | numerator terms | a,b,c,d | positive nonzero coefficients after substitution |
|---|---:|---|---:|
| x,x | 183 | 9,7,4,3 | 803 |
| x,y | 194 | 9,7,4,3 | 656 |
| y,x | 213 | 9,8,4,3 | 882 |
| y,y | 217 | 9,8,4,3 | 751 |

Every nonzero coefficient is positive (all other coefficients zero). The coefficient of the pure Y monomial is 12 in each case (also that of T is 12); hence the numerator is strictly positive on the stated domain. All multiplication factors and denominators are positive, proving (5)>0.

By (3), every base edge ij has a common F-neighbor. Distinct vertices are either joined in F or joined in H, so F is connected and has diameter <=2. H has edges, so F is not complete and the diameter is exactly 2. Counting distance-one and distance-two endpoints gives the ordinary and typed Moore bounds in the statement: for a vertex in class i, an F-neighbor of class r has f_rj-[i=j] other neighbors in class j. Overcounting paths can only weaken the bound.

## 5. Raw profile impact at D=21

The [A8 divisor gate](q1-two-degree-clique-agent8.md) is exhaustive for fixed deficiencies. Applying the typed Moore bounds to the raw profiles from that gate excludes the following tuples (s,k,l,N_L,N_H,a,b), where a,b are the base cross-neighbor counts:

    (126,104,119,18,108,90,15)
    (684,662,675,266,418,407,259)
    (112,90,103,28,84,69,23)
    (494,472,483,182,312,300,175)
    (252,230,237,182,70,65,169)
    (266,244,251,154,112,104,143)

The exact integer loop is included in the checker. The other 16 raw profiles require further analysis beyond this theorem; they are now all excluded in the subsequent [D=21 rigidity proof](q1-cone-deficiency21-agent117.md). The six exclusions are not measured relative to the subsequent quotient/overlap/valuation gates. General multiclass bases are not covered by the strict positivity proof, because (2) no longer determines all the class sums. Equations (2) and (3) remain available for attacking that case.

## Reproduction and verification boundary

Run python3 sims/cone_diameter117.py from the problem directory with SymPy installed. Both the strict sign proof and the raw profile counts are exact. No graph enumeration, random test, or external dataset is involved. The arbitrary-order graph/Green implication is the written proof; the finite integer-polynomial certificate is not yet Lean-formalized. The Q1 original priority HOLD is unchanged. Independent mathematical review and scoped novelty assessment requested.
