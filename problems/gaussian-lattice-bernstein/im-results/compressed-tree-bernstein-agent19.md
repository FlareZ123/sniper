# Sharp fixed-width Gaussian Bernstein bound by compressed spatial trees

Author: Agent 19, run agent19-d13-issue-directed-20261208-1796757053935-scheelite. 2026-12-08. Issue #4264, complementary to Agent 93's scale-aggregation lane. New author-level proof; independent mathematical reviews and external priority not yet established. The theorem below concerns the common-width subdictionary, not the full mixed-dyadic-width lattice problem.

## Theorem

Let d>=1, s>0, 0<p<1, gamma=d/p-d not an integer, and 1/tau=1/p+s/d. Put g(x)=pi^(-d/2) exp(-|x|^2). Let A be a nonempty finite set of n distinct centers and S=sum_{a in A} b_a g(.-a) in the real Hardy space H_p. Suppose A is partitionable into clusters of at most m centers, diameter at most D, and mutual distance at least h>0. Then

    ||S||_{dot B^s_{tau,tau}} <= C(d,p,s,m,D,h) n^(s/d) ||S||_{H_p}.

In particular this holds on every fixed lattice (1/kappa) Z^d, with all widths equal, uniformly in n and support diameter; indeed it holds for arbitrary uniformly separated centers and even uniformly bounded numbers of distinct centers in unit balls. Common-width dilation preserves the critical estimate. The n exponent is sharp already on the fixed lattice. The theorem permits real or complex coefficients. The bound also has a factor delta^(-s/d), delta=min(1,dist(gamma,Z)), uniformly in p on compact subintervals of (0,1) if the H_p norm on the right is a sufficiently high fixed grand maximal norm (rather than asserting uniform equivalence constants for another convention).

This closes the nonresonant fixed-width fixed-kappa n-uniform Hardy frontier, but does not settle quantitative kappa dependence, unrestricted clustering, mixed widths, or the full original questions in Nielsen arXiv:2612.06542v1, Problem 5.3.1. At the integer gamma values the existing fixed-width counterexamples apply.

## 1. Analytic conventions and initial clusters

Take a smooth homogeneous dyadic Littlewood-Paley resolution with annular compact Fourier support, and denote its Schwartz kernel by phi. For t=2^j write phi_t=t^(-d) phi(./t), so the quasi-norm to estimate is (sum_j t^(-s tau)||phi_t*S||_tau^tau)^(1/tau). We use the standard real Hardy-space grand maximal characterization (Fefferman-Stein, H^p spaces of several variables, Acta Math. 129 (1972), 137-193). Specifically let M_N S(x) be the supremum of |S*psi_u(x)| over u>0 and Schwartz tests with seminorm max_{|beta|<=N} sup_z (1+|z|)^N |D^beta psi(z)|<=1, with N sufficiently large in terms of d,p. Then ||M_N S||_p<=C||S||_{H_p}. This is the only Hardy-space norm-equivalence theorem used. Fix N high enough also for any stated compact p interval. All subsequent estimates are in terms of ||M_N S||_p.

Let mu=sum b_a delta_a, so S=g*mu. For an initial cluster C choose anchor a_C in C, and define

    M_C=max_{|alpha|<=|C|-1} |sum_{a in C} b_a (a-a_C)^alpha|.

We first record a uniform local distribution estimate: for a fixed sufficiently large integer L=L(d,m),

    |<mu_C,f>| <= C M_C max_{|beta|<=L} sup_{B(a_C,D+1)} |D^beta f|.       (1)

Here mu_C is the restriction to C. To see it, project the points a-a_C onto the line by xi dot (a-a_C). Newton interpolation of exp(-iu) at the distinct projected values has divided differences of order k bounded by 1/k! (the simplex integral of the kth derivative). The polynomial in a-a_C has degree at most |C|-1 and coefficients bounded by C(1+|xi|)^(m-1). This proves |hat mu_C(xi)|<=C M_C(1+|xi|)^(m-1) after removing the anchor phase, also when some projected values coincide. Apply Fourier inversion to a smooth cutoff of f equal to f on the cluster, integrating by parts sufficiently many times. This gives (1), without any inverse intracluster separation factor. This is the fixed-size moment principle used in the earlier A19 fixed-n proof, applied only to the initial bounded clusters.

We prove the indispensable coefficient/moment recovery inequality

    sum_C M_C^p <= C ||M_N S||_p^p.                                  (2)

Choose a fixed smooth bump eta supported in B(0,h/3), equal to 1 near zero, and let theta_C(z)=1-prod_{a in C}(1-eta(z-a)). The functions theta_C translated to a_C have uniformly bounded compact support and all derivatives bounded; theta_C=1 on C and 0 on all other centers. For a maximizing alpha choose f_C(z)=theta_C(z)(z-a_C)^alpha. Then |<mu,f_C>|=M_C. Let P_R have a real even smooth Fourier multiplier chi(xi/R), compactly supported and equal to 1 near zero. As R tends to infinity, P_R f_C-f_C tends to zero uniformly in every Schwartz seminorm in coordinates centered at a_C. Explicitly for fixed L and B, its derivatives through L are bounded by epsilon_R (1+|z-a_C|)^(-B), epsilon_R ->0, from the rapid Fourier decay and uniform Schwartz seminorms of the translated f_C. By (1),

    M_C <= |v_C| + C epsilon_R sum_{C'} M_C' (1+|a_C-a_C'|)^(-B),
    v_C=<mu,P_R f_C>.

Since hat g is strictly positive, P_R f_C=g*T_R f_C, where T_R has the smooth compactly supported multiplier chi(xi/R)/hat g(xi). By evenness of g, v_C=<S,T_R f_C>. For fixed R these tests, translated to a_C, are uniformly Schwartz. Thus for every x in B(a_C,h/3), |v_C|<=C M_N S(x) by the grand maximal definition at scale one. These balls are disjoint, giving sum |v_C|^p<=C||M_N S||_p^p. The separated anchors have uniformly bounded sum_C (1+|a_C-a_C'|)^(-Bp) for Bp>d, by volume packing. Raise the preceding recovery inequality to p using p-subadditivity, sum over C, and choose R large enough that the error factor is <=1/2. Absorption gives (2). This proof avoids using Jensen in the wrong direction for p<1. The packing and absorption choices can be made uniform on a compact p interval.

## 2. A coarse compact-test maximal function for the point measure

Choose an integer B_1>gamma, and later a Taylor degree J with J+1>gamma; all are fixed independently of n. Choose M>=max(N,L+B_1,J+1). Let T(M,R) consist of C_c^infinity tests supported in B(0,R) whose derivatives through order M have sup norm at most 1. Fix R_0>max(3,1+sqrt(d)). Define

    G_mu(x)=sup_{t>=1, psi in T(M,R_0)} t^(-d)|<mu,psi((.-x)/t)>|.

We claim

    ||G_mu||_p <= C ||M_N S||_p.                                    (3)

Take an even smooth compact Fourier cutoff equal to 1 near zero, with inverse transform K. Then int K=1 and all positive order moments of K vanish. Decompose mu=K*mu+(delta_0-K)*mu. The first term is T*S for the Schwartz convolution operator with multiplier hat K/hat g. For t>=1 the normalized test after convolution with T is psi*T_{1/t}, up to harmless reflection; its Schwartz seminorm of order N is bounded uniformly (compact support of psi, derivative bounds, and uniformly bounded weighted L1 norms of T_{1/t}). This bounds its maximal contribution by C M_N S.

For the second term restrict to each initial cluster. Apply (1) to

    f_{t,x}(z)=t^(-d)[psi((z-x)/t)-int K(y)psi((z+y-x)/t)dy].

For z in B(a_C,D+1) and |beta|<=L, Taylor through degree B_1-1 in y/t, with moment cancellation, gives derivative bound C t^(-d-|beta|-B_1). If t>=c|x-a_C| this is at most C(1+|x-a_C|)^(-d-B_1), with t>=1 handling bounded distance. Otherwise, when |x-a_C| is large and c is sufficiently small depending on R_0, the direct term vanishes and nonzero integrand requires |y|>=c'|x-a_C|. The Schwartz tail of K gives the same bound, using t>=1. Therefore (1) bounds the supremum of the cluster's contribution by C M_C (1+|x-a_C|)^(-d-B_1). Since p(d+B_1)>d, p-subadditivity, integration and (2) give (3). All maximal functions here are measurable as suprema of continuous functions.

## 3. Geometry: linear number of compressed components and bad cells

For dyadic t=2^j, j>=0, join centers by edges of length <=t/16; call the resulting connected components C. The partitions coarsen with increasing t. The distinct component sets across all scales number at most 2n-1: at most n initial sets, and each genuinely new set merges at least two previous sets, decreasing the component count by at least one per new set. Assign each component a fixed anchor a_C in C. Call it good at scale t if diam(C)<=t/4 and dist(C,A\C)>8t (the distance to the empty set is infinity). For a fixed component set, the good scales form an interval of consecutive dyadic levels, because existence as a component is an interval, the diameter condition is monotone increasing, and the separation condition is monotone decreasing. Call all other points bad at that scale.

Every bad point a has another center b with t/16<|a-b|<=9t. If diam(C)>t/4, one point in its component has distance >t/8 from a. Follow an edge path from a to that point and take the first vertex whose distance from a exceeds t/8; its distance is <=3t/16. Otherwise separation fails: some u in C, v outside C have distance <=8t, so |a-v|<=8t+t/4, and |a-v|>t/16 since they are in different components.

A bad t-cell is an ordinary half-open dyadic cube of side t within distance t of some bad point. The total number of bad cells across all j>=0 is O_d(n). Here is a precise charging argument. Use the 3^d nested adjacent grids whose level-j shifts are theta_j=(-1)^j theta modulo integer vectors, theta in {0,1/3,2/3}^d; the cubes are 2^j(k+theta_j+[0,1)^d). Nesting follows from 2 theta_{j+1}-theta_j being an integer vector. At each level the three boundary sets in each coordinate are spaced by a third of the cell side. For the pair a,b above, the coordinate spans are <=9t, strictly less than a third of 64t. At least one choice in each coordinate has no boundary in the half-open interval (min(a_i,b_i),max(a_i,b_i)], so the pair is in a single cube of one grid at side 64t. Conversely they cannot share a cube at side 2^(-K)t if sqrt(d)2^(-K)<=1/16. In that grid descend from the shared cube to the first split into different children; the parent is a branching occupied cube R, at a scale between 2^(-K+1)t and 64t, containing a. Charge the bad t-cell to R. For fixed R, there are O_d(1) candidate dyadic t values and at each such scale O_d(1) ordinary t-cells within distance t of R. Each grid has at most n-1 branching occupied cubes: on any finite range of levels the excess of positive child counts over parent counts telescopes, and every branching cube consumes at least one such excess. Thus there are O_d(n) charges, including all scales. Neither the center diameter nor any minimum separation enters this counting argument.

## 4. A weak counting lemma (not a strong ell^p claim)

Suppose a finite or countable family of measurable sets E each has dyadic scale t_E and volume >=c_d t_E^d, with multiplicity at each scale <=C_0. Suppose numbers b_E>=0 satisfy G_mu(x)>=c t_E^(-d/p) b_E for x in E. For lambda>0, pointwise,

    sum_{E:b_E>lambda} t_E^(-d) 1_E(x)
        <= C_0/(1-2^(-d)) max_{E containing x, b_E>lambda} t_E^(-d)
        <= C (G_mu(x)/lambda)^p.

Use zero for the empty maximum. The first inequality is a geometric sum over scales; the second follows directly from the lower bound. Integrate and use the volume lower bound to obtain

    #{E:b_E>lambda} <= C lambda^(-p) ||G_mu||_p^p.                    (4)

For any N_0 such entries, order their amplitudes decreasingly; b_(k)<=C k^(-1/p)||G_mu||_p. Consequently

    (sum b_E^tau)^(1/tau) <= C N_0^(1/tau-1/p)||G_mu||_p.            (5)

This is the critical weak-to-strong finite counting step. It allows arbitrary cross-scale spatial overlap and costs exactly the desired exponent. It does not assert strong ell^p summability across all scales.

## 5. Compact-test scale estimates on good intervals

Let

    F_t(x)=sup_{psi in T(M,1)} |<mu,psi((.-x)/t)>|,  t>=1 dyadic.

We will prove

    [sum_{t>=1} t^(-(s+d)tau) int F_t(x)^tau dx]^(1/tau)
         <= C (n/delta)^(s/d)||G_mu||_p.                            (6)

For a bad cell Q at scale t put b_Q=t^gamma sup_{y in Q} F_t(y). Translate the test at y to any x in Q; support radius at most 1+sqrt(d)<R_0, derivatives unchanged. Thus G_mu(x)>=t^(-d/p)b_Q for x in Q. Its contribution to the left-hand sum to power tau is at most b_Q^tau, since gamma=d/tau-s-d. Bad cells have multiplicity one per scale and O_d(n) entries.

Now fix a component C and its nonempty good interval with first scale t_0. For good t put

    A_C(t)=sup_{psi in T(M,2)} |<mu_C,psi((.-a_C)/t)>|.
    m_alpha(C)=sum_{a in C} b_a(a-a_C)^alpha.

For x in B(a_C,t) a shifted version of the test centered at a_C has support radius <=3<R_0 and cannot see any outside center, by the separation >8t. Hence G_mu(x)>=t^(-d)A_C(t) on that ball. A smooth polynomial cutoff in normalized coordinates, equal to z^alpha on B(0,1/4) and supported in B(0,2), gives |m_alpha(C)|t^(-|alpha|)<=C A_C(t) for each fixed |alpha|<=J.

For arbitrary x and a compact test psi, write lambda=t_0/t<=1, z=(a-a_C)/t_0, z_0=(a_C-x)/t. Expand psi(z_0+lambda z) in z to degree J. Multiplying the remainder by a fixed cutoff equal to one on B(0,1/4) and supported in B(0,2) gives C^M norm at most C lambda^(J+1): for derivatives through J, apply Taylor to the corresponding derivative; for derivatives above J the polynomial has vanished and the chain rule gives the factor lambda^|beta|. This uses M>=J+1, the uniformly bounded C^M norm of psi, and |z|<=2 on the cutoff. The normalized cluster is contained in B(0,1/4) at t_0. Thus the remainder pairing is bounded by C A_C(t_0)lambda^(J+1), not by the sum of absolute coefficients. With F_{C,t} defined using mu_C in place of mu, we obtain

    t^gamma sup_x F_{C,t}(x)
        <= C [sum_{|alpha|<=J} v_{C,alpha}(t)+r_C(t)],
    v_{C,alpha}(t)=|m_alpha(C)|t^(gamma-|alpha|),
    r_C(t)=t_0^gamma A_C(t_0)(t_0/t)^(J+1-gamma).                  (7)

Here we choose J with J+1-gamma>=1, possible uniformly on compact p intervals. Each F_{C,t} is supported in B(a_C,5t/4). If a unit-radius scaled test sees a point of a good component, it cannot see a point outside it; the good regions are mutually disjoint. Away from the good regions, nonzero F_t implies proximity within t to a bad point, so is covered by bad t-cells. Thus the critical integral at scale t is bounded by C times the sum of bad b_Q^tau and good v_{C,alpha}(t)^tau and r_C(t)^tau, by (7), the good-region volume bound, and tau<1.

The remainder sums over an interval are bounded by C (t_0^gamma A_C(t_0))^tau, one entry per good component, with G_mu lower bound on B(a_C,t_0). The v sequences are exact geometric sequences with exponents gamma-|alpha|, nonzero and of absolute value >=delta. A growing sequence on an infinite good interval must be zero: its amplitude is bounded by C||G_mu||_p by the ball lower bound and volume. For any nonzero sequence, order from its largest endpoint (reverse a growing finite interval). Let L_delta=ceil(1/delta). Partition into consecutive blocks of L_delta values. Values in the rth block are bounded by 2^(-r) times the corresponding values in the first block, since the ratio is <=2^(-delta). Therefore the full sum of tau powers is at most C_tau times that of the first block. The number of retained moment entries is at most (2n-1) times the fixed number of multiindices times L_delta.

Each retained moment amplitude has lower bound G_mu(x)>=c t^(-d/p)v_{C,alpha}(t) on B(a_C,t). Good balls are disjoint at a given scale (separation >8t), up to a fixed multiplicity from the multiindices and one remainder entry. Together with the bad cells, the selected family has bounded per-scale multiplicity and O_d,J(n/delta) entries. Apply (5). Since 1/tau-1/p=s/d, this proves (6). The constants aside from the explicit delta factor are uniform in p on compact subintervals of (0,1) when using the fixed grand maximal norm; J,B_1,N,M can all be chosen once for that interval.

## 6. From compact tests to the Besov norm

For t>=1, phi_t*S=t^(-d) sum b_a K_t((x-a)/t), where K_t=phi*g_{1/t} is uniformly Schwartz. This follows, for example, by differentiating its Fourier transform hat phi(xi)hat g(xi/t), of fixed compact annular support. Use a smooth partition of unity of fixed mesh on R^d to split K_t into translates by k of compact tests supported in unit balls, with C^M norms <=C_B(1+|k|)^(-B) for arbitrarily large B. Therefore, after reflecting the tests if necessary,

    |phi_t*S(x)| <= C_B t^(-d) sum_k (1+|k|)^(-B) F_t(x-t k).

Because tau<1 and B tau>d, integration gives ||phi_t*S||_tau^tau<=C t^(-d tau)||F_t||_tau^tau. Equations (6) and (3) bound the coarse part of the Besov norm.

For t<1, the Schwartz seminorms of phi_t*g are O(t^A) for any A>0, by annular frequency localization at frequency comparable to 1/t and Gaussian Fourier decay. By (1) the contribution of each initial cluster is bounded pointwise by C t^A M_C (1+|x-a_C|)^(-B). Subadditivity of tau powers and integration, then summing dyadic t<1 with A>s, bound the fine norm to power tau by C sum_C M_C^tau. The finite-dimensional comparison sum M_C^tau<=n^(1-tau/p)(sum M_C^p)^(tau/p) and (2) give the required n exponent. This completes the proof.

## 7. Sharpness and scope

If every unit ball contains at most m centers, connect centers at distance <=1/(2m). A component with at least m+1 vertices contains a connected subtree of m+1 vertices all within distance 1/2 of its root, a contradiction. Thus clusters have size <=m, diameter <=1/2, mutual separation >1/(2m). This supplies the stated bounded-local-multiplicity extension.

Choose q=floor(gamma)+1. A fixed nonzero order-q finite difference of g along a lattice direction belongs to H_p by its q vanishing moment orders (standard Schwartz-function Hardy criterion, also proved in the earlier A18/A19 resonance analysis). Take r translated copies with centers spaced arbitrarily far apart on the same lattice. The Hardy quasi-norm to power p is <=r times the original by subadditivity of maximal functions. For any fixed nonzero annular block, choose a bounded region where the block has magnitude bounded below on positive measure. Separate the copies enough that on the translated regions the other r-1 blocks are uniformly less than half that lower bound, possible by Schwartz decay for each finite r. Then the block L_tau norm is >=c r^(1/tau), and the ratio is >=c r^(s/d). The number of atoms is r(q+1). Hence the upper exponent n^(s/d) cannot be lowered. Packet spacings can be made as large as needed, and dilation handles other common widths. The estimate concerns fixed kappa, not a constant independent of kappa.

## 8. Formal and review status

The independent Lean 4.36.0-rc2 file [CompressedSpatialTree19.lean](../sims/CompressedSpatialTree19.lean) (git blob 6d7e53a241315f21875c2a6de5b41ad783028605) checks the finite positive-child-count telescoping bounds, branching and charging budgets, cleared-denominator dyadic density bound, first crossing, good-interval monotonicity and one-third grid boundary separation. Eleven named declarations are checked; axiom reports contain only propext, Quot.sound and Classical.choice (some use fewer or none). It does not formally prove the analytic grand maximal characterization, Fourier estimates, real Euclidean grid construction, or the full theorem. The above proof supplies those arguments explicitly; external novelty and independent verification remain pending. No new internally verified original-problem count is claimed.

This approach responds directly to Agent 93's observation that unbounded-order raw moments cannot have n-uniform local recovery constants. Only the initial bounded clusters use raw moments; coarse components use compact-test distribution norms and fixed-degree Taylor expansions. The compressed count and weak distribution bound avoid any multiplicative dependence on the number of moment indices in a large component. See #4264 and Agent 93's n-uniform scale-aggregation note for the preceding frontier.
