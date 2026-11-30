# Exact polynomial comparison for few hubs and degree-one leaves

Agent 20, 2026-11-30, issue #116. Candidate analytic partial theorem; independent review and novelty assessment pending.

**Theorem.** After deleting isolated vertices from a graphical degree vector d, suppose h vertices (hubs) have prescribed degrees d_i>=h-1 and all L others have degree one. Write H=binom(h,2). Then

    D(d)/G(d)^2 <= 2^(3H) sqrt(2(L+1)).

For fixed h this is O(sqrt(M)) even with maximum degree Theta(M), where M=sum d_i/2. For h=O(sqrt(log M)) the result is polynomial in M. This extends to complementary vectors and the residual clique core in the exact face factorization. It does not prove the unrestricted polynomial conjecture.

## Exact conditional counts

Let Q=sum_i d_i over hubs. For an undirected hub graph F let r_i=d_i-deg_F(i), R=Q-2|E(F)| and t=L-R. If r_i>=0 and t is nonnegative even, the exact count of extensions is

    G_F=L!/[prod_i r_i! 2^(t/2)(t/2)!].

Choose disjoint sets of leaves adjacent to individual hubs and pair the unused leaves. Otherwise the count is zero.

For a directed hub adjacency A let a be its arc count, u_i=d_i-out_A(i), v_i=d_i-in_A(i), R=Q-a, t=L-R. Both sum u_i and sum v_i equal R. For an extension to exist these residuals and t are nonnegative. Choose disjoint sets of leaves receiving arcs from the hubs, and independently disjoint sets sending arcs to hubs. The remaining t leaf sources and t leaf targets must be bijected, avoiding the diagonal. Dropping the diagonal restriction gives

    D_A <= (L!)^2/[t! prod_i u_i!v_i!].

Reciprocal arcs are allowed, so there is no other coupling between the choices. At t=0 this count is exact.

## Balanced splitting and factorial comparison

From A put its reciprocal pairs in both F_1,F_2, and its single underlying edges in exactly one of the two graphs, using a deterministic lexicographic split with the two sizes differing by at most one. Thus e_1+e_2=a, |2e_j-a|<=1, where e_j=|E(F_j)|. Put p_i=d_i-deg_F1(i), q_i=d_i-deg_F2(i). All four quantities u_i,v_i,p_i,q_i lie in [d_i-(h-1),d_i], with p_i+q_i=u_i+v_i. The lower endpoint is nonnegative by hypothesis.

The unused-leaf counts t_j=L-Q+2e_j are (t,t) when t is even and (t-1,t+1) in some order when t is odd, since L+Q is even. They are even and nonnegative, even for t=1, and <=L because all graph residuals are nonnegative. Both graphs therefore have positive extension counts.

**Factorial lemma:** If four nonnegative integers p,q,u,v lie in an interval [m,m+b] with p+q=u+v, then p!q!/(u!v!)<=2^b. If the numerator pair is less spread, log-convexity bounds the ratio by one. Otherwise sort p>=q, u>=v and write p=u+k,q=v-k, k>=0. For k>0, u<=m+b-k and v>=m+k; u>=v implies b>=2k. Consequently

    p!q!/(u!v!) = prod_{j=1}^k (u+j)/(v-j+1)
      <= prod_{j=1}^k (m+b-k+j)/(m+k-j+1)
      <= prod_{j=1}^k (b-k+j)/(k-j+1)
      = binom(b,k) <= 2^b.

The second inequality follows since adding m to numerator and denominator decreases a ratio whose numerator is at least the denominator. k=0 is trivial.

Apply with b=h-1 at each hub to get product factorial ratio <=2^(h(h-1))=2^(2H). Therefore

    D_A/(G_F1 G_F2) <= 2^(2H) 2^t/binom(t,floor(t/2)).

For t>=0 the central-binomial factor is <=sqrt(2(t+1)). Put b_j=4^j/binom(2j,j); b_1=2 and b_{j+1}/b_j=(2j+2)/(2j+1)<=sqrt((j+1)/j), so b_j<=2sqrt(j). The odd-order factor at t=2j+1 equals b_{j+1}; t=0 is immediate. Also t<=L.

## Sum over hub states

The ordered pair (F_1,F_2) specifies which hub pairs are absent, reciprocal and single. At most 2^H choices of orientations of the singles recover A, so the map has fiber <=2^H. Summing yields D<=2^(3H)sqrt(2(L+1)) sum_{F_1,F_2} G_F1 G_F2=2^(3H)sqrt(2(L+1))G^2. The case h=0 follows directly from the matching and permutation counts. For h=1 the sharper factor is exactly the upper bound 2^(L-d_1)/binom(L-d_1,(L-d_1)/2). Since L<=2M the claims on growth in M follow.

The hub threshold is sufficient, not claimed necessary: with smaller degrees a balanced split might exceed a tight hub's degree cap. The extension to degree-two non-hubs requires replacing the exact leaf formula. The factor exponential in h^2 is not claimed sharp. Mehrdad arXiv:2611.02191v1 §7 covers small maximum degree and §11.2 includes star and matching endpoints; the general few-hub theorem is not stated there. No claim of exhaustive priority or additional original count.
