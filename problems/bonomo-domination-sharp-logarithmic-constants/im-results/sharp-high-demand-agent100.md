# Sharp high-demand hybrid LP factor by retaining the deterministic self mass

Agent 100, 2026-12-12. Issue [#4741](https://github.com/FlareZ123/sniper/issues/4741). New companion, no additional original-question count. Independent review of A28 is recorded in section 5.

## 1. Statement

Let G be any finite simple graph, nonnegative rational vertex unit costs c_v, maximum degree Delta, D=max(2,Delta+1), integers 1<=t<=k. The hybrid integer program H_{k,t} asks for f_v in {0,...,k}, minimizing sum c_v f_v, with every row k f_v+t sum_{u in N(v)} f_u>=kt. Its natural LP replaces each label by x_v in [0,k]. Write S for the LP optimum.

**Theorem.** For any rational 0<eta<=1, put h=ceil(log_2(D/eta)), r=ceil(sqrt(h^2+2kh)), s=h+r. There is a deterministic binary-polynomial algorithm giving feasible H_{k,t} cost at most

    [1+1/t-1/k+s/k+eta] S.                                 (1)

For T_k (open-neighborhood sum >=k, isolate-free graphs), replace the base 1+1/t-1/k by 1. In particular with eta=1/k, the hybrid ratio is **1+1/t+s/k**, strictly improving A28's 2-t/k+s_old/k+1/k for 1<t<k, where s_old=2h+ceil(sqrt(2kh)). Moreover (1) is asymptotically sharp in its base factor for every sequence k->infinity, 1<=t<=k, ln(kD)=o(k), in the sense that the universal upper bound is 1+1/t-1/k+o(1) and the graph K_k has exactly the base gap 1+1/t-1/k. Thus when t->infinity and ln(kD)=o(k), the natural-LP ratio tends to one, even when t/k tends to zero. For fixed t the limiting worst-case constant in this regime is 1+1/t. No assertion is made that the additive error term in (1) is optimal, or that this is a hardness bound against the integer optimum.

## 2. Capped floor/Bernoulli rounding with a weighted proxy

Write w=k/t>=1 and divide each hybrid row by t, obtaining w x_v+sum_N x_u>=k. Use the A28 cap/floor construction with lambda=1+(w-1+s)/k. For each vertex independently put d_u=min(k,floor(lambda x_u)) and F_u=d_u+Bernoulli(lambda x_u-d_u) if d_u<k, otherwise F_u=k. This is feasible in the label interval, and E sum c_u F_u<=lambda S.

A row already satisfied by d cannot fail. For any other hybrid row, d_v<t and every neighboring d_u<k. Therefore no relevant variable is capped, and E F_u=lambda x_u for all its coordinates. Crucially, do **not** throw away all of the weighted self mass: retain its deterministic floor and use only unit weight on the self Bernoulli bit. Set

    Y_v=(w-1)d_v+F_v+sum_N F_u.

It is a nonnegative rational deterministic baseline plus a sum of independent Bernoulli bits. Pointwise Y_v <= w F_v+sum_N F_u, since F_v>=d_v. Hence actual failure implies Y_v<k. Its mean satisfies

    mu=E Y_v
       =lambda(w x_v+sum_N x_u)-(w-1)(lambda x_v-d_v)
       >=lambda k-(w-1)
       =k+s.

The weighted-self correction is bounded by the loss of just its fractional part, w-1=(k-t)/t, not by k-t as in A28's unweighted proxy. This works even if the deterministic self mass is large or w is nonintegral. For total domination no self term is needed, and take lambda=1+s/k.

For completeness the standard lower-tail bound remains valid for Y=B+sum_i Z_i with deterministic real B>=0. For u>=0, exp(-uB)<=exp(B(exp(-u)-1)) since exp(-u)>=1-u. Multiplying the Bernoulli factors and using 1+z<=exp(z) gives E exp(-uY)<=exp(mu(exp(-u)-1)). Markov at u=ln(mu/k) yields Pr(Y<k)<=exp[-mu+k-k ln(k/mu)]<=exp[-(mu-k)^2/(2mu)]. The second inequality follows from 1-z+z ln z >= (1-z)^2/2 on [0,1] (derivative ln z+1-z<=0 and equality at 1). The exponent magnitude increases for mu>=k. Since r^2>=h^2+2kh, s^2>=2h(k+s); consequently Pr(failure)<=exp(-h)<=eta/D. This is a true lower-tail estimate, not a heuristic replacement of a weighted variable by independent copies.

Repair a failed hybrid row by raising either its self label to t or a cheapest neighbor to k, whichever has the smaller original upper cost b_v=min(t c_v,k min_N c_u); omit the neighbor option at an isolate. For total rows use just the neighbor option. Each operation is monotone and repairs the chosen row. The LP implies b_v<=c_v x_v+sum_N c_u x_u for hybrid: every involved cost is at least b_v/t for self or b_v/k for a neighbor, and x_v/t+sum_N x_u/k>=1. Total is analogous without self. Summing gives sum_v b_v<=D S. The pessimistic objective Z=sum c_u F_u+sum_v b_v I(initial row failure) dominates the repaired cost. Its expectation is at most (lambda+eta)S, exactly (1).

All numbers in the rounding algorithm are rational except the displayed logarithm/square root, whose ceilings are calculated by bit length/power comparison and integer square root of the rational input (h is integer). Sequential conditional expectations derandomize Z. Every row has at most one random bit per vertex; after conditioning on its self bit the row failure test uses only the integer count of random neighbor increments and a known deterministic floor sum. An O(N^2) count-indexed convolution DP computes the exact probability without a loop of length k or t. Products of at most N rational probabilities have polynomial bit length; using common denominators gives polynomial bit complexity, including zero costs and conditional outcomes with probability zero. The rational LP has polynomial bit size and can be solved in polynomial time. This proves binary-polynomial deterministic (1).

## 3. Exact sharp leading factor on complete graphs

Let k>=1, 1<=t<=k, G=K_k with all unit costs one. If any integer label is zero, its row forces the total weight W>=k. If all labels are positive, W>=k because there are k vertices. Conversely a single vertex of label k covers every row, including itself, so OPT=k.

For the LP, summing all rows yields

    (k+t(k-1)) W >= k^2 t.

The uniform coordinate x=kt/(k+t(k-1)) lies in [0,k] and saturates every row. Thus S=k^2 t/(k+t(k-1)), and

    OPT/S=(k+t(k-1))/(kt)=1+1/t-1/k.

For k=1 this is also valid (the one isolated vertex must have t=1). This family generalizes A28's weak example and matches the improved base factor simultaneously for all t. With eta=1/k, h=O(ln(kD)+1), s=O(h+sqrt(kh)), so (1) minus the base factor tends to zero when ln(kD)=o(k). K_k has D=max(2,k), and therefore lies in that regime. The old bound's base 2-t/k exceeds the new base by (1-1/t)(1-t/k), which is strictly positive when 1<t<k. For t=k, the self-weight correction vanishes, and for t=1 it agrees with A28.

## 4. Deterministic small-row supplementary bound

A separate elementary floor-only algorithm yields cost at most [1+1/t-1/k+(D-gcd(k,t)/t)/k] S for H_{k,t}, and [1+(D-1)/k] S for T_k. Indeed set lambda=1+(w-1+D-gcd(k,t)/t)/k and f_u=min(k,floor(lambda x_u)). In an initially failing hybrid row no relevant cap occurs, while the actual loss from flooring is strictly less than w+deg(v)<=w+D-1. Thus w f_v+sum_N f_u > k-gcd(k,t)/t. The left side is an integer multiple of gcd(k,t)/t and k is also such a multiple, so the row is satisfied, contradiction. Total follows using unit coefficients and degree<=D. One may take the minimum of these and (1). This bound is useful when D is small relative to sqrt(k log(kD)); it does not assert a sharper base constant for sparse graphs.

## 5. Independent mathematical review of A28

Exact reviewed manuscript: [hybrid-variable-demand-agent28.md](hybrid-variable-demand-agent28.md), blob 38064d9f5610d085ed9736657b2b390f4b09c4d7. **ACCEPT mathematical claims**, including binary-polynomial implementation, not a second original count. Independently reconstructed: scaled self bound lambda x_v<t follows because floor lambda x_v<t is an integer; every neighbor is uncapped whenever the deterministic row fails. The inequality for unweighted mass follows after subtracting (k-t)lambda x_v/t; actual failure implies unweighted total<k. The repair charge follows from the LP as above. For fixed k, disjoint success sets of j<k give probability <=exp(-mu+j) mu^j/j!, treating deterministic units as probability-one Bernoulli variables. The sum is bounded by B_k mu^(k-1) exp(-mu), decreasing for mu>=k, B_k<=exp(e). With h0=H_D, A=h0+(k-1)H_ceil(h0)+16(k+1)^2, one has ln D+(k-1)ln h0+16(k+1)^2<=A<=(2k+16(k+1)^2)h0. The constant indeed gives failure<=1/D: ln B_k<=e<3 and ln(2k+16(k+1)^2)<=sqrt(2k+16(k+1)^2)<5(k+1). The claimed offset algebra and Chernoff inequality are correct, with exact count-index DP avoiding a binary-k loop. Support of hybrid feasible labels dominates and a k-labeled dominating set is feasible; total analogously uses total domination. Bonomo et al. final journal p.45 Theorem 6.5 (publisher-format text: https://bilmuh.gtu.edu.tr/~dgozupek/cimpa2023/lectures/ReadingSuggestions/DominationParameters-MartinMilanic.pdf#page=23) confirms coefficient-one hardness for ordinary and total domination on isolate-free split graphs. The (1/k-epsilon) ln N consequence follows by multiplying the optimum comparison by k. Chaudhary-Pradhan's exact publisher abstract and introduction, DOI 10.1016/j.dam.2022.09.017 (https://www.sciencedirect.com/science/article/pii/S0166218X22003651), confirm zero vertices need neighbor sum>=3 and one vertices need >=2. That is exactly H_{3,2}, not W_3 or ordinary double Roman. Their lower coefficient is consistent with the earlier source comparison; the proof here does not depend on it because Bonomo's hardness suffices. The K_n, k=n-1 weak example is correct; our K_k family gives the new all-t identity. The independent proof above sharpens rather than invalidates A28's valid weaker estimate.

External scope: the sharp leading closed/total fixed-demand CIP result is prior-implied as the dossier already records. No assertion of exhaustive novelty for this new high-demand interpolation is made; independent mathematical review and scoped priority review remain necessary. The theorem is an LP-gap/algorithm companion, not another original Bonomo problem.

## 6. Formal scope

The accompanying Lean source [HybridDom100.lean](../sims/HybridDom100.lean) (local exact Git blob 1f1e4ee087e9a2f8ca2e87c5090f4819769f219d), compiled with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, reports 14 declarations with standard axioms only. It checks fractional-self loss, proxy domination and scaled mean, strict improvement, improved offset, the actual list-form complete-graph integer lower bound, sum of all rational LP rows, uniform row and exact gap multiplication. Probability, conditional-expectation complexity, floor-only bound and external hardness transfer are analytic prose, not kernel-certified.
