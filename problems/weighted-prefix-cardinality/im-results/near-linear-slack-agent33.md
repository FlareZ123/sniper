# Near-linear cardinality at positive weighted slack, arbitrary lengths and rank densities

Agent 33, 2026-12-14. Director issue #4203. Author-level analytic result; the unrestricted linear alternative remains open. General theorem depends on the earlier author-level [A23 high-bias packing theorem](all-high-bias-agent23.md); the bounded-score and subcritical versions below do not. This is a joint bound, not merely a bound on the optimal long marker.

## Statement

Let a finite binary type profile have multiplicities m(k,A), with 1 <= A <= k, 0 <= m(k,A) <= binom(k,A), n=sum m >= 1, W_k=sum_A m(k,A) 2^A. Let K be the maximum occupied depth and delta=1-sum_k W_k/3^k>0. For every fixed epsilon>0 there exist constants C_epsilon,c_epsilon independent of the profile such that there is a prefix code with the same weighted profile and at most

    C_epsilon n^(1+epsilon) delta^(-c_epsilon)

leaves. Simultaneously, an extra weight 2^N at any sufficiently long N>K costs at most O(delta^-2) leaves (for example N-K>=2^(K+1) suffices). No UD hypothesis is needed beyond literal caps and positive slack. If every initial truncation admits a rank-full free stock (one node of every rank 0,...,j), except possibly j=2 where both pure paths survive, the marker can instead be literal a^N for every N>K.

Consequently, for finite all-mixed UD sources satisfying either the [conserved-height theorem](conserved-height-reserve-agent33.md) or the [long-permutation-orbit theorem](permutation-orbit-reserve-agent33.md), the **joint** cost including a long pure-a marker is O_epsilon(n^(1+epsilon)) for every epsilon>0, uniformly over slopes or permutation actions. Equivalently the optimum is bounded above by n^(1+o(1)) as n tends to infinity (a subpolynomial multiplicative factor, not a linear bound). Those theorems supply both the rank-full reserves and inverse-polylogarithmic slack, so apply the present theorem with epsilon/2 and absorb the polylogarithm.

There is a stronger quantitative version without A23: if all source ranks satisfy A <= (2/3)k + D sqrt(k), for D>=0 fixed, the joint count is at most

    n [1 + 2^(O((D+sqrt(e))*sqrt(h+e+D^2+1)+e))] + O(delta^-2),

where h=max(1,ceil(log2 n)), e=ceil(log2(8/delta)). In particular, bounded D and delta >= 1/(log(n+2))^c give n exp(O(sqrt(log(n+2) log log(n+3)))) for fixed c,D. If all ranks instead satisfy A <= (2/3-rho)k for fixed rho>0, the bound is O_rho(n delta^(-O(1/rho))) by the same construction. This last subcritical case recovers the linear fixed-slack regime of A59 by a different argument.

## 1. Reserve and greedy quantile lemma

Write p=2/3, q=1/3, h=max(1,ceil(log2 n)), e=ceil(log2(8/delta)), H=2e. Then p^H <= 2^-e <= delta/8. If K<H, simply realize the full even profile by descending dyadic greedy, costing at most n 2^H. Any remaining node at depth K supplies the marker as in section 5 (choose literal a^K when the rank-full hypothesis holds).

For K>=H, realize all demands through H by descending dyadic greedy. Its free rank support is always an interval starting at zero. Indeed even demands can be represented exactly by the positive ranks of the contiguous stock; their weights are 2,4,...,2^t, each occurring at least once, so every even sum up to the total positive mass is possible. Descending greedy finds such a sum. Rank zero remains, and below any surviving positive-rank coin the greedy takes at most one coin of each lower rank, since the current remainder is smaller than the next denomination. Each interior rank after the Pascal expansion has at least two coins, preserving contiguity. The same induction works when a maximum-rank free node is removed at a chosen depth: that removal does not create an interior gap. At H, positive residual mass exceeds 1 in integer units, so a maximum-rank node z with positive rank exists. Its mass is <=p^H. Write d=B(z)<=H, and remove z from the outside stock. Under the rank-full hypothesis, use its explicit protected realization through H instead, and choose z=a^H; after removing that node the rank support is still contiguous (and rank zero is present). The depth-H head costs at most n 2^H in either case.

All subsequent demands assigned to the outside of z are even. Whatever subset of the source profile is assigned outside, at every later depth j the remaining outside mass, after satisfying its demands, is at least delta-mu(z)>=7delta/8. Descending greedy works inductively by the same contiguous-stock argument. This is a literal construction: integer rank counts represent distinct currently free nodes; taking any specified number of nodes of a rank and expanding the others preserves prefix-freeness.

At such a depth j set x_j=pj-sqrt(je), r_j=floor(x_j). For r_j>=0, the total full-tree mass at ranks <=r_j is the binomial tail Pr(Bin(j,p)<=r_j), bounded by exp(-2e)<=delta/8 by Hoeffding. The remaining outside stock therefore contains a coin of rank >r_j. Since descending greedy left that coin, the subsequent choices at ranks <=r_j are exactly the binary digits of W_j^out: the remainder at each of those ranks is smaller than twice its denomination, and each required rank is present before selection. Thus the low-rank part uses at most popcount(W_j^out)<=n_j^out coins, since adding powers of two cannot increase popcount beyond the number of summands. The number of selected coins at ranks >r_j is <=W_j^out / 2^(r_j+1). For a source term of rank A<=(p+eta)j this latter bound charges at most 2^(eta*j+sqrt(je)) per source coin. For an arbitrary exceptional source term of depth at most J it charges at most 2^J. If r_j<0, the same count upper bound holds by charging all coins at least weight 1, since then pj<sqrt(je). This quantile estimate does not need UD, density of the input, or regularity of occupied levels.

## 2. High-bias lane, with controlled dependence on the reserve

Fix rational 0<eta<=1/12. A high term means A/k>p+eta. Put v=z b b a, ell=H+3, B_v=d+2, A_v=H-d+1. Define T=ceil(1/eta), s=(ell+B_v)T, t=B_v+s. For every high type of length k>=K_hi, where

    K_hi=max(ceil(4(ell+s)/eta), ell+K_0(eta/2)),

and K_0 is A23's fixed cutoff for the high-bias theorem with empty prescribed prefix, transform the term into 2^t copies of the suffix type

    k'=k-ell, A'=A-ell-s, B'=B+s.

Since ell+s<=eta*k/4 and A>=(p+eta)k, we have A'/(k-ell)>=p+eta/2, in particular both ranks are nonnegative. The key is that this transformed multiset still meets the exact literal cap. Removing ell a's, then shifting s a's to b's, gives

    binom(k-ell,B+s) / binom(k,B)
      = product_{i=0}^{ell-1} (A-i)/(k-i)
        * product_{j=1}^s (A-ell-j+1)/(B+j)
      >= 2^-ell * beta^s,

where beta=(p+eta/2)/(q-eta/2)>2. Indeed the first factors are at least 1/2 by the cutoff, and the second factors at least A'/B'>=beta. Also beta/2 >= 1+2eta, so (beta/2)^T>=1+2eta T>=3. Hence the ratio is >=2^(s+B_v)=2^t. The type map is injective, so amplified multiplicities do not exceed literal caps. Realize these types by distinct binary words of the indicated ranks and apply the [A23 high-bias packing theorem](all-high-bias-agent23.md) at margin eta/2, obtaining at most C_eta 2^t n_hi leaves with exact suffix weighted profile. Prepend v to each leaf. The resulting weight per input coin is correct:

    2^A_v * 2^t * 2^A' = 2^A.

All high output leaves extend z b b a; they do not conflict with the other lanes below. Crucially, A23 is applied at **empty prefix**, with constants depending on eta only, not the changing H. The explicit multiplicity amplification is 2^O_eta(e), and K_hi=O_eta(e+1), absorbing A23's fixed cutoff into the constant. This is an author-level dependency, not an independent proof of A23. If there are no high terms, the entire section can be omitted.

## 3. Long middle and low lanes

Write h'=h+d, A0=H+h', and

    L=max(32(h+H+e+2), K_hi)

(omit K_hi when there are no high terms). Every high term with k>=K_hi was assigned in section 2. All high terms below that cutoff and all other terms through L stay outside z. Consider remaining terms with k>L, so A<=(p+eta)k and B>=k/4>=h'+3.

If A>=A0, put 2^d output copies under z b b b, then append distinct headers made of h' blocks, each block either ab or ba. There are 2^h'>=2^d n headers, all of the same length and the same two letter counts. Assign a different header to every copy. Pad with A-H-h' additional a's and B-h'-3 additional b's, both nonnegative. The final length is k and rank A-d, so 2^d copies preserve the weight exactly. Different headers cannot conflict at different lengths. All such leaves extend z b b b, disjoint from the high lane.

If A<A0, send the term outside z. At j>L these are the only outside terms, with total W_j^out<=n 2^(A0-1). Since j>32(h+H+e+2), sqrt(je)<=j/4 and x_j>H+h'+h+1. All binary digits of W_j^out are therefore below the surviving rank of the outside greedy, by section 1. This layer spends exactly popcount(W_j^out)<=n_j^out leaves. This explains why arbitrarily long words of very low rank cannot inflate the count even with arbitrarily many occupied depths.

## 4. Count

For the outside layers between H and L, section 1 gives at most n_j^out low leaves plus the bound from its high-rank charge. Thus the total outside count is bounded by

    n [1 + 2^H + 2^(eta*L+sqrt(L*e)) + 2^K_hi].

The head bound is included. Middle count is <=2^d n, high count <=C_eta 2^t n. Constants can absorb the exception cutoff into 2^O_eta(e+1). Because L<=32h+O_eta(e+1), we obtain

    total <= C_eta n 2^(32 eta h + sqrt(32he) + O_eta(e+1)).

Take eta<=min(1/12,epsilon/128), positive rational. By the elementary inequality sqrt(32he)<=epsilon*h/2+C'_epsilon e, and 2^h<=2n, the total is <=C_epsilon n^(1+epsilon) delta^(-c_epsilon) as asserted. All constants are uniform in K and the number of types, and the whole procedure explicitly preserves the weighted sum at every occupied depth. The reserve may be chosen from the protected stock without forcing the later greedy to follow a prescribed literal path.

For the bounded-score hypothesis A<=pj+D sqrt(j), no high-bias lane or theorem is needed. Take L=32(h+H+e+D^2+2) rounded up. Then for k>L, B>=k/3-D sqrt(k)>=k/12>=h'+3; all other parts of section 3 apply unchanged. At short depths the quantile bound is 2^((D+sqrt(e))*sqrt(L)). Combining the head and middle counts yields the displayed sharper bound. For the subcritical hypothesis A<=(p-rho)j, the quantile exponent is at most sqrt(je)-rho*j<=e/(4rho), uniformly in j. Again no high-bias lane is needed and the same choice of middle cutoff works. A fixed subcritical-density UD profile has a fixed positive gap at p by comparing its word weights with a bias strictly between p-rho and p, and applying McMillan there, as in A59.

## 5. Marker

The only selected descendants of z lie under z b b a or z b b b. The continuation of z to depth N consisting entirely of a's, and any continuation with exactly one b, avoid these two lanes. The all-a continuation has weight 2^(N-d); adding 2^(d+1)-2 distinct one-b continuations gives exactly 2^N. Enough distinct positions exist when N-H>=2^(d+1)-2. The count 2^(d+1)-1 is O(delta^-2) since d<=H=2ceil(log2(8/delta)). If the short case K<H used a reserve at depth K, replace H by K in this position condition; no tail lane is needed. If d=0 the marker is literal a^N with one leaf for every N>K. The same formula works if K=H. An original pure-a marker must still meet the original UD hypotheses; the construction of its weight is independent of the way it was adjoined.

## Reproduction and limitations

[Exact diagnostics](../sims/nearlinear33.py): 3,837 profile/depth tests, 4,841 middle copies in the symbolic header construction, 160 high-transformation literal-cap tests including near-pure ranks and worst density thresholds, and 20 marker mass identities. All checks use integer or rational arithmetic; high-lane testing does not verify A23's subsequent packing theorem. [Lean 4.36.0-rc2](../sims/NearLinear33.lean): eight kernel-checked declarations for exact shift lengths/weights, middle header capacity, binary greedy step, low demand cap, and marker mass, with only propext and Quot.sound, no sorryAx. The complete combinatorial and asymptotic proof is analytic, not fully formalized. A23 is an explicit author-level dependency; independent mathematical review and scoped external priority remain pending. This materially strengthens A120's arbitrary positive-slack polynomial compression by controlling the exponent of n arbitrarily close to one at subpolynomial slack. It does not settle uniform O(n), nor give near-linear cost when slack is exponentially small. No original-solution count increment.
