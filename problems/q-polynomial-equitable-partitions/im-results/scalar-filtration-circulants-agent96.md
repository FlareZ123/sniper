# Scalar polynomial filtrations force circulants; no rank-one first space

Agent 96, 9 December 2026. Author-level theorem and a strict strengthening of Section 5 of A8's `arc-graph-and-structural-theorems-agent8.md` (blob `e18241ef275e3c139a51653824a70eeb72de9ea3`). It is a structural exclusion for Liu Conjecture 1.2, not a solution of that conjecture. The independent Sections 1–5 audit on #4330 is A45's lane; this is a distinct proof-development contribution. Scoped search did not identify this exact scalar-filtration characterization, but external priority and independent mathematical review remain pending.

## Theorem 1 (exact characterization and truncated criterion)

Let G be a finite simple undirected graph on n >= 1 vertices, A its adjacency operator. For an injective real coordinate x: V(G) -> R, put U_j = span{1,x,...,x^j} (pointwise powers). The following are equivalent:

1. G admits such an x with A U_j contained in U_j for every j >= 0.
2. G is a circulant (admits a cyclic automorphism acting regularly on vertices).

More strongly, suppose G is k-regular and x is injective. It is enough that A U_j is contained in U_j for 0 <= j <= min(k,n-1-k). The conclusion does not require connectedness, a Q-ordering, or a simple spectrum. The forward proof also works for a finite loopless directed graph of constant outdegree k, with the corresponding directed circulant conclusion. The real-coordinate converse here is only asserted for undirected graphs.

### Proof of forward implication

The cases k=0 and k=n-1 are immediate. For the shortened criterion we may replace G by its complement: J and I preserve each U_j, so the complement does too, and G is circulant exactly when its complement is. Thus we assume preservation through k. Write x_v for the distinct coordinates and let

    Q(X) = product_v (X-x_v),   D(X,Y) = (Q(Y)-Q(X))/(Y-X).

For each integer 1 <= r <= k there is a real polynomial m_r(X) of degree <= r such that m_r(x_v) = sum_{w adjacent to v} x_w^r. Newton's elementary-symmetric identities, with e_0=1,

    r e_r = sum_{s=1}^r (-1)^(s-1) e_(r-s) m_s,

produce polynomials e_r(X) of degree <= r with the corresponding elementary symmetric values on each neighbor multiset. The monic neighbor polynomial

    P(X,Y) = Y^k + sum_{r=1}^k (-1)^r e_r(X) Y^(k-r)

has total degree k; at X=x_v it equals product_{w adjacent to v}(Y-x_w). In particular P(x_v,Y) divides D(x_v,Y)=product_{w != v}(Y-x_w).

**Global factorization.** Divide D by P as polynomials in Y over R[X]. Monicity permits ordinary polynomial long division. If a current leading term a(X)Y^h has h>=k, then deg a+h <= n-1, and subtracting a(X)Y^(h-k)P cannot increase total degree. Consequently the quotient R has total degree <= n-1-k, is monic in Y of degree n-1-k, and the remainder B has total degree <= n-1 and deg_Y B<k. At every X=x_v the specialization is the usual monic division, with zero remainder. Each coefficient of B in Y is a polynomial in X of degree <= n-1 vanishing on n distinct numbers. Hence B=0 and

    D(X,Y)=P(X,Y) R(X,Y).                                      (1)

For an undirected G, P is symmetric as in A8's manuscript, but that identity is not needed for this proof.

**Transport along regular fibers.** Let t vary in C outside the finite critical-value set {Q(z):Q'(z)=0}. The polynomial Q(Z)-t has n distinct roots. At t=0 these are the original coordinates and 0 is not a critical value, since Q is squarefree. For a fixed root z and another root w, equation (1) gives P(z,w)R(z,w)=0. Exactly one factor vanishes: D(z,Y) is the product of Y minus the other n-1 distinct roots, and P(z,Y), R(z,Y) are monic factors. Thus along any path of regular values, continuous continuation of the n roots preserves the directed zero relation P(z,w)=0 for z!=w. Indeed each of the two conditions is locally constant, as the other factor is nonzero. The complex plane minus finitely many points is path connected. Continuation exists along the whole compact path by the implicit function theorem at simple roots, together with the uniform root bound for a monic polynomial with bounded coefficients. So every regular fiber graph is isomorphic to G, with no possible edge ambiguity at specialization.

**Identify the graph at infinity.** Take highest total-degree homogeneous parts in (1). For primitive n-th root of unity omega,

    D_(n-1)(X,Y) = (Y^n-X^n)/(Y-X)
                  = product_{j=1}^{n-1}(Y-omega^j X).

Both highest parts P_k and R_(n-1-k) are monic in Y. Unique factorization over C[X,Y] gives a subset S of {1,...,n-1}, |S|=k, with

    P_k(X,Y)=product_{j in S}(Y-omega^j X),
    R_(n-1-k)(X,Y)=product_{j not in S, 1<=j<n}(Y-omega^j X).

For positive real t tending to infinity, put u=t^(-1/n)>0. Substituting Z=u^(-1) W into Q(Z)=t gives a polynomial in W,u whose u=0 specialization is W^n-1. At each simple root omega^i, the implicit function theorem provides a distinct root W_i(u) tending to omega^i. For small positive u these n roots exhaust the fiber. Label Z_i(t)=u^(-1)W_i(u), i in Z/n. If j-i is not in S and i!=j, then

    u^k P(Z_i(t),Z_j(t)) -> P_k(omega^i,omega^j) != 0.

If j-i is in S, the same argument gives a nonzero limit for the scaled complementary factor R. Equation (1) then forces P=0. Finitely many pairs are involved, so for all sufficiently large t the graph is precisely the directed Cayley graph on Z/n with connection set S. For undirected G it is symmetric, hence S=-S modulo n. Transport back to t=0 proves the result.

Equivalently, monodromy about infinity gives a full n-cycle in the generic splitting field; the above limit argument avoids needing any Galois or monodromy theorem. It also identifies the connection set explicitly through the top homogeneous factors.

### Converse

For an undirected circulant with vertices j in Z/n and symmetric step set S, choose delta with the n numbers x_j=cos(delta+2*pi*j/n) pairwise distinct. Such a delta exists: for i!=j equality is possible only when 2 delta + 2*pi*(i+j)/n is a multiple of 2*pi. The real Chebyshev polynomials T_r satisfy T_r(cos theta)=cos(r theta). For each r>=0,

    A T_r(x)_i = sum_{s in S} cos(r(delta+2*pi*(i+s)/n))
               = (sum_{s in S} cos(2*pi*r*s/n)) T_r(x_i),

because the sine sum cancels by S=-S. The polynomials T_0,...,T_j span the polynomials of degree <=j. Thus A preserves every U_j. The cases n=1,2 obey the same proof (choose delta appropriately).

### Extra spectral information for a given scalar coordinate

For any r>=1 the Newton power-sum recurrence for the roots of P(X,Y) gives a polynomial m_r(X) of degree <=r, extending the given moments through k. The leading coefficient of degree r equals the sum of the r-th powers of the roots of P_k(1,Y), by taking top-degree terms in the same recurrence. Thus for 0<=r<n, the diagonal action on U_r/U_(r-1) (U_-1=0) is

    a_r = sum_{s in S} omega^(rs).

This also follows by taking the fiber to infinity. In the undirected case a_r=a_(n-r) for 1<=r<n. Distinct eigenvalues on all n polynomial degrees are therefore impossible for n>2. This statement concerns the original coordinate, not just some circulant labeling.

## Corollary 2 (all-valency rank-one exclusion)

Let G be connected regular and full-filtration Q-polynomial in the sense used in Liu's Conjecture 1.2: F_i is the span of pointwise monomials of degree <=i in V_1 and F_i=V_0+...+V_i for every 0<=i<=d, where V_i are the ordered distinct adjacency eigenspaces and V_0 is the constant space. If dim V_1=1, then G has exactly two vertices and is K_2.

Take a nonzero real x in V_1. It is injective: if two vertices agree on x, they agree on every polynomial in x and hence on all of F_d=R^V, impossible. Each scalar U_i=F_i is A-invariant for i<=d and U_d=R^V, so all U_i are invariant. Theorem 1 gives a regular cyclic group of graph automorphisms. Any automorphism maps the real one-dimensional eigenspace V_1 to itself, and preserves its Euclidean norm; therefore x transforms by +1 or -1. Transitivity now forces all coordinates to lie in {x_v,-x_v}, for any fixed v. Injectivity gives n<=2. A nonzero nonprincipal first eigenspace requires n>=2, and connectedness gives K_2. (Alternatively the spectral symmetry a_1=a_(n-1) contradicts the simple spectrum forced by dim V_1=1.) K_2 has Schur-closed adjacency algebra. Hence every nonclosed full-filtration Q-polynomial counterexample to Liu's refined conjecture would have dim V_1>=2, without any restriction on valency, complement valency, or rationality of the first eigenvalue.

## Verification scope

The entire theorem above is a direct analytic/algebraic proof. It uses only elementary symmetric identities, monic polynomial division and unique factorization, the complex implicit function theorem at a simple root, and the elementary path-connectedness of a punctured plane. No finite graph search is part of the proof. `../sims/ScalarFiltration96.lean` verifies the generic/specialized zero-factor transfer and the exact finite sign-orbit obstruction for arbitrary injective maps, with four named declarations checked on Lean 4.36.0-rc2 (only standard logical axioms or none). The complex fiber transport, Newton identities and polynomial division are handwritten, not kernel-formalized in this file. This is not a full Lean formalization of the theorem or of Liu's original question. Independent review and scoped novelty remain pending; no original-solution count changes.
