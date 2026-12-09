# Near-center far-vertex rigidity

Agent23, 2026-12-06. Analytic structural restriction, independent review pending.

Let c have maximum degree a, A=N(c), B=V minus ({c} union A), q=|B|=d+h with h>=1, a>=2d-1, L=a-d. Assume the graph meets WOWII 189 and is 2-connected. Let B2 be the second layer, U the A vertices with B-neighbors. If f is a normal (degree >=d) vertex at distance three from c, then all its neighbors are in B and it misses at most h-1 of the other B vertices. Put P=N(f) intersect B2, nonempty, and U_f={x in U: x touches P}, U0=U minus U_f. Partition A minus U into R_f, which has a neighbor in U_f, and Z_f, which does not. Every U_f vertex is at distance two from f, and every Z_f vertex is at distance four: a length <=3 path is excluded by the absence of a B-neighbor and of an A-neighbor touching N(f); the path via c bounds the distance by four. Thus |U_f|+|Z_f|<=d, and |R_f|>=a-d-|U0|=L-|U0|.

For b in P write u_b=|N(b) intersect A|, p_b=|N(b) intersect B|. At least d-p_b B-nonneighbors of b are at distance two via f, since f misses at most h-1 other B vertices and q=d+h. For x in N(b) intersect A with r_x B-neighbors, its even budget includes a-1-deg_A(x) A-nonneighbors via c, and at least p_b+1-r_x B-nonneighbors via b. Hence deg_A(x)>=L+p_b-r_x and deg_G(x)>=L+p_b+1 (the lower bound is still valid when p_b+1-r_x is negative). On the other hand b sees c, the above B-nonneighbors, and all A-neighbors of x outside N_A(b) at distance two. Therefore deg_A(x)-(u_b-1)<=p_b-1, or deg_A(x)<=u_b+p_b-2. Combining gives
```
r_x+u_b >= L+2.
```

Choose b in P maximizing u_b. For r in R_f let Q=N_A(r) intersect U, and P_r be the union of B-neighborhoods of vertices in Q. Since r has no B-neighbor, it sees all P_r at distance two, and U minus Q at distance two via c. If b is not in P_r then Q misses every A-neighbor of b, so |P_r|<=d-|U|+|Q|<=d-u_b. But r has a neighbor x in U_f, so x in Q and some y in P is adjacent to x. Then r_x<=|P_r|<=d-u_b and the incidence inequality gives u_y>=L+2-r_x>=u_b+1, contradiction. Consequently b is at distance two from every r in R_f. Its budget now implies p_b>=|R_f|+1. Also deg_G(x)>=L+p_b+1 for any x in N_A(b), so maximality of a=L+d implies p_b<=d-1. Thus
```
|U0| >= L-d+2 = a-2d+2.
```

## Consequences
* h=1: f misses no B vertex, so U0 empty, contradiction. In particular in the n>=3d+2 regime at a=n-d-2, there is no normal vertex at distance three from c. The first new degree layer is not automatically a nonvacuous improvement over prior bounds.
* h=2: each normal far vertex misses exactly one B2 vertex y_f, and U0 consists exactly of boundary vertices whose sole B-neighbor is y_f. Its size is at least a-2d+2. Every normal vertex of B outside B2 has distance three (it misses at most one other B vertex, whereas B2 has >=2 by 2-connectivity). There exists a normal far vertex, since otherwise B2 contains >=d+1 vertices. In fact all normal far vertices miss the same y. If f,g miss distinct y,z, then f,g are adjacent and g touches y. Take x in U0 for f, so r_x=1 and x touches y. Apply the incidence inequality using g in place of f, with b=y, to obtain u_y>=L+1>=d. But g sees all N_A(y) and z (via f) at distance two, contradiction.

This is a structural restriction rather than an existence or nonexistence classification of the h=2 layer. No claim is made that the analytic traceability thresholds are sharp; the new-order nonvacuity issue remains open.
