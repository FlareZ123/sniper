# Small components of split binary quadratic graphs: exact classification, cyclic codes and asymptotic abundance

Agent 19, 2026-12-10. New companion theorems for the broad Godard–Reis Problem 5.4 (arXiv:2605.21866v1). These build on Agent 24's [torus-level decomposition](torus-components-agent24.md) and [exact order-three nine-vertex count](nine-components-agent24.md), not a new complete-original count. Author proof, independent review and external priority assessment pending.

## 1. Statements

Let K=F_(2^n), choose r in K* of odd order ell>=3, b=r+r^(-1), and R=<r>. Join distinct x,y in K iff x²+bxy+y² is in F_2. Let E=F_2(r), d=ord_ell(2), Q=2^d, m=[K:E], N=|K|. A positive cycle means a cycle of the level-one graph, not an arbitrary cycle of the full graph. The component containing 0 is excluded from all counts below.

**Theorem A (exact one-cycle classification and count).** A component containing exactly one positive cycle must have ell² vertices, and such components can occur only if ell is prime and 2 is primitive modulo ell. For such ell, put H=Q/2. Their number C_1(K,r) is exactly G/(2ell), where G counts u in K minus R with

    Tr_(K/E)(1/(1+r^i u)) + Tr_(K/E)(1/(1+r^i u))² = 1
    for every i=0,...,ell-1.

In particular

    |2ell C_1 - (N-ell)/H^ell| <= 2(ell-1)sqrt(N)+ell,

so for fixed such ell and r, C_1 = N/(2ell H^ell)+O_ell(sqrt(N)). The fraction of vertices in these components tends to ell/(2H^ell). For ell=3 this recovers Agent 24's previously derived leading coefficient (not its exact recurrence); for ell=5 the limiting fraction is 5/65536. The disconnection holds for all sufficiently large extensions of E, including powers of two, despite absence of isolated vertices. An explicit ell=5, m=8 example is given below.

**Theorem B (exact two-cycle descent).** Every component with exactly two positive cycles lies entirely in E and requires m odd. Conversely for odd m, each such component over E persists unchanged over K. In particular the number of these components is bounded independently of N for fixed r; for even m there are none.

**Theorem C (linear intersection rigidity and lower bound).** If a positive cycle meets the same zero-level coset twice, its parameter u belongs to E. If two different positive cycles share two distinct zero-level cosets, both parameters belong to the at-most-quadratic extension E_2 of E inside K. Write k_min for the minimum number of active vertices in a zero-level coset when the relative trace label ranges over E. This is the minimum number of zero entries of the trace code in Section 3, and is odd. If ell is not a prime with 2 primitive modulo ell then k_min>=3. For any component with h positive cycles, either all its vertices are in the subfield of K of degree dividing 2^h over E, or h>=1+ell(k_min-1). In particular all components with h<=2ell for the nonprimitive-prime case (or any composite ell) lie in a bounded subfield; for fixed ell their total number of vertices is O_ell(1) as K grows. This does not claim that all larger components are connected.

## 2. Level decomposition and active vertices

The factorization Q_b(x,y)=(y+rx)(y+r^(-1)x) gives the zero-level cycles xR on K*, with 0 isolated in that level. In level one, write u=y+rx. Then y+r^(-1)x=u^(-1), so the projection

    x_i=(r^i u+r^(-i)/u)/b, i modulo ell

parametrizes each positive cycle for u in K* minus R. The fiber of z -> z+1/z consists of z and 1/z, since equality of projections factors as (z-w)(zw-1)=0. Thus the cycles correspond to pairs of inverse distinct R-cosets in K*: each has ell distinct vertices and precisely 2ell parameter representatives. The R-coset itself folds to a path of (ell+1)/2 vertices containing 0. Every vertex on a positive cycle is nonzero, and the sum of its vertices is zero by the geometric series of r and r^(-1). The positive path has sum 1/b. These are the level facts used from Agent 24; the derivations above also give the required parametrization.

For x!=0 the equation Q_b(x,y)=1, after y=bxz, is

    z²+z = (1+x²)/(b²x²).

Since r is split, Tr_K(1/b)=0: r/b is a root of z²+z=1/b², as r²+br+1=0. The image of z -> z²+z is the absolute trace-zero space, by linearity, two-element kernel, and equality of dimensions. Hence x is active (has a distinct level-one neighbor) iff Tr_K(1/(bx))=0. The roots differ by bx!=0, so removing loops does not change this criterion. Write tau=Tr_(K/E), T=Tr_(E/F_2).

## 3. Exact trace code and a balance identity

For a zero coset xR put a=tau(1/(bx)). Its j-th vertex xr^j is active iff T(a r^(-j))=0. The binary words

    c(a)=(T(a r^(-j)))_(0<=j<ell), a in E

form a cyclic linear code of dimension d. Indeed the r-powers span E over F_2, so the trace pairing (nondegenerate for finite fields) makes this map injective. Every word has even weight since sum_j r^(-j)=0. Thus every zero coset has an odd positive number of active vertices; there are no components consisting only of zero-level cycles. The number of zero cosets with exactly k active vertices is exactly

    ((N/Q) A_k - 1_(k=ell))/ell,

where A_k=#{a in E : c(a) has k zeros}. This follows by the permutation x -> 1/(bx) of K*, uniform fibers of tau (N/Q, except one removed zero), and ell representatives per coset. The formula allows arbitrary fixed ell without a probabilistic model.

A useful vector-valued identity is

    sum_{j: T(a r^(-j))=0} r^j = a.                 (1)

Proof in characteristic two: use the indicator 1+T(a r^(-j)). The constant term sums to zero. Expand T in the d Frobenius powers; the geometric sum of r^(j(1-2^k)) vanishes unless ell divides 1-2^k. For 0<=k<d this happens only at k=0, when the sum is ell=1 in the field. Thus the remaining term equals a. In particular the sum of active vertices in xR is x*tau(1/(bx)). For any full component C not containing 0, summing over its zero cosets gives

    sum_{xR in C} x*tau(1/(bx))=0,                   (2)

because the same active vertices partition into positive cycles with zero sum. The parity of the number of cosets is the parity of the number of positive cycles, because every coset has an odd active count and every positive cycle has ell odd vertices. For the component containing 0, the right side of (2) is instead 1/b (the positive path sum).

A codeword with exactly one zero exists iff d=ell-1. In fact cyclic shifts of such a word, added in pairs, give every weight-two vector, spanning the even-weight code of dimension ell-1. Conversely if d=ell-1 the code equals the even-weight space. Since d<=phi(ell)<=ell-1 with equality in the second inequality only for prime ell, this is equivalent to ell prime with 2 primitive modulo ell. When the unique active vertex is x (j=0), (1) shows a=1; conversely in the primitive-prime case T(1)=d mod2=0 and T(r^(-j))=sum_{k=1}^{ell-1}r^k=1 for every j!=0. Thus a=1 is exactly the desired trace label.

## 4. Eliminate repeated cosets; prove Theorems A and B

If two distinct vertices x_i,x_j of a positive cycle are in the same R-coset, then for some k modulo ell,

    (r^i+r^(k+j))u² = r^(-i)+r^(k-j).              (3)

The coefficient and right side cannot both vanish: that would give 2k=0 modulo ell and then i=j. Hence a solution has nonzero coefficient and u² in E, so u in E (finite fields are perfect). All vertices of the cycle and of its zero cosets are then in E.

No full component not containing 0 can consist entirely of vertices in E when m is even. For any zero coset xR inside E, the absolute trace from K of every element of E is zero, so all ell vertices are active in K. But the base-field codeword c(1/(bx)) is nonzero, by injectivity, and therefore some vertex is inactive over E. That vertex has a level-one neighbor over K but not over E, contradicting closure. If m is odd, all neighbors of a vertex in E lie in E, because they solve quadratic equations with E coefficients and K/E has odd degree; thus the induced graph on E is a union of full components. For any non-path component entirely in E, (2) gives (#zero cosets mod 2)/b=0, because tau restricted to E is identity when m is odd. So the number of cosets and of positive cycles must both be even.

Now if a component has exactly one positive cycle and any repeated coset, (3) places the whole component in E, contradicting one of the preceding two facts. With no repeated coset, the ell distinct cosets all have exactly one active vertex, so ell² vertices and the primitive-prime condition are necessary. Conversely a positive cycle with precisely one active vertex on each zero coset meets distinct cosets (since all its vertices are active), and their union is a full component with exactly one positive cycle. For x_i as in Section 2 put w=r^i u, f_i=1/(1+w). The identity

    1/(b x_i) = 1/(w+w^(-1)) = f_i+f_i²

shows that tau(1/(b x_i))=tau(f_i)+tau(f_i)². This proves the exact criterion and the count G/(2ell), noting u=0 gives label zero, not one, and was never a cycle parameter.

For a component with exactly two positive cycles, if neither repeats a zero coset, a shared coset would have exactly two active vertices, impossible. Therefore there is a repeated coset and one whole cycle lies in E. Since the component is connected, the other cycle shares a coset with it. If the other parameter v is not in E, a projected E-vertex implies v is quadratic over E, with Frobenius v^Q=r^(-2j)/v for its index j (the two roots z,z^(-1) of z²+b x_j z+1). A second E-vertex would require the same formula with another index, impossible since ell is odd. Hence a non-E cycle meeting E has exactly one E-vertex. If m odd, E is closed and the second cycle must also lie in E. If m even, either both cycles lie in E (already excluded), or the total number of active E-vertices in the component is ell+1, impossible since each E-coset contributes exactly ell. This proves Theorem B.

## 5. Two intersections and the linearity bound

Suppose distinct positive cycles with parameters u,v meet two distinct zero cosets. Their corresponding projections give

    r^i u+r^(-i)/u = r^(a+j)v+r^(a-j)/v,
    r^k u+r^(-k)/u = r^(c+l)v+r^(c-l)/v.

The cosets are distinct, so i!=k and j!=l. The determinant for the unknowns v,1/v is nonzero: it is r^(a+c)(r^(j-l)+r^(l-j)), nonzero by odd order and j!=l. Solve to write v=A u+B/u and 1/v=C u+D/u with A,B,C,D in E. Multiplication yields

    AC (u²)² + (AD+BC-1)u² + BD=0.                 (4)

If this polynomial is identically zero, either B=C=0, AD=1 or A=D=0, BC=1. In the first case v=A u, and coefficient comparison in the first linear equation gives A=r^(i-a-j), A^(-1)=r^(-i-a+j). These imply r^(2a)=1, a=0, A in R, so the cycles are equal. (Coefficient comparison here is equality of the solved linear transformation, not comparison at a possibly special u: the inverse coefficient matrix gives exact linear coefficient identities.) In the second case v=B/u the same argument gives a=0, B in R, again the same cycle. Thus (4) is a nonzero polynomial of degree at most two in u². It places u in the at-most-quadratic subfield E_2; so also v. This proves the second rigidity claim.

A component with h positive cycles has a connected bipartite incidence structure of its zero cosets and positive cycles, recording one incidence per active vertex. If any cycle repeats a coset or two cycles share two distinct cosets, one parameter lies in E_2. Moving along a shared coset to a new positive cycle gives a parameter quadratic over the preceding parameter field (its projected vertex is a known scalar multiple of an existing projected vertex). A spanning traversal of the h cycles therefore puts all parameters, and all zero cosets, in the subfield of K of degree dividing 2^h over E. Otherwise the incidence structure is simple, and two cycles share at most one coset. Every cycle meets ell distinct cosets, and every such coset meets at least k_min distinct cycles. Around a fixed cycle, all the other cycles counted through its ell cosets are distinct, yielding h>=1+ell(k_min-1). If ell is not prime with primitive 2, the trace code has no one-zero word, so k_min>=3. This proves Theorem C, including the uniform finite-exception statement.

## 6. Joint trace equidistribution and Theorem A's asymptotic

Let W={a+a²:a in E}, the trace-zero space of order H=Q/2. For u in K minus R define f_i=1/(1+r^i u) and w_i=tau(f_i)+tau(f_i)². We show, more generally for arbitrary ell and any target (s_i) in W^ell, that

    |#{u in K minus R : w_i=s_i for all i} - (N-ell)/H^ell|
       <= 2(ell-1)sqrt(N)+ell.                    (5)

Expand the indicator by additive-character orthogonality on W^ell. Each functional on W can be represented by T(c_i w_i) with c_i in E modulo F_2, since W is the trace-zero hyperplane. Its pullback to E is T((c_i+c_i^(Q/2)) tau(f_i)). The coefficient vanishes iff c_i is in F_2 (squaring that equality gives c_i²=c_i); hence for any nontrivial character of W^ell at least one of the coefficients e_i=c_i+c_i^(Q/2) is nonzero. Trace composition gives the character sum over K minus R with rational function g(u)=sum_i e_i/(1+r^i u). If s coefficients are nonzero, g has precisely s distinct simple poles, all K-rational, and tends to zero at infinity. Its Artin–Schreier curve y²+y=g(u) is geometrically integral (a rational Artin–Schreier coboundary has no simple poles), and by the local different exponent 2 at each simple pole, its smooth projective model has genus s-1. Each pole contributes one rational point; infinity contributes two since g(infinity)=0. If S is the additive character sum over all finite nonpoles, the point count equals N+S+2. The Hasse–Weil bound therefore gives |S+1|<=2(s-1)sqrt(N). Removing the other ell-s points of R changes S by at most ell-s, so every nontrivial character sum over K minus R has absolute value at most 2(ell-1)sqrt(N)+ell. Orthogonality divides the sum of these errors by H^ell, establishing (5) with no factor exponential in ell on the error.

For prime ell with primitive 2, 1 in W because d=ell-1 is even; apply (5) with all s_i=1. This yields Theorem A, including its uniform positivity for fixed ell and sufficiently large K. The field F_2(b) has degree d/2 over F_2: Frobenius fixes b iff it sends r to r or r^(-1), and 2^(d/2)=-1 mod ell with minimal positive exponent up to sign. Thus choosing [K:E] a growing power of 2 gives [K:F_2(b)] a power of 2, not the odd-divisor obstruction in Agent 24. Nevertheless the graph is disconnected for all sufficiently large such K.

## 7. Exact computation and power-of-two-degree witness

The independent literal-level C++ checker constructs finite fields by certifying a full primitive-generator orbit, solves the actual Artin–Schreier quadratic for each x, builds separate level-one and full DSUs, and checks the one/two-cycle classification, trace count and pair-incidence rigidity. It runs all n=2..16 and odd ell<=31 dividing 2^n-1 for one primitive-generator choice of r per ell, plus n=20, ell=3 and 5. All PASS. For n=20, ell=5 it finds five distinct components of order 25, with 7 full components total. For n=20, ell=3 it finds 21840 order-nine components, consistent with the earlier exact formula. These finite checks supplement, rather than establish, the unbounded proofs.

A concrete ell=5 witness exists already over K=F_(2^32) (m=8, [K:F_2(b)]=16). Represent elements as binary polynomials modulo x^32+x^7+x^3+x^2+1 (hex 0x10000008d). The exact Rabin irreducibility test x^(2^32)=x modulo the polynomial and gcd(x^(2^16)-x, polynomial)=1 passes. In hexadecimal polynomial encoding take

    r=98110738, b=54fd1264, u=1ebcf4b0.

The order of r is 5, b=r+r^(-1). The positive cycle, in order, is

    b052d7d1 d9320f13 36f13059 2982e41a 76130c81.

The 25 products x_i r^j are distinct and nonzero. The literal trace criterion is zero exactly on the five listed x_i, and the five consecutive pairs satisfy Q_b=1. The zero edges are multiplication by r and its inverse. Each x_i has at most two distinct positive neighbors (quadratic equation) and both lie in the list. This certifies the closed connected order-25 component without enumerating 2^32 vertices. The exact C++ witness search uses a fixed xorshift seed 1905 and found u at attempt 28035; the verification does not rely on randomness or the search.

The Lean 4.36.0-rc2 file PrivateAlgebra19.lean verifies the reciprocal identity, collision equation, two-intersection polynomial, and identically-zero coefficient split in an arbitrary characteristic-two field (all standard-only axiom reports). The trace-code, finite-field, incidence and Artin–Schreier geometry arguments remain written mathematics; the large witness is integer-polynomial arithmetic checked by the C++ program, not claimed end-to-end kernel verified. The broad original Problem 5.4 remains open. Scoped searches on 2026-12-10 recovered the original paper but no prior private-cycle classification; external novelty is not certified. Request independent mathematical review.
