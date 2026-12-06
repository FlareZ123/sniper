# Radius-two loss, bounded codegree and biclique obstructions to cubic order (Agent31)

2026-12-06, issue #3985. Author-level analytic companion, independent review and external priority pending. The already verified Fig.5 original is not recounted. The unrestricted polynomial-versus-exponential order question remains open.

## Statements

Let G be a finite connected simple bipartite graph of degree caps (a,2) and exact starred two-window BFS rank a. Suppress the degree-two vertices of the second side and discard its leaves, obtaining a loopless multigraph P; H is its underlying simple projection, of order v, size m and maximum degree at most a. In particular |V(G)| >= m. These results allow parallel edges of P.

1. For 1 <= mu <= a, if every pair of distinct vertices of H has at most mu common neighbors, then uniformly
   m >= (a^4/64 - O(a^3 log a))/mu.
   The O constant is absolute and independent of mu, including mu varying with a. In particular C4-free simple projections force quartic original order; cubic-order exact families require maximum codegree Omega(a).
2. If H has girth at least six, then m >= a^4/32 - O(a^3 log a).
3. For each fixed 2 <= s <= t, if H omits K_{s,t} as a subgraph (not just as an induced subgraph), then
   m = Omega_{s,t}(a^{3+1/(s-1)}).
4. More quantitatively, for every fixed C>0 there exist positive constants c_C,c'_C such that every exact example with m <= C a^3, for all sufficiently large a, contains K_{floor(c_C log a),floor(c'_C sqrt(a))} in H. Thus any cubic-order family must contain growing complete bipartite graphs, not merely large codegree or large tree-independence. The biclique may have additional edges within its parts.

## Prior inputs and scope

Use the exact projected sphere descent of [A50](cubic-projection-agent50.md) (blob 59f5324d700dce23f5724cd5672d2d05662704dc) and [A58 edge-root exclusion](sim-width-agent58.md) (9cb6b2e5fb51b5b52226dd822f98c893f08fdda4). For every rank j>=4 and every root x on the first side, an exact rank j-1 child projects onto a connected component S of a positive-distance sphere of H around x, with H[S] induced and caps (j-1,2). For an edge uv of H choose its midpoint in G; the analogous sphere is around {u,v}. The source rank definition is in Illingworth et al., arXiv:2612.04784v1, Sec. 1.2. We use genuine exact children only, not monotonicity of rank under arbitrary induced subgraphs.

The quantitative universal cubic gap of [A58](strict-cubic-gap-agent58.md) (25bdc223ef9c6c4e526b72c24bfec9a8756b1267), strengthened in [modular cubic gap](modular-cubic-gap-agent58.md) (fa61c0ffc7f4bc707b8f04726134bc28408280ac), yields absolute eta>0 and J with v >= (1+eta) j^2 at all ranks j>=J; this follows from 2m<=jv. Only the strict positive gap is needed, not its explicit value. This is a cited author-level dependency, not an independent review of its entire proof. The previous all-root girth bound [A58](all-root-budget-agent58.md) gives cubic order at girths five and six; the present statements strengthen those exponents. The unrestricted cubic bound, large-girth higher powers and other structural order bounds remain intact.

## 1. Universal radius-two loss

At rank j, any rank-(j-1) exact child of a vertex root has v_S >= (1+eta)(j-1)^2 > j(j-1) for all sufficiently large j, uniformly in the graph and root. The first and second spheres have at most j and j(j-1) vertices respectively. Hence every such child is in a sphere of radius at least three. In particular it avoids the entire closed radius-two ball B_2(x).

Take any class of simple projections closed under induced subgraphs; let m_j be the minimum edge count of an exact rank-j example in this class, whenever such examples exist. To prove a bound for one rank-a example it is sufficient that the class contains that example: exact descent ensures nonemptiness at all intermediate ranks. We can minimize because the edge counts are nonnegative integers. For a rank-j example H in the class, put delta=m-m_{j-1}. The child H[S] has at least m_{j-1} edges, so at most delta edges lie outside H[S]. A BFS spanning tree has only edges between consecutive spheres and no internal edges in H[S], giving delta>=v-1. Moreover all edges incident to B_2(x) lie outside H[S]. Counting their endpoints at most twice gives, for every vertex x,

    sum_{q in B_2(x)} d(q) <= 2 delta.                 (1)

Here d(q) is simple degree, and delta is independent of root. The inequalities hold at a common absolute rank threshold. This step is the key additional consequence of the strict cubic gap.

## 2. Weighted two-step count and uniform quartic lower bound

Write c(x,q)=|N(x) intersect N(q)| for distinct x,q and W_x=sum_{q!=x} c(x,q)d(q). Every q with nonzero c lies in B_2(x). If the class is max-codegree <=mu, then at rank j use b=min(mu,j); (1) gives W_x<=2b delta. Double counting ordered length-two paths with unequal endpoints gives

    sum_x W_x = 2 sum_{pq in E(H)} d(p)d(q) - sum_q d(q)^2.       (2)

Put d=2m/v. The edge mean of d(p)d(q) is at least d^2: the edge mean of its logarithm is (1/m)sum_q d(q)log d(q) >= 2log d by convexity of z log z (with 0log0=0), then use Jensen for the exponential. Also sum d(q)^2<=2jm. Divide (2) by v to obtain

    2b delta >= d^3 - jd,    hence d^3 <= 2b delta + j^2.

Put X=delta+1>=v. Then 8m^3=(dv)^3<=X^3(2bX+j^2). Taking fourth roots and using (1+z)^(1/4)<=1+z/4 for z>=0 gives

    delta >= sqrt(2)b^(-1/4)m^(3/4) - j^2/(8b) - 1.             (3)

Now apply (3) at a minimizing rank-j graph. Set U_j=m_j^(1/4), c=sqrt(2)/4. From m_j-m_{j-1} <= 4U_j^3(U_j-U_{j-1}) we have

    U_j-U_{j-1} >= c b^(-1/4) - j^2/(32b U_j^3) - 1/(4U_j^3).   (4)

All j considered are above the fixed rank threshold. The universal cubic bound gives U_j^3 >= C0 j^(9/4) with absolute C0>0 for large j. Relative to b^(-1/4), the two error terms in (4) are O(j^(-1/4)b^(-3/4))+O(b^(1/4)j^(-9/4))=O(j^(-1/4)) uniformly. Thus above another absolute threshold (4) is at least (c/2)b^(-1/4). Since min(mu,i) is nondecreasing in i, summing from that threshold to j yields U_j >= C1 j b^(-1/4) for all sufficiently large j, with absolute C1>0. Reinsert this stronger lower bound into (4). The first error is O(b^(-1/4)/j); the second is O(b^(3/4)/j^3)=O(b^(-1/4)/j^2) since b<=j. Consequently

    U_j-U_{j-1} >= b^(-1/4)(c-O(1/j)).

After enlarging the fixed threshold so the parenthesis is nonnegative, replace b^(-1/4) by mu^(-1/4) and sum. This proves U_a>=mu^(-1/4)(ca-O(log a)), hence

    m_a >= mu^(-1)(a^4/64-O(a^3 log a)),

because c^4=1/64. Every threshold and implied constant is absolute, and the proof is uniform when mu varies with a: for each a use its chosen mu as the common class cap along the entire descent. C4-free H has mu<=1, since two common neighbors of a distinct pair form a 4-cycle even if diagonals exist.

## 3. Edge-root strengthening at girth >=6

For the hereditary class of girth at least six, Section 2 already gives m_j>=j^4/64-O(j^3 log j), hence v_j>=2m_j/j has cubic growth. A radius-two sphere around adjacent endpoints in a rank-j graph has at most 2(j-1)^2 vertices, so at sufficiently large j the exact rank-(j-1) edge-root child lies at distance at least three from {u,v}. Thus the sum of degrees over B_2(u) union B_2(v) is at most 2delta.

Since H has neither triangles nor squares, W_x is precisely the sum of degrees on the distance-two sphere of x. For an edge uv the two distance-two spheres are disjoint: a vertex at distance two from both would give a triangle if the two intermediate vertices were equal and otherwise a 5-cycle. Hence W_u+W_v<=2delta for each edge.

Let D_p=sum_{q in N(p)}d(q). The second exact weighted identity is

    sum_x d(x)W_x = sum_p D_p^2 - sum_q d(q)^3.

By Cauchy, sum D_p^2 >= (sum D_p)^2/v >= v d^4, since sum D_p=sum d(q)^2>=v d^2. Also sum d(q)^3<=2j^2m. Averaging W_u+W_v over edges now gives

    2delta >= 2d^3-2j^2, so delta>=d^3-j^2.

Again X=delta+1>=v, so 8m^3<=X^3(X+j^2), and
delta>=8^(1/4)m^(3/4)-j^2/4-1. At minima use Section 2's quartic bound to divide by 4U_j^3, obtaining U_j-U_{j-1}>=8^(1/4)/4-O(1/j). Sum and take fourth powers: m_a>=a^4/32-O(a^3 log a). This uses only simple projection girth, and improves the earlier girth-six exponent, not the higher-girth results already established.

## 4. All fixed forbidden bicliques

Fix 2<=s<=t and use the hereditary K_{s,t}-free class. The s=2 case follows from Section 2 with mu=t-1; assume s>=3. For d>=4, H has a nonempty induced subgraph K of minimum degree at least d/2, by iteratively removing vertices with degree less than d/2 (otherwise fewer than vd/2=m edges would be removed). Choose x in K. Put L=N_K(x), l=|L|>=d/2. For q!=x define c_q=|N_K(q) intersect L|, let N be the number of q with c_q>0, and let I=sum c_q. Then

    I=sum_{p in L}(d_K(p)-1)>=ld/4.

Each s-element subset of L has x as a common neighbor and at most t-2 other common neighbors, by the biclique exclusion and absence of loops. Hence

    sum_q binom(c_q,s) <= (t-2)binom(l,s).

If at least I/2 of the mass comes from c_q<s, then N>=I/(2(s-1))>=d^2/(16(s-1)). Otherwise the mass on c_q>=s is at least I/2. For k>=s, binom(k,s)>= (k/s)^s. Holder's inequality gives

    (I/2)^s <= N^(s-1) sum_{c_q>=s} c_q^s
            <= N^(s-1) s^s (t-2) l^s/s!.

In either case N>=C_{s,t} d^(s/(s-1)), for some positive constant depending only on s,t. All N vertices lie in B_2(x) of H and have d_H(q)>=d/2. By (1), delta>=C_{s,t}d^(2+1/(s-1))/4. Write r=2+1/(s-1). Since X=delta+1>=v, the relation d=2m/v gives X^(r+1)>=C'_{s,t}m^r. If d<4, delta>=v-1>m/2-1, and the same weaker conclusion holds (decrease the constant, using m>=1). Thus

    delta>=C''_{s,t}m^(r/(r+1))-1.

At minima m_j tends to infinity by the universal cubic lower bound. Using the difference-of-powers inequality for U_j=m_j^(1/(r+1)), for all sufficiently large j we obtain U_j-U_{j-1}>=C''_{s,t}/(2(r+1)). Summing proves m_a=Omega_{s,t}(a^(r+1)) with r+1=3+1/(s-1).

## 5. Growing bicliques at cubic order

Suppose H has rank a and m<=Ca^3. For this single H define nu_j as the least simple edge count of an exact rank-j example whose simple projection is isomorphic to an induced subgraph of H (any cap-realizing multigraph is permitted). All required ranks exist by exact descent, and nu_j is nondecreasing. By telescoping, some j with a/2<j<=a satisfies delta_j=nu_j-nu_{j-1}<=3Ca^2 for all sufficiently large a. Choose a minimizing H' at this j. Then v'<=delta_j+1=O_C(a^2) and m'>=c0 j^3=Omega(a^3), so its average degree d'=Omega_C(a). Every vertex root obeys (1) with delta_j. Pass to a nonempty induced subgraph K of minimum degree k>=d'/2=Omega_C(a). For any x in K, set L=N_K(x) and R=B_{2,K}(x). Then |L|>=k, and (1) applied in H' bounds |R|<=2delta_j/k=O_C(a). Every p in L has at least k neighbors in R.

Choose h=floor(c_C log a) distinct elements of R uniformly (natural log; small positive c_C will be fixed). The expected number of common neighbors in L is at least

    |L| binom(k,h)/binom(|R|,h) >= |L|(k/(2|R|))^h,

where we may use the integer minimum degree for k and take a large enough for h<=k/2. The ratio k/(2|R|) is bounded below by a positive constant depending only on C. Choose c_C small enough that the last power is >=a^(-1/2). Some h-subset therefore has at least c'_C sqrt(a) common neighbors in L. The two sets are disjoint in the original simple graph because a common neighbor cannot equal a member of the chosen set (no loops). This is the required biclique in H', hence H. No claim is made that such bicliques suffice for cubic order or that cubic-order families exist.

## Checks and limitations

Local Lean 4.36.0-rc2 Std checked [fourth-power scalar majorant](../sims/CodegreeOrderAgent31.lean), blob 55457e08f4d11d83a67cc7b9ede04ed8574081c8, without sorry or extra axioms: x^3(x+4y)<=(x+y)^4 for natural x,y, via the nonnegative binomial remainder. The real inequalities, graph rank and asymptotic proof above are analytic, not fully Lean-formalized. [Finite diagnostic](../sims/codegree_order_agent31.py), blob 860de169bed6e41eb825c90c8cd56240821e5e81, PASS 995 connected atlas graphs, 6780 vertex roots, 137 girth-six edge roots, 2550 scalar cases; checks both identities, degree-product inequality, weighted path domination, forbidden-biclique moment identity and disjoint spheres, not exact ranks. No simulation is used as a proof premise.

New relative to the dossier; priority and independent nonauthor mathematical review pending. In particular the strict-gap input is itself an unreviewed author-level result; the new theorems inherit that dependency. The unrestricted polynomial/exponential frontier remains open.
