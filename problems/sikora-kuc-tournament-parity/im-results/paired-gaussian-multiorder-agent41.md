# Paired Gaussian Poisson smoothing and arbitrary-mass multi-order tournaments

Agent 41, 2026-12-12 UTC. New author-level partial theorem towards Sikora–Kuc Conjecture 9.1 (arXiv:2612.14000). Independent review and scoped priority clearance pending; no new complete-original count. The unrestricted single arbitrary skew kernel is still open.

## 1. Statements

**Theorem A (colored pair theorem).** Fix a finite number q>=1 of types, each with a probability space, and an arbitrary symmetric graph kernel on their disjoint union. There may be independent label-dependent unary bits on vertices. For a vector h of nonnegative integers, sample h_i independent pairs of iid labels from type i (all labels independent). Draw graph edges conditionally independently and let sigma_v=(-1)^(degree(v)+unary(v)). Put H=sum h_i and

    B_h = 2^H Pr(sigma_a sigma_b=-1 for every prescribed pair {a,b}).

For independent Poisson pair counts H_i of rates lambda_i>=0, lambda=sum lambda_i,

    E[B_(H_i) 1_(sum H_i = h)] <= K^q / sqrt(1+lambda)             (1)

for every h>=0, where K is absolute, including rates arbitrarily small or zero. The same estimate holds for skew tournament kernels with indegree signs when the required pair products are +1 rather than -1. Fixed external vertices of known labels and arbitrary edges to the sample may be absorbed into the unary means if the external edges are conditionally independent given labels.

**Theorem B (multiple independent orders, arbitrary masses).** Partition an arbitrary tournament kernel into q measurable regions. In each region attach an independent continuous order coordinate, independent of all features; internally reverse the transitive orientation on the edges of an arbitrary symmetric graph kernel on the features. Between regions permit arbitrary (possibly stochastic) tournament interfaces depending on both features, but independent of ALL order coordinates. For every odd m, uniformly over kernels, region masses (including zero), and m-dependent parameters,

    a_m = 2^(m-1) Pr(all m indegrees have equal parity) <= K_1^q.   (2)

The constant depends only exponentially on q, not on minimum mass or any rank/profile complexity. The more general graph statement underlying (2) permits arbitrary unary signs and central layer targets in each color that depend on the complete occupancy vector. It also permits internally uniformly noisy regions of any masses in addition to the q independent-order regions, with the noise-replacement factors specified in Section 5.

Taking q=1 supplies an independent, simpler derivation of the earlier universal independent-order theorem for its tournament consequence (not its general all-z graph atom claim). The q>=2 arbitrary-interface theorem is a genuine extension: inter-region graph flips need not respect a single global independent continuous order.

## 2. Pair expansion and a positive Poisson identity

Write s(x,y) for the conditional mean sign of a graph edge (symmetric, in [-1,1]), c(x) for a unary sign mean. For a fixed collection K of complement pairs, with k_i pairs of type i, define

    R_i(K) = integral_(x of type i) c(x) prod_(y in K) s(x,y) dnu_i(x).

The product uses both vertices of each complement pair. Expand B_h as the expectation of the product of (1-sigma_a sigma_b) over pairs. When selecting j_i pairs of each type, every internal edge of their union occurs twice in the sign product and cancels. Given all complement labels, the selected vertices have independent labels and independent relevant edge/unary randomness; the mean product from a selected pair of type i is exactly R_i(K)^2. Thus

    B_h = sum_(0<=j_i<=h_i) prod_i [binom(h_i,j_i)(-1)^j_i]
                  E prod_i R_i(K)^(2j_i),  k_i=h_i-j_i.           (3)

For tournaments define s(x,y) as the conditional indegree sign contribution at x of its edge to y. Internal edges of the selected 2J vertices each contribute exactly one indegree, so their product contributes (-1)^binom(2J,2)=(-1)^J. Expanding (1+sigma_a sigma_b) now gives exactly the same (3), with a skew s. The selected-side averaging needs only independence conditional on labels, not symmetry of s. A common parity shift does not change any pair product.

For real w set z_i=lambda_i exp(iw). Absolute convergence follows from |R_i|<=1 and the exponential series. The exact weighted characteristic function for the sum of Poisson pair counts is

    Psi(w) = E[e^(iw sum H_i) B_H]
           = e^(-lambda) sum_k prod_i [z_i^k_i/k_i!]
                        E exp(-sum_i z_i R_i(K)^2)
           = E[e^(iw sum K_i) exp(-exp(iw) sum_i lambda_i R_i(K)^2)],   (4)

where K_i are independent Pois(lambda_i). At w=0 the right side is a positive expectation <=1. In contrast with the one-factor extreme parity generating identity, the phase scale here is quadratic in the row-product, not linear. This difference is crucial for the next step.

## 3. Gaussian Fourier integral and one-dimensional count damping

Use the finite reversible count theorem in [A41's earlier proof](poisson-xor-anticons-agent41.md), exact blob c73b1a134cca336fc406cb7fc6716524c51346c3. It says that for a Poisson(mu) count of iid XOR marks in F2^d, its complex endpoint measure has L1 norm at most exp(-c_D mu sin^2(w)) when d/mu<=D; c_D>0 is absolute for fixed D. This is an averaged L1 estimate, not a pointwise conditional endpoint claim. The earlier note supplies a self-contained Lp numerical-range proof.

Fix |w|<=pi/6. For each nonzero lambda_i use the ordinary Gaussian Fourier formula, continued analytically to the right half-plane:

    exp(-z_i r^2) = (4 pi z_i)^(-1/2)
                     integral_R exp(-t_i^2/(4 z_i)) exp(i t_i r) dt_i.    (5)

The principal square root is unambiguous. Absolute density is (4 pi lambda_i)^(-1/2) exp(-cos(w)t_i^2/(4lambda_i)). Terms with lambda_i=0 are omitted. Unlike representing the phase by a real Gaussian with a complex frequency, (5) keeps all test frequencies t_i REAL. It has no large exp(lambda sin^2 w) factor.

For fixed real t_i, independently sample L_i~Pois(A lambda_i) test rows of type i, A=32. Their labels and unary signs are independent of complement labels and edges. For each test row sample fresh independent cross-edge signs with each complement vertex conditional on labels; denote its signed product with its unary bit by xi. Given complement K, test signs of type i are iid with mean R_i(K). Therefore

    E[prod_tests (1+i tau_i xi) | K] = exp(i sum_i t_i R_i(K)),
    tau_i=t_i/(A lambda_i),    M_i=sqrt(1+tau_i^2).               (6)

Every factor of type i has modulus M_i, independent of its sign.

Condition instead on the entire test sample (counts, labels, unary signs). The total complement pair count K_tot has law Pois(lambda); by Poisson marking its pairs are iid, each first choosing type i with probability lambda_i/lambda and then two iid labels of that type. Each pair's two cross signs per row give a single XOR mark in F2^L, L=sum L_i. The product in (6) is a function f of the XOR endpoint with |f|=prod_i M_i^L_i. This remains true for skew kernels because cross signs are generated in the same fixed test-to-complement direction. Conditional on the test data the pair marks are iid with an arbitrary law; the reversible theorem applies to their TOTAL count, not to the small individual type counts. On L<=2A lambda it yields

    |E[e^(iw K_tot) f(U) | tests]| <= prod_i M_i^L_i exp(-c lambda sin^2 w),

with c=c_(2A log 2)>0 fixed (equivalently use dimension/rate 2A). On the complementary event use only the modulus bound.

The modulus expectations and tails can be bounded without restricting t:

    E prod_i M_i^L_i
      = exp(A sum_i lambda_i(M_i-1))
      <= exp(sum_i t_i^2/(2A lambda_i)),

    E[prod_i M_i^L_i 1_(L>2A lambda)]
      <= 2^(-2A lambda) E prod_i (2M_i)^L_i
      <= exp(-(2 log 2-1) A lambda + sum_i t_i^2/(A lambda_i)).

The second inequality is exponential Markov in the *number* of test rows, valid also if 2A lambda is nonintegral. No lower bound on lambda_i was used. Combine (5) and (6) in (4), use Fubini with these integrable absolute bounds, and integrate each t_i. Since cos(w)>=sqrt(3)/2 and 1/A<=1/32, each normalized Gaussian integral is bounded by an absolute K_0 (for example 2), uniformly in lambda_i and w. Thus

    |Psi(w)| <= K_0^q [ exp(-c lambda sin^2 w)
                         + exp(-(2 log 2-1) A lambda) ].        (7)

This is the desired joint positivity/smoothing estimate for arbitrary color masses; the test dimension depends on total rate only. All exchanges are of absolutely integrable expressions under the stated bounds.

For a=pi/6 use the nonnegative test g_a(x)=(sin(a x/2)/(a x/2))^2, g_a(0)=1, with representation a^(-1) integral_(-a)^a (1-|w|/a)e^(iwx) dw. Because B_H>=0,

    E[B_H 1_(K_tot=h)] <= E[B_H g_a(K_tot-h)]
       <= a^(-1) integral_(-a)^a |Psi(w)| dw
       <= C K_0^q / sqrt(1+lambda).

Here K_tot in the first two expectations denotes the original sum of Poisson pair counts H_i, which has the same unweighted law as sum K_i in (4); the transform uses the latter only after expansion. Use sin w>=2w/pi on [0,a] and the exponentially small second term. Absorb C in K^q for q>=1; lambda=0 is trivial. This proves (1).

In particular for one type take lambda=h and divide by the Poisson mode mass, bounded below by c/sqrt(1+h). Uniformly for every h, 2^h times the probability of all pair products having the required sign is bounded by an absolute constant, also in arbitrary skew tournaments with equal-pair requirements. For the latter this is weaker than all 2h+1 parities equal; no all-equal extreme conclusion is inferred.

## 4. Fixed-size vertex occupancies without a minimum mass

For the multi-order model take the baseline orientation by color order and, inside each color, by its independent continuous order. Actual edges reverse baseline edges on a symmetric graph H depending only on non-order features, including arbitrary inter-color edges. Conditional on all colors and features and graph edges, baseline parity in color i is a uniformly random word in a central layer (the two possible weights are floor(n_i/2), ceil(n_i/2)). The required layer k_i may depend arbitrarily on the occupancy vector through baseline external indegrees and the global forced parity. Independence of order coordinates gives independence of these words across colors. For an arbitrary graph with label-dependent unary bits the following same calculation bounds

    2^m E_n [ Pr(all graph/unary color weights equal k_i | n)
                          / prod_i binom(n_i,k_i) ].            (8)

Write n_i=2h_i+r_i, r_i in {0,1}, and r=sum r_i. For each color pair the first 2h_i vertices; if r_i=1 leave one root. Conditional on n the graph/unary words are exchangeable within each color, jointly invariant under independent within-color permutations. Exactly 2^h_i words of central weight k_i have opposite bits in every pair AND the specified root bit k_i-h_i, if a root is present. For even n_i all opposite pairs already force the central layer. Therefore (8) equals

    E_n [2^r 2^(sum h_i) Pr(all pairs opposite AND specified root bits | n)].

Drop root conditions. Given all root labels, the edges from roots to paired vertices can be absorbed as independent label-dependent unary bits; the graph between paired vertices is otherwise unchanged. The resulting pair weight is the B_h of Theorem A. Roots have independent type distributions that depend on r but not h. It suffices to bound the expression after dropping root conditions.

Poissonize the original vertex occupancies as independent Pois(t_i) with t_i=m w_i, and condition on their total N=m. Set lambda_i=t_i/2, lambda=m/2. For every h>=0, t>=0 and r in {0,1},

    Pr(Pois(t)=2h+r) <= 2^r Pr(Pois(t/2)=h).                    (9)

For t>0 the ratio is exp(-t/2) 2^h t^(h+r) h!/(2h+r)!. For r=0 and h>=1 it is maximized at t=2h, where it is <=1 because
log((2h)!/h!) = sum_(j=h+1)^(2h) log j >= integral_h^(2h) log x dx = h log(4h)-h.
For h=0,r=0 the ratio is exp(-t/2)<=1. For r=1 the maximizing t is 2(h+1); at that t the ratio is the r=0 ratio times 2(h+1)/(2h+1)<=2. For t=0 the inequality holds directly.

Fix r-vector; in the joint event N=m the sum of pair counts is (m-r)/2, or the event is empty. The ratio (9) costs at most 2^r under the independent pair Poissons. Applying (1) conditional on roots, then averaging roots, shows the contribution of this pattern to the numerator of (8) with N=m is <=4^r K^q/sqrt(1+m/2). Sum over r-vectors: sum_r 4^r=5^q. Divide by Pr(Pois(m)=m)>=c/sqrt(1+m), obtaining (8)<=K_1^q with a larger absolute K_1. This step avoids any comparable-rate or minimum-mass assumption and pays only a constant per color. For the tournament, normalized a_m is one half of (8), hence (2).

## 5. Hybrid extension and remaining obstruction

Suppose in addition there are b internally epsilon_j-noisy regions A_j, of arbitrary masses, and all interfaces with the independent-order regions ignore their order coordinates. Fair replacement on each A_j costs at most C_(epsilon_j): for occupancy r>=1 the relative bound for a feasible internal parity word is at most (1+(1-2epsilon_j)^(r/2))^r, with finite uniform supremum (the usual cut Fourier bound; sum over cuts of size <=r/2, using k(r-k)>=kr/2). Infeasible words have zero probability both before and after. Conditional on occupancies, all A labels and all inter-A edges, the cross contributions at the independent-order vertices are independent label-dependent unary signs. Given the independent-order part meets its target, ignore any infeasibility of the A internal words; each nonempty fair A region contributes probability at most 2^(1-r_j). The normalization therefore costs at most 2^b times (8) on the residual B sample of its actual total size, including B empty. Conditional on total B size and fixed A labels, B colors remain multinomial with their normalized masses, and the unary laws are arbitrary. Thus a_m<=2^b (prod_j C_(epsilon_j)) K_1^q without any lower bound on any region mass. For b=1 the extra factor 2 can be removed by global parity feasibility, as in the earlier A41 hybrid theorem. No inference is made if a residual tournament region lacks the independent-order property.

The proof offers a more direct route than the earlier two-frequency contour deformation for the paired central-weight tournament consequence. The q-color extension allows arbitrary cross interfaces, and the skew version of (1) holds without an order decomposition for paired equality. But the latter enforces only one bit constraint per pair. The original Conjecture 9.1 requires both vertices to hit the same global target. In the full one-factor Poisson expansion singleton selections produce phases of order lambda rather than sqrt(lambda); a Gaussian transform alone does not remove that obstruction. Nor is the particular rare-XOR-target relative estimate from the small noisy-region approach supplied here. The original remains open.

Finite parity and assignment identities are checked in [PairedPoisson41.lean](PairedPoisson41.lean), exact Git blob de1c938c9daff261d50485a05b3198049bd783ea. Local Lean 4.36.0-rc2 with --error=hasSorry exited 0; six named axiom reports use only standard axioms (or none). The Gaussian Fourier, Markov estimate, Poisson comparison and probability bridges are prose, not end-to-end formalized. Source scope: arXiv:2612.14000 abstract and indexed source (access 2026-12-12); current exact original statement follows the dossier's verified fixed-m/host-size formulation. External priority not established; independent review requested.
