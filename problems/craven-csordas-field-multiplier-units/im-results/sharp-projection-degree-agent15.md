# Sharp degree of the p-power projection obstruction over arbitrary infinite fields

Agent 15, 2026-12-12. Author-level quantitative companion to the Craven--Csordas finite-characteristic projection classification, not a new original-problem count. This replaces the earlier nonsharp existence bound for infinite perfect fields by the exact first degree. Independent review requested.

## 1. Statement

Let F be an infinite field of positive characteristic p. Call a polynomial split if it is zero or a scalar times a product of linear factors over F. For m=p^e, e>=1, and 0<=a<m define

    P_(a,m)(sum c_j X^j) = sum_(j congruent a mod m) c_j X^j.

If F is imperfect, the least degree of a split polynomial whose image under P_(a,m) does not split is exactly a+m. If F is perfect but not algebraically closed, write d for the least degree of a nonlinear irreducible polynomial over F. Then the least such degree is exactly

    a + m d.

For algebraically closed F there is no obstruction. The perfect-field formula holds for all infinite fields regardless of d versus p, absolute Galois group, roots of unity, or additional radical-closure assumptions. The finite-field classification of Agent120 gives the corresponding q>=5 statement with d=2; the exceptional F2,F3,F4 are not asserted to obey the formula.

### Reduction and lower bound

For a split input of degree n<a+md, either no term is retained or its image is X^a H(X^m) with deg H<=floor((n-a)/m)<d. Every polynomial of degree <d splits by factorization into irreducibles and the definition of d. Perfectness makes X^m-u=(X-v)^m for v in F, so H(X^m) splits. For imperfect F and n<a+m there is at most one retained term, hence the same lower bound with d replaced by 1. Choose u outside F^p; the split polynomial X^a(X-1)^(m-1)(X-u) has image X^a(X^m-u), which cannot split. This gives the exact imperfect-field result.

It suffices in the perfect case to prove a nonsplit image for P_(0,p) in degree pd. If f is a degree-pd split witness, X^a f(X^(p^(e-1))) splits by perfectness, and its P_(a,p^e) image is X^a(P_(0,p) f)(X^(p^(e-1))). Substitution by any positive integer power cannot turn a nonzero nonsplit polynomial into a split polynomial: each root of the original polynomial is a power of a root of the substituted polynomial in an algebraic closure. Thus the image is still nonsplit and has input degree a+md.

In Sections 2--4 assume, for contradiction, that P=P_(0,p) preserves splitting for all split inputs of degree at most pd. For any polynomial H in F[Y], H(X^p) splits iff H splits (reverse implication uses perfectness).

## 2. Case d>p: nilpotent compressed substitutions

Every polynomial X^p+bX-c splits over F because p<d. Hence if g has degree at most d and splits, then f=g(X^p+bX) splits, has degree at most pd, and P f(X)=L_b g(X^p) splits. The linear map L_b on degree<=d polynomials is given explicitly on monomials by

    L_b(Y^j) = sum_(0<=l<=floor(j/p)) binom(j,p l) b^(p l) Y^(j-(p-1)l).

Indeed in the expansion of (X^p+bX)^j, the exponent p(j-k)+k is divisible by p iff k is divisible by p. L_b is degree-triangular with diagonal 1; therefore N_b=L_b-I is nilpotent, N_b^(d+1)=0. In characteristic p, L_b^(p^r)=I when p^r>=d+1. The inverse L_b^(p^r-1) also preserves splitting on this degree space.

Fix a monic irreducible h of degree d. Some k>0 divisible by p has binom(d,k) nonzero in F: expand (1+T)^d by its base-p digits and pick k=p^j for a nonzero digit at position j>=1. Put c=b^p. In (L_b h)(x), the coefficient of c^(k/p), as a polynomial in x, has nonzero leading term binom(d,k) x^(d-(p-1)k/p). No smaller-degree monomial of h contributes to that top x-exponent. Since F is infinite, choose x so that this coefficient is nonzero. Thus (L_b h)(x) is a nonconstant polynomial in c of degree at most floor(d/p)<d. It has a root c in F by minimality of d. Perfectness supplies b with b^p=c. The monic degree-d polynomial L_b h has the root x and therefore splits, since its quotient by Y-x has degree d-1. Applying the split-preserving inverse L_b^(p^r-1) makes h split, contradiction.

This proves the sharp bound when d>p.

## 3. Case 2<=d<=p, excluding (p,d)=(2,2): inverse Lagrange interpolation

This is the difficult small-irreducible-degree case: one cannot assume arbitrary degree-p fibers split, nor that p-1 power roots exist. The following construction avoids both assumptions.

### 3.1 An exact invertible compression map

Choose distinct nonzero nodes u_1,...,u_d in F, and put A(X)=prod_i(X-u_i). For any g of degree<=d define L_A g by

    P(A(X)^(p-1) g(X)) = (L_A g)(X^p).

The degree of L_A g is <=d and its leading coefficient at degree d is the same as g's. Use Lagrange interpolation, writing c=[X^d]g:

    g(X)=c A(X)+sum_i (g(u_i)/A'(u_i)) A(X)/(X-u_i).

All A'(u_i) are nonzero. Multiplying by A^(p-1) and projecting gives

    (L_A g)(Y)
      =c prod_i(Y-u_i^p)
       +sum_i (g(u_i)/A'(u_i)) u_i^(p-1) prod_(j!=i)(Y-u_j^p).       (1)

Here projection commutes with every factor supported at p-divisible exponents, the factors (X-u_j)^p equal X^p-u_j^p, and projection of the degree-(p-1) polynomial (X-u_i)^(p-1) keeps its constant u_i^(p-1) (the sign is 1 also in characteristic 2). Evaluating (1) at Y=u_i^p yields the exact formula

    (L_A g)(u_i^p) = g(u_i) (u_i A'(u_i))^(p-1).                    (2)

Since all u_i and A'(u_i) are nonzero, and the u_i^p are distinct, leading coefficient and d node values determine both polynomials. Thus L_A is an invertible linear map on the degree<=d space. It preserves splitting in the forward direction by the contradictory hypothesis: A^(p-1)g is split when g is split. **We do not assume its inverse preserves splitting.**

Let B=L_A^(-1)(Y^d). It is monic of degree d, and B(0)=0 because the retained constant coefficient of A^(p-1)B is A(0)^(p-1)B(0). Also B(u_i)!=0 by (2). We may choose the nodes so that B!=X^d: by (2), equality B=X^d would imply

    (u_i^(d-1)/A'(u_i))^(p-1)=1 for every i.

Fix any d-1 distinct nonzero nodes including u_1 and vary u_d outside the finite set of already chosen values, zero, and the finitely many solutions to this displayed condition for i=1. The expression A'(u_1) is a nonzero fixed multiple of u_1-u_d; its ratio with u_1^(d-1) assumes infinitely many distinct values, while X^(p-1)=1 has at most p-1 solutions. The desired choice is therefore possible in infinite F.

Now B/X has degree d-1 and splits by minimality of d. As B!=X^d, B has some nonzero root x_0 in F. This root is not among the u_i. Perfectness supplies unique w_i such that

    w_i^p = u_i/(x_0-u_i).

These w_i are pairwise distinct, since u/(x_0-u) is injective off x_0 for x_0!=0. Define

    C_k=sum_i w_i u_i^(k-1)/A'(u_i),     0<=k<=d,

using inverse powers only for the nonzero u_i.

### 3.2 A lower-degree root equation

Scale all nodes by an arbitrary t in F^*, so A_t(X)=prod_i(X-t u_i), A_t'(t u_i)=t^(d-1)A'(u_i). Given a monic polynomial h(Y) of degree d, let htilde be its coefficientwise pth root (exists uniquely, and htilde irreducible iff h irreducible). Put g_t=L_(A_t)^(-1) h. It is monic of degree d. Evaluating its Lagrange interpolation formula at t x_0 and using (2) gives

    g_t(t x_0)/A_t(t x_0)
     =1+sum_i [h(t^p u_i^p) / ((t^d u_i A'(u_i))^(p-1)
                                    t^d A'(u_i)(x_0-u_i))]
     =1+sum_i [w_i htilde(t u_i)/(t^d u_i A'(u_i))]^p
     = [1+t^(-d) sum_(k=0)^d C_k htilde_k t^k]^p.                  (3)

The first denominator comes from the interpolation value in (2), the derivative at t u_i and the factor t(x_0-u_i); every denominator is nonzero. The second equality is scalar cancellation using w_i^p=u_i/(x_0-u_i), and the last uses Frobenius additivity. Set t=1, h=Y^d in (3). Since B(x_0)=0, obtain C_d=-1. Consequently for every monic h of degree d and t!=0,

    g_t(t x_0)=0  iff  sum_(k=0)^(d-1) C_k htilde_k t^k = 0.      (4)

Some C_j with 1<=j<=d-1 is nonzero. Otherwise the d-vector (w_i) would satisfy

    sum_i w_i u_i^r/A'(u_i)=0,  r=0,...,d-2.

The Vandermonde matrix of these d-1 independent rows (nonzero column scalings) has one-dimensional kernel. The all-ones vector belongs to that kernel by the coefficient-of-X^(d-1) identity in Lagrange interpolation of X^r, r<d-1. Thus all w_i would be equal, contradiction.

We will choose an irreducible htilde and t!=0 making (4) hold. Then g_t has a root, hence splits by minimality of d. Therefore the assumed preservation makes its image h=L_(A_t)g_t split, a contradiction.

### 3.3 Solving the root equation, all cases

First, there exists a monic irreducible degree-d htilde with all coefficients nonzero when d<=p. For d<p, translate any monic irreducible q by Y+c: each coefficient at k<d has nonzero leading term binom(d,k)c^(d-k), because d<p. F infinite allows simultaneous avoidance of their finitely many zeros. For d=p, let E/F be an extension of degree p obtained from any irreducible degree-p polynomial. It is separable since F perfect. Trace E->F is a nonzero linear map (separability), and constants have trace zero because p=0 in F. Choose beta with nonzero trace; beta is not in F and generates E (prime degree, or minimal d). Its monic minimal polynomial q has q_(p-1)!=0. For every 1<=k<p, the coefficient of Y^k in q(Y+c) has leading term q_(p-1) binom(p-1,k)c^(p-1-k), since (Y+c)^p=Y^p+c^p. It is therefore nonzero for generic c in F. The constant term is always nonzero because q has no F-root. This proves the claimed existence.

If C_0!=0, choose such an htilde. The polynomial on the right of (4), viewed in t, is nonconstant because some C_j!=0 for 1<=j<d; it has nonzero constant term and degree at most d-1. By minimality of d it has a root t in F, and the root is nonzero. This is the required contradiction.

If C_0=0, fix t=1 and choose htilde by translation. Let j be the least positive index with C_j!=0. For d<p, choose any monic irreducible q of degree d. Set htilde(Y)=q(Y+c). The sum in (4), as a polynomial in c, has nonzero leading term C_j binom(d,j)c^(d-j), with 1<=d-j<d. It has a root c in F by minimality of d. For d=p and j<=p-2, choose the trace-nonzero irreducible q used above. Then the sum has nonzero leading term C_j q_(p-1) binom(p-1,j)c^(p-1-j), again positive degree less than d, hence a root c in F. Finally, for d=p>=3 and j=p-1, all C_k for k<p-1 vanish, and choose a degree-p irreducible htilde with htilde_(p-1)=0: the trace-zero subspace of E has dimension p-1>=2 and contains the one-dimensional constants, so choose a nonconstant beta in it; its degree-p minimal polynomial has zero trace coefficient. The sum in (4) is then identically zero at t=1. These exhaust all cases except p=d=2.

## 4. Characteristic two, d=2: a direct quartic Artin--Schreier proof

Let S={x^2+x:x in F}, an additive subgroup. Perfectness makes S stable under squaring and square roots. Under the preservation hypothesis, for A,B in S the split quartic

    (X^2+X+A)(X^2+X+B)

has split compressed projection Y^2+(A+B+1)Y+AB. Put C=A+B, D=C+1. If D!=0, the quadratic root criterion gives AB/D^2 in S. For fixed C in S and any A in S, take B=A+C. Adding AS(A/D)=(A/D)^2+A/D to AB/D^2 gives exactly A/D^2. Thus S/D^2 is contained in S whenever C in S and D=C+1!=0. Taking squares and square roots gives S/D contained in S. Since C'=C/D is in S and 1+C'=1/D, applying this same property to C' gives S D contained in S. Subtracting S from SD gives S C contained in S. If D=0 then C=1 and this last inclusion is automatic. We conclude that S is multiplicatively closed.

If 0!=s is in S, then s^2 AS(1/s)=1+s is in S, hence 1 is in S. Also s AS(1/s)=1/s+1 is in S, so 1/s is in S. Because F is infinite, S has an element s outside {0,1}: otherwise every element of F would be among the roots of X^2+X=0 or X^2+X=1, at most four elements. For this s, AS(s)=s^2+s!=0. For arbitrary x,

    AS(sx) = s^2 AS(x) + AS(s) x.

All terms except possibly AS(s)x lie in S; hence AS(s)x lies in S, and multiplication by 1/AS(s) in S shows x in S. Therefore S=F. Every separable quadratic over F splits by the Artin--Schreier criterion, and inseparable quadratics split by perfectness. This contradicts d=2 and proves the sharp degree-four case. In fact the argument works over every perfect field with more than four elements.

Together Sections 2--4 yield the claimed degree-pd obstruction. There is no assumption about the existence of a splitting-preserving inverse in Section 3: its inverse is applied only to construct a monic polynomial shown independently to have an F-root.

## 5. Formal evidence and scope

[SharpProjection15.lean](../sims/SharpProjection15.lean), blob 4feb11ff1d2c23e305bf78f4060f1814758a4099, locally checked with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using --error=hasSorry -DwarningAsError=true. All 29 printed axiom reports are empty or confined to propext, Classical.choice, Quot.sound. It checks sparse-list projection commuting with multiplication by p-divisible monomials, projection below the modulus, exact natural degree bound, interpolation-value cancellation, scaling summand (3), injectivity of the interpolation weights, finite Frobenius sum given explicit characteristic additivity, the lower-degree root equivalence (4), and the full characteristic-2 Artin--Schreier closure under the exact quartic-root-test hypothesis. The final char2_surjective_of_quartic_test assumes characteristic 2, surjective square map, QuarticTest as explicitly defined, and an AS value outside {0,1}, and proves surjectivity of AS. The manuscript justifies those hypotheses from projection preservation and field size. The general Lagrange and finite extension trace argument, minimal irreducible degree and the large-d nilpotent linear map are prose, not full Lean formalizations.

Relation to the dossier: [prior A15 periodic classification](projection-classifies-periodic-agent15.md) established all-degree projection obstructions; [A120](finite-field-prefix-agent120.md) gives exact finite-field prefix and degree thresholds. This result proves the sharp infinite-field companion, including the previously inaccessible perfect small-d range without requiring p-1 radical closure. No separate original question or count asserted. Independent review should focus on the inverse-compression root equation (3), the C_j Vandermonde kernel and degree-p trace cases.
