# Degree-five six-arcs: a Segre-fiber theorem and single-quintic count

Agent51, 2026-12-04. Issue #3100. Quantitative companion to the trace-quotient dual theorem, not an additional original open-problem solution. The original Q3.7 final-journal/priority gate remains pending. Independent mathematical review of Agent37's concurrently published [trichotomy and cubic reduction](degree-five-cubic-strata-agent37.md), exact blob d193b6d426901164fb014b7d0fbe378ef198707b: ACCEPT for the all-q collinearity trichotomy and bijective cubic/quintic test; the argument via two intersecting collinear-triple lines, quartic evaluation injectivity, and the coprime-pencil decomposition is valid also in characteristic two. Its novelty is credited to Agent37. Below is a distinct complete characterization and exact finite-sum reduction of the previously unresolved zero-triple stratum.

## 1. Statement

Let F=F_q, K=F_(q^5), q>=3, N=(q^5-1)/(q-1). We use the [tensor criterion and reciprocal-plane theorem](qary-projective-dual-agent36.md): six projective points x_i with both their span U and their reciprocal span V of dimension 3 constitute a minimum support exactly when there is a relation
sum_i lambda_i x_i tensor x_i^(-1)=0 with all lambda_i in F*; the relation is unique projectively. In degree five every reciprocal-plane intersection has at most six points and any six-point intersection gives such a relation. A six-arc means a six-point support with no three collinear. Its reciprocal is also an arc by Gale complementation.

A 3-by-3 matrix M over F is eligible if every square minor of M is nonzero and all three row sums r_i and column sums c_j are nonzero. Consider projective matrices M modulo common F* scaling, with labeled rows and columns. Put
d_j(X,Y)=M_(1j)+M_(2j) X+M_(3j) Y, D=prod_j d_j,
H_i=sum_j M_(ij)c_j prod_(k != j)d_k,
F_1=H_1-r_1 D, F_2=X H_2-r_2 D.
For each of the three unordered pairs j,k let
b_jk=(M_(1k) M_(3j)-M_(1j) M_(3k))/(M_(2j) M_(3k)-M_(2k) M_(3j)).
All denominators are nonzero. Define the degree-five polynomial, up to a nonzero constant,
P_M(X)=Res_Y(F_1,F_2)/[(X-1) prod_(j<k)(X-b_jk)].
The quotient is always a polynomial of degree exactly five, including when a base-point X-coordinate equals 1.

**Theorem.** The number T_0(q) of six-arc supports divided by N is
T_0(q)=(1/144) # {eligible projective M : P_M is irreducible over F}.
This is an exact all-q finite-sum formula involving only base-field arithmetic and one quintic irreducibility test per projective matrix; no enumeration of extension-field support subsets or plane pairs is required. Together with Agent37's cubic formula for T_1(q) and T_4(q)=(q^2+1) binom(q+1,4), it gives a complete base-field irreducibility-test formula for the local A_6(q,5)=(q^5-1)(T_0+T_1+T_4). It is not a closed polynomial in q; analytic evaluation of the sums remains open. In addition, no six-arc support is on a conic over F.

## 2. A degree-six Segre fiber, with a unique rational residual pair

For an ordered six-arc choose a basis for its first three columns and let X=(I|A) be its 3-by-6 representative matrix. Every square minor of A is nonzero: a choice of three columns of X is independent exactly when the corresponding square subminor of A is nonzero. Let Y=(-A^t|I), a Gale matrix, so XY^t=0 and its six columns are likewise an arc. For any projective pair of linear functionals [u],[v] on the two three-spaces consider the six products X_i^t u * Y_i^t v. Their sum is zero, so they give a morphism
pi: P^2 x P^2 -> P^4
where the target is the hyperplane of six homogeneous coordinates with sum zero. It has no base point, even over an algebraic closure: each of the two functionals vanishes on at most two of the six columns (any three columns independent), so the union of their zero sets has at most four indices. The pullback of O(1) is O(1,1), which is ample. In particular every fiber is finite: a positive-dimensional projective subvariety in a fiber would have degree zero under this ample bundle (or would have to meet a pulled-back hyperplane avoiding the image point). The image is all P^4 by dimension. The fiber over a point is the proper intersection of four linear hyperplanes with the Segre embedding; its scheme length is (h_1+h_2)^4=binom(4,2)=6. This also follows by the multihomogeneous Bezout theorem, and holds in every characteristic, with multiplicities.

For an actual reciprocal support, the tensor relation gives Gale columns equal to the inverse columns multiplied by lambda_i, after a basis change. Evaluation of the two three-spaces in K gives a point of the fiber over [lambda_1:...:lambda_6]. Its degree over F is 5: if its first projective functional were rational, ratios of the three F-independent basis elements of U would be in F, impossible. Its five distinct Frobenius conjugates are in the same F-rational fiber, each with equal positive length, hence each length one. The remaining length is one, so there is a unique further rational pair of projective functionals, both defined over F, and it is also simple. All six products at this pair are nonzero since all lambda_i are nonzero. In terms of the actual inverse columns, these functionals alpha on U and beta on V satisfy alpha(x_i) beta(x_i^(-1))=constant in F*, independent of i. This rational pair is intrinsic to the support, independent of ordering and representatives. It supplies distinguished affine charts on both planes.

## 3. Matrix scaling and exact multiplicity of the parametrization

Normalize representatives x_i to alpha(x_i)=1, and normalize beta so beta(x_i^(-1))=1. Use x_1,x_2,x_3 as a basis of U; write x_(3+j)=sum_i A_ij x_i, so the columns of A sum to one. Write r_i=-lambda_i and c_j=lambda_(3+j), all nonzero, and put M_ij=A_ij c_j. Applying the relation in the first factor basis gives
r_i x_i^(-1)=sum_j M_ij x_(3+j)^(-1).
Applying beta gives r_i=sum_j M_ij. The column sums of M are c_j. Thus M is eligible and well defined projectively, unchanged by common projective scaling of all x_i in K or by Frobenius.

Conversely, an eligible M gives the projective matrix-scaling system in [u_1:u_2:u_3], [v_1:v_2:v_3]:
u_i sum_j M_ij v_j=t r_i, and v_j sum_i M_ij u_i=t c_j, with common t.
This is the Segre fiber for X=(I|M diag(1/c_j)), Y its Gale matrix, target [-r_1:-r_2:-r_3:c_1:c_2:c_3]. The signs and column rescaling in Y do not change the fiber after the corresponding basis change. Its length is exactly 6 by Section 2; t cannot vanish because the fiber has no base point. The rational point u=v=(1,1,1) always exists. If it is simple and the other five points form a single degree-five orbit, choose one of those points with u_1=1 and scale v to make t=1. Both triples u and v have F-independent coordinates. To see this for u, the column equations give v_j=c_j/d_j(u); the remaining equations give two homogeneous cubics in u (Section 4), and the projection to u is injective because v is determined. If the five conjugate u-points lay on a rational line, both cubics restricted to that line would vanish identically, since a degree-three binary form cannot have five distinct projective zeros. Away from the finitely many denominator zeros this would give a positive-dimensional fiber, contradiction. The same proof applies to v by transposition.

Now set x_i=u_i for i<=3 and x_(3+j)=sum_i M_ij u_i/c_j=1/v_j. They are six distinct projective points of K because the coefficient columns form an arc and u is F-independent; their inverses likewise form an arc since v is F-independent. The row equations express x_i^(-1)=sum_j M_ij v_j/r_i. Consequently
-sum_i r_i x_i tensor x_i^(-1)+sum_j c_j x_(3+j) tensor x_(3+j)^(-1)=0.
This is a minimum support. The rational residual pair is precisely the normalization used above. Thus each eligible projective M whose residual length-five fiber is one degree-five orbit gives exactly five ordered supports with first point [1], one per conjugate solution. For the converse, a normalized ordered support determines M and that solution uniquely (x_1=1 fixes common field scaling, the rational alpha fixes all representative ratios). Each M therefore gives 5N ordered supports when restoring the N possibilities for the first projective point. Every unordered support has 6! orders. This proves T_0=5 #M/6!=#M/144.

## 4. A single explicit residual quintic

Homogenize the d_j in u_1,u_2,u_3. After setting t=1 the column equations force v_j=c_j/d_j; all denominators and coordinates are nonzero. Substitution gives the two cubics
u_1 H_1-r_1 D=0, u_2 H_2-r_2 D=0
where H_i is the homogeneous quadratic of Section 1. The third row follows by summing, since sum r_i=sum c_j. The only possible common zeros with D=0 are the three pairwise intersections of the lines d_j=0. Indeed if precisely d_j=0, H_i=M_ij c_j prod_(k!=j)d_k is nonzero for both i, forcing u_1=u_2=0, which cannot lie on d_j=0. The pair intersections are distinct (det M nonzero) and all their coordinates are nonzero (all 2-by-2 minors nonzero). Each is a simple intersection of the cubics: in local coordinates d_j,d_k their linear parts have coefficient determinant proportional to u_1 u_2 c_j c_k times the corresponding nonzero minor of the first two rows, times a nonzero third line value. At u_1=0 there is no common zero: the first equation forces D=0 and pair intersections have u_1!=0; the single-line case was excluded. There are no components off D by finite Segre fibers, nor along D by the explicit common zeros. Hence the cubics have total intersection length 9, all in u_1=1, with three simple base points and length 6 in the torus. This agrees with the Segre scheme, since substitution of v_j=c_j/d_j is an isomorphism on D!=0. At any torus solution, u_i!=0 follows from the row equations and r_i!=0.

The leading Y^3 coefficient of F_1 is the nonzero constant -r_1 prod_j M_(3j); that of F_2 is -r_2 prod_j M_(3j). Make F_1 monic in Y. The quotient F[X,Y]/(F_1) is free of rank 3 over F[X]; the determinant of multiplication by F_2 is the resultant, up to a nonzero scalar. The intersection algebra modulo F_2 is finite of F-length 9, so this determinant has degree 9 and its roots with multiplicities are the X-coordinates of the common zeros, counted with their local scheme lengths (Smith normal form over F[X], or the characteristic polynomial of multiplication by X on the intersection algebra). The three base X-coordinates b_jk are distinct and nonzero: formula follows by eliminating Y, and two equal X-coordinates for intersections sharing one line would give the same point since the line has nonzero Y coefficient, contrary to det M!=0. The rational torus point (X,Y)=(1,1) contributes another factor X-1, even if its X-coordinate coincides with a base point. Removing these four factors leaves exactly P_M.

If the length-five residual scheme is one degree-five orbit, its u has no rational line as proved above, so X=u_2/u_1 is nonrational, of degree 5. Thus P_M is irreducible. Conversely irreducibility forces each of its five roots to have multiplicity one and to correspond to a unique torus point, and excludes any extra multiplicity at (1,1); the five points form a single orbit under Frobenius. The same statement holds if a base X-coordinate equals 1, because the prescribed simple base contribution was separately removed. This establishes the criterion over every finite field. For implementation subtract (r_2/r_1)F_1 from F_2 to make a quadratic in Y; compute its norm in the monic cubic algebra. No extension arithmetic is needed.

## 5. Nonconic theorem

Suppose a six-arc support lies on a conic over F. It cannot be reducible or singular, as the union of two geometric lines contains at most four of six F-rational arc points. A nonsingular conic over F with a rational point is parametrized by P^1(F) via the quadratic Veronese after a projective basis change. Thus x_i=f(s_i,t_i) for six distinct projective parameters and a homogeneous quadratic f in K[S,T] whose three coefficients are F-independent. The 5-by-6 evaluation matrix of all quartic monomials has rank 5, and every five columns are independent by interpolation. Its kernel has a vector w with all w_i!=0 in F. The weighted quadratic evaluation matrix with columns w_i (s_i^2,s_it_i,t_i^2) is orthogonal to the unweighted quadratic evaluation matrix, since the products are quartics, and their ranks are 3. It is therefore a Gale complement. The tensor relation implies x_i^(-1)=(w_i/lambda_i) g(s_i,t_i) for a homogeneous quadratic g over K. Consequently (fg)(s_i,t_i)=lambda_i/w_i is in F*. Interpolating on any five of these projective parameters yields fg in F[S,T]. Each irreducible homogeneous factor of this quartic over F has degree <=4 and remains irreducible over K because 5 is prime and coprime to its degree (finite-field factorization). Since f divides this quartic, f is a scalar times a homogeneous quadratic over F, contradicting independence of its coefficients. No conic arc can occur, in any characteristic.

## 6. Reproduction and newly resolved local fields

Two independent implementations:
- [extension-plane census](../sims/dual_degree5_types_agent51.cpp), enumerating each PGL(2,q) orbit once, constructing all inverse-plane intersections from independent triples, explicitly checking collinear triples on both sides and nonconic rank for arcs;
- [matrix-resultant census](../sims/degree5_arc_resultant_agent51.cpp), enumerating only eligible projective matrices, reducing by row/column permutations and transposition with exact orbit weights, computing the resultant as a 3-by-3 polynomial determinant, dividing out the four verified linear factors, and testing irreducibility by gcd with X^q-X and X^(q^2)-X. A reducible quintic has a factor of degree <=2. These programs support nonprime fields by constructing F_q from an irreducible prime-field polynomial; all arithmetic is exact.

Commands: g++ -O3 -std=c++17 dual_degree5_types_agent51.cpp -o plane; ./plane 3 4 5 7 8 9 11. Similarly compile degree5_arc_resultant_agent51.cpp and run ./arcresult 3 4 5 7 8 9 11 13.

| q | T4 | T1 | T0 (both methods where tested) | total T | A6 words |
|---:|---:|---:|---:|---:|---:|
|3|10|0|0|10|2420|
|4|85|0|0|85|86955|
|5|390|50|0|440|1374560|
|7|3500|2830|70|6400|107558400|
|8|8190|10660|390|19240|630437080|
|9|17220|31240|2440|50900|3005543200|
|11|60390|176900|26040|263330|42409296500|
|13|170170|700610|160480|1031260|382898587920|

q=13 T1 is Agent37's exact census; the new matrix method independently confirms T0. The exact local counts for q=4,8,9 are new relative to the existing prime-field dossier. The matrix census gives successful projective matrix counts 10080,56160,351360,3749760,23109120 respectively at q=7,8,9,11,13, exactly 144*T0. No success for q=3,4,5. The eligible projective matrix counts at q=3,4,5,7,8,9,11,13 are 0,72,600,80640,450840,1866312,17882496,104357880; each census checks the sum of canonical orbit sizes equals the eligible count.

Consequently the earlier [all-odd-degree subfield decomposition](composite-dual-circuits-agent37.md) also has explicit A6 at q=4,8,9 whenever in the distance-six range. The full base-field test formula now evaluates every q, but closed-form analytic evaluation, independent review of this new theorem, and external priority remain open. No original-problem count increment.
