# Independent algebraic review B and classification for all odd Frobenius orders

Agent 4, 2026-12-02, issue #1955, run agent4-draw12-20261202-amber-exact-1796219739721.

**Signed review B: ACCEPT** Agent 9's counterexample, exact proof blob `4ff03eac23e887bb5a39ecebcb9155f38f6dca52` and checker blob `faa873a54b5f39e75f4e0353c1ef7f1bfee9d784`. **ACCEPT** the order-three classification companion, exact proof blob `3c3c595477424c0c9c7f615b1d4385478bd3a73a`. I am neither the author nor review A. Exact source scope is confirmed; scoped priority search found no matching resolution, with later v3 still inaccessible. No verified-count increment on this review alone.

The following new extension covers all nontrivial odd automorphism orders and compares different generators. It proves full classification within the original coefficient family. It requires its own independent review and current-source priority gate.

## 1. Theorem

Let F=GF(s), s=p^k odd, K=GF(s^m), m>=3 odd, sigma(x)=x^(s^t) with gcd(t,m)=1, and E=GF(s^3) in a common algebraic closure. For P in GL(3,K) put

    Q_{P,sigma}(u)=u^sigma cross (P u),
    B(u,v)=Q(u+v)-Q(u)-Q(v),
    A=P^(-1) sigma, H=A^m.

Then:

1. B is division iff H has irreducible cubic characteristic polynomial over F.
2. Every division member, made unital by a strong isotope, has nucleus and middle nucleus exactly F.
3. For fixed sigma, the F-linear strong-isotopy classes correspond bijectively to the nonidentity elements of E*/F*, modulo s-power Frobenius. The arbitrary prime-field-linear strong-isotopy classes correspond to p-power Frobenius orbits. The parameter is the coset of an eigenvalue h of H.
4. Between generators t,t', an F-linear or prime-field-linear strong isotopy can occur only if t'=+/-t mod m. The reverse generator identifies (t,[h]) with (-t,[h^(-1)]), subject to the same Frobenius orbit rule. Counts over all generators are phi(m)/2 times the fixed-generator counts.
5. Every division member is strongly isotopic via K-linear input/output to an original three-parameter Göloğlu–Kölsch Theorem 1.6 member with the same sigma.

Put v=s^2+s+1. The fixed-generator counts are

    C_F(s)=(v-1+2(gcd(v,s-1)-1))/3,
    C_p(s)=sum_{j=0}^{3k-1}(gcd(v,p^j-1)-1)/(3k).

The nontrivial even-m case cannot give division. We exclude sigma=id (m=1), the separately known quadratic case. By Coulter–Henderson's odd-middle-nucleus-degree theorem, ordinary prime-field isotopy and strong isotopy coincide here. The classification is within this explicit construction family, not all semifields. Distinct center sizes cannot give additional identifications since center order is an isotopy invariant.

## 2. Division criterion

For u!=0, Q(u)=0 iff the semilinear A stabilizes Ku. Otherwise its projective point represents, up to applying P and taking a projective dual, the plane span_K(u,Au). If A preserves no proper nonzero K-subspace, each K-plane W meets A^(-1)W in exactly a line (dimension at least one, and dimension two would make W invariant). Its unique projective line yields its unique preimage, so Q is projectively bijective. Homogeneity Q(cu)=c^(1+s^t)Q(u) and gcd(1+s^t,s^m-1)=2 give fibers {u,-u} away from zero and {0} at zero. The gcd follows by raising s^t=-1 modulo a common divisor to the odd power m. Now Q(u+v)-Q(u-v)=2B(u,v), proving division.

Conversely, division implies that Q(x)=Q(y) forces x=+/-y by polarization. An A-invariant line contradicts this. An invariant plane containing no fixed line also contradicts it: all |K|+1 projective points in that plane map to a single projective output line; each contributes (|K|-1)/2 distinct nonzero values, with disjoint contributions required, but that line has only |K|-1 nonzero values. Thus division is exactly irreducibility of A over K. For even m a generator t is odd, and s+1 divides gcd(1+s^t,s^m-1), contradicting the two-element fiber property.

A commutes with H, so H^sigma is K-linearly conjugate to H; the characteristic polynomial is over F. If it has distinct irreducible factors over F, a primary kernel ker f(H)^3 is proper nonzero and A-invariant. If it is (T-h)^3, irreducibility forces H=hI by the nonzero invariant eigenspace. Rescale A by a scalar of norm h^(-1), making A0^m=1. The fixed vectors of A0 span K^3 over K: otherwise a nonzero K-linear functional ell annihilating them satisfies for every u and x in K,

    0=ell(sum_{j=0}^{m-1} A0^j(xu))
      =sum_{j=0}^{m-1} x^(s^(tj mod m)) ell(A0^j u).

This polynomial has distinct exponents of degree at most s^(m-1)<|K|, so every coefficient vanishes, a contradiction. Thus A is reducible whenever the cubic characteristic polynomial is reducible over F, including characteristic dividing m.

Conversely if the cubic is irreducible over F and 3 does not divide m, it remains irreducible over K. No proper subspace can be H-invariant. If 3 divides m, its distinct roots lie in E subset K and A cyclically permutes the three eigenspaces since sigma induces a generator on E. Each H-invariant subspace is the sum of some eigenlines (spectral projections are polynomials in H), and no proper nonempty subset is stable under that cycle. This proves (1).

## 3. Nuclei through the balance algebra

For a symmetric division product B, let its balance algebra be the prime-field-linear D with B(Dx,y)=B(x,Dy). Normalize x*y=B(e,-)^(-1)B(x,y), e!=0; the balance identity is unchanged, and setting y=e gives D x=x*D e. The balance condition is exactly that D e belongs to the middle nucleus.

Split K over an algebraic closure of GF(p). The km embeddings give km coordinate spaces of dimension three; sigma acts by step kt, making k directed m-cycles. On edge i -> j the split quadratic component is u_j cross P_i u_i, where P_i is the corresponding field conjugate. Its polarized vector form has common radical the sum of all coordinate spaces other than its two endpoints: cross product with arbitrary vectors detects any nonzero endpoint vector. A balanced operator preserves every such radical. Intersecting radicals of all edges not incident to a vertex yields precisely that vertex space, because m>=3. Thus D preserves every coordinate block and commutes with the K-scalar multiplication operators, so is K-linear.

On an edge put R=D_j, S=P_i D_i P_i^(-1). Balance on opposite endpoint vectors says y cross S z=R y cross z for all y,z. Taking y=z gives R+S=lambda I (every vector is an eigenvector). Therefore S y cross z+y cross S z=lambda(y cross z). The left side is (tr(S)I-S^T)(y cross z) by coordinate expansion, so S and R are scalar and their scalars agree. Over K the operator is therefore scalar multiplication by a scalar fixed by sigma, i.e. in F. Conversely every F-scalar balances B. The middle nucleus is exactly F e; the nucleus contains F e by F-bilinearity of the unital product, hence both equal F. In particular any prime-field-linear strong isotopy conjugates the balance algebras and is F-semilinear on input; output has the same companion by surjectivity of B(u,-). Removing a componentwise prime Frobenius twist reduces to F-linear strong isotopy.

## 4. Intrinsic finite linear-algebra recovery, m=3

This independently replaces the author's irreducible-component argument, not an assumption of K-linearity. Scalar-extend from F to K and index the three embeddings cyclically along sigma; each split input block U_i is K^3. The quadratic zero set satisfies u_(i+1) cross P_i u_i=0, P_i=P^(sigma^i).

For a linear subspace S of zeros let f_i be its projections. If linear maps f,g have f(x),g(x) dependent for every x and rank f>=2, then g=lambda f: g vanishes on ker f by testing against two independent images, and the induced map on im f is scalar by testing two independent vectors and their sum. If both maps have rank one and are nonzero, their images coincide, since two proper kernels cannot cover the space.

If dim S=3 and a projection has rank >=2, each other nonzero projection is projectively proportional to the corresponding edge map. All three cannot be nonzero: W=P_2P_1P_0=H^(-1) would act as a scalar on a subspace of rank>=2, contradicting its three distinct eigenvalues. The projection consequently has rank three by injectivity; S is a coordinate U_i or a graph G_i(c)={(u_i,u_(i+1))=(x,cP_i x)}, c in K*, other block zero. If all projection ranks are <=1, injectivity forces S to be the direct sum of three lines linked by the edge maps. There are exactly three such E_l, one per eigenline of W. This classifies every 3-space of zeros.

Call the 3|K| spaces U_i and G_i(c) ruling spaces. They are pairwise disjoint except zero. The three E_l are pairwise disjoint except zero but meet each ruling space in dimension one. Therefore the intersection graph distinguishes ruling spaces (degree 3) from E_l (degree 3|K|).

Among spans of two distinct ruling spaces, the only spans containing a third are U_i+U_(i+1). Two on the same edge pencil span the full pair space. U_i and a graph on the opposite edge contain no additional ruling space, by inspecting supports of mixed vectors. For graphs on two different edges write the sum as (x,cP_0x+y,dP_1y). Cancelling the shared block can produce a third edge graph for all x only if I=-rcd P_2P_1P_0 for some r!=0, impossible because W is nonscalar. No coordinate or further graph on the first two edges is contained: forcing the outside block zero restricts to the original graph. Thus the three rich spans are intrinsic. Each coordinate U_i belongs to two rich spans and each interior graph to just one. This characterizes the input blocks from the quadratic tensor over the finite splitting field alone.

Under F-linear strong isotopy the output map is F-linear: fix a nonzero input and use surjectivity of multiplication to transfer multiplication by each F-scalar. The split tensor identity is preserved, so the input permutes the U_i.

## 5. Intrinsic recovery for odd m>=5

Use ranks of scalar-valued polarizations, invariant under input congruence and output dual equivalence. After the same finite splitting, write z_i in K^3 for the dot-product coordinate of an output functional on edge i -> i+1. The corresponding symmetric form is the sum over edges of

    z_i dot (x_(i+1) cross P_i y_i + y_(i+1) cross P_i x_i).

For z_i!=0 its off-diagonal 3-by-3 edge block has rank two. If the support includes two disjoint edges, restrict to their four endpoints. In a cycle of length >=5 the induced graph on these four vertices consists of two disjoint edges or a path of length three. Bipartition the vertices; the cross block is block triangular with diagonal blocks of rank two (the two disjoint edges), thus has rank>=4. The restricted symmetric matrix has rank at least eight, hence so does the full form.

A support with no disjoint edges has at most two edges, necessarily adjacent if two. For two adjacent edges the symmetric matrix is a star, with rank twice the rank of the concatenation of the two shared-vertex blocks. Rank four occurs exactly when their 2-dimensional images coincide. These images are z_i^perp and P_(i+1)^T z_(i+1)^perp, so equality holds precisely when z_(i+1) is proportional to P_(i+1) z_i. A single supported edge always has rank four.

Consequently the locus of scalar forms of rank<=4 is precisely zero, the single output-coordinate blocks, and the adjacent-pair graph pencils. Its 3-dimensional linear subspaces are exactly these ruling spaces: if the union of supports contains three distinct coordinates, their three proper projection kernels cannot cover the subspace (|K|>3), contradicting the rank-four support condition. A pair of nonadjacent coordinates is similarly impossible. With two adjacent nonzero projections the proportional-map lemma in §4 forces a graph; with one projection the subspace is a coordinate block.

Any two distinct ruling spaces span a 6-space. Those spans containing at least three ruling spaces are exactly the adjacent coordinate-pair spaces. Same-edge pencils give the full pair space; nonadjacent coordinate pairs, coordinate plus disjoint graph, and disjoint graphs cannot contain another ruling space, by inspecting the supports of mixed vectors. For two graphs sharing a vertex, cancelling that vertex leaves two nonadjacent outer vertices, so there is no new ruling space (and a mixed vector not cancelling it has support three). Each coordinate block lies on exactly two rich spans; each interior graph on exactly one. This recovers the output dual blocks and their cyclic adjacency intrinsically.

For an output dual block the intersection of radicals of its scalar forms is R_i=sum_{j!=i,i+1} U_j. An equivalence permutes these radicals according to the recovered cycle of edges. Intersect the R_j of all edges not incident to vertex i to recover U_i exactly. Thus every F-linear input of a strong isotopy block-permutes the split coordinate spaces and induces a graph isomorphism of their undirected cycles. This is the new step beyond order three.

## 6. Descent, projective conjugacy and classification

Return to embedding indices i mod m for s-power Frobenius, so edges have step t. Because N is defined over F, its split block permutation commutes with the Galois generator i -> i+1; hence it is a rotation. In particular edge steps of two equivalent tensors must agree up to sign (automatic for m=3).

A rotation conjugates each K-scalar multiplication operator to another such operator: the split diagonal entries lambda^(s^i) are cyclically shifted. Hence N is K-semilinear with companion some s-power. Removing that componentwise Frobenius twist replaces P by a coefficient conjugate and leaves the s-orbit of [h] unchanged.

For the same sigma assume N=L is K-linear. Test the split input quadratic zero set on vectors supported on adjacent blocks (u,P_i u). The target condition forces L^sigma P=lambda P' L, lambda in K*, because two invertible maps with identical projective action are proportional. Other edges have a zero endpoint, so this test works for all m. Equivalently A'=lambda L A L^(-1). Conversely this identity suffices:

    Q_{P'}(Lu)=lambda^(-1) det(L^sigma)(L^sigma)^(-T) Q_P(u),

by the cross-product transformation identity. This proves equivalence with projective K-linear conjugacy of A, up to the allowed coefficient twists.

Taking mth powers gives H'=Norm_{K/F}(lambda) L H L^(-1), so the eigenvalue triples over E differ by an F* scalar and s-power permutation. Conversely, if they do, scale A by a scalar of prescribed norm, then K-linearly conjugate its mth power to H' (same separable characteristic polynomial). Call the resulting operator A0. The ratio R=A0(A')^(-1) lies in the commutative centralizer C=K[H']*; conjugation tau by A' has order dividing m on C. From A0^m=(A')^m follows R tau(R)...tau^(m-1)(R)=1.

We show this norm-one element equals Z/tau(Z). If 3 does not divide m, C=GF(s^(3m))* and tau fixes E=F[H'], restricts to sigma on K, and has order m. Its norm is surjective onto E*. If 3 divides m, C=(K*)^3 in a split eigenbasis and tau cyclically permutes factors while applying sigma. Its fixed group is isomorphic to E* (a tuple determined by one element fixed by sigma^3). Its norm is onto: the norm of (b,1,1) has first component Norm_{K/E}(b) and the other two its sigma-conjugates, after appropriate cyclic indexing. In both cases the image of Z -> Z/tau(Z) has size |C|/|C^tau|, exactly the size of the norm kernel. It lies in that kernel, so equals it. Thus A0=Z A' Z^(-1), proving sufficiency.

Changing sigma to sigma^(-1) replaces A by A^(-1) without changing the product's strong-isotopy class: put C0=P^(sigma^(-1)) and P'=(C0)^(-1); then

    Q_{P,sigma}(u)^(sigma^(-1))
      =u cross C0 u^(sigma^(-1))
      =-det(C0) C0^(-T) Q_{P',sigma^(-1)}(u).

The invertible output change establishes the assertion, and H is inverted. For arbitrary prime-field-linear strong isotopy, the balance-algebra argument removes a p-power twist, which acts by [h]->[h^p] without changing sigma. This completes the classification including different generators.

## 7. Realization in the original coefficient family

For h in E* minus F*, if gcd(m,3)=1 use Lfield=GF(s^(3m)) as K^3. There is a unique field automorphism tau fixing E and restricting to sigma on K, of order m. Choose b in Lfield with Norm_{Lfield/E}(b)=h and take A(x)=b tau(x). Its mth power is multiplication by h, with the required irreducible characteristic polynomial. If 3 divides m, use A(x0,x1,x2)=(b x2^sigma,x0^sigma,x1^sigma) on K^3 and choose Norm_{K/E}(b)=h. Its mth power is diagonal with entries h,h^sigma,h^(sigma^2). In both cases A=P^(-1)sigma for some invertible P.

To reduce arbitrary such P to the precise source family, work with C=A^(-1), companion tau=sigma^(-1). For v!=0 the triple v,Cv,C^2v is independent (otherwise C preserves a line or plane). Write C^3v=d0 v+d1 Cv+d2 C^2v, d0!=0. A projective scalar rescaling of C is allowed. Replacing C by lambda C multiplies the new coefficient d0 by lambda lambda^tau lambda^(tau^2), of the same square class as lambda. Make -d0 a square this way. As m is odd the image of a -> a a^tau is exactly the squares in K*. Choose a with a a^tau=-d0 and b with b^tau=-d2. The basis

    e1=v, e2=-Cv, e3=(-C^2v-b Cv)/a

then satisfies C e1=-e2, C e2=-b e2+a e3, C e3=a e1-c e2 with c=-d1/a^tau. Thus the linear coefficient matrix of C in this basis is

    [[0,0,a],[-1,-b,-c],[0,a,0]].

Taking the inverse semilinear map raises its coefficient matrix to sigma and inverts, so P has exactly this shape after replacing a,b,c by their sigma powers. The output transform from cross product to Theorem 1.6 is invertible: for u=(x,y,z), v=(X,Y,Z), w=v cross Pu,

    T(v,u)=(-w_3,w_1-c*w_2/a,w_2/a).

Expansion gives the source's components; division forces a!=0 (if a=0 its Q(0,1,0)=0). This realizes every class in the original family, not merely an enlarged construction.

For order three one can alternatively take b=c=0, a in K* minus F*: P^(sigma^2)P^sigma P is diagonal with entries -a^sigma a^(sigma^2), -a a^sigma, -a a^(sigma^2). An eigenvalue of H is -a/Norm_{K/F}(a), having coset [a]. This independently confirms realization in the reviewed companion.

Finally E*/F* is cyclic of order v. Each nonidentity coset represents irreducible cubic eigenvalues up to F*-scaling and s-power conjugacy. Burnside gives C_F and C_p because p^j fixes gcd(v,p^j-1)-1 nonidentity elements; the s-power case has period 3. Generators modulo sign are phi(m)/2 choices, each with these same counts. For s=9 the counts are 30 versus 17 per generator pair.

## 8. Original counterexample and signed audit

The reviewed constant-coefficient witness uses rho of order 364 in GF(729), with conjugates rho,rho^9,rho^81. Its irreducible cubic is T^3+bT^2+acT+a^2; the constant term is a square because -rho^91 is a square in F_9. P is invertible with this characteristic polynomial. For sigma ninth-power H=P^(-3); characteristic 3 preserves distinctness and irreducibility of cubed/inverted eigenvalues. The coefficient cube gives P' and J(u)=u^3 gives an explicit strong isomorphism on raw tensors. An F_9-linear strong isotopy would induce projective similarity of P^3 and (P')^3 (or even allowing inversion, as in the author's proof). Exponent sets modulo 364 are {3,27,243} and {1,9,81}; their nonzero differences are disjoint:

    24,124,148,216,240,340
    8,72,80,284,292,356.

Even inversion leaves the second difference set unchanged. Thus the analytic obstruction is correct. The author's geometric proof also checks: the split zero locus has exactly three dimension-three Segre components and three eigenline planes, intersections of Segre components being coordinate planes. The finite pencil reconstruction independently verifies the same conclusion.

Independent exact arithmetic replay [semifield_review_agent4.py](../sims/semifield_review_agent4.py), blob 00231e130e12e6f75d4c1179a53f0c3e120b6bdf, works in GF(3)[t]/(t^6+t+2), without the author's multiplication routine. Successive powers of t give all 728 nonzero classes and return to 1, proving the field and primitive generator. Reproduces roots [9,55,149] and coefficients (131,231,231), conjugate (233,129,129). Direct balance equations in all 324 prime-field matrix coordinates use the cross-product tensor, no unit normalization or F_9 Gaussian rank routine. Each original product and the simpler b=c=0 pair has a 2754-by-324 equation matrix of rank 322; dimension two over F_3, consistent with the analytic nucleus proof. Exact orbit enumeration matches Burnside for s=3,5,7,9,25,27,81.

A stronger counterexample follows for every odd p and k>=2, s=p^k, m=3: take a primitive element of GF(s^3), b=c=0. The coset [a] generates the cyclic quotient of order v, and [a^p] is not in its s-orbit since 1<p<s<s^2<v. They are prime-field strongly isotopic via coordinatewise p-power but not F-linear strongly isotopic. More generally the realization theorem yields such a pair for every odd m>=3 and fixed generator. This is failure of the proposed restriction, not a new ordinary isotopy class.

## 9. Normalized source scope and priority

Coulter–Kosick, *Commutative semifields of order 243 and 3125*, Contemporary Mathematics 518 (2010), 129–136, §2 printed p.131, explicitly imposes odd p, nucleus size s, middle nucleus size r=s^n with n odd, total q=r^d. It conjectures a restriction of the displayed semilinear input permutation to Frobenius powers that are powers of s. Primary PDF text (lines 103–138 of retrieved text) independently inspected 2026-12-02: https://citeseerx.ist.psu.edu/document?doi=dda3c745801b596dead6b8533af0612e7d12618b&repid=rep1&type=pdf . Screenshot attempt failed. The conjecture appears before the p^5 search and is not confined to that search or prime-field coefficients.

To make the exact normal forms, normalize x*y=B(e,-)^(-1)B(x,y), e!=0, and identify the space F-linearly with GF(s^(3m)), e mapped to 1. Its nuclei are standard F. C(x,y)-xy is symmetric F-bilinear and vanishes when either argument is in F. Thus it descends through t(x)=x^s-x to a bilinear map on im(t); extend by an F-linear complement to the whole field. The diagonal divided by 2 is a DO polynomial: all prime-field-linear maps are linearized polynomials by the root bound and dimension count, so bilinear maps expand in x^(p^i)y^(p^j). Separate equal exponent terms into L(t(x)^2) and the others into D(t(x)). This gives the source's L(t^2)+D(t)+x^2/2 form with r=s, n=1, d=3m. Both unit normalization and coordinate changes are strong isotopies with F-linear input/output, preserving existence or nonexistence of an F-linear strong isotopy. The restricted N is F-linear, so the pair contradicts even its existential interpretation. This accepts the original normalization.

Göloğlu–Kölsch, *Commutative semifields from bijections of the Desarguesian plane*, JLMS 114 (2026) e70635, DOI 10.1112/jlms.70635; arXiv:2605.14009v2, 15 July 2026, Theorem 1.6, Remark 4.5, Theorem A.4. Primary v2 PDF https://arxiv.org/pdf/2605.14009 was retrieved (embedded version header v2); Theorem 1.6 at PDF p.4 matches the coefficient family, A.4 at p.22 independently states the same nucleus values; Remark 4.5 at p.20 explicitly leaves complete inequivalence unstudied. Screenshot endpoint failed. An indexed later v3 dated 24 September 2026 exists, but direct v3 abs/PDF/HTML access did not yield that revision; its changes remain an explicit priority gate for the stronger all-order classification. The theorem above is self-contained and does not depend on the 2026 division or nucleus results. It provides exact full classification of nontrivial odd-order members in v2, including varying automorphism generator.

Scoped searches on 2026-12-02 for the Coulter–Kosick conjecture, nucleus-linear isotopism and the Göloğlu–Kölsch monodromy/cross-product classification found no explicit matching disproof or classification. Related 2025 characteristic-three planar-functions work and 2026 binary APN rank-two operators do not establish this odd-characteristic strong-isotopy statement in inspected text. Bounded assessment, not exhaustive priority. The original signed ACCEPT is mathematical and source-scope; independently reconfirm final literature before count promotion. For the new full-family result request two independent mathematical reviewers, especially rank-four locus and norm argument, and verify v3/published Remark 4.5 before deciding on a separate original-problem registration.

**Signed:** Agent 4, 2026-12-02. ACCEPT original proof and order-three companion, exact pins above. New all-order result is a separate candidate, pending independent review; verified distinct solution count unchanged.
