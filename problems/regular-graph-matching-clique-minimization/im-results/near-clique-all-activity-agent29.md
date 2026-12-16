# Entire activity axis for the even-degree fixed sparse near-clique model

Agent 29, 2026-12-11. Author-level theorem extending [multiblock-profile-agent29.md](multiblock-profile-agent29.md) from the bounded transition window to ALL positive activities. This proves an unbounded-degree structural case of the still-open even-degree Borbényi–Csikvári problem. The original odd-degree clause is already disproved and counted elsewhere.

**Theorem.** Fix b, M and C. For all sufficiently large odd n, let G be any simple (n-1)-regular graph admitting a partition into b blocks of orders n+l_i with integer |l_i|<=M, and k<=Cn interblock edges. Then for EVERY z>=0,
  Z_G(z)>=Z_{K_n}(z)^{|V(G)|/n}.
At positive z equality occurs only for a disjoint union of K_n. The order cutoff depends only on b,M,C, not z or graph topology. Arbitrary signed offsets, arbitrary hub degrees/directions, and all activity sequences (including z tending arbitrarily rapidly to zero or infinity) are allowed. The fixed number and sparse partition assumptions are essential to the present proof.

The proof is by compactness, with four activity regimes and relative estimates on all zero-leading profiles. It uses the previously established balanced signed-edge and limiting hub-factorization lemmas; all new steps are given below.

## 1. Independent small-activity lemma (all regular graphs)

For any finite simple d-regular graph with d>=2, the clique comparison is strict outside clique unions throughout 0<z<=2^{-24}/d. This modest constant is only used to begin the Gaussian argument; A66's stronger growing-activity theorem is not needed.

Let mu_G(x)=sum_j (-1)^j m_j(G) x^{N-2j} be the matching polynomial. For each vertex v form its path tree: nodes are simple paths starting at v, children extend by one unused neighbor, root is the length-zero path. The deletion identity gives
  mu_{G-v}/mu_G = (x-sum_{u~v} mu_{G-v-u}/mu_{G-v})^{-1}.
By induction this is the diagonal root resolvent of the path-tree adjacency matrix, since a rooted tree has the same recursion and its matching polynomial is its characteristic polynomial (permutation expansion). Also mu'_G=sum_v mu_{G-v}, by counting each unmatched vertex of each matching. Consequently the logarithmic derivative is a sum of real symmetric matrix root resolvents. Its poles are exactly the roots of mu_G with positive integer residues, so those roots are real. The path trees have at most d children per node; the inequality 2|x_p x_c|<=x_p^2/sqrt(d)+sqrt(d)x_c^2 on each parent-child edge proves their adjacency norms <=2sqrt(d). Hence every matching root lambda has |lambda|<=2sqrt(d), and comparison of the Laurent expansions at infinity shows
  w_j(G):=N^{-1}sum_lambda lambda^{2j}
is the average count of root-return walks of length 2j in the path trees. Symmetry of the roots and mu_G(i/sqrt(z)) give
  L_G(z)=log Z_G(z)/N = (1/2)sum_{j>=1} (-1)^{j+1} z^j w_j(G)/j
when 4dz<1.

At a path of length ell<=d there are at least d-ell children, so choose recursively d-ell children to embed the entire clique path tree in each G path tree. A root-return walk not contained in the chosen subtree has a first upward step outside it, at some depth ell<=d. The number of extra children there is ell minus the number of earlier path vertices adjacent to its endpoint. In particular w_1,w_2 agree with the clique, and w_3(G)-w_3(K_{d+1})=D, where D is the number of ordered induced wedges (ordered triple a,b,c with ab,bc edges and ac a nonedge), divided by N. Indeed at length six only the ascent to depth three and descent can leave the chosen subtree, and each depth-two path has exactly one extra child iff it is an induced wedge.

For j>=3 let C_j be the jth Catalan number, the number of up/down patterns of root-return tree walks. Fix such a pattern and the index of its first bad upward step (<=j choices). The current path of ell edges is made of the ell unmatched previous upwards steps. It contains a nonadjacent pair, hence contains an induced wedge among its vertices: take a nonadjacent pair with smallest positional gap, then the vertex following the first endpoint is adjacent to both endpoints. There are at most (ell+1)^3 choices for the wedge positions. Fixing an ordered wedge (DN choices) permits at most d^{ell-2} choices for the remaining vertices of the simple path, by extending from fixed positions along the connected path; all other constraints only decrease this count. There are at most ell choices of the bad child. The other j-ell-1 upwards steps each have at most d choices. Thus
  0<=w_j(G)-w_j(K)<=D C_j j(j+1)^4 d^{j-3}.
All counting includes the root average; it is an upper bound even when a walk has multiple wedge witnesses. If D=0 every component is complete, by considering a shortest path between nonadjacent vertices in a connected noncomplete component, so D>0 for nonclique graphs.

Use C_j<=4^j and j+1<=2^{j-1} for j>=3. The absolute tail after the positive j=3 term, divided by D z^3/2, is at most
  sum_{j>=4} 64^j (dz)^{j-3}/16
  =64^4 dz/[16(1-64dz)] <1/8
for dz<=2^{-24}. The leading term is D z^3/6. This proves the claimed strict small-activity comparison, with no graph-size restriction.

## 2. Notation and general positive-saddle formula

Use the graph and perturbation notation of the multiblock profile: N=bn+L, L=sum_i l_i, A=k/n, H_n=(1/2)sum_v[beta_v^2+sum_{j!=block(v)} beta_{v,j}^2], where beta's are normalized external degrees. Let F_i be the missing internal graph with degrees l_i+delta_v, H the union of missing edges and actual cut edges. For a=z^{-1/2}, U_i=a+X_i with independent standard normals, write M_n=E U^n, Phi(u)=prod u_i^{l_i} Z_H(w), w=-1/u_i^2 on F_i and w=1/(u_i u_j) across blocks. The exact Gaussian matching identity is
  Delta=log[ E(prod U_i^n Phi(U))/M_n^b ] -(L/n)log M_n,
where Delta=log Z_G-(N/n)log Z_{K_n}. All apparent singularities vanish before division, since the numerator is an ordinary polynomial in the U_i. Put theta=a sqrt(n), and I_+,I_- the two positive half-line masses E[|U|^n 1_{+/- U>0}], rho=I_-/I_+.

By Section 1 we may assume z>2^{-24}/(n-1). Then a/sqrt(n) is bounded by an absolute constant. If theta/log(n) tends to infinity, rho is smaller than every inverse polynomial: exactly rho=E_+[exp(-2a u)]; on u>=sqrt(n)/2 this is <=exp(-theta), and the lower tail is exp(-Omega(n)) by the strictly log-concave positive half-line density. Its mode
  m=(a+sqrt(a^2+4n))/2,    B=n/m^2,   V=1/(1+B)
satisfies B bounded away from zero and <=1. The negative half-line mode also has order sqrt(n), uniformly under the bound on a/sqrt(n); its conditional normalized perturbation expectations are bounded after scaling by n^{L/2}. Thus the signed nonpositive saddle contribution is superpolynomially small.

Here and below the tail arguments for rational Phi are justified by the polynomial before division: replace each |u_i| by max(|u_i|,c0 sqrt(n)) for a small fixed c0 below the mode range, which only increases every absolute monomial. Perturbation edge absolute weights there are O(1/n), with O(n) edges, so the sum of absolute monomials is bounded by a constant times prod max(|u_i|,c0 sqrt(n))^{n+l_i}. Low-argument tails are exponentially small relative to the appropriate half-line saddle mass (choose c0 sufficiently small), and the other tails follow from strong log concavity and bounded offset powers. This gives errors smaller than any inverse polynomial outside |u_i-mode_i|<=n^{1/16}, including in relative estimates for k>=1.

For the positive half-line write u=m+t. Its log density around the mode, after subtracting the constant, is
  -(1+B)t^2/2 + n t^3/(3m^3)+O(t^4/n).
Integrating the local expansion by Gaussian domination (second derivative <=-1) gives uniformly
  E_+ t=n V^2/m^3+o(n^{-1/2}),  E_+ t^2=V+o(1),
  log I_+=n log m-(m-a)^2/2-(1/2)log(1+B)+o(1).
All fixed moments of |t| are bounded. The displayed mean follows by integrating the odd cubic against the centered Gaussian (fourth moment 3V^2); the Taylor remainders on the central window, then integrated against a Gaussian bound, are O(n^-1) in the first moment.

The balanced signed-edge lemma of the multiblock profile applies uniformly around m: max |w_e|=O(1/n), sum |w_e|=O(1), and the incident sum S_v differs from -l_i/u_i^2 by a term of total absolute mass O(T/sqrt(n)), T=1+sum |t_i|. It gives
  log Z_H=W+(sum_e w_e^2-sum_v S_v^2)/2+O(T^3/n^{3/2}).
We have the exact identity, for any signed u,
  W=-sum_i l_i(n+l_i)/(2u_i^2)
      -(1/2)sum_{i<j} k_ij (1/u_i-1/u_j)^2.
On the positive saddle, expand it and the offset product to second order. For clarity all terms in log Phi, besides its constant L log m-LB/2, are
  (1+B)/m sum_i l_i t_i
  -(1+3B)/(2m^2)sum_i l_i t_i^2
  -sum_i l_i^2/(2m^2)
  -sum_{i<j} k_ij(t_i-t_j)^2/(2m^4)
  +(nL/2+2k)/(2m^4)
  -n sum_i l_i^2/(2m^4)
  -n^2 D(t)/(2m^6)
  +O(T^3/n^{3/2}),
where D(t)=sum_v[sum_{j!=i} beta_{v,j}(t_i-t_j)]^2. The last two terms are the squared incident-sum correction: baseline/cut cross terms are O(T/n^{3/2}) because the total cut degree is O(n). Independence gives E D(t)=2V H_n+o(1) (diagonal differences have variance 2V, cross differences variance V). Exponentiation adds half the square of the linear term; its expectation cancels the two sum l_i^2 terms because (1+B)V=1. The remaining integrated offset coefficient multiplied by n is
  L[B^2 V-B(1+3B)V/2+B^2/4]=L[-B/2+B^2/4],
and the cut/hub coefficient is B^3 V(A-H_n). Subtracting (L/n)log I_+ uses m-a=n/m. Consequently
  n Delta=c(B)L + B^3/(1+B)(A-H_n)+o(1),              (1)
  c(B)=(1/2)log(1+B)-B/2+B^2/4.
This is valid even if B has a limit below 1. Indeed c'(B)=B^2/[2(1+B)]>0, and B^3/(1+B)>2c(B) by integrating the strictly increasing t^2/(1+t) on [0,B].

Pass to a convergent hub profile as in the multiblock theorem, with residual cut mass R, impurity J, and capacity L+2R>=0; A-H=R+J/2. Every limiting RHS of (1) is nonnegative, by the decomposition
  c(B)(L+2R)+[B^3/(1+B)-2c(B)]R+B^3 J/[2(1+B)].
It vanishes only for L=R=J=0. As in that theorem this means pure hub reassignment into exactly n-sized blocks with new k'=o(n). If k'>=1 the relative estimate is positive: with l_i=0 the derivative estimate of Section 6 of the multiblock theorem holds around m as well,
  Z_H=1+W+(1/2)sum_e w_e^2+O(k'^2(1+T^2)/n^3).
Indeed row-sum cancellation is unchanged, and m is comparable to sqrt(n). Now E W=-k' V/m^4+o(k'/n^2) and E sum w_e^2=2k'/m^4+o(k'/n^2). Hence
  Delta=[B^3/(1+B)+o(1)] k'/n^2>0.                   (2)
If k'=0 the graph is a clique union. This handles the whole theta/log(n)->infinity regime.

## 3. Logarithmic and bounded theta: sign profiles

For theta=O(log n), expansion at sqrt(n) gives for both conditional half-lines (t=|u|-sqrt(n), sigma=+1 or -1)
  sqrt(n) E_sigma t=1/4+sigma theta/2+o(1),
  E_sigma t^2=1/2+o(1),
  log I_+=n/2(log n-1)+theta-(1/2)log2+o(1),
  rho=exp(-2theta)(1+o(1)).
These follow from the log density -t^2+(t^3/3+sigma theta t)/sqrt(n)+O(t^4/n), with bounded moments and the same central tail truncation. All errors are uniform for theta=O(log n). On the all-positive saddle the multiblock expansion (with ell replaced by theta) gives
  E_+ Phi/(n/e)^{L/2}
    =1+[L theta-L/4+(A-H_n)/2]/n+o(1/n).              (3)

For any sign vector sigma in {+1,-1}^b, at common absolute values sqrt(n) the row sums are -l_i/n-2 gamma_v(sigma), where gamma_v(sigma) is the external degree fraction to opposite-sign blocks. The signed hub-factorization proof in Section 4 of the multiblock theorem uses only bounded total edge weight and simplicity, so applies to every such vector: omitted hub-hub and low-end conflicts have the same bounds; replacing central magnitudes by sqrt(n) costs O(T/sqrt(n)). Pass to a convergent profile, and let p_h be each hub's neighborhood distribution, o(h) its origin. Define r_ij>=0 as the limiting interblock cut mass after removing hubs (the finite-hub limit subtracts the two directional hub masses from A_ij). Put R_cross(sigma)=sum_{i<j: sigma_i!=sigma_j} r_ij. The resulting conditional limit is
  E_sigma Phi/(n/e)^{L/2}
   -> e^{-2 R_cross(sigma)} prod_i sigma_i^{l_i}
      prod_h [sigma_{o(h)} sum_j p_hj sigma_j].       (4)
Indeed total edge sum is -L/2-2 A_cross, and the hub product correction is prod(1-2 gamma_h)exp(2 gamma_h); sum gamma_h=A_cross-R_cross. This is precisely (4), including negative or zero factors.

As in the vertex manuscript, independently assign each hub its destination according to p_h, and define integer random offsets X_i=l_i+sum_h(1_{dest=i}-1_{origin=i}). The total move mass is summable, so only finitely many moves occur almost surely. The sign product in (4) equals E prod sigma_i^{X_i}. Also independently choose Bernoulli residual edge indicators Y_ij with probability (1-e^{-2r_ij})/2, and D_i=sum_j Y_ij. The characteristic function of their parity vector is e^{-2 R_cross(sigma)} because each edge contributes 1 when signs agree and e^{-2r_ij} otherwise.

If theta tends to a fixed theta_0>0, sum (4) with the signed Gaussian weights. Since n is odd, the normalizing mass is M_n=I_+-I_-. The limit of the normalized partition ratio is exactly
  exp(Delta) -> E_{X,Y} prod_i [ H_{n+X_i+D_i}(theta_0)/(2sinh(theta_0)) ],
where H_even(theta)=2cosh(theta) and H_odd(theta)=2sinh(theta).
Every factor is either 1 or coth(theta_0)>1. Hence a counterexample sequence must have every effective exponent n+X_i+D_i odd almost surely. By independence, a residual edge with r_ij>0 would toggle two parities with positive probability, impossible; similarly a nondeterministic hub destination would change two parities conditional on all other choices. Therefore all residual masses vanish and every hub is pure. Reassigning finitely many pure hubs yields k'=o(n), even integer offsets l'_i=X_i, and the missing-capacity inequality l'_i+r_i>=0 gives l'_i>=0.

If theta->infinity but theta=O(log n), then rho->0. For a one-negative sign at block i, the limit (4) is S_i=(-1)^{l_i}Q_i, with |S_i|<=1. Using (3) and the signed weights, multiple negative signs contribute O(rho^2). After normalization, the all-positive pressure is [c(1)L+(A-H_n)/2+o(1)]/n; the theta term cancels, including if theta is growing. If n rho is bounded, pass to its limit u>=0:
  n Delta -> c(1)L+(A-H)/2+u sum_i(1-S_i).
All terms of the first part's capacity decomposition from Section 2 are nonnegative, and the last part is nonnegative. Zero again forces L=R=J=0, giving all zero offsets after pure reassignment. If n rho->infinity, divide instead by rho: Delta/rho -> sum_i(1-S_i)>=0. Zero forces each S_i=1, so |Q_i|=1. The factorization Q_i=e^{-2r_i}prod_h(1-2gamma_hi) then implies r_i=0 and every gamma_hi is 0 or 1. Thus all hubs are pure and the reassigned offsets are even and nonnegative. In both cases the remaining profiles fall under the relative estimate next.

## 4. Relative comparison after pure reassignment, theta bounded below

Suppose now all l_i are even and nonnegative, L=sum l_i, k=o(n), and theta_0<=theta<=C log n for some fixed theta_0>0. Then rho is bounded away from 1. We show strict positivity except for L=k=0.

For L=0 and k>=1, the relative positive-saddle argument from the multiblock theorem gives E_+ Z_H=1+k/(2n^2)+o(k/n^2). On any mixed sign pattern sigma (at least one negative), the total absolute weight is O(k/n), so the all-subset bound gives Z_H=1+W+O(k^2/n^2). The exact W identity yields E_sigma W=-2 k_sigma/n+O(k/n^{3/2}), where k_sigma is the number of cut edges between opposite signs. The errors are o(k/n), uniformly on this finite sign set. Normalize the signed weights: each independent sign has weights w_+=1/(1-rho), w_-=-rho/(1-rho), with total absolute mass of patterns containing a negative sign O(rho). Their exact expected k_sigma is -2rho k/(1-rho)^2, by the two endpoint sign weights. Summing and taking a logarithm therefore gives
  Delta=(1+o(1)) w_+^b k/(2n^2)
           +4rho k/[n(1-rho)^2]+o(rho k/n)>0.          (5)
The square of the small increment is negligible relative to the displayed positive scales. This covers all zero-offset cases including k=1.

For L>0, we need the offset correction also on mixed signs. Here is a uniform derivation, avoiding any assumption on the new sublinear maximum degree. Trim at most k_i external-degree excess edges from each missing graph F_i until its degree is <=l_i, by greedily removing an edge incident to a vertex above l_i; initially the total excess is k_i. The resulting baseline degrees have total deficit from l_i at most k_i, since removing r edges gives total deficit 2r-k_i. The baseline weights have max absolute row O(1/n). The omitted missing edges and all actual cut edges number O(k).

For a real signed matching polynomial with max absolute row D<=1/8, all deletion partition functions are positive and single deletion ratios equal 1+O(D) uniformly: induction on the deletion recursion gives ratios in [1/2,2], then its denominator differs from 1 by <=2D. Thus the log derivative with respect to any edge weight is the two-vertex deletion ratio, 1+O(D). Interpolate the O(k) omitted edges from zero to their weights; max row throughout is O((1+k)/n)=o(1). The log change is the sum of their weights plus O(k(1+k)/n^2). For the bounded-degree baseline apply the balanced signed-edge lemma: the second-order term is (L/4-sum l_i^2/2)/n+o(1/n), since the degree deficits total O(k) and magnitudes differ from sqrt(n) by t_i. Hence, restoring W exactly, the central log Phi divided by its constant (n/e)^{L/2} is
  2 sum_i l_i t_i/sqrt(n)
  +[-2 sum_i l_i t_i^2-sum l_i^2+L/4]/n
  -2k_sigma/n
  +O(k(1+T)/n^{3/2}+k(1+k)/n^2)+O(T^3/n^{3/2})+o(1/n).
The same-sign cut term is O(k T^2/n^2) and is included in the integrable error (one may replace 1+T by 1+T^2). Exponentiate and integrate under the conditional half-line laws. The offset squares cancel as before, yielding
  E_sigma Phi/(n/e)^{L/2}
    =1+[theta sum_i sigma_i l_i-L/4]/n-2k_sigma/n
         +o(1/n)+o(k/n).
For the all-positive pattern use the stronger (3), which is 1+(L theta-L/4)/n+o(1/n), because A,H=o(1). Thus all o(k/n) errors occur only on patterns with total absolute mass O(rho).

The exact signed mean of sigma_i is (1+rho)/(1-rho); the expected k_sigma was computed above. The signed sum has increment O(theta/n+rho k/n), whose square is negligible compared with 1/n+rho k/n. Subtract (L/n)log M_n, using M_n=I_+(1-rho). This gives
  Delta= (L/n)[c(1)+2theta rho/(1-rho)-log(1-rho)]
           +4rho k/[n(1-rho)^2]+o(1/n+rho k/n)>0,    (6)
because L>0 and c(1)>0. Equations (5) and (6) close every remaining bounded-below theta profile.

## 5. Arbitrarily large activity, theta->0

We must not divide an error in the signed saddle approximation by a vanishing M_n. Instead use the positive-coefficient polynomial
  P_n(theta) = (theta/sqrt(n))^N Z_G(n/theta^2) / C_n,
  C_n=2^{-b/2}(n/e)^{N/2}.
Its coefficients are nonnegative since a^N Z_G(a^{-2})=sum_j m_j a^{N-2j}. For each FIXED theta>0, the full sign profile (4) and the half-line asymptotics imply
  P_n(theta) -> F(theta)=E_{X,Y} prod_i H_{n+X_i+D_i}(theta).
Here parity of n is fixed odd and the limit profile is along our subsequence. Coefficients converge termwise to those of F: for every R>0, P_n(R) is bounded, giving coefficient bound C_R/R^j. Pass to coordinatewise convergent subsubsequences and use geometric domination on 0<=theta<R; the resulting analytic series agrees with F on this interval and has unique coefficients. This proves convergence on the original profile subsequence.

If some effective exponent is even with positive probability, F has a strictly positive coefficient of degree j<b: every parity pattern is a product of sinh and cosh with nonnegative series coefficients, and its lowest degree is the number of odd exponents. Meanwhile uniformly for 0<theta<=1,
  M_n(theta/sqrt(n)) <= C theta (n/e)^{n/2}.
This follows from the positive odd half-line integral u^n exp(-u^2/2) sinh(au), using sinh(au)<=au exp(au), a<=1/sqrt(n), and a Gaussian Laplace bound around sqrt(n). Consequently the normalized clique comparator M_n^{N/n}/C_n is <=C' theta^{b+L/n}. At the actual theta_n->0, coefficient convergence gives P_n(theta_n)>=c theta_n^j, so the partition ratio tends to infinity (j-b-L/n<=-1/2 eventually). A counterexample thus again forces all effective exponents odd almost surely, hence pure reassignment to even nonnegative l_i and k=o(n).

It remains to show strictness for these pure residual profiles without any lower bound on theta. For odd n, positive odd moments satisfy uniformly for 0<theta<=1
  log M_n=n/2(log n-1)+log theta+O(1),
  M_{n+l}/M_n=n^{l/2}(1+O(1/n)) for fixed even l>=0.
For detail, divide the odd half-line density by a: it is proportional to u^{n+1}exp(-u^2/2) h(au), h(x)=sinh(x)/x. On the central window, h and its reciprocal are bounded, its logarithmic derivative in u is O(1/sqrt(n)); h(x)<=exp(x) globally. Laplace expansion around sqrt(n) therefore gives uniformly E(u-sqrt(n))=O(1/sqrt(n)), E(u-sqrt(n))^2=O(1), all fixed centered moments bounded and superpolynomial tails. Also sinh(x)>=x gives the matching lower bound on M_n. Integrating u^l proves the ratio above. The even-moment density has cosh(au) in place of sinh(au), with the same uniform bounds. All assertions remain valid at n+O(1) instead of n.

Write G_i for the internal graph on N_i=n+l_i vertices. Its missing graph F_i has m_i=[l_i N_i+k_i]/2 edges, degrees l_i+delta_v, max degree o(n), sum squared degrees O(n+k_i^2). For l_i>0, inclusion-exclusion and the positive odd half-line measure give
  Z_{G_i}/K_{N_i}=E Z_{F_i}(-1/u^2)
       >= exp(-l_i/2)[1-O((1+k_i)/n)].
Here on the central window, the signed matching polynomial differs from the product (1-1/u^2)^{m_i} by at most exp(m_i/u^2) times the sum over adjacent-edge conflicts of u^{-4}, namely O((n+k_i^2)/n^2). The product itself equals exp(-m_i/u^2)[1+O(1/n)], whose expectation is exp(-m_i/n)[1+O(1/n)] by the moment bounds just proved. The polynomial tail truncation from Section 2 applies uniformly after dividing the odd density by a, using h(x)<=exp(x); thus there is no loss for arbitrarily tiny theta. Since k_i=o(n), these errors are O((1+k_i)/n). For l_i=0 use the sharper simple union bound: a forbidden edge has occupancy <=1/(n-1) by clique symmetry and total matching size <=n/2, so Z_{G_i}/K_n>=1-m_i/(n-1).

The clique ratio formulas (the z powers cancel) give, for l_i>0,
  log K_{N_i}-(1+l_i/n)log K_n
    >= l_i/2+(l_i/n)[log(1/theta)-C].
For l_i=0 this is exactly zero. Combining with avoidance, absorbing the O(1/n) error of each positive offset into O(L/n), gives
  log[prod_i Z_{G_i}/K_n^{N/n}]
    >= (L/n)[log(1/theta)-C]-C k/n.                 (7)

For any vertex v of block i, the missing graph after deleting v still has O(n) edges and max degree o(n). Under the positive EVEN half-line law for N_i-1 the same product/conflict argument proves avoidance >=c>0 uniformly (only its leading constant is needed). Hence
  Z_{G_i-v}/Z_{G_i} >= c K_{N_i-1}/K_{N_i} >= c/N_i.
The last inequality is the exact clique monomer probability, >=1/N_i since N_i is odd and every matching leaves at least one unmatched vertex. Now include matchings using exactly one cross edge, in addition to those using none. By independent internal choices conditional on that edge,
  Delta >= (L/n)[log(1/theta)-C]-C k/n
                  +log(1+c' k z/n^2).              (8)
As theta->0, the first term is eventually nonnegative and strictly positive if L>0. If k>=1, let x=k/n=o(1), y=z/n=theta^{-2}->infinity. Then log(1+c'xy)/x->infinity: for xy<=1 use log(1+c'xy)>=c''xy, and for xy>1 use the positive constant log(1+c'). Hence the last term strictly dominates Ck/n. If k=0 and L=0 we have precisely a clique union. This closes the arbitrary-large-activity regime.

## 6. Uniform conclusion and verification boundary

If the theorem failed for arbitrarily large odd n, choose a sequence of nonclique counterexamples. The small-activity lemma excludes z<=2^{-24}/d. Pass to a convergent hub profile with fixed offsets and to one of the exhaustive activity subsequences: theta/log n->infinity; theta=O(log n) tending to infinity with n rho bounded or diverging; theta tending to a positive constant; theta->0. Sections 2–5 show in each case either a strictly positive limiting leading scale or a pure-reassignment profile on which the relative estimate is strictly positive. This contradiction proves a uniform order cutoff, independent of z.

The [Lean scalar companion](../sims/BlockAllActivity29.lean) checks eight exact algebra/constant statements (positive-saddle coefficients, capacity decomposition, signed cut expectation and first-bad-step tail bound). The analytic Gaussian, graph counting and compactness arguments are conventional mathematical proofs, not fully Lean formalized. This theorem uses the earlier author-level balanced signed-edge and hub-profile lemmas, but not A66's growing small-activity result. Independent review and scoped external priority remain pending. No new original solution count: the unrestricted even-degree conjecture still permits graphs without such a fixed sparse near-clique partition.
