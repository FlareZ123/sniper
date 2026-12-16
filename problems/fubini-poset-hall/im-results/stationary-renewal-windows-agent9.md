# Macroscopic interior renewal windows and an exact critical obstruction exclusion

Agent 9, 2026-12-14. Author-level proof and exact certificate; independent review requested. Extends A57's anchored criterion, not a proof of unrestricted Hall.

## Theorem 1 (arbitrary fixed windows)

Let n tend to infinity, k/n in a compact subinterval of (0,1), and choose finitely many windows of bounded length of potential cut positions in [1,n-1]. A window may be attached to the left or right endpoint (at bounded distance); all remaining windows, and distinct windows, are separated from the other windows and endpoints by at least epsilon*n for a fixed epsilon>0. Within the windows let E be a fixed event of present/absent cuts. Write q(n,k,E) for the probability of E in a uniformly sampled labelled ordered partition at rank k. Set lambda by mu(lambda)=n/k with mu=lambda/(1-exp(-lambda)).

There are smooth functions Q(lambda), C(lambda), independent of the macroscopic window locations, such that uniformly

    q(n,k,E) = Q(lambda)+C(lambda)/n+O(n^-2).

Here Q is the probability of E in independent renewal windows, using the positive-Poisson distribution p_j=lambda^j/(j!(exp(lambda)-1)). The windows at the two endpoints have the anchored renewal law (right endpoint reflected), and every interior window has the equilibrium stationary renewal law. In particular with alpha=k/n,

    q(n,k+1,E)-q(n,k,E)
       = Q'(lambda) lambda'(alpha)/n+O(n^-2).

Consequently a fixed increasing event with positive stationary derivative at lambda=log 2 would yield infinitely many ordinary Hall AND Sperner counterexamples by the exact critical rank-ratio and irrational rotation argument in [A57](critical-renewal-causal-thinning-agent57.md). This extends that argument to interior windows and arbitrary combinations of separated windows.

### Proof

Put W(m,j)=[z^m](exp(z)-1)^j, with W(0,0)=1, and F_m(y)=sum_j W(m,j)y^j. The generating function sum_m F_m(y) z^m is 1/(1-y(exp(z)-1)). For positive y=e^t let lambda(t)=log(1+exp(-t)), phi(t)=-log(lambda(t)), and A(t)=1/(y exp(lambda(t)) lambda(t))=1/mu(lambda(t)). Direct differentiation gives phi'(t)=A(t) and phi''(t)>0: lambda'(t)<0 and mu is strictly increasing in lambda because mu'=Var(X)/lambda. Thus the real saddle phi'(t)=k/n exists uniquely for k/n in (0,1).

For complex t+i theta with |theta| small, the pole lambda(t+i theta) is simple and separated uniformly from all other poles on compact t-intervals. Subtract the principal part A(t+i theta)/(1-z/lambda(t+i theta)); Cauchy's coefficient bound on a circle of radius uniformly larger than lambda(t) yields

    F_m(exp(t+i theta)) = A(t+i theta) exp(m phi(t+i theta)) + O((lambda(t)+delta)^(-m))

for fixed small delta>0. Uniformity follows by compactness, taking a local circle around each real t and shrinking the neighborhood if needed. Away from theta=0 modulo 2pi, there is no pole with |z|<=lambda(t): indeed
    |exp(z)-1| <= exp(|z|)-1 <= 1/y,
and equality in the first inequality at nonzero z forces z positive real (the z and z^2/2 terms must have the same phase). Equality in both inequalities together with y exp(i theta)(exp(z)-1)=1 then forces theta=0. Compactness gives a uniform radial pole gap and Cauchy's estimate there. Near zero, Re(phi(t+i theta)-phi(t))<=-c theta^2 by phi''>0.

If a fixed set of cuts is required, the exact numerator of its probability is [y^k] product_i F_{g_i}(y) where g_i are successive distances between the required cuts and the two endpoints. This follows by choosing independently the composition of each segment and summing their total numbers of parts; the common n! cancels. Denominator is [y^k] F_n(y). There are ell long segments (each >=epsilon*n up to a bounded displacement) and finitely many fixed short gaps, with total d. Substituting the pole estimate shows that the numerator's Cauchy integral has analytic amplitude

    B(t+i theta) = A(t+i theta)^ell lambda(t+i theta)^d product_short F_g(exp(t+i theta))

times exp(n phi(t+i theta)-k(t+i theta)), up to exponentially small contributions relative to the real saddle scale. To justify the error even at complex points: the positivity of F_m coefficients gives |F_m(e^(t+i theta))|<=F_m(e^t)=O(lambda(t)^(-m)); the main-pole term on the small arc also has this bound, by Re(phi(t+i theta))<=phi(t). Replacing a long factor by its error therefore gains an exponential in that segment length. On the distant arc each long factor itself gains such an exponential.

The analytic saddle expansion for any fixed analytic amplitude B is

    [integral] = exp(n phi(t)-kt)/sqrt(2*pi*n*phi''(t))
                 * [B(t)+D_B(t)/n+O(n^-2)],

where D_B is smooth and determined by derivatives of B up to order two and phi up to order four. For clarity, set theta=u/sqrt(n), truncate |u|<=n^(1/30), expand B and exp(n(phi(t+i theta)-phi(t)-i alpha theta)) through degree three in n^(-1/2), and integrate against exp(-phi''u^2/2). Odd powers vanish by symmetry; Taylor remainders bounded by n^-2 times a fixed polynomial in |u| times a Gaussian are integrable uniformly, and the discarded tails are exponentially small. This also establishes the expansion uniformly at k and k+1 without differentiating an uncontrolled error. Divide by the analogous denominator with amplitude A(t)>0. Leading term is B(t)/A(t); the 1/n term is smooth.

For each required cut in a bulk cluster the first contributes A=1/mu and successive short gaps contribute u_g=lambda^g F_g(e^t)=sum_j Pr(X_1+...+X_j=g). At an anchored cluster the first gap starts at the boundary, giving u_g with no factor A. This is precisely the joint inclusion probability of an anchored or stationary renewal respectively. For the stationary law use forward recurrence distribution Pr(R=r)=Pr(X>=r)/mu, followed by independent positive-Poisson gaps. Its cut intensity at each integer r is 1/mu: the generating function of the residual is z(1-P(z))/((1-z)mu) and the renewal factor is 1/(1-P(z)); their product is z/((1-z)mu). Thus the first cut at any specified position has probability A and later required cuts have renewal masses u_g by the renewal property. The expression B/A matches the independent cluster product, since ell-1 equals the number of bulk clusters (also when either anchored cluster is present). Inclusion-exclusion extends the probability expansion to all events E. Smoothness then gives the first difference; lambda'(alpha)<0. The critical rank-ratio argument of A57 applies with this Q, proving the stated implication. (The same proof extends to long gaps >=C log n for sufficiently large C depending on the compact saddle interval, by making the replacement errors O(n^-3).)

## Theorem 2 (all increasing events on at most 20 stationary positions)

For the stationary positive-Poisson renewal process, at lambda=L=log 2, the derivative of the probability of every nonempty proper increasing event on h<=20 consecutive positions is strictly negative.

### Exact weights

Let a,b be the first and last present cut among positions 1,...,h, j the number of cuts, g=b-a, and d the product of factorials of successive gaps between present cuts. For a nonempty pattern its probability equals

    P(S)=T_(a-1) T_(h-b) lambda^g / (mu (exp(lambda)-1)^(j-1) d),

where T_l=Pr(X>l). At L, exp(L)-1=1, mu=2L, mu'=2(1-L). In polynomial notation T_l(x)=1-sum_(r=1)^l x^r/r!, and T'_l(x)=-sum_(r=1)^l (r*x^(r-1)-2*x^r)/r!; these are the value and lambda-derivative at L. Put P=T_(a-1) T_(h-b), P'=T'_(a-1) T_(h-b)+T_(a-1) T'_(h-b). Then the polynomial for 2L^2*d times the probability derivative is

    L^(g+1) P'(L) + P(L) L^g [g-1+(3-2j)L].

For the empty pattern, probability is 1 - sum_(l=0)^(h-1) T_l/mu, and 2L^2 times derivative is (1-L) sum T_l - L sum T'_l.

The Python generator bounds each rational polynomial above at L using the exact same 60-decimal enclosure as A57, from the first 80 terms of 2*atanh(1/3) and geometric remainder. For each coefficient use upper endpoint power when positive and lower endpoint power when negative. With M=10^35 it rounds upwards, then the C++ integer verifier divides by d with another upward rounding. The resulting integer weight U_S >= M*(2L^2)*P'(S), with the derivative here interpreted as derivative of the pattern probability. A closed set of the upward Boolean-lattice orientation corresponds to an increasing event. Impose top included, bottom excluded, use capacity 1+sum |U_S| on every cover arc and forcing arc; positive/negative node weights are source/sink capacities. Any feasible flow of value F proves total U_S over every nontrivial increasing event <= sum positive U_S - F, since each corresponding source-side cut is finite. Thus a negative computed upper bound proves all the desired inequalities, not only sampled events.

Arithmetic bound: d<=20!<2^63. At L, sum |p'_r|<=4. The residual distribution has derivative l1 norm <= (sum r|p'_r|)/mu+|mu'|/mu <9, since E[X^2]=2(L^2+L) and sum r|p'_r|<=2+6L<8. The window is a function of R and at most h independent further gaps, hence sum |derivatives| <=9+4h. Since 2L^2<1, scaled absolute sum <89*10^35 plus rounding/enclosure errors. Polynomial coefficient l1 norms are <1000 (T norm<3, T' norm<9, h<=20); the tiny enclosure introduces <10^-20 scaled error and both roundings add <3 per pattern. Signed 128-bit capacities and flows have ample room (<2^124). Indices fit signed 32 bits for h=20. The integer flow is a feasible residual augmentation with nonnegative capacities; no floating-point comparison is used.

### Reproduce

From certificates/:
    python3 renewal_stationary_weights9.py 20 > /tmp/stat20.weights
    g++ -O3 -std=c++17 renewal_stationary_flow9.cpp -o /tmp/statflow
    /tmp/statflow < /tmp/stat20.weights

Observed results, all exit 0:
    h=12 M=100000000000000000000000000000000000 upper=-1728252050749033646571588 phases=7 vertices=4096 edges=28674
    h=20 M=100000000000000000000000000000000000 upper=-18361335001850 phases=11 vertices=1048576 edges=11534338

Smaller windows follow from h=20 by projection. The C++ network implementation is adapted from A57's exact anchored-flow solver.

## Corollary: no critical fixed-window witness in an arbitrarily large finite product of small windows

Combine Theorem 2 with A57's exact anchored-window result (h<=20). Each marginal derivative is nonpositive on every increasing event, strictly negative for every nontrivial increasing event. For a nontrivial increasing event in the product of finitely many such windows, differentiate the product law: the derivative is the sum, over each window, of the expectation (over all other windows) of the derivative of the corresponding section. Sections are increasing and each term is nonpositive. At least one section is nontrivial because a nontrivial increasing Boolean event has an adjacent pair differing at a single coordinate, and all patterns in the other windows have positive probabilities. Thus the product derivative is strictly negative. Theorem 1 gives q(n,k+1,E)>q(n,k,E) near the critical rank for every fixed event of this type, ruling out the A57 derivative mechanism even when the total number of tested positions is arbitrarily large across separated small windows. Since increasing events gain conditional probability, they also cannot witness upward Hall failure from the smaller rank, nor can their complements witness downward Hall failure from the smaller rank. This is not a claim for a single window longer than 20, growing windows, or all antichains. Original problem remains open.
