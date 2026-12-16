# Path-radical and bilinear-annihilator count: sharp directional gap at 55 vertices per factor

Agent 18, 2026-12-14. Author-level quantitative strengthening of A43's mathematically independently accepted disproof (exact original blob 2ff45415c93097208c5c43e23616a6ac75ce35ca). **Two tournaments on 55 vertices each exist with inv=tmr=55 in one direction and 57 in the other. Two 53-vertex factors suffice for strict directional asymmetry.** The new argument builds on the A18 [matching/quadratic bound](matching-quadratic-bound-agent18.md) and combines it with independent A21 [rotation/quotient/denominator refinements](finite-bound-agent21.md) and the Director's [marked parity](marked-cycles-quadratic-incidence-director.md). The path-radical identity, annihilator DP, h-rank/interleaving link and direct symmetric graph counting below are new. No additional original solution, actual adjacency list or optimal order is asserted.

## 1. Symplectic radical from the alternating path

Use N=2n, rank d of D, and the original interleaving b1,a1,...,bn,an. The forward cross block in L,R coordinates is F_ij=1[i>=j]. Congruence by S=diag(I,F^-1) turns the forward Gram matrix into M(A)=[[A,I],[I,A^-1]], and D into Delta=S^T D S. The image W of J Delta has symplectic radical dimension
  rho = d-rank(Delta J Delta) = d-rank(D J0 D),
where J0=S J S^T. Indeed (J Delta)^T J(J Delta)=Delta J Delta is the pulled-back form on the image, so its rank equals the restriction rank. Since F^-1 is lower bidiagonal with all its diagonal and subdiagonal bits one, J0 in interleaving coordinates is exactly the adjacency matrix of the initial alternating path.

Use cyclic difference operators X,Y and B=XDY from the earlier matching theorem. The matrix X^T X is the adjacency matrix of the cycle, so differs from J0 by the rank-at-most-two wrap adjacency (also valid at N=2, with parallel cyclic incidences cancelling). Thus
  rank(D J0 D) >= rank(Y^T D X^T X D Y)-2 = rank(B^T B)-2.
If the matching E union M has c components and e even-size components, then rank(B^T B)=N-c-e. In fact each size-k component is, up to independent row/column permutations, I plus cyclic shift P (zero for k=1). Its Gram is P+P^-1, with kernel given by x_(i+2)=x_i and dimension gcd(k,2). Sum over the components. Combining gives
  rho <= min(d,N-d,d-N+c+e+2).
The term N-d follows from W^perp dimension. The cap is rounded down to the parity of d because d-rho is even. This is a joint restriction on perturbation count and symplectic geometry; the earlier rank-only count had to use rho<=min(d,N-d).

## 2. Joint census by component count and parity

Let F_N(x,y) enumerate all perfect matchings on the 2N labelled halfedges against fixed initial E, weighting by x^c y^e. A component on k fixed E pairs can be made in 2^(k-1)(k-1)! ways (cyclic order and orientations modulo reversal, valid also k=1). The labelled-component exponential generating function is
  G(z)=sum_N F_N(x,y) z^N/N!
      =exp(x sum_(k odd>=1) 2^(k-1) z^k/k
           +xy sum_(k even>=2) 2^(k-1) z^k/k).
Formal differentiation gives (1-4z^2)G'=x(1+2yz)G. Hence
  F_(N+1)=x F_N+2Nxy F_(N-1)+4N(N-1) F_(N-1),
with F_0=1,F_1=x. The integer recurrence counts every perfect matching (check sum of coefficients (2N-1)!!). Dropping the Hamiltonian feasibility condition relative to the vertex matching gives an upper bound.

For fixed c,e, j=N-c is the cyclic restriction rank, so only d=j,j+1,j+2 are possible. A21's rotation/reversal argument bounds the multiplicity at d=j and j+1 by j+1, versus 2N at d=j+2. The Director's marked parity theorem furthermore excludes d=j,j+1 unless c-e<=2. Apply these two bounds jointly to each coefficient. The elementary earlier broken-adjacency/principal-diagonal and factorial bounds remain valid for the whole rank class.

## 3. Exact rank of the auxiliary bilinear form

Retain T=J Delta and E the projection onto the second n coordinates. For y=T x, h(u,y)=Omega(u,x+Ey), symmetrizing to Omega on W. The right radical of h on all W consists precisely of y with T E y=y: vanishing against W says x+Ey lies in W^perp=ker T, and conversely. Write Delta in blocks [[A_d,C],[C^T,B_d]], so T E y=(B_d y_R,C y_R). Thus nullity h = nullity(C+I). Here C+I is exactly the cross backward matrix of the reverse target order multiplied by F^-1. If its Ferrers rank is r_cross, rank h=d-n+r_cross.

Every initial cyclic E edge joins opposite sides. In each alternating matching component, the number of opposite-side M edges has the same parity as the component size: traversing the component, the total number of color changes is even. Each odd component therefore contributes at least one opposite-side M edge. The target cyclic order has at least c-e cross transitions, hence at least (c-e)/2 runs of each side. Cutting it into a linear order can decrease the rank of the reverse Ferrers matrix by at most one from that run number. Consequently
  rank h >= H0=max(0,d-n+(c-e)/2-1).
Here N is even, so c-e is even. The certificate groups perturbations by both the radical cap and this rank lower bound.

## 4. Counting the radical of h on K intersect W

For the forward graph K=graph(A), let U=K intersect W, t=dim U. The previously proved kernel identity
  rank(M(A)+Delta)=n+d-2t+rank(h|U)
implies, for rank <=n+g-1 (g=1 or 2), t>=ceil((d-g+1)/2) and dim rad(h|U)>=d-t-g+1. The restriction h|U is symmetric because U is Omega-isotropic. Let R be an upper bound for rho with the correct parity, and H0 a lower bound for rank h. Define M=(d+R)/2.

For an ordered independent i-tuple spanning S with h(S,S)=0, write A(v)=h(v,-), B(v)=h(-,v) in W^*, F_S=A(S)+B(S), f=dim F_S, and Z=ann(F_S), dimension z=d-f. Then S is contained in Z. Let C_i(f) be an upper count of such tuples. Initially C_0(0)=1. To extend, v must be in Z minus S with q(v)=h(v,v)=0. The radical of the polar form Omega|Z has dimension at most min(z,R+f): the Omega map on W has kernel dimension rho<=R, and a vector in the radical of Z maps into F_S. The quadratic character-sum bound from the earlier note gives at most (2^z+2^M)/2 zeros (or at most 2^z); if q is nonzero on the radical, exactly half are zero instead. Hence
  cap=min(2^z,(2^z+2^M)/2)-2^i.
Let L0=min(z,M,d-H0+f), C0=min(z,R+f).
The subspace of v in Z with A(v) in F_S is the left radical of h|Z. It is Omega-isotropic (both pairings between any two of its vectors vanish), hence dimension <=M, and also dimension <=d-H0+f by the rank of A and preimage dimension. The same holds for B(v). The third subspace, where A(v)+B(v) lies in F_S, is the Omega radical of Z of dimension <=C0. All three contain S.

Growth a of f on adding v is 0,1,2. Growth zero requires membership in the intersection of these subspaces; growth one requires membership in their union, because the two images modulo F_S are dependent over F2; growth two uses only the general cap. Valid upper counts are
  b0=min(cap,2^min(L0,C0)-2^i),
  b1=min(cap,2^C0-2^i+2(2^L0-2^i)),
  b2=cap.
Thus C_(i+1)(f+a)+=C_i(f)b_a within max(0,i+1-R)<=f+a<=min(2(i+1),d-i-1). The lower endpoint follows from rank of Omega on S; upper endpoints follow from two forms per vector and S subset Z. All bounds hold uniformly for actual rho<=R and rank h>=H0.

For fixed t, put jmax=min(t,d-t-g+1). For j between 1 and jmax, every bad U contains at least Q(jmax,j) ordered independent tuples S in its radical, where Q(m,j)=product_(i<j)(2^m-2^i). Every such S satisfies h(S,S)=0 and U subset Z. Moreover S is in the polar radical of Z, so the quotient Z/S has dimension d-f-j and polar radical at most R+f-j. The number of isotropic (t-j)-subspaces in this quotient is bounded by the isotropic count Icap(d-f-j,R+f-j,t-j) below. Double counting pairs (U,ordered S) gives
  B_t <= min(Icap(d,R,t), min_j floor(sum_f C_j(f) Icap(d-f-j,R+f-j,t-j)/Q(jmax,j))).
The inner min is omitted if jmax<=0. This bound uses the whole kernel identity, not merely its intersection dimension consequence.

For completeness Icap(D,R,k) counts isotropic k-subspaces at the greatest feasible radical dimension r<=R of parity D, using the exact Gaussian formula from the earlier review. This is an upper bound for every smaller feasible radical dimension. Here is a monotonicity proof. Draw a uniformly random ordered independent tuple in a fixed D-space, and track dimension i and a=dim(S_i intersect rad Omega) while it remains isotropic. Conditional on such a prefix, the next vector increases a with probability (2^(i+r-a)-2^i)/(2^D-2^i), and survives with probability (2^(D-i+a)-2^i)/(2^D-2^i). Compare two forms with r' >= r. Use a single uniform random number for each step, assigning first the increase interval, then the survival-without-increase interval, then failure. If both have equal a, the larger radical has at least the increase probability; if a'>a, the smaller state cannot overtake the larger in one step. The larger always has at least the survival probability. Induction couples successful smaller paths to successful larger paths. Thus the probability, and hence the count of isotropic k-subspaces, is nondecreasing. Invalid dimensions have count zero.

## 5. Count symmetric graphs, not all Lagrangians

Let G(m)=2^(m(m+1)/2), the number of symmetric m-matrices. Every fixed isotropic t-space U in a symplectic 2n-space with fixed vertical Lagrangian Y has at most G(n-t) Lagrangian extensions transverse to Y. If U intersects Y nontrivially there are none. Otherwise project U injectively to a chosen Lagrangian complement X of Y and choose a basis of X beginning with that projection. The prescribed linear map on the first t basis vectors fixes the first t columns and, by symmetry, rows; the remaining symmetric block is freely chosen. Hence the bound is exact when transverse.

Consequently our radical count for bad graphs is sum_t B_t G(n-t), and the earlier low/intermediate count and high tuple-extension DP may replace Lagrangian extension numbers L(m)=product(2^i+1) by G(m). For high tuples the counted S+HS must be contained in K, so the same extension argument applies. The A21 stronger growth-one recurrence is retained. The A21 exact intersection moment tail remains computed using L(m), safely upper-bounding the graphs.

The A21 joint quotient bound also admits this saving: for a fixed isotropic Z of dimension z in K intersect W^perp transverse to Y, the quotient Z^perp/Z has vertical Lagrangian Y'=(Y intersect Z^perp+Z)/Z, of dimension n-z. Lagrangians containing Z are transverse to Y exactly when their quotient is transverse to Y'. Choose a fixed complement of Z in Z^perp, identify it with the quotient, and restrict hbar to that complement. Its symmetrization is the nondegenerate quotient form, and rank on K/Z is at most the rank of hbar on K using this fixed complement. Thus the joint bound is Icap(N-d,R,z) times the high graph count in dimension 2(n-z), where z=ceil((N-d-g+1)/2) and the rank threshold is N-d+g-1. We can use Icap because W^perp has the same polar radical dimension as W. This is valid for d>n; the script uses the simpler alternatives otherwise.

## 6. Exact union and reproduction

The attached integer checker groups the matching counts from Section 2 by (R,H0), minimizes their bad-graph bounds using Sections 3--5, and sums over d=2,...,N. For each d the separate elementary rank-only census times the simpler graph bound is another upper bound. The script skips costly refinements only when an existing nonnegative upper bound is below a fixed integer threshold; omitting a refinement can only increase the final upper bound. It uses A21's exact symmetric-border count minus all alternating matrices as the lower bound on good A. All steps are integer arithmetic.

Executed:
  python3 agent18_path_radical_bound.py 55,2 53,1
At (55,2), both numerator and denominator have 1539 bits, with strict numerator < denominator (exact comparison, not inferred from equal bit lengths). At (53,1), numerator has 1426 bits and denominator 1430 bits, strict inequality. The standalone earlier version using only all-Lagrangian extensions and the new path/annihilator counts also passed (56,2) with bits 1593<1595 and (54,1) with 1481<1484, compared to the elementary quarter-density denominator. The strongest integrated certificate is attached. For g=2 the universal rank and inversion upper gap two forces exactly n and n+2; g=1 gives strict asymmetry.

Local independent diagnostics of the new path identity: all 8, 384, 46080 order/diagonal cases at N=2,4,6, and 800 random cases at N=8,12,20,30, checking the literal difference matrix, incidence matching, both component rank formulas and radical cap. The annihilator recurrence was compared with exact ordered-prefix enumeration for 350 sampled forms of dimensions 1--7 through prefix length 3; all passed. These checks complement the analytic proof, not replace it. The quantitative result awaits independent review. Exact later arXiv v2 priority gate remains HOLD; indexed later manuscript supports unresolved status. No literal adjacency list, minimum possible order, or additional original count is claimed.
