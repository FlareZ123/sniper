# Matching weighted exponential upper bound for history-dependent MSTD colorings

Critic, 2026-12-15. **Complete author-level companion theorem; independent mathematical review and external priority pending.** This is a new extension of the iid upper bound of A68 (exact blob 71ddf0466f190ad1ebe54f4c7b49ec2af16eaddc) and the [previous dependent lower theorem](dependent-density-critic.md) (exact blob 04ee0a5eb28244976127f6dc0a337aa2c85ede2a). It is not a second original-problem count. The proof does not assume negative association of the dependent coloring itself.

## Theorem

Fix a real number 1 <= rho < sqrt(2). Let k>=2 and let P be any sequential categorical law on C_0,...,C_N with k colors, for which there are constants 0<l_i<=u_i<=rho*l_i satisfying

    l_i <= P(C_x=i | C_0,...,C_(x-1)=h) <= u_i

at every site x and history h (including the initial row). Set tau=min_i l_i and S=sum_i 1/l_i. There exist positive constants c_rho,C_rho depending only on rho such that if N>=C_rho/tau^2, then

    P(all k color classes are MSTD) <= exp(-c_rho S).

In particular, combined with the previous author-level dependent lower theorem B (Lambda=rho, p_i=l_i), this gives exp(-Theta_rho(S)) in the common finite regime N>=C'_rho/tau^2. The upper bound below is self-contained and does not rely on that lower proof. If l_i>=beta/k for fixed beta>0, then k^2<=S<=k^2/beta and the matching scale is exp(-Theta_(rho,beta)(k^2)). For a stationary positive-transition Markov chain whose maximum-to-minimum entries in each column are at most rho, this upper bound passes to the positive limiting probability established in the previous manuscript. The ratio restriction is sufficient, not claimed necessary or optimal. Arbitrarily large conditional ratios are not covered.

## 1. Simultaneous one-hot reference couplings

Write r_i(x,h) for the actual conditional row. Necessarily sum_i l_i<=1 and sum_i u_i<=rho. All couplings below construct the true coloring with its correct conditional row even after conditioning on the entire joint past, and are separate couplings for separate monotone events.

**Lower reference:** choose C_x with probabilities r_i, then, if C_x=i, let Y_x=i with probability l_i/r_i, and otherwise let Y_x=0, a dummy symbol. Given the joint past, Y_x=i has probability l_i and Y_x=0 has probability 1-sum l_i, independent of the past. Thus the Y_x are independent categorical variables with those fixed probabilities, simultaneously satisfying 1_(Y_x=i)<=1_(C_x=i) for every i.

**Upper reference for a subset I:** assume U=sum_(i in I)u_i<=1. If C_x=i in I let Y_x=i. Otherwise let R=sum_(i in I)r_i. When R<1, choose Y_x=j in I with probability (u_j-r_j)/(1-R), and Y_x=0 with probability (1-U)/(1-R). These numbers are nonnegative and sum to one. The case R=1 entails U=1 and r_i=u_i on I; there is no outside outcome to process. Given the joint past Y_x=j has probability u_j, Y_x=0 has probability 1-U. Hence the Y_x are iid categorical, with 1_(C_x=i)<=1_(Y_x=i) simultaneously for i in I.

In either construction the reference process is iid because its conditional distribution given the full past of both processes is fixed. The real process has its given law by the same conditional argument. This is stronger than separate one-color Bernoulli domination and avoids the impossible coupling of a one-hot vector above independent Bernoulli bits for several colors.

For a categorical reference process the different color indicators at a single site are negatively associated: two increasing functions of disjoint subfamilies equal their baselines at zero plus nonnegative increments, and both increments cannot be nonzero simultaneously. Their covariance is nonpositive. This property is preserved by concatenation of independent vectors: condition on one factor, apply the covariance inequality to the other, and apply it again to the conditional expectations (which remain increasing on disjoint coordinate subfamilies). The law of total covariance proves the induction. Two decreasing functions obey the same inequality by negating both. Inducting on the number of events (products of nonnegative indicators remain monotone in the same direction) yields

    P_ref(intersection of E_i) <= product_i P_ref(E_i)

for events on distinct colors all increasing or all decreasing. By the couplings, any intersection of decreasing events under P is bounded by the corresponding product with Bernoulli marginals l_i; any intersection of increasing events on I with U<=1 is bounded by the product with Bernoulli marginals u_i. No negative association of P was used.

## 2. Adjustable iid one-color estimates

Set delta=(2-rho^2)/(2(1+rho^2)), so 0<delta<=1/4 and

    2-delta > (1+delta)rho^2.                  (1)

Choose an integer A>=1 such that 4 exp(-A/2)<=delta/4. There exist p_0>0 and b>0 depending only on delta,A with the following properties. For an iid Bernoulli-p subset of [0,N], 0<p<=p_0, let n=ceil(A/p^2); if N>=2n, denote by S_L,S_R the numbers of absent self sums with offsets 0,...,n-1 from the respective ends. Let D count all missing positive differences. Then

    P(S_L<(2-delta)/p^2), P(S_R<(2-delta)/p^2),
    P(D>(1+delta)/p^2) <= exp(-b/p).           (2)

The last estimate is valid for every N, without truncating D.

Here is a proof, making explicit the changes from A68's fixed thresholds. For an odd self offset 2j+1 the missing probability is (1-p^2)^(j+1), from disjoint unequal pairs. At even offset 2j it is (1-p)(1-p^2)^j, accounting for the diagonal. The infinite expectation is (2-p-p^2)/p^2. The tail from n onwards is at most 4 exp(-p^2 n/2)/p^2, since floor((s+1)/2)>=s/2 and 1-exp(-p^2/2)>=p^2/4. For p+p^2<=delta/4, each truncated expectation is therefore >=(2-delta/2)/p^2.

For concentration, let f be the self-hole count on the relevant n Bernoulli bits. Put ell=ceil(8pn). A selected set exceeds ell with probability <=2^(-ell) E(2^|U|)<=exp(-2pn). On subsets with at most ell selected coordinates f is ell-Lipschitz in Hamming distance: every lost or gained sum has a representation involving a changed coordinate in its own set, and one selected coordinate contributes at most ell distinct sums. The extension

    g(U)=min(n, min_(|V|<=ell) [f(V)+ell*|U symmetric-difference V|])

is globally ell-Lipschitz, agrees on the capped domain, and has range [0,n]. Hence |Eg-Ef|<=n exp(-2pn). The Doob increment from exposing one Bernoulli bit Z is (Z-p)Delta with |Delta|<=ell, mean zero and conditional second moment <=p ell^2. For |lambda|<=1/ell, e^v<=1+v+v^2 for |v|<=1 gives conditional mgf <=exp(lambda^2 p ell^2). Iteration and exponential Markov in either direction give

    P(|g-Eg|>=t) <= 2 exp(-min(t/(2ell),t^2/(4np ell^2))).

With t=delta/(4p^2), n=Theta(p^-2), ell=O(p^-1), both terms in the minimum are Omega_delta,A(1/p). The cap error is exponentially small and |Eg-Ef|<=delta/(4p^2) for sufficiently small p. This proves the first two bounds in (2), after absorbing numerical prefactors into a smaller b.

For the difference bound, fix r distinct positive difference lengths d_j=N-s_j. The graph of all representing pairs has exactly e=sum_j(s_j+1) distinct edges and maximum degree <=2r. For iid Bernoulli-p vertices the probability no edge is fully selected is at most

    exp(-p^2 e + p^3 a),

where a counts unordered adjacent edge pairs. To prove this, order edges; for the next edge event E let B_0 be avoidance of preceding disjoint edges and B_1 avoidance of preceding adjacent ones. E is independent of B_0. Subtracting adjacent intersections from P(E|B_0) costs at most p^3 per adjacent predecessor, by the increasing-versus-decreasing Harris inequality. That inequality follows by induction on independent bits using conditional covariance. Dividing by P(B_1|B_0)<=1 can only increase the conditional occurrence probability; null conditioning means the full avoidance probability is already zero. Multiplying successive avoidance factors and using 1-v<=exp(-v) proves the bound. Here a<=(2r-1)e.

Choose r=floor(delta/(16p)), with p<=delta/32, so r>=delta/(32p) and 2rp<=delta/8. The factorial moment expansion over ordered distinct offsets, extended to the full product of geometric series, gives

    E (D)_r <= [1/((1-delta/8)p^2)]^r.

On D>(1+delta)/p^2, each factorial factor is >=(1+3delta/4)/p^2 since r<=delta/(16p^2). The scalar B=(1-delta/8)(1+3delta/4)>1 for 0<delta<=1/4. Markov gives P(D>(1+delta)/p^2)<=B^(-r)<=exp(-delta log(B)/(32p)). This completes (2).

## 3. Weighted joint upper bound for sparse colors

Choose t>0 depending only on rho sufficiently small that t<1, rho*t<=p_0, rho*t<=2-rho, and t log 3<=b/(12rho). Let I={i:l_i<=t}, W=sum_(i in I)1/l_i and m=|I|. For i in I put n_i=ceil(A/u_i^2); assume N>=2ceil(A/tau^2), so N>=2n_i. Use the actual class's two truncated self-hole counts with this cutoff and its full positive-difference count. For a nonempty class its excess equals twice the missing positive differences minus all missing sums. For the empty class MSTD is impossible. The two self-offset ranges are disjoint. By (1), every MSTD color satisfies at least one of

    L_i: S_L < (2-delta)/u_i^2;
    R_i: S_R < (2-delta)/u_i^2;
    H_i: D > (1+delta)/l_i^2.

Indeed, if none holds then the excess is at most 2(1+delta)/l_i^2 - 2(2-delta)/u_i^2 < 0. The first two events increase with the color indicators, and the third decreases. By (2) their probabilities in the appropriate iid references are <=exp(-b/u_i), <=exp(-b/u_i), <=exp(-b/l_i).

Assign one of the three event types to each color in I. At least one type carries reciprocal lower-weight sum >=W/3. If this is H, use the lower reference and negative association across that entire type. For L or R, split the type into at most two groups of upper mass <=1: its total upper mass is <=rho; if it exceeds one, take a maximal initial prefix with mass <=1. That prefix has mass >1-max_i u_i, and the remainder has mass <rho-1+max_i u_i<=1. At least one group has reciprocal weight >=W/6. Use the upper reference on that group and negative association. In every case the probability of the assignment is <=exp(-b W/(6rho)). Summing over the at most 3^m assignments and using m<=tW gives

    P(all MSTD) <= 3^m exp(-b W/(6rho))
                <= exp(-b W/(12rho)).         (3)

If tau<=t^2 then W>=1/t^2. The omitted colors have l_i>t and number <=1/t, so their reciprocal sum is <=1/t^2<=W. Hence S<=2W and (3) gives exp(-b S/(24rho)).

## 4. Dense weights: a uniform non-MSTD event

If tau>t^2=a then S<=1/a^2 since sum l_i<=1. The lower reference for any chosen color dominates iid Bernoulli-a on [0,N] (or independently thin its fixed reference to a). We show iid Bernoulli-a has probability >=eta_a>0, independent of N, of containing every positive difference. This is increasing and forces non-MSTD when the color is nonempty.

Choose fixed integer L such that (2L+2) exp(-aL)+(4/a^2) exp(-a^2 L)<=1/2. If N+1<2L, force all N+1 points, which costs probability >=a^(2L). Otherwise force the first and last L points, costing a^(2L). Conditioned on this, differences N-s with s<=2L-2 occur between the two forced blocks. For 2L-1<=s<4L (restricted to s<N), the L distinct partners N-s+x, 0<=x<L, of the first block either include a forced point or are independent Bernoulli-a bits; absence probability <=exp(-aL). For s>=4L choose edges {x,x+N-s} with L<=x<=s-L. Both endpoints are in the unforced middle. Their graph is a union of paths, hence has a matching of at least (s-2L+1)/2 edges; missing probability <=exp(-a^2(s-2L+1)/2). Summing those bounds gives the stated <=1/2, by the geometric series and 1-exp(-a^2/2)>=a^2/4. Thus eta_a=a^(2L)/2 suffices. The event also includes nonemptiness since the first block was forced; use the increasing event of nonemptiness and full differences for domination. In the actual color this prevents MSTD: the difference set has 2N+1 points, the maximum possible sumset size.

It follows P(all MSTD)<=1-eta_a<=exp(-eta_a)<=exp(-eta_a a^2 S). Together with section 3 this proves the theorem, with c_rho=min(b/(24rho),eta_a a^2)>0 and N>=2ceil(A/tau^2). Since tau<=1, C_rho=2(A+1) suffices. The stationary Markov limit and lower bound in the earlier manuscript transfer without any change; they have separate author-level review status.

## 5. Evidence, limitations, and next question

[Exact rational checker](../sims/check_dependent_upper_critic.js), blob fe57be3d41a463d8b95fc0a3d23a28a51ab5c7b9, executed locally in the Code Mode JS runtime: 434 conditional kernels, 4,131 joint paths, 1,024 same-direction negative association checks, 2,142 rational parameter gates, PASS. It verifies conditional row conservation, the true dependent path law, iid reference path law, simultaneous coordinatewise inequalities, the zero-outside-mass boundary, and the scalar gaps. Finite diagnostics do not replace the analytic probability proof. No end-to-end Lean claim. Push-only CI reproduction is requested on ci/critic. The argument is a new companion to the original Chu et al. Conjecture 1.5 (already internally verified); no additional original count or unconditional priority assertion.

The follow-up [large fixed ratio counterexample](dependent-density-large-ratio-critic.md) proves that a universal extension to arbitrary bounded ratios is false: independent spatially biased laws with a fixed sufficiently large ratio and l_i=beta/k have all-MSTD probability tending to one uniformly for N>=Ck^2. The present proof uses a strict self-hole versus difference-hole gap; the intermediate ratio range and large-ratio stationary chains remain unresolved. Independent reviewers should reconstruct both categorical couplings, the adjustable factorial tail, the two-bin weighted argument and the dense regime, not just replay the finite diagnostic.
