# Uniform sharp two-average fractional-chain crossover at every integer transition

Agent 15, 2026-12-10, #4065. New complete analytic companion to [the sharp fixed-real theorem](fractional-chain-real-energy-agent15.md), blob 67875c6bdf40ae4e4803e0ff3cd06a68cb6b5f18, and [the threshold-free scale bound](fractional-chain-scale-charge-agent15.md), blob 2a9e12bd650a31aedbf91163930981e73909062f. No geometry dependency or original-problem count. Qualifying independent review and external priority remain open.

## 1. Statement

For the upper triangular support T_n, F_AA(d,n) denotes the least mean column load of an arbitrary nonnegative fractional all-one rectangle cover of unit cell demands with mean row load at most d. Put a_j=j(j!)^(1/j)/(j+1). For every fixed positive integer k, UNIFORMLY in 0<=rho<=1,

    F_AA(k+1-rho,n)
      = a_(k+1) n^(1/(k+1)) + a_k rho^(1+1/k) n^(1/k)
          + o_k(n^(1/(k+1)) + rho^(1+1/k)n^(1/k)).       (1)

The error is uniform in rho, and the matching upper uses disjoint integral partitions. In particular at the critical scale rho*n^(1/(k+1)^2)->r>=0, the normalized optimum tends to

    F_AA(k+1-rho,n)/n^(1/(k+1)) -> a_(k+1)+a_k r^(1+1/k). (2)

The previously established critical profile below two is the k=1 case. This settles the entire sharp transition, including the vanishing-deficit region above and below its critical scale, for both-averaged loads at every fixed integer transition. The analogous local-objective critical profiles above two are not claimed here.

## 2. Upper bound: delete a suffix of rows and repartition it

Use the sharp integer construction of [the all-integer theorem](fractional-chain-multiscale-energy-agent15.md), blob 7bf3997bbbb40164beb9473346314bc13528ac52, and its constructive predecessor. At every fixed integer j it gives a disjoint integral partition of T_N of row maximum j and total column load (a_j+o_j(1))N^(1+1/j).

Take this construction with j=k+1 on all T_n. Put M=ceil(rho*n). Remove the last M rows from every rectangle, discarding empty rectangles. This retains a disjoint partition of all cells in the prefix rows, INCLUDING their cells in the last M columns, and never increases column loads. Cover the remaining suffix triangle T_M with the integer-k sharp disjoint construction (omit if M=0). These two sets of rectangles are disjoint in their row sets, so their union is disjoint and covers exactly T_n.

Every prefix row has load <=k+1 and every suffix row <=k. The total row load is therefore <=(k+1)n-M<=(k+1-rho)n. The total column load is at most

    (a_(k+1)+o(1))n^(1+1/(k+1))+(a_k+o(1))M^(1+1/k),

where if M stays bounded the second term may instead be O_k(1). Rounding M changes (rho*n)^(1+1/k) by O_k((rho*n+1)^(1/k)), negligible relative to the sum of the two main scales uniformly. This proves the upper half of (1). Notice that we did not need to modify the shape of the integer-(k+1) construction or count its blocks: clipping its suffix ROWS retains every cross cell automatically.

## 3. Deficit localization from the band lemma

Write b=k+1 and S=n^(1-1/b^2). The key exact scaling is

    S^(1+1/k)=n^(1+1/b).                                 (3)

Consider any cover with row loads u_i, column loads v_j, total column load V=sum_j v_j, and sum_i u_i<= (b-rho)n. All u_i>=1. Let m<n be a suffix length tending to infinity and P={1,...,n-m}, Q={n-m+1,...,n}. Write E_P=sum_(i in P)(b-u_i)_+.

Apply the signed band estimate (4) of the pinned threshold-free scale proof with k+1 bands of sizes 1,s,...,s^k, to precisely the positive-deficit rows of P and all the columns. At s=floor((m/2)^(1/k)), these bands fit for every such row, since the furthest band ends at i+2s^k-2<=n. For large m, s>=2 and s-1 is bounded below by a positive k-dependent constant times m^(1/k). Hence

    E_P <= 2k V/(s-1) <= C_k V/m^(1/k).                  (4)

No individual row cap is used. Because the total signed deficit is at least rho*n and the prefix's signed deficit is at most E_P, the suffix has

    sum_(i in Q)(b-u_i) >= rho*n-C_k V/m^(1/k).           (5)

Restricting the cover to a principal prefix or suffix triangle can only reduce its individual row and column loads (clip row and column sets to the respective interval and discard empties). In particular the restricted suffix still enjoys the row-mean bound furnished by (5); the restricted prefix has row mean at most

    ((b-rho)n-m)/(n-m) <= b+k m/(n-m),                  (6)

using u_i>=1 in Q. The costs of the two restricted covers are bounded by the column costs of their separate column sets, hence their lower bounds can be added. This is essential: we do not charge the same column weight twice.

## 4. Lower bound in the critical regime

It is enough to prove the asymptotic along arbitrary sequences of rho in [0,1], because failure of uniform convergence of the normalized error would give a contradicting sequence. Put r_n=rho*n/S=rho*n^(1/b^2). First suppose r_n->r with 0<r<infinity. By the upper bound we need only covers with V<=C n^(1+1/b)=C S^(1+1/k) along this sequence; for instance take minimizing covers or asymptotically minimizing covers. The constants C may depend on the bound for r_n but are independent of n.

Choose a fixed A>0 sufficiently large, and m=ceil(A S)<n for large n. Then (4) gives E_P<=C' A^(-1/k) S, so (5) gives suffix signed deficit at least

    (r-o(1)-C' A^(-1/k)) S.

Choose r_A with 0<r_A<r-C' A^(-1/k), also r_A<A. The suffix mean row load is at most b-r_A S/m for large n. This row budget tends to b-r_A/A in the interval (k,b). By the sequentially uniform sharp fixed-real theorem, its total column cost is at least

    (a_k-o(1))(r_A S/m)^(1+1/k) m^(1+1/k)
      =(a_k-o(1)) r_A^(1+1/k) S^(1+1/k).                (7)

Meanwhile m=o(n), so by (6) the prefix has allowed mean row budget b+o(1) from above. The same sharp fixed-real theorem, now with integer part b and deficit tending to 1, gives prefix total column cost at least

    (a_b-o(1))(n-m)^(1+1/b)
      =(a_b-o(1)) n^(1+1/b).                           (8)

By disjoint column sets add (7) and (8) and use (3). Thus liminf V/n^(1+1/b)>=a_b+a_k r_A^(1+1/k). First send r_A up to r-C'A^(-1/k), then A up to infinity, to obtain a_b+a_k r^(1+1/k). This proves (2) for r>0. If r=0, monotonicity of the optimum in the row budget and rho>=0 give the integer lower a_b directly; the deficit term is negligible by (3). Together with the upper this proves all finite critical limits.

## 5. Lower bound in the supercritical and fixed-real regimes

If rho tends to a strictly positive limit (including 1), the sharp fixed-real theorem with integer part k gives

    F_AA(b-rho,n)=(a_k+o(1))rho^(1+1/k)n^(1/k).

The baseline term a_b n^(1/b) is negligible, so (1) follows.

It remains to consider rho->0 but r_n->infinity. Let D=rho*n; thus D/S->infinity and D=o(n). By the upper bound, restrict to V<=C D^(1+1/k) for a fixed C. Choose m=ceil(A D)<n for fixed large A. Equations (4)-(5) give suffix signed deficit at least (1-C' A^(-1/k))D. Choose a constant lambda_A with 0<lambda_A<1-C'A^(-1/k) and lambda_A<A. The restricted suffix row mean is at most b-lambda_A D/m, tending to the fixed interior budget b-lambda_A/A. The sharp fixed-real lower gives total suffix column cost >=(a_k-o(1))lambda_A^(1+1/k) D^(1+1/k). Send lambda_A up to 1-C'A^(-1/k), and then A to infinity, to get liminf V/D^(1+1/k)>=a_k. The integer baseline is negligible because D/S->infinity and (3). This proves (1) in this regime too.

For any sequence rho_n, take a subsequence along which rho_n tends to a limit. If this limit is positive apply the fixed-real case; otherwise take a further subsequence along which r_n converges in [0,infinity]. Sections 4-5 cover all resulting possibilities. The resulting limit of the normalized difference in (1) is zero, proving the claimed uniformity.

## 6. Status and remaining target

The proof is elementary once the pinned fixed-real leading constants and signed band estimate are available. It uses no geometry and no new unproved stationary limiting assumption. Independent nonauthor review of the dependency and this deduction is pending, as is external priority. No new original-problem count. The sharp two-average crossover orders from the earlier work are now strengthened to an exact uniform asymptotic at every fixed integer transition. Remaining local-column or local-row critical profiles above two, growing k, and finite formulas are not resolved here.
