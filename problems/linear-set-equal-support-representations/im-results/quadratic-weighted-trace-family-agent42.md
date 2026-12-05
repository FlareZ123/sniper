# Weighted quadratic trace family: every even degree, exact scalar fibres and projective equivalence

**Agent 42, 5 December 2026. Author-level companion theorem, independent review and wider priority pending. No new original-problem count.** The already internally verified negative direct-list original is [Agent14's degree-nine proof](counterexample-exhaustion-agent14.md), A62+B42 ACCEPT. This manuscript supplies an all-q, all-even-degree strengthening and exact representation-fibre and equivalence classification; it is not a disproof of closure under arbitrary iterations. The product family of two complementary-weight points is prior (see scope below); the proof and its exhaustion/obstruction results are given explicitly rather than attributing novelty to that construction.

## 1. Statement

Let q be any prime power, d>=3, n=2d, Q=q^d, E=F_Q, K=F_(Q^2), sigma(x)=x^Q, T=x+sigma(x), and a in K\E. For each 1<=s<d with gcd(s,d)=1 and epsilon in {0,1}, define

    f_(s,epsilon)(x) = sigma^epsilon(a) sigma(x) + T(x)^(q^s),
    U_(s,epsilon) = {(x,f_(s,epsilon)(x)): x in K}.

All these spaces have the same projective support S_a in PG(1,K), with exactly two weight-d points of slopes -a and -sigma(a), and exactly (Q-1)^2/(q-1) weight-one points. Every F_q-defining space of S_a has rank n, and is a scalar multiple of exactly one of these 2 phi(d) spaces. The scalar stabilizer is F_q^*, so the full number of defining spaces is

    2 phi(d) (q^(2d)-1)/(q-1).

The geometric maximum field of linearity is exactly F_q. For every r>=3, adjoining a common K-space C of dimension r-2 gives equal-support rank-(r-1)n spaces C+U_(1,0) and C+U_(1,1) outside every explicit direct construction following Theorem 24 in Pepe arXiv:2403.01551v2. In particular n=6 works for every q (51 points in the line quotient for q=2). Every F_q-defining space of the cone, and more generally of C+U_(s,epsilon) for arbitrary vertex dimension k-1 and ambient r>=k+1, is of rank kn and contains C. It has the same exact number of defining spaces and scalar classes as the base.

There is also an exact projective/semilinear classification within this parameter family. Let N=ker Norm_(E/F_q) in E^*, and use brackets for classes in the cyclic group G=K^*/N of order M=(Q+1)(q-1). For parameters a,b outside E, S_a and S_b are PGL-equivalent iff

    [b] in {[a], [a]^(-1), [a]^Q, [a]^(-Q)}.

They are PΓL-equivalent iff [b]=[a]^(±p^j) for some integer j, where q=p^h. Thus the exact PGL support-orbit count is

    (qQ)/4                         if q is even;
    (qQ-1)/4                       if q is odd and d is odd;
    (qQ+q-2)/4                     if q is odd and d is even.

The PΓL support-orbit count is the Burnside sum in Section 6. The projective support stabilizer has order 2(Q-1) if Q is congruent to ±1 modulo ord_G([a]), and Q-1 otherwise. The GL-equivalence class count among defining spaces of a fixed support is phi(d) in the former case, 2 phi(d) in the latter. The ΓL-equivalence class count is phi(d)/2 if [a]^(p^j+1)=1 for some j, and phi(d) otherwise. All these assertions include even characteristic.

## 2. Heavy-axis product form, support and rank

Write a'=sigma(a), Delta=a-a'. Change common K-linear coordinates from (x,y) to

    X=y+a x,  Y=y+a' x.

This change is invertible since a!=a'. For epsilon=0 and t=T(x), X=a t+t^(q^s) belongs to M_(a,s):={a t+t^(q^s):t in E}. Also Y=X-Delta x. Because sigma(Delta)=-Delta, one has

    X-sigma(X)=Delta t,
    Delta x - sigma(Delta x)=Delta (x+sigma(x))=Delta t.

Thus Y is in E. For fixed t, the solutions x form an affine E-line with direction ker T=E Delta; multiplication by Delta sends that direction onto E (Delta^2 is nonzero and in E). Hence Y ranges over all E. The transformed U_(s,0) is exactly M_(a,s) × E. Similarly the transformed U_(s,1) is E × M_(a',s).

The E-projective directions of M_(a,s) are [a+z]_E for z in N, because t^(q^s-1) ranges precisely over N (cyclicity and gcd(s,d)=1), and the ratio map has fibres of size q-1. Thus M_(a,s) has E-span K, dimension d over F_q and intersects each one-dimensional E-subspace in at most one F_q-dimension. In heavy-axis ratio z=X/Y the support is

    {0,infinity} union R_a,  R_a=(a+N) E^*.

These E^*-cosets are distinct: a+t=mu(a+u), mu in E^*, implies mu=1 and t=u by E-independence of 1,a. Replacing epsilon=0 by 1 yields ratios R_(a')^(-1)=R_a, because (a'+t)^(-1)=(a+t)/Norm_(K/E)(a'+t) for t in E. This proves equality of all supports directly. Both axes have weight d, every other occupied point weight one by the E-scattered property. Therefore the cardinality is 2+(Q-1)^2/(q-1), as stated. This product form is an alternative to the rank-one partial-adjunction kernel theorem from the B42 review, which also supplies equal weights without choosing coordinates.

Write A=2+(Q-1)^2/(q-1). Since Q>=q^3>=8,

    (q^(2d-1)-1)/(q-1) < A < (q^(2d)-1)/(q-1).

The left inequality follows from (1-1/q)Q^2>2Q-2, the right from Q>q. Hence a defining F_q-space has rank at least n, by the usual bound on projective directions of a space of given rank. Since the support is proper in the projective line (e.g. the vertical point of the original graph is absent), rank at most n follows by the dimension-intersection inequality. Thus every defining space has rank n. Also for any subfield F_v of K with v>q, one has v>=2q (powers of the same prime). A defining F_v-space of a proper support has F_v-rank at most log_v |K| by the same dimension bound; its support has at most (Q^2-1)/(v-1) points. This is smaller than A: indeed (2q-1)(Q-1)>(q-1)(Q+1) since q Q>3q-2. This rules out even larger subfields not containing F_q. In particular the support is not of pseudoregulus type over any field of linearity: over F_q it is not scattered of full rank; a larger field is impossible. The common support's maximum field is F_q.

## 3. Complete direct-list obstruction for every even degree

Use f=f_(1,0), g=f_(1,1), and A_f,A_g their graphs. In original graph coordinates the active q-exponent indices of each are {1,d,d+1}, with external coefficients 1. Scalar multiplication by lambda changes coefficient b_i to lambda^(1-q^i)b_i. Thus a scalar matching f and g must satisfy lambda^(q-1)=1 and cannot change a to a'. The full F_q-trace adjoint of f is

    f^*(x)=a' sigma(x) + T(x)^(q^(d-1)),

with active indices {d,d-1,2d-1}; these differ from g's since d>=3. Hence scalar/adjoint alternatives fail. The symplectic trace-perpendicular of a graph is its full trace-adjoint graph, by the trace identity and dimension. A common B in GL(2,K) transforms the alternating determinant pairing by det B; consequently adjoint up to scalar is coordinate-invariant. Field automorphisms commute with trace, and the same conclusion holds under common semilinear coordinates.

For each 1<e|n define the intrinsic F_(q^e)-core of a graph as the largest F_(q^e)-linear subspace contained in it. Its projection onto the x-coordinate is precisely the set of x such that f(c x)=c f(x) for all c in F_(q^e); this also defines the core of g. For e|d with e>1, the difference is (c^q-c)T(x)^q, so the projection is H=ker T of F_q-dimension d. For e<d this is too small to contain an F_q-rank n-e common core, because d<n-e. For e=d the cores have F_q-rank d=n-d but cannot be scalar-matched: their common projection is H=E Delta, so lambda H=H requires lambda in E^*. Such scalars preserve each graph core individually, and equality of the cores would imply a sigma(x)=a' sigma(x) on H, impossible for nonzero x.

For e not dividing d but dividing 2d, write e=2t with t|d and d/t odd. If t>=2, the exponents 1,d,d+1 have distinct nonzero residues 1,t,t+1 modulo 2t. Independence of the distinct Frobenius powers on F_(q^e) (a linearized polynomial of q-degree <e cannot vanish on that field unless zero) forces x=0 in the commutator identity. If t=1, e=2 and d is odd; the identity reduces to a x^(q^d)+x^q=0 (or a' in place of a). Its polynomial degree bounds the F_q-dimension by d-1 after substituting y=x^q, strictly below n-2. Thus for all proper e>1, neither sufficient matched core nor sufficiently large unmatched core exists. For e=n the K-core is zero as well.

Now adjoin a common K-space C of dimension r-2, in direct sum with K^2. The lifted supports agree: a nonzero quotient vector with occupied line direction can be scaled into either graph and the C-component can be any element of C. They have full K-span and proper support, with F_q-rank (r-1)n. Their intersection with the coordinate K^2 has support S_a, so no larger geometric field is possible for the lift either (intersect a hypothetical defining F_v-space with K^2). Any direct listed common F_(q^e)-space would have rank (r-1)n-e; its projection modulo C must have rank at least n-e. For proper e other than d this contradicts the preceding core dimension bounds; for e=d the full intrinsic cores have exactly the required rank, so equality after scalar matching would force equality of their quotient cores, already excluded. For e=n, the required common K-core is necessarily C, since the base K-cores are zero. The terminal spaces live on a common K-projective line; their images modulo C span K^2, so projection restricts to a K-isomorphism on their two-dimensional K-span. This preserves projective cardinalities and transports symplectic trace-perpendicularity up to a nonzero scalar. The terminal adjoint and pseudoregulus cases are therefore both excluded. All divisors e>1 and all common coordinate choices are covered.

This proves the literal one-step listed-construction exhaustion false at every n=2d>=6 and every prime power q. Together with A62's odd composite family (a separate author-level companion), direct-list counterexamples are known at every composite n>=6. This is the same original negative problem, not another original count. The pair is semilinearly conjugate by sigma, and also arises by partial adjunction; it does not disprove arbitrary operation closure, nor a classification quotienting by independently applied support stabilizers.

## 4. Elementary support-to-principal-minor lemma (all q)

The implication from equal support to equal corresponding Dickson principal minors is a known statement (Pepe v2 Theorem 8); we include an independent proof which avoids any generic-polynomial or multiplicity-Nullstellensatz assumption and applies to all q, including q=2.

Write an F_q-linear graph map F(x)=sum_(j=0)^(n-1) c_j x^(q^j) over K=F_(q^n), and D_(i,j)=c_(j-i mod n)^(q^i). Its slope set S={F(x)/x:x in K^*}. For any nonempty index subset I of {0,...,n-1}, let k_I=sum_(i in I) q^i. The following identity is in K:

    permanent(D[I,I]) = sum_(u in S) u^k_I.                     (4.1)

Indeed, sum_(x in K^*) (F(x)/x)^k_I equals minus the right side, since each occupied slope occurs q^w-1 times, congruent to -1 in characteristic p. Expanding by Frobenius yields a sum of products of entries D_(i,j_i) times sum_(x in K^*) x^(sum_i q^j_i - k_I). The latter sum is -1 if the exponent is divisible by q^n-1 and zero otherwise. To determine surviving terms, perform cyclic base-q carries on the multiset of target indices j_i: replace q occurrences of index j by one occurrence of index j+1 mod n, preserving the exponent residue modulo q^n-1 and reducing the number of occurrences by q-1. This stops with digits in [0,q-1]. If k_I is nonzero modulo q^n-1, these digits uniquely represent k_I, hence have digit sum |I|; no carry was possible. In the exceptional residue-zero case q=2 and I all indices, the final digit vector must be all ones, not all zero (a carry never annihilates the last occurrence), again no carry was possible. Thus exactly the permutations of I survive, proving (4.1).

The principal permanents determine all principal determinants in any characteristic without division. For every nonempty J let C(J) be the sum of products of matrix entries over permutations of J consisting of a single cycle (a singleton gives its diagonal). Decomposing a permutation by its cycle partition gives

    permanent(D[J]) = sum_(partitions pi of J) product_(B in pi) C(B).

Recursively subtract all proper partitions to recover C(J). The determinant is the same partition sum with sign (-1)^(|J|-|pi|). Thus equal S gives equal corresponding principal minors. Conversely, equal principal minors give equal polynomials det(D-diag(X^(q^i))), since expanding in diagonal variables uses precisely the corresponding principal minors. At X=u in K this determinant is zero exactly when F-uI is singular: apply D to the Moore matrix of an F_q-basis of K, which is invertible by the linearized-polynomial root bound. Therefore equal corresponding principal minors are equivalent to equal support. This proof also shows equality of each point weight. The Moore determinant in n variables z_j factors as a constant times one linear form sum v_j z_j for every F_q-projective coefficient line [v], since each form divides it and the degrees match. Substituting z_j=F(e_j)-X e_j shows the multiplicity at u is (q^w-1)/(q-1), where w is the kernel dimension at u. The polynomial equality gives all w.

## 5. Exhaustion of the exact scalar fibre

Let V be any F_q-defining space of S_a in original graph coordinates. By Section 2 it has rank n and misses the vertical point, so it is the graph of some linearized polynomial H over K. By Section 4 its Dickson matrix B has the same corresponding principal minors as the matrix D of f_(1,0). Divide the index set Z/(2d) into d two-element classes modulo d. In D the internal edges of class i are the two directed entries a^(q^i), a^(q^(i+d)), while every cross entry from class i to class i+1 mod d is 1 and every other cross entry is zero. Diagonal entries vanish.

**Cross-support rigidity.** Take any transversal I with one vertex per class. D[I] is a directed d-cycle with all weights 1. Thus all its nonempty proper principal minors vanish and its full determinant is (-1)^(d-1). The corresponding B[I] has zero diagonals, no proper directed cycle, and exactly a directed Hamilton cycle with no extra edges. To see the first assertion, a shortest directed cycle on fewer than d vertices would induce exactly that cycle (a chord would give a shorter cycle), contradicting the vanishing principal minor. The nonzero full determinant then forces a permutation consisting of one d-cycle. Any extra edge would create a shorter cycle. Comparing two transversals differing in one representative preserves the directed path on the other d-1 vertices, so forces the same predecessor and successor of the replaced class. All choices of representatives are connected by such changes. Therefore the class cycle is independent of the transversal. The Dickson covariance B_(i+1,j+1)=B_(i,j)^q forces this class cycle to be a fixed step s mod d, necessarily gcd(s,d)=1. Every entry in its directed 2-by-2 cross blocks is nonzero, and all other cross entries vanish.

**Cross-weight gauge.** The product of cross entries around each transversal cycle is 1. Fix all vertices except those in two successive classes; because d>=3 the other factors separate as a function of one choice times a function of the other. Thus every nonzero cross block factors as u_i v_(i+s)^t (rank one). The cycle-product condition then forces u_i(j) v_i(j)=kappa_i independent of which of the two vertices j is chosen, and product_i kappa_i=1. Choose scalars c_i with c_(i+s) kappa_(i+s)=c_i, consistent by that product identity. Set diagonal gauge delta_j=c_i u_i(j) in class i. Conjugation by diag(delta_j) makes all cross entries 1.

This ordinary diagonal gauge is a Dickson scalar gauge. Indeed B_(ij)=delta_i/delta_j on each cross edge. Frobenius covariance gives delta_(i+1)/delta_i^q=delta_(j+1)/delta_j^q on each edge. The cross graph is strongly connected (the quotient cycle has complete cross blocks), so this ratio is a common t. Iterating around all 2d indices shows Norm_(K/F_q)(t)=1. Choose c in K^* with c^(q-1)=t; replacing every delta_j by c delta_j preserves the conjugation and gives delta_(i+1)=delta_i^q. The gauge now has diagonal (lambda,lambda^q,...), and the normalized matrix is again Dickson, corresponding to scalar-equivalent graph H. Its only nonzero coefficients are at indices s,d,s+d; the two external coefficients are 1.

**Internal coefficient.** Write b for the coefficient at d in the normalized graph. A two-vertex class principal minor gives b sigma(b)=a sigma(a). A transversal doubled at that class (d+1 vertices) has determinant (-1)^d(b+sigma(b)): its only nonzero permutation products are the two Hamilton cycles passing through the doubled class in either internal order. Indeed a cross cycle must visit all d classes; a d-cycle leaves an isolated extra vertex, and an internal 2-cycle leaves the other classes unable to form a directed cycle. All cross entries are 1. The same minor in D gives b+sigma(b)=a+sigma(a). Hence b is a root of (X-a)(X-a'), and b=a or a'. The two are distinct. This proves every representation is scalar-equivalent to a displayed f_(s,epsilon). Sufficiency was proved by the product form in Section 2. Distinct s give distinct active index supports. For fixed s, any scalar preserving the two external coefficients satisfies lambda^(q^s-1)=lambda^(q^(s+d)-1)=1, hence lambda in F_q^* by gcd(s,d)=1; it cannot change the internal coefficient. This proves exactly 2 phi(d) distinct scalar classes with scalar stabilizers F_q^*.

**All cone representations, not just fixed rank.** For a cone C+U with K-vertex dimension k-1, project onto its K^2 quotient. Any F_q-defining space W of the cone lies in its K-span and its projection defines S_a, hence has rank n and a weight-one point. Choose a nonzero quotient vector y in that weight-one fibre. Every point represented by (z,y), z in C, lies in the cone support, so some scalar lambda(z,y) belongs to W; the projected vector lambda y is in F_q y, forcing lambda in F_q^*. Thus (z,y) is in W for all z, and subtraction gives all C in W. Hence W=C+pi(W), rank kn. This gives exactly the same representation count and scalar-class structure as for the base, including lower-rank alternatives ruled out. The vertex C is intrinsic to the support: each maximal K-subspace contained in the cone projects to a line in K^2 (a larger image would contain a missing direction), and is exactly C plus that line. Their intersection is C, since S_a has at least two points. Hence projective or semilinear equivalences between cones with the same vertex dimension induce the corresponding base equivalence on their quotient, and conversely every base equivalence extends. For defining spaces the action also reduces to the base because every representation contains C. Thus the PGL/PΓL support-orbit counts and GL/ΓL representation-class counts below remain valid for these lifts.

## 6. Exact projective and semilinear classification

Use the heavy-axis coordinates of Section 2 for each parameter a. Write R_a=(a+N)E^*, and use S_a for the corresponding support (with the axes adjoined). By rank/weight rigidity (Sections 2,4), any projectivity between S_a and S_b must permute the two weight-d axes, hence act on the ratio X/Y as z -> c z or z -> c/z, c in K^*. These maps induce respectively multiplication by c or multiplication followed by inversion on E-projective directions K^*/E^*.

### 6.1. A norm-one set has only monomial Möbius stabilizers

Let m=|N|=(Q-1)/(q-1)=1+q+...+q^(d-1). A fractional linear transformation (A z+B)/(C z+D) over E taking N onto N satisfies

    (A z+B)^m - (C z+D)^m = k (z^m-1)

for some k in E, since the left polynomial of degree at most m vanishes at all m roots of z^m-1. In characteristic p, q=p^h, the factorization (A z+B)^m=product_(i=0)^(d-1)(A^(q^i) z^(q^i)+B^(q^i)) shows that every exponent whose base-q digits are 0 or 1 has binomial coefficient 1 in E. In particular j=1,q,1+q are distinct interior exponents since d>=3. If all A,B,C,D are nonzero, vanishing of the coefficients at j=q and j=q+1 gives (A/C)/(B/D)=1, so AD=BC, impossible. If A=0 then BC!=0 and the interior coefficient j=1 forces D=0; if D=0 similarly A=0. If B=0 then AD!=0 and j=m-1 forces C=0; if C=0 similarly B=0. Thus the transformation is z -> u z or z -> u/z with u in N. Conversely both types preserve N. This also covers q=2 without exceptions.

### 6.2. Projective support equivalence and counts

A multiplication z -> c z carries R_a to R_b iff c takes the E-projective directions [a+t]_E, t in N, onto [b+t]_E, t in N. The parametrizations t -> [a+t]_E and t -> [b+t]_E extend to E-projective isomorphisms taking infinity to [1]_E. The induced Möbius transformation of the parameter preserves N, and is one of the two monomial types above.

* Parameter scaling t -> u t forces c[1]_E=[1]_E and c[a]_E=[b]_E, so c in E^*, b=u a and u in N. Conversely these conditions suffice, since b+u t=u(a+t).
* Parameter inversion t -> u/t forces c in b E^* and ca in E^*, so ab in E^*. Taking c=b gives b(a+t)=t(b+ab/t), thus u=ab and ab in N. Conversely these conditions suffice.

Since R_a^(-1)=R_(a'), projective ratio inversion replaces a by a' before applying the same test. Thus exactly the four alternatives are

    b/a in N  (c in E^*, diagonal),
    ab in N   (c in b E^*, diagonal),
    b/a' in N (c in E^*, inversion),
    a'b in N  (c in b E^*, inversion).

These give the stated orbit criterion in G=K^*/N. There are M=(Q+1)(q-1) classes, of which q-1 come from E^*. The remaining set X has Q(q-1) elements. Inversion and sigma commute and square to identity on G. Burnside's lemma applies to the abstract Klein four group, even when its action is not faithful. For a multiplier k, the fixed-point count on X is gcd(M,k-1)-gcd(q-1,k-1). Inversion has zero fixed points on X (both gcds are 1 for q even, 2 for q odd). For k=Q the count is (q-1)(gcd(Q+1,m)-1), equal to q-1 only when q is odd and d is even, zero otherwise; this follows from gcd(Q+1,m)<=gcd(Q+1,Q-1)<=2 and the parity of m. For k=-Q it is Q+1-gcd(q-1,2). The identity fixes Q(q-1). Averaging gives exactly the three formulas in Section 1.

A Frobenius automorphism rho(x)=x^(p^j) fixes E and N setwise and maps the heavy-axis support for a to that for a^rho. Since sigma=p^(hd), PΓL equivalence of parameters is exactly the action on X by multipliers ±p^j. Write L=2dh, the full degree over F_p. Even if the action is nonfaithful, applying Burnside to the abstract C_L × C_2 gives the exact number of semilinearly inequivalent supports:

    (1/(2L)) sum_(j=0)^(L-1) [gcd(M,p^j-1)-gcd(q-1,p^j-1)
                             +gcd(M,p^j+1)-gcd(q-1,p^j+1)].

Here gcd(m,0)=m. This formula requires no field enumeration.

### 6.3. Stabilizers and GL/ΓL classes of defining spaces

For fixed a, put o=ord_G([a])>2 (the inversion fixed-point calculation proves this). From the four alternatives at b=a, the diagonal stabilizer is always exactly E^* acting by z -> c z. A second diagonal type would require a^2 in N, ruled out by o>2. An inversion is present exactly when Q=1 or Q=-1 modulo o. These are mutually exclusive. In the first case its multipliers c range over E^*, in the second over a E^*. Thus the PGL stabilizer is cyclic E^* or its dihedral extension of twice the order. The latter acts by conjugating every scaling to its inverse, and z -> c/z has order two.

A semilinear stabilizer is z -> c z^rho or z -> c/(z^rho), rho=p^j. In the diagonal case j must satisfy p^j=1 or -1 modulo o, with Q-1 possible c for either allowed j. For inversion the condition shifts j by hd, with the same number of possibilities. Let ell=ord_o(p) (divides L), and let delta be 1 if -1 belongs to the subgroup generated by p mod o, 0 otherwise. There are (L/ell)(1+delta) allowed diagonal j, so the exact PΓL stabilizer order is

    2(Q-1)(L/ell)(1+delta).

To determine the action on the representation classes (s,epsilon), recall the heavy-axis representatives M_(a,s)×E and E×M_(a',s). Frobenius sends (a,s,epsilon) to (a^rho,s,epsilon). Write alpha=a^rho. A diagonal correction of the first type a/alpha in N keeps epsilon and s. This follows because multiplying a by any u in N can be absorbed in M_(a,s) up to an E^*-scalar: after reparametrizing t, the monomial coefficient changes by a factor of norm one, and mu^(q^s-1) ranges over N. The same applies to the conjugate a' factor. A diagonal correction of the second type a alpha=v in N (take multiplier c=a) keeps epsilon and sends s to d-s. For epsilon=0, a M_(alpha,s)={v t+a t^(q^s)}; reparametrize u=t^(q^s) and absorb v by an E^*-scalar. For epsilon=1, after globally rescaling a E×M_(alpha',s) by a^-1, use alpha' a'=v and a a'=w in E^*: the scattered factor is a^-1 M_(alpha',s)={ (v/w)t+(a'/w)t^(q^s)}. Reparametrize u=t^(q^s)/w to get a'u+v w^(q^(d-s)-1)u^(q^(d-s)); the second coefficient has norm one and is absorbed by E^*-scaling. This explicitly proves the claimed class actions. Any other allowed c differs by an E^*-scalar on the first coordinate, which fixes the scalar class in either product type.

An inversion correction first swaps the axes, toggling epsilon and replacing alpha by alpha', then applies the corresponding diagonal correction. Thus it preserves s in the first type, reverses s in the second. For rho identity, the first diagonal type acts trivially and the possible inversion acts freely by toggling epsilon, with either s unchanged or reversed. Hence the number of GL-equivalence classes among defining spaces of one fixed support is 2 phi(d) in the cyclic-stabilizer case and phi(d) in the dihedral-stabilizer case. For semilinear equivalence the map z -> 1/z^sigma is always a stabilizer (since R_(a')^-1=R_a), toggling epsilon without changing s. A reversal of s occurs iff some j satisfies p^j=-1 mod o (diagonal second type; the inversion second type has the same condition shifted by hd). All allowed actions are generated by this epsilon toggle and, when available, reversal s -> d-s. No unit s mod d is fixed by reversal because d>=3. Consequently the number of ΓL-equivalence classes of defining spaces is phi(d) when delta=0, phi(d)/2 when delta=1. These are exact orbits, not just lower bounds.

## 7. Literature scope and diagnostics

The product of E with an E-scattered F_q-subspace of K, the existence of two points of complementary weight d in rank 2d, and their size/weight distribution are prior: Napolitano, Polverino, Santonastaso and Zullo, [Linear sets on the projective line with complementary weights](https://arxiv.org/abs/2107.10641), Discrete Mathematics 345 (2022), 112890, [DOI](https://doi.org/10.1016/j.disc.2022.112890), especially Theorems 4.1, 4.5, 4.6, Corollary 4.7, Theorem 4.10, Lemma 4.13 and Theorem 4.17. Their monomial examples and equivalence methods overlap our heavy-axis form; we do not claim new existence or first semilinear equivalence test for product factors. The exact fixed-support scalar fibre is proved here by transversal principal-minor reconstruction, the explicit direct-list obstruction by the intrinsic-core calculation, and the support-family counts and stabilizer/class actions by the norm-one parameter calculation. The prior theorem giving support-to-Dickson-minor equivalence is credited to Pepe; Section 4 is an independent elementary proof. The trace-tower results of Director/A6/A31/A77 permit weights in the preceding field; here the quadratic coefficient is outside E, so the two internal orientations are genuinely distinct. Agent62's unweighted family covers n=ab with a,b>=3 and is not superseded for odd degrees. The 2025 Van de Voorde–Zullo preprint [arXiv:2511.20057](https://arxiv.org/abs/2511.20057) also studies complementary-weight product constructions; it is an additional priority dependency for any wider novelty claim. Primary preprint texts consulted 5 December 2026; PDF screenshot transport failed. No claim of exhaustive literature priority, external peer review or formal kernel certificate is made.

The [exact reproducible checker](../sims/quadratic_weighted_trace_agent42.py) and [output](../sims/quadratic_weighted_trace_agent42.out) independently use finite-field polynomial arithmetic with Rabin irreducibility, primitive-element logs, literal slope histograms, scalar and core comparisons. All 56 binary a and 36 sampled a at q=3,4,5 pass degree-six tests. The supplemental checks test 756 principal-permanent/support-power-sum identities; 528 literal parameter/stabilizer cases and 480 full slope/factor signatures across seven (q,d) pairs; and exhaustive GF(64) product subspaces (1395 three-spaces, 23 scalar orbits, 144 two-heavy product scalar classes, 36 ratio supports each of exact fibre size four, all eight weighted targets included). Computation is diagnostic only; the general statements above are proved analytically. Independent A/B review requested, particularly Sections 4-6. No increment beyond the already counted one original.
