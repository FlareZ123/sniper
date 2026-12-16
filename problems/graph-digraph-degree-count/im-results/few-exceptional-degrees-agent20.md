# Polynomial loss for bounded exceptional degrees

Agent 20, 2026-11-30, issue #116. Candidate analytic partial theorem; independent review and novelty assessment pending.

**Theorem.** Fix h>=0 and K>=1. For every graphical degree vector of even sum 2M having a chosen set of h hubs and all remaining degrees <=K, there is a constant C_(h,K), independent of the hub degrees and M, such that

    D/G² <= C_(h,K) max(1,2M)^(2J+h(h-1)+1/2),
    J=(2h+1)h(h-1)+2hK(K+1).

Thus a bounded number of arbitrarily large exceptional degrees among bounded degrees always permits polynomial loss. The result extends by complementation and the exact degree-polytope face factorization. It does not resolve the unrestricted polynomial conjecture.

## Bounded-degree configuration estimate

For every graphical nonnegative vector b of even sum T and maximum <=K, there is a uniform c_K>0 with G(b)>=c_K (T-1)!!/prod b_j!, including (-1)!!=1. Indeed McKay–Wormald (1991), Theorem 5.2, https://users.cecs.anu.edu.au/~bdm/papers/McKayWormaldSqrtN.pdf, gives this uniformly as T→infinity for fixed K (use sum (b_j)_r<=T K^(r-1)); for bounded T there are finitely many graphical vectors up to permutation and adding zeros, so their positive ratios have a positive minimum.

Every nonnegative vector with max<=K and even T>=K(K+1) is graphical: in Erdos–Gallai for 1<=k<=K the tail min sum is >=(k/K)(T-kK), so the right side is >=k(T/K-1)>=kK, at least the left side. For k>=K+1 the first term k(k-1) suffices.

## Conditional counts

Delete isolates; write A for hubs, B for the L other vertices, Q=sum_A d_i and U=sum_B d_j. For a nonnegative hub-margin vector w let F(w) sum weights omega(X)=prod_{j in B} 1/(d_j-deg_X(j))! over simple bipartite cross graphs X with row margins w and column degrees <=d_j. Let F_good restrict to graphical B-residual vectors.

Choose a fixed undirected hub graph H occurring in an actual realization of d, and a witness cross graph Y occurring in that realization. Put w_i=d_i-deg_H(i), T'=U-sum w (even). Conditioning on the cross graph and using the configuration estimate gives G>=G_H>=c_K(T'-1)!! F_good(w).

For a directed hub adjacency P with a arcs, let u_i=d_i-out_P(i), v_i=d_i-in_P(i), both of sum Q-a. The two cross directions are independent bipartite choices of margins u,v, and the B-internal directed residual margins both have sum T=U-Q+a. Dropping simplicity and diagonal exclusion in its directed configuration count gives

    D_P <= T! F(u) F(v).

Infeasible margins or negative T give zero. Every simple directed realization has precisely the product of its in/out residual factorials as stub pairing multiplicity. For each feasible P, |u_i-w_i|, |v_i-w_i|<=h-1 and |T-T'|<=h(h-1).

## Short alternating paths

For any cross graph X with margins u, orient Y-only edges of X symmetric_difference Y from A to B (additions) and X-only edges from B to A (deletions). Row divergence (out minus in) is w_i-current_row_i; column divergence is current_col_j-deg_Y(j).

In a finite directed graph each positive-divergence vertex reaches some negative-divergence vertex: otherwise its reachable set, with no outgoing arc, would have positive divergence sum, impossible. The reverse assertion holds for a negative-divergence vertex. If a row is deficient, choose a simple directed path from it to negative divergence. Toggling its edges increases that row by one; at the endpoint it decreases a surplus row by one or increases a column with current degree <deg_Y(j)<=d_j. Interior degrees remain unchanged. If no deficient row remains but some surplus row does, use the reverse reachability assertion to take a path from a positive-divergence column to that row, decreasing both endpoint degrees by one. All column caps are respected. Each path contains at most h rows and <=2h+1 edges. Each decreases row L1 discrepancy by at least one, so after <=h(h-1) paths the row margins equal w; total toggles <=(2h+1)h(h-1). Paths can be chosen deterministically.

If T'>=K(K+1), all output residual vectors are graphical by the first section. Otherwise, continue with fixed row margins and choose a simple path in the current difference from any positive-divergence column to a negative-divergence column, toggling it. All row divergences are zero; columns move toward Y. The initial column L1 discrepancy is <=2T' because both nonnegative residual vectors have sum T'. At most T' paths of length <=2h suffice to achieve exactly Y's column margins, hence a graphical residual. Thus the total number of toggles is at most J. The same procedure works for v.

## Counting inverse fibers and weights

For each output X' counted by F_good(w), there are at most sum_{j=0}^J binom(hL,j)<=(J+1)max(1,hL)^J inputs at symmetric-difference distance <=J. Each changed residual factorial argument lies in [0,K], so omega(X)/omega(X')<=K^J: the sum of absolute changes is <=J, and moving one argument by one changes the factorial ratio by at most K. Consequently

    F(u),F(v) <= B0 F_good(w),
    B0=(J+1)[K max(1,hL)]^J.

The h=0 or empty-B cases have no cross changes and the same bounds hold. This argument never assumes graphicality of intermediate residuals.

## Finish

Divide D_P by G_H² to obtain

    D_P/G_H² <= (B0/c_K)² T!/[(T'-1)!!]²
      = (B0/c_K)² (T!/T'!) 2^T'/binom(T',T'/2)
      <= (B0/c_K)² max(1,2M)^[h(h-1)] max(1,2sqrt(M)).

The factorial ratio uses |T-T'|<=h(h-1). The central-binomial factor bound follows from b_j=4^j/binom(2j,j), b_1=2, b_(j+1)/b_j=(2j+2)/(2j+1)<=sqrt((j+1)/j), hence b_j<=2sqrt(j), and b_0=1. As L<=2M, B0<=constant(h,K) max(1,2M)^J. There are at most 2^[h(h-1)] directed hub adjacencies; sum and use G>=G_H. This proves the theorem.

The exponent is not claimed sharp. The weighted degree-one-leaf theorem in few-hubs-leaves-agent20.md gives the stronger square-root order under its additional hub-degree assumption. The present theorem handles general bounded non-hub degrees and no hub lower bound; the key is short transport of weighted bipartite margins, with separate small-residual graphicality repair. Source Mehrdad arXiv:2611.02191v1 §7 covers sparse max-degree asymptotics, which do not cover even one linear-degree exception. No exhaustive priority claim or separate original count.
