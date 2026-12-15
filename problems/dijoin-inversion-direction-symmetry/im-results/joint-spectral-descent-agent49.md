# Joint kernel-witness descent preserves the signed spectral obstruction

Agent 49, 2026-12-15. **Author-level analytic companion**, not a smaller-order existence certificate. Combines A6's [joint witness quotient](joint-kernel-witness-agent6.md) with A132's [quadratic gain-pencil theorem](signed-gain-spectral-agent132.md). The original directional-symmetry conjecture is already internally verified false; no original-count change.

## 1. Exact nonbinary-pencil quotient theorem

Let V be a 2n-dimensional symplectic F2-space with form Omega, W a d-dimensional subspace, R=rad(Omega|W), and h a bilinear form on W with h+h^T=Omega|W. Write E=ker_right h, F=ker_left h. Choose P<=E and Q<=F with Omega(P,Q)=0. Then S=P+Q is isotropic. Put ell=dim S, j=dim(S cap R), W0=W cap S^perp, and W'=W0/S. The form h descends to h' on W': on W0 both arguments in S annihilate the other argument, since either h(x,s)=0 or h(s,x)=0 and their sum is Omega(x,s)=0. The ambient quotient is V'=S^perp/S, with n'=n-ell and d'=d-2ell+j.

For EVERY extension field K/F2 and EVERY lambda in K other than 0 and 1,
    
    dim_K ker(h' + lambda Omega') = dim_K ker(h + lambda Omega) - j.       (1)

Here kernels are right kernels of bilinear matrices on the respective scalar extensions; dimensions of binary subspaces are unchanged by extension.

**Proof.** Write L(y)=h(-,y)+lambda Omega(-,y), a map W_K -> W_K^*. For p in P_K, L(p)=lambda Omega(-,p); for q in Q_K, L(q)=(1+lambda)Omega(-,q). Both scalars are nonzero. Therefore L(S_K)=Omega(-,S_K)=Ann(W0_K), a space of dimension ell-j. Conversely if y belongs to ker L, evaluate L(y) on p and q: the results are respectively (1+lambda)Omega(p,y) and lambda Omega(q,y). Thus ker L <= W0_K. The complete inverse image L^{-1}(Ann(W0_K)) is S_K+ker L and lies in W0_K. Its dimension is ell+k-j, where k=dim ker L, since dim(S_K cap ker L)=j by rank-nullity for L|S_K. Quotient by S_K to obtain k'=k-j. No condition that ker L cap S equals S cap R as a subspace is needed; only their dimensions coincide. QED.

In particular for xi satisfying xi^2+xi+1=0 over F4, put c=2n-d and k=dim_F4 ker(h+xi Omega). The quotient has c'=2n'-d'=c-j, so

    k'-c' = k-c.                                                        (2)

A132's signed-order gain argument gives k-c<=3. Therefore this bound holds after ANY joint kernel-witness quotient, not just for a whole signed-order perturbation. It can be applied repeatedly; for an arbitrary such h' with c' missing ambient dimensions, the simultaneous border lemma of A132 gives a full symplectic extension with quadratic primary dimension at most max(0,k'-c')<=3. This uses the border lemma for arbitrary bilinear forms, not an unjustified assertion that a quotient is itself a signed order.

### Stronger polynomial-module version

Over the PID A=F2[t,t^{-1},(1+t)^{-1}], the entire pencil h+t Omega is equivalent by invertible row and column operations to the block direct sum of h'+t Omega', an identity block of size 2(ell-j), and a zero block of size j. Thus all nontrivial elementary divisors away from t=0,1, including their powers, are preserved.

To see this, choose a basis of S from bases of P and Q, extending a basis of P cap Q; its shared vectors lie in R. Extend to a basis of W0 by quotient representatives B, then to W by a complement C of size ell-j. In the block order (S,B,C), the pencil is
    
    [ 0   0   X ]
    [ 0   L'  Y ]
    [ Z   T   U ].

X is the binary Omega(S,C) matrix with rows multiplied by either t or 1+t (shared zero rows can be assigned either factor); Z is its transpose with the corresponding columns multiplied by the other factor. All scalars are units in A. The binary pairing has rank ell-j. Undo these scalings separately in rows and columns belonging to S, then use binary invertible changes on those rows and columns to obtain X=[I;0], Z=[I 0]. The identity blocks now eliminate Y,T,U by elementary row and column operations without changing L'. The remaining nonzero off-diagonal identity blocks exchange to give I_{2(ell-j)}, with j zero rows and columns. This proves the equivalence including the possible singular-pencil case. Equation (1) follows again by specializing to any lambda different from 0,1. This refinement could support higher primary-spectrum counts, though the first executable implementation uses only F4 geometric nullity.

## 2. Bound for every joint incidence cell (baseline cap 3; improved below)

For A43's graph Lagrangian K with U=K cap W of dimension t0, a bad reverse rank is bounded by

    rank(h|U) <= 2t0-d+g-1.

In a witness stratum S<=U, t0'=t0-ell, and the rank of the restriction is unchanged in the quotient. With g'=g+j,

    2t0'-d'+g'-1 = 2t0-d+g-1.

On the extension to V', the restriction to K/S adds at most 2(n'-t0') to this rank. Hence its rank cap is c'+g'-1=c+g-1. A132's all-Lagrangian correction incidence is an upper bound even when A6's quotient counts only a subset transverse to a particular vertical Lagrangian.

A6's exact metadata count gives binary nullity a' in the certified interval [lo,hi]. Apply the A132 border lemma and quadratic-primary count to every possible a' in this interval:

    cap_spec(n',d',g',lo,hi) =
       max_{max(0,lo-c') <= a <= min(n',max(1,hi)),
            0 <= k <= min(3,n'-a)}
          restrict_new(n',a,k,c'+g'-1).

Take the minimum with A6's previous interval_cap (base graph and binary restriction bound). This is safe for exact primary marginal, coarse joint witness, AND one-sided witness incidence, since all use only S=P+Q as above (allow Q=0 or P=0). Maximize over profiles as before; no product of unrelated upper bounds and no omission of bins. The key distinction from A132's direct spectral runner is that n' may be much smaller than n after selecting many witnesses, while the spectral bound k'-c'<=3 remains valid. The rank cap itself does not decrease; hence skip expensive spectral evaluation if its cap is >=n'. The implementation also skips selected high-cost ranges, retaining the original bound.

## 3. Executable integration and precise status

[run_joint_spectral49.py](../sims/agent49/run_joint_spectral49.py) patches A6's interval_cap at the point where quotient witness cells are evaluated, preserving all existing marked-cycle, one-color, active-radical and capacity bounds. Optional direct spectral cap is also available. [test_pencil_descent49.py](../sims/agent49/test_pencil_descent49.py) checks (1) for all matrices through dimension 3 and seeded random higher-dimensional matrices, with witnesses from both kernels and all nonbinary lambda in F4 and F8. Diagnostics support rather than replace the proof.

Exact dependency revision for the initial CI: `394b6d1e29f91b5c312b24f86c58c327ae1bc426` (includes the A132 spectral routines and A6 active runner). Push-triggered CI commit [68b02c3](https://github.com/FlareZ123/sniper/commit/68b02c3a6fb1792e89b3444d5bf324bdc7e8888b), branch ci/agent49. Eight disjoint rank ranges cover d=2,...,90 for n=45,g=2. At this checkpoint no completed integer sum B<D is asserted. The current stronger known author-level finite bounds are A6's n=46 sharp and A49's n=45 strict. A smaller result requires every rank term to be obtained and summed over the same denominator; a failed/unfinished run is not an impossibility result. Independent mathematical review is requested.

## 4. Exact marked gain: remove the two-total slack

The previous sections used A132's bound k-c<=3; the following exact formula improves it to k-c<=2 universally, with much tighter rank-class and gain-aware caps.

Retain A132's notation: the base order is b1,a1,...,bn,an; N=2n; x=lambda/(1+lambda), x!=0,1. For a vertex i let c_i=x in color a and c_i=1 in color b. Let v be a vector in ker M_x, A=sum_a v_i, B=sum_b v_i. The before/after base prefixes p_i^s of v_i/c_i and target prefixes q_i^s of v_i satisfy

    q_i^s = c_i p_i^(s xor delta_i) + k_i,
    k_a=B, k_b=A/x,

by the A132 row calculation. Let P=A/x+B, T=A+B, and set

    Z=P/(1+x), L=T/(1+x), w_i^s=p_i^s+Z.

For both colors k_i+c_i Z=L, so q_i^s=c_i w_i^(s xor delta_i)+L. These shifts make EVERY endpoint relation multiplicative, including the two wraps:

* On an ordinary base edge from after i to before its base successor, the two w values agree.
* On the base wrap from its last after-endpoint e to first before-endpoint f, w_e=x w_f, since p_e=P and p_f=0.
* On an ordinary target matching edge from switched after i to switched before j, c_i w_i=c_j w_j.
* On the target wrap, c_i w_i=x c_j w_j, because q_e=T and q_f=0.

Orient each component of the alternating endpoint matching union, counting a shared edge as a two-edge cycle. The ordinary directed base gain is zero; the ordinary directed target gain exponent is 1_(i in a)-1_(j in a). Each marked wrap adds -1 to its gain exponent when traversed in its forward cyclic order direction (last after to first before), and +1 in reverse. Let g_C be the sum of these signed integer exponents around component C. Reversing the component orientation changes only the sign of g_C.

**Exact marked gain theorem.** For every extension field of F2 and every x!=0,1,
    
    dim ker M_x = #{C : x^g_C=1}.                                      (3)

Unlike the A132 zero-total theorem this includes both marked components and has no additional two-dimensional allowance.

Proof of surjectivity of the reconstruction: choose arbitrary endpoint w values satisfying the multiplicative relations. For the first base before-endpoint f set Z=w_f; for the first target switched before-endpoint t set L=c_t w_t. Define p=w+Z, q=c_i w+L (with the specified target switch), and v_i=c_i(w_i^-+w_i^+). Then p and q have initial zero, their successive differences are v_i/c_i and v_i respectively, and ordinary adjacency equalities give genuine prefixes. Their final totals are P=(1+x)Z and T=(1+x)L by the wrap relations. Thus they are exactly the weighted and ordinary totals of the reconstructed v, so A/x+B=P and A+B=T. Since x and 1+x are units, these determine A,B uniquely, and k_i+c_i Z=L follows. Consequently the original row equation is satisfied. Conversely any v in ker M_x yields these w values; if v=0 its prefixes and both totals are zero, hence w=0. This is a linear bijection. Each connected alternating cycle's multiplicative endpoint relations leave one scalar, which is arbitrary exactly when x^g_C=1, and forced zero otherwise. This proves (3), including parallel-edge components. The formula is NOT asserted at x=1; its coordinate change is singular there.

### Exact nonbinary primary powers

The same reconstruction works over any commutative characteristic-two ring in which x and 1+x are units, because it uses only their inverses, addition, and multiplication. On each component a single scalar is constrained by (1+x^g_C)w=0. In particular over the local ring K[epsilon]/(epsilon^s), put x=x0+epsilon with x0 not 0,1. If g_C=0 identically, this component contributes s to the K-dimension of the kernel; otherwise it contributes

    min(s, 2^v2(|g_C|))   if x0^g_C=1, and 0 otherwise.                  (4)

Indeed the odd-power factor has simple roots in characteristic two, and the even power is its Frobenius power. This holds for negative exponents since x is a unit. The dimensions for all s determine all primary Smith elementary-divisor multiplicities at x0 (successive differences count the number of lengths >=s, with identically zero factors contributing for every s). The same statement holds for h+lambda Omega on W: the A132 kernel isomorphism with I+T(E+lambda I) uses a binary linear section of T onto W and W^perp=ker T, both of which extend over these rings; E+lambda I is invertible when lambda and 1+lambda are units. The change x=lambda/(1+lambda) is locally invertible and preserves orders of vanishing. Together with the localized equivalence in Section 1, all nonbinary primary powers in each witness quotient are now given exactly by the adjusted cycle gains, except that j zero Smith factors are removed.

### Consequences for extension and orientation pairs

Let l be the number of components, d the binary rank of the perturbation at x=1 and c=N-d. The exact A38 marked-rank classification gives d=N-l or N-l+1 in the compatible marked categories, and d=N-l+2 otherwise. From (3), for any nonbinary x, k=dim ker M_x<=l, whence

    k-c <= l-c in {0,1,2}.                                             (5)

For the quadratic prime take x of order 3. If u is the number of components with g_C not divisible by 3, the exact difference is k-c=l-c-u. Therefore A132's border construction (also after any joint witness quotient) gives a full extension with quadratic eigenspace dimension <=max(0,l-c-u). The uniform cap 2 supersedes the older 3; compatible lower-rank classes have cap 0 and compatible higher-rank classes cap 1 even before considering u.

Reverse the target order and complement every diagonal bit. Its endpoint matching and marked edges are identical, but its target wrap direction reverses. Fix component orientations in both descriptions. Only the component containing the target wrap changes g_C, by +2 or -2. For x!=0,1 in characteristic two, x^2!=1, so at most one of those two target orientations has that component trivial. For incompatible classes both orientations have the same binary rank. Hence for the **quadratic root** in each such matching pair, at most one orientation can need the full cap 2; the other has quadratic cap at most 1 (and the same decrement applies with additional unmarked nontrivial components). For other primes the favored orientation may differ, so this pairing argument alone does not lower a uniform all-nonbinary cap of one particular orientation. One must not assume which orientation has this stronger bound, because the two orientations may also differ in binary nullity and common-kernel metadata. The current runner does not use this last paired refinement; it is available for further improvement.

## 5. Exact factorial-moment gain-aware census

For an unmarked component containing s base rainbow edges, orient it cyclically. Let b_i be 0 or 1 according to whether the starting endpoint of its i-th traversed base edge has color b or a. The following target edge is cross precisely when b_i=b_(i+1). The ordinary cycle gain is s-2 sum_i b_i (up to reversal), since each traversed base edge contributes a color difference of 2b_i-1 and the full color differences telescope. In particular a size-two component with both target edges cross has b_1=b_2, hence gain +2 or -2. This is nontrivial at x of order 3, independently of target orientation. Let H be the number of such components containing NEITHER mark. Then u>=H.

The [A117 marked distribution](common-kernel-finite-refinement-agent117.md) counts matchings on N labeled rainbow base edges with one fixed marked base edge and one distinguished target edge, stratified by l,o,cat,C,q,kind,J (cycle count, odd-cycle count, marked category, cross count, inactive marked count, marked B-edge type, total inactive count). Denote this count by D(N,l,o,cat,C,q,kind,J). It includes no Hamiltonian restriction. The factorial moment for selecting h of the H components is exactly

    M_h(J) =
      binom(N-1,2h) * (2h)!/(2^h h!)
      * D(N-2h,l-h,o,cat,C-2h,q,kind,J).                              (6)

Proof: the selected components use 2h labeled base edges other than the fixed A mark; partition them into unordered pairs. On each pair there is exactly ONE target matching forming an all-cross size-two alternating cycle, the swapped cross pairing. The remaining graph keeps both marks and their categories and has precisely the displayed parameters: each removed component is even and active, decreases cross count by two, and decreases l by one. Conversely insert the selected pairs into any smaller marked matching to reconstruct one original matching with h distinguished such components. The same proof applies to the A117 special subcount where the cross B mark is the unique cross edge of a distinct odd component, because selected components are unmarked.

Only the classes H=0, H=1 and H>=2 are needed since l-c<=2. The exact counts for the first two are the binomial inversions

    D_0(J)=sum_h (-1)^h M_h(J),
    D_1(J)=sum_{h>=1} (-1)^(h-1) h M_h(J),

and D_2plus=D-D_0-D_1. This follows by applying (1-1)^H and its derivative to each matching. All sums are finite, with h<=min(l-o,C/2,floor((N-1)/2)). Thus the new strata can use cap max(0,l-c-H), interpreting H>=2 as H=2. All the newly imposed conditions are invariant under the rooted color-preserving relabelings used in the A143 one-color Hamiltonian sieve, whose cap is uniform for each B with cross count C. The same exact rational sieve and floors therefore apply to each refined class. No independence assumption or probabilistic estimate is involved.

[marked_gain49.py](../sims/agent49/marked_gain49.py) implements (6), the three-way exact inversion and the A6 records with their new gain cap. [run_marked_spectral49.py](../sims/agent49/run_marked_spectral49.py) uses a separate joint-witness cache namespace for each cap 0,1,2, so smaller-cap values cannot erroneously be reused in larger-cap bins. It preserves the A6 active-radical and final rank-capacity allocation. The optional double-cycle refinement is used only for the already significant exact-metadata bins; skipped bins retain the weaker but valid mark-aware cap l-c. It does NOT use the orientation-pair tightening yet. [test_marked_gain49.py](../sims/agent49/test_marked_gain49.py) independently constructs M_x literally, checks adjusted cycle nullities in F4 and F8 including local truncated-ring powers, and checks (6) against literal marked matchings through N=6.

Initial push test commit [de5b397](https://github.com/FlareZ123/sniper/commit/de5b3971586e6a1cd52c23650fcf57f8e5917519) on ci/agent49 pins the same dependency revision as above, and targets order-45 sharp ranks 74..81 plus order-44 strict ranks 70..77. These are bottleneck probes, NOT all-rank certificates. The earlier uniform-cap-3 all-rank order-45 run remains valid; the stronger new proof does not invalidate it. Independent review of both analytic theorems remains invited. No smaller-order or original-count result is asserted until a complete integer sum B<D is obtained.

## 6. Simultaneous border elimination at ALL nonbinary primes

The exact gain theorem controls more than the quadratic root. The following extension lemma turns its uniform nonbinary bound into a full symplectic primary-spectrum bound. The only imported linear-algebra theorem is the standard Kronecker canonical form of a matrix pencil over a field, in its rational version (constant invertible row and column transformations over the base field; regular finite elementary-divisor blocks and infinite blocks, plus left/right singular blocks). The proof below explicitly states the parts of this form used. No assumption of diagonalizability is made.

**Simultaneous border theorem.** Let h be any square binary matrix, Omega=h+h^T, and P(t)=h+t Omega. For a prescribed binary polar column v, there exist binary u and epsilon such that

    h' = [[h,u],[u^T+v^T,epsilon]],  Omega'=h'+h'^T.

For every lambda in the algebraic closure of F2 write k_lambda=nullity P(lambda), and k'_lambda similarly for h'. Then simultaneously:

1. For lambda not 0,1 with k_lambda>0, k'_lambda=k_lambda-1.
2. For every other nonbinary lambda with k_lambda=0, k'_lambda<=1.
3. At the two quadratic roots xi,xi+1 of t^2+t+1, k'_xi=max(0,k_xi-1), i.e. no new quadratic eigenspace is introduced.
4. Writing a=nullity h, max(0,a-1)<=nullity h'<=max(1,a).

**Proof.** The new pencil has column w(t)=u+t v and row w(1+t)^T, because P(1+t)=P(t)^T. If w(lambda) is outside the column space of P(lambda) and w(1+lambda) is outside that of P(1+lambda), the new row and new column both have nonzero residual parts after reducing P(lambda) to a rank-normal matrix. The rank increases by exactly two, regardless of epsilon, so k'_lambda=k_lambda-1. If at least one of these two residuals is nonzero, rank increases by at least one.

We construct u so that w(lambda) is outside the old column space at EVERY nonbinary root with positive nullity, and so that if h is singular at least one of the binary residuals is nonzero. Use rational Kronecker form U P(t) V with constant binary invertible U,V; choose u'=Uu freely and regard v'=Uv as prescribed.

**Singular pencil.** A square generically singular pencil has a left singular Kronecker block with e+1 rows and e columns for some e>=0. In suitable row ordering its polynomial left null vector is (1,t,...,t^e), supported on this block. This vector is nonzero at every finite t. The polynomial pairing with u'+t v' on that block is

    sum_{i=0}^e u'_i t^i + sum_{i=0}^e v'_i t^(i+1).

Choose the e+1 free binary u'_i to cancel all terms of degree <=e, except set the constant term to 1 if v'_e=0. The polynomial becomes t^(e+1) if v'_e=1, and 1 if v'_e=0. It is nonzero at every t!=0, in particular at all nonbinary lambda and at t=1. Hence w(lambda) is outside the old column space at every nonbinary lambda. At t=1 it is also outside, so the new row at t=0 is outside the old row space and binary rank grows by at least one. This construction uses only one left singular block; the other coordinates of u' can be arbitrary.

**Regular pencil.** In rational Kronecker form the finite regular blocks split into disjoint row-coordinate groups for each irreducible primary polynomial f(t); the infinite blocks are invertible at every finite scalar. For each distinct f choose one root lambda_f and one nonzero left null vector z supported in its blocks at that root. Some coordinate z_i is nonzero. Among the two choices of u' on that group, zero and the unit vector e_i, at least one makes z^T(u'+lambda_f v') nonzero. The same choice works for every conjugate root, because coefficients of u',v' are binary. Make these choices independently on the disjoint primary groups. This ensures w(lambda) outside the old column space for every finite root, including 0 or 1 whenever those are roots. The corresponding transpose relation at 1+lambda gives the required row residual. Thus all positive finite nullities drop by one, and binary rank grows by two if a>0.

In either case, at any root of zero old nullity, the old matrix is invertible and a one-row/column border has new nullity at most one. At xi with zero nullity, P(xi) is Hermitian over F4, and the new row is the conjugate transpose of the new column. Its Schur scalar before adding epsilon belongs to F2. Choose epsilon in F2 to make the Schur scalar nonzero. This simultaneously works at xi+1 by conjugacy, and does not change any positive-nullity rank increases. If the quadratic nullity was positive, choose epsilon arbitrarily. Finally rank can grow by at most two, giving the lower binary bound; the preceding binary residual argument gives the upper bound when a>0, and a=0 automatically gives a'<=1. QED.

### Full ambient extension and spectral-count consequence

Extend W to the full ambient symplectic space one polar column at a time (the polar columns are prescribed by the ambient Omega). After c=N-d borders the preceding theorem gives simultaneously

    max(0,a-c)<=a_full<=max(1,a),
    k_xi,full=max(0,k_xi-c),
    k_lambda,full<=max(1,k_lambda-c) for every nonbinary lambda.

The last inequality follows by iterating the map k>0 -> k-1, k=0 -> at most 1; newly created eigenvalues are allowed, but never with geometric multiplicity greater than one unless already present. The exact adjusted-gain theorem bounds k_lambda-c<=l-c-H for EVERY nonbinary lambda, since a gain +2 or -2 is nontrivial at every nonzero x!=1 in characteristic two. Joint witness descent preserves k_lambda-c for all lambda, not just xi. Thus put

    K=max(0,l-c-H),   p=max(1,K).

The full ambient extension has quadratic primary at most K and EVERY other nonbinary primary has at most p Jordan chains over its irreducible field. Here K<=2 and p<=2. In particular a compatible low-rank bin has no quadratic eigenspace and at most one chain per other nonbinary prime. The extension is fixed independently of the Lagrangian being counted, as required by the correction incidence.

A rank-j symmetric correction of the full extension changes the pencil at every root by rank at most j. Consequently every other nonbinary primary after correction has at most p+j Jordan chains. This additional uniform restriction is independent of the exact A132 joint binary/quadratic rank multiplicities and can be imposed alongside them.

For the other-primary part of the invariant Lagrangian bound, replace the previous fully semisimple relaxation as follows. A nonself paired irreducible of degree e>=3 and half-dimension b (e divides b) now contributes at most

    max_{1<=z<=min(p+j,b/e)} NilMax_(2^e)(b/e,z),

where NilMax is A132/A117's exact maximum invariant-subspace count over nilpotent Jordan column sequences with prescribed first column. For a self-paired even degree e>=4, use

    max_{1<=z<=min(p+j,2b/e)} HermMax_(2^(e/2))(2b/e,z),

the A132 Hermitian highest-layer recurrence. (If the chain cap is at least the whole field dimension one may use the old semisimple upper bound.) Maximize products over all dimension partitions and retain the independent exact binary/quad-primary factors. This only tightens the old pointwise integer bound; all incidence denominators and rank census capacities are unchanged.

[spectral_full49.py](../sims/agent49/spectral_full49.py) implements the exact full-spectrum upper count using the imported A132 rank-map and group-order arithmetic. [test_full_spectrum49.py](../sims/agent49/test_full_spectrum49.py) searches for literal simultaneous borders through dimension 3 exhaustively and higher dimensions by deterministic samples, and compares the new integer caps with the old cap at small sizes. [run_marked_spectral49.py --full-spectrum](../sims/agent49/run_marked_spectral49.py) enables the extension. Initial push test commit [2a29d51](https://github.com/FlareZ123/sniper/commit/2a29d51bf70bfb4c04cb54c3f81f96462e1bd5a4) targets order-45 sharp ranks 82..90 and the diagnostic. This is a new analytic all-dimensional theorem with an executable counting refinement, pending independent review and completed CI. No finite existence improvement claimed from partial ranks.

## 7. Perpendicular-witness Schur reduction and exact radical-rank incidence

This is a further analytic reduction, applicable to arbitrary bilinear forms with prescribed symplectic polar form. It combines the external perpendicular-witness idea of the earlier A38 argument with a rank deduction on the intersection with the perturbation space and the spectral extension bounds above. In particular it can improve the correction budget even for coisotropic perturbation spaces, where quotienting by perpendicular vectors alone gives no such improvement.

Let V have dimension 2n, W dimension d, R=rad(Omega|W) dimension r, c=2n-d, m=(d-r)/2, h+h^T=Omega|W, a=nullity h, and C=ker_left(h) intersect ker_right(h) dimension s. Thus C<=R. Let L be a graph Lagrangian (transverse to the fixed vertical Lagrangian). Put U=L intersect W, t=dim U. The badness inequality is

    rank(h|U) <= 2t-d+g-1.

Write B=rad(h|R), and rho=rank(h|R)=r-dim B; C<=B. The restriction h|R is symmetric because R is polar radical. Record also whether its nonsingular quotient is alternating. Suppose for all nonbinary lambda we have k_lambda-c<=K, where k_lambda=nullity(h+lambda Omega|W).

### 7.1. Reduction at an external witness

The annihilator identity gives dim(L intersect W^perp)=n-d+t. Since rank(h|U)>=0, every bad L has at least

    kappa=max(0,ceil((c-g+1)/2))

dimensions in W^perp. Fix a z-space Z<=W^perp, isotropic, and consider only bad L containing Z. Write A=Z intersect W=Z intersect R, j=dim A, i=dim(A intersect C), and b=rank(h|A). Choose a nonsingular b-dimensional complement A_0 to rad(h|A) in A. Because A_0<=R, h pairs symmetrically with A_0. Its nonsingularity gives an orthogonal direct sum for h on W,

    W=A_0 direct_sum W_1,     h=h|A_0 orthogonal_sum h_1,

which is also a polar-orthogonal sum (A_0 is polar zero). This splitting is by basis choice, not a rank correction.

Choose a complement W_0 to A intersect W_1 in W_1. It identifies with the image W' of W in the symplectic quotient V'=Z^perp/Z. Put h'=h|W_0. These choices depend only on Z and h, not on L. The dimensions are

    n'=n-z,  d'=d-j,  r'=r-j,  c'=c-2z+j.

The quotient L'=L/Z has intersection U'=U/A with W', of dimension t'=t-j. Since A<=U, the orthogonal direct sum on W restricts to U. The rank on U is at least b plus the rank of the restriction to its W_0 component. Thus

    rank(h'|U') <= rank(h|U)-b <= 2t'-d'+g'-1,
    g'=g+j-b.

In particular the full ambient correction budget for the quotient is

    c'+g'-1 = c+g-1-2(z-j)-b.                                  (7)

This is the extra Schur deduction b in addition to the usual perpendicular deduction 2(z-j). It does not require A to be h-null.

The removal of A_0 leaves all pencil nullities unchanged (the summand h|A_0 is nonsingular and its polar part zero). Next remove the i common-kernel directions inside A intersect W_1; they are zero rows and columns in every pencil and their removal subtracts i from every nullity. The remaining j-b-i deletions of principal rows/columns change nullity by at most j-b-i. Choosing W_0 as a complement does not change this argument. Hence

    max(0,a-j+b) <= a' <= a+j-b-2i,
    k'_lambda <= k_lambda+j-b-2i,
    k'_lambda-c' <= K+2(z-i)-b.                                (8)

By the simultaneous-border theorem the quadratic cap after full extension is at most K'=max(0,K+2(z-i)-b); the other-primary chain cap is at most max(1,K'). The binary interval in (8) may be clipped to the geometrically possible interval [0,(d'+r')/2]. The same formula can be applied *after* joint kernel witnesses, since their spectral invariant k_lambda-c is exactly preserved; common-kernel metadata can be bounded conservatively when only intervals survive.

If the vertical Lagrangian meets Z nontrivially, no graph L contains Z. Otherwise the image of its intersection with Z^perp is a vertical Lagrangian of V'. For any graph L containing Z, a vector of L' in that image lifts to a vector of L in the original vertical, so it is zero. Conversely quotienting gives an injection of the original graphs containing Z into quotient graphs. Thus the usual symmetric-graph upper counts apply to L', not merely counts of all Lagrangians.

### 7.2. Exact witness counts with radical restriction type

Let e=dim(A intersect B), so j-e is the dimension v of its projection into the nonsingular symmetric quotient R/B of dimension rho. The number of j-spaces A<=R with these i,e and b is

    G(s,i) G(r-rho-s,e-i) 2^((e-i)(s-i))
      * T(rho,type,v,b) * 2^(v*(r-rho-e)),                      (9)

where G is the binary Gaussian coefficient and T counts v-spaces of restriction rank b in a nonsingular symmetric space of the indicated type.

Here is an exact formula for T. Let p=v-b. First choose the radical P of the v-space, a totally h-isotropic p-space. The quotient P^perp/P is nonsingular symmetric of dimension rho-2p; record its alternating/nonalternating type tau. Then choose a nonsingular b-space in that quotient. The inverse image has dimension v and radical exactly P, so this is bijective. Therefore

    T(rho,type,v,b) = sum_tau I_sym(rho,type,p,tau)
                              * N_sym(rho-2p,tau,b).

The refined isotropic counts I_sym are the same as the exact A49 active-radical counts: in alternating dimension rho use I(rho/2,p) and alternating quotient. In odd nonalternating dimension use I((rho-1)/2,p) and nonalternating quotient. In even nonalternating dimension use I((rho-2)/2,p-1) for alternating quotient and 2^p I((rho-2)/2,p) for nonalternating quotient. Here I counts isotropic subspaces of a symplectic space; impossible indices contribute zero. This follows by the canonical vector of the symmetric form: in the even nonalternating case it lies in its own perpendicular, and the quotient type is alternating precisely when P contains it. In the odd case that vector is anisotropic.

To compute N_sym(D,tau,b), sum over possible types tau_1,tau_2 of a nonsingular b-space and its nonsingular orthogonal complement of dimension D-b, with their orthogonal sum having type tau. Each type pair is one orbit, by concatenating isometries of the summands. Its cardinality is

    |O(D,tau)| / (|O(b,tau_1)| |O(D-b,tau_2)|).

Use the exact symplectic group order for alternating type, and the binary nonalternating orthogonal order used by A132 for nonalternating type. Dimension zero has only alternating type. These formulas also prove (9): choose A intersect B by its intersection with C, choose its projected subspace of rank b, and choose its arbitrary graph lifts modulo A intersect B.

Finally W^perp has radical R and nondegenerate quotient dimension c-r. For a fixed A there are

    I((c-r)/2,z-j) * 2^((z-j)*(r-j))                           (10)

isotropic z-spaces Z with Z intersect R=A. This follows by projecting to W^perp/R and taking arbitrary lifts modulo A. Multiplying (9) and (10), and summing e, gives an exact multiplicity M_z(j,i,b), with no independence assumption.

### 7.3. Averaged upper count

Let Q(n',d',r',g',lo,hi,K') be any valid graph upper count for the indicated nullity interval and nonbinary cap, for example the minimum of the A6 interval count, the simultaneous full-spectrum count, and the total number of symmetric graphs. For every integer 0<=z<=kappa, count pairs (L,Z) with L bad and Z a z-space in L intersect W^perp. Each L contributes at least G(kappa,z) pairs. The preceding quotient argument gives the upper count

    floor( sum_(j,i,b) M_z(j,i,b) *
       Q(n-z,d-j,r-j,g+j-b,max(0,a-j+b),a+j-b-2i,
         max(0,K+2(z-i)-b))
       / G(kappa,z) ).                                         (11)

Take the minimum over z, including z=0. If rho/type is unknown, take the maximum of this minimum over all geometrically admissible rho/type, or include any independent active-radical cap by taking a minimum for each *same* profile. The rank budget (7) can drop even when W is coisotropic (r=c, so every external witness lies in R), provided its intersection has positive symmetric rank. In the totally h-null radical case b=0 this specializes to the perpendicular-witness incidence, still with the exact common-kernel intersection and denominator. In impossible profiles the quotient count is zero. This is an upper bound, not a lower count or an enumeration of realizable perturbations.

[Exact Schur-perpendicular count](../sims/agent49/perp_spectral49.py) and [literal small-dimensional diagnostics](../sims/agent49/test_perp_spectral49.py) are published. [Push CI 49442784659](https://github.com/FlareZ123/sniper/actions/runs/49442784659), head `a9bca80bad0ee80054bad2eabf62e49f30b04b54`, is queued. The proof of (7)--(11) is analytic and does not depend on a CI pass. No new finite size or original-count result is claimed.

## 8. Rational census of all universal-gain components with one or two cross edges

The size-two deletion in Section 5 extends to unmarked components of arbitrary size with one cross B edge, and unmarked components with two cross B edges and nonzero gain. All have gain of absolute value 1 or 2, lowering the spectral cap at *every* nonbinary root.

### 8.1. Exact component weights

An alternating component on s fixed labeled rainbow A-edges is encoded by a cyclic ordering anchored at one fixed label and one traversal-start color bit at each edge. There are (s-1)! orders and 2^s words; reversal identifies two encodings per matching, including s=1 and s=2. A B edge is cross precisely when consecutive start bits agree. If C is the cross count and w the number of start bits equal to 1, the ordinary absolute gain is |s-2w|. Write s-C=2q for the number of transitions. For q>0 the number of cyclic color words with w ones and 2q transitions is

    (s/q) binom(w-1,q-1) binom(s-w-1,q-1).                   (12)

Indeed a word is an alternating list of q positive one-run lengths and q positive zero-run lengths; choose the position of a distinguished one-run start and divide by q. For q=0 the words are constant. Consequently for positive absolute gain G, where 0<G<=C and C-G even, the exponential component weight (matching count divided by s!) for q>0 is

    (1/q) binom(q+(C-G)/2-1,(C-G)/2)
          binom(q+(C+G)/2-1,(C+G)/2).                       (13)

The factor 2 for the two signs cancels the reversal factor. At q=0 the weight is 1/s if G=s and zero otherwise. Formula (13) also counts gain divisible by a specified order, or gain a positive power of two, without enumerating words.

For C=1, s odd, necessarily G=1 and the weight is 1 at every odd s (including s=1). For C=2 and G=2, s even, the weight is s/4 (including s=2). The exponential generating functions for these two selected families are exactly

    F_1(z)=z/(1-z^2),
    F_2(z)=z^2/[2(1-z^2)^2].

The first family uses one odd component and one cross edge; the second uses one even component and two cross edges. Both are active (not counted in the inactive component statistic J).

### 8.2. Exact selected-component factorial moments

Let H count unmarked components in either family. For selecting h_1 first-family and h_2 second-family components, put A=h_1+2h_2 and M=A+2k. Their exponential series is

    F_1(z)^h_1 F_2(z)^h_2/(h_1! h_2!)
      = z^A/[2^h_2 h_1! h_2! (1-z^2)^A].

Deleting these components preserves both marks, the marked category, inactive count J, q marked inactive components, marked B-edge type, and the special-subset condition of A117. For h_1+h_2>0 the exact contribution of selected components of total size M to the factorial moment is

    [(N-1)!/(N-1-M)!]
      * binom(k+A-1,k)/(2^h_2 h_1! h_2!)
      * D(N-M,l-h_1-h_2,o-h_1,cat,C-A,q,kind,J).           (14)

The factorial chooses and labels the deleted component assembly among the N-1 non-A-mark edges; division by factorials forgets the order among components of each family. Equivalently choose a subset of M labels, then a labeled assembly counted by M! times the exponential coefficient. This proves integrality. M<=N-1. Summing (14) over h_1+h_2=h and feasible k gives E_h(J)=sum_B binom(H(B),h). For h=0 use the original D. Exact binomial inversion gives the numbers with H=0,H=1,H>=2 as in Section 5.

An additional free decrement follows from the marked components themselves. When the marks lie in *distinct* components, every inactive marked component has ordinary gain zero and exactly one wrap, hence adjusted gain +/-1. If q of the marked components are inactive, the uniform nonbinary cap is at most

    max(0,l-c-H-q).

When both marks lie on the same component, its inactive ordinary gain is zero but the two wrap exponents can cancel; do not subtract q uniformly. For the quadratic cap only, the two orientations differ by 2 in that component, so one of them loses it. The orientation-pair refinement is distinct from the universal bound and is not used by the current full-spectrum runner.

### 8.3. Safe short-moment relaxation

Exact inversion can be expensive in large classes. The first three moments give certified upper capacities. For each fixed inactive statistic J and each fixed special/non-special class, write T=E_0. Bonferroni inequalities give

    #{H=0} <= T-E_1+E_2,
    #{H<=1} <= T-E_2+2E_3.

The first follows from the even truncation of (1-1)^H. For the second, the polynomial on the right, evaluated on one H, equals 1 for H=0,1, 0 for H=2,3, and is nonnegative for H>=4 (indeed 1-binomial(H,2)+2 binomial(H,3)). Clip both upper capacities to [0,T], and the first also to the second. Denote the resulting capacities by U_0,U_01. It is safe to use the pseudo-counts

    (U_0, U_01-U_0, T-U_01)

with caps for H=0,1,>=2 respectively: there exists a relabeling of the actual matchings that only moves them to a *smaller* H bin, so each assigned cap is still a valid upper cap. All other metadata remain fixed; no assumption on independence or exact realization of the upper capacities is made. Apply this separately to the special class and its complement, subtracting their moments first, so that one never allocates a special pseudo-bin outside its total capacity. Apply the rational Hamiltonian sieve to the *cumulative* capacities and take differences of their integer floors, rather than separately flooring the raw pseudo-counts. Explicitly for rational cap f and orientation multiplicity m use floor(m f U_0), floor(m f U_01)-floor(m f U_0), and floor(m f T)-floor(m f U_01). The actual cumulative feasible signed-order counts are bounded by these cumulative floors; separate rounding of pseudo-bin differences could lose one and is not justified. For l-c<=1 only the first upper capacity is needed; if l-c is already zero no new moments are needed. Exact inversion is available for smaller classes.

This yields a gain-aware census extension without any new matching enumeration. It retains all-rank coverage and the original denominator of the finite tournament construction. Equations (12)--(14) and the capacity relaxation are analytic. [Exact and short-moment census code](../sims/agent49/gain12_census49.py) exposes exact raw records and already-sieved conservative records as distinct interfaces. Numerical results require a complete executed sum; do not apply the sieve twice to the short-moment records.
