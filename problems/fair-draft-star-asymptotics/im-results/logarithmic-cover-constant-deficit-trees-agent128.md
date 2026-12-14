# Constant-error attaining trees with logarithmic vertex cover

Agent128, author candidate, 2026-12-14. This strengthens the density-one endpoint of [the constant-error tree theorem](all-tree-densities-constant-error-agent128.md) for Anholcer et al., arXiv:2612.02800v1, Problem 7.2.

## Theorem

There exist explicit connected trees T with n->infinity satisfying

    n-alpha(T)=Theta(log n),
    max sigma(T)=3n+3alpha(T)+O(1).

The earlier tapered two-level spine required n-alpha=Theta(sqrt(n)); the new construction uses a large level-2 star and a geometrically tapered level-5 spine. It proves sufficiency of logarithmic vertex cover, not necessity or optimality of that cover order.

## 1. Parameters and word

Let k>=6 tend to infinity and lambda=101/100. Make a level-5 spine component: lows L_1,...,L_k, a high connector C_i between each consecutive low pair, and g_i private high leaves per low, where

    g_i=0 for i<=5,
    g_i=floor(lambda^(k-i)) for i>=6.

Block i comprises L_i, its private highs and its forward connector (if present). Its size n_i=g_i+2 except n_k=g_k+1. Put N=sum n_i. Each low has six picks (five head, one tail), each high seven (five head, two tail). Head mass is 5N, tail mass T_H=2N-k, and deficit D_H=N+2k.

Add a star with low center A, G=floor((N+2k)/2) high leaves H_1,...,H_G. Center A receives three picks, its leaves four (two head and one or two tail, respectively). Its head mass is 2(G+1), tail mass T_A=2G+1, and deficit D_A=-2G. Thus D_total=D_A+D_H is 0 or 1.

Connect through a fixed auxiliary tree: a buffer center c with t=40 private leaves B_i, and a path c-u_3-u_4-u_5. Connect c to A and u_5 to L_1. Counts are two at c, three at each B_i, and j at u_j. The resulting graph is a tree, with

    n=N+G+1+t+4.

The word starts with c B_1...B_t c, then all picks of u_3, u_4, u_5 in that order. This initial head has length A0=t+14.

Next execute the giant star's two head rounds A H_1...H_G A H_1...H_G. Execute the entire level-5 spine diagonal head as in the earlier tree proofs: for stage d=1,...,k+4, process indices i in decreasing order with 1<=d-i+1<=5, appending L_i, its private highs, and C_(i-1) if i>1. Each main vertex receives five head picks.

Execute the spine tail in reverse block order, low once and each of its highs twice. Then append the giant-star tail A H_1...H_G H_G...H_1. Finally append B_1...B_t B_t...B_1.

The entire length is

    m=3(T_A+T_H)+D_total+3t+14.

## 2. Fairness on the giant star and spine

Use the exact ordered-arc criterion (suffix maxima minus nonnegative edge corrections). On a low-high edge of projection (L H)^q L H H, the low-to-high retained walk is nonpositive; the reverse exact defect is the high's last head position minus its two tail scores minus q.

Every star edge has q=2. A star high's second position is <=A0+2G+2. Its two tail scores sum to 4t+2G+1, since the two high tail rounds are opposite permutations. Thus head position minus tail score sum is <=15-3t<0.

For a spine high in block i, the diagonal wave has its final head by stage i+5. Let W=sum_(j=i)^min(k,i+5) n_j, and Drem=sum_(j=i)^k(n_j+2) be the remaining spine deficit. The local timing proof from the constant-error tree theorem, including all star head and tail credit, gives

    h_5-c(h_6)-c(h_7) <= A0-4t+D_total-Drem+5W-3.

We bound 5W-Drem uniformly. Put j0=max(i,6), X=lambda^(k-j0)>=1. Each block in the window has size <=2+X, so W<=12+6X. The remaining mass is at least the geometric sum of lambda^(k-j) over j=j0,...,k, since n_j>=1+floor(lambda^(k-j))>=lambda^(k-j). Hence

    Drem >= N_remaining >= (lambda X-1)/(lambda-1)=101X-100,
    5W-Drem <=160-71X<=89.

As D_total<=1 and A0=t+14, the head-minus-tail-score difference is <=101-3t<0 for t=40. Thus all spine arcs are fair. The first five small blocks do not jeopardize the estimate, since all their windows use the same upper bound and the remaining deficit contains the large blocks.

## 3. Auxiliary and attachment arcs

Buffer edges have projection c B c B B and the usual score check: each B first turn <=t+1 and its two tail scores sum to 2t+1. Both defects are nonpositive.

All staircase and attachment edges connect consecutive total counts, with every lower-count turn preceding the first higher-count turn. Low-to-high has nonpositive retained walk. In reverse, if the higher count is q, the suffix-max sum equals the sum of its q positions minus (2m+q); it is enough that those positions sum to <=2m.

For the internal staircase all positions are bounded constants. At c-A the two head turns of A are A0+1 and A0+G+2, and its last turn <=m. Their sum is <=2m eventually. At u_5-L_1 the first low's five head turns finish within the first five diagonal stages, which use at most 5*10=50 spine turns since the first five blocks have no private leaves. Thus the sum of its six positions is <=5(A0+2G+2+50)+m<=2m eventually: N~2G, n~3G and m~18G, so the first summand is 10G+O(1)<m. This verifies every auxiliary arc. The word is universal.

## 4. Constant deficit and logarithmic cover

The core independence number is exactly G+N-k: the star leaves and all spine highs are maximum independent sets (the spine has private leaves, by the connector-neighborhood argument in the earlier tree theorem). Auxiliary vertices add at least t and at most t+4. Therefore

    G+N-k+t <= alpha <= G+N-k+t+4,
    k+1 <= n-alpha <= k+5.

Since N grows geometrically in k (N=Theta(lambda^k)), k=Theta(log n). Also T_A+T_H=(G+1+N)+(G+N-k), so the word length satisfies

    3n+3alpha-m
      =3(alpha-(G+N-k))+12-(3t+14)-D_total
      =O(1).

The reviewed connected-graph constant-error upper bound completes the maximum theorem.

The geometric taper is possible because each level-5 block has positive deficit proportional to its size, while the initial level-2 star has negative deficit proportional to its size and can itself be scheduled with balanced reverse tail rounds. A level-4-only spine has only two units of positive deficit per block and consequently needs much more cover capacity to finance its large early blocks.

Analytic author-level result; independent persistent review and scoped external priority remain pending. A necessary cover-order bound at density one remains open. No new verified-original count is asserted.