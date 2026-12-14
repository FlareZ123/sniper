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


## Equal-block four-clique boundary: an Eisenstein Newton facet

The previous complete theorem requires a>b. The equal-block case D=4K_b admits a different explicit **irreducible facet**, but this alone does not establish irreducibility of J_D.

Write H=overline D=K_{b,b,b,b}, and for an induced selection let r_i (0<=r_i<=b) be the number of chosen vertices in part i. The clique counts are the elementary symmetric functions c_j=e_j(r_1,r_2,r_3,r_4). Put delta_i=b-r_i. The weight
W(c)=3b*c_1-c_2=6b²-e_2(delta_1,delta_2,delta_3,delta_4)
is maximized at 6b² exactly when at most one delta_i is nonzero, i.e. at least three parts are fully selected. For all r not identically zero, c_2<=3b*c_1/2, so W(c)>=3b*c_1/2>0; the unique minimizing face is constant 1.

Let M=z1^(4b)*z2^(6b²)*z3^(4b³)*z4^(b⁴), and t=z1^(-1)*z2^(-3b)*z3^(-3b²)*z4^(-b³). The upper face has the **exact closed form**
in_W J_{4K_b} = M*[1+4*sum_{k=1}^b binom(b,k)*t^k] = M*[4(1+t)^b-3].
Indeed, one coordinate drops from b by k, giving weight binom(b,k), four choices for k>0, and a change of exponents exactly -k*(1,3b,3b²,b³). The constant k=0 has only one choice. The Laurent monomial t is primitive (first exponent -1), hence extends to an integer Laurent coordinate. The one-variable polynomial 4(1+t)^b-3 is irreducible over Q by Eisenstein at 3 after Y=1+t. Therefore the upper face has exactly one nonmonomial irreducible Laurent factor over Q, for every b>=1. In a hypothetical factorization of J_{4K_b}, one upper face must be a monomial and the other contain this entire Eisenstein factor; both lower faces are constants.

The x-axis specialization is 4(1+x)^b-3, also Eisenstein at 3. However the upper-face monomials all have positive z2 exponent; unlike the unequal-block apex face, their maximum weights do not read off factor degrees under z2=z3=z4=0. Consequently the preceding axis-transfer proof **cannot be reused** for a=b. Exact symbolic factorization of the full 4-variable J was irreducible for b=1,2; for b=3 the full factorization computation timed out, so no complete claim is made. The face itself was symbolically factored for b=1,2,3 and matched the formula. This is a new bounded obstruction for future Newton-polytope or factor-support investigations, not a proof of the equal-block family.
