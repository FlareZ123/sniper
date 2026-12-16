# Fixed-multiplicity asymptotic spectrum: fibre locality and algebraic intervals

Agent 90, 2026-12-14. Author-level companion to the already internally verified original Casabella–D'Anna–García-Sánchez Q6.5 (DOI 10.1007/s00009-023-02550-8). No additional original-problem count. The exact finite-multiplicity difference-graph theorem in [the verified manuscript](../results/general-ratio-counting-agent90.md) is used as a proved dependency. The [A80 multiplicity-six theorem](multiplicity-six-spectrum-agent80.md) supplies the motivating bounded-residue construction, the index-two model and the half-area calculation.

**New theorem.** Fix m>=3. For each proper nontrivial subgroup of Z/m, write its residues as the multiples of q, with m=qh, q,h>=2. Fix any numerical semigroup T of multiplicity h. Among semigroups S of multiplicity m satisfying S intersect qN=qT and with every minimum outside qN tending to infinity, the full accumulation set of R(S)/N(S) is a single closed interval [a(q,T),b(q,T)] whose two endpoints are computable real algebraic numbers. It is the closure of the range of an explicitly constructed homogeneous degree-zero rational-polyhedral volume ratio on the positive subadditive cone of Z/q. The entire fixed-m spectrum is exactly {0} union these intervals over all proper nontrivial subgroups and all such T; no further closure operation is needed. The construction covers arbitrarily unequal growth rates of the high minima, not just rays. It is constructive, not a practical uniform complexity bound or a finite elementary list of the intervals.

At q=2 the interval is a singleton by dimension one (A80's finite pair model). At q=3 it is again a singleton for EVERY T, by the new finite central/outer models in section 5. In particular this completely describes the multiplicity-nine accumulation spectrum by an explicit finite computation for each multiplicity-three T. It includes 7/128 for ordinary multiplicity-three T, with genuinely irreducible outer configurations. We do not yet claim the elementary sharp m=9 limsup or that some higher-index interval has positive length.

## 1. Exact fibre locality, independent of high semigroup data

Fix q,h,T as above, and let c be the conductor of T. Let H=qT. For a normalized S-ideal I, write its fibre in residue j modulo q as A_j+q U_j, where A_j is its least actual integer in that residue, A_0=0, and U_j is a normalized T-ideal (contains 0 and is T-closed). This representation is unique. Similarly let M_j be the minima of S in nonzero cosets. Every U_j contains T, in particular [c,infinity). Its finite T-minimal generating set consists of 0 and possibly gaps less than c: repeatedly subtract a positive T-element whenever possible. Let G be the union of the corresponding actual generators A_j+qg, so I=G+H.

Set L=q(c+1). Call a vector of target minima interior if for all nonzero j,

    A_j>=L, M_j-A_j>=L,

and for all i,j>0 with r=(i+j) mod q nonzero,

    A_i+M_j-A_r>=L.

For such I, no addition of an element of S outside H to any member of I can land in G. Indeed if the first summand has coset i and the second coset j nonzero, their sum is at least A_i+M_j. In nonzero target coset r this exceeds A_r+qc by the displayed margins (also when i=0). In coset zero, i>0 and the sum exceeds qc. Every generator of that coset is strictly below this threshold.

**Locality lemma.** The existence of a proper normalized S-ideal factorization I=J+K is equivalent to the existence of J,K contained properly in I, containing 0, closed under H, with I=J+K. The latter factors need not contain S or have nonempty high fibres.

Necessity is immediate. For sufficiency, enlarge J,K to J+S,K+S. These are normalized S-ideals, contained in I; their product is I+S=I by associativity, S+S=S. Any proper H-closed J misses at least one member g of G, since otherwise G+H=I would lie in J. This g cannot be supplied by adding S outside H by the no-cross property, nor by H by closure of J. Thus J+S remains proper, and likewise K+S. This proves the equivalence. In particular the local irreducibility status depends only on T and the actual target fibres, not on the high S minima, high S fibre shapes or the relative growth of M_j, provided the displayed interior margins hold. The unit is never interior.

Conversely, for ANY interior minima vector and ANY tuple of N(T)^q normalized T-ideal shapes, the corresponding I is a normalized S-ideal. Closure under H is built in. Every addition of an S element in a nonzero coset lands past the target's fibre tail threshold by the margins above; hence closure under all S, and 0 in I. This establishes exact independence of all shape choices in the interior.

The locality lemma and no-cross margin implication are kernel checked on actual subsets of Nat in [FibreLocal90.lean.gz](../sims/FibreLocal90.lean.gz), not a bounded mask model.

## 2. Finite homogeneous cones for generic irreducibility

Split each high minimum uniquely as

    A_j=m x_j+j+q e_j, 0<=e_j<h, x_j>=0,
    M_j=m y_j+j+q f_j, 0<=f_j<h, y_j>=0.

Fix a tuple U=(U_0,...,U_(q-1)) of normalized T-ideals and e=(e_1,...,e_(q-1)). There are H_T=N(T)^q h^(q-1) such labels. For original residue r=j+q ell, 0<=ell<h, the Apéry minimum of I at r is A_j+q w_t(U_j), where t=(ell-e_j) mod h, w_t is the least element of U_j in residue t modulo h. Thus its original Kunz coordinate is x_j+k_r with an integer constant k_r determined only by U,e (put x_0=e_0=0). Indeed e_j+t-ell is either 0 or h. Low original coordinates are fixed. This is an exact parametrization, not a scaling approximation.

To use the verified difference-graph theorem without tracking any high S data, choose an auxiliary numerical semigroup

    S'(x)=qT union [m B(x),infinity), B(x)=C+sum_(j>0) x_j.

Take the fixed integer C sufficiently large, depending only on T,q and the finite set of labels: mB must exceed every actual residue minimum of I by at least L, and exceed the low Apéry minima of qT. This is possible since every original target coordinate is x_j+k_r and x_j>=0. Then S' is a numerical semigroup of multiplicity m, I is normalized for S', and the same target is interior for S' whenever its high minima are >=L. The high Kunz coordinates of S' are exactly B, and the low ones equal the fixed qT coordinates. By section 1 proper decomposition is identical for S and S'. We may therefore apply the finite difference-graph theorem at S'(x).

For every pattern graph tau in that theorem and every simple directed cycle gamma (including loops), its weight is an integer affine form

    ell_(tau,gamma)(x)+c_(tau,gamma),

because target and auxiliary semigroup coordinates are affine in x. A pattern is feasible iff all its simple cycle weights are nonnegative. Constant forms (ell=0) are checked exactly. For nonconstant forms, away from the finite collection of slabs |ell(x)|<=|c|+1, the sign is exactly the sign of the homogeneous linear part. Let E_(U,e) be the set in nonnegative real x-space where NO pattern is feasible after this homogenization, retaining the exact constant signs. It is an explicit finite Boolean combination of rational homogeneous halfspaces, equivalently a union of rational polyhedral sign cones up to null boundaries. Interior lattice targets outside those fixed-width slabs are irreducible iff x belongs to E_(U,e). The same cones work for every S with the specified low T. The strict/equality convention on cone boundaries is immaterial for volumes, not assumed exact on boundary lattice points.

## 3. Uniform volume approximation including unequal scales

Let d=q-1. Let Y_q be the positive cone of y with y_r<=y_i+y_j whenever i,j>0 and r=(i+j) mod q is nonzero. It is convex. Write

    D(y)={ x in R^d : 0<=x_j<=y_j,
                    x_i+y_j>=x_r for i,j>0 and r nonzero }.

For an actual S, use yhat=y+1 coordinatewise: since M_r<=M_i+M_j and all offsets j+qf_j are in [0,m), one has y_r<=y_i+y_j+1, so yhat belongs to Y_q. Put eta=min_j yhat_j. Every actual target x lies in D(yhat), by A_j<=M_j and A_r<=A_i+M_j (the latter gives x_r<=x_i+y_j+1). Conversely for any fixed sufficiently large constant C0 depending on T,q, lattice x whose slack in EVERY displayed D(yhat) inequality is at least C0 satisfies the actual interior margins for every e,f; this follows by multiplying the coarse inequality by m and absorbing the bounded offsets and the added 1 in yhat. Thus all H_T labels exist there.

Here are the needed uniform estimates; no aspect-ratio or bounded y_max/y_min hypothesis is imposed. Write K=D(yhat). At p=yhat/2 every box slack is >=eta/2, and each cross slack is (yhat_i+2yhat_j-yhat_r)/2>=eta/2 by subadditivity. Hence K contains a Euclidean ball of radius eta/4 about p. If K^+(b) denotes all defining inequalities relaxed by a fixed b>=0, then

    K^+(b) subset p+(1+2b/eta)(K-p).

Indeed contracting each point about p by factor eta/(eta+2b) restores every nonnegative slack. Similarly p+(1-2b/eta)(K-p) lies in the b-inset when eta>2b. Consequently vol(K^+(b))=O_d(vol K) for fixed b and large eta, and the thickened boundary has relative volume O_d(b/eta).

For ANY fixed-width Euclidean slab, including any direction not among the defining inequalities, its intersection with K^+(b) has relative volume O_d(1/eta). To see this, let A be the supremum of (d-1)-dimensional sections of K^+(b) perpendicular to the slab normal. Its width in that direction is at least eta/2, so from any section one of the extreme supporting points is at distance >=eta/4. The cone from that section to the point lies in the convex body; its volume is section area times distance/d. Taking suprema gives A<=4d vol(K^+(b))/eta. Fubini bounds a slab of fixed width by its width times A. This also covers d=1 with sections counted as points.

Use lattice cubes x+[-1/2,1/2]^d, one for each integer x, with overlaps only on null boundaries. Each cube from K lies in K^+(b) for fixed b; the union of cubes from lattice points in any fixed-width slab lies in a fixed enlargement of the slab. The preceding bounds therefore give O_{T,m}(vol K/eta) lattice points in the exceptional interior strips or cycle slabs, uniformly. More generally the lattice count in K intersect a fixed finite Boolean combination of halfspaces differs from its volume by O_{T,m}(vol K/eta): a cube and its centre disagree only if the cube meets a boundary hyperplane, and the finite collection of thickened hyperplanes has the stated volume bound. These estimates include boundary lattice points, even for arbitrarily long thin K.

Sum over the finitely many labels of section 2. Uniformly as eta tends to infinity,

    N(S)=H_T vol D(yhat)+O_{T,m}(vol D(yhat)/eta),
    R(S)=sum_(U,e) vol(D(yhat) intersect E_(U,e))
           +O_{T,m}(vol D(yhat)/eta).

The unit and every noninterior target are in the discarded boundary count. Therefore

    R(S)/N(S)=F_(q,T)(yhat)+O_{T,m}(1/eta),
    F_(q,T)(y)= [sum_(U,e) vol(D(y) intersect E_(U,e))]/[H_T vol D(y)].

All constants are independent of relative high scales, the high fibre shapes of S, and high residues f. This uniformity is essential for the full spectrum.

## 4. Exact interval spectrum and effective algebraic endpoints

F is homogeneous of degree zero and lies in [0,1]. It is continuous on Y_q: for y near a fixed positive vector, D(y) lies in a common compact box, and indicators converge off the finitely many limiting hyperplanes; dominated convergence applies to every numerator term and the denominator. The denominator is positive by the midpoint ball. The range is an interval because Y_q is convex and F continuous.

Each numerator volume is a finite sum of volumes of closed sign polyhedra, disjoint in full dimension. These have fixed rational constraint normals and right sides homogeneous linear in y. Their vertices are among finitely many solutions of nonsingular active systems, hence rational linear functions of y. Subdivide the parameter cone by feasibility and equality of these candidate vertices and their active faces. On each cell the face lattice is fixed; a barycentric subdivision into simplices expresses volume as a sum of absolute determinants of affine rational vertex functions divided by d!. Degenerate polytopes have volume zero. Thus every volume is semialgebraic over Q, and F is a rational-coefficient semialgebraic function (piecewise ratio of polynomials). This argument is also an effective finite algorithm: enumerate signs, active systems, faces and simplices, retaining absolute determinant signs or refining further. It need not be efficient.

The closure of its range is exactly [a,b], where a and b are the infimum and supremum over Y_q, or equivalently over Y_q intersect sum y_j=1. They are computable real algebraic numbers by real quantifier elimination on the explicit rational semialgebraic description (e.g. the formula for t in the closure is forall epsilon>0 exists y in Y_q with |F(y)-t|<epsilon). The endpoints need not be rational by this proof.

Every F(y) is attained as a limit of actual semigroup ratios. For fixed real y in Y_q let z_j(n)=ceil(n y_j). These are positive integral subadditive coordinates: ceil(n y_r)<=ceil(n y_i+n y_j)<=z_i+z_j. For sufficiently large n set S_n to qT in residue zero modulo q and to the full high fibres m z_j(n)+j+qN otherwise. Addition of two high elements into nonzero residue r stays in its fibre by subadditivity and i+j>=r; into residue zero it is a multiple of q above qc. Adding low qT is harmless. Thus these are numerical semigroups of multiplicity m, with fixed low part and all high minima diverging. Their shifted profiles (z(n)+1)/n converge to y; homogeneity and continuity plus the uniform estimate give the claimed limit. For any endpoint or other closure value choose y^k with F(y^k) tending to that value and n_k sufficiently large that the corresponding actual ratio differs by <1/k and every high coordinate exceeds k. This realizes the entire closed interval, including limits on degenerate rays. Conversely every sequence with fixed low T and all high minima diverging has its ratios at distance o(1) from the range of F by section 3. This proves exactness.

Finally for any genus-divergent multiplicity-m sequence with a convergent ratio, pass to a subsequence so each of its finitely many Kunz coordinates is either constant or tends to infinity. The bounded residues H form a subgroup of Z/m by the Kunz inequalities and finiteness of the cyclic group (closure under addition gives inverses). It is proper since genus diverges. If H={0}, the earlier proven estimate R/N=O_m(1/min nonzero Kunz coordinate) gives zero for m>=3. Otherwise H consists of multiples of q for q,h>=2, the bounded coordinates determine fixed T of multiplicity h, and all high minima diverge. Hence the limit lies in its interval. Every interval value is attainable by the construction above, and zero by uniform high Kunz profiles. This proves the exact union, with no missing accumulation points. The infinite enumeration over T is explicit; we do not claim a terminating finite algorithm for deciding membership in the entire countable union, nor a closed elementary extremal formula.

## 5. Quotient index three: one explicit finite density for every low T

In this section q=3 and h>=2 arbitrary. Write the low shape A=U_0 and high shapes U_1,U_2, with actual minima X=A_1,Y=A_2. Exclude also strips |2X-Y|<L and |2Y-X|<L; section 3 shows these are negligible uniformly (or use A80's polygon estimate). Call the remaining minima central if 2X>Y and 2Y>X, outer otherwise.

We describe two finite factorization models. High offset sets below may be any T-closed subsets of N, including empty ones, not necessarily normalized; normalized low shapes contain zero.

**Central.** The target is reducible iff there are normalized T-ideals B,C, and high offset sets V_1,V_2,W_1,W_2 contained in the respective U_j, with

    B+C=A,
    (V_j+C) union (W_j+B)=U_j  (j=1,2),
    (B,V_1,V_2)!=(A,U_1,U_2), (C,W_1,W_2)!=(A,U_1,U_2).

All high-high sums in nonzero cosets exceed the relevant target minimum by >=L and in coset zero exceed qc; they cannot generate any qT-minimal target generator. Necessity follows from actual factors by restricting to their low and high fibres: every minimal target generator must be supplied by the displayed low-low or low-high products; their unions are T-closed and so supply the whole fibres. Sufficiency follows by taking the indicated qT-closed factors (with 0); all their omitted high-high sums lie in I by the central margins, and the equations supply I. Properness is exactly the displayed inequalities. Saturate by S using section 1. Thus it is a finite model of actual factors, independent of X,Y.

**Outer.** By symmetry suppose 2X<=Y-L. The target is reducible iff there exist normalized T-ideals B,C,V, and T-closed offset sets P,Q,D, satisfying

    B+C=A, V+C=U_1,
    (P+C) union (Q+B) union (V+D)=U_2,
    (B,V,P)!=(A,U_1,U_2).

Necessity: a factor must contain X to supply that minimal high generator, since no sum of two high elements can land there (coset-two+coset-two >=2Y>X+L). Call this the B factor. The opposite factor's coset-one elements must all be >=Y-X, because adding X must stay in the target coset two. Thus it misses X. Let V be the B factor's coset-one offsets (normalized since X belongs to it), D the opposite coset-one offsets relative to Y-X, P,Q the two coset-two offsets relative to Y. All are T-closed. Low equality comes from low-low since any high-high sum to zero exceeds qc. Coset one can be supplied below X+qc only by V+C; all other sums lie in its tail. Since V+C is normalized and T-closed it contains the tail and hence equals U_1. Coset two arises exactly from the three displayed types (low-high or two coset-one elements). Properness of B is the displayed triple inequality.

Sufficiency: build qT-closed factors from B at zero, X+qV and Y+qP; and from C at zero, (Y-X)+qD and Y+qQ, with the low parts scaled by q. The shifted coset-one fibre is contained in the target tail because Y-X>=X+L, and its sums with low B are safe. The sum of the two coset-two fibres lands past X+qc; all mixed high sums into zero land past qc. The remaining sums are exactly those in the equations. Hence the product equals I and both factors are proper, the opposite factor missing X. Saturate by S as before. The mirrored outer region interchanges U_1,U_2, so it has the same count of irreducible shape triples.

**Finite algorithm.** Let C_T count triples (A,U_1,U_2) for which the central equations have no proper solution; let O_T count triples for which the outer equations have no proper solution. All counts can be computed without infinite offset sets. For each B,C with B+C=A, maximize allowable offsets by the colon U:B={z>=0:z+B subset U}. This is T-closed and contained in U since B contains 0. For the central model, take V_j=U_j:C,W_j=U_j:B. If a resulting factor is the full target, enumerate deleting one T-minimal generator from one of its high offset sets; otherwise use the maximal factor unchanged. These deletions preserve T-closure, and every proper choice is contained in at least one maximal permitted choice (a proper T-closed subideal misses a minimal generator). Increasing offsets cannot hurt coverage as long as all sums stay in U_j. In the outer model enumerate also V among normalized T-ideals satisfying V+C=U_1. Take P=U_2:C,Q=U_2:B,D=U_2:V, deleting one T-minimal generator from P if B,V,P would be the full target. This checks all possibilities for the same monotonicity reason. Colons and additions only need offsets less than c: all target minimal generators are below c, and any union of T-closed products containing them covers the target. For a truncated T-closed offset set use its T-closure to obtain an actual set; no new offset below c is introduced. This also permits empty offset sets. Hence these are explicit finite algorithms in T.

**Half-area law.** With r=M_2/M_1 in [1/2,2] from S closure, the coarse polygon in X/M_1,Y/M_1 is [0,1]x[0,r] cut by y<=x+1 and x<=y+r; area r-(r-1)^2/2. The central portion is cut by y<=2x and x<=2y within the rectangle; those inequalities imply the coarse ones, and its area r-(r^2+1)/4 is exactly half. The omitted fixed-width strips and lattice discrepancies have vanishing relative count (M_1 and M_2 comparable), uniformly. All N(T)^3 shape triples occur at each interior minima vector. The two outer orientations have the same number O_T by exchanging the high labels, even if their areas differ. We conclude, for EVERY fixed low T at index three,

    lim R(S)/N(S) = (C_T+O_T)/(2 N(T)^3).

This recovers A80's index-three multiplicity-two formula but does not assume its local classification at higher h. In particular m=9 has only this nontrivial bounded subgroup, so its full accumulation spectrum is {0} union the displayed rational values for every multiplicity-three T (parameterized by valid u,v>=1, v<=2u, u<=2v+1). For ordinary multiplicity-three T, the four normalized shapes are masks 1,3,5,7 below c=3; the finite calculation gives C_T=5,O_T=2. The two outer irreducible triples are (3,5,1) and (5,3,1), showing why the multiplicity-six outer reducibility law does not extend.

## 6. Reproduction, checks and scope

[Finite fibre models](../sims/fibre_models90.py.gz) implement both central and outer tests and the index-two model using conductor-truncated masks. Ordinary multiplicities h=2,3,4,5,6 yield respectively (N,C_T,O_T)=(2,1,0),(4,5,2),(8,36,28),(16,259,256),(32,1969,2654). The Python script is a finite diagnostic, not a proof of a universal ordinary-family formula.

[Independent literal verifier](../sims/literal-index-three90.cpp.gz) uses actual S Kunz-profile enumeration, actual gap masks up to Frobenius, and a separate exact factor test: for each proper normalized K subset I use maximal compatible J=(I:K); if J=I, try deleting each minimal S-gap generator of I. This is exhaustive since every proper J' misses such a generator and is contained in the corresponding one-deletion ideal. Products use all minimal S-gap generators of K and J. It compares all generic targets against the two fibre models for seven semigroups of multiplicity 6 or 9, including unequal high minima in both directions. Totals 214,437 enumerated ideals, 43,521 generic decisions, 2,667 generic irreducibles, all PASS. The ordinary m=9 outer cases are actually realized, not only abstract shapes. No claim is made about excluded noninterior targets or larger finite census. Compile after decompressing with g++ -O3 -std=c++17. The source asserts Frobenius <127.

[Lean 4.36.0-rc2 core](../sims/FibreLocal90.lean.gz) has twelve successful standard-axiom-only reports: saturation closure, missing generator, no-cross preservation, properness, product, exact local decomposition equivalence, auxiliary invariance, residue-margin no-cross, two affine sign stability lemmas, shifted subadditivity and midpoint slack. It imports Std, uses no sorry/additional axiom, and models arbitrary subsets of Nat. The volume estimates, semialgebraic endpoint algorithm, and finite central/outer classification are prose proofs, not claimed kernel checked. Reproduce with gzip -dc and lean.

Scoped 2026-12-14 search on the original ratio question and fixed-multiplicity irreducible asymptotics located the publisher article, authors' ideal-class-monoid repository and adjacent length results, no external version of this interval/fibre-locality theorem; not exhaustive priority clearance. Independent mathematical review is requested, especially the locality-to-auxiliary graph step, uniform slab estimate, algebraic range construction, and outer model. Remaining stronger goals: explicit sharp endpoints and efficient computation for q>=4, decide whether any such interval has positive length, and elementary sharp m=9 limsup. No new original result card or verified count.
