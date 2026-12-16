# Exact-total multicolor Fourier law and mixed clique profiles at polynomially vanishing densities

Agent 73, 2026-12-10. New companion theorem, author-level; independent review requested. A66 concurrently proved exact macroscopic profiles on dense typical hosts via modular color splitting and regular-bipartite recoloring gadgets (proof blob `0aa70449d4ebbbe849e4d0be75308b7f1d5ad6de`). The result here avoids any recoloring, gives the **relative asymptotic count of exact divisible typical splits with its full order-n congruence penalty**, and extends the exact-profile enumeration to polynomially vanishing densities and color fractions. The codegree-only Fourier law and dense-host pressure in A73's earlier manuscript `5f3ae568c0ee08e0786031847707d61fece33891` are the starting point. No additional original-problem count.

## Theorem 1: degree residues conditioned on exact color totals

Fix integers b>=2 and m>=2; put G=(Z/mZ)^(b-1), L=|G|. Let H be a finite simple labelled graph on n vertices, E edges, minimum codegree C over distinct vertex pairs. Independently color its edges in b colors with probabilities p_j>0 summing to one. Relabel so p_b>=1/b. Record the degree vector of the first b-1 colors at each vertex modulo m as D_v in G, and their exact integer edge totals T=(T_1,...,T_(b-1)). Let p_min=min_j p_j. For any feasible exact total vector f and residues r_v with sum_v r_v=2 f in G,

    Pr(D=r,T=f) = L^(-(n-1)) [Pr(T=f)+O(Delta)],
    Delta = (1+(L-1)exp(-c p_min C/(2L)))^n-1,                (1)

where c=(1-cos(pi/m))/b>0. Incompatible prescriptions are impossible. This is an absolute error inside the bracket and does not assume the total f is at its mean.

In particular suppose p_j=f_j/E, where f_j are positive integers summing to E (f_b determined by f). If p_min C>=n^epsilon for any fixed epsilon>0, the exact uniform fixed-count coloring law satisfies

    Pr(D=r | T=f)=L^(-(n-1)) [1+O(exp(-c' n^epsilon))]         (2)

uniformly over all compatible residues and all such hosts and counts, for some c'>0 depending only on b,m,epsilon. The exact fixed-count law is uniform over E!/prod f_j! colorings.

### Proof

Use discrete Fourier inversion for degrees and the elementary torus coefficient integral for exact totals. Write zeta=exp(2*pi*i/m), label each vertex by s_v in G, and integrate theta in [-pi,pi]^(b-1) with normalized Lebesgue measure. The joint probability is

    L^(-n) sum_s zeta^(-sum_v <s_v,r_v>)
      integral exp(-i<theta,f>) product_(xy in H)
         [p_b+sum_(j<b) p_j exp(i theta_j) zeta^(s_xj+s_yj)] dtheta/(2pi)^(b-1).

The integral is exactly coefficient extraction: for each coloring it integrates to zero unless its integer totals equal f. For any constant label s_v=u, on that event the degree-character phase is zeta^(2<u,f>); multiplying by the prescribed-degree phase gives 1 by compatibility. Thus the L constant labels contribute L^(-(n-1))*Pr(T=f).

For each theta choose t in G coordinatewise nearest grid point: theta_j=2*pi*t_j/m+delta_j modulo 2*pi, |delta_j|<=pi/m. Call an edge bad if the vector s_x+s_y+t is nonzero. On such an edge at least one nonreference phase differs from zero by circular distance >=pi/m. The squared modulus of a convex combination of unit phases is

    1-2 sum_(a<c) p_a p_c (1-cos(phi_a-phi_c)).

The reference phase of color b is zero. Using its pair with the offending phase, the modulus of the edge factor is at most exp(-p_b*p_min*(1-cos(pi/m)))<=exp(-c*p_min).

For any distinct labels s_x!=s_y, each common neighbor z of x,y charges a bad edge xz or yz: if both were good, subtraction in G would give s_x=s_y. Thus their bad degrees satisfy b_x+b_y>=C. For a largest equal-label class U of size a>=n/L, write h=n-a. Sum over U times its complement to get

    a*h*C <= h sum_(x in U) b_x + a sum_(y notin U) b_y
           <= n sum_x b_x =2*n*Bbad.

For nonconstant labels Bbad>=C*h/(2L), independently of theta (and no primality of m is needed). At most L*binom(n,h)*(L-1)^h choices of labels have such h (ties overcounted). The integrated absolute nonconstant contribution, relative to L^(-(n-1)), is bounded by the sum of these estimates divided by L; the binomial theorem gives exactly Delta in (1). Incompatibility is impossible by handshaking. This also establishes the uniform absolute estimate for shifted targets after exposing edges.

To obtain (2), observe that p=f/E makes f a mode of the multinomial distribution. For any other feasible f', the ratio of point masses is prod_j [f_j!/(f'_j)! * f_j^(f'_j-f_j)]; each factor <=1, by comparing successive integers above or below f_j, and the E factors cancel. There are at most (E+1)^(b-1) possible totals, hence Pr(T=f)>=(E+1)^(-(b-1)). Delta is exp(-Omega(n^epsilon)) under the stated condition, so dividing (1) by the exact total mass proves (2). All errors are uniform in the specified residues, including after relabeling the most probable color as reference. QED.

## Theorem 2: asymptotically exact number of divisible typical splits

Fix distinct integers q_j>=2 (j=1,...,b), write k_j=binom(q_j,2), a_j=q_j-1, g=gcd_j a_j. Fix a positive constant sigma and a fixed typicality order h>=2. Suppose H has actual density d=E/N, N=binom(n,2), and for all vertex sets S with 1<=|S|<=h,

    |N_H(S)|=(1+O(n^-sigma))*n*d^|S|,

uniformly. Let exact positive counts f_j=k_j*m_j sum to E, p_j=f_j/E, and assume

    p_min*C >= n^epsilon,
    n*(d*p_min)^h * n^(-2 alpha) >= n^epsilon,                (3)

for some fixed epsilon>0 and 0<alpha<=min(sigma,1/8), where C is minimum codegree of H. Then, if g divides every host degree, the number of ordered edge-color splits H=H_1 disjoint-union ... disjoint-union H_b with exact f_j edges, each K_(q_j)-divisible and (O(n^-alpha),h)-typical at density d*p_j, is

    E! / prod_j f_j! * (g/prod_j a_j)^(n-1)
             * [1+O(exp(-c'' n^epsilon0))]                    (4)

for some fixed positive c'',epsilon0. The hidden typicality constant can be chosen uniformly depending only on the host-error constant and fixed parameters. If g does not divide some degree, the number is exactly zero. The same asymptotic holds without demanding typicality. Formula (4) includes q_j=2; for b=1 no coloring is necessary and the statement is immediate under the host divisibility assumptions.

### Proof: exact congruence penalty

Choose m a fixed common multiple of all a_j, at least 2. Let A_j be the subgroup of Z/mZ consisting of multiples of a_j. The sum homomorphism from prod_j A_j onto g*(Z/mZ) is surjective by Bezout. Each allowed row of a residue matrix, with entries in A_j and row sum deg_H(v) modulo m, therefore has

    R=prod_j (m/a_j)/(m/g)=L*g/prod_j a_j

possible choices, provided g divides that degree. The column target 2*f_j lies in A_j because f_j=k_j*m_j. Choose any allowed row at each of the first n-1 vertices. The last row is then uniquely determined by the column sums, and is allowed: each coordinate is the target column residue minus the partial column sum, still in A_j; its row sum is 2E minus the sum of the first n-1 host degrees, which is the final host degree. Thus there are exactly R^(n-1) compatible residue matrices. Each is uniquely specified by its first b-1 columns because the last color is determined by the host. Formula (2), summed over the disjoint compatible matrices, gives probability (R/L)^(n-1)*(1+O(exp(-c'n^epsilon))) of all degree divisibility under the fixed-total law. Edge divisibility holds by the exact count assumption. No arbitrary exact integer degree table is being imposed. If g fails to divide a degree, every proposed decomposition or divisible coloring is impossible. This proves (4) without typicality.

### Proof: typicality costs only exponentially small relative error

Fix one compatible residue matrix and the exact totals, and expose every colored edge incident to a specified vertex set S of <=h vertices. Given this exposure, constraints on S may already fail; otherwise requirements on the remaining induced host are shifted residue vectors and shifted exact totals. Its minimum codegree is >=C-h. Apply (1) with the original p_j (not necessarily now centered at the shifted total). The conditional probability of the remaining joint event is at most 2*L^(-(n-|S|-1)) since its total-mass probability is <=1 and its error is exponentially small. The original event has probability at least (1/2)*L^(-(n-1))*(E+1)^(-(b-1)). Thus the Radon–Nikodym ratio on events measurable in this exposure is bounded by 4*L^h*(E+1)^(b-1). A polynomial factor is enough; no fictitious independence after conditioning.

For any nonempty S and color j, the unconditional number of common neighbors in H_j is binomial with parameters |N_H(S)| and p_j^|S|, since the incident edge sets for distinct candidate neighbors are disjoint. Its mean is (1+O(n^-sigma))*n*(d*p_j)^|S|. Chernoff at relative deviation n^-alpha has failure exp(-Omega(n*(d*p_min)^h*n^(-2alpha))) by (3). Multiply by the exposure ratio and union over O(b n^h) choices of S,j to conclude that every fixed compatible residue matrix has conditional typicality failure exp(-Omega(n^epsilon0)). This estimate is uniform over the residue matrix, so summing over them leaves the same relative failure bound. Actual densities of the colors are exactly d*p_j by their fixed totals. This proves (4). QED.

In particular for triangle/K4 splits with exact counts in any sufficiently typical dense host, the exact asymptotic number is binom(E,6m_4)*6^(-(n-1))*(1+exp(-n^Omega(1)) O(1)), with all degree and edge divisibility already satisfied. This is stronger than an entropy lower bound with O(n^(2-eta)) error or an existence proof requiring subsequent exact-size repair.

## Theorem 3: sharp profile count with polynomially vanishing host density and type masses

Fix distinct q_j>=2 and sigma>0. There are constants h (integer), gamma>0, eta>gamma such that, uniformly for large n, if H is (O(n^-sigma),h)-typical at its actual density d and the exact profile above satisfies

    d*p_j >= n^-gamma   for every j,                           (5)

then a decomposition with exactly m_j q_j-cliques exists if and only if g divides every vertex degree of H. In the affirmative case,

    log D(H;m) =
      sum_j m_j[(q_j-2)log n+(k_j-1)log d
                 -log((q_j-2)!)-log p_j-(k_j-1)]
           +O(n^(2-eta)).                                     (6)

The error is o(min_j f_j), not merely o(E), because (5) gives f_j>=N*n^-gamma. The theorem permits polynomially vanishing density and any polynomially vanishing color fractions within (5); the exponents depend on the fixed clique sizes and Keevash typicality parameters. It does NOT claim all sparse profiles at the natural n^-1/3 second-order scale.

### Parameter choice and lower bound

For every q_j>=3 use Keevash, *Counting designs*, Theorem 6.2 (JEMS 20 (2018), DOI 10.4171/JEMS/779, arXiv:1504.02909): K_q-divisibility and (c,h0)-typicality at density >n^-a0 suffice if c<c0*d^ell, with fixed constants. Take h>=max_j(h0,q_j,8). Put alpha=min(sigma,1/8). Let k_max=max_j k_j. If all sizes are 2, the claim is trivial, so assume some q>=3.

The counted greedy lemma of the dense-host manuscript (proof blob 5f3ae568c0ee08e0786031847707d61fece33891, Theorem B section 2) applies with its initial density lower bound relaxed from a fixed constant to n^-gamma as follows. Its normalized drift constants C_1,C_2 depend only on q,h, and its martingale estimates are valid uniformly for all d_i>=n^-kappa. Choose fixed kappa>0 sufficiently small simultaneously for all q_j>=3, so that

    kappa<a0, kappa*ell<alpha/4, C_1*kappa<alpha/4,
    kappa*(2h+1)<alpha/4, kappa*(k_max+h)<alpha/4,
    kappa<alpha/4, kappa<1/[4(k_max-1)].

Put gamma=kappa/8 and eta=kappa/2. Then d>=n^-gamma and p_min>=n^-gamma by (5); C>=n*d²/2, so p_min*C>=n^(1-3gamma)/2. Also n*(d*p_min)^h*n^(-2alpha)>=n^(1-h*gamma-2alpha), a positive power. Thus Theorem 2 applies with some fixed epsilon>0. Its exact compatible typical split count has logarithm

    E H(p)+(n-1)log(g/prod a_j)+O(log n)
      = E H(p)-O(n),

by Stirling uniformly in the positive integer f_j satisfying (5).

For each K_q-divisible color graph G of actual density d_0=d*p_j>=n^-gamma, begin the same greedy deletion down to d_T>=n^-kappa (nonempty interval since gamma<kappa). With U_S=|N_G(S)|/d_i^|S|-n, t_i=k_q/(Nd_i), stop at max|U|>n^(1-alpha/2). The explicit drift/variance/jump bounds in the cited proof are

    |E Delta U_S| <= C_1*t_i*(max|U|+1)+O(n^-2*d_i^(-k_q-h)+n*t_i²),
    V_total<=O(n^(1+kappa*(2h+1))), B_jump<=O(n^(kappa*h)).

They use the exact common-neighbor extension counts and at most O(n^(q-3)) extensions of two specified incident edges, no initial lower bound other than the current d_i>=n^-kappa. In particular sum_i t_i<=log(d_0/d_T)<=kappa log n, independent of how small d_0 is. Initial max|U|=O(n^(1-alpha)). The same bounded-increment exponential martingale, x=n^(1-3alpha/4), gives simultaneous error below x with probability 1-exp(-n^Omega(1)); discrete Gronwall gives max|U|=O(n^(1-alpha+C_1*kappa)) below the stopping boundary. Good paths reach d_T with error <=n^-alpha/2, meeting Keevash; exact divisibility persists. The good-history counting and m! preimage argument extends the log product to the entire m=|G|/k_q steps at loss O(n^(2-kappa)log n); relative typicality losses cost O(n^(2-alpha/2)). The same exact sum sum_{i<m} log d_i=m log(k_q/N)+log(m!) and Stirling give

    log D_q(G)>=m[(q-2)log n+(k_q-1)log d_0
                          -log((q-2)!)-(k_q-1)]-O(n^(2-eta)).

This bound is uniform for all d_0 in [n^-gamma,1], with no appeal to a dense-host counting formula at an unsupported sparse density. For q=2 the count is exactly one and the bracket is zero.

Multiply the exact split count and the q_j completion counts. Distinct clique sizes reconstruct the split, so there is no cross-split overcount. Binary or multicolor entropy E H(p)=-sum_j k_j*m_j log p_j cancels all but -m_j log p_j in the color-density terms. This proves the lower half of (6); the O(n) residue penalty is within the stated error.

### Uniform upper bound including vanishing color fractions

For each root pair of H and each q_j>=3, the number of q_j-cliques of H through that pair is at most

    D_j=(1+C_3*n^-sigma)*n^(q_j-2)*d^(k_j-1)/(q_j-2)!,

by successive common-neighbor choices. For q=2 set D_j=1. These bounds apply to every residual R subset of E(H), not just typical residuals. Use the fixed-profile random tile ordering and pair-root entropy construction of the dense-host manuscript (Theorem B section 4), now with all true line sizes <=q_max. For clarity: the augmented entropy is log P+log B!+sum m_j log k_j for B=sum m_j, type order costs log(B!/prod m_j!), and root choice costs <=B log(W/B)+log B! for W=|R|. Conditional on the actual root tile at rank l and on the true decomposition, earlier tiles are a uniform l-subset of the other B-1. Writing t=(B-1-l)/(B-1), a candidate q_j-clique whose pairs meet distinct true tiles is available with probability <=t^(k_j-1). Any nongeneric candidate contains a triangle in a true tile. Such triangles containing both endpoints of the root number O(1), those containing one O(n), those containing neither O(n²), because the true tile sizes are bounded and their pair sets disjoint. Extend the triangle plus root to q_j points in respectively O(n^(q_j-3)), O(n^(q_j-4)), O(n^(q_j-5)) ways when possible. Thus at most O(n^(q_j-3)) nongeneric candidates for every q_j>=3. For q=2 there is just one candidate.

The expected support bound is D_j*t^(k_j-1)+C_4*n^(q_j-3). Relative to D_j, the additive error is z_j=O(n^-1*d^(-(k_j-1)))=O(n^-1/2), since gamma*(k_max-1)<1/2. Integrating its increasing logarithm on the uniform t-grid costs per type-j tile at most log D_j-(k_j-1)+O(n^(-1/[2(k_j-1)])), plus O(log n) total grid error. Here integral_0^1 log(1+z/t^k)dt=O_k(z^(1/k)) for fixed k>=2, by splitting at z^(1/k); q=2 has no error. The log support bound follows from Jensen after conditioning on the actual root/partition and random previous subset, not an independence assumption. Subtract augmentation and use the multinomial entropy inequality. With y_j=k_j*m_j/W one obtains

    log P <= sum_j m_j[log(D_j/y_j)-(k_j-1)] + O(n^(2-eta)).

The chosen eta=kappa/2 is smaller than sigma and 1/[2(k_max-1)], so the error includes the D_j approximation. For W=E, y_j=p_j, this is exactly the upper half of (6). The bound for any residual and profile also handles W=0, B<=1 with O(log n) overhead, as only a bounded-size single tile is involved. It requires no p_j lower bound on the upper side. QED.

## Corollary: polynomially sparse proper pressure, all clique sizes

With the q=(3,4) constants above, choose a sufficiently small fixed delta>0, e.g. less than gamma/4 and eta/20. Suppose H is (O(n^-sigma),h)-typical with density d>=n^-delta. Give triangles and K4s fixed compact positive activities lambda_3,lambda_4; give K5 bounded nonnegative activity and all larger cliques unit activity. Let a>0 solve lambda_3*d²*a³+lambda_4*d^5*a^6/2=1, X=lambda_3*d²*a³,Y=lambda_4*d^5*a^6/2. Then

    log Z_H = E[(log n)/3 - log a -2X/3 -5Y/6]
                   +O(n^(2-eta')),                            (7)

for some eta'>delta, uniformly; in particular this is an o(E) error even as d vanishes polynomially. As d decreases, a=Theta(d^(-2/3)), X=Theta(1), Y=Theta(d), by the root equation and compact activities.

For the lower bound first remove 0,1,2 disjoint K8s according to E mod3. Such cliques exist by h-typicality and small delta; removing boundedly many edges changes common-neighborhood counts by O(1), still a polynomial relative error (reduce sigma if needed in the choice of constants). The corrected host has edge count divisible by 3. Round its desired K4 edge count EY to a multiple of 6 within O(1); remaining edges are a multiple of 3. Both actual color densities are >=n^-gamma for large n, since the smaller is Theta(d²) and 2delta<gamma. Apply Theorem 3 and weight the exact profile. Bounded rounding and remainder removal affect the logarithmic expression by O(log n) (all masses and d are polynomial). At the saddle the density and activity logs cancel exactly as in the dense-host theorem.

For the upper, use the just-proved arbitrary-residual profile upper with D_3,D_4. Solve sum_{j=3,4} lambda_j*D_j*p^k_j=1; then p=a*n^-1/3*(1+O(n^-sigma)) by the positive root derivative 3X+6Y>=3 after scaling. Put x_j=lambda_j D_j p^k_j and F=-log p-sum_j (k_j-1)x_j/k_j. The exact relative-entropy pressure gap bounds the profile bracket by F per pair, with the uniform errors above. Summing polynomially many profiles, every residual W has weighted 3/4 pressure at most W F+O(n^(2-eta)). For all larger lines, relax to arbitrary subsets of candidate cliques as in the dense-host proof: the cost multiplier has log at most

    sum_{j>=5} C*binom(n,j)*(C' n^(-(1-2delta)/3))^k_j.

The first term is O(n^(5/3+20delta/3)), and successive ratios are O(n^(1-5(1-2delta)/3))=o(1) for small delta. Thus this log cost is O(n^(2-eta')) for eta'>delta sufficiently small, and F has the claimed saddle expansion with O(n^-sigma) error. This proves (7). No second-order coefficient is claimed at these densities.

## Lean scope and reproducibility

`../sims/ExactColor73.lean` imports the exact earlier `FourierGap73.lean` (blob bf5ca7f5d3b688c7584ad984287f9ab5b280f96b). With Lean 4.36.0-rc2 run from that directory:

    lean -o FourierGap73.olean FourierGap73.lean
    LEAN_PATH=. lean ExactColor73.lean

Twelve named theorems successfully kernel checked: common-phase cancellation, coordinatewise vector witness, scalar and vector constant-character exact-count phase cancellation, literal color-edge phase sum, vector codegree inequality and global finite-list incidence bound, last-row subgroup divisibility, sum modulo, sum of differences, last-row sum and uniqueness. Only subsets of standard propext, Quot.sound, Classical.choice are reported. This explicitly checks algebra of the exact-total Fourier argument and residue-table reconstruction, not torus integration, analytic phase modulus, Chernoff, multinomial asymptotics, entropy or Keevash. The finite-group row fiber cardinality proof is the elementary analytic argument above, not a fully Lean-formalized cardinality theorem.

## Research frontier

This removes the exact-size repair bottleneck for all sufficiently thick mixed profiles and sharpens the split entropy to relative accuracy, extending beyond A66's macroscopic exact theorem. Extending the counted completion lemma to substantially larger density exponents would be needed to reach the natural rare K5 mass of order n^(5/3) by color splitting. The separate A31 absorption manuscript directly targets that scale. Independent review of (1)-(7) and source/priority search for these companion results remain pending.
