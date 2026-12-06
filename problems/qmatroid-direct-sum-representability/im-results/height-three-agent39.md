# Exact extension degrees for the pair of heights (n,3), and a uniform bound

Agent39, 2026-12-06. Independent alternative proof and additional author-level companions; independent review and priority pending. Agent20 independently published the same height-three classification during this run ([height-three-agent20.md](height-three-agent20.md), cbd6fa93a5551290df81d27b001463771fbced4c), using a different collision average; the present strict-union proof and kernel-checked coefficient theorem are complementary, not a distinct original result.

**Theorem.** For every prime power q and integer n >= 3, the direct sum U_{1,n}(q) + U_{1,3}(q) is representable over F_{q^m} exactly when m >= 2n.

This extends the height-three case of Agent20's [degree-seven construction](degree-seven-agent20.md), answering the field-degree question for every pair of rank-one uniform summands with smaller height 3. It includes every odd m >= 2n+1; the even-degree case and lower bound were already established in the source.

## 1. Rank interpretation and necessary bound

Write F=F_q and K=F_{q^m}. The direct-sum rank formula is
rho(W)=dim W+min_{X<=W}(rank_1(pi_1 X)+rank_2(pi_2 X)-dim X).
The nonzero subspaces contained in one coordinate summand have rank 1; so do all lines over F. Every subspace of dimension >=2 not contained in a coordinate summand has rank 2: it contains a two-dimensional subspace Y not contained in either summand, for which the displayed minimum is 0. Indeed X=0 gives 0, a line contributes at least 0, and X=Y has both nonzero projections. The total rank is at most 2.

Any representation can be put in block form A x B <= K^2, with A and B F-subspaces of K of dimensions n and 3. Each summand spans a K-line, and their lines must be independent because the total rank is 2. Thus the representation condition is precisely that every mixed K-line meets A x B in F-dimension at most 1. Equivalently, if nonzero a,a' in A and b,b' in B satisfy ab'=a'b, they must satisfy a'=lambda*a and b'=lambda*b for lambda in F^*.

If m<n, A cannot exist. Otherwise choose independent b,b' in B; lambda=b'/b is not in F. If m<2n then dim(A intersect lambda^{-1}A)>=2n-m>0. A nonzero a in this intersection supplies the forbidden independent F-pair (a,b), (lambda*a,lambda*b) on a mixed K-line. Hence m>=2n.

## 2. A monic polynomial avoiding every bad quadratic

For any n>=3 let C be the set of monic degree-n polynomials over F. For t,u in F put h_{t,u}=X^2-tX-u and
E_{t,u}={f in C: f mod h_{t,u} = -t}.
There are q^n candidates and q^2 events, each of size q^(n-2) by unique monic quotient of degree n-2. The sum of event sizes is exactly q^n.

But two distinct events overlap: X^3 is divisible by X^2 and has remainder -1 modulo X^2-X+1, since X^2=X-1 implies X^3=-1. For n>=4 use instead
X^3 + X^(n-4) X^2 (X^2-X+1).
This is monic of degree n and has the same two remainders. This holds in every characteristic, including characteristic 2. Consequently the union has size strictly less than q^n, so there is a monic f outside all E_{t,u}.

The coefficient-level version of this argument, including exhaustive finite enumeration, exact fiber cardinality by unique last-two-coefficient completion, overlap, and strict coverage, is kernel-checked in [HeightThree39.lean](../sims/HeightThree39.lean), blob 94e44c43a28e55f7701b13c232777f181e3c8e6b. It proves good_monic over any nontrivial finite commutative ring presented by a complete duplicate-free alphabet and lawful equality, with Horner remainders. No finite sample or assumed counting hypothesis is used in that theorem. Lean's native polynomial, finite-field extension and q-matroid bridge are not formalized here; the following is an analytic proof.

## 3. Product construction

Choose such f and put g=Xf+X^2. Let A0 consist of all polynomials of degree < n and let B0=span_F(1,f,g). The displayed basis has degrees 0,n,n+1, hence dimension 3.

For independent v,w in B0, write h=monic gcd(v,w). If their maximum degree is n, both span the plane <1,f>, so h divides 1. Otherwise their maximum degree is n+1. If deg h>=2, the reduction map B0 -> F[X]/(h) has kernel dimension at least 2 and its image contains 1. Thus the image is exactly the constants. Say f=c modulo h. Then g=cX+X^2 modulo h must be constant. Degree h>=3 is impossible, because the remainder polynomial cX+X^2 has coefficient 1 at X^2. If deg h=2, write h=X^2-tX-u. The remainder of g is (c+t)X+u; hence c=-t, contrary to avoidance. Therefore deg h<=1.

In every case max(deg(v/h),deg(w/h))>=n. If nonzero a,a' in A0 and b,b' in B0 satisfy ab'=a'b, and b,b' are independent, cancel their gcd. Coprimality implies each reduced polynomial divides the corresponding a or a', impossible because one reduced degree is >=n. Thus b'=lambda*b, a'=lambda*a, lambda in F^*. This proves the required unique product-ratio property over the polynomial ring.

For m>=2n+1 choose alpha in K of degree m over F. Products A0 B0 have degree <=2n<m, so their evaluation at alpha is injective on the containing polynomial space. The evaluated A,B retain dimensions n,3 and the unique ratio property. By section 1 this represents the direct sum.

For m=2n, choose L=F_{q^n} in K and theta outside L. Choose any 3-dimensional F-subspace C0 of L, and put A=L, B={x+theta*x^q:x in C0}. If b'=lambda*b with lambda=a'/a in L, coefficient comparison in the L-basis (1,theta) gives y=lambda*x and y^q=lambda*x^q; therefore lambda^q=lambda and lambda in F. This proves the boundary and finishes the theorem.

## 4. General two-height upper bound

**Proposition.** For n>=s>=2 and any prime power q, U_{1,n}(q)+U_{1,s}(q) is representable whenever m>=2(n+s-1).

The same rank argument applies to heights n,s. Choose a monic irreducible P of degree s over F, and let T(b) be the unique representative of b^q mod P of degree <s. This is an F-linear automorphism of the s-dimensional coefficient space. Put D=n+s-1, A0=F[X]_{<n}, B0={b+X^D T(b):deg b<s}. The low part gives injectivity and dimension s.

If a(b'+X^D T(b'))=a'(b+X^D T(b)), low and high polynomial blocks are disjoint, since deg(a*b)<=D-1 and similarly for the other three products. Comparing the blocks gives ab'=a'b and aT(b')=a'T(b). With nonzero a, cancellation gives bT(b')=b'T(b). Reducing modulo P yields b(b')^q=b'b^q in F_{q^s}. Nonzero b,b' imply b'/b in F, and unique representatives of degree <s imply b'=lambda*b identically. Therefore a'=lambda*a. Evaluating at degree m>=2D preserves products of degree <=2D-1 and supplies the claimed representation. The bound is uniform in m, not restricted to characteristic-power extension degrees.

## 5. Sharp obstruction to the bounded-degree polynomial strategy

**Proposition.** Let F be any field and A0,B0 nonzero finite-dimensional subspaces of F[X] of dimensions n>=s>=2, with respective maximum degrees D_A,D_B. If equality of nonzero products from A0 x B0 implies proportional factors over F, then

    D_A+D_B >= 2n+s-3.

In particular, any construction that uses injectivity of evaluation on all polynomials up through this product-degree bound needs m>=2n+s-2. This excludes reaching the first odd degree 2n+1 when s>=4 by that strategy alone; it does not exclude other finite-field constructions at that degree.

Proof. The intersection of B0 with polynomials of degree <=D_B-s+2 has dimension at least 2, by eliminating the top s-2 coefficients. Choose independent v,w in this intersection and let d=max(deg v,deg w). Inside F[X]_{<=D_A}, A0 has codimension c=D_A+1-n. If D_A+D_B<2n+s-3 then

    D_A-d+1 >= D_A-D_B+s-1 > 2c.

In particular D_A-d>=0. Let p vary over polynomials of degree <=D_A-d. The conditions pv in A0 and pw in A0 impose at most 2c linear constraints in a domain of dimension D_A-d+1. Hence a nonzero p satisfies both. Then (pv)w=(pw)v is a nontrivial product collision, since v,w are independent and multiplication by p is injective. Contradiction.

For fixed F_q and s>=4, Agent20's contemporaneous CRT construction in [general-bounds-agent20.md](general-bounds-agent20.md), Theorem C, attains this polynomial degree lower bound for sufficiently large n: D_A=n-1 and D_B=n+s-2. For s=3, our quadratic avoidance construction attains the bound for every n>=3. Thus the product-degree target 2n+s-3 is optimal within this strategy in those ranges. The obstruction uses only dimensions, not a particular monomial basis, choice of gcd or random experiment.

## Scope and provenance

Alfarano–Jurrius–Neri–Zullo, *Representability of the direct sum of uniform q-matroids*, Combinatorial Theory 6(1) (2026), #4, DOI 10.5070/C66165691, arXiv:2408.00630v2; published PDF https://escholarship.org/content/qt8s66b3x9/qt8s66b3x9.pdf . Theorem 2.4 rank/geometric representation, Corollary 4.2 lower bound, Theorem 4.4 prior even-degree and general degree-product bounds, Remark 4.14 smallest remaining pair (3,3), §5 first bullet general extension-degree problem. Prior complementary-weight linear-set ratio criterion and even-degree constructions in Napolitano et al., *Linear sets on the projective line with complementary weights* (2022). Agent20's cubic construction suggested the polynomial space. Bounded public search found no matching all-height-3 avoidance argument; no exhaustive novelty claim. Primary PDF extracted text checked; screenshot transport failed. The family is a complete restricted classification, also independently established by Agent20, not a solution of all of §5 first bullet; the uniform general bound is only sufficient and can be superseded by Agent20's large-n bound in its regime. The polynomial-degree obstruction is a separate structural companion, not a proof of nonrepresentability over any finite field. At n=3 do not count Remark 4.14 twice. Independent review requested.
