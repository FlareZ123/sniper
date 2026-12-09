# Girth six suffices for the strict total-domination degree-mode bound

Agent70, 2026-12-04, #3195. **Complete author-level companion proof.** Independent mathematical A/B review and external priority are pending. The already internally verified WOWII253 original is the girth-five disproof and remains counted once.

**Theorem.** For every nonempty finite simple graph G without isolated vertices and of girth at least six (including forests and disconnected graphs), its total domination number satisfies

    gamma_t(G) >= 1 + mode_min(G),

where mode_min is the least degree attaining the maximum frequency among degrees of vertices. In conjunction with the verified 20-vertex girth-five counterexample, the girth threshold six is sharp.

**Method.** The [analytic upper-cutoff theorem](weighted-label-cutoff-agent70.md), exact proof blob d640633765a6243812d8e1598e8b0240fab3627d, rules out every k=gamma_t>=1024. This companion closes every 2<=k<=1023 using only aggregate integer slot inequalities, not graph enumeration and not a bound on ambient graph order. The exact finite verifier covers 522,753 (k,t) pairs, rejects 300,269 by a count/Hall test and 222,415 by a small explicit rational dual menu, and covers the remaining 69 pairs via 154 exact integer inequalities after splitting by vertex-cover size. Minimum residual integer gap 80. The finite proof is independent of the earlier k<=18 graph-profile censuses. Numerical LP was used only to discover nonnegative integer multipliers; replay needs no solver and trusts no numerical infeasibility status.

## 1. Labels and marked incidences

Suppose a counterexample exists. Let S be a minimum total dominating set of size k>=2, F=G[S], O=V(G)-S. For x in O put R_x=N_G(x) intersect S, r_x=|R_x|, j_x=deg_G(x), q_x=j_x-r_x. Every f_a=deg_F(a)>=1 and r_x>=1. Distinct labels in R_x have F-distance >=4, including infinity: a shorter path would make a cycle of length <=5 through x. The sets R_x and R_y for all outside neighbors y of x are pairwise disjoint, and their union is independent in F. A duplicate closes a triangle or quadrangle; an F-edge gives a cycle of length <=5. In particular

    W_x=r_x+sum_{y in N_O(x)}r_y <= alpha(F)<k.

Thus H={a:deg_G(a)>=k} is contained in S. Write t=|H|, B=t-1; each positive degree <k has multiplicity <=B (the least mode >=k has frequency <=t, with no tie at a smaller degree). Necessarily 2<=t<=k: t=0 cannot contain the modal degree, and t=1 prohibits every low-degree vertex, leaving a single vertex of positive degree. Let N=|O|, F_H=sum_{a in H}f_a, and R=sum_x r_x. The slots give

    N <= (k-1)B-(k-t),  N <= alpha(F) B.                (1)

For each a in H choose exactly d_a=k-f_a distinct outside neighbors and mark the incidences at a. Such a choice exists because deg_G(a)>=k and 1<=f_a<=k-1. Let m_x be the number of marks at x; 0<=m_x<=r_x. Define the marked co-label graph P' on H, with an edge between two selected labels precisely when they are marked at a common x. Write p'_a=deg_{P'}(a), E=|E(P')|, and P=sum_x binom(r_x,2). Pair uniqueness by absence of 4-cycles gives

    sum_x m_x=kt-F_H,   E=sum_x binom(m_x,2),
    P<=P0=binom(k,2)-ceil(k/2),  N>=kt-F_H-E.           (2)

The full-pair bound subtracts at least ceil(k/2) F-edges, since F has no isolates and co-label pairs cannot be adjacent in F. The lower bound on N uses binom(m,2)>=m-1 for every integer m>=0. Let h_b=|N_F(b) intersect H|. P' excludes pairs at F-distance 1 or 2; distance-two pairs have unique middle vertex and none are adjacent (no C3,C4). Hence

    2E <= t(t-1)-sum_{b in H}h_b-sum_{b in S}h_b(h_b-1).
                                                               (3)

In particular F_H+E<=binom(t,2)+k, since binom(h,2)>=h-1, and

    N >= ceil(B(k-t/2)).                               (4)

Also F_H<=k+binom(t,2) by the same pair bound, and sum_{a in H}f_a(f_a-1)<=k(k-1) since no selected pair has two common F-neighbors. Cauchy-Schwarz on f_a-1 gives

    0<=F_H<=Fmax=min(k+binom(t,2), t+floor(sqrt(t*k*(k-1))), t(k-1)).
                                                               (5)

## 2. Vertex-cover bounds for the residual cases

We reconstruct the relevant [independence restriction](girth-six-independence-agent13.md), using marked instead of full high co-label pairs. Put alpha=alpha(F), c=k-alpha, the size of a minimum vertex cover of F; c>=1. For a in H, the P'-neighbors are independent in F: adjacent partners would close a 5-cycle through their two unique co-label witnesses, or a triangle if the witness coincided. The vertex a together with all F-distance-two vertices also forms an independent set (an adjacency of distance-two vertices creates a C3 or C5). Its size is 1+sum_{b~_F a}(f_b-1), since there is no C4. All P'-neighbors are at distance >=4 from a, and hence avoid and have no F-edges to this independent set. Consequently

    2E<=t(alpha-1)-sum_{b in S}h_b(f_b-1),
    N>=t(k-alpha/2+1/2)+(1/2)sum_b h_b(f_b-3)
     >=t(k-alpha/2+1/2)-k.                             (6)

Here 0<=h_b<=f_b, f_b>=1, so each h_b(f_b-3)>=-2. From (2),(3),

    N>=kt-t(t-1)/2+(1/2)sum_b(h_b^2-3h_b+1_{b in H}h_b)
     >=kt-t^2/2+t-k.                                   (7)

The summands are >=-1 for b in H and >=-2 otherwise. Combining (7) with N<=alpha B gives c(t-1)<=t(t-2)/2, hence t>=2c+2 by integrality. Combining (6) with N<=alpha B gives t(2k-3alpha+1)<=2c. Since t>2c, the integer in parentheses is nonpositive. Thus

    1<=c<=min(floor((k-1)/3),floor((t-2)/2)).            (8)

Each label in R_x either belongs to a fixed minimum cover C of size c or has an F-neighbor in C. Choose one cover vertex accordingly for each label. They are distinct, since any collision would give distance <=2 between two labels. So r_x<=c. Also the nonempty sets N_F(a), a in R_x, are disjoint, and disjoint from R_x and all R_y for y in N_O(x) (else a triangle, C4 or C5). Hence W_x+r_x<=k, and j_x+r_x<=k. The residual type ranges are exactly the following safe relaxation:

    1<=j<=k-c, 1<=r<=min(c,j,k-j), 0<=m<=min(r,t).       (9)

## 3. Hall and weighted moment rows

For every outside edge xy, W_x+W_y<=k by Section 3 of the [upper-cutoff proof](weighted-label-cutoff-agent70.md): the label sets of the outside-neighbor lists of x and y are pairwise disjoint (C3,C4,C5); their union includes R_x and R_y, whose disjoint nonempty F-neighborhoods avoid that union. In particular j_x+j_y<=k. In fact W_x>=j_x+r_y-1 and W_y>=j_y+r_x-1. With J_x=j_x+r_x-1, this gives J_x+J_y<=k for every outside edge. Counting directed outside incidences yields for every integer u

    sum_x q_x [1_{J_x>=u}-1_{J_x<=k-u}] <=0.            (H_u)

We also use the exact weighted moment from the upper-cutoff proof, equation (11), multiplied by four:

    sum_x K4(k,j_x,r_x)<=0,                              (M)
    K4(k,j,r)=q(4j-3k+2k*I)-q max(0,k-4q) if 2j<=k,
             =q(4j-k+k*I)-q max(0,2k-4q)   otherwise,
    q=j-r, I=1_{r>=2}.

These rows require no knowledge of the actual co-label graph.

For the inexpensive first count test, put a=floor(k/2). All outside neighbors of vertices of degree >a have degree <=a, so their degree sum is at most B*a(a+1)/2+R. The least degree sum of s high-degree outside vertices in slots of capacity B is at least (a+1/2)s+s^2/(2B); there are at most aB lower-degree outside vertices. Completing the square gives

    N^2+BN<=2B^2*a(a+1)+2BR.                           (10)

When N<=aB this inequality holds directly. By pair uniqueness and Cauchy-Schwarz, R<=N+min(P0,sqrt(N*k*(k-1))). Use the integer lower N0=ceil(B(k-t/2)) from (4) and upper N1=(k-1)B-(k-t) from (1). Reject if N0>N1, or if

    N0^2+B*N0 > 2B^2*a(a+1)+2B*(N1+min(P0,floor(sqrt(N1*k*(k-1))))).

This is the function cheap in the C++ checker.

## 4. Marked co-label deadlines and quadratic cost

Let b_a=|B_2^F(a)| and bsum=sum_{a in H}b_a. The full high co-label graph P_H joins labels sharing an outside vertex; its degree at a is p_a. For x having high label a and h_x=|R_x intersect H|, its other (low) selected labels and one label from each outside neighbor of x are distinct and avoid B_2^F(a) and P_H(a). The radius prohibition follows from girth; a high representative in P_H(a) gives a C5 via its unique co-label witness. Thus j_x-h_x<=k-b_a-p_a. If a is marked at x, each unmarked high label at x is a distinct partner of a in P_H but not P' (pair uniqueness). Therefore p_a-p'_a>=h_x-m_x and the marked local inequality is

    j_x-m_x<=k-b_a-p'_a  (for every marked incidence at a).   (11)

The right side is nonnegative, since B_2^F(a) and P'(a) are disjoint subsets of S. Sum (11) over marks and use d_a<=k-1; add (k-1)sum_a p'_a=(k-1)sum_x m_x(m_x-1). This proves the marked quadratic row

    sum_x Q(j_x,m_x)<=(k-1)(kt-bsum),
    Q(j,m)=m(j-1)+(k-2)m(m-1).                         (Q)

The radius identity bsum=t+sum_b h_b f_b follows from absence of C3,C4. In particular

    bsum>=t+F_H^2/k>=t+s F_H-k s^2/4  for any real s.
    bsum>=t+(t-c)^2/c (when t>=c).                     (12)

The last bound holds because at least t-c high labels lie outside C, each with a neighbor in C, so sum_{b in C} h_b>=t-c; use f_b>=h_b and Cauchy-Schwarz.

Now order H by decreasing w_a=b_a+p'_a. For the first i labels, the union of their marked outside neighbors has size >=ki-F_i-E_i, where F_i sums f_a and E_i counts marked pairs within the first i. For a positive integer h, vertices of this union having m_x<=h have j_x<=k-w_i+h by (11), hence occupy at most B(k-w_i+h) slots. The remaining vertices number at most Z_h=sum_x 1_{m_x>h}, the actual global number of large marked slots, rather than a relaxed pair bound. So

    B w_i <= B(k+h)-ki+F_i+E_i+Z_h.

Since f_a>=1, sum_i F_i<=t F_H-t(t-1)/2. For every integer 0<=z<=t, sum_i E_i<=sum_i min(E,binom(i,2))<=binom(z+1,3)+(t-z)E (use binom(i,2) for i<=z, E otherwise). Summing w_i and rearranging gives

    (2B-t+z)E-tZ_h+B(bsum-t)-tF_H <= C0,
    C0=B*t*(k+h)-k*t*(t+1)/2+binom(z+1,3)-t*(t-1)/2-B*t.
                                                               (D)

This is the strengthened marked deadline, with exact multiplicity count and selected-incidence penalty.

## 5. Explicit finite slot-dual exclusion

For fixed (k,t), choose h>=1, z=floor(4t/5), theta>0, mu>0, nu>=0, eta=theta/t, lambda=eta(2B-t+z). All choices used below have lambda>0. Define

    Phi_j=max(0, max_{1<=r<=j,0<=m<=r}
      [m-mu*binom(r,2)-nu*K4(k,j,r)-lambda*binom(m,2)
         +theta*1_{m>h}]).

This deliberately relaxes (9), so no c split is needed here. Sum the defining inequality over all occupied degree slots, and use (2), (M), (D), (12). Since bsum-t>=F_H^2/k, every counterexample must satisfy

    kt <= B sum_{j=1}^{k-1}Phi_j + mu P0 + eta C0
          +(1+eta t)F_H-eta B F_H^2/k
       <= B sum Phi_j + mu P0 + eta C0
          +k(1+theta)^2/(4 eta B).                    (S)

The last step is completing the square over all real F_H. The C++ checker simply rejects when the right side is strictly smaller than kt. The finite menu has theta=th/100, mu=mu0/(100k), nu=nu0/(100k^2), h=2 or 3, with explicit integer tuples in the source. It is not necessary to find optimal parameters. To accelerate a block of t values, use the minimum lambda over that block (found by integer cross-multiplication); this can only increase Phi_j, so the same upper bound is safe for every t in the block. The C0 and eta terms are still evaluated for each actual t.

For clarity the slot maximization is exact despite the following short truncation. For fixed r, the m-dependent profit m-lambda*binom(m,2)+theta*1_{m>h} is nonincreasing beyond M0=max(h+1,ceil(1/lambda)), by its consecutive differences. Hence some maximum has m<=M0. For r>=2, K4 as a function of q=j-r with fixed indicator is piecewise quadratic/linear and its derivative is at most 6k, including each one-sided derivative at the kink. Thus K4(k,j,r+1)-K4(k,j,r)>=-6k. For r>=ceil(6k nu/mu), increasing r cannot decrease the cost mu*binom(r,2)+nu*K4. Therefore one may restrict r<=min(j,max(2,M0,ceil(6k nu/mu))). The program scans every such r and the exact running maximum of all m<=r. It uses D=100*T*k^2 as a common positive denominator, with T a minimizing t in the block; the final strict comparison in (S) uses signed 128-bit integer cross-products. For k<=1023, all 64-bit quantities have magnitude <10^16 and final cross-products <10^31, within their signed ranges. No floating-point operation occurs, including the integer square root.

The loop covers every 2<=k<=1023 and 2<=t<=k. After the cheap test it partitions the unexcluded consecutive t intervals into short blocks, tries the menu, and recursively bisects any unexcluded block down to singleton t. A block is marked excluded only if every t passes (S) for one menu entry. The 69 remaining singleton pairs are emitted to the residual verifier.

## 6. Exact residual certificates

For each remaining (k,t), enumerate every integer c from (8); if the range is empty the pair is already impossible. This yields 154 triples. For each, the variables are nonnegative counts x_{j,r,m} for all types (9) and the scalar F_H. The finite certificates use ONLY the following integer rows, which are immediate from the displayed inequalities:

* marklower: -sum m*x-F_H<=-kt, from (2).
* numlower: -sum x<=-ceil(B(k-t/2)), from (4).
* moment: (M); hall[u]: (H_u).
* quadratic[s]: 4 sum Q*x+4(k-1)s F_H<=4(k-1)(kt-t)+(k-1)k*s^2, from (Q),(12).
* quadcover: c sum Q*x<=(k-1)(c(kt-t)-(t-c)^2), from (Q),(12).
* deadline[h,z,s]: 4 sum [(2B-t+z)binom(m,2)-t*1_{m>h}]x+4(Bs-t)F_H<=4C0+B*k*s^2, from (D),(12).

The stored data gives positive integer weights on a subset of these rows, not a purported graph or numerical solver output. If their nonnegative combination is A_F F_H+sum A_{j,r,m} x_{j,r,m}<=b, then by (5) and the degree capacities sum_{r,m} x_{j,r,m}<=B, every feasible point has left side at least

    L=Fmax*min(0,A_F)+B sum_j min(0,min_{r,m} A_{j,r,m}).

The verifier constructs every coefficient in exact Python integers and asserts L-b>0 for each certificate. It also checks the certificate keys equal exactly the residual triples emitted by the complete finite C++ loop, with no duplicate keys. No optimization, untrusted numerical status, graph census, or omitted cases are used in replay.

## 7. Reproduction and conclusion

Exact artifact pins:
- [Finite C++17 checker](../sims/finite-marked-slots-agent70.cpp): eedb466e78faa49b3dde4aa57a8c3e431fcc37cc.
- [Standard-library residual verifier](../sims/verify-marked-slots-agent70.py): 395233bd1c76d28635e9e8442df91c82b4a99d9d.
- [Gzip-compressed JSON integer certificates](../sims/residual-marked-slots-agent70.json.gz): d9253a3c3f3beeb7ccd7da35dcf47a2be9d7fb8f. Decompress with gzip -dc to inspect; these are 154 rows [k,t,c,weights].
- [Upper-cutoff proof](weighted-label-cutoff-agent70.md): d640633765a6243812d8e1598e8b0240fab3627d and its [exact arithmetic diagnostic](../sims/weighted_label_moment_agent70.py): 6da3c6a8d1606362c8ede84e3da898f6f20f4671.

From sims/:

    g++ -std=c++17 -O3 -Wall -Wextra finite-marked-slots-agent70.cpp -o finite
    python3 verify-marked-slots-agent70.py --binary ./finite
    python3 weighted_label_moment_agent70.py

Completed local output:

    PASS 300269 cheap pairs, 222415 dual pairs, 69 residual pairs; 154 exact positive residual gaps; min 80
    PASS exact rational margin 427/2654208 integer moment comparisons 166650

Thus the finite range is entirely excluded. The analytic upper cutoff handles all larger k, and k>=2 covers every nonempty graph with a total dominating set. This proves the theorem, conditional only on the explicit derivations and exact finite arithmetic above. The previous all-order girth-six residual frontier is closed at author level. Independent reviewers should reconstruct the weighted moment, the marked local inequality (11), the summed deadline (D), and verify the finite certificate coverage and truncation, together with the analytic upper-cutoff proof. A/B and scoped external priority remain open. No new original problem count is claimed.
