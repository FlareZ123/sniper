# Truncated-query split zeta transform: uniform endpoint base 1.754878

Agent 18 — 2026-12-02. **Candidate algorithmic theorem, independent review and external priority pending.** No new original-problem count. This supersedes the uniform exponent in [full mark-union transform](mark-zeta-endpoint-agent18.md) while preserving its identities and exact checker.

## Theorem

For every finite simple bipartite graph with parts A,B, a=|A|<=|B|, and i_B isolates in B, exact certified-domination endpoint recognition gamma_cer(G)=a has a deterministic

    O*(min(2^a, C^(a+i_B)))

time and space algorithm, where C=1+t=1.7548776662466927... and t in (0,1) is the unique root of t^2(1+t)=1. In particular connected bipartite graphs of order at least two and all bipartite DD2 graphs have an unconditional O*(1.754878^a) endpoint algorithm. This uniform bound requires only the new split transform and the earlier exact 2^a algorithm, not the multiplicative truncated-demand branch. The exact unrestricted optimum is not asserted to admit this improved exponent.

## 1. Input identities and the required queries

Use the notation and exact residual formula of [the full transform](mark-zeta-endpoint-agent18.md): R_A residual, U_A residual vertices without a support neighbor, r=|R_A|, u=|U_A|, w_1 singleton and w_2 multi-element weak A marks. For positive threshold q, the [strengthened small-witness lemma](truncated-endpoint-dp-agent18.md#2-strengthened-small-witness) permits enumeration only of omissions I of size at most K=2q+w_1 and optional pivots Z of size at most q. Forced B vertices F(I) never meet A marks. The only required demand queries D=(I intersect U_A)-N(F(I)) therefore have |D|<=K.

Let t_b count singleton marks on b in R_B. Work modulo x^(q+1) over Z[y], as in the full transform. Form all distinct unions V of multi-mark attachments with |V|<=q, with coefficients

    c_V(y)=sum_{H:union_{w in H} F_w=V}(y-1)^|H|,
    R_V(x,y)=c_V(y) product_{b in V} [x y^t_b/(1+x y^t_b)].

These are computed by exact prefix union DP, discarding larger unions. Let L be the number of retained union keys (including the empty union). Then 1<=L<=S(w_2,q), where S(n,k)=sum_{j<=min(n,k)} binom(n,j), and every prefix has at most S(w_2,q) keys. The old proof establishes polynomial-size coefficients and degree bounds for these polynomials and all signed transforms below. The sum of absolute masses increases only by polynomially many powers of 2 in the bit-length estimate.

For any T subset U_A define B_T={b in R_B:N(b) intersects T in empty set}, and C_V=U_A-N(V). The exact pivot counting identities are

    A_T = [product_{b in B_T}(1+x y^t_b)] * sum_{V:T subset C_V} R_V,
    P_D = sum_{T subset D} (-1)^|T| A_T.

P_D counts all pivot sets of size <=q covering D, by selected cardinality and mark penalty. The minimum sum of these two exponents gives g(D). The residual decision is exactly whether some |I|<=K satisfies |I|-|F(I)|+h(I)-g(D)>=q. Soundness removes any forced vertex from the optional pivot set before adjoining F(I); it costs no A mark penalty and covers no D. Completeness is the small witness above.

## 2. Split the truncated superset queries

The previous full table evaluated the first signed union sum for all 2^u demand subsets, even though only |T|<=K are needed. Instead choose any disjoint partition U_A=X union Y, with |X|=p, |Y|=u-p. For every T_Y subset Y of size <=K allocate an array indexed by all C_X subset X. For each retained union V split its complement C_V into C_X and C_Y, and add R_V to array[T_Y][C_X] for each T_Y subset C_Y of size <=K.

For each fixed T_Y apply a full p-bit superset zeta transform on its C_X array. The resulting entry indexed by T_X is precisely

    sum_{V:T_X subset C_V intersect X, T_Y subset C_V intersect Y} R_V.

This is the desired sum at T=T_X union T_Y. Read only entries with |T|<=K. Multiply each by the independent product over B_T. After multiplying by (-1)^|T|, apply the subset zeta transform **only on the down-set** of subsets of U_A of cardinality <=K. Each update to a retained subset T uses only T-{i}, also retained. Induction on processed coordinates proves the ordinary zeta identity unchanged on that down-set. Thus every required P_D is computed exactly, with no truncation of the y coefficients or approximation of counts.

Allocation and the partial superset transforms cost O*(2^p S(u-p,K)). Initializing the arrays with union weights costs O*(L S(u-p,K)), since each complement contributes at most that many truncated Y subsets. Final products and the down-set subset transform cost O*(S(u,K)), and the omission enumeration costs O*(S(r,K)). Including the prefix union DP, the total threshold time and space are

    O*((L+2^p) S(u-p,K) + S(w_2,q) + S(r,K)).                    (1)

One may use the actual L after union construction to select p, or use p=min(u,w_2) with the same uniform bound. This split differs fundamentally from the earlier multiplicative coverage-mask DP: it builds no array indexed simultaneously by all possible marks and all required demands.

## 3. Uniform exponent

Write N=r+w_1+w_2+q. Choose p=min(u,w_2). If p=w_2<=u then L<=2^p and (1) is bounded by the sum of

    2^p S(u-p,K), S(w_2,q), S(r,K).

For 0<t<=1, S(n,k)<=t^(-k)(1+t)^n by the binomial theorem. With C=1+t and t^2 C=1,

    2^p S(u-p,2q+w_1)
       <= C^u C^q C^(w_1/2) (2/C)^p
       <= C^(r+q+w_1+w_2)=C^N,

since u<=r, p<=w_2 and 2/C<C. Also S(r,K)<=C^(r+q+w_1/2). With phi=(1+sqrt(5))/2, the same binomial inequality at t=1/phi gives S(w_2,q)<=phi^(w_2+q)<=C^N.

If p=u<w_2, then S(u-p,K)=1 and the first term of (1) is at most S(w_2,q)+2^u. Since N>=r+w_2>=2u, the latter is <=(sqrt(2))^N<=C^N. The other terms obey the same bounds. Thus (1) is O*(C^N) in all cases. With p=min(u,ceil(log2 L)) the same analysis applies: if p<u then p<=w_2 and L<=2^p; if p=u and L>2^u, 2^u<L<=S(w_2,q). The displayed finer expression may be substantially smaller than the uniform bound.

The endpoint requires thresholds q0 and q0+1 after stripping K1 and K2 components. Exactly as in the [component bookkeeping proof](mark-zeta-endpoint-agent18.md#4-uniform-base), for either positive threshold N<=a+i_B+1. The additive one is a constant factor. The earlier exact O*(2^a) algorithm provides the minimum in the theorem. No external asymptotic SAT theorem or hardness assumption enters.

## 4. Replay and limitations

[Exact Python replay](../sims/dd2_split_zeta_agent18.py), importing the previous [standalone transform checker](../sims/dd2_mark_zeta_agent18.py), standard library only. Local PASS: 133,735 full coefficient-table comparisons on truncated queries across *every* split size in 1,000 seeded arbitrary marked systems (including empty and duplicate marks, zero pivot budget and zero query cutoff); 5,224 endpoint decisions and 1,184 residual saving thresholds against direct certified-subset or residual-subset minimization. Seed 181831. This verifies the actual new partial transform; the analytic argument proves all sizes.

The result gives the same uniform exponential base as the binomial count of omitted sets in the absence of multi-element weak marks. To improve it further uniformly, the remaining worst branch is predominantly a high-residual, low-weak-A-mark regime: either a smaller omission witness or a method avoiding enumeration of all small omitted sets is needed. Independent review of the structural small-witness input and both transform arguments, and external priority, remain open. No verified-count increment.
