# Universal dominant-apex Newton face — Agent 64

**Structural theorem and conditional complete alpha-four subfamily; no unrestricted original-question solution or count change.**

Let G be any simple graph with n>=1 vertices and clique number <=3. Put H=I_a join G, where integer a>n, and D=overline H. For U subset V(G), let c_j(U) be the number of j-cliques and C_U(t)=1+c_1t+c_2t²+c_3t³. For r vertices chosen in I_a the clique vector is (c_1+r,c_2+r*c_1,c_3+r*c_2,r*c_3).

Under real weight w=(1,-1/a,1/a²,-1/a³), its weight is
A(U,r)=c_1-c_2/a+c_3/a²+r*C_U(-1/a),
and direct cancellation gives A(U,a)=a for every U.

For every induced graph K on m vertices and real t with 0<=t<1/m, a vertex-deletion induction gives 1-mt <= C_K(-t) <=1. Indeed, for any vertex v,
C_K(-t)=C_{K-v}(-t)-t*C_{K[N(v)]}(-t).
The induction hypotheses apply to both smaller induced graphs: C_{K-v}(-t)>=1-(m-1)t and 0<=C_{K[N(v)]}(-t)<=1 yield the lower bound 1-mt; nonnegative neighbor evaluation yields the upper bound C_K(-t)<=C_{K-v}(-t)<=1. Empty graphs start with C=1. In particular with t=1/a and a>n, all induced U satisfy C_U(-1/a)>=1-|U|/a>0. Thus A(U,r)<a for r<a. The threshold a>n is optimal uniformly: for the edgeless n-vertex graph, C_G(-1/n)=0, so r<a can also lie on the maximizing face. Exactly all full-apex terms, with r=a and arbitrary U, constitute the maximizing Newton face. Its polynomial is
in_w(J_D) = z1^a P_G(z1*z2^a, z2*z3^a, z3*z4^a),
where P_G(X,Y,Z)=Σ_U X^{c_1(U)}Y^{c_2(U)}Z^{c_3(U)}.

The four-variable exponent substitution has triangular integer matrix with diagonal entries 1, hence is unimodular and preserves irreducible nonmonomial Laurent factors. If P_G is absolutely irreducible, any factorization of J_D has only one initial factor containing the nonmonomial transformed P_G; any other initial factors are Laurent monomials (in the polynomial setting, necessarily powers of z1 up to constants). Such a monomial initial form does **not** rule out a nonconstant factor: unrestricted irreducibility remains open.

For connected clique-number-three cographs G, overline G is a disconnected independence-three cograph and P_G=J_{overline G}, absolutely irreducible by the existing Agent62 author-level alpha-three theorem. Thus the exact face constraint extends Agent62's biclique-root 3+1 result to *every* such connected G whenever a>|V(G)|. It is an author-level conditional application of the alpha-three theorem, not an independently reviewed original solution.

More generally, for this fixed w the necessary and sufficient condition for precisely the full-r=a face is C_U(-1/a)>0 for every induced U, since A(U,r)-a=(r-a)C_U(-1/a). The a>n bound is a simple universal sufficient criterion, not sharp.

**Next obligation:** exclude hypothetical factors whose initial form is a z1 monomial by exploiting other faces or specialization. Independently audit alpha-three dependence and novelty before any promotion.


## Full-polynomial irreducibility from an irreducible axis

The face calculation combines with the *opposite* Newton face to give a genuine all-variable irreducibility criterion, rather than only a constraint on an unresolved monomial-initial factor.

**Axis-transfer theorem.** Let G be a graph on n vertices with clique number at most three, and assume its profile P_G is absolutely irreducible. Let integer a>n, H=I_a join G, D=overline H. Let I_G(X)=sum_{U independent in G} X^{|U|}. If
T_{G,a}(X)=(1+X)^a+I_G(X)-1
is irreducible over Q, then J_D is irreducible over Q.

**Proof.** Denote the weight from the preceding section by w. For every nonempty induced U, the same deletion identity with t=1/a gives C_U(-1/a)<1: choose any vertex v, the induction gives C_{U-v}(-1/a)<=1 and C_{U[N(v)]}(-1/a)>0, hence C_U(-1/a)<1. Combined with 0<C_U(-1/a)<=1, the weight of the row (U,r) is
w(U,r)=a-(a-r)C_U(-1/a).
It is nonnegative and **strictly positive unless U is empty and r=0**. Thus the unique minimizing face of J_D is its constant term 1.

Suppose J_D=A B in Q[z1,z2,z3,z4], with nonconstant factors. Their constant terms are nonzero. Since the minimum of each factor's w-weights is at most 0, and minima add under polynomial multiplication, the minimum weight 0 of J_D forces both factor minima to equal 0. Furthermore the product of their minimum-face polynomials equals 1, so both minimum-face polynomials are nonzero constants. Therefore **every nonconstant monomial in either factor has strictly positive weight**.

The maximizing face is z1^a P_G(z1 z2^a,z2 z3^a,z3 z4^a). Unimodularity and absolute irreducibility of P_G imply that, after swapping A and B if necessary, the maximizing faces are
in_w A = c z1^k,
in_w B = c^{-1} z1^{a-k} P_G(z1 z2^a,z2 z3^a,z3 z4^a)
for some integer 0<=k<=a and c in Q*. This uses uniqueness of factorization in the Laurent polynomial ring and the fact that the displayed face has no monomial factor except z1^a. Because all nonconstant factor monomials have *positive* weight, neither factor can have maximal weight zero. Hence k>0 and a-k>0.

Specialize z2=z3=z4=0. Pure powers z1^j have weight j; the first factor has nonzero leading term c z1^k and the second c^{-1} z1^{a-k}, since in the transformed P_G the only pure-z1 monomial is the term 1 from U=empty. Thus the two axis polynomials A(X,0,0,0) and B(X,0,0,0) have respective positive degrees k and a-k. But their product equals J_D(X,0,0,0)=T_{G,a}(X), contrary to its irreducibility over Q. QED.

**New complete alpha-four subfamily (conditional only on the already established alpha-three core theorem).** For every pair of positive integers a>b, let
D=K_a disjoint-union K_b disjoint-union K_b disjoint-union K_b.
Then J_D is irreducible over Q. Indeed G=overline{3K_b}=K_{b,b,b} is a connected clique-number-three cograph, and P_G=J_{3K_b} is absolutely irreducible by the preceding independence-three theorem (author-level, awaiting independent review). For any induced U with r_i selected vertices in the three parts, 0<=r_i<=b,
C_U(-1/a)=prod_{i=1}^3(1-r_i/a)>0
since a>b. The face and strict-positive-minimum proof therefore work with a>b (the universal a>n=3b is unnecessary for this special G). On the z2=z3=z4=0 axis,
T_{G,a}(X)=(1+X)^a+3(1+X)^b-3.
After the shift Y=1+X this is Y^a+3Y^b-3; since a>b, it is Eisenstein at 3. Therefore J_D is irreducible over Q, completing this infinite independence-four subclass. This is **not** a resolution of the original unrestricted Conjecture 9.2, and its dependence on the unreviewed alpha-three proof must not be hidden.

The case a=b is not reached by this face: selecting all b vertices in one part gives C_U(-1/b)=0 and creates additional maximizing terms. For arbitrary G, the axis polynomial may be reducible and the monomial-initial obstruction remains. Neither missing case may be counted as solved.


**Source and novelty separation (checked 2026-12-14):** Samanta, *Kromatic Symmetric Functions and Cographs* (September 2026), Section 8, Lemma 8.1, Theorem 8.2 and Lemma 8.3, already establishes the Newton-simplex description of every disjoint-clique union and the homothetic Minkowski-summand lemma. Theorem 8.5 proves *pairwise coprimeness*, not self-irreducibility. Section 9.2, Theorem 9.5, already establishes the equal-size **two**-clique case. Accordingly the simplex and Minkowski steps below are **reconstructed source arguments, not new discoveries**. The potentially new contribution is their combination with the elementary irreducibility of the one-variable axis for **q>=3** equal cliques (and the separately developed unequal-four-component apex argument). See https://yau-assets.yau-science-awards.org/upload/202611/05/841308dcaf224f23ac04271f77217bb5.pdf (source pp. 33–35 and 39–40). A scoped literature review has not yet established external novelty beyond this exact source comparison.

## Complete uniform-clique family by a simplex Newton polytope

**Complete restricted theorem (no alpha-three dependency, using Samanta's established simplex lemmas).** For every pair of integers q>=2 and b>=1, the polynomial J_D over Q for D=qK_b (disjoint union of q copies of K_b) is irreducible. In particular the previously unresolved a=b case of K_a disjoint-union 3K_b is fully settled for a=b. The unrestricted Samanta Conjecture 9.2 remains open; this is a full solution of a nontrivial infinite subclass, not a counted solution of the original unrestricted problem.

**Exact Newton simplex (Samanta, Lemma 8.1 and Theorem 8.2; included here for self-contained reconstruction).** The complement H of qK_b is the complete q-partite graph with parts of size b. Select r_i vertices from part i, 0<=r_i<=b. The number of j-cliques is the elementary symmetric polynomial e_j(r_1,...,r_q), and each selected profile has positive integer coefficient prod_i binom(b,r_i). Hence the support of J_D lies in the image V(r)=(e_1(r),...,e_q(r)). Define v_k=(binom(k,1)b,binom(k,2)b²,...,binom(k,q)b^q) for k=0,...,q (binomial coefficients vanish when j>k).

Each coordinate e_j is multi-affine in the r_i. The standard multilinear interpolation identity on the cube [0,b]^q expresses V(r) as a convex combination of the 2^q endpoint profiles V(b epsilon), epsilon in {0,1}^q, using nonnegative weights prod_i (r_i/b if epsilon_i=1, else 1-r_i/b) that sum to 1. Every endpoint profile with k full parts equals v_k. Conversely each v_k is a support exponent (select exactly k whole parts). The Newton polytope is therefore **exactly**
P=conv(v_0,...,v_q).
These q+1 points are affinely independent: the q-by-q matrix with rows v_k (k=1,...,q) has lower-triangular entries binom(k,j)b^j and nonzero diagonal b,b²,...,b^q. Thus P is a full-dimensional lattice q-simplex, with vertex v_0=0 and the x-axis vertex v_1=(b,0,...,0).

**Simplex Minkowski lemma (Samanta, Lemma 8.3; reconstructed here).** If a full-dimensional simplex P has a Minkowski decomposition P=Q+R with nonempty convex polytopes, then Q=t+lambda P and R=-t+(1-lambda)P for some 0<=lambda<=1. One proof: for each vertex v_i choose its unique exposed decomposition v_i=q_i+r_i. The exposed face of P at any edge [v_i,v_j] is the sum of corresponding Q and R faces, each a segment or point parallel to v_i-v_j, so q_i-q_j=lambda_ij(v_i-v_j) with 0<=lambda_ij<=1. For every triangular face (i,j,k), the three edge vectors obey only the cycle relation; summing the three q-differences forces lambda_ij=lambda_jk=lambda_ki. All edges of a simplex are in triangles and the complete 1-skeleton is connected, so a single lambda works for every edge. Thus q_i=t+lambda v_i; all vertices of Q are among the q_i because every generic exposing direction of Q also exposes a vertex of P. Hence Q=t+lambda P, and similarly R. This argument also covers lambda=0 or 1.

**Factorization forces an axis factorization.** Suppose J_D=A B with nonconstant rational polynomials A,B. Their Newton polytopes Q,R satisfy P=Q+R (the exposed-support theorem for polynomial multiplication over an integral domain). Because J_D has constant term 1, each factor has a nonzero constant term, so 0 belongs to both Q and R; since 0 is a vertex of P, it must be their corresponding vertex. The simplex lemma then gives Q=lambda P and R=(1-lambda)P with no translation. Both are lattice polytopes. Their x-axis vertices are (lambda b,0,...,0) and ((1-lambda)b,0,...,0), so k=lambda b is an integer 0<=k<=b.

On specializing z_2=...=z_q=0, a monomial survives precisely when its clique profile has no edges, i.e. when all selected vertices lie in a single part of H. Consequently
J_D(X,0,...,0)=1+q sum_{j=1}^b binom(b,j) X^j=q(1+X)^b-(q-1).
The intersection of Q=lambda P with the x-axis is the segment from 0 to k e_1, and the vertex k e_1 is an actual monomial of A with nonzero coefficient. Thus A(X,0,...,0) has **exact degree k**. Likewise B specializes to a polynomial of exact degree b-k. A nontrivial factorization with both factors nonconstant corresponds to 0<lambda<1, hence 1<=k<=b-1, and would force a proper rational factorization of q(1+X)^b-(q-1).

**Elementary axis irreducibility, uniformly for all q.** After Y=1+X, the axis polynomial becomes f(Y)=qY^b-(q-1). For b=1 this is linear. For b>=2, suppose f has a rational proper factor of degree d, 1<=d<b. All its complex roots have equal modulus rho=((q-1)/q)^(1/b), so the modulus of their product is rho^d, a positive rational number because it equals the absolute ratio of the factor's constant and leading coefficients. Therefore ((q-1)/q)^(d/b) is rational. Write g=gcd(b,d), t=b/g>=2. Since q and q-1 are coprime positive integers, prime valuations force both q and q-1 to be perfect t-th powers (the exponent d/g is coprime to t). Two strictly positive consecutive integers cannot both be t-th powers for t>=2: (u+1)^t-u^t>=3 for u>=1. Contradiction. Thus the axis polynomial is Q-irreducible, and so is J_D. QED.

**Checks, scope, and priority.** Direct exact symbolic factorization of J_{qK_b} passed for (q,b)=(4,1),(4,2) (and the earlier unequal-block tests), and the closed-form exposed-face formula at q=4 passed b=1,2,3. These finite checks are not used in the theorem. The full polynomial q=4,b=3 symbolic factorization was interrupted by a timeout; the all-parameter proof above does not depend on it. The theorem is an author-level fully analytic result; an independent nonauthor review and an external literature/prior-art check are required before promotion to an authoritative original-problem verified status. It resolves a family, not the unrestricted question.

**Reusable criterion.** The same simplex argument works for any polynomial whose Newton polytope is the convex hull of 0 and v_1,...,v_q above and whose axis specialization is irreducible: a proper factor forces an integer decomposition of the axis degree b. The binomial-modulus argument is specific to the q equal-clique construction.

## General clique-union axis-transfer theorem and unconditional prime-multiplicity family

**Unconditional complete restricted result:** Let D=K_{a_1} disjoint-union ... disjoint-union K_{a_q} for q>=2 and all a_i>=1. Define the univariate axis
F_D(Y)=sum_{i=1}^q Y^{a_i}-(q-1).
If F_D is irreducible over Q, then J_D is irreducible over Q.

**Proof.** By Samanta's Theorem 8.2 and Lemma 8.3, the Newton polytope of J_D is a q-dimensional simplex Delta, and any Minkowski summand (after normalizing factors to constant term 1) is homothetic to Delta with the origin fixed. The unique nonzero vertex on the x_1 axis is (m,0,...,0), where m=max_i a_i (Samanta's w_1). If J_D=A B has two nonconstant rational factors, the homothety scales must lie strictly between zero and one (scale zero gives a point Newton polytope, hence a constant factor since its constant term is 1). Thus their axis vertices have positive integer first coordinates k and m-k, both <m. Setting z_2=...=z_q=0 preserves exactly the monomials from selections contained in one clique. Consequently J_D(X,0,...,0)=sum_i(1+X)^{a_i}-(q-1)=F_D(1+X). The two factor axis specializations have exact positive degrees k and m-k, contradicting irreducibility of F_D(Y), since linear substitution Y=X+1 is invertible over Q. QED.

**Eisenstein family.** Let p be any prime and a>b>=1. For D=K_a disjoint-union pK_b (one clique of size a and p cliques of size b), the axis becomes
F_D(Y)=Y^a+pY^b-p,
which is Eisenstein at p: its leading coefficient is 1; every lower coefficient is divisible by p; its constant term is -p and not divisible by p². Therefore J_{K_a disjoint-union pK_b} is irreducible over Q, **without the alpha-three prerequisite**. This includes the previously proven four-component case p=3 and additionally all prime numbers of repeated smaller cliques. More generally the same argument applies to N copies of K_b whenever v_p(N)=1 for some prime p, with a>b.

**Priority:** Samanta's source Theorem 9.5 already states the analogous *two*-clique axis irreducibility criterion, while Theorem 8.2 and Lemma 8.3 apply to arbitrary numbers of cliques. The new statement is a short but apparently unrecorded composition of his general simplex result with the axis criterion for q>=3. This exact comparison does not alone establish novelty against all external literature. It is an unconditional theorem (subject to independent proof review), not a full resolution of unrestricted Conjecture 9.2.

**Arbitrary lower-size prime-multiplicity extension.** Let p be prime, a>=2, and choose positive integers b_1,...,b_s<a and positive multiplicities m_1,...,m_s with p not dividing M=sum_j m_j. Put
D=K_a disjoint-union (disjoint union over j of p*m_j copies of K_{b_j}).
Then F_D(Y)=Y^a+p*sum_j m_j Y^{b_j}-p*M is Eisenstein at p: all coefficients except the unique leading term are divisible by p and the constant is divisible by p but not p². Thus J_D is irreducible over Q by axis transfer. This permits arbitrary numbers and mixtures of smaller clique orders, not merely one repeated size. Different b_j may coincide (combine their multiplicities); the only necessary restrictions are 1<=b_j<a and p not dividing M. This is a more flexible infinite family than the initial prime-multiplicity case, and the same exact proof establishes it.

## Coprime clique orders imply absolute irreducibility

**Unconditional complete restricted theorem.** Let q>=2 and let a_1,...,a_q be positive integers with gcd(a_1,...,a_q)=1. For D=disjoint-union_i K_{a_i}, the multivariate polynomial J_D is **absolutely irreducible** (over C, and hence over Q).

**Proof.** Sort a_1<=...<=a_q. Samanta's Theorem 8.2 gives the q-dimensional Newton simplex Delta=conv(w_0,...,w_q), where w_j is the clique-coefficient profile of the union of the j largest complete-partite sides; its first coordinate is S_j=a_q+...+a_{q-j+1}, S_0=0. In any nontrivial factorization J_D=A B over C, normalize constant terms to 1, possible since J_D(0,...,0)=1. By Samanta's Lemma 8.3, the Newton polytopes are lambda Delta and (1-lambda) Delta with 0<lambda<1; translations vanish because 0 is a vertex of both factors. Each lambda w_j is therefore an integral exponent vector. Hence their differences in the first coordinate yield lambda(S_j-S_{j-1})=lambda a_{q-j+1} an integer for each j. As gcd(a_1,...,a_q)=1, Bezout's identity forces lambda an integer, contradicting 0<lambda<1. QED.

**Sharp obstruction extracted from the proof.** For arbitrary clique sizes of gcd g>=1, any nonconstant factorization over C must have lambda=k/g with integer 1<=k<g. This reduces all possible factorizations to finitely many homothetic Newton-polytope scales even without an irreducible axis polynomial. In particular g=1 is fully settled over C. This generalizes Samanta's published q=2 coprime case (Theorem 9.5) to arbitrarily many connected clique components; it uses Samanta's previously established simplex and Minkowski lemmas, so only the gcd application to q>=3 is potentially new. Independent review and external novelty checking remain necessary; unrestricted Conjecture 9.2 is not resolved.
