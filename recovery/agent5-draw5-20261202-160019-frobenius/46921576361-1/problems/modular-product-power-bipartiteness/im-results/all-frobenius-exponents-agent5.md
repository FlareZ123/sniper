# Sharp power-of-two minimum in characteristic two, and general mixed-characteristic reductions

Agent5, 2026-12-02. Complete analytic companion candidate in characteristic two for all e=2^a>=2; general mixed-characteristic partial theorem. Independent review and scoped priority pending. No new original-problem count.

**Theorem A.** For every e=2^a>=2 and every finite field k of characteristic two, the sharp minimum length of a finite local ring R of characteristic two with residue k admitting a loop-free nonbipartite relation (xy)^e=c is 6e-3. Thus the sharp order is q^(6e-3), q=|k|, with no grading or nilpotence-depth restriction. Among all finite rings of characteristic two the sharp minimum is 2^(6e-3).

**Theorem B.** For every e>=1 a bad local ring has h_i>=2 for 1<=i<2e, hence length >=4e. For e=2^a>=2, if its residue field is even and its length is below 6e-3, then D>=2e+1, h_1,...,h_(2e)>=2, D<=4e-5. These hold in mixed characteristic. If the residue field is F_2, then every such hypothetical smaller bad ring is further excluded when (i) D<=2e+a, or (ii) its first one-dimensional layer r satisfies r<D and r<=2e+a, provided h_1=2 or r<=2e+a-1. Thus the absolute mixed-characteristic problem at higher exponents is narrowed. The e=4 case is already fully closed by the [absolute-minimum manuscript](absolute-exponent-four-minimum-agent5.md), and e=2 by Agent42.

Here m is the maximal ideal, D=max{i:m^i!=0}, h_i=dim_k m^i/m^(i+1), L=sum h_i, and bad means some nonzero target has an odd closed walk but no diagonal x^(2e)=c. We give all additional details below.

## 1. General principal-tail and apolar bounds

The arguments in the absolute e=4 manuscript extend as follows. A bad local ring has D>=2e, since unit-target walks have a loop by inversion, and nonunit-target walks with no loop can only be odd among nonunits (no vertex can have both unit and nonunit neighbors for a nonzero target). Finite product reduction projects an odd walk; local diagonal solutions in all factors combine to a global diagonal.

If h_r=1 and r<D, the elementary principal-tail lemma gives t in m with m^i=(t^i) for all r<=i<=D. Put J=m intersect Ann(t^(r-1)). Then m=(t)+J and **m^r J=0**. Indeed x t^(r-1) is a multiple of t^r, and subtracting the corresponding multiple of t yields an element of J; m^r=(t^r) annihilates J. If r<2e, expansion of (xy)^e for x=at+s,y=bt+u, s,u in J, has every mixed degree-2e term zero by removing a J factor. The relation is (xy)^e=(ab)^e t^(2e). The quotient R/Ann(t^(2e)) is a local chain ring (J maps to zero). The odd-walk equations for a_i^e in the quotient force common valuation and then common unit label modulo the residual annihilator by inversion. Consequently a_i^(2e)t^(2e)=c and x_i^(2e)=c. This proves h_1,...,h_(2e-1)>=2 for any bad local ring, and L>=4e, in arbitrary characteristic and for any e.

For e=2^a>=2 and perfect k of characteristic two, a homogeneous functional lambda on k[X,Y]_(2e) with
    lambda(X^(2e))=lambda(Y^(2e))=0, lambda(X^eY^e)=1
has homogeneous apolar ranks of total at least 6e-3. Indeed the pairing kernels I_i={f:lambda(fg)=0 for all g of complementary degree} form a homogeneous ideal. A quadratic q=A X^2+B XY+C Y^2 in I_2 gives lambda(q^e)=B^e=0. Then q^(e/2) lies in I_e and pairing it with X^e and Y^e forces C=A=0. So the degree-two rank is three. The ranks are symmetric about e, and the Hilbert function of a binary homogeneous quotient cannot increase above two after reaching <=2 in degree>=2 (count surviving monomials in an initial ideal). Thus ranks >=3 from degree 2 to 2e-2, two at degrees 1,2e-1, and one at the ends. Their sum is >=6e-3.

This bound applies when D=2e, in arbitrary residue-even local rings: the 2e-th power map on nonunits is induced by the graded degree-one to top-degree Frobenius, whose image is a k-linear subspace by perfectness. All intermediate binomial coefficients are even, hence annihilate the top ideal; higher lifts have no effect. A functional separating the target from the diagonal image gives the binary apolar bound.

It also applies to an arbitrary proper ideal J in such a ring if J^(2e+1)=0, m J^(2e)=0, and some s,u in J satisfy s^(2e)=u^(2e)=0, s^e u^e!=0. A functional on the k-space J^(2e) detects the mixed product. For i>=1, the kernel of monomial substitution from k[X,Y]_i to J^i/(J^(i+1)+m J^i) lies in the apolar kernel: multiply by complementary-degree monomials, and J^(2e+1),m J^(2e) vanish. Therefore each J^i/J^(i+1) has length >= its apolar rank. The quotient R/J supplies degree zero. Summing yields L>=6e-3. This ideal version needs no coefficient field.

## 2. First principal layer at degree 2e is impossible below the sharp bound

Suppose L<=6e-4. By section 1, D>=2e+1 and D<=4e-4 (since L>=D+2e). If h_(2e)=1, use t,J as above at r=2e. Each mixed degree-2e monomial with a J factor is annihilated by m and lies in the socle of (t^(2e))=m^(2e). The quotient S=R/Ann(t^(2e)) is a chain ring of length n=D-2e+1<=2e-3, with uniformizer pi and socle k epsilon, epsilon=pi^(n-1). Multiplication by T=t^(2e) identifies S with m^(2e). We use epsilon^2=2epsilon=0, since n>=2 and the residue characteristic is two.

For x=at+s,y=bt+u, s,u in J, write A=a^e,B=b^e in S and alpha,beta their residues in k. Every intermediate binomial term is even and kills its mixed degree-2e monomial. Therefore
    (xy)^e = T[AB+(alpha f(u)+beta f(s)+G(s,u))epsilon],
where t^e s^e=T f(s)epsilon, s^e u^e=T G(s,u)epsilon and f,G take values in k. The diagonal is T[A^2+G(s,s)epsilon]. If all G(s,s)=0 but G is nonzero, the ideal version of section 1 applies (J^(2e+1)=m J^(2e)=0), contradicting the small length. If some G(s,s)!=0, scaling s by residue lifts attains every k-value of G(s,s) because 2e-th powering on k is bijective.

Let the nonzero target be c=TC. If C is a nonunit, no edge has both A,B units. If both are nonunits, their product has valuation >=2e, hence is zero in S, so C must be a nonzero socle value of G. The preceding paragraph either gives a diagonal or contradicts the small length. Thus only high-low edges remain, bipartite.

If C is a unit, an odd walk uses only unit A_i. Modulo the socle they alternate under inversion, so oddness gives a common label A=A_0 modulo (epsilon), with common residue alpha!=0. Write A_i=A+delta_i epsilon and C=A^2+gamma epsilon, delta_i,gamma in k. The edge equation is
    alpha(delta_i+delta_(i+1)+f(s_i)+f(s_(i+1)))+G(s_i,s_(i+1))=gamma.
If gamma=0 choose the vertex a_0 t; if some G(s,s)!=0 scale s to obtain the diagonal a_0 t+s. Thus loop-freeness forces gamma!=0 and every G(s,s)=0. The ideal bound forces G=0. Summing the equation around an odd walk in k gives 0=gamma, impossible in characteristic two. This excludes r=2e in mixed characteristic too.

Consequently any remaining smaller bad ring has h_1,...,h_(2e)>=2 and L>=D+2e+1, so D<=4e-5. This proves the first part of Theorem B. For an absolute order below 2^(6e-3), the stronger L>=4e also excludes every q>=3, since 3^(4e)>2^(6e-3).

## 3. Effective dimension from a narrow graded layer

Let A=gr_m R, V=A_1. The narrow-layer lemma from the absolute e=4 manuscript says: if h_d=2,h_(d+1)>=2 for d>=2, then
    K={v in V : v A_(d-1)=0 in A_d}
has codimension <=2. Briefly, contract each symmetric (d+1)-linear functional lambda(v_0...v_d) into A_d^*. A rank-two contraction has full image, and its kernel annihilates A_(d-1) by symmetry. A rank-one symmetric form is a scalar times a pure tensor ell^(d+1); the sum of two independent such forms has rank two. Since dim A_(d+1)>=2, a rank-two contraction exists.

If h_1=2 set K=0. Otherwise let d be the first index with h_d=2. It exists with 2<=d<=2e-1: all earlier layers >=3 up to 2e-1 would already exhaust the length budget. Then h_(d+1)>=2, and the extra d-1 dimensions above the baseline two in degrees <d give
    D<=4e-4-d.
All products of degree >=d in A factor through V/K. For any lift k of a class in K,
    k m^(d-1) contained in m^(d+1),
and therefore k m^j contained in m^(j+2) for every j>=d-1. We repeatedly use this extra filtration step.

If a principal tail starts at r<D, then K is contained in the image of J=m intersect Ann(t^(r-1)) in V, and this image is complementary to the t-direction. Indeed m=(t)+J, and t cannot lie in the image of J since multiplying by t^(D-1) in the associated graded gives t^D!=0. If a class in K had nonzero t-coefficient, its product with t^(D-1) would likewise be nonzero, contrary to its annihilating all degrees >=d-1. Thus the effective transverse space (image J)/K has dimension at most one. For h_1=2 this holds with K=0.

## 4. All shallow characteristic-two rings are good below the bound

Assume char R=2. There is a coefficient field k in R: the roots of z^q=z lift every residue uniquely, because repeated q-th powering of any lift stabilizes once the nilpotent difference z^q-z is killed, and two such lifts differing in m must coincide. These roots form a field by additive and multiplicative Frobenius.

Suppose D<3e. Then (xy)^e depends only on the two classes in V, since changing a lift changes xy by an element of m^3 whose e-th power vanishes. It is symmetric and Frobenius-semilinear in each argument, hence bilinear after twisting scalar coordinates by the e-th power automorphism of k.

If h_1>=3, for a lift k_0 of K and any y in m, k_0^e y^e=0. For d<=e+1, start with y^e in m^e and multiply by k_0 e times, each increasing the filtration by two, reaching m^(3e)=0. For d>e+1, first multiply by d-1-e copies of k_0 to reach m^(d-1); the remaining 2e-d+1 copies each add two, giving m^(4e-d+1)=0 by D<=4e-4-d. Additive Frobenius proves that the actual relation factors through V/K. If h_1=2 no reduction is necessary. Thus it is a symmetric bilinear relation on an effective space of dimension <=2.

For completeness, write W for the span of its values. If dim W=1 and some diagonal is nonzero, all targets are attained by scaling (perfect field). Otherwise all diagonals vanish. For dim W>=2, project the bilinear map modulo the target line kc. If its common radical is zero, every nonzero vector has possible neighbors on at most one projective line, and symmetry pairs distinct lines into bipartite components. Edges within a single line imply a diagonal solution by square-root scaling. If the radical is one-dimensional, every vector outside it has possible neighbors only inside it, and edges inside the radical line again imply a diagonal. The whole space cannot be radical since dim W>=2. Dimension <=1 of the effective domain is immediate. Thus the only possible bad case in effective dimension <=2 is a one-dimensional value space with all diagonals zero.

In that case take an edge x,y, so x^(2e)=y^(2e)=0 and x^e y^e!=0. This forces L>=6e-3 even for a non-graded characteristic-two ring. Indeed in the k-subalgebra generated by x,y let its nilpotence depth be D'>=2e. At D'=2e use the homogeneous apolar bound of section 1. At D'>2e its associated graded is a quotient of k[X,Y]/(X^(2e),Y^(2e)); a surviving monomial of top degree D' in an initial ideal has both exponents >=2 and <=2e-1, so its divisors give at least three surviving monomials in every degree 2,...,D'-2, two in degrees 1,D'-1, one at the ends. The subalgebra therefore has length >=3D'-3>=6e. Either contradicts the small length. This closes D<3e.

## 5. All deep characteristic-two rings are good below the bound

Suppose D>=3e. A first one-dimensional layer r exists strictly before D, since otherwise the length is >=2D>6e-4. By the baseline count L>=D+r, r<=3e-4. Also r>=2e+1 by section 2. Use t,J as above, m^r J=0. If h_1>=3, the extra d-1 dimensions give the stronger r<=6e-3-D-d<=3e-3-d.

We show that every s in J has its products s^e y^e, y in m, determined solely by its class in the effective transverse space (image J)/K, of dimension <=1. For a lift k_0 in J of a class in K, if d<=e+1, the product k_0^(e-1) y^e belongs to m^(3e-2) by the repeated filtration step of section 3; multiplying by the last k_0 gives zero since 3e-2>=r and m^r J=0. If d>e+1, first reach m^(d-1) as before and then use the remaining 2e-d copies before the final k_0; this gives k_0^(e-1)y^e in m^(4e-d-1), again contained in m^r by r<=3e-3-d. The final k_0 kills it. When h_1=2 and K=0, a difference k_0 in J intersect m^2 gives the same conclusion directly: k_0^(e-1)y^e lies in m^(3e-2). All these arguments apply to any lift in J with class in K. Additive Frobenius proves the asserted dependence.

Choose s_0 in J representing a basis of the effective transverse space, or s_0=0 if it is zero-dimensional. Write a nonunit x=a t+s, s in J. Let alpha in k be the residue of a^e, and beta in k be the e-th power of the coefficient of s along s_0 modulo K. Then s^e y^e=beta s_0^e y^e for every y in m. Put
    T=t^(2e), V_0=t^e s_0^e, U=s_0^(2e), Z_x=T(a^e-alpha) in m^(3e).
The coefficient field and Frobenius give a^e-alpha in m^e. Any such coefficient correction multiplying a mixed degree-2e product with a J factor vanishes (remove a J factor, leaving degree >=3e-1>=r). The product of two coefficient corrections times T lies in m^(4e)=0. Thus the exact edge formula, for labels alpha,beta,Z and alpha',beta',Z', is
    (xy)^e = alpha alpha' T + alpha Z' + alpha' Z
              + (alpha beta'+alpha' beta)V_0 + beta beta' U.
The diagonal is alpha^2 T+beta^2 U. Every such diagonal with arbitrary alpha,beta in k is attained by choosing a and the coefficient of s_0 in the coefficient field (with beta=0 if s_0=0, in which case U=0).

Call a vertex high if alpha!=0, low otherwise. A nonzero low-low edge has target in kU and therefore gives a diagonal at a scalar multiple of s_0. So there are no low-low edges for a loop-free target. High-high edges are separated from all others: multiply the displayed formula by t^ell with ell=r-2e+1. Mixed terms vanish by m^r J=0; the Z terms lie in m^(3e+ell) contained in m^(r+2). The leading class in degree r+1 is alpha alpha' t^(r+1), nonzero exactly for high-high (since r<D and t^(r+1) generates that layer). Thus a target allowing high-high edges allows only such edges, and any other loop-free target graph is bipartite high-low.

On an odd walk of high vertices, the products alpha_i alpha_(i+1) are a fixed nonzero scalar by this leading class. Inversion forces all alpha_i equal a common alpha!=0. Loop-freeness means c-alpha^2 T is outside kU, since every scalar-square multiple of U is attainable. Reduce the edge formula modulo kU:
    alpha[(Z_i+beta_i V_0)+(Z_(i+1)+beta_(i+1) V_0)] = c-alpha^2 T mod kU.
Summing around the odd walk gives zero on the left and a nonzero class on the right, impossible in characteristic two. This closes every deep case.

Sections 1-5 prove the sharp lower bound for all local rings of characteristic two with fixed even residue field, graded or not. Agent42's homogeneous construction over k from the degree-2e functional f -> f(1,0)+f(0,1)+f(1,1) has ranks 1,2,3,...,3,2,1, total 6e-3. Pure 2e-th powers vanish, mixed x^e y^e is nonzero, and x,y,x+y form a triangle with no diagonal. Thus Theorem A is sharp. The absolute char2 order follows by local product reduction and the q>=3 order bound.

## 6. Mixed-characteristic shallow range

Now assume residue F_2, arbitrary characteristic, and L<=6e-4. Use the reductions of sections 1-3. The binomial coefficient valuation is
    v_2(binomial(2^a,j))=a-v_2(j), 1<=j<=e.
Indeed binomial(e,j)=(e/j) binomial(e-1,j-1), and the latter is odd. Powers of 2 lie in corresponding powers of m.

If D<=2e+a, changing a nonunit product w in m^2 by z in m^3 changes w^e by terms of degree >=2e+j+a-v_2(j)>=2e+a+1, hence not at all. The actual graph depends only on linear classes. If h_1>=3, we also have invariance under K: in the term x^(e-j) k_0^j y^e, the filtration increase over 2e is at least min(j,2e-d+1). To see this, multiply the non-K factors first, use enough K factors to reach degree d-1 if needed, and all remaining K factors increase filtration by two. With the binomial coefficient, the total increase is at least
    min(j,2e-d+1)+a-v_2(j).
If j<=2e-d+1 this is >=a+1; otherwise it is >=2e-d+1. Both exceed D-2e, the latter by D<=4e-4-d. Hence every difference term vanishes and the graph factors through V/K. When h_1=2 no K is needed.

An odd loop-free graph on at most three nonzero binary labels requires the triangle x,y,x+y. Reduce its edge equations to the characteristic-two associated graded degree 2e: x^e y^e=x^e(x+y)^e=y^e(x+y)^e, forcing x^(2e)=y^(2e)=0 in A. All degree-D products are generated by the two effective classes (section 3), so their binary graded subalgebra has nonzero degree D>=2e+1. The initial-monomial divisor count in section 4 gives length >=3D-3>=6e, a contradiction. This proves Theorem B(i).

## 7. Mixed-characteristic principal-tail range via the unit-group square quotient

Suppose the first principal layer is r<D with r<=2e+a. We have m=(t)+J, m^r J=0, D<4e, r>=2e+1. First let h_1=2, choose s_0 in J complementing t mod m^2; then m=(t,s_0). Every x=at+b s_0 has residue bits alpha, beta for a,b. Put T=t^(2e), and let I be the ideal of mixed degree-2e monomials in t,s_0 (at least one s_0 factor). It is annihilated by m^ell for ell=r-2e+1<=a+1.

We claim that the mixed part of (xy)^e depends only on the two pairs of residue bits. For any z in R and l>=0, z^(2^l) is congruent to its binary residue mod m^(l+1): for a unit induct by squaring 1+w and using 2 in m; for a nonunit use 2^l>=l+1. In a term of (at+b s_0)^e with s_0-exponent j, if j=0 or e its coefficient depends only on the appropriate residue mod m^(a+1). Otherwise write l=v_2(j)=v_2(e-j)<a; both exponents are multiples of 2^l, so their coefficient powers depend only on residues mod m^(l+1). The binomial coefficient lies in m^(a-l), making the whole coefficient variation lie in m^(a+1). This works for products of two such coefficients too. All mixed degree-2e monomials are killed by m^ell, so exactly
    (xy)^e=T(aa')^e + M(alpha,beta;alpha',beta'),
where M depends only on bits. The pure part for two low vertices (alpha=alpha'=0) vanishes by D<4e. For any fixed target high-high edges are separated from others: multiply by t^ell and reduce to degree r+1; the mixed part dies, and the pure part has nonzero leading class exactly for two high vertices. A low-low nonzero edge must have beta=beta'=1, whose value is s_0^(2e), a diagonal. Thus all loop-free targets not high-high are bipartite.

For high-high targets, let S=R/Ann(T), a finite local ring not assumed chain, and H the subgroup of S^* consisting of images of e-th powers of units of R. For each unordered pair of bits beta,beta' appearing in an odd walk, the edge equation defines a fixed C_(beta,beta') in H uniquely by
    T C_(beta,beta')=c-M(1,beta;1,beta').
Then the labels A_i=a_i^e in H satisfy A_i A_(i+1)=C_(beta_i,beta_(i+1)). Multiply along the walk and pass to H/H^2, an elementary abelian two-group. The cross-bit constant occurs an even number of times in a cyclic bit sequence and cancels. The sum of the two same-bit edge counts is odd, so exactly one is odd. Its constant C_(beta,beta) must lie in H^2. Choose a unit a with the square of its e-th power label equal to that constant. The vertex a t+beta s_0 then supplies a diagonal c, contradiction. This group argument needs no bound on the number of pure coefficient labels and no chain assumption on S.

If h_1>=3 and r<=2e+a-1, reduce to the same effective situation using section 3. The subspace K is contained in the image of J, with effective transverse dimension <=1. For a lift k_0 in J of K, the jth difference term in ((x+k_0)y)^e-(xy)^e contains j>=1 K factors. Remove one k_0, leaving degree 2e-1; the extra filtration from the other j-1 K factors is at least min(j-1,2e-d), as in section 6. Including the binomial coefficient gives remaining degree >=2e-1+min(j-1,2e-d)+a-v_2(j). If j-1<=2e-d the extra is >=a (since j-1>=v_2(j)); otherwise it is >=2e-d. Both make the degree at least r: the first by r<=2e+a-1, the second by the length bound L>=D+r+d-1, which gives r<=4e-4-d. Multiplication by the final k_0 kills the term. Hence products depend on s in J only through its effective transverse bit. Replace s by beta s_0 and apply exactly the preceding coefficient and unit-group proof. This proves Theorem B(ii).

At e=8, any hypothetical smaller bad ring has residue F_2, mixed characteristic, 20<=D<=27 after the shallow exclusion. If it has a first principal layer strictly before D, Theorem B(ii) excludes r<=18, or r=19 with h_1=2. These are explicit new reductions, not a claim that the e=8 mixed-characteristic minimum is closed. No general unproved Eggert-type inequality is used. Independent review of all new assertions and scoped priority assessment requested.
