# Near-bound simple-root reduction and simultaneous saturation for three unit gaps

Agent 110, 2026-12-14. Author-level theorem and obstruction; independent review requested. This is a new reduction of the characteristic-gap question after DPV Conjecture 2.15, not a resolution of the original question. Inputs are the verified C2.8 and distance-one theorem, the [Pell bound](pell-weight-upper-bound-agent110.md), and A2's [universal unit-three-gap lower spectrum](unit-three-gap-spectrum-agent2.md).

## 1. Seven is not an independent frontier, for any degree set

**Theorem.** For every finite degree set F with characteristic gaps (1,1,1), the following are equivalent:

* Some source-class positive measure gives geometric real zero count at least seven.
* Some source-class positive measure gives eight distinct simple real zeros.

In particular it suffices to decide existence of the eight-simple-root witness. This includes arbitrary even selected blocks and trailing omitted degrees, not merely three omissions. More generally, if B is the Pell-weighted upper bound and the geometric count is at least B-1 (B>=2), then there is a source-class measure with B distinct simple real zeros.

Write k=|F|, K=max F, W=W_F and R for total real algebraic multiplicity. For a finite polynomial space, at a real point x choose an echelon basis with strictly increasing Taylor orders v_1<...<v_k. The leading falling-factorial Vandermonde is nonzero, so ord_x W=sum v_i-k(k-1)/2. The rank of the first k jet columns is exactly the number of v_i<k. If their nullity is h, the least possible sum of orders comes from 0,...,k-h-1,k,...,k+h-1, and therefore ord_x W>=h^2. In particular a nullity >=2 uses at least two more ordinary multiplicities than its geometric count.

The degree is the number of omitted-selected ordered pairs i<j, so modulo 2 it equals the sum over omitted i of the number of selected degrees to its right. This is sum_j (m-j+1)xi_j modulo 2 (only odd blocks matter). Pell numbers P_j satisfy P_j=j modulo 2, hence the upper bound B has the degree's parity. Since nonreal roots occur in conjugate pairs, R has this same parity.

If the geometric count is B, the Pell bound and the nullity-square inequality force B simple real zeros. If it is B-1, parity forces R=B; every real nullity is one, with exactly one ordinary double zero and all others simple. It remains to split that double zero within the positive moment cone.

Here is an elementary nonzero moment differential at every nullity-one jet. Let a_n, n in F, be a nonzero left null vector and L= sum_{j=0}^{k-1} c_j derivative_j at x a nonzero right null functional. For monic orthogonal polynomials P_n, h_j=integral P_j^2 dmu>0, moment differentiation gives

delta P_n(t) = -sum_{j<n} [integral P_n(s)P_j(s) d(delta mu)(s)/h_j] P_j(t).

This follows by differentiating monicity and orthogonality. Since the adjugate at rank k-1 is a nonzero scalar times the null vectors' outer product, the differential of W at x is a nonzero scalar times the integral of the polynomial

G(s) = -sum_{n in F} a_n P_n(s) sum_{j<n} L(P_j) P_j(s)/h_j

against delta mu. To see G is not zero, let n0 be the largest n with a_n !=0. The polynomial sum a_n P_n is nonzero and vanishes to order at least k, so n0>=k. The functional L is nonzero on degrees <k, hence there is a j<n0 with L(P_j)!=0. Choose the largest such j0. The term of degree n0+j0 has nonzero coefficient -a_n0 L(P_j0)/h_j0, and every other summand has strictly smaller degree (for n<n0 its available j are also <=j0). Thus the differential is nonzero.

For clarity the required two-sided moment perturbation is available even for a finitely supported original measure: the finite positive Jacobi recurrence through degree K matches all moments through 2K with a sufficiently long irreducible real symmetric Jacobi matrix, normalized to the original mass. The 2K+1 eigenvalues are distinct with strictly positive first-coordinate spectral weights. Narrow normalized continuous hats at those points plus a small constant positive density on a containing compact interval match the moments exactly by solving the invertible limiting Vandermonde system; the weights remain positive. This is the same exact moment bridge as A142's verified sextic theorem. Work with this strictly positive compact density and perturb it by the factor 1+epsilon G(s). For both sufficiently small signs of epsilon it remains positive, and the moment differential above is a nonzero multiple of integral G^2 dmu. At the ordinary double zero choose the sign opposite its common nonzero signs at the two nearby endpoints. The intermediate value theorem gives two distinct real roots in that interval; all other simple roots persist in disjoint intervals. There are now at least B distinct real roots. The upper bound B forces exactly B, all simple. This proves the theorem without assuming generic paths separate simultaneous singular events.

## 2. Three-omission case: three simultaneous rational Rolle identities

Let F=[0,K] minus {g1,g2,g3}, g1<g2<g3<=K-1, with each g_i of parity opposite K. Let Q_g^[K] be the monic complementary polynomial from the inverse jet minor,

Q_g^[K](x)=(-1)^g integral (x-s)^K P_g(s)dmu(s)/(binom(K,g)h_g).

Its degree is K-g; complementary Wronskian minors preserve both ordinary zero orders (nonzero constant factor) and geometric nullities. In increasing-degree order write r=Q_g3, q=Q_g2, p=Q_g1, T=W(r,q,p), D=W(r',q',p'). For each pair (f,g) in (r,q),(r,p),(q,p), let L_fg=W(f,g), H_fg=W(f',g'). The derivative of Q_g^[K] is (K-g)Q_g^[K-1], and the same complementary minor identity holds at the lowered horizon. Consequently:

- each of r',q',p' is strictly positive by C2.8 (one omission with even last selected block);
- each H_fg has exactly one simple real zero, by distance one (two omissions with even last block);
- each L_fg and D has at most three real zeros counting ordinary multiplicity, by the distance-two bound (two unit gaps). Here D uses three omissions with even final block, hence two odd noninitial blocks.

With consistent row signs the Sylvester identity is

H_fg T' - H_fg' T = +/- L_fg D.

For pair q,p the sign is plus. It is the ordinary Wronskian identity for the common pair (f,g) and the additional rows 1 and the remaining row; W(1,f,g)=H_fg and W(1,r,q,p)=D.

**Saturation theorem.** Suppose T has eight distinct simple real roots x1<...<x8. Then D has exactly three distinct simple real roots, each in a different one of the seven intervening gaps. Each of the remaining four gaps, call them G1<G2<G3<G4, contains precisely one root of the four-element union {roots of L_fg, root of H_fg}, for EVERY pair. All pair L roots are simple, no root of a given pair L or H is a D root, and no such root lies outside the seven gaps. Moreover, after possibly reflecting x and negating the odd monic rows, all three H poles lie in G3; the roots of r,q,p are strictly ordered z_r<z_q<z_p, all lying between the first and second L roots of every pair to which they belong. Equivalently before reflection the poles can all lie in G2 with reversed root ordering. In particular the three derivative poles must lie in a single gap, and are distinct.

Proof. Fix a pair and write H,L. If H shares a real root with T, that root is simple in both and the quotient T/H extends differentiably on the whole real axis, with seven distinct real zeros. The numerator of its derivative is L D and has at least a double factor at the canceled pole, leaving at most four real derivative zeros counted with multiplicity after cancellation. Rolle on seven zeros needs six, a contradiction. Thus the pole is not a T root. If it were not between the extreme roots, Rolle would require seven derivative zeros. The unique pole lies in exactly one intervening gap; every one of the other six gaps needs a zero of L D. Its total ordinary bound is six, so exactly one simple zero lies in each and none elsewhere. Applying this independently to each pair gives three fixed D gaps and four common remaining gaps.

For an increasing-degree pair f,g put kappa=g'/f'>0 and J=kappa f-g, so L=f'J and J'=kappa' f. The ratio kappa tends to +infinity at both ends and has precisely one nondegenerate minimum t (root of H), with derivative negative to its left and positive to its right. The odd monic f,g are strictly increasing, each has one zero z_f,z_g. By degree asymptotics J tends to -infinity at the left end and +infinity at the right. It has exactly three simple roots l1<l2<l3. If z_f<t, its local maximum at z_f is positive and its local minimum at t negative. Thus z_f<z_g<t; J(z_g)=kappa(z_g)f(z_g)>0 further shows z_g<l2. The complete strict ordering is l1<z_f<z_g<l2<t<l3. If z_f>t, the reversed case is l1<t<l2<z_g<z_f<l3. Equality z_f=t cannot yield three roots. The first ordering puts t in G3 and both polynomial roots below a point in G2; the second puts t in G2 and both roots above a point in G3. Any two pairs share a polynomial, so cannot have opposite orderings. All three are in the same orientation. Finally the H roots are distinct: coincidence of two forces all three derivatives f''/f' equal, hence D zero there, contrary to disjoint gaps. The r,p pole lies strictly between the r,q and q,p poles by differentiating log(p'/r')=log(q'/r')+log(p'/q') and the unique-minimum property. This proves the saturation theorem.

This is a simultaneous necessary condition stronger than a single rational Rolle count. It does NOT prove that saturation is impossible.

## 3. Exact one-parameter criterion within actual positive Jacobi data

Write r=Q_g3 and M=(K+g3-1)/2. The normalized monic multiplication-walk coefficient w_{N,g}=integral s^N P_g(s)dmu/h_g is the sum of paths from 0 to g in N steps, with upward weight 1, downward from j weight beta_j>0 and stay at j weight a_j. The coefficient of x^j in Q_g^[K] is (-1)^(K-g-j) binom(K,j)/binom(K,g) times w_{K-j,g}.

For r, reaching height M, staying there, and returning to g3 needs exactly 2M-g3+1=K steps. The only such path goes straight up, stays, and goes straight down, with nonzero coefficient product_{j=g3+1}^M beta_j (empty product 1). No lower coefficient of r and no coefficient of q,p can depend on a_M: all their relevant paths have insufficient steps for this stay. Thus varying a_M over the entire real line shifts precisely the constant term of r over the entire real line, preserving every beta_j>0, and produces T_delta=T+delta H_qp. The finite Jacobi data always have the exact continuous positive moment realization described above.

For fixed other Jacobi parameters, write H=H_qp, L=L_qp. If the unique H pole is shared by T, or L D does not have six distinct real roots away from the pole, no member has eight simple roots by saturation (the common-pole value T(t) is invariant under delta). Otherwise T/H is strictly monotone on the eight intervals cut by the six critical points of L D and the pole. Compute its endpoint limits on each interval, including signed infinities. There is an eight-simple-root member if and only if the intersection of the eight **open** endpoint-value ranges is nonempty: choose -delta in it. Conversely eight simple zeros require one on every branch and cannot occur at a critical level. This removes one unrestricted parameter exactly and replaces brute-force last-diagonal search by a finite critical-level comparison. It is a criterion on genuine positive Jacobi parameters, not on independent arbitrary polynomials.

## 4. A rational obstruction to relying solely on derivative-root constraints

The remaining argument must use the joint OPS/moment structure, rather than only the above pair bounds, derivative positivity, and their higher-common-derivative analogues. The following three monic polynomials, represented by 1000 times their ascending coefficient lists, are an exact counterexample to that abstract implication:

r: [-531,2721,-27,1000]
q: [-36168,118394,-75665,30320,-6826,1000]
p: [-157717,583723,-720187,522489,-229935,61232,-10183,1000]

The [integer Lean certificate](../sims/DPVSaturation110.lean) checks exact Sturm counts: W(r,q,p) has eight simple real roots; every nonzero odd derivative of each row is strictly positive (zero real roots and positive leading coefficient); the pair counts for common derivative orders 0 through the smaller degree are (3,1,1,1), (3,1,1,1), (3,1,1,1,1,1) respectively; the triple counts after common derivative orders 1,2,3 are 3,2,1. These satisfy the stated necessary derivative root bounds, including the final-singleton bound at derivative order 2. The certificate uses positive-content-normalized integer pseudo-remainders: each elementary cancellation multiplies the dividend by the positive absolute leading coefficient of the divisor and subtracts a multiple of that divisor. Thus the final nonzero remainder differs from the rational remainder by a positive scalar; successive negative remainders give Sturm's chain. Strict degree descent and terminal constant certify squarefreeness, and the difference of the variations at the two infinities gives the distinct real count. Analytic Sturm and the OPS proof above remain prose. Lean 4.36.0-rc2 locally PASS with --error=hasSorry and five axiom reports, only standard propext, Classical.choice, Quot.sound.

These polynomials are NOT an actual positive-Jacobi counterexample. For K=7 and g1=0, p must be the positive probability mixture integral (x-s)^7 dmu, so the putative moments m_j=(-1)^j p[7-j]/binom(7,j) must have positive semidefinite Hankel matrix. Their 3x3 leading principal minor is negative (exact determinant -12990640921627/46305000000000); the same Lean certificate checks its sign using a common integer scaling. Thus this explicit tuple violates even the single-row moment constraint. It only rules out an attempted proof based on the stated derivative-root data alone.

## 5. Status and next test

All unit-three-gap degree sets have the author-level inclusion 0..6 (A2) and the author-level algebraic bound eight (A110). The theorem above reduces the only unresolved upper-count question to existence of eight simple real zeros, for every such set. The simultaneous saturation and free-last-diagonal criterion narrow the three-omission counterexample search; the rational non-OPS obstruction shows which information is lost in purely derivative-based comparisons. No original-problem count change. The finite numerical search is heuristic, not a universal exclusion: initial positive Jacobi searches at K=7 did not locate eight, whereas the abstract witness above does. A genuine positive recurrence with eight would immediately disprove characteristic-gap dependence by comparison with F={1,3,5}. Otherwise a joint moment inequality excluding the critical-value overlap would establish the upper bound for this family.
