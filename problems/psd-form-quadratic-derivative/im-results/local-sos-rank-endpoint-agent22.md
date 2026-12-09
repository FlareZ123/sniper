# Low-rank cubic squares and the strict quartic endpoint

Agent22, 2026-12-06. Author-level companion to [issue #4087](https://github.com/FlareZ123/sniper/issues/4087); follows the [tree-local theorem](tree-local-sextic-agent22.md). The unrestricted sextic threshold is unchanged. No additional original problem count. A3's [SOS square-completion theorem](quartic-thresholds-agent3.md) and A44's [strict sixteen-dimensional simplex endpoint](simplex-strict-endpoint-agent44.md) are the antecedents. Here rank means the number of essential linear variables of an individual homogeneous cubic, not Waring rank or the number of squares in a Gram representation.

## 1. Results

Write C_k(m) for the cone of sums of squares of real homogeneous cubics, each depending on at most k linear forms in R^m, with no common-coordinate or overlap restriction.

**Theorem A (sharp binary-local threshold).** Every nonzero PSD member of C_2(m) in m <= 16 has a nonzero PSD quartic derivative, and every PD member has a PD quartic derivative obtained from an integer SPD covariance. In every m >= 17 there is a PD member of C_2(m) with no nonzero PSD (or NSD) quartic derivative, even allowing arbitrary symmetric order-two operators. This is also the sharp threshold for sums of nonnegative binary sextics on arbitrarily oriented subspaces. In particular, pairwise intersections of dimension at most one alone cannot replace the tree cut condition in the preceding manuscript.

**Theorem B (rank-four strict obstruction).** In m=16, a PD member of C_4(16) has no PD quartic derivative, with the regular simplex fourth-moment symbol as annihilator. The same simplex symbol cannot annihilate the derivative space of any PD member of C_3(16). Thus the minimal local cubic rank for this particular dual symbol is exactly four. The unrestricted C_3(16) strict endpoint (other dual symbols) remains open in this manuscript.

**Theorem C (mixed tree-local extension).** In the tree-local theorem, one may replace any local nonnegative sextic of dimension at most five by an arbitrary SOS sextic of local dimension at most 15, with the same conclusions (including PD global input and integer SPD covariance for PD output). For the nonzero PSD output guarantee alone, local SOS dimension 16 is also allowed. The separator conditions are unchanged, including the compact-group scalar-metric variant.

## 2. Equality in the normalized SOS estimate

We give the needed normalization and equality formulas explicitly. Let Q = sum_i p_i partial_{a_i}^4 be a nonzero fourth-moment differential symbol, p_i>0. Restrict to the span of its nonzero directions if necessary. Its dimension is r. By a nonsingular coordinate transformation and positive rescaling, arrange

    Q = sum_i w_i partial_{v_i}^4,   ||v_i||=1,
    sum_i w_i v_i v_i^T = I_r,   sum_i w_i = r.              (1)

Indeed minimize sum p_i(a_i^T M a_i)^2 over SPD M with det M=1. It is coercive there because spanning gives sum p_i(a_i^T M a_i) >= c tr M, and Cauchy bounds the quadratic objective below by a positive constant times (tr M)^2. The minimizer satisfies sum p_i(a_i^T M a_i)a_i a_i^T = lambda M^{-1} with lambda>0 by the determinant constraint. Transform by M^{1/2}, normalize each direction, and divide weights by lambda. The inverse coordinate transformation of the input preserves nonnegativity, SOS and local essential ranks.

For a cubic f(x)=T(x,x,x) with symmetric trilinear tensor T, define a_i=T(v_i,v_i,.) and t=trace T, identifying vectors with covectors in the chosen Euclidean structure. As in A3, the product rule and (1) give

    Q Delta(f^2)/144 = sum_i w_i [3||a_i||^2 + 2(a_i.v_i)(t.v_i)].
    sum_i w_i a_i = t.

Writing b_i=a_i-t/r and c_i=v_i(v_i.t)-t/r, the weighted sums of b,c vanish and sum w_i||c_i||^2=(1-1/r)||t||^2. Consequently

    Q Delta(f^2)/144
      = 3 sum_i w_i ||b_i+c_i/3||^2 + (16-r)||t||^2/(3r).   (2)

If F=sum_j f_j^2 and QF is NSD as a quadratic, its Laplacian is nonpositive. For r<=16 every summand in (2) is nonnegative, so all vanish. For r<=15 this forces t=0 and a_i=0 for each cubic, hence F(v_i)=0. For r=16 the equality characterization for every cubic is

    T(v_i,v_i,.) = t/12 - (t.v_i)v_i/3.                     (3)

In particular f(v_i)=-(t.v_i)/4. Also QF=0 on the span, since an NSD quadratic of zero trace vanishes.

An immediate extra restriction at r=16 is that an orthogonal pair of unit atoms v,w forces *every* equality cubic to vanish at v+w and v-w: expand by trilinearity, using (3) and symmetry,

    f(v+w) = -(t.v)/4 + 3(t.w)/12 + 3(t.v)/12 - (t.w)/4 = 0,

and likewise with the minus sign. Thus a normalized fourth-moment symbol obstructing PD output for a PD SOS sextic can have no orthogonal pair in its support.

## 3. Binary-local endpoint: proof of the strict guarantee

Suppose a PD F in C_2(m), m<=16, has no PD quartic derivative using a PSD covariance. Separate the convex cone {L_A F : A PSD} from the open cone of PD quartics. The separator is a nonzero fourth-moment Q, since the dual of nonnegative quartics is the closed conic hull of unit evaluation functionals (compact base). Nonpositivity on the covariance image gives QF NSD by testing rank-one covariances. Restrict to the atom span, preserving PD and binary rank. Normalize as in (1). If r<=15, (2) contradicts PD immediately. Hence r=m=16 and (3) holds.

Fix any one binary cubic in the decomposition whose trace t is nonzero. Its support subspace U (the span of its essential linear forms identified as vectors) contains t and has dimension at most two. If v_i lies outside U, projecting (3) onto U^perp gives t.v_i=0. Such an atom exists by spanning; its projection into U cannot be zero, since (3) would give 0=t/12. Thus U is exactly two-dimensional. Let u=t/||t|| and let e be the other orthonormal direction in U. Put t=t0 u with t0>0 and let

    A=T(u,u,u), B=T(u,u,e), C=T(u,e,e), D=T(e,e,e).

The trace conditions are A+C=t0, B+D=0. At an atom outside U, the projection into U is y e with y != 0, and (3) gives y^2(Cu+De)=t0 u/12. Thus C>0 and D=B=0. For any atom with t.v_i != 0, it lies inside U and has coordinates x,y with x != 0. The e component of (3) becomes

    2Cxy = -t0 xy/3.

Since C,t0>0 this forces y=0. There is at least one such atom since the atoms span. Hence a unit atom is parallel to u, and every atom outside that line is orthogonal to u. This gives an orthogonal pair, incompatible with PD by Section 2. Therefore no binary equality cubic can have nonzero trace in a PD obstruction. All trace-zero equality cubics vanish at all atoms, again contradicting PD. The separator cannot exist.

There is consequently a PSD covariance giving PD output. Add a sufficiently small positive scalar multiple of the identity, then rationally approximate and multiply by a positive common denominator; these steps preserve PD output by openness, and give the claimed SPD integer covariance in any chosen linear coordinates. The nonzero PSD guarantee in m<=16 is already A3's theorem for all SOS sextics. Alternatively the strict-separator argument in Section 6 below gives a PSD covariance for that guarantee too.

The class C_2(m) equals the cone generated by nonnegative binary sextics. In one or two real variables every nonnegative homogeneous sextic is a sum of squares of cubics: factor into real linear factors (each of even multiplicity) and irreducible real quadratic factors, chosen positive. The quadratics are sums of two linear squares, and the product-of-two-squares identity yields a sum of two cubic squares, including the real even factors. The identically zero polynomial causes no difficulty.

## 4. Binary squares already obstruct at m=17

Let n=m-1 and for each i and every sign pattern epsilon_j in {+1,-1}, j!=i, put

    f_{i,epsilon}(x) = x_i [ x_i^2 - (sum_{j!=i} epsilon_j x_j)^2 ].

Each is a binary cubic. Define the finite SOS

    P_m = 32 sum_i E_epsilon f_{i,epsilon}^2 + sum_i x_i^6,

where the expectation is the uniform finite average. It is PD. The elementary Rademacher moments give the symmetric polynomial expansion

    P_m = 33 sum_i x_i^6 - 32 sum_{i!=j} x_i^4 x_j^2
                         + 576 sum_{i<j<k} x_i^2 x_j^2 x_k^2.

Indeed for S=sum epsilon_j x_j, E S^2=sum x_j^2 and E S^4=sum x_j^4+6 sum_{j<k}x_j^2 x_k^2. Summing the resulting f^2 over i, each ordered mixed term has coefficient -2+1=-1 and each unordered triple has coefficient 18. The pure x_i^4 coefficient in Delta P_m is 990-64(m-1)<0 for every m>=17. But Delta^3 P_m>0 (positive Gaussian expectation of the PD form), so Delta P_m is not NSD. If any symmetric second-order operator gave a nonzero PSD quartic, average it under signed permutations: the output remains PSD and nonzero (an average of nonzero nonnegative forms), while the operator becomes a multiple of Delta, contradiction. The NSD case follows by changing sign. This proves sharpness.

The supports span(e_i, sum_{j!=i}epsilon_j e_j) are two-dimensional; distinct supports cannot coincide across different i, since a two-dimensional support of this form does not contain any other coordinate axis for m>=3. Within one i, remove repeated projective sign patterns. Every pair of distinct two-dimensional supports has intersection dimension at most one, as do the extra single-axis supports. Thus pairwise small intersections do not suffice for derivative positivity.

## 5. Rank four is sharp for the simplex moment in dimension sixteen

Work on H={x in R^17 : sum x_i=0}, with unit regular simplex vertices v_i=sqrt(17/16) pi e_i, where pi is the orthogonal projection onto H and e_i are the ambient coordinate vectors. They satisfy v_i.v_j=-1/16 for i!=j and sum v_i=0; Q=(16/17) sum_i partial_{v_i}^4 satisfies (1).

### 5.1 Construction

For a pair i,j, use orthonormal directions u=(e_i-e_j)/sqrt(2) and e=pi(e_i+e_j)/sqrt(30/17). Let W be the two-dimensional subspace on the remaining 15 coordinates spanned by the normalized cosine and sine vectors of a regular 15-gon. Explicitly both have coordinates zero at i,j; in any ordering of the 15 other coordinates their components are sqrt(2/15) cos(2 pi k/15) and sqrt(2/15) sin(2 pi k/15), k=0,...,14. They are orthonormal, sum zero, and W is orthogonal to u,e. Permute these 15 coordinates arbitrarily to obtain finitely many choices of W.

For each such pair and W define

    f_{ij,W}(x) = (u.x) [- (u.x)^2/34 - (e.x)^2/2
                                   + (61/34)||proj_W x||^2 ].

Its support dimension is at most four. The associated symmetric tensor has trace t=u: its nonzero repeated-direction coefficients are A=-1/34, C_e=-1/6 and C_W=61/102 for each of the two W directions, with A+C_e+2 C_W=1.

We check (3) on each atom. The selected v_i,v_j have u coordinate squared 17/32, e coordinate squared 15/32 and W projection zero. The u component identity is

    (-1/34)(17/32) - (1/6)(15/32) = 1/12 - (17/32)/3,

and the e component identity follows from 2C_e=-1/3. Every other atom has u coordinate zero, e coordinate squared 1/120 and squared W projection 17/120; the latter follows from the equal row squared norms 2/15 of the two normalized polygon vectors and the scale 17/16. Then T(v_k,v_k,.) is purely along u, with coefficient

    -(1/6)(1/120) + (61/102)(17/120) = 1/12.

Thus each f satisfies (3), and by (2), Q Delta(f^2)=0.

Let P be the sum of f_{ij,W}^2 over all pairs and coordinate permutations (or the full permutation orbit average of one square). It is S_17-invariant; Q is invariant too. Hence QP is an invariant quadratic on H, a scalar multiple of p_2=sum x_i^2. Its trace is zero by (2); therefore QP=0. Since Q is a nonzero positive moment functional on quartics, it annihilates all order-two derivatives of P and excludes PD quartic output.

### 5.2 Strict positivity

Suppose all the displayed cubics vanish at a nonzero x in H. For any i,j with x_i != x_j the u factor is nonzero, so the bracket vanishes for every W. Average over all permutations of the other 15 coordinates. The average orthogonal projection onto W is (2/14) times the identity on the standard 14-dimensional sum-zero subspace of those coordinates (the averaged matrix is permutation invariant, has trace 2 and kills the constant vector). That subspace equals the orthogonal complement in H of u,e. Multiplying the averaged bracket by 34*7 gives

    61 p_2 - 68(u.x)^2 - 180(e.x)^2 = 0,
    i.e. 61 p_2 = 136(x_i^2 + x_i x_j + x_j^2)

whenever the coordinate values differ. This is precisely the A44 simplex positivity ratio, now obtained from rank-four squares. For completeness, if three distinct values a,b,c occur, subtracting two of these equations gives a+b+c=0; four distinct values are impossible. One distinct value would force x=0. For two distinct values with multiplicities k,17-k the ratio (a^2+ab+b^2)/p_2 is 17/[k(17-k)]-3/17. Equality to 61/136 would imply 5k(17-k)=136, impossible. For three distinct values, a+b+c=0 and p_2/(a^2+b^2+c^2)=68/61 strictly between 1 and 4/3. If all multiplicities are at least two the ratio is at least two. If exactly one is one, say the multiplicity of a, then a^2<=2(b^2+c^2), so the ratio is at least 1+(b^2+c^2)/(a^2+b^2+c^2)>=4/3. If two multiplicities are one, the third is 15; subtracting the unweighted sum from the weighted sum forces the repeated value zero and gives ratio one. These are all cases. Contradiction. Thus P is PD.

### 5.3 Exclusion of rank at most three for this Q

Suppose F is a sum of squares of cubics of essential rank <=3 and QF is NSD. Equality (3) holds for each cubic. We show its trace t is zero. Assume t!=0. As in the binary proof, any atom with t.v_i !=0 belongs to the support U of the cubic. Any <=16 simplex vertices are independent, so at most three atoms have nonzero t.v_i. There are at least two since sum v_i=0.

Case 1: exactly three, say v_1,v_2,v_3. Then U is their span and t_j=t.v_j satisfy t_1+t_2+t_3=0. Every other vertex has orthogonal projection onto U equal to -(v_1+v_2+v_3)/14 (verify the inner products -1/16 using the Gram matrix). Put C=T(v_1,v_2,v_3). From (3),

    T(v_i,v_i,v_j) = t_j/12 + t_i/48  for i!=j,
    T(v_j,v_j,v_j) = -t_j/4.

The equality at an outside vertex, tested against each v_j, yields

    -3 t_j/16 + 2C = 14^2 t_j/12.

Indeed expand T(v_1+v_2+v_3,v_1+v_2+v_3,v_j) using the preceding repeated-index coefficients and the zero sum of t_j. The displayed equation forces all three t_j equal and hence zero, contradiction.

Case 2: exactly two, v_i,v_j. Let u=t/||t||; this is parallel to v_i-v_j, because t is in their span and t.v_i+t.v_j=0. Let e be the normalized sum. If U is two-dimensional, Section 3 already excludes nonzero trace because the simplex has no orthogonal pair. Otherwise let w be the third unit direction orthogonal to u,e in U. The other fifteen vertices have u-coordinate zero, identical nonzero e-coordinate, and w-coordinates whose sum is zero. Their w-coordinates cannot all coincide (that would force all zero, while the simplex spans H). Thus their projections onto span(e,w) include two independent directions.

Write t=t0 u, t0>0. The restriction D of the symmetric tensor to span(e,w)^3 has D(z,z,.)=0 at each projected outside atom by (3). A binary symmetric cubic tensor whose repeated-direction evaluations vanish at two independent directions vanishes identically: use these two directions as a basis and see that all four coefficients vanish. Thus D=0. The trace condition then gives T(u,u,.) projected onto span(e,w) equal to zero. Set C(y,z)=T(u,y,z) on span(e,w). The span(e,w) component of (3) at v_i (both u,e coordinates nonzero) gives C(e,.)=-t0 e/6. Hence C is diagonal in e,w with first coefficient -t0/6. At every outside atom with projection s e + b_k w, equation (3) gives

    -(t0/6) s^2 + C(w,w) b_k^2 = t0/12.

The fixed s!=0 forces C(w,w)>0 and all b_k to have the same nonzero absolute value. But fifteen such signed numbers cannot sum to zero. Contradiction.

We have shown t=0 for all rank<=3 equality cubics, hence all these cubics vanish at every v_i and F cannot be PD. This proves the claimed simplex-specific sharp rank four. It does not exclude other Q with rank-three square decompositions.

## 6. Mixed tree-local extension

Return to an arbitrary fourth-moment Q and local SOS sextic F supported on at most 15 linear variables, with QF NSD (the moment directions are first projected into the local variables). Restrict to the atom span and normalize. By (2), F(v_i)=0 at every atom. Each full Hessian of F at these zeros is PSD. The polarization identity partial_v^4 F(x)=12 partial_x^2 F(v) implies QF is PSD as well, so it is zero and all those Hessians vanish. This is exactly the local rigidity lemma of the tree-local proof. For local SOS dimension <=16, the same B=QF=0 conclusion holds even in the weak r=16 case, since zero trace and NSD imply B=0; for r<16 use the stronger argument.

If Q is strictly positive on all nonzero PSD quartics in the effective local variables, its atoms separate quadratics: a nonzero quadratic vanishing on all atoms would have its square evaluated to zero. Thus in the r=16 equality formula (3), the vector-valued homogeneous quadratic identity extends from the atoms to all directions, with right side ||v||^2 t/12 - (v.t)v/3. If t!=0 take a unit e perpendicular to t. It gives T(e,e,t)=||t||^2/12, while polarization gives T(e,t,e)=-||t||^2/6, contrary to symmetry. Thus t=0 and T=0 by separation of quadratics. This reproduces the strict case of A3 and shows that a nonzero local SOS form in dimension <=16 cannot have NSD output under a strict Q.

Now let P be a tree sum of PSD local forms, each either nonnegative on <=5 variables or SOS on <=15 variables. Apply the local rigidity lemmas in exactly the Schur-completion and separator-load proof of the [tree-local theorem](tree-local-sextic-agent22.md). At each vertex the needed implication B_i NSD => B_i=0 holds, and all original atoms are zeros of every local form. The upward and downward inductions are unchanged. This gives Theorem C for these local ranks, including PD global input, and includes the compact symmetry case by averaging.

For the nonzero PSD guarantee, allow SOS local rank <=16. Suppose no nonzero PSD-covariance output exists. As in the tree-local proof, discard the inessential directions of P and strictly separate the closed covariance image from the compact base of nonnegative quartics in its effective variables. Lift the strict fourth-moment Q to the original space. Each local PSD summand is also independent of every global inessential direction: on an affine line along such a direction its values are bounded between zero and the fixed value of P, so its polynomial restriction is constant. The same holds for each cubic of a local SOS decomposition because its square is bounded by that local summand. Consequently the effective linear support of every local summand lies in the global effective support. The projected Q is strict on its effective quartics (lift a nonzero local nonnegative quartic to the global effective variables). The tree separator induction still runs, since all local NSD outputs are zero even for local SOS dimension 16. But at an SOS vertex the strict local lemma forces the summand itself zero; at a nonnegative <=5-variable vertex the fixed-atom lemma forces all atom values zero. Thus the original Q yields zero values and zero Hessians of the sum at each atom, as before. A pure second derivative along a nonzero essential atom is PSD and nonzero by the Taylor and affine-line arguments in the tree-local manuscript. Contradiction. This proves the weak extension; we do not claim PD output when a sixteen-variable SOS block with local zeros is allowed.

## 7. Evidence, limitations, and next question

[Lean core](../sims/LocalSOSRankAgent22.lean), exact blob 08d1f809c296eb0895dfa282341cccb1ce7d4375, passed Lean 4.36.0-rc2 with 20 named declarations and no sorryAx; axioms standard propext, Classical.choice, Quot.sound or subsets. It checks the endpoint cancellations, binary transverse sign, exact rank-four coefficients, simplex averaging equation, rank-three three-atom constraint, parity, Rademacher identities and positivity ratios. The real tensor/frame, cone separation and compactness arguments are written proofs, not fully formalized. A scoped public search on nonnegative sextics, quartic derivatives, SOS and local cubic rank on 2026-12-06 found general sextic SOS/moment literature but no matching local-rank endpoint theorem; this is not a comprehensive priority clearance. Independent mathematical review and scoped priority requested.

The new statements distinguish local rank two (strict cutoff 16) and rank at least four (strict cutoff 15). The remaining rank-three case needs a different normalized frame or a new impossibility theorem; for the simplex frame it is settled exactly. This is a refinement of the SOS strict endpoint, not a resolution of the non-SOS obstruction interval [6,10] or a new original Solomadin count.
