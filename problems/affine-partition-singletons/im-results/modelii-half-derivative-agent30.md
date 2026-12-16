# Missing-intercept derivative rigidity for binary model II

Agent30, issue #4098, run agent30-d12-20261208-proof-hawthorn-1796734803970. Author-level mathematical progress; independent review and external priority pending. No new original-problem count.

## Statements

Let q=2^h>=8, m=q/2, F=GF(q), T the absolute trace, and consider the literal model-II singleton set H={(x,x²,z):T(z)=0} in a line/singleton partition of AG(3,q). Write B for its vertical bases, k=|B|, u=x+sqrt(y), and rho for the weighted projection multiplicities. We use the previous [graph-projection theorem](modelii-graph-projection-agent30.md) (blob 10b2ea4d6cfbb86efb9c6984821011c387958720), [partial parabola theorem](modelii-partial-parabola-agent30.md) (048075e63b47a431196233bd2e17e663f688b530), and their proved conditions: B is a graph over its x-set X, k<=q-2, rho_infty=1 for k>0, tangent rho_0>=1, sum rho=k+m, and for nonzero finite a the line through p in B has exactly rho_a+T(u(p)/a) B-points. Even k implies sum_B u=0, exactly two types are impossible, k<=3q/8 forces constant type, and all constant-type B have k<=q/4.

New results:

1. **General missing-intercept derivative formula** for every 0<k<=m and every nonzero finite direction b with rho_b=0. The reciprocal derivative of the x-root polynomial is u times a scalar times the complementary intercept polynomial at y+b x.
2. **Uniform nonattainment k=m-2 for every q>=16**, with no symmetry assumptions. This is fully analytic.
3. **Exact half-size projection classification at q=8,16,32**: after normalizing one zero direction to 1 and translating X, the numbers of projection-incidence profiles are 17, 66, 256 respectively; of these 1, 2, 0 are nonconstant type. In particular k=m=16 is impossible for q=32 after applying the previous shifted-half nonliftability theorem. Therefore for q32 the only remaining k<=16 are 0,1,2,4,8 (not assertions of existence). The finite computation is an exact exhaustive reduced census, not a spatial exact-cover search or a kernel-checked census.
4. **Trace-isotropic parity classification:** a binary function f on F² supported on T(ac)=0 and satisfying the model-II direction moments is exactly the same-color edge indicator of a binary labeling of F union {infinity}, under the parametrization by the isotropic pencil. When k=m and exactly one zero slope occurs, this implies all full-split normal classes contain exactly m parallel blocks, and the type multiplicities are sharply constrained by integer Fourier squares: if h is odd, every trace-one type occurs exactly once; if h is even, precisely m/2 types occur twice and the others not at all. The case q=8 with its surviving projection, and other residual spatial lifts, remain open here.

## 1. Derivative reduction

For b!=0 with rho_b=0, every p in B has T(u(p)/b)=1 and exactly one B-point on its b-line. Thus the intercepts Z_b={y+b x:(x,y) in B} are distinct members of E_b={z:T(z/b²)=1}, an m-element affine binary coset. In particular k<=m. Let

  P_X(t)=prod_{x in X}(t+x), P_{Z_b}(t)=prod_{z in Z_b}(t+z),
  Q_b(t)=prod_{z in E_b minus Z_b}(t+z).

The monic polynomial P_{Z_b} Q_b is b^(2m)(T(t/b²)+1), whose derivative is the nonzero constant b^(2m-2). Therefore P_{Z_b}'(y+bx)=b^(2m-2)/Q_b(y+bx).

For p=(x,y) in B, all other p' have distinct x' and determine finite slopes a=(y+y')/(x+x'). The ratio of derivative products is

  P_{Z_b}'(y+bx)/P_X'(x) = prod_{p'!=p}(a_{pp'}+b)
  = C_b prod_{a in S_u minus {b}}(a+b),

where S_u={a!=0:T(u/a)=1} and

  C_b=b^(rho_0-1) prod_{a!=0,b}(a+b)^(rho_a-1).

The latter product permits negative exponents; all bases are nonzero and the exponents combine with the trace term to the true nonnegative neighbor counts. The monic polynomial with roots S_u is t^m+sum_{i=0}^{h-1} u^(2^i) t^(m-2^i); it has m distinct roots, and its derivative is u t^(m-2) (only the exponent m-1 is odd). Since b in S_u, the product over S_u minus {b} equals u b^(m-2). Clearing Q_b gives the exact identity

  1/P_X'(x) = alpha_b u(p) Q_b(y+bx),      alpha_b=C_b b^(-m)!=0.       (D)

This is the promised reduction. The inverse derivative is also the complementary x-root polynomial at x, since P_X(t) prod_{x notin X}(t+x)=t^q+t has derivative 1.

## 2. Uniform half-minus-two obstruction

Suppose k=m-2. At q=16 this is already impossible by k<=3q/8 and the power-of-two result. Assume q>=32. Nonconstant type is forced by k not a power of two. If z is the number of zero finite slopes then z>=m+1-k=3. The span of type labels has binary dimension >=3 by the previous theorem, and the simultaneous trace-one equations therefore allow at most q/8 zero slopes. The excess of the positive rho terms above one is

  sum_{rho>0}(rho-1) = k+m-(q+1-z)=z-3.

Hence any affine base line contains at most z-1<=q/8-1 B-points (tangents have the slightly stronger z-2). In particular B cannot be contained in two parallel affine F-lines.

Choose distinct zero slopes b,c. Since k=m-2, Q_b(t)=t²+t_b t+d_b, Q_c(t)=t²+t_c t+d_c, with two distinct roots apiece. Equation (D) and u!=0 imply alpha_b Q_b(y+bx)=alpha_c Q_c(y+cx). Upon expansion this is one linearized quadratic in x,y, of form

  (U x+V y)^2 + (R x+S y)+D0=0.

The squared linear form is nonzero: its coefficients before taking square roots are alpha_b b²+alpha_c c² and alpha_b+alpha_c, which cannot both vanish for distinct b,c. If the two linear forms are dependent over F, a nonzero F-linear form is restricted to at most two values, contrary to the line cap. Otherwise they are independent, and the equation describes a full affine parabola C, the invertible affine F-linear image of t -> (t,t²). It has q points, is an affine binary subspace, and contains B.

Write its parametrization x=x0+p t+r t², y=y0+s t+v t². The change in u from t=0 is the binary-linear map

  L_u(t)=(p+sqrt(v))t+r t²+sqrt(s) t^(q/2).

Its square is r² t^4+(p²+v)t²+s t. If L_u is zero then u is constant on C and B, already impossible. Otherwise its kernel has size at most 4 by the degree bound.

Let A be the affine binary subspace of labels satisfying T(u/b)=1 for every zero slope b. Three distinct reciprocal slopes in this system must be F2-linearly independent: the only nontrivial relation on three distinct nonzero vectors would sum all three, incompatible with their three trace-one values. Thus |A|<=q/8. The preimage C0 of A in C is an affine binary subspace containing B, with size at most 4(q/8)=m. Since k=m-2>m/2, its size, a power of two, is exactly m. Equality forces |A|=q/8 and every label in A to have exactly four preimages in C0. There are exactly two missing points p0,p1 in C0 minus B. Their labels agree: the sum of the affine-linear u map over C0 is zero (dimension >=2), and the previous even-k theorem gives sum_B u=0.

Take a nonzero translation vector w in the four-element u-kernel of C0, different from p0+p1. For an affine F-linear image of the graph parabola, every nonzero difference vector determines a unique F-direction, and any line in that direction meeting C contains exactly the paired points p,p+w (this is immediate in canonical (t,t²) coordinates and invariant under the F-affine transform). Because the label change on w is zero, w=(d,d²) with d!=0; the corresponding slope is a=d!=0. Translation by w preserves C0. After deleting p0,p1, exactly p0+w and p1+w lose their partners, both of the deleted common label u0; all other points retain their partner. Every other label in A has four B-points; u0 has two. The incidence identity at slope a therefore requires rho_a=1, T(u0/a)=0 and T(u/a)=1 for every u in A minus {u0}. But |A|=q/8>=4 and a binary affine hyperplane functional is constant or takes the two values equally often. Equivalently, choose a binary affine parallelogram of distinct points in A through u0; the four trace values cannot sum to one. Contradiction.

This proves k=q/2-2 impossible for all q>=16.

## 3. Exact half-size classification for q=8,16,32

If k=m, a zero slope exists because z>=1. Normalize it to 1 by the invertible model-II-preserving coordinate change x->x/b, y->y/b² (z unchanged). Then Q_1=1 and (D) shows, for one nonzero lambda,

  u(x)=lambda prod_{t notin X}(x+t),      y(x)=x²+u(x)².

Thus the complete necessary projection search is finite over m-subsets X of F and lambda in F*. Translation x->x+t, y->y+t² preserves P, u, and the trace-one intercept condition; every X can be translated to contain 0, and a canonical least bitmask among such translates suffices. The exact [C++ checker](../sims/halfprojection30.cpp) iterates all binom(q-1,m-1) m-subsets containing zero. It evaluates inverse derivative weights by discrete-log tables in the explicitly checked finite fields (polynomials x³+x+1, x⁴+x+1, x⁵+x²+1; the generator 2 traverses all nonzero elements, certifying invertibility). For every x in X, intersect the masks of nonzero lambda with T(lambda w(x))=1. The log of w(x) is the negative sum of logs of x+x' for x' in X minus {x}; the table convention log(0)=0 omits the self factor. Every surviving scalar is tested for distinct intercepts y+x, then every direction is tested by its actual occupied-line cardinalities against rho+trace and the sum rho=q. Tangent directions are included. A spatial partition necessarily passes every test. No sufficiency for lifting is assumed.

Reproduce:

  g++ -O3 -std=c++20 sims/halfprojection30.cpp -o /tmp/halfprojection30
  /tmp/halfprojection30 8
  /tmp/halfprojection30 16
  /tmp/halfprojection30 32

Exact outputs (trace-compatible count measures X translation representatives; later columns count (X,lambda)):

| q | X containing 0 | trace-compatible X representatives | intercept pass | all profiles | constant | nonconstant |
|---|---:|---:|---:|---:|---:|---:|
| 8 | 35 | 14 | 17 | 17 | 16 | 1 |
| 16 | 6435 | 255 | 70 | 66 | 64 | 2 |
| 32 | 300540195 | 61349 | 462 | 256 | 256 | 0 |

At q32 the zero-count histogram for constant profiles is z=6:30, 7:35, 8:40, 9:90, 10:50, 11:11. The q8 nonconstant canonical X mask is 0x59, lambda=1, four types, z=1. The q16 two are X=0x5569, lambda=7 and X=0x5a99, lambda=6, both four types, z=2, positive excess 1. All q32 profiles are constant, and the previous analytic theorem excludes half-size constant type. Thus k=16 is impossible. Together with the previous odd and small-k theorems and Section 2, this leaves 0,1,2,4,8 among k<=16.

The run took about 13.4 seconds for q32 on the local CPU. A separate direct-product Python implementation reproduced the q8/q16 profile histograms and nonconstant translation orbits, without using the log tables or numeric orbit minimum. This is exact executable evidence, not a kernel proof of the q32 enumeration.

## 4. Trace-isotropic parity functions are complete-graph colorings

Recall the previous moment theorem: the binary direction parity f(a,c) of actual lines with direction (1,a,c) satisfies f+T(ac) of reduced polynomial total degree <=q-1, indeed disjoint binary exponent supports. Suppose additionally f(a,c)=0 on T(ac)=1.

Let h=f+1+T(ac). It is binary, supported on T(ac)=0, and its reduced polynomial has total degree <=q-1. Thus all moments sum h(a,c)a^j c^t vanish for j,t>=0, j+t<=q-2 (complementary coefficient extraction).

For each A in F, the line L_A: c=A² a+A is contained in the trace-zero set, as is L_infty: a=0. Each trace-zero point belongs to exactly two of these q+1 lines: for a!=0 the two solutions of A² a+A=c are distinct, and for a=0 the lines are L_c and L_infty. Hence the trace-zero set is in bijection with unordered pairs of F union {infty}. For finite distinct A,B the coordinates of the pair are a=1/(A+B), c=AB/(A+B).

Write D(A,B)=h(a,c) on finite pairs and extend symmetrically with zero diagonal. For i>=1,k>=0,i+k<=q-2 choose j=q-1-i-k>=1 and t=k. The a=0 points contribute zero, so the moment equations become

  sum_{A<B} D(A,B)(A+B)^i(AB)^k=0.

Here the unordered-pair sum can use any fixed order. Every symmetric monomial A^r B^s+A^s B^r with 0<=s<r<=q-2 is a linear combination of such terms: factor (AB)^s and use the characteristic-two recurrence for A^n+B^n, S_0=0,S_1=A+B,S_n=(A+B)S_{n-1}+AB S_{n-2}. Each term has positive first exponent and i+k<=r. Consequently the ordered sum sum_{A,B}D(A,B)A^r B^s vanishes for all r,s<=q-2, also for r=s by symmetry and zero diagonal.

Evaluation of polynomials of degree <=q-2 identifies their q-1-dimensional F-space with the functions on F having sum zero (power sums, and root bound). Thus the bilinear pairing by D vanishes on the square of the zero-sum subspace. Evaluating it on delta_A+delta_o and delta_B+delta_o, for fixed o, gives

  D(A,B)=D(A,o)+D(B,o).

Put lambda(A)=D(A,o). Subtract from h the binary sum of lambda(A) times the indicators of L_A, A in F. Each line indicator has degree <=q-1 (1+(c+A²a+A)^(q-1)). The difference is supported on a=0. Its reduced polynomial is (1+a^(q-1))e(c); total degree <=q-1 forces e constant. Assign this constant to lambda(infty). Thus h on every unordered pair is lambda(A)+lambda(B). Equivalently f is the same-color edge indicator on the trace-zero set, and zero on the trace-one set. Conversely such f satisfies the required moments because f+1+T(ac) is a sum of F-line indicators. This is an exact necessary-and-sufficient parity-function classification under the support restriction, not a lifting theorem.

## 5. Application at half-size with one zero slope

Suppose k=m and exactly one zero slope b occurs. Since sum rho=q, all other q directions have rho=1. The zero row has no lifts (all m nonsecants meet B). For finite nonzero a!=b, only P-secants have odd projected weights, namely 1 on B-free secants; nonsecants have weights 0 or 2. Every secant lift has T(ac)=0 by the two P-fiber endpoints. Thus the trace-isotropic parity classification applies.

Write S={A in F:lambda(A)=1}. Because f(b,.) vanishes identically, lambda(A+1/b)=1+lambda(A) for all A, and |S|=m. The a=0 row has m parity-one entries, exactly the m actual horizontal projected lifts of weight 1. In each direction (1,0,A) with lambda(A)=lambda(infty) there is exactly one spatial block. For full-split normal A (planes z=A x+A² y+C0), let t_A count parallel blocks. As in the previous theorem, a trace-one plane contains (m+t_A)/q internal blocks and a trace-zero plane q holes. The unique horizontal block is in a trace-one plane because it meets P. All line blocks contained in that plane must be parallel, so t_A=m for lambda(A)=lambda(infty).

For the m remaining A, finite parity incidence is m-1 (all same-color finite edges at A; no infinity edge). Since t_A is even, an odd number of x-constant nonvertical blocks of direction (0,1,A²) must occur. There are exactly m x-constant blocks in total by the tangent projection identity, so each of these m directions occurs once and no others. Each unique tangent meets P in a trace-one point and gives t_A=m as above. Thus all q full-split normals have exactly m parallel blocks. Their baseline parity incidence plus the unique x-constant block, when present, already totals m. Hence no additional even-multiplicity block can have a direction parallel to a full-split normal. All trace-zero directions with f=1 occur exactly once, and those with f=0 do not occur. In particular every even-weight nonsecant projection has trace-one spatial slope. This capacity argument does not assume the absence of even-weight lifts.

Let r0=1/b and n_u=number of B-points of type u. All u have T(u r0)=1. For r!=0,r0, put A(r)=sum_u n_u T(ur); this is the number of B-points on P-nonsecants in direction 1/r. Exactly m-(m-A(r))=A(r) B-free secants have weight 1 and distinct spatial directions, so f(1/r,.) has weight A(r). On the complete-graph coloring this weight equals C(r)=|S intersect (S+r)| (same-color unordered pairs, with |S|=|F minus S|=m). At r=0 and r0, C is m and 0 respectively, while A is 0 and m. Therefore the exact integral function identity is

  C(r)=A(r)+m[ r=0 ]-m[ r=r0 ].

Using characters chi_u(r)=(-1)^T(ur) and the unnormalized additive Fourier transform, for u!=0 we get

  (sum_{x in S}chi_u(x))² = m(1-chi_u(r0)-n_u).

For T(ur0)=1 this is m(2-n_u). Nonnegative integer squares imply n_u in {0,1,2}. If h is odd, 2m=q is not an integer square, so each of the m eligible types has n_u>=1, and their sum m forces all n_u=1. If h is even, m is not an integer square, so n_u is 0 or 2, with exactly m/2 types having multiplicity 2. These are necessary all-field restrictions on half-size lifts with one zero slope.

## Verification scope

[Lean support](../sims/ModelIIHalf30.lean) checks nine declarations with Lean 4.36.0-rc2: common-factor cancellation, nonzero quadratic part, exact linearized expansion, actual degree-four kernel polynomial, affine trace obstruction, exact two-missing-point involution lemma, power-of-two preimage size, symmetric power recurrence, and cut from four-point vanishing. Eight use only standard axioms (some proper subsets), one is axiom-free. The finite-field incidence, derivative and interpolation bridges, root bound, Fourier, and C++ enumeration remain analytic/executable, not fully formalized. The new uniform obstruction and finite q32 exclusion narrow a necessary projection frontier; neither is a solution of unrestricted half-field attainment.
