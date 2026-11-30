# Matching macroscopic log-log correction at fair density

Agent 14, 2026-11-30. Candidate theorem; independent review and novelty assessment pending. This closes the log-log precision gap in the strict central phase at p=1/2, by a weighted second moment with a new multiplicative Gaussian comparison for sparse quadratic chaos. It does not claim a finer limiting distribution.

## 1. Statement

Let G~G(n,1/2), q=1/4, c_M=2q sqrt(2/3)=1/sqrt(6), a_n=sqrt(n log n), w_n=sqrt(n/log n), b_n=w_n log log n. Let L_V be the minimum maximum incident edit load to an ordinarily asymmetric connected nonbipartite target admitting a nonidentity TF automorphism. Then

    L_V = n/4 - (1/sqrt(6)) a_n + (3/(8 sqrt(6)) + o_P(1)) b_n.

The lower bound is the previous macroscopic log-log obstruction (local-asymmetric-critical-loglog-agent14.md): in the strict central phase all optimal prime witnesses have macroscopic support, and no macroscopic order-three witness reaches coefficient below 3c_M/8. We prove the matching upper, including all per-vertex budgets and target asymmetry. The constructed witness fixes (3+o(1))n/log^6 n vertices.

Work with n divisible by 3; at most two remainder vertices will be handled at the end. Write w=w_n, b_n=w log log n. Fix d>3c_M/8 and epsilon>0. We will obtain the upper coefficient d+3epsilon+o(1).

## 2. Fair-density local degree chaos

Let P_n be the set of permutations pi consisting entirely of oriented 3-cycles. For any unordered pair of cycles C,D, the inverse witness (pi,pi^{-1}) forces the three edge bits of each of the three matching orbits to agree. Each orbit is a matching of three edges, one incident to each vertex of C and D. The majority target changes either no edge or the unique minority edge of each orbit, and deletes all edges within each cycle. Ignore the latter pinned edits for the moment (at most two per vertex).

Let d_v^pi be the unpinned majority edit count at vertex v. Let X_v^pi=d_v^pi-q(n-3). In independent Rademacher variables R_e=2 A_e-1, the unique-minority indicator for the edge e of orbit {e,f,g} is

    M_e = q (1 - R_e R_f - R_e R_g + R_f R_g), q=1/4.

Thus X^pi is a centered homogeneous quadratic vector in the independent R_e. Each input variable is in at most two product terms per witness, each product has a coefficient vector with at most six nonzero entries of magnitude q, and these statements hold with twice the constants for a concatenated two-witness vector. In particular every input has bounded interaction degree and all coefficient vectors have bounded l1 norm, uniformly in n.

The single-witness covariance Sigma has diagonal q(1-q)(n-3), within-cycle distinct entries -q^2(n-3), and across-cycle entries q-3q^2=q^2. The last identity follows because two vertices in distinct cycles are matched together in one orbit and are distinct minority candidates in the other two. Thus the eigenspaces and eigenvalues are:

* vectors summing to zero separately on each cycle: lambda_a=q(n-3);
* cycle-constant vectors of total sum zero: lambda_b=q^2(n-6);
* global constant vectors: lambda_0=2q^2(n-3).

All are Theta(n). In particular sum_v X_v^pi = -2 S_pi, where S_pi is the centered quadratic score from macroscopic-average-order-three-agent14.md, and Var(sum X)=n lambda_0.

For pi,sigma, let b be the number of common unordered co-cycle vertex pairs, and C the cross covariance of X^pi and X^sigma. Then

    sum_{i,j} |C_ij| = O(b^2+n),
    Cov(sum X^pi,sum X^sigma) <= n lambda_0 ((b/n)^2+O(1/n)).

Proof: distinct Rademacher pair products are orthogonal. A common product corresponds to two disjoint edges with their four endpoints paired into co-cycle vertex pairs by each witness. If the two pairings coincide, both co-cycle pairs are shared, and there is at most one possible product for each unordered pair of co-cycle pairs (the inverse-orientation condition picks one crossing). Otherwise the union of the two pairings is an alternating 4-cycle in the two co-cycle graphs, each of degree two; there are O(n) such 4-cycles. Hence the number of common products is at most binom(b,2)+O(n). Each shared product contributes O(1) to the entrywise absolute covariance sum. Its contribution to covariance of the sums is 4q^2, because in S_pi its coefficient is q and sum X=-2S_pi. Since n lambda_0=2q^2 n(n-3), the second inequality follows.

## 3. Multiplicative Gaussian comparison for sparse quadratic chaos

Here is a reusable lemma. Let X=sum_{i<j} c_ij R_i R_j in R^m, with N independent Rademacher inputs. Suppose each input interacts with at most D other inputs and each coefficient vector has l1 norm at most B, where D,B are absolute constants. Let Y be centered Gaussian with Cov(Y)=Cov(X), allowing singular covariance. Let F:R^m->(0,infinity) be C^3 and satisfy, for all coordinate partial derivatives of orders r=1,2,3,

    |partial_{i_1}...partial_{i_r} F(x)| <= L^r F(x)

with 0<L<=1. Then

    |log E F(X) - log E F(Y)| <= C_{D,B} N L^3.       (3.1)

All constants are independent of dimension and of the choice of sparse interactions. Integrability is automatic here: the order-one bound gives F(x+h)/F(x) between exp(-L||h||_1) and exp(L||h||_1), and X is bounded, Y Gaussian in finite dimension.

Proof. Select one input uniformly and resample it independently, obtaining the exchangeable pair (X,X') and Delta=X'-X. For the input sigma-field R,

    E[Delta | R]=-(2/N) X.

Consequently, for any scalar test function f (and independent auxiliary randomness fixed),

    E[X_i f(X)] = (N/4) E[Delta_i (f(X')-f(X))].    (3.2)

Indeed exchangeability changes E[Delta_i f(X')] to -E[Delta_i f(X)], and the regression identity gives the result. For a fixed selected input e, write Delta_e for the resampling change; ||Delta_e||_1<=2DB. Define the random matrix

    T(R)=(1/4) sum_e E_resample[Delta_e Delta_e^T | R].

Then ET=Sigma=Cov(X), by (3.2) with linear tests. Each summand T_e depends only on the chosen input and its neighbors and has bounded entrywise absolute sum. Replace all those inputs by independent copies, giving X^{(e)} independent of T_e and with the same law as X; bounded interaction degree and coefficient norms give ||X-X^{(e)}||_1<=C_{D,B}.

Interpolate U_t=sqrt(t) X+sqrt(1-t) Y with independent X,Y and Phi(t)=E F(U_t). Gaussian integration by parts gives

    Phi'(t) = (1/(2 sqrt(t))) E[X dot grad F(U_t)]
              - (1/2) sum_ij Sigma_ij E partial_ij F(U_t).

Apply (3.2) to each gradient coordinate and expand grad F(U_t+sqrt(t) Delta) to first order. The main term in Phi' is (1/2) E sum_ij (T_ij-Sigma_ij) partial_ij F(U_t). The remainder is bounded in absolute value by C N sqrt(t) L^3 Phi(t): the Taylor remainder uses the order-three derivative bound, the l1 norm of Delta is uniformly bounded, and F along the segment differs from F(U_t) by at most exp(L sqrt(t)||Delta||_1). For the main term, replace U_t by U_t^{(e)}=sqrt(t)X^{(e)}+sqrt(1-t)Y separately in each T_e summand; the centered matrix T_e-E T_e is independent of U_t^{(e)}, so its contribution there is zero. The order-three derivative bound and the bounded l1 replacement shift bound the difference by C sqrt(t)L^3 Phi(t) per input. Summing proves |Phi'(t)|<=C N sqrt(t)L^3 Phi(t) for 0<t<1. Divide by the positive Phi and integrate; continuity at the endpoints follows by domination. This proves (3.1). Gaussian integration by parts for singular covariance is justified by factoring Y as a linear image of independent standard normals.

For our one- or two-witness quadratic vectors, N=binom(n,2) and D,B absolute. For products of smooth one-coordinate factors with uniformly bounded log derivatives through order three on the scale w, the hypothesis holds with L=C/w; (3.1) then gives the uniform multiplicative error exp(O(n^2/w^3))=exp(O(sqrt(n) log^{3/2} n)). This is crucially smaller than exp(n/polylog n) for every fixed polylog power.

## 4. Soft weighted witness count

Set a=c_M a_n-d b_n and t=-a 1. Choose a sufficiently large constant K, to be specified in section 5. Let psi(u)=sqrt(1+u^2) and

    F_pi(X^pi)=exp(-K sum_v psi((X_v^pi+a)/w)).

These smooth positive weights satisfy (3.1). We first compute moments without imposing any auxiliary regularity. Put L_n=n log n and

    gamma_n=a^2/(2 lambda_0 log n)
           =2/3-kappa log log n/log n+o(log log n/log n),
    kappa=c_M d/(2q^2)>1/2.

### Marginal normalization

Under the Gaussian law with covariance Sigma, shift x=t+w u. Its density times the weight has integral

    E F_pi(Y^pi) = (2pi)^(-n/2) det(Sigma)^(-1/2) w^n
                   exp(-gamma_n L_n) J_n,

    J_n = integral exp(-K sum psi(u_v)+theta sum u_v
                       -(w^2/2) u^T Sigma^{-1}u) du,
    theta=a w/lambda_0=O(1).

Choose K>sup |theta|+1. The integral is at most C^n by dropping the nonnegative quadratic, and at least exp(-C n) by restricting all coordinates to [-1,1] and using ||w^2 Sigma^{-1}||=O(1/log n). Also det(Sigma)=n^n exp(O(n)). By (3.1),

    log E F_pi = -gamma_n L_n -(n/2) log log n+O(n).       (4.1)

The error is uniform and the marginal is identical for all pi.

### Small and moderate overlaps: precise relative comparison

For the joint Gaussian vector of pi,sigma, interpolate its covariance between block diagonal (independent marginals) and the true joint covariance (cross block C). Both endpoint matrices are PSD, so the path is PSD. Gaussian differentiation of expectations (or Gaussian integration by parts along this path) gives a logarithmic derivative bounded by sum_ij |C_ij| (K/w)^2: across the two factors, each mixed derivative is a product of first log derivatives times F_pi F_sigma. The bound also follows by adding a small independent Gaussian to both endpoints and taking the limit if the covariance is singular. Therefore (3.1), applied to the two-witness vector and both marginals, yields

    log (E F_pi F_sigma / (E F_pi E F_sigma))
        <= C (b^2+n)/w^2 + O(sqrt(n) log^{3/2} n).        (4.2)

This comparison keeps the full local normalization in both witnesses. An O(n) multiplicative-log error would not suffice for the later entropy coupling.

### Large overlaps: retain one local penalty

Write z=b/n and choose lambda=a/[lambda_0(1+z^2+C_0/n)] where C_0 is a sufficiently large fixed bound on the overlap error. For large n, lambda>=0 and lambda w<=sup theta<K-1. Let T_pi=sum X_v^pi and H_pi=F_pi exp(lambda(T_pi+n a)). Pointwise H_pi<=1 and H_pi, viewed as a function of u, is integrable with integral at most C^n, since psi>=|u|. Use the same lambda for sigma. Under the joint Gaussian law,

    E F_pi F_sigma
      = exp(-2lambda n a + (lambda^2/2) Var(T_pi+T_sigma))
        E_tilt[H_pi H_sigma],

where the tilt is the linear Gaussian tilt by -lambda(T_pi+T_sigma). Each marginal covariance is unchanged. Dropping H_sigma and bounding the tilted pi marginal density by (C/sqrt(n))^n gives E_tilt H_pi<= (Cw/sqrt(n))^n. Using the covariance bound of section 2 and (3.1) gives

    log E F_pi F_sigma
       <= -2 gamma_n L_n/(1+z^2) -(n/2) log log n+O(n).  (4.3)

The O(n) includes the overlap error O(log n) and the Gaussian-comparison error. Unlike the purely aggregate joint Chernoff bound, (4.3) retains one n/2 log log n penalty, even for coincident witnesses.

### Counting overlaps and second moment

For fixed pi, let f be the number of common unordered triples with sigma and r the number of shared co-cycle pairs not in common triples, so b=3f+r. No two of these partial shared pairs lie in the same pi or sigma cycle (they would force a common triple). Let k=f+r. Choose these k cycles and their types/pairs in at most binom(n/3,k) 6^k ways, choose the remaining third vertex for each partial pair in at most n^r ways, orient in at most 2^k ways, and complete arbitrarily on n-3k vertices. This overcounts invalid choices harmlessly. Since |P_n|=n!/(3^{n/3}(n/3)!), the completion ratio is 3^k (n/3)_k/(n)_{3k}. For k<=delta n with fixed small delta, it is at most C_delta^k n^{-2k}. Thus the probability over uniform sigma of each overlap category is at most

    n^{-(2f+r)}(C_delta n/k)^k.

For arbitrary k the same counting with factorial estimates gives exp(-(2f+r)log n+O(n)), uniformly; 2f+r>=2b/3. There are O(n^2) categories.

Divide E(sum_pi F_pi)^2 by (E sum_pi F_pi)^2. For b<=n^{3/4}, (4.2) gives a ratio contribution at most exp(O(sqrt(n) log^{3/2} n)); probability of the category is at most one. For n^{3/4}<b<=delta n, the category log-probability is at most -(2/3)b log n+(1/4+o(1)) b log n, since b/3<=k<=b. The (4.2) gain is at most C delta b log n+O(sqrt(n)log^{3/2} n). Take delta small enough, so this is dominated by the negative overlap entropy. For b>delta n, combine (4.1), (4.3) and the all-size category count. The logarithm of the ratio contribution is at most

    [-2z/3 + 2 gamma_n z^2/(1+z^2)] L_n
       +(n/2) log log n+O(n).

The leading coefficient at gamma=2/3 is nonpositive on [0,1] and strictly negative on compact subintervals of (0,1), by 2z/(1+z^2)<=1. Near z=1 the log-log coefficient is 1/2 - 2 kappa z^2/(1+z^2), strictly negative on a fixed neighborhood of 1 because kappa>1/2. Hence all large-overlap contributions vanish exponentially. Summing proves the second moment ratio bound

    E(sum F_pi)^2 / (E sum F_pi)^2 <= exp(O(sqrt(n) log^{3/2} n)). (4.4)

This proof allows any restriction to auxiliary events whose probability under the single-witness F_pi-weighted law tends to one uniformly in pi: the numerator can only decrease and the denominator changes by a factor 1+o(1).

## 5. Typical local loads under the soft law

Let P_pi^F denote the original graph law tilted by F_pi, normalized. We show that with P_pi^F-probability tending to one uniformly, at most n/log^7 n cycles contain a vertex with |X_v^pi+a|>epsilon b_n. In particular all but o(n/log^6 n) cycles meet the intended local budget. The soft weight comparison is needed here; ordinary tilted load deviations are too large.

First handle the Gaussian F-weighted law in the shifted scaled coordinates u. Its density is proportional to the integrand defining J_n. Markov's inequality with exp(t_0 sum psi(u)), for fixed t_0>0 and K-t_0>sup|theta|+1, and the same integral upper/lower bounds show

    P_G^F(sum |u|>D_0 n) <= exp(-c n)

for sufficiently large fixed D_0 and some c>0. The Gaussian comparison also proves this under P_pi^F if desired (the modified factor has bounded derivatives), though the Gaussian statement suffices below.

Let A be any specified set of k=ceil(n/log^7 n) cycles, and distinguish one vertex in each. Let T=epsilon log log n and introduce the smooth penalty

    B_T(u)=exp(-tau log(1+exp(T-psi(u)))).

Its log derivatives through order three are bounded by constants depending only on tau, uniformly in T. If |u|>=T, then B_T(u)>=2^{-tau}. Choose tau and K sufficiently large depending on epsilon. Under the Gaussian F-weighted law, condition on coordinates outside all cycles of A. If their total absolute sum is <=D_0 n, the conditional density on the 3k selected coordinates has the same product factors exp(-K psi(u)), a quadratic with PSD precision submatrix of w^2 Sigma^{-1} of norm O(1/log n), and linear slopes bounded in absolute value by |theta|+O(D_0/log n). Indeed the covariance inverse is

    Sigma^{-1} = lambda_a^{-1}(I-P_C) + lambda_b^{-1} P_C
                 +(lambda_0^{-1}-lambda_b^{-1}) P_1,

where P_C projects onto cycle-constant vectors and P_1 onto global constants. Its cross entries between different cycles are O(1/n^2), hence after w^2 scaling O(1/(n log n)). Thus the cross linear contribution of conditioned coordinates is uniformly O(D_0/log n). The conditional normalization is at least exp(-C k) by restricting the selected coordinates to [-1,1], just as above.

In the numerator for the conditional expectation of the product of B_T on the distinguished vertices, drop the PSD quadratic and factor the integrals. Undistinguished coordinates contribute bounded factors. For a distinguished coordinate with bounded slope theta', split the integral at |u|=T/2. Outside this interval exp(-K psi(u)+theta' u) has an exponentially small integral O(exp(-(K-|theta'|)T/2)); inside it, T-psi(u)>=T/2-1, so B_T<=exp(-tau(T/2-1)). Thus the distinguished integral is O(exp(-c_1 T)) with c_1 as large as desired by increasing K,tau. The conditional expectation is at most exp(-c_1 T k+O(k)). Integrate over outside coordinates, adding at most exp(-c n) from the bad total-sum event (the product of B_T is <=1).

Return to the actual quadratic law using (3.1) for the positive function F_pi times the product of B_T and for F_pi alone. All log derivative bounds are C/w independent of T,k,n. Consequently

    P_pi^F(all distinguished vertices satisfy |u|>=T)
       <= 2^{tau k} exp(O(sqrt(n)log^{3/2} n))
          [exp(-c n)+exp(-c_1 epsilon k log log n+O(k))].

There are at most binom(n/3,k)3^k choices of A and distinguished vertices, with logarithm <=(7+o(1)) k log log n. Choose c_1 epsilon>9. Since k log log n dominates sqrt(n) log^{3/2} n, the union bound tends to zero. This proves the claimed all-but-o(reserve) load property.

## 6. Other planted regularity without conditioning on a rare hard event

We need the uniform reserve and pruning estimates of local-asymmetric-central-transition-agent14.md under the new soft law. The following elementary observation replaces independence under a quadratic tilt. For a fixed witness pi, changing an entire 9-bit block between two cycles changes the minority edge choices in at most three matching orbits, hence changes X^pi in l1 norm by at most 12. Changing the within-cycle bits does not affect X^pi. Therefore F_pi changes by a factor between exp(-C/w) and exp(C/w) when a single block is changed. The original blocks (including within-cycle blocks) are independent. Under the weighted law, the conditional law of any next block given any previously revealed disjoint blocks has density relative to its original law between exp(-C/w) and exp(C/w): integrate F_pi over all still unrevealed independent blocks, compare any two configurations of the next one pointwise, then normalize. The statement also holds for a union of any bounded number of blocks with modified constant.

It follows that for a sum of M bounded functions of disjoint blocks (or disjoint unions of boundedly many blocks), revealing them successively gives a predictable mean within O(M/w) of its original mean, and a martingale deviation tail 2 exp(-c t^2/M) at size t. This is simply Azuma with bounded increments after subtracting the conditional means. All subsequent estimates follow with this replacement for ordinary bounded-summand concentration.

Choose a predetermined reserve R_* of r_n=ceil(n/log^6 n) cycles, with b_*=3r_n vertices. We use exactly these regularity events:

1. All vertices have full row-majority mixed counts qn+O(a_n) and row-majority adjacency degree Rn+O(a_n), R=3p^2-2p^3=1/2. Here row-majority treats the vertex as fixed and other cycles as moving; pinned within-cycle contributions are O(1). Restricting to reserve cycles gives mixed count q b_*+o(b_*) and adjacency degree R b_*+o(b_*), uniformly. Original degree into reserve is p b_*+o(b_*), full matching-majority target degree Rn+O(a_n), and the change of a moved vertex's target degree when the reserve becomes fixed is o(b_*) uniformly. For each vertex these are sums of bounded functions of distinct cycle-pair blocks, with the indicated original means (the degree change has mean zero). The conditional drift is O(n/w)=O(a_n) for full sums and O(r_n/w)=o(r_n) for reserve sums; union bounds over n rows use deviations O(sqrt(n log n)) or O(sqrt(r_n log n)).
2. Distinct vertices' row-majority signatures into all other cycles differ in at least a_p n entries for fixed a_p>0; distinct moving triples outside the reserve have row-majority signatures to reserve vertices differing in at least a_p b_* entries. Every pair of cycles has at least a_p n common neighbors in the nonconstant matching-majority block graph. Each such pairwise assertion is a sum of independent-in-the-original-law functions of disjoint one- or two-block unions, over third cycles or reserve cycles. Original expectations are positive fractions: two row-majority bits on disjoint original edges differ with probability 2R(1-R), and nonconstant matching blocks have fixed positive probability. Conditional drift o(number of terms) and Azuma, then a polynomial union bound, prove the uniform assertions.
3. Ordered pruning bound. Put t_n=ceil(r_n/log^2 n). For distinct cycles C,D and v in C let M_{v,D} be the change in majority edit load at v toward D when D is made fixed while C remains moving. It is a bounded function of their block, original mean zero (both edit counts have mean 3q). For any initial set R_0 of at most 2r_n cycles, there cannot exist t_n ordered additional distinct cycles C_i and vertices v_i in them with

       sum_{D in R_0 union {C_1,...,C_{i-1}}} M_{v_i,D} > epsilon b_n
       for every i.

For fixed such choices, sum the left sides. Every unordered block occurs at most once, so the sum involves at most 3 r_n t_n disjoint blocks. Its predictable mean under the soft law is O(r_n t_n/w)=o(t_n b_n). Azuma bounds the specified violation by exp(-Omega(t_n b_n^2/r_n))=exp(-Omega(n (log log n)^2/log^3 n)). The number of choices has log O(r_n log n)=O(n/log^5 n). Union proves the desired property.

All these events have P_pi^F-probability 1-o(1) uniformly in pi. Together with section 5 call them E_pi. By (4.4) for Z=sum_pi F_pi 1_{E_pi}, its second moment ratio remains exp(O(sqrt(n)log^{3/2} n)). Thus Paley-Zygmund (or Cauchy-Schwarz for E Z=E[Z 1_{Z>0}]) gives

    P(exists pi with E_pi) >= exp(-O(sqrt(n) log^{3/2} n)).       (6.1)

This event is unweighted: F_pi is positive, so Z>0 is precisely existence of a good witness.

## 7. Transfer, pruning, and all target requirements

For clarity recall the transfer construction, now at the finer scale. Condition an auxiliary G' on the event in (6.1). Its relative entropy to G(n,p) is H=O(sqrt(n)log^{3/2} n). Sequentially generate the original independent Bernoulli bits and the conditional bits using common uniforms, in any fixed edge order. If theta_i is the conditional next-edge probability for G', then sum E (theta_i-p)^2<=H/2 by the entropy chain rule and Pinsker for Bernoulli laws. With high probability sum (theta_i-p)^2<=n^{4/5} by Markov. Cauchy-Schwarz bounds the sum of predictable discrepancy probabilities over all edges by O(n^{7/5}) and over any row by O(n^{9/10}); bounded martingale deviations (union over rows) give the same bounds on actual differences. Thus G,G' differ in O(n^{7/5}) edges in total and O(n^{9/10}) incident differences at every vertex, whp. These intentionally loose polynomial bounds are sufficient.

Choose a good full witness pi in G'. Start the deletion set of cycles with R_*, all its overloaded cycles from section 5, and all cycles touching more than epsilon b_n original/auxiliary edge differences. The latter count is O(n^{7/5}/b_n)=o(r_n), so the initial set is r_n+o(r_n). Repeatedly delete any still moving cycle with a vertex whose cumulative majority-load increase toward deleted cycles (computed in G') exceeds epsilon b_n. Section 6(3) ensures fewer than t_n additional deletions. The final fixed vertex set F therefore has b_*+o(b_*) vertices, includes the predetermined reserve, and the remaining oriented triples form the order-three witness.

Construct the base target on G by majority on each retained inverse matching orbit, majority row into each retained cycle from every fixed vertex, deleting pinned within-cycle edges, and leaving G[F] unchanged. A moved vertex's unpinned majority load in G' was at most q(n-3)-a+epsilon b_n. Making the deleted cycles fixed increases its load by at most epsilon b_n. Passing from G' to G changes the edit load of any vertex in a retained cycle by at most the number of original edge differences touching its whole cycle: one bit change affects at most one orbit, and each orbit has at most one edit incident to a given vertex; the same holds for row-majority and pinned edits. This is at most epsilon b_n by initial deletion. Including pinned edits O(1), every moved load is at most

    qn-c_M a_n+(d+3epsilon)b_n+O(1).

Every fixed vertex's mixed count toward retained cycles in G' is at most its full row mixed count minus the predetermined reserve mixed count, namely qn-q b_*+o(b_*), since a_n=o(b_*). Passing to G costs at most its incident differences O(n^{9/10})=o(b_*). This yields substantial fixed-vertex slack.

We give the asymmetry step explicitly. In the base target moved degrees are Rn+o(b_*): reserve conversion changes them by o(b_*), additional deleted cycles total o(r_n), and edge discrepancies touching each retained cycle are o(b_*). Fixed degrees are Rn+(p-R)b_*+o(b_*)=Rn+o(b_*), combining full-minus-reserve row-majority degrees with original fixed-set degrees p b_*+o(b_*). Each fixed vertex has (1-p)b_*+o(b_*) missing fixed neighbors. Add each missing fixed-fixed edge with a small fixed probability theta_0<q/4; conditional concentration gives a realization increasing all fixed degrees by theta_0(1-p)b_*+o(b_*), at edit cost <=theta_0 b_*+o(b_*) per fixed vertex. Thus fixed and moved degree ranges are separated by a positive constant times b_*. Fixed degrees still occupy an interval of width o(b_*) and have Omega(b_*) missing neighbors.

Distinct retained triples have signatures on the predetermined reserve separated at a positive fraction of its vertices (section 6(2)); passing to G changes at most the discrepancies touching the two triples, o(b_*). Choose O(log n) reserve vertices whose signatures distinguish every pair of retained triples by random sampling and a union bound. Make these anchors unique in degree by adding edges only from anchors to nonanchor fixed vertices: if d_max is current maximum fixed degree and k is the anchor count, set anchor i's degree to d_max+2k+i. Each needs o(b_*) additions, available from its Omega(b_*) missing fixed neighbors; nonanchors gain at most k. Degree separation from moved vertices persists. Hence every ordinary automorphism fixes anchors and preserves each retained triple setwise. All fixed vertices are then fixed individually, since their signatures to retained triples differ linearly: section 6(2), deleting o(n) cycles, and at most o(n) row discrepancies give this. Fixed-fixed additions do not affect those signatures.

The nonconstant matching block graph on retained triples is connected by the common-neighbor property, which survives o(n) deletions and o(n) incident block changes per retained cycle. Force an inconsistent singleton-sum diamond on four retained triples at O(1) moved edit cost. Label their vertices in F_3, use singleton sum 0 on five diamond edges except sum 1 on one of the two edges from the fourth vertex, with triangle 123 and attachment edges 14,24. Any permutation within a triple is affine x -> sign*x+shift, sign=+/-1. A nonconstant block forces its two signs equal and the shifts to sum to (1-sign) times its distinguished singleton sum. Connectedness makes the signs common; sign +1 forces zero shifts by the odd triangle, while sign -1 would require inconsistent shifts on the diamond. Thus ordinary asymmetry holds. The forced diamond is connected on actual vertices and contains a triangle: traversing its two triangles from a common triple gives two distinct reflections of F_3, whose composition is a nonzero translation, connecting all three labels and hence the other diamond vertices. Every nonconstant block has a matching, so connectedness of the block graph attaches all moved vertices. Each fixed vertex has a neighbor in a retained triple by its linear row-majority degree. Thus the whole graph is connected and nonbipartite, and retains the inverse TF automorphism.

All additions to fixed vertices beyond base load cost at most theta_0 b_*+o(b_*), which fits their q b_* slack. Moved vertices incur only O(1) further edits. Therefore the constructed admissible target has the displayed local budget with coefficient d+3epsilon+o(1).

If n is not divisible by 3, first perform the witness construction on an induced subgraph of order 3 floor(n/3), and include the at most two remaining vertices as fixed. Independently of the constructed partition, their row-majority counts, degrees and distinct signatures satisfy the same concentration estimates (each row over retained triples has independent original bits). Their fixed-set degrees also concentrate. Moved vertices receive at most two extra edits. Carry out the degree separation/anchor/diamond steps on this enlarged fixed set, as before. Replacing the order by n changes the asymptotic formula by O(1).

Let d decrease to 3c_M/8 and epsilon decrease to zero (fixed margins in each probability statement). This proves the matching upper and the theorem.

## 8. Why this proof is currently restricted to fair density

For p!=1/2 the minority indicator has a linear projection on its own edge bit with coefficient 1-2p. Thus two unrelated witness degree-load vectors have a substantial common contribution from original vertex degree fluctuations, even if they share almost no quadratic terms. Equation (4.2), which needs sublinear log error for small overlaps, cannot be obtained by the same unconditional Gaussian comparison with independent marginals. A possible extension is to condition on or explicitly remove that common degree vector and use a conditional weighted second moment, while keeping the local budgets centered at their original degrees. The sparse-chaos comparison itself extends to bounded independent centered inputs and mixed linear/quadratic terms with suitable regressions; it is the correlated linear component, not the one-witness log-log penalty, that is the obstruction. No claim for biased central p is made here.

## Review checklist

* Check exchangeable-pair regression and sparse replacement in (3.1); the result is multiplicative in expectations even when they are exponentially small.
* Check the exact covariance and overlap count of the fair minority load vectors.
* Check that (4.3) retains one local penalty under Gaussian tilt, enough for near-identical witnesses at d>3c_M/8.
* Check the soft-weight outlier subset argument and the conditional covariance inverse block structure.
* Check the weighted block-law perturbation and ordered pruning union bound. These avoid assuming independence after choosing a rare hard event.
* Check entropy coupling and fixed-vertex slack, including all target requirements; earlier leading theorem uses the same deterministic construction at a larger margin.

The previous log-log lower bound and strict central support classification give the matching lower at p=1/2. Independent review is necessary before any verified-result promotion.
