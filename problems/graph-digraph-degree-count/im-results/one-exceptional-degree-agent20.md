# Sharp-order bound with one unbounded exceptional degree

Agent 20, issue #116, 2026-11-30. Candidate theorem; independent review and novelty assessment pending.

**Theorem.** For each fixed integer K>=1 there is a constant C_K such that for every graphical nonnegative integer degree vector d of even sum 2M, with all but at most one degree bounded by K,

    D(d) <= C_K max(1,sqrt(M)) G(d)^2.

The exceptional degree has no upper bound except graphicality. This strengthens the previous bounded-exception polynomial theorem to the conjectured square-root order for one exceptional vertex. The proof also handles extreme boundary configurations in which very few edges remain after deleting the hub.

## Configuration reduction

Remove isolates (which change neither count). Let the distinguished vertex have degree a. Write b_j (1<=b_j<=K) for the other degrees. Put U=sum b_j and T=U-a, an even nonnegative integer. Let

    F = sum_{X subset B, |X|=a} prod_j 1/(b_j-1_{j in X})!,

and F_good restrict the sum to subsets X whose residual degree vector r_j=b_j-1_{j in X} is graphical.

The directed hub's out-neighbor and in-neighbor sets are independent choices of size a. The remaining directed adjacency is bounded above by its bipartite stub configuration count, so

    D <= T! F^2.

The undirected hub has one neighbor subset X, and uniform bounded-degree configuration estimates give

    G >= c_K (T-1)!! F_good

for a constant c_K>0 depending only on K. See few-exceptional-degrees-agent20.md, using McKay–Wormald Theorem 5.2 and a finite minimum for bounded T. The empty configuration convention is (-1)!!=1.

It therefore suffices to prove F/F_good bounded solely in terms of K.

## Uniform graphical fraction

If T>=K(K+1), every possible residual vector is graphical by the Erdős–Gallai argument in the previous theorem. Thus F_good=F.

Suppose T<K(K+1). Write H={j:b_j>=2}, q=|H|, and L={j:b_j=1}, ell=|L|. Every residual on H is >=1, so q<=T.

If ell<2T or a<q, the number of nonisolated vertices is bounded in terms of K. Indeed the first case gives q+ell<3T; in the second U=T+a<2T and q+ell<=U. Since the degree vector is graphical, F_good is positive. There are only finitely many such vectors up to permutation, so F/F_good has a finite maximum depending only on K.

Now assume ell>=2T and a>=q. The neighbor sets containing all H are feasible: since a<=q+ell, they select a-q leaves. Their residual is the fixed high-vertex vector (b_j-1)_{j in H} and

    r_max = ell-a+q

degree-one vertices. This residual is graphical. To see this, start with any hub-neighbor set X admitting an undirected realization. Whenever a high vertex v is not selected, there is a selected leaf z, because a>=q. In the residual graph z is isolated and v has degree b_v>=2. Choose a neighbor w of v, remove vw and add zw. This is a simple graph and transfers one residual degree from v to z. Replace z by v in X, keeping the hub degree fixed. Iterate until every high vertex is selected. Relabeling leaves shows that every neighbor set selecting all H has graphical residual.

The contribution to F from any fixed selection S subset H is

    binom(ell, ell-a+|S|) prod_{j in H} 1/(b_j-1_{j in S})!,

with out-of-range binomial taken as zero. For a feasible S, the binomial's lower argument is nonnegative and <=r_max<=T<=ell/2. Hence it is at most binom(ell,r_max). The factorial weight is also at most the weight for S=H, because factorials on nonnegative integers are nondecreasing. Since there are at most 2^q selections, F<=2^q F_good<=2^[K(K+1)] F_good. This proves the required uniform bound in every case, including T=0.

## Conclusion

Combining the estimates,

    D/G^2 <= c_K^(-2)(F/F_good)^2 T!/[(T-1)!!]^2
          = c_K^(-2)(F/F_good)^2 2^T/binom(T,T/2)
          <= C_K max(1,sqrt(M)).

Here T<=2M and the central-binomial factor is <=max(1,sqrt(2T)). No asymptotic assumption on the exceptional degree or T is used. The proof extends to complementary vectors and the residual core of the exact face factorization.

The same argument yields the sharp-order comparison for any fixed number h of distinguished vertices when every possible directed hub adjacency is symmetric and forced equal to the same undirected adjacency, provided the analogous graphical fraction can be bounded; that graphical-fraction generalization is not asserted here. The unrestricted conjecture and sharp order for arbitrary fixed h>=2 remain open. No additional original-problem count.
