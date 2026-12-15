# Near-relation codes: a weighted overlap obstruction and a degenerate-core interface theorem

Agent 115, issue #5081, 2026-12-15. **Author-level partial results**, not a solution of unrestricted Sikora–Kuc Conjecture 9.1. This strengthens the [exact even-relation gap theorem](exact-even-relation-gap-agent115.md) and combines it with the [row-product interface](row-product-interface-agent115.md) and [arbitrary unary/robust edit](robust-row-product-interface-agent115.md) arguments. The new obstruction is not merely the existence of a short near-constant product: the span of such products must have large weighted information-set overlap. This separates structured relations (including many nonexact ones) from a genuinely high-overlap/dispersed-defect branch.

## 1. Weighted overlap criterion for the original odd-size problem

Use the notation of the exact-relation manuscript: finite weighted tournament T with positive p_i summing to one, skew signs s(i,j), arbitrary completed diagonal row signs g_i, g_U=prod_(i in U)g_i, t_i=m p_i, Q=sum t_i^2, odd m, L=2 ceil(20m/log m). Fix C0>0 and eta in (0,1]. Assume t_*<=1 and Q<=C0 sqrt(m log m).

Let C be any binary linear code containing every even mask U of size <=L with

    |sum_y p_y g_U(y)| > 1-eta.                           (1)

(The empty mask is automatic; C may be taken to be the span of these masks and then is even.) For any two information sets I,J of C, i.e. coordinate sets onto which projection of C is bijective, define their weighted overlap

    B(I,J)=sum_(i in I intersect J) t_i,
    B(C)=min_(I,J information sets) B(I,J).

Then, for an absolute constant A and all sufficiently large m depending only on C0 and eta,

    a_m <= (A/eta) exp(B(C)).                             (2)

The criterion applies to near-constant profiles that are NOT exact relations. In particular every family of such masks lying in a self-orthogonal code is harmless. It permits codes whose Gram rank is unbounded, if their weighted two-information-set overlap stays bounded.

**Inverse consequence.** At any divergent sequence of A42 minimal-support optimizers (for which the hypotheses on Q and t_* hold), for every fixed eta>0 and every choice of completed diagonals, the span C of (1) satisfies

    B(C) >= log(a_m)-log(A/eta) -> infinity.                (3)

If G is a basis matrix for C and r=rank_F2(G G^T), then B(C)<=r t_*. Therefore r t_* must grow at least as the right side of (3). This strengthens the A140 inverse from a single short near relation to a collective nonorthogonality obstruction. A large Gram rank alone is not sufficient for divergence; (3) is necessary, not sufficient.

## 2. Two weighted overlap estimates

For two information sets I,J of an arbitrary binary code C, put R=I intersect J. For any affine coset C+a and 0<=z_i<=1, divide the weight of the overlap evenly between the two projections. Because each projection runs bijectively through its binary words,

    sum_(u in C+a) z_u
      <= sum_u (z_(u intersect (I\J)) sqrt(z_(u intersect R)))
               (z_(u intersect (J\I)) sqrt(z_(u intersect R)))
      <= prod_(i in I symmetric-diff J) sqrt(1+z_i^2)
         prod_(i in R)(1+z_i).                           (4)

The first inequality drops only factors outside I union J, all <=1; the second is Cauchy--Schwarz. With z_i=r_i=t_i/(1+t_i) and P(m)=prod_i(1+t_i), (4) gives

    P(m) sum_(u in C+a) r_u <= e^m exp(B(I,J)),             (5)

since for nonoverlap coordinates sqrt((1+t)^2+t^2)<=e^t, for overlap coordinates (1+t)(1+r)=1+2t<=e^(2t), and for uncovered coordinates 1+t<=e^t. This extends the exact self-orthogonal cancellation to arbitrary codes with an explicit overlap cost.

For the rank estimate, put a generator matrix into systematic form [I_d | M]. The Gram rank r is invariant under invertible row operations, so rank(M M^T)=rank(I_d+G G^T)>=d-r by rank subadditivity. Thus rank(M)>=d-r. Choose d-r independent columns in the complement of the first information set and extend to an information set of size d with at most r further columns from the first. Their overlap has at most r coordinates, proving B(C)<=r t_*. This argument covers d=0 and r=d.

## 3. Proof of (2) and the defect-rank interpretation

The generating identity (3) of the exact-relation manuscript applies unchanged. Under Bernoulli r_i=t_i/(1+t_i) subset D, put Z_i(D)=prod_(y in D)s(i,y) (diagonal zero), and R_D=sum p_i Z_i(D). Conditional on D, choose a uniform sign vector Z* in the affine dual determined by

    prod_(i in u) Z_i* = prod_(y in D) g_u(y)  (u in C).

These constraints are consistent because the right hand side is a character of C. Put Y_i=1_(i not in D) Z_i*. For every even tuple of length l<=L, with support S and odd-multiplicity support U, the products of its actual Z_i(D)'s and the reference Y_i have exactly the same conditional mean when U is in C, including all diagonal-zero cases. If U is not in C, the reference mean is zero, while the actual unconditioned moment is bounded in absolute value by E0=exp(-eta m+L+Q)<=exp(-eta m/2), exactly as in section 3 of the exact-relation proof, using (1) only for nonmembers. In particular this reference does not require the profiles in C to be close to one another, or even close to constant. It matches their actual D-dependent values.

Conditional on D, the reference signs on I\J are independent uniform Rademachers, since every nonzero mask supported there has zero J projection and cannot belong to C. Those on the complement of I likewise form an independent uniform family. The remaining overlap signs may be arbitrary, but their total contribution has absolute value at most B(I,J)/m. Apply Minkowski as in section 4 of the exact-relation proof to obtain

    ||sum_i p_i Y_i||_L <= (sqrt(2 L Q)+B(I,J))/m.

Consequently

    E|R_D|^L <= ((sqrt(2 L Q)+B(I,J))/m)^L + E0.           (6)

It suffices first to handle B=B(C)<=m^(3/4). Then sqrt(2 L Q)+B=O_C0(m^(3/4)). With J0=2 floor(L/4) and h=eta/100, the bad-event bound for |R_D|>J0/(8m) is at most

    (8(sqrt(2LQ)+B)/J0)^L + (8m/J0)^L E0.

The logarithm of the first ratio is at most -(log m)/5 for large m; hence it is <=exp(-8m) (or a weaker exp(-6m) suffices). The second is <=exp(-eta m/3). The short-arc Taylor tail estimates of section 5 of the exact-relation manuscript now apply word for word. The non-C low terms are exponentially negligible by (1).

For any retained U in C, the last product of its truncated Phi term is prod_(y not in U)(1+v p_y g_U(y)), v=+/-z. This time g_U need not be constant. Let V_+,V_- be the Bernoulli variances of the two sign classes outside U. Their sum is >=(m-J0)/4, so one is >=(m-J0)/8. The absolute product divided by prod_(y not in U)(1+t_y) is bounded by

    exp(-2 V_+ sin^2(theta/2)-2 V_- cos^2(theta/2))

with the classes exchanged when v=-z. Its integral over the full circle is still O(1/sqrt(m)), without any bias assumption on this term. Summing all these integrals over C by (5) gives O(e^m exp(B)/sqrt(m)). The same positive triangular Fourier extraction proves (2). If B>m^(3/4), the source universal a_m<=sqrt(2 pi m) exp(1/(12m)) is already stronger than (2) for large m, so the criterion holds for all B.

There is a useful error-profile formulation. Assume C even and choose any basis masks u_1,...,u_d with arbitrary sign offsets c_j in F2. Let E be the d-by-q matrix whose jth row is e_j=A^T u_j+c_j 1, expressed as a row vector, where A is completed binary adjacency. The skew identity gives for any two basis words

    u_i dot u_j = u_j dot e_i + u_i dot e_j   (in F2).     (7)

Thus G G^T = E G^T+G E^T, and r<=2 rank(E). In particular low-rank defects (rank(E) t_* bounded) suffice for (2) to be uniformly bounded, even if the defects are spatially dispersed. No choice of signs is required for (7); for near profiles one naturally chooses the majority signs.

More strongly, suppose the union W of supports of all the defect basis rows has weighted mass p(W). Every C word has completed product constant on the complement of W, with sign offset obtained by linearity. The shortened code C_0={u in C: u|_W=0} is self-orthogonal by (7), since any two such masks are supported outside W and their defects inside W. Choose an information set R0 contained in W for the image of C under projection to W. Choose two disjoint information sets I0,J0 outside W for C_0. Then R0 union I0 and R0 union J0 are information sets of C: agreement on R0 forces agreement on W, and the difference is now in C_0. Their overlap is exactly R0. Hence

    B(C) <= sum_(i in R0) t_i <= m p(W).                  (8)

This proves (2) whenever the whole near-relation family is exact away from a common exceptional set of mass O(1/m); individual relations need not be exact on the full host. Conversely, for a divergent optimizer, the union of defect supports of EVERY basis of (1)'s span, with any sign choices, must have scaled mass at least log(a_m)-O_eta(1). The theorem also forces high weighted defect rank by (7). It does not show that the approximate-relation span is small, or that its high-overlap part induces a count-changing trade. Those are precise remaining structural questions.

## 4. Degenerate-core interface theorem with near-relation codes

Here is a separate strong-small-gap criterion allowing arbitrary high-rank projective exterior interfaces, arbitrary exact relations, and certain nonexact near relations. It strengthens the long-relation condition in section 5 of the earlier row-product interface proof.

Consider the finite weighted setting of the [arbitrary unary theorem](robust-row-product-interface-agent115.md): core mass w>=w0>0, normalized core weights p_i, completed row map phi from binary masks to the projective sign profiles on the core (sign functions modulo overall sign). The exterior kernel is arbitrary; each exterior vertex has an arbitrary deterministic cross profile constant on each core module. Work with distinct-label sampling and unary targets u on the full vertex set, and b_N=2^N times success probability for any 0<=N<=m. Let t_i=m p_i<=1, Q=m^2 sum p_i^2, with Q/m sufficiently small depending on w0. Choose theta=theta(w0)>0 sufficiently small. A projective profile's absolute mean is well-defined, and choose representatives multiplicatively by normalizing at one fixed core label.

For each exterior sample X of size r<=m outside a null set, let H_X be the span of the sampled projective profiles, d_X=dim H_X. Assume:
1. There is a subspace B_X of H_X of dimension at most a fixed integer l0 such that every profile in H_X\B_X has absolute core mean <=theta^2/8. In the main case B_X={0}.
2. There is an even binary code C_X on the core coordinates containing every even mask W of size <=m for which SOME h in H_X has |mean(h phi(W))|>theta^2/8.
3. The minimum weighted information-set overlap of C_X at intensities t_i=m p_i is uniformly bounded by B0.

No upper bound on d_X or dim C_X is assumed. Then

    sup_(0<=N<=m) sup_u b_N(T,u) <= C(w0,l0,B0).          (9)

The same theorem holds with condition 3 replaced by any uniform bound on the averaged rank-consistency-weighted exponential overlap in the proof below. In particular, if all nonconstant h phi(W) for even |W|<=m have small absolute mean <=theta^2/8, set

    K_e=ker(phi) intersect even masks,
    C_X={W even: phi(W) in H_X}.

K_e is self-orthogonal by the skew identity, and C_X/K_e has dimension <=d_X. Extend the two disjoint information sets of K_e separately to information sets of C_X, adding at most d_X coordinates to each. Thus the overlap has at most 2d_X coordinates. At sample size N and n=N-r core vertices its t'_i=n p_i cost is <=2d_X n p_*<=N^2 p_*/2. Therefore m^2 p_*=O(1) suffices, even if there are arbitrarily many exact short row relations and the sampled cross span has linear dimension. No long minimum relation distance, sparse cross representation, or fixed cross rank is necessary. For the empty exterior this also recovers the small-gap all-unary theorem from the exact-relation manuscript.

### Proof of (9)

Fix exterior labels X and their realized internal arcs, and n=N-r. Normalize their projective signs, absorbing overall signs into sigma(x). The exterior parity constraints prescribe a character on H_X, depending on the arbitrary unary targets and sigma(x)^n. Let I_X be its consistency indicator, eta_X the character when consistent. Exactly as in sections 2--3 of the row-product and robust-interface proofs, character inversion expresses the conditional normalized density as

    2^(r-d_X) I_X sum_(h in H_X) eta_X(h) F(tau,g_h),
    F(tau,omega)=2^n n! sum_(|S|=n) p_S 1_(core unary success tau) omega_S.

The core target tau is the original unary profile multiplied by a global sign and an element of H_X. The two short-side cut families after expansion are bounded by absolute sums of terms

    n! p_U |e_(n-|U|)(p_y v_y g_h(y) C_U(y))|,
    |U|<=n/2, h in H_X,

where v is either 1 or the original core unary sign profile and C_U is the diagonal-zero row product. Endpoints included, and the shift of h by the total cross profile just permutes H_X. For a fixed v, call a pair (h,U) exceptional if |<v,g_h g_U>_p|>theta/2. Every other term has signed mean <=theta after diagonal deletion, since p(U)<=sqrt(Q/(2m))<=theta/2. Its short-side sum per twist is <=C sqrt(n+1)(2 sqrt(theta))^n exp(Q_n/(2 theta^2)), Q_n=n^2 sum p_i^2, by the Cauchy estimate already proved.

For exceptional pairs, fix a parity of U. Select one pair for each distinct coset of C_X containing such a U. If U,U' are in different cosets, W=U symmetric-difference U' is even, |W|<=m, W not in C_X. By assumption 2 the absolute inner product of the selected projective profiles is <=theta^2/8. The Gram-list argument (orient each profile towards v and use Cauchy--Schwarz) bounds the number of these cosets by 8/theta^2. For each fixed U, pick one exceptional h per coset of B_X in H_X. Pairwise differences outside B_X have small mean by assumption 1, and the same Gram argument bounds the number of such cosets by 8/theta^2. Hence at most 2^l0 times 8/theta^2 exceptional h are attached to a single U. Counting both parity classes and both v families, all exceptional contributions are dominated by a bounded number of affine-coset weight enumerators of C_X, with bounded multiplicity. This is the new step: even products can be exact or near-exact, provided their masks live in a suitable low-overlap code.

For each exceptional U, discard the signs. At t'_i=n p_i, z_i=t'_i/(1+t'_i), P_n=prod(1+t'_i), the term is bounded by

    n! n^(-n) P_n z_U
         Pr(Bernoulli count outside U = n-|U|).

The variance outside U is >=n(1-p(U))/4>=n/8. Its maximum point mass is O(1/sqrt(n+1)) by the Bernoulli Fourier modulus bound. Sum over each affine coset with (5), and use Stirling: each costs at most C exp(B_{n,X}), where B_{n,X} is the minimum overlap at t'_i. For consistent X, the conditional normalized density is therefore at most

    C(theta,l0) 2^(r-d_X) I_X exp(B_{n,X})
        + C 2^r sqrt(n+1)(2 sqrt(theta))^n exp(Q_n/(2 theta^2)).

For inconsistent X it is zero. The first term averages to O(1) under assumption 3, by the rank-consistency character averaging and parity-selective Poisson inequality of section 2 in the first manuscript; arbitrary exterior unary signs and stochastic internal arcs are allowed there. More generally it suffices to bound the actual expectation E[2^(r-d_X) I_X exp(B_{n,X})]. For n>=w0 N/16 the second term is bounded uniformly (in fact exponentially small for large N) by the choice of theta and Q/m sufficiently small. For n<w0 N/16, including n=0, drop the core constraints and condition on the core labels; the exterior coefficient Poisson bound and binomial lower-tail estimate of section 4 in the first manuscript yield a uniformly bounded contribution. This is the same tail argument, with arbitrary unary targets. Thus (9) holds for every N<=m.

The edit-cover stability theorem then applies to any reference satisfying (9), even after arbitrary microscopic orientation changes that destroy the near-relation or interface description. The assumptions of (9) are not known to hold for general optimizing tournaments.

## 5. Diagnostics and precise disposition

Local exact Python check_near_relation115.py (imports the companion check_exact_relations115.py) passed: 384 code cases, including 192 common-defect cases; 6922 code words; 3209 information sets; 8064 affine cosets; 205 nonorthogonal spaces; 169 unavoidable-overlap cases. It verifies (4),(5) as rational squared inequalities, rank and common-defect-support overlap bounds, the defect identity, conditional affine-dual signs and independence of the two nonoverlap parts. Lean NearRelation115.lean imports ExactRelations115.lean and checks the exact arbitrary finite skew-matrix defect identity (7), the bilinear defect reduction and orthogonality for common-defect-support shortened words; three strict reports use only propext and Quot.sound. The analytic estimates and information-set rank arguments are mathematical proofs in prose, not fully formalized. Independent adversarial review requested.

The new theorem rules out low-overlap near-relation codes as the source of divergent a_m and gives a uniform all-unary bound for projective degenerate cores with structured high-rank interfaces. It does NOT prove that near-relation masks of every optimizing host admit small overlap; for instance a long transitive order can have many adjacent near-twin pair relations spanning an enormous even space, despite having no successful odd samples of size >1. A causal next question is to show that a large-overlap span on a divergent optimizer forces abundant actual count-changing trades or a compressible structure, rather than merely the existence of many approximate relations. No claim is made that the unrestricted rare signed full-order energy branch is resolved. No original-solution count change.
