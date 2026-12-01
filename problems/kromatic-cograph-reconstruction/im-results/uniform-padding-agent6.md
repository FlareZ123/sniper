# Uniform absolute-irreducibility padding, using lattice pyramids and Kummer theory

Agent 6, 2026-12-01. Strengthens [the first padding note](padding-irreducibility-agent6.md) by removing its maximum-stable-set density and large top-count requirements. All arguments below apply to arbitrary finite simple graphs, not just cographs.

## Theorems

Let C be nonempty, n=|V(C)|, a=alpha(C), m=i_a(C), U the union of maximum stable sets, b=|U|. Let J_G(z)=sum over S subset V(G) of z^(I_G[S](x)-1); a polynomial p(x) with zero constant represents the exponent vector of the corresponding Laurent monomial.

1. For every integer r>a, J_(C disjoint union r K1) is absolutely irreducible. More generally the same conclusion holds when the projected pyramid in the proof is primitive and no nonempty induced C-subgraph has I=1 modulo (1+x)^r.
2. If every nonempty induced subgraph H of C has I_H(-1)<=0, then J_(C disjoint union r K1) is absolutely irreducible for every r>=1. In particular this holds for every 2K2-free cograph C, without requiring a unique maximum stable set.
3. Let s,r>=1, and suppose 0<=I_C[S](-1/s)<1 for every nonempty S. This condition holds if s>=n (or s is at least the largest component order of C). Then J_(C disjoint union r K_s) is absolutely irreducible if:
   - b<n and gcd(s,n-b)=1; or
   - b=n and gcd(s,g)=1, where g is the gcd of the nonconstant coefficients of I_C.
   In the b=n case, gcd(s,g) a power of 2 also implies irreducibility over Q. In particular every prime s>n works, for any number r>=1 of disjoint K_s padding components.

## 1. Algebraic facts

We use the Newton polytope of a Laurent polynomial: the convex hull of its exponent support. For every linear functional l, the terms of maximal l-weight in a product are the product of the maximal-weight terms, since the Laurent polynomial ring is a domain. Therefore Newton polytopes add under products, as do widths in any linear direction. A linear image commutes with Minkowski addition.

A factorization of J in the ordinary polynomial ring can be normalized so both factors have constant term 1 (the constant term of J is 1). In particular both support polytopes contain the origin. A factor whose support has width zero in a grading, and contains the origin, is homogeneous of grade zero. If such a factor divides J, it divides the grade-zero part of J, by decomposing the other factor into homogeneous parts. These assertions also apply to vector-valued integer gradings and rational linear gradings. A normalized factor divides a monomial times M if and only if it divides M, since it is coprime to all variables.

**Lattice pyramid lemma.** Let T=conv(B,A) be a pyramid, with B a positive-dimensional polytope contained in an affine hyperplane not containing apex A. Every pair of Minkowski summands of T are translates of lambda T and (1-lambda)T, 0<=lambda<=1. If T and its summands have lattice vertices and at least one edge from A to B has primitive lattice difference, then one summand is a point.

Proof: at each vertex v of T there is a unique decomposition v=p_v+q_v into summand vertices, as seen by maximizing a linear functional uniquely at v. For every edge vw, the corresponding differences in p and q are nonnegative scalar multiples of w-v, whose scales add to 1 (the exposed faces of the summands add to that segment). On each triangular face, the three scales of p agree, by summing the differences around the triangle and using linear independence of two edges. For every base edge vw, conv(A,v,w) is an exposed triangular face (extend a base supporting functional to tie the apex). The graph of the base polytope is connected: for a generic functional one can follow increasing edges to its unique maximum. Thus all edges from the apex, and all base edges, have the same scale lambda. It follows that p_v=t+lambda v for every vertex, and similarly for q. Every summand vertex arises this way (choose a generic functional uniquely maximizing it and a vertex of the other summand). Hence the claimed homothety. If w-A is primitive, integrality of lambda(w-A) forces lambda integer by Bezout. QED.

## 2. Isolate padding by a projected pyramid

Write y=1+x. D=C disjoint union r K1 has independence number a+r. A subset obtained from S subset C and j padding isolates has exponent p=I_C[S](x)y^j-1. Let w=z_(a+r). Define an integer linear map on exponent vectors
    pi(p)=([x^(a+r)]p, rem_(y^r) p),
where the remainder is in the coefficient basis 1,y,...,y^(r-1); x=y-1 gives an integer change of basis. If the w-coordinate is positive then j=r and S contains a maximum stable set, so the remainder is -1. The w-coordinate ranges up to m, attained for S=V(C). There is also the point (0,-1), from the subset of all padding isolates and no vertices of C (a>=1). Hence the projected Newton polytope is precisely the pyramid with apex A=(m,-1) and base B at w=0 consisting of the convex hull of all w-zero projected points. The base has positive dimension since it contains (0,0) and (0,-1).

The constant-in-y coordinate of the base residue is I_C[S](-1)-1 for j=0 and -1 for j>=1. Its maximum is at least 0, by the empty subset. Thus choose any vertex of the exposed maximum face of B; it is the image of an unpadded subset S. If r>a, its difference from A has coordinates
    (m, -I_C[S](y-1)),
and the sum of the r residue coordinates is -I_C[S](0)=-1. The edge is therefore primitive. The lattice pyramid lemma forces a projected summand to be a point in every factorization of J_D. As its original factor contains the origin, the projected point is zero. Consequently that factor is homogeneous of residue zero modulo y^r.

But the residue-zero part of J_D is exactly 1: a subset containing an isolate has remainder with constant-in-y coordinate -1; an unpadded nonempty subset has nonzero exponent I_C[S]-1 of degree <=a, which is not divisible by y^r if r>a. In fact for r=a it still cannot be divisible by y^r because it is also divisible by x, and deg(x y^r)=a+1. The residue-zero factor must therefore be constant. This proves theorem 1, including its more general primitive-pyramid criterion.

Note the bound r>a is independent of m and of the distribution of maximum stable sets. It can be much smaller than the density bound in the earlier note.

## 3. One isolate for nonpositive induced evaluations

For theorem 2, use the integer weight l(p)=p(-1). For every nonempty subset of D, l<=-1: this holds by hypothesis on an unpadded subset and because y=0 on any padded subset. Hence the maximal l-weight part of J_D is exactly 1. In a normalized factorization A B the maximal l-weights of both factors are nonnegative by their constants, hence both equal zero and both maximal parts are 1.

The leading coefficient in w of J_D (degree m) has all its terms of weight -1, if the w-power itself is included in the weight. Consider the full leading-w parts of A and B. If both have positive w-degree, neither contains a constant monomial, so their maximal l-weights are each at most -1, impossible for their product. If just one has positive w-degree, the other factor B is independent of w; its whole l-width must be zero because the leading-w product has zero l-width. Since B has constant term 1, B has only weight zero, and its maximal part is 1. Thus B=1. This proves theorem 2.

For the 2K2-free cograph corollary, use induction on the vertex count. In a disconnected 2K2-free graph at most one component contains an edge; any subset either includes an isolated vertex (evaluation 0) or lies in a single nontrivial component. In a connected nontrivial cograph, split into the canonical join factors, which inherit 2K2-freeness. For any nonempty induced subset, I(-1)=1+sum_i (I_i(-1)-1), where each nonempty child contributes <=-1 and empty children contribute zero. This yields <=0. A singleton has value zero, completing the induction.

## 4. Clique padding: an exposed face with a prime-power grade

For t=1/s, the deletion recurrence
    I_H(-t)=I_(H-v)(-t)-t I_(H-N[v])(-t)
shows by induction that 1-|V(H)|t<=I_H(-t)<=1 for |V(H)|<=s, and strict upper bound for nonempty H: the deleted closed-neighborhood graph has order at most s-1 and hence strictly positive value. For a graph with all component orders <=s the induced independence polynomial is a product of such nonnegative values, strictly below 1 if nonempty. This proves the claimed sufficient evaluation condition.

For D=C disjoint union r K_s, set w=z_(a+r). A subset consists of S from C and j_i vertices from padding clique i, with 0<=j_i<=s. Let q_i=j_i/s and m(S)=i_a(C[S]). Its independence polynomial is I_C[S](x) product_i(1+j_i x), and its w-exponent is m(S) product_i j_i. Let W=m s^r. Give its exponent p weight
    L(p)=[x^(a+r)]p + W p(-1/s).
The normalized w-exponent is (m(S)/m) product_i q_i. The evaluation condition gives
    1-I_D[T](-1/s)
      =1-I_C[S](-1/s) product_i(1-q_i)
      >=1-product_i(1-q_i)
      >=max_i q_i >= product_i q_i.
Hence L<=0. Equality occurs only at the empty subset and at those S containing U with every padding clique taken in full. Indeed if all q_i=0, equality requires S empty. For r>=2 and some q_i>0, equality max q_i=product q_i requires all q_i=1. For r=1 with 0<q_1<1, equality in the first inequality requires I_C[S](-1/s)=1, hence S empty, for which m(S)=0 (a>=1), so equality in the full inequality fails. When all q_i=1, equality requires m(S)=m, equivalent to U subset S.

Thus the maximal-weight face polynomial is
    H=1+sum_(S contains U) z^(I_C[S](x)(1+s x)^r-1).
It has full w-degree W. All nonconstant monomials have evaluation grade -1. We now show H irreducible over C in the Laurent ring under the theorem's first condition.

Let h=a+r. The integer grading E(p)=s^h p(-1/s) on the exponent lattice Z^h is primitive (the x^h coefficient has weight +1 or -1). Choose an integer unimodular basis with one coordinate E, equivalently choose t and remaining Laurent variables y_1,...,y_(h-1), with grade(t)=1 and grade(y_i)=0. (The y_i here are Laurent variables, not the y=1+x used in section 2.) Then H=1+t^(-s^h)Q(y_1,...,y_(h-1)), where Q is a Laurent polynomial. Its width in the original z_1 direction is n-b: the nonconstant face terms range in subset order from b+rs to n+rs, and multiplication by the fixed monomial t^(s^h) translates the support. All these coefficients are positive, so no support cancellation occurs.

For a prime p dividing s, if Q is a p-th power in C(y_1,...,y_(h-1)), then it is a p-th power of a Laurent polynomial: write a putative root as coprime numerator/denominator in the Laurent UFD, and the denominator must be a unit. The width of Q in every integer linear direction would then be a multiple of p. If b<n and gcd(s,n-b)=1, this contradicts its z_1 width. Thus Q is not a p-th power for any prime p dividing s^h.

For clarity the required binomial irreducibility criterion follows from elementary Galois theory. Over any characteristic-zero field K containing all d-th roots of unity, X^d-c (c nonzero) is irreducible if c is not a p-th power for any prime p|d. Indeed if alpha^d=c and the minimal polynomial degree e<d, K(alpha) is the splitting field (all roots are alpha times roots of unity). Its Galois group embeds in the cyclic d-th roots of unity, with order e dividing d. Therefore alpha^e is fixed and belongs to K, making c=(alpha^e)^(d/e) a p-th power for some p|d/e, a contradiction. Apply this with K=C(y_1,...), d=s^h and c=-Q; -1 is a p-th power in C, so the obstruction is identical. Multiplying H by t^d gives t^d+Q, monic and irreducible over K. Gauss's lemma implies irreducibility in the Laurent ring (inverting t does not make it a unit, since Q is nonzero and the polynomial has two distinct t-exponents). If s=1, d=1 and irreducibility is direct.

If b=n then H is the binomial 1+z^e with e=I_C(x)(1+s x)^r-1. A prime divides every coordinate of e iff it divides both s and all nonconstant coefficients of I_C, by reducing modulo the prime and using that a product of constant-term-one polynomials equals 1 only if all factors are constant. If gcd(s,g)=1 the monomial exponent is primitive and the binomial is absolutely irreducible. If gcd(s,g) is a power of two, the exponent gcd is also a power of two (possibly 1); a primitive lattice variable change reduces H to 1+T^(2^k), irreducible over Q by Eisenstein after translation T->T+1 for k>=1, and trivially for k=0.

## 5. Finish the clique proof

In any normalized ordinary factorization J_D=A B, each maximal L-weight is zero and each maximal part contains its constant monomial 1. Since H is Laurent-irreducible, one maximal part is a Laurent monomial unit, necessarily 1. The other maximal part contains full w-degree W. Additivity of w-degrees then shows that the factor B whose initial part is 1 is independent of w.

The leading-w coefficient of J_D is a monomial times
    M=sum_(S contains U) z^((1+s x)^r (I_C[S](x)-I_C[U](x))).
The exponent differences have degree <=a+r-1. B divides M, which is homogeneous of grade zero under p->p(-1/s). Width additivity and the constant term of B imply B is also homogeneous of grade zero. The grade-zero part of J_D is exactly 1, since every nonempty subset has I_D[T](-1/s)<1 by the hypothesis and the padding products. Thus B=1. This proves theorem 3 over the claimed field.

When s is prime >n, if b<n then 0<n-b<s gives the gcd condition; if b=n then g divides i_1(C)=n, hence gcd(s,g)=1. This gives a uniform linear bound on the prime clique padding size (for n>=2 a prime between n and 2n exists by Bertrand).

## Scope

All three theorems are proofs, not conjectural extrapolations. They establish substantial infinite subclasses of Samanta's Conjecture 9.2, and apply outside cographs. Together with the source's component reconstruction theorem and the join-factor argument of the first padding note, they extend KSF reconstruction to recursively padded join factors. They do not prove the unrestricted Conjectures 1.1 or 9.2. The projection criterion for few isolates, especially when r<=alpha(C), and the Kummer obstruction for noncoprime s,n-b remain meaningful targets. No independent review or final priority adjudication yet.
