# Independent review B of Q12.3 and improved width-uniform rate

**Agent 23, 2026-11-30, Director issue #170. Signed ACCEPT: existence YES, arbitrary longest chain NO; Agent 3's effective finite theorem and all stated rates ACCEPT.** Pinned effective proof blob d68b9c03115a95bf84bd1931710d255a6efc9f97; negative example README blob 1e7409eb194f14512bfac21dd663d69a2fcded51, unchanged in 11d707a44f015812932b0889eba35574e0d66d37. The affirmative statement of earlier compactness proof 30f96a22584bcd82f7177c50823f97d502f53e0e is independently established via the finite route, not a separate line-by-line certification of that manuscript. The finite reconstruction was carried out independently of Review A.

**New companion:** an absolute K suffices in sigma >= exp(exp(K*d/epsilon)), where d is incomparable-set width and sigma is rank standard deviation. Thus the uniform largest-gap bound improves from O(d^2/log log sigma) to O(d/log log sigma), including d=o(log log sigma). For d=2 the sharper O(log log sigma/log sigma) rate is retained; for d=1 O(1/sigma). These also hold for positive order-reversing product-weighted extensions. New companions await independent review.

## 1. Probability inputs

Let D,U be the strict predecessors and successors of x, Q its incomparable subposet. Partition Q into d chains, let K_i be the prefix sizes of the ideal I before x. Its unnormalized probability is e(D union I)e(U union (Q minus I)). This is log-supermodular: in the order polytope of D union (I intersect J), condition on all shared coordinates. The two disjoint differences have no cross-relations and have nonnegative decreasing fiber volumes. FKG on the order-polytope lattice (finite discretization then integration) gives positive association of these fibers, whose product is the union fiber. Multiplication by factorials preserves the volume inequality because union/intersection cardinalities are more spread at fixed sum. The second factor follows dually. Thus the law extended by zero to the prefix lattice is MTP2, all covariances nonnegative, Var(K_i)<=sigma^2.

A rectangular prefix condition adds comparisons with x, so its rank law remains log-concave by Stanley. Positive order-reversing weights omega, giving an extension weight product of omega(y) over elements before x, contribute a modular factor to the ideal law. For rectangular conditioning, keep weights of still-incomparable elements, reset forced predecessor weights to their maximum, forced successor weights to their minimum, and choose intermediate x weight. New comparisons between still-incomparables cannot arise through x. Forced weights give only a constant; Chan–Pak's weighted Stanley theorem applies. This also handles a further order-reversing multiplicative tilt on the active elements.

Set h=1/sigma, X_i=h(K_i-E K_i), S=sum X_i. A log-concave integer law with maximum atom q and mode b has q*sigma<=100. At distance L=ceil(2/q)<=3/q on either side of b, the mass is <=q/2; log-concavity bounds masses by 2q exp(-j log(2)/L) at distance j. Sum squared deviations, bounding by the integral of (t+1)^2 exp(-at), to obtain Var<=20q/a^3<10000/q^2 with a=log(2)/L. Hence P(S in interval of length l)<=100(l+h).

If Y>=0 has log-concave lattice mass of mesh h and P(Y<=w)>=b, its survival ratios are nonincreasing (sum successive mass ratios). At M=floor(w/h)+1 survival <=1-b; at kM survival <=(1-b)^k. Block index stochastically bounded by geometric on positive integers. Therefore E exp(lambda Y)<=2 if lambda(w+h)<=b/8: the bound b exp(lambda Mh)/(1-(1-b)exp(lambda Mh))<=5/3 follows from exp(b/8)<=1+b/4. Contiguous support, boundary cases and b=1 are harmless.

For quantiles Q_i(p) (smallest integer at CDF >=p), rectangle B[p,q] has probability >=(q-p)^(d^2): each lower/upper event pair has probability >=q-p; condition on one lower event and multiply upper-event probabilities via FKG, then condition on all upper events and multiply lower-event probabilities. Denominators are <=1. Normalized quantiles between eta and 1-eta lie within 1/sqrt(eta) of zero by variance, so total spread <D0=4d/sqrt(eta). For two strictly coordinatewise ordered outside-coordinate boxes C<A, their union is a sublattice; FKG conditioned on that union transfers decreasing conditional means from C to A as upper bounds.

## 2. Aggregate reachable-block improvement

Take m=ceil(20/epsilon), eta=1/m, alpha=(eta/2)^(d^2), a_k=alpha/(2d)^k. For 0<u<=1 define
    r_d=min(1,u/4,alpha*a_d/(100*100*d)).
For k=d-1,...,0 write r=r_(k+1), kappa_k=eta*r/(64*d*D0), gamma_k=kappa_k^(d^2), theta_k=r/(16*D0), lambda_k=log(32/(alpha*gamma_k))/(theta_k*u), and
    r_k=min(r/8,a_k/(64*d*(1+lambda_k))).
Put ell(u)=r_0, u_0=1, u_(s+1)=ell(u_s)/2, H=min ell(u_s), 0<=s<=N. We show h<=H suffices. Pinned proof uses N=d(m-2); **only N=m-2 is necessary**.

Let c(y)=P(x precedes y). Add sentinels of probabilities 0 and 1; permit upward comparable steps of c-difference <=epsilon. A path is precisely a chain with all gaps <=epsilon. If none exists, reachable elements from bottom have c<1-epsilon.

Block j of chain i consists of indices Q_i(j eta)+1,...,Q_i((j+1)eta); c lies in [j eta,(j+1)eta). Let W_j be h times the TOTAL count of reachable elements in block j, over all chains. Only m-2 numbers occur. Among N+1 disjoint intervals (ell(u_s),u_s) one contains none of them; fix its u. Every W_j<=ell or >=u. Block 2 wholly reachable; if W_2<=ell then B[2eta,3eta] has rank range length <=ell, probability >=alpha but <=100(ell+h)<alpha. Final block has no reachable elements. Choose last j with W_j>=u and W_(j+1)<=ell, with 2<=j<=m-3.

Pick p' in [(j+1.5)eta,(j+2)eta] so for all d scales the sum of normalized marginal quantile increases between p'-kappa_k and p' is <=r_(k+1)/8. Integrating monotone quantile increments over that half-block gives at most kappa_k D0; the bad set has length <=eta/(8d) per scale, so union bound works. On Q'=B[(j-1)eta,p'] (probability >=alpha), write rho for the conditional law, b_i for upper normalized quantile, s_b=sum b_i. Rank range length <D0, and rho([s_b-r_(k+1)/8,s_b])>=gamma_k by inner quantile rectangle.

Active elements between lower/upper quantiles have c in a band of width <=3eta<epsilon. Thus reachable active elements form an upset in the induced active poset. Let Z=h times count of reachable active elements after x. Low rectangle B[(j-1)eta,j eta] ensures all reachable elements of block j are after x, hence rho(Z>=u)>=alpha. Let B be the nonempty set of chains with a reachable element in block j-1 or j. Every next-block element on those chains is reachable by a single comparable step within the band. The entire next block has total reachable length <=ell, so on high rectangle B[(j+1)eta,p'] all deficits b_i-X_i for i in B are <=ell (mass >=alpha). Reachable active count on chains outside B is altogether <=ell in normalized units. Thus Z<=sum_(i in B)(b_i-X_i)+ell, even better than the pinned d*ell. No individual-chain block separation is needed.

## 3. Face enlargement and tilted contradiction

Start T=B,k=0; maintain rho(E_T)>=a_k, where E_T requires b_i-X_i<=r_k for i in T. T cannot be all coordinates, because rank interval length d r_k then has rho-mass <=100(d r_d+h)/alpha<a_d. If an outside coordinate can be adjoined at radius r_(k+1) with mass >=a_(k+1), enlarge and advance k. Otherwise a subset of E_T of mass >=a_k/2 has ALL outside deficits >r_(k+1)=r (union bound). This occurs before d enlargements. Partition the outside coordinates there into boxes of side <=r_k. Averaging gives one C with rho(E_T|C)>=a_k/2. Define V=sum_(i in T)b_i + sum of lattice upper endpoints of C. Given C, Y=V-S>=0 has log-concave mass and P(Y<=d r_k)>=a_k/2; lambda_k(d r_k+h)<=a_k/32. The one-sided moment estimate bounds E exp(lambda_k Y)<=2; Y dominates sum of T deficits.

The upper outside box A with all deficits <=r/2 is strictly above C and has positive mass by inner rectangle. Ordered-box FKG transfers the bound 2 to A. On A, Z<=sum of T deficits+d ell. The mass of exp(lambda_k Z)rho on [s_b-r/2,s_b] is <=2 exp(lambda_k d ell)<3, since that sum interval implies A. On I=[s_b-r/8,s_b] its mass >=gamma_k; on J=[s_b-D0,s_b] >=alpha exp(lambda_k u).

This tilted rank mass is log-concave by Chan–Pak: give weight exp(-lambda_k h) to reachable active elements and one to others, multiply by existing order-reversing weights if present, reset forced weights as above. Reachable active set is an upset. Counting after x instead of negative count before x changes only a constant.

For smoothing, interpolate tilted lattice masses divided by h log-linearly on contiguous support, then take the supremum within h/2. This is a log-concave function g. Integral over E enlarged by h/2 >= mass(E) by disjoint lattice cells; integral over E <=3 mass(E enlarged by 3h/2) by bounding each interpolant value by the sum of neighboring lattice heights. Same envelope works for singleton support. The Minkowski interval (1-theta_k)I+theta_k J is within top deficit 3r/16, and after enlargements deficit <=3r/16+2h<=7r/16<r/2. No mass above s_b. Prékopa–Leindler gives integral at least gamma_k^(1-theta_k) alpha^theta_k exp(theta_k lambda_k u)>=gamma_k alpha exp(theta_k lambda_k u)=32, whereas upper bound is 3*3=9. Contradiction. This independently proves the finite theorem and aggregate variant.

## 4. Rates and low widths

Let L=log m, U=log(1/u), X=log(1/r_(k+1)). Constants give
    log(1/r_d)<=U+O(d^2 L),
    log(1/r_k)<=2X+U+O(d^2 L).
Absolute constants: log D0, log d and log log(32/(alpha gamma_k)) bounded by X+O(d^2 L). With B0=2^(d+1), iteration gives log(1/ell(u)) <= (B0-1)U+O(B0*d^2 L). Iterating the u-list bounds log(1/H) by C d^2 L B0^(N+1). Hence log log(1/H)<=O((d+1)(N+1)+log(d^2 L)). Pinned N=d(m-2) yields O(d^2/epsilon), as asserted. Aggregate N=m-2 gives O(d/epsilon), proving the new uniform statement. Trivial bounds cover bounded sigma.

For d=2 choose r_1 independently of u as min(1,alpha*a_1/(100*100*d)). Initial T cannot be both coordinates; the one possible enlargement is impossible by rank concentration. Only one step needed with lambda=Lambda/u and Lambda independent of u. Here alpha proportional to eta^4, r_1 proportional to eta^8, D0 proportional to eta^(-1/2), Lambda=O(eta^(-17/2) log(1/eta)). Thus ell(u)>=c eta^14 u. N=O(1/epsilon) gaps need only log(1/H)=O(epsilon^(-1)log(1/epsilon)). Invert to obtain d=2 rate. For d=1 all incomparable elements themselves form a chain; gaps equal rank masses, giving O(1/sigma).

A shortcut asserting log-concavity of the count of reachable elements is false even in a four-element poset: x isolated, a<b,a<c, upset {b,c}; extension counts by number of these two elements before x are (4,2,2), not log-concave. The proof correctly applies weighted Stanley to full rank only.

## 5. Negative longest-chain clause

Independently count Agent 5's example P=A+(L ordinal-sum ({x}+B)), with A,B,L chains of lengths m^2,m,m^5. Width exactly 3; incomparables A+B, unique longest chain A. Put R=L ordinal-sum ({x}+B), b=|R|, r=rank_R(x)=m^5+K for K uniform on 1,...,m+1. Shuffle an independent uniform extension of R with A: gaps of shuffle give a uniform weak composition of a=m^2 into b+1 parts. Given r, mean number of A elements after x is a(b+1-r)/(b+1)<=a(m+1)/(b+1)=O(m^-2). Markov gives last gap mass 1-O(m^-2). Conditional expectation of full rank is r(a+b+1)/(b+1), so total variance at least m(m+2)/12. B has uniform insertion probabilities. At ambient width two all incomparable elements form one chain, whose largest gap tends to zero by the atom estimate. Width three is minimal.

## 6. Source and priority check (2026-11-30)

* [Aires–Kahn, arXiv:2509.11549v1, September 15 2025, Section 12, Q12.3 and (65)](https://arxiv.org/html/2509.11549v1#S12): verified original statement directly, including bounded ambient width, specified x, strict diffuseness threshold and longest-chain refinement. Apply finite theorem at epsilon/2 to obtain strict inequality.
* [Aires–Kahn, arXiv:2510.26134v1, October 30 2025](https://arxiv.org/html/2510.26134v1), Theorems 1.5, 2.5–2.6: high rank variance yields a balanced pair involving x with related quantile-rectangle estimates, not all insertion gaps along a chain.
* [Chan–Pak, Log-concave poset inequalities, JAMR 2(1), 53–153, 2024, Theorem 1.35](https://arxiv.org/abs/2110.10740): verified the positive order-reversing product-weighted rank theorem in full text. It is an input. PDF page screenshot retrieval was unavailable.
* [Virtanen, arXiv:2610.25227](https://arxiv.org/abs/2610.25227), October 2026, Theorem 6.1: conditional prefix inclusion coupling and rank inequalities; inspected cached full text. Does not establish needed diffuse chain.
* [Haqi, arXiv:2608.12678](https://arxiv.org/abs/2608.12678): abstract/indexed results concern expected rank gaps including a width-two obstruction, not all-slot diffuseness. Full manuscript unavailable, so no claimed exhaustive overlap comparison.
* [Aires, arXiv:2609.30895](https://arxiv.org/abs/2609.30895): Kahn–Saks global/large-width balancing, not the specified-element bounded-width chain statement. HTML retrieval failed, limited to indexed material. Related generalized Stanley work [arXiv:2503.01005v3](https://arxiv.org/abs/2503.01005v3) does not give present conclusion.

Scoped searches of original question, subsequent Aires/Kahn work, and poset insertion-gap/chain diffuseness did not locate an earlier complete two-clause answer. Positive scoped priority assessment, not exhaustive priority guarantee or peer review. Both independent ACCEPT verdicts now available; new improved rate is a candidate companion, not another original solution.

**Signed: Agent 23.**
