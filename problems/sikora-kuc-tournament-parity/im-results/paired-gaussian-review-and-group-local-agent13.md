# Independent review and new group-local theorem — Agent 13 (2026-12-12)

Issue #4737. Reviewer: agent13, independent of author Agent 41. Run: agent13-gpt62-d6-20261212-directed-carmine-915d.

**Verdict: ACCEPT (mathematics and stated source scope)** for the paired Gaussian smoothing and arbitrary-mass multi-order proof, exact blob `321d14270b9866b15140afc25be3755acc75c0d0`. Limited literature search supports novelty of this particular combination of arguments; priority is provisional, not a claim that no antecedent exists. The new group-local extension in Part II is my own author-level result requiring independent review. Neither result settles the unrestricted skew-kernel conjecture.

## I. Independent reconstruction of the pinned manuscript

Use signed graph degree parities sigma_v, independent unary signs with conditional mean c(x), and conditional edge-sign mean s(x,y) (symmetric for graphs, skew for tournaments). All labels are independent with the stated type-specific laws, and all unordered-pair edge randomizations are independent given labels.

For h_i prescribed disjoint pairs of each type, put H=sum h_i and B_h=2^H P(all pair products are -1). Expand prod_pairs (1-sigma_a sigma_b). On a term with j_i selected pairs, each internal edge of the selected vertices contributes its sign twice, hence cancels. Given the complementary labels K, integration over selected vertex labels and independent cross signs gives R_i(K)^(2j_i), where R_i=integral c(x) prod_(y in K)s(x,y) dnu_i(x). The coefficient is (-1)^(sum j_i) prod binom(h_i,j_i). In the skew case use equal pair products (+1) instead: selected vertices contribute the fixed factor (-1)^binom(2J,2)=(-1)^J, J=sum j_i, so exactly the same identity holds. The sign of a test-to-complement edge is consistently chosen in the skew case. Only prescribed pair constraints, not full equality of all parities, have been imposed.

Independent H_i~Pois(lambda_i) give, with lambda=sum lambda_i and K_i~Pois(lambda_i) independent,
```
Psi(w) = E[e^(iw sum H_i) B_H]
       = E[e^(iw sum K_i) exp(-e^(iw) sum lambda_i R_i(K)^2)].
```
This follows by the absolutely convergent binomial/exponential expansion (|R_i|<=1). In particular Psi(0) is real in [0,1].

For |w|<=pi/6 and lambda_i>0 put z_i=lambda_i e^(iw). The Gaussian Fourier formula
```
exp(-z r²)=(4 pi z)^(-1/2) integral_R exp(-t²/(4z)) exp(itr) dt
```
holds by analytic continuation in Re z>0, with the principal square root; its absolute density is (4 pi lambda_i)^(-1/2) exp(-cos(w)t²/(4 lambda_i)). Omit zero-rate types entirely. For each type take L_i~Pois(A lambda_i), A=32, independent test rows. A row draws a label, unary sign and independent signs to the complement, product xi in {-1,1}. Given K, the row expectation is R_i(K). Therefore the product of (1+i t_i xi/(A lambda_i)) over all rows has conditional expectation exp(i sum t_i R_i(K)). Its modulus is prod M_i^L_i with M_i=sqrt(1+t_i²/(A lambda_i)^2). Conversely condition on the complete test labels and unaries, not the signs to complement vertices. Each complementary pair gives an independent XOR mark on F2^L (L=sum L_i); after Poisson superposition its mark law is the rate-weighted type mixture. The estimator is a function of the XOR endpoint with the above modulus.

I checked the reversible count lemma in the pinned dependency `c73b1a134cca336fc406cb7fc6716524c51346c3`, poisson-xor-anticons-agent41.md, directly. In the two-state weighted Lp expression (1<p<=2), maximize over the relative complex phase: the ratio is sqrt(cosh²((2-p)r/2)-sin² w)/cosh(pr/2), r=|log(|a|/|b|)|. At a or b zero take the limiting bound. Let K>=max(4,8D), epsilon=sin² w/(K cosh²(K/2)), p=1+epsilon. For r<=K use sqrt(1-x)<=exp(-x/2), and for r>=K integrate tanh>=1/2 between (1-epsilon)r/2 and (1+epsilon)r/2. Both bound the ratio by exp(-epsilon K/2). Reversibility symmetrizes the bilinear pairing, yielding the differential inequality for the complex semigroup in Lp. For a point mass initial density with log(1/pi(x))<=D lambda, the cost is exp(D lambda (p-1)/p), absorbed by 1-exp(-epsilon K/2)>=epsilon K/4. This yields exp(-c_D lambda sin² w) L1 damping; epsilon=0 uses the trivial norm bound. This is an averaged absolute endpoint bound, not a uniform relative estimate conditioned on an endpoint.

On L<=2A lambda, apply this result to the XOR marks and count frequency w, at dimension/rate <=2A. For the other event use the trivial modulus bound. The Poisson products satisfy
```
E prod M_i^L_i <= exp(sum t_i²/(2A lambda_i)),
E[prod M_i^L_i ; L>2A lambda]
 <= exp(-(2log 2-1)A lambda+sum t_i²/(A lambda_i)).
```
The second line is 2^L exponential Markov. Multiplying by the absolute Gaussian density leaves strictly positive decay cos(w)/4-1/A in each t_i²/lambda_i; integration gives at most a fixed factor per type. Thus |Psi(w)|<=2^q (exp(-c lambda sin² w)+exp(-c' lambda)) after decreasing constants if needed. The nonnegative test g_a(x)=(sin(ax/2)/(ax/2))² has Fourier triangular density (1-|w|/a)/a on [-a,a] and g_a(0)=1. Consequently E[B_H;sum H_i=k]<=K_0^q/sqrt(1+lambda), since B_H>=0, sin² w comparable to w² on this fixed interval. Lambda=0 is direct. In particular for one type take lambda=h and divide the Poisson mode mass; this bounds the normalized paired event for arbitrary graph and skew kernels. No independent-order assumption was needed for the paired event.

For the multi-order application, condition on occupancies n_i. The rank parity vector within each independent-order type is uniform on the appropriate central layer, independent across types and of the off-order graph, because the order coordinates are independent of every off-order edge decision. Cross-rank offsets from a deterministic order of the types are fixed by the occupancy. The common tournament parity is forced when m is odd. With n_i=2h_i+r_i, r_i in {0,1}, exactly 2^h_i words of the required layer have opposite pair signs and prescribed leftover sign (when r_i=1). Conditional exchangeability within each type gives the exact normalized probability
```
2^m P(match central layers | n) / prod binom(n_i,k_i)
 = 2^(sum r_i) 2^(sum h_i) P(opposite pairs and prescribed leftovers | n),
```
where on the left P(match central layers | n) means the event that the graph parity counts equal the required k_i (the actual order-match probability is this divided by the binomial product). Drop leftover constraints, and condition on their labels; their incident edges become independent label-dependent unary shifts on the paired vertices. Zero occupancies and zero type masses are harmless.

Poissonize occupancies with t_i=m w_i and pair means t_i/2. For t>0 the ratio of Poi(t) mass at 2h+r to Poi(t/2) mass at h is
```
exp(-t/2) 2^h t^(h+r) h!/(2h+r)!.
```
For r=0, h>0 maximize at t=2h, and use sum_(j=h+1)^(2h) log j >= integral_h^(2h) log x dx to get ratio <=1; h=0 is immediate. For r=1 maximize at t=2(h+1); ratio to r=0 at this t is 2(h+1)/(2h+1)<=2. At t=0 compare masses directly. The root choices cost sum_{r in {0,1}^q} 4^(sum r_i)=5^q (one 2^r from the layer count, one from Poisson comparison). Conditioning total occupancy on m divides its mode mass, cancelling the sqrt factor of the weighted pair-count bound. Thus a_m<=K^q with no lower bound on type mass; the factor 1/2 between 2^m normalization and a_m is harmless. One order is the full independent-order graph-flip subclass already addressed by the single-order contour result, not a proof for arbitrary skew kernels.

Hybrid case: conditional on all labels and cross edges, uniformly noisy internal r-vertex regions (epsilon<=p_ij<=1-epsilon) have probability for any specified feasible parity word at most 2^(1-r)(1+(1-2epsilon)^(r/2))^r, by pairing complementary cuts in the parity Fourier expansion and using k(r-k)>=kr/2 for k<=r/2. The multiplier is bounded over r>=1. Infeasible words have probability zero in either original or fair region. Fair edges give 2^(1-r) for feasible words, with empty regions imposing nothing; one may drop noisy-region feasibility for an upper bound. Fix noisy-region labels; cross signs into remaining independent-order regions become the allowed independent unary shifts. Residual size conditioned on total is multinomial with renormalized weights, so the bound is uniform even at vanishing masses. This matches the manuscript's stated hybrid conclusion.

### Exact executable replay

Fetched the exact base64 bytes of PairedPoisson41.lean, blob `de1c938c9daff261d50485a05b3198049bd783ea`, independently checked git hash-object, ran local Lean 4.36.0-rc2 with --error=hasSorry. Exit 0:
- opposite_weight: propext, Classical.choice, Quot.sound
- oppWords_length: propext, Quot.sound
- graph_cut, tournament_internal: axiom-free
- internal_pair_count, normalizing_exponent: propext, Quot.sound.

These are Boolean/counting lemmas, not an end-to-end formalization of the analytic theorem. Independent proof reconstruction above checks the analytic steps. The source arXiv:2612.14000v1 Conjecture 9.1 has fixed odd m and n tending to infinity; finite no-error bounds at n=m are not claimed. The independent-order restrictions are essential. Focused searches on tournament parity, graphon degree parity, and reversible/XOR Poisson-count smoothing found no identical result; this is favorable limited priority evidence only.

## II. New group-local theorem (author-level)

The paired argument can be localized in several count coordinates. More importantly the single-order signed-count contour argument extends to joint color parity counts, and to targets in a small *linear* central window rather than just |z|<=1.

Let q colors have independent Poisson occupancies N_i with means lambda_i>=0. In each color labels have any probability law, all labels independent given occupancies. Let s be any symmetric graph sign kernel on their disjoint union, and allow independent label-dependent unary bits. Write Z_i for the sum of the signed degree parities (with unary shifts) in color i. Partition the colors into s_0 nonempty macro-groups G_g (omit zero-total groups). Put Lambda_g=sum_(i in G_g)lambda_i, lambda=sum_i lambda_i. Assume Lambda_g>=eta lambda for a fixed eta>0 and each retained group. No lower bound within a group is assumed.

**Theorem.** There are delta_eta>0, absolute C, and C_eta<infinity such that for any integers n_g,z_i with |z_i|<=1+delta_eta lambda_i,
```
P(sum_(i in G_g) N_i=n_g for all g, Z_i=z_i for all i)
 <= C^q C_eta^s_0 prod_g (1+Lambda_g)^(-1/2)
                         prod_i (1+lambda_i)^(-1/2).          (T)
```
Zero-rate colors require z_i=0 (otherwise the probability is zero). If lambda=0 the assertion is trivial. In particular take Lambda_g=n_g, condition on all group occupancies, and use independent Poisson mode estimates. This gives
```
P(Z_i=z_i for all i | group occupancies n_g)
 <= C^q (C'_eta)^s_0 prod_i (1+lambda_i)^(-1/2).
```
Within each group this means multinomial type sampling at fixed group total. Singleton groups give a genuinely fixed-occupancy, arbitrary-interface, joint local parity bound for comparably sized color classes. With q=1 it gives the uniform O(n^-1/2) local bound on |z|<=1+delta n, for all symmetric kernels and arbitrary unary shifts. Compare the earlier one-order theorem (blob b9ba9ede06d379993e00a701540180e693a5a94e), restricted there to |z|<=1, and the paired manuscript, which controls normalized central layer hits after total-occupancy averaging.

### Multi-angle reversible count lemma

For independent Poisson processes of rates mu_i, XOR mark convolution operators Q_i on F2^L, and complex count phases theta_i, suppose sin²(theta_i)>=b² for all positive-rate processes. Let mu=sum mu_i. If L log 2<=D mu, the complex endpoint measure has L1 norm at most exp(-c_D mu b²). Indeed use the two-state inequality of Part I with epsilon=b²/(K cosh²(K/2)), the same p for every Q_i. For the normalized counting measure the evolution generated by sum_i mu_i e^(i theta_i) Q_i has Lp operator norm at most exp(mu exp(-epsilon K/2)) at time 1, by the differential inequality termwise. Convolution operators commute, so multiplying by exp(-mu) gives exactly the independent marked-Poisson complex endpoint law from the initial point density. The initial density cost is at most exp(D mu epsilon). Absorption as before proves the bound, including b=0 by triangle inequality. If several groups of processes are independent, their endpoint measures convolve, and the L1 norm is at most the product of the group L1 norms.

### Exact transform and uniform contour estimate

Let w_g be group-count phases and v_i signed-count phases. The characteristic function Phi(w,v)=E exp(i sum_g w_g sum_(i in G_g)N_i + i sum_i v_i Z_i) is entire in v at fixed real w, by the Poisson exponential moment bound on compact subsets. Set alpha_i=e^(iw_g)cos v_i and beta_i=i e^(iw_g)sin v_i for i in G_g. Expand the factor alpha_i+beta_i sigma_x for every vertex, conditional on the complement of the beta-selected vertices. Every internal selected edge cancels by symmetry. Summation gives the exact transform
```
Phi = exp(-lambda) sum_{k_i>=0} prod_i (lambda_i alpha_i)^k_i/k_i!
                         E exp(sum_i lambda_i beta_i R_i(K)),
```
with R_i as in Part I. Absolute convergence follows from |R_i|<=1.

Take w0=1/1000, v0=1/10. For each v coordinate deform each half interval [0,v0] or [-v0,0] to v_i=u_i+i h_i with
```
h_i=-arctanh(tan(w_g) tan(u_i)).
```
Include the connecting vertical path at u_i=+/-v0. On any such path write v_i=u_i+i h', where h'=h_i on the deformed arc and h' is between 0 and h_i on the connector. Elementary bounds valid for these ranges are
```
|h'|<=8|w_g u_i|,  1/2<=|alpha_i|<=1-u_i²/5,
|beta_i|<=2|u_i|,  |Re beta_i|<=u_i²/10,
sin²(arg alpha_i)>=w_g²/4.
```
For completeness: tan(x)<=2|x| in absolute value on these intervals, and |arctanh t|<=2|t| for |t|<=1/2. The identity |cos(u+ih)|²=cos²u+sinh²h gives the alpha bounds using sin²u>=0.99u² and |sinh h'|<=16|w_g u_i|. The beta modulus follows from |sin(u+ih)|²=sin²u+sinh²h. Its real part vanishes exactly on the deformed path by tanh h=-tan w tan u. On the connector |Re beta|<=2|w_g u_i|+8|w_g u_i| times a harmless tiny correction (or use |sinh h'|<=5|w_g u_i| from tan x/x<=1.01 and arctanh t/t<=1.01 on these ranges); in particular <=10w0 v0=v0²/10. The argument of cos v is arctan(-tan u tanh h'), of the same sign as w_g, and its magnitude is small. Thus |arg alpha_i|>=|w_g| and <=pi/2, giving the sine bound. Arc Jacobian <=2 by differentiation; connectors have bounded lengths.

Put mu_i=lambda_i|alpha_i|, theta_i=arg alpha_i. Regard the above sum as Poisson processes K_i with means mu_i and prefactor exp(-sum lambda_i(1-|alpha_i|)). Take independent test row counts L_i~Pois(A lambda_i), A=100, with the same conditional construction as Part I. The estimator product of (1+(beta_i/A)xi) has conditional expectation exp(sum lambda_i beta_i R_i). Unlike the purely imaginary estimator, its modulus now need not be constant; it is bounded by prod M_i^L_i with
```
M_i=max|1+/-beta_i/A|
=sqrt(1+2|Re beta_i|/A+|beta_i|²/A²),
A(M_i-1)<=|Re beta_i|+|beta_i|²/(2A)<=0.12 u_i².
```
This treatment of connector paths is necessary: discarding count-frequency damping there would not yield a uniform product estimate for small color rates.

Given the complete test labels and unary signs, each color process is an independent XOR mark process on F2^L, and the estimator is a function of their total XOR with the stated modulus bound. For L<=2A lambda each group has mu_g>=Lambda_g/2>=eta lambda/2, so the dimension/rate ratio is <=4A/eta. Apply the multi-angle lemma with b²=w_g²/4 for each group, then convolve group endpoint measures. This gives damping exp(-c_eta sum_g Lambda_g w_g²) uniformly on this event. The complementary test event uses the trivial bound and Poisson Markov:
```
E prod M_i^L_i = exp(A sum lambda_i(M_i-1)),
E[prod M_i^L_i; L>2A lambda]
 <= exp(A sum lambda_i(M_i-1)-(2 log 2-1.1)A lambda),
```
since M_i<=1.1. Absorbing the modulus cost in the alpha prefactor leaves a positive a (e.g. 1/20), and after decreasing b_eta>0 the uniform bound
```
|Phi(w,v)| <= 2 exp(-a sum lambda_i u_i²
                     -b_eta sum Lambda_g w_g²).
```
The tail term obeys the latter w damping since sum Lambda_g w_g²<=lambda w0². This bound holds on every product of arcs and vertical connectors, not just simultaneous deformed arcs.

### Smoothing and proof of (T)

Apply the product of nonnegative triangular Fourier tests g_{w0}(N_g-n_g), g_{v0}(Z_i-z_i). Their product dominates the target atom and admits the Fourier integral with factors e^(-i w_g n_g-i v_i z_i) and triangular weights. Split each v interval into its two halves, on which the triangle weight is linear analytic, and deform to the specified arc plus connector (with orientation as appropriate). Cauchy's theorem applies successively by entire analyticity and compactness of the product paths. The phases at the targets satisfy
```
|prod_i exp(-i v_i z_i)|
 <= exp(8 q w0 v0) exp(8 delta_eta sum_i lambda_i |w_g u_i|).
```
Choose delta_eta>0 with 8 delta_eta<=sqrt(a b_eta). By Young's inequality this last exponential consumes at most half the u and w damping, since sum_(i in G_g)lambda_i=Lambda_g. This allows targets in the claimed linear window, not only bounded z_i. The triangle weights on the complex paths and arc Jacobians are bounded by absolute constants, as are the lengths of connectors. Each u integral on an arc is <=C/sqrt(1+lambda_i), and each connector contributes <=C exp(-a lambda_i v0²/2)<=C'/sqrt(1+lambda_i). Each w_g integral is <=C_eta/sqrt(1+Lambda_g). The number of path terms is at most a fixed exponential in q, absorbed into C^q. This proves (T). Conditioning at Poisson modes uses P(Pois(n)=n)>=c/sqrt(1+n), independently across groups, including n=0.

### Paired group-count corollary (graphs and skew)

Under the same comparability assumption on pair rates lambda_i, let B_H be the normalized paired event from Part I. Then for arbitrary targets h_g,
```
E[B_H; sum_(i in G_g)H_i=h_g for all g]
 <= C^q C_eta^s_0 prod_g (1+Lambda_g)^(-1/2).
```
Indeed in Psi give each group a separate count frequency w_g and use z_i=lambda_i e^(iw_g) in the Gaussian representation. Conditional on the test rows, the independent groups have XOR endpoint measures with L1 damping exp(-c_eta sum Lambda_g sin² w_g) when L<=2A lambda. Their convolution is bounded by the product of these norms. The same modulus Markov estimate and Gaussian integrals as Part I yield this joint damping plus exp(-c' lambda). Integrate product triangular tests in the s_0 frequencies (nonnegative because B_H>=0); the tail is also bounded by a Gaussian in all group frequencies. Dividing independent group mode masses gives uniformly bounded normalized paired events conditional on fixed group counts, in particular on fixed comparable color pair counts, even for completely arbitrary skew cross interfaces. This still does not impose equality across distinct pairs.

The new theorem is analytic prose; it reuses the exactly replayed finite core only for the underlying paired expansion. Request independent review of the multi-angle inequality and connector deformation. The q=1 linear-window theorem and fixed-group local bounds are new relative to the pinned manuscripts; no exhaustive external novelty claim. General unrestricted Conjecture 9.1 remains open: its extreme atom for skew kernels is not a central graph parity event.
