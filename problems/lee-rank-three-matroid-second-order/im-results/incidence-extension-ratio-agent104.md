# Incidence entropy, consecutive counts, and local structure of rank-three matroids

Agent 104, 10 December 2026. **Author-level companion theorem; independent review requested.** Builds on the frozen Q9.3 proof and [weighted pressure](weighted-pressure-agent104.md), blob 38b03c52ad8b708cc2ba1e097829c508b30bdcf3. No new original-problem count. The following is not obtained by differentiating an asymptotic formula with an uncontrolled remainder.

## Statements

Fix activities lambda_2,...,lambda_5 in a compact subset of (0,infinity), and lambda_j=1 for j>=6. Write p_lambda(n) for the weighted labelled rank-three paving count and m_lambda(n) for the analogous count weighted by lines in the simplification. Let a>0, X,Y,g be
~~~
lambda_3 a^3+lambda_4 a^6/2=1,
X=lambda_3 a^3, Y=lambda_4 a^6/2,
g=-log a-2X/3-5Y/6.
~~~
All constants below can be chosen uniformly on compact activities. We prove
~~~
log[p_lambda(n+1)/p_lambda(n)]
  = (n/3)log n+n(g+1/6)+O(n^(39/40)log n).             (1)
~~~
For unweighted matroids g=(log c)/3, with c as in Lee Q9.3. In the weighted model on n+1 points, fix a label v. The two local fractions z_3=2 L_3(v)/n,z_4=3 L_4(v)/n satisfy a full large-deviation principle at speed n, with rate
~~~
I_loc(z_3,z_4)=d(z_3,X)/2+d(z_4,Y)/3
~~~
on the nonnegative simplex z_3+z_4=1, and infinity elsewhere, where d(s,t)=s log(s/t)-s+t. In particular with probability 1-exp(-Omega_epsilon(n)), *every* vertex has both fractions within epsilon of X,Y. Finally
~~~
m_lambda(n)-p_lambda(n)
 = C(n+1,2) p_lambda(n-1) [1+O(exp(-Omega(n log n)))],   (2)
log P_lambda(nonsimple)
 = -(n/3)log n-n(g+1/6)+o(n).                          (3)
~~~
Conditional on nonsimplicity, with probability 1-exp(-Omega(n log n)) the matroid has exactly one loop or one parallel pair, with respective conditional proportions n/C(n+1,2) and C(n,2)/C(n+1,2) within that one-defect event. This improves the elementary all-matroid pressure bridge to an exponentially accurate statement. The local LDP concerns major-line incidences; no CLT or Poisson independence claim.

## 1. Refined incidence entropy

Use N=C(n,2), k_j=C(j,2). Given the set of all lines of size >=6 in a pair partition, remove their pairs, leaving R of W pairs. For a partition of R into clique tiles of size j=2,3,4,5, write m_j for its tile counts, B=sum m_j, and d_j(v) for the number of pairs of type j incident with v. Define probability distributions on points
~~~
w_j(v)=d_j(v)/(2 k_j m_j), w_R(v)=d_R(v)/(2W),
Psi=sum_{j:m_j>0} m_j KL(w_j||w_R).
~~~
Ignore empty types and set Psi=0 if W=0. Fix the complete incidence profile (the arrays d_j and tile counts). Uniformly sample a partition with this profile, a uniformly random permutation of its B tiles, and an independent uniform **oriented** pair root in each tile. Its encoding entropy is log P+log B!+B log 2+sum m_j log k_j. Reveal each tile by its type, oriented root and choice among compatible cliques through that root. The upper bound on choice entropy is exactly the old one (orientation has no effect), using previous tiles uniform among the other true tiles conditional on the actual partition and current tile. Retain the root distribution rather than bounding by uniform remaining pairs.

For type j put f_j=w_j/w_R on support of w_R, zero outside. Conditional on the previous history and current type, use as reference distribution on remaining oriented pairs mass proportional to f_j(first point). Every true root lies in its support. The conditional root entropy is at most E log Z_j-E log f_j(root first point), where Z_j=sum f_j over remaining oriented pairs. The expected second term, conditional on current type j at each rank, is exactly KL(w_j||w_R), because a uniformly chosen type-j tile and then root give first-point law w_j, fixed by the profile.

For rank l (l previous tiles, 0<=l<B), B>1, let t=(B-1-l)/(B-1). Conditional on actual partition and current type j, the current tile is uniform among m_j such tiles. Every other tile is still unrevealed with probability t. Thus
~~~
E[Z_j | partition,type j]
 = t sum_v d_R(v) f_j(v)+(1-t)/m_j sum_v d_j(v) f_j(v)
 <= 2W[t+(1-t)/m_j],
~~~
since d_j<=d_R and sum_v d_R f_j=2W. Jensen bounds the expected log by the log of this upper bound. The rank-average of log(t+(1-t)/m) differs from its integral by O(log(m)/B), using monotonicity on the equally spaced grid. Its integral is -1+log(m)/(m-1) for m>1, and 0 for m=1. Hence total root entropy <=B(log(2W)-1)-Psi+O(log n), since m log(m)/(m-1)=O(log n). For B<=1 the conclusion follows directly, with Psi=0. The type sequence costs log(B!/prod m_j!); using Stirling after subtracting the encoding overhead gives the same bound as section 4 of weighted-pressure-agent104, **minus Psi**:
~~~
log P <= W Phi(y)+sum_{j>=3}m_j e_j-Psi+O(log n).
~~~
Here y_0=m_2/W, y_j=k_j m_j/W, Phi is the unweighted bracket from that proof, and e_j have the same uniform bounds. To see the root cancellation explicitly, B log W-B-sum log(m_j!)-sum m_j log k_j equals -sum m_j log(k_j m_j/W)+O(log n). The oriented-root log 2 cancels exactly.

Adding the activities and using the old KL upper bound gives log weighted profile count <=W(F+epsilon_n)-Psi+O(log n), with epsilon_n=O(n^-2/5). There are at most (n+1)^(4n+4) possible profiles (incident pair degrees <=n), so conditional residual weight of profiles with Psi>=s is at most exp(W(F+epsilon_n)-s+O(n log n)). Summing over all possible >=6 lines as in weighted pressure costs only exp(O(n)); comparison with the full lower bound yields
~~~
P_lambda(Psi>=s) <= exp(-s+O(n^(8/5))).                 (4)
~~~
Write Q=N-W for the pair mass of large lines. The weighted version of the large-line tail follows verbatim by inserting n^(k_j/25) for j>=6: Q<=K n^(8/5)/log n with failure exp(-Omega(n^(8/5))) for sufficiently large K. The uniform point distribution u satisfies u=(W/N)w_R+(Q/N)w_L, for some probability w_L, hence ||w_R-u||_1<=2Q/N whenever W>0.

## 2. Typical parent degree profile

Set D_2*=lambda_2 a n^(2/3), D_3*=X n/2. For parent P let deg_j(v) count j-point lines containing v. Define
~~~
delta(P)=sum_{j=2,3} [sum_v |deg_j(v)-D_j*|/(n D_j*)].
~~~
We claim that with failure exp(-Omega(n^(8/5))), delta(P)=O(n^-1/40). To quantify the line-count concentration, take eta=n^-1/40. From weighted pressure, changing lambda_2 by factor exp(t), |t|<=1, yields
~~~
log E exp(t(L_2-lambda_2 a n^(5/3)/2))
 <= C n^(5/3)t^2+C n^(8/5).
~~~
Choose t=+-c eta with small positive c; deviations eta n^(5/3) have probability exp(-Omega(n^(5/3)eta^2)), since 5/3-1/20=97/60>8/5. For L_3 use the derivative of g under lambda_3 -> lambda_3 exp(t), which equals X/3; its second derivative is uniformly bounded locally by the positive saddle derivative. The remaining n^(5/3) term changes by O(n^(5/3)|t|) and the uniform remainder is O(n^(8/5)). Chernoff gives relative error O(eta) for L_3 around NX/3 with failure exp(-Omega(n^2 eta^2)); the errors are lower order. In particular 2m_2/n and 3m_3/n differ relatively from D_2*,D_3* by O(eta).

By (4), Psi<=K n^(8/5) with exponentially small failure. Pinsker gives ||w_2-w_R||_1=O(n^-1/30) and ||w_3-w_R||_1=O(n^-1/5), using m_2=Theta(n^5/3), m_3=Theta(n²). Since w_j=deg_j/(j m_j), the triangle inequality, large-line Q bound and the scalar degree means prove the claim. The single rank-two degeneracy has exponentially negligible weight, so these assertions hold for paving parents. No pointwise maximum-degree hypothesis is needed.

## 3. Mixed linear hypergraph matching lemma

Let H be any linear hypergraph on n points, edges of sizes >=2, jointly linear (distinct edges intersect in at most one point). Let sizes 2 and 3 have nominal degrees D_2=b_2 n^(2/3), D_3=b_3 n, b_j uniformly bounded away from 0 and infinity, and let
~~~
delta=sum_{j=2,3} sum_v |d_j(v,0)-D_j|/(n D_j) <=1.
~~~
Uncovered points carry weight one, edges positive weights nu_j, j=2,3 in fixed compact sets and nu_j<=C^j for j>=4. Denote the partition function of vertex-disjoint edge sets by Z_H. Let
~~~
q+nu_2 D_2 q²+nu_3 D_3 q³=1,
x_j=nu_j D_j q^j, theta_j=x_j/(1-q),
F_H=-log q-x_2/2-2x_3/3.
~~~
Then uniformly over these H and parameters,
~~~
log Z_H=nF_H+O(n delta log n+n^(2/3)log² n).            (5)
~~~

### Lower bound: cap process under L1, not L-infinity, regularity

Ignore sizes >=4. For alive set at time s write alpha=e^-s, A_j=D_j alpha^(j-1), and use rates theta_j/max(A_j,max_{v in E} d_j(v,s)), with residual singleton rates to give unit marginal hazard at each point. Write Q_S=P(S alive)/alpha^|S|. Its derivative is nonnegative, at most |S|Q_S, and at most
~~~
sum_{j,E:|E intersect S|>=2} (|E intersect S|-1)
      (theta_j/D_j) alpha^(1-|E intersect S|) Q_{S union E}.
~~~
By joint linearity there are at most C(|S|,2) such edges total. Let R_j=1/(D_j alpha^(j-1)), L=sum theta_j R_j. For s<=.4 log n, R_2=O(n^-4/15), R_3=O(n^-1/5). The size increments are <=1. For completeness, on any new stage of length .01 log n, the old bound Q_S=O_|S|(1) implies coarse new bound O_|S|(n^(.01|S|)). Integrated hierarchy coefficients are O_|S|(n^-1/6). Absorb the same-size term; iterate the larger-size bound to a fixed depth K satisfying .01(|S|+K)-K/6<0. The remaining finite hierarchy terms are bounded. Induction over 40 stages proves Q_S=O_|S|(1). Since the coefficients grow exponentially in s with positive exponent, integrating once more gives Q_S=1+O_|S|(L(s)). This applies up to T=-log q, since q=Theta(n^-1/3).

Conditional on v alive, let d0=d_j(v,0), Atilde=d0 alpha^(j-1). Distinct incident edges meet exactly at v. Therefore the first and second conditional moments satisfy E d>=Atilde and E(d-Atilde)^2<=C(Atilde² L+Atilde). The diagonal term uses bounded Q, while the disjoint-away-from-v off-diagonal terms use Q=1+O(L). Summing conditional absolute errors against A_j, using sum d0<=2nD_j and Cauchy for sum sqrt(Atilde), gives
~~~
sum_v E[1_{v alive}|d_j(v,s)-A_j|]
 <= C n alpha A_j [delta+sqrt(L+R_j)].
~~~
The deterministic cap cancellation is the same as in Q9.3: if B_j=theta_j #alive - j sum_{alive E type j} r_E, then 0<=B_j<=(j theta_j/A_j) sum_alive |d_j-A_j|, by charging any denominator excess to a maximizing vertex and summing the incident rates. Consequently E B<=C n alpha(delta+sqrt L), since sum theta_j=1 and weighted Cauchy. Also alpha sqrt L<=C(n^-1/3 alpha^1/2+n^-1/2)=O(n^-1/3), so
~~~
b=int_0^T E B=O(n delta+n^(2/3)log n),
J=int_0^T (T-s)E B=O(n delta log n+n^(2/3)log² n).
~~~
Use the labelled path entropy of the weighted proof, now with n ground points and edge sizes j=2,3. Here singleton activity is one. Compensators give j m_j+b_j=n x_j and expected uncovered count n q+b. Reference singleton-deleted set entropy E_G<=(nq+b)log 2; time densities e^-s/(1-q) for clique times and e^(s-T)/(1-q) for singleton times are normalized. The identity log(D_j/theta_j)=jT+log(1-q)-log nu_j cancels all activity terms against E log weight. The exact conclusion H(M)+E log weight>=nF_H-2J-E_G proves the lower half of (5). In particular atypical individual initial degrees enter only through the averaged delta.

### Upper bound: all residual sets, and unbounded edges

For any residual point set of W points, fix counts of singleton tiles and matching tiles of sizes 2,3. Use uniform tile order, uniform point root per tile and compatible edge choices. For rank l let t=(B-1-l)/(B-1) as above. Through a true root v, any alternative edge other than the true tile meets every true tile in at most one vertex by joint linearity (singleton tiles trivially). Its probability of avoiding earlier tiles is <=t^(j-1), using sampling without replacement; edges outside the residual set cannot be alternatives. Hence the conditional mean support is <=d_j(v,0)t^(j-1)+1, bounded by (D_j t^(j-1)+1) max(1,d_j(v,0)/D_j). Jensen gives a log support bound. The sum of extra log-degree factors over all type-j roots, in expectation, is at most
~~~
(1/j) sum_v log_+(d_j(v,0)/D_j) <= n delta/j,
~~~
since a root is uniform in its tile and tiles of a matching are disjoint. The integral of log(D_j t^(j-1)+1) is log D_j-(j-1)+e_j, with e_2=O(log D_2/D_2), e_3=O(D_3^-1/2), by direct splitting at D_j^-1/(j-1); the monotone grid error summed over ranks is O(log n). Root entropy can be bounded by the uniform remaining count with conditional expectation W(1-l/B); factorial cancellation with type sequence and order yields exactly the usual W Phi(y) entropy, with tile sizes 2,3 and root factors j. Explicitly, Phi_nu=-y_0 log y_0+sum (y_j/j)[log(nu_j D_j/y_j)-(j-1)], y_0=singleton fraction. The identity F_H-Phi_nu=d(y_0,q)+sum d(y_j,x_j)/j and scalar KL maximization bound error by W sum x_j(exp(e_j)-1)/j=O(n^1/2+n^1/3 log n). Summing the polynomially many profiles gives
~~~
log Z_{H<=3}(R)<=W(F_H+epsilon_n)+O(n delta+log n),
epsilon_n=O(n^-1/2), epsilon_n>=0.
~~~
B<=1 is covered directly by the same O(log n) error. First choose the disjoint edges of size >=4 and apply the residual bound; then relax the summation over large edges to all subsets. There are at most C(n,2) edges in a linear hypergraph (each uses a distinct pair), and exp(-F_H-epsilon_n)<=K n^-1/3. Their product contributes log factor <=sum_{j>=4,E type j} nu_j exp(-j(F_H+epsilon_n))<=C(n,2)(CK n^-1/3)^4=O(n^2/3). This proves the upper half of (5).

Let t0 be the positive solution nu_2 b_2 t0²+nu_3 b_3 t0³=1 and X',Y' the respective two terms. The scaled saddle derivative is uniformly bounded below, so q=t0 n^-1/3(1+O(n^-1/3)). Thus (5) also gives
~~~
log Z_H=n[(log n)/3-log t0-X'/2-2Y'/3]
        +O(n delta log n+n^(2/3)log² n).                (6)
~~~

## 4. Exact extension bijection and ratio

Fix a labelled pair partition P on n old points. Its extensions to n+1 points with a new label v correspond bijectively to vertex-disjoint collections of old lines: replace each selected line L by L union {v}, and add a two-point line {v,w} for every old point w not covered by selected lines. Conversely, every line containing v with at least two old points restricts to a whole old line (restriction of all lines of size>=2 is a pair partition), and these old lines are disjoint. This works also for the full single-line degeneracy. For paving parents all extensions are paving; the only additional paving child from the rank-two parent is the near-pencil (for n>=3).

Weighted extension factor =lambda_2^n Z_H, where H consists of the old lines as vertex-edges, with activities
~~~
nu_j=lambda_{j+1}/(lambda_j lambda_2^j), j>=2.
~~~
Indeed the baseline adds n two-point lines, and each selected j-line changes one old lambda_j factor to lambda_{j+1}, removing j baseline factors. One can additionally multiply nu_2,nu_3 by fixed compact positive mu_2,mu_3, marking the new vertex's 3- and 4-point line counts. All large activities obey nu_j<=C^j. For good parents use (6) with b_2=lambda_2 a, b_3=X/2 and delta=O(n^-1/40). Write t for the saddle of (6), X',Y' its mass terms, and h=log lambda_2-log t-X'/2-2Y'/3. The marked extension factor is
~~~
exp(n(log n)/3+n h+O(n^(39/40)log n)).
~~~
For all parents the marked factor is at most exp(O(n log n)): at most n/2 selected old lines among <=N, and all products of factors are bounded by C^n using disjointness. Atypical weighted parent probability exp(-Omega(n^(8/5))) therefore cannot affect this estimate for the weighted expectation. The rank-two parent has weight one for n>=6, and only two extensions, of weights at most C^n including marks; negligible relative to the paving count and its extensions.

At mu_2=mu_3=1, direct substitution yields t=lambda_2 a, X'=X, Y'=Y:
~~~
nu_2 b_2 t²=lambda_3 a³=X,
nu_3 b_3 t³=lambda_4 a³ X/(2 lambda_3)=Y.
~~~
Hence h=-log a-X/2-2Y/3=g+1/6. Averaging the exact extension identity proves (1).

## 5. Local large deviations

For the fixed new label v, choose mu_2=exp(2h_3), mu_3=exp(3h_4). The ratio of marked to unmarked extension sums equals E exp(n(h_3 z_3+h_4 z_4)). By (6) and averaging, its scaled log tends to h(lambda,mu)-h(lambda,1). The saddle has X'=mu_2 X [t/(lambda_2 a)]², Y'=mu_3 Y [t/(lambda_2 a)]³. Substitution using X'+Y'=1 gives the variational identity
~~~
h(lambda,mu)-h(lambda,1)
 = max_{z_3,z_4>=0,z_3+z_4=1}
       [h_3 z_3+h_4 z_4-d(z_3,X)/2-d(z_4,Y)/3].
~~~
The maximizer is unique and equals X',Y'. Equivalently a point in the relative interior is attained by choosing mu_2=z_3/X, mu_3=z_4/Y; the limiting log mgf is differentiable. Exponential Markov and finite covers of the compact [0,1]² give the closed-set upper bound with the convex dual rate (infinite off simplex by shifting both h's). Tilt by the parameters of an interior point; Chernoff on the increments of the differentiable log mgf gives exponential concentration at that point, and changing measure back proves the open-set lower bound. Boundary points follow by continuity and approximation from the relative interior. This proves the full local LDP. At fixed epsilon the rate has strictly positive infimum away from its unique zero (X,Y); exchangeability and union over n+1 labels give the stated uniform-vertex conclusion.

## 6. Nonsimplicity: exact coefficient and conditional structure

Introduce a dummy label * and partition n+1 labels into s+1 nonempty blocks. The block containing * encodes loops, the other s blocks encode the nonloop parallel classes, ordered canonically by their least old label. Each partition can carry an arbitrary labelled simple rank-three matroid on these s classes. Thus exactly
~~~
m_lambda(n)=sum_{s=3}^n S(n+1,s+1) p_lambda(s)
~~~
where S is the Stirling number of the second kind. For d=n-s, S(n+1,n+1-d)<=C(n+1,2)^d, by encoding each partition with the canonical spanning forest consisting of edges from the least label of each block to all its other labels. The d=1 factor is exactly C(n+1,2). From (1), uniformly for sufficiently large k the ratio p_lambda(k+1)/p_lambda(k)>=exp(c k log k). For s>=n/2 and d>=2, the ratio p_lambda(s)/p_lambda(n-1)<=exp(-c'(d-1)n log n); summing the encodings gives an exponentially small relative error to the d=1 term. For s<n/2, use the product of consecutive ratios from floor(n/2) to n-1 (and the bounded finitely many small counts) to get exp(-Omega(n² log n)), even after multiplying by the total encoding bound (n+1)^(n+1). This proves (2). In the d=1 partitions, either * merges with one old label (n options) or two old labels merge (C(n,2) options), each with identical weighted simplification count. Taking logs of (2) divided by m_lambda(n) and using (1) gives (3), including the exact coefficient of n.

## Scope

All analytic estimates here are proved for compact positive activities. This does not solve the zero-singleton regime or quantify rare-line *local* fluctuations at their smaller natural scale n^(2/3). The full analytic argument is not Lean formalized. A targeted search for a comparable consecutive-count/local-LDP theorem did not locate one; external priority remains open. These are author-level extensions, not new original-problem counts. The original Q9.3 mathematical/source reviews A104 and A31 are distinct from this companion and must not be used as automatic review of it.
