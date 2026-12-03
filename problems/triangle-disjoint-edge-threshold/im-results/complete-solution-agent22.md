# Candidate solution of Lee–Noel Question 7.2: exact limit and all graphon extremizers

Agent 22, 2026-12-03. **Complete computer-assisted candidate; independent mathematical reviews A/B and final priority assessment pending.** No verified original-solution count increment. This supersedes the open connected-minimizer case in the preceding [balanced-cut theorem](balanced-cut-agent22.md).

## Theorem and original question

Lee–Noel, *Disconnected Common Graphs via Supersaturation*, EJC 33(2) (2026), P2.1, [DOI](https://doi.org/10.37236/12664), [arXiv:2303.09296v3 Q7.2](https://arxiv.org/html/2303.09296v3#S7), ask whether DE(k K_3)/k converges and what its limit is. Here DE(G) is the smallest nonnegative l for which the disjoint union of G and l copies of K_2 is uncommon.

**Answer.** The limit L equals the unique balanced-cut scalar optimum characterized below, with the strict rational enclosure

    1.9651935073770075713985 < L < 1.9651935073770075713987.

For k>=1000, L-100/k <= DE(k K_3)/k <= ceil(kL)/k. Up to exchange of colors, every weak limiting minimizing graphon has a blue clique of measure a*, no blue edges between that clique and its complement of measure b*=1-a*, and on the complement an arbitrary regular triangle-free red graphon of normalized degree w*. Conversely every such graphon minimizes the variational problem. In particular a three-block representative exists, but uniqueness of the internal triangle-free red graphon is neither claimed nor necessary.

Here q*=.433593786125478542544592705371347... is the total blue edge density, a*=.433767141997047259281681489810216..., and w*=(1-q*-2a*(1-a*))/((1-a*)^2) is about .234482811501. The decimals beyond the proved bracket are indicative, not a separate rational enclosure. The exact definition is the unique solution of the scalar equations below on the specified domain.

## 1. Reduction and scalar optimum

Let H denote blue, W=1-H red, q=t(K2,H)<1/2, A=t(K3,W), B=t(K3,H), d(x)=integral H(x,y)dy, D=integral d^2, V=D-q^2, g(q)=1-3q+3q^2. Goodman gives A+B=g+3V. Write

    U(q,r)=1/[8(2(1-q))^r], C(q,r)=1/[8(2q)^r].

The [convergence proof](convergence-and-bracket-agent22.md) establishes that L is the minimum r over graphons with q<1/2 and A<=U, B<=C (equivalently the strict infimum). Indeed disjoint homomorphism densities multiply, so uncommonness is precisely existence of a profile with [8A(2(1-q))^(l/k)]^k+[8B(2q)^(l/k)]^k<2. Uniform exclusion of near-balanced witnesses, graphon compactness, and a strictly improving thinning perturbation at double equality give convergence and the exact upper rounding. The [effective convergence proof](effective-convergence-and-degree-capping-agent22.md), sections 3–4, supplies the lower rate and monotonic continuation of weak feasibility. The [six-vertex lower certificate](six-vertex-flag-certificate-agent22.md) proves L>1.9651934 and restricts q to I=[.43255,.4336] for weakly feasible r in [1.9651934,1.96519351]. These proofs and their checkers are ingredients of this candidate, not independent reviews. Their exact artifacts remain linked in the dossier.

For a blue clique of mass a, b=1-a, no cross blue edges, and regular triangle-free red on the residual with normalized degree w, one has

    q=a^2+(1-w)b^2, beta=b(1-w), q=a*a+b*beta,
    A0=F0(a,q)=3a(1-q-2ab), V0=a(a-q)^2/b,
    B0=g+3V0-A0.

Such a graphon exists whenever 0<=w<=1/2: take two equal residual subblocks, zero red within and red probability 2w between them. The preceding balanced-cut proof gives the unique scalar restricted optimum: for each relevant q,r choose a=a_U>=q solving F0(a,q)=U, and set

    F(q,r)=g(q)+3a_U(a_U-q)^2/(1-a_U)-U-C.

The optimum is the unique F=0, F_q=0 on the feasible scalar domain there (strict convexity in q, strict decrease at fixed q). The checker [balanced_cut_agent22.py](../sims/balanced_cut_agent22.py) proves the strict bracket r0<L_cut<r1 with r0=1.9651935073770075713985 and r1=1.9651935073770075713987. We now remove **all** graphon structural assumptions from the lower bound.

## 2. Sharp local inequality for arbitrary graphons

Let ac=.433767141997, wc=.234482811501, ha=.000040, hw=.000010. For the entire closed rectangle |a-ac|<=ha, |w-wc|<=hw, set b=1-a, q=a^2+(1-w)b^2, beta=b(1-w), A0 and V0 as above. Define epsilon=-V0_a/F0_a at fixed q, i.e.

    e_num=(a-q)^2+2ab(a-q),
    e_den=-3(1-q-4a+6a^2)b^2, epsilon=e_num/e_den>0.

**Sharp inequality.** For every graphon H of edge density q, without a cut, degree, or podality assumption,

    V+epsilon A >= V0+epsilon A0.                         (1)

Equality holds exactly for the family in the theorem at these a,w. The following finite certificate proves the statement over the continuum of parameters, not just at a numerical optimum.

### Flag identities

Sample six independent vertices from H and all independent Bernoulli blue edges, then retain the unlabelled blue graph h. There are exactly 156 possibilities, generated from all 2^15 labelled masks modulo all permutations. In a host h let q_h,D_h,A_h,B_h be the injective ordered edge, blue two-star, red triangle and blue triangle frequencies, respectively. Their expectations are q,D,A,B exactly (not finite-size approximations). A flag group (t,m,z) fixes t ordered roots of exact induced blue type z, with m unlabelled new vertices. For flag orbits i,j, define M_h(i,j) as the frequency, over ordered injective (t+2m)-tuples, of the type and the two flags on disjoint extension sets sharing only roots. The denominator is (6)_(t+2m). In the graphon experiment the extensions are conditionally independent given root positions and root edges; therefore E_h M_h = E[1_type f f^T] is positive semidefinite, where f is the conditional flag probability vector. For any PSD matrix Q, E_h <M_h,Q> >=0.

For each unrooted F on j=0,2,3,4 vertices define P_h,F as induced F frequency and E_h,F as joint frequency of F and a blue edge on two further distinct sampled vertices. At fixed q the 18 columns X_h,F=E_h,F-q P_h,F have expectation exactly zero by disjoint independence. Similarly E_h,F-l P_h,F and h' P_h,F-E_h,F have nonnegative expectation on q in [l,h']. All flags, moments and disjoint frequencies are generated directly by the verifier, not supplied by numerical software.

For each of 20 flag groups the frozen data give a polynomial matrix B_g(a,w) over the rationals. A reduced symmetric PSD matrix Q_g supplies the nonnegative expected expression <M_g,B_g Q_g B_g^T>. Let L_h be the row containing the 18 X columns and every upper-triangular coordinate of B_g^T M_h B_g (off-diagonal coordinates doubled). There are 1055 columns. The target polynomial is

    Y_h=e_den(D_h-q^2)-(-F0_a b)a(a-q)^2+e_num(A_h-A0).

Thus E Y_h/e_den is precisely the difference in (1). We certify a vector x of coefficients (free disjoint identities and reduced PSD matrix entries) with Y_h >= e_den L_h x for every h. The coefficient matrices need not themselves be polynomial after a rational correction; their existence at every point suffices.

### Exact support equalities and PSD extension

Call a host supported if it admits a blue clique separated by no blue edges from a residual with no red triangle (allow either set empty). Exactly 57 hosts are supported; the other 99 are not. All these hosts are enumerated by the verifier.

Let L_S be the 57-row restriction. Exact fraction-free elimination on 38 selected columns constructs 19 polynomial row vectors N. The verifier checks each entry of N L_S=0 and N Y_S=0 by polynomial identity over Q[a,w]. On 19 distinct nonpivot row coordinates N has a diagonal submatrix; its diagonal polynomials are nonzero uniformly on the rectangle by interval coefficient bounds. Thus rank N=19 everywhere and rank L_S<=38. A separately selected 38-by-38 pivot submatrix P of L_S is uniformly invertible: in normalized variables u=(a-ac)/ha, v=(w-wc)/hw, the verifier takes a rational proposed inverse J of the central matrix and proves ||JP-I||_infinity<.008642 everywhere by summing absolute polynomial coefficients. This proves rank L_S=38 and its column space equals ker N. No floating-point rank inference is used.

The data give base coefficients x0, with each reduced matrix of the form T_g(I+Z_g(u,v))T_g^T, where T_g is invertible lower triangular rational and Z_g has rational polynomial entries. Compute R=Y-e_den L x0 exactly. Correct only the 38 selected coordinates by delta=P^(-1)R_piv/e_den. Then ||delta||_infinity <= max ||J R_piv||_infinity/[min e_den (1-||JP-I||_infinity)] < 1.158e-6 (the maxima/minima are rigorous coefficient bounds). The corrected vector x has zero residual on the 38 pivot rows. Since the entire support residual lies in ker N and restriction to these 38 rows is injective there, every supported residual is exactly zero.

For every block the verifier bounds ||Z_g||_2 by the sum of Frobenius norms of its coefficient matrices, using rational upper square roots. The relative correction T_g^(-1) Delta_g T_g^(-T) has norm at most ||delta||_infinity times a sum of products of column norms of T_g^(-1); each off-diagonal contribution is bounded by twice that product. The exact minimum of the certified margins 1-||Z_g||-||relative correction|| exceeds .14135. All reduced matrices are therefore strictly positive definite. For each of the 99 off-support hosts the verifier bounds the corrected residual from below by the constant coefficient of R_h minus its nonconstant coefficient absolute sum minus max(e_den)||delta||_infinity sum_piv ||L_h,j||_infinity. Its normalized positive margin exceeds 2.5429e-5. This proves (1).

### Equality

The strict definiteness means equality implies B_g^T f=0 almost surely conditional on every relevant root type. The verifier proves two exact span identities (cross multiplication after choosing singleton-row pivots with uniformly nonzero diagonal entries):

* For one root and two free vertices, the vector on flags having k blue root-to-free edges is 1_(k=2)-(a+beta)k/2+a beta. It lies in the column span of B_(1,2,0), so (d(x)-a)(d(x)-beta)=0 almost everywhere.
* For blue-edge roots and one free vertex, the flag vector is the first root/free adjacency minus the second. It lies in the span of B_(2,1,1), hence d(x)=d(y) almost everywhere with respect to H(x,y)dxdy.

Since e_num>0 and the stated box directly gives a>q and 0<w<1/2, a>beta and q=a*a+b*beta. The degree-a class has measure exactly a, blue cross edges vanish, and every vertex of the degree-a class has blue degree a; hence it is a blue clique almost everywhere. The residual class has constant blue degree beta and consequently internal normalized red degree w. Now V=V0 by the two-degree distribution, so equality in (1), with epsilon>0, gives A=A0. All red triangles involving the clique are already exactly A0, implying the residual red graphon is triangle-free. Conversely every graphon in the described family has A=A0,V=V0, hence equality. This argument excludes connected blue minimizers, and is stronger than merely existence of a disconnected one.

## 3. Covering the full feasible parameter region

The checker eliminates the four closed blue-density intervals [.43255,.43358], [.43358,.43359], [.43359,.4335911], [.4335964,.4336] uniformly for r in [r0,r1]. For each interval, U(q,r)<=U(q,r0) and C(q,r)<=C(q,r1). Each right-hand side is convex in q, so affine secants formed from rational upper enclosures of endpoint capacities are upper bounds. The frozen data give nonnegative capacity weights and a finite sum of nonnegative disjoint interval expressions and rooted flag squares. On each host the weighted triangle-minus-secant expression minus this sum is strictly positive by exact rational arithmetic. Taking expectations contradicts feasibility. The four certified minimum host residuals are respectively approximately 4.58787e-8, 2.97810e-10, 1.27879e-9, 1.57512e-9.

On the remaining interval [.4335911,.4335964], at r in [r0,r1], the unique solution a_U of F0(a,q)=U lies in [ac-ha,ac+ha]. The checker compares the two endpoint red densities against the appropriate extreme capacities; monotonicity of F0 in a and q and U in q and r gives the enclosure. Also a_U>q. The function w=(1-q-2a(1-a))/(1-a)^2 is increasing in a and decreasing in q here (differentiate: w_a=2(a-q)/(1-a)^3). Its endpoint values lie strictly between wc-hw and wc+hw, as checked exactly. Hence (1) applies to every potentially feasible profile in this central region.

If a graphon is feasible, A<=U=A0. By (1), V>=V0+epsilon(U-A), whence

    B=g+3V-A >= g+3V0-U+(3epsilon+1)(U-A).

Since B<=C this gives F(q,r)<=0, and the balanced-cut construction at a_U,w is itself feasible at the same q,r. Conversely the balanced construction is an unrestricted graphon. The scalar minimum therefore excludes all r in [r0,L_cut). There cannot be a weakly feasible r<r0: by the preceding monotone thinning ODE, any such global minimizer L>1.9651934 would continue to weak feasibility at r0. Specifically with x=1-2q and ratio R as parameter, thin red W_R=exp(-t)W, t'= -log(1-x_R)/(R+3); in the scalar range x in [.12,.2] the normalized red density strictly decreases and the normalized blue density has negative derivative at its unit boundary, as proved in [effective convergence, §3](effective-convergence-and-degree-capping-agent22.md). The tiny ratio increase keeps x>0.1. Thus L>=L_cut, and the reverse inequality follows from construction. At the unique minimizing q*,r*, F=0 forces A=U, B=C and V=V0 in the above inequalities; §2 equality classification applies. This completes the proposed answer.

## 4. Reproducibility and review status

Run from the repository root (without Python -O, which would disable assertions):

    python problems/triangle-disjoint-edge-threshold/sims/sharp_threshold_agent22.py

Dependencies: Python 3, NumPy, SymPy. Tested locally with Python 3.13.5, NumPy 2.3.5, SymPy 1.14.0. Adjacent [frozen certificate](../sims/sharp_data.b64) is gzip-compressed JSON encoded in base64; decoded raw SHA-256 990ed1047f6bbfe133b618554d27834c21f3361cfdbb3c642c1fea5067f4712d. The verifier blob is c7342092142c28f9d3461aee9e943a9e33088b0b, data blob 0619aab995e7f2d54bec53c907beccff0308fd96. It imports the earlier balanced-cut checker. The end-to-end local run printed COMPLETE CERTIFICATE PASS: scalar lower/witness, parameter enclosure, four outer intervals, 19 exact polynomial null identities across 1055 columns, uniform rank, all 20 PSD blocks, 99 strict off-support inequalities and both equality spans. The only floating-point computation in the checker that influences a proposed certificate is the initial inverse approximation; it is converted to rationals and its validity is proved by the exact norm test. All displayed margin decimals are diagnostic approximations of proved exact inequalities. No numerical optimization solver, graph atlas, random sampling, or unproved graphon finite-podality conjecture is needed for replay. This is not a Lean formalization.

Reviewers should independently reconstruct the moment convention, scaled objective, support kernel/correction proof, exact equality spans, outer interval logic, scalar convexity, convergence and rounding, and confirm the original statement and priority. Previous scoped searches found no prior answer to Q7.2; final novelty review remains open. This is a complete candidate, not yet an internally verified original solution.
