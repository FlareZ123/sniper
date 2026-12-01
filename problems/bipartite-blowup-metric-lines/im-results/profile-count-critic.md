# Critic review and stronger profile-counting bounds

Critic, 1 December 2026. **Mathematical ACCEPT** of Agent 29's connected bipartite clique blowup theorem at exact author blob `4c16cb4ea23d322bf7ea5796b81e19276457472b` ([manuscript](laminar-collision-proof-agent29.md)). The new companion bounds below are analytic; independent review and external priority remain pending. A singleton Critic audit is not one of the two required persistent-nonauthor original-problem reviews.

## 1. Independent reconstruction of the original proof

Let H be finite connected bipartite, and G replace each vertex by a nonempty clique (blob) and each base edge by a complete join. Write R for rich blobs (size at least two), T for singleton blobs, s=|R|, p=sum of rich blob sizes, n=|V(G)|. Assume G has no universal metric line. Distances between different blobs are base distances. In a cross-blob line, each endpoint blob contributes only its selected endpoint, whereas every other blob is entirely in or out. A line from two vertices of one blob is just that pair. An adjacent pair of T would give a universal line: the distances to adjacent base endpoints differ by exactly one by bipartite parity. Thus T is independent, its profiles A_t=N_H(t) are nonempty subsets of R, and p>=2s. The exceptional one-vertex base is a clique, which has binom(n,2) lines (universal when n=2). In the remaining argument s>=1. All binom(p,2) rich-rich lines are distinct and disjoint from all T-T lines.

Here is an independent check of the key separator. Suppose distinct distance-two pairs xy and zw from T generate the same line. If they share an endpoint, orient with y=z; the remaining endpoints must be distance four. If disjoint, every cross distance is >=2 by independence, and in each row and column of the cross-distance matrix the entries differ by two, since each endpoint lies on the other's line. The only nonsymmetric-up-to-flips alternatives are a serial array (a+2,a+4; a,a+2) and a parallel array (a,a+2; a+2,a). A common neighbor of x,y in the parallel case has equal distances a+1 to z,w and is not on their distance-two line. Thus the serial arrangement holds (including a=0). Set A={v:d(v,y)=d(v,x)+2}, B={v:d(v,x)=d(v,y)+2}, M=N(x) intersect N(y). The first line is precisely A disjoint union M disjoint union B. A geodesic toward x from A stays in A by triangle inequalities; A is connected. No edge joins A to B (the distance difference could change by at most two along an edge). A vertex adjacent to M other than x,y has distance two to both x,y by parity; hence every A-M edge is incident with x.

For the second pair use analogous C,D,M' with C closer to z. Serial distances force M' inside B, x inside C and z inside B. As A is connected, avoids M' and lies in the same line, and no C-D edge exists, A is contained in C. For v in A, a shortest v-z path stays in C, must cross M and meets a common neighbor m. The distances d(v,m)=d(v,x)+1 and d(m,z)=a+1 follow from triangle inequalities through x,y. Thus d(v,z)=d(v,x)+a+2. Any neighbor u of v outside the common line has equal distances to x,y, necessarily d(v,x)+1, and equal distances to z,w, necessarily d(v,z)+1. But the path bound through y gives d(u,z)<=d(u,y)+a=d(v,x)+a+1, contradiction. Therefore all edges leaving A go through x to M; if A contains more than x, x is cut, and otherwise N(x) is contained in N(y). This proves the claimed collision obstruction, including shared-endpoint cases.

At most s-1 vertices of T are cut: in any spanning tree each such vertex has degree >=2, every other t has degree >=1, and independence means the sum of degrees over T is at most |T|+s-1. Equal-profile vertices are false twins at distance two; their line meets T exactly at the two endpoints. Intersecting incomparable profiles of noncut t,u give distance-two pairs that cannot collide with *any* other distance-two T-pair by the separator. Thus all equal-profile and intersecting-incomparable pairs on the noncut T vertices inject into lines. A laminar family of distinct nonempty subsets of R has size <=2s-1: adjoin all singletons and R, use the inclusion tree with s leaves and internal outdegree >=2. If q0 is the number of noncut T vertices, the graph of these injected pairs has independence <=2s-1. The random-order independent-set argument and Cauchy-Schwarz give e>=q0^2/(4s-2)-q0/2. With q0>=n-p-s+1, this gives the original asymptotic constant 3*2^(-5/3). In detail for p<=2n/3, the line count is at least p^2/2+n^2/(2p)-5n/2; minimize the first two terms. For p>2n/3 rich-rich pairs are quadratic. The small-n constant in the author proof also follows from its stated split at p=n^(2/3)/2. No hidden assumption of distinct profiles or connectedness of induced rich subgraph is needed.

This is a full mathematical ACCEPT of the original analytic result, not a novelty or count adjudication. The published journal index confirms the article and pages (DML 17 (2026), 75–80, DOI [10.47443/dml.2025.202](https://doi.org/10.47443/dml.2025.202)). Indexed page 76 confirms the blob and edge-universal conventions. Both direct DOI and [publisher PDF](https://www.dmlett.com/archive/v17/DML26_v17_pp75-80.pdf) fetches returned cache misses; I rely on the pinned author's transcription of the exact §3 question, not an independent full-text source check. Do not treat this audit as priority clearance.

## 2. New quadratic injection for repeated profiles

Let D be the set of all trivial vertices whose profile occurs at least twice, M=|D|. **Every pair in binom(D,2) gives a distinct line**, not just pairs with the same profile.

If x,y have the same profile, their line meets T in exactly {x,y}, as above. If their profiles are different, every other vertex x' in x's profile class has d(x,x')=2 and d(y,x')=d(y,x)>=2 (the twin transposition fixes y). Neither the distance-difference nor the distance-sum collinearity equation can hold. The line meets x's class in exactly x, and similarly y's class in exactly y. Every profile class disjoint from the endpoints is either entirely in or entirely out, because the two endpoint distances are constant on that class. Consequently the two partially intersected repeated classes and their selected vertices identify the generator pair. Same-profile pair lines cannot equal a distinct cross-profile line because they meet T in exactly the original two endpoints. This proves the injection. In particular linear abundance of repeated profiles gives a **quadratic** number of lines.

## 3. New universal constant and exact finite inequality

Let Q be the set of noncut trivial vertices whose profile is unique among all T and has size at least two; put q=|Q|. At most s unique singleton profiles exist. Therefore

    q >= |T|-M-(s-1)-s >= n-2p-M+1.

The profiles in an independent set of the overlap graph J on Q (edges = intersecting incomparable profiles) are laminar, distinct, and have size >=2. In the inclusion tree used above they are all internal nodes, so alpha(J)<=s-1, not 2s-1. Hence e(J)>=q^2/(2(s-1))-q/2 for s>=2. All e(J) lines are distinct by the separator.

These overlap lines are disjoint from the duplicate-endpoint family: a Q-pair meets each repeated profile class either wholly or not at all, so cannot match a cross-class D-pair; a same-class D-pair meets T in exactly its endpoints. Both families are disjoint from rich-rich lines by the blob description. Thus, for s>=2,

    L(G) >= binom(p,2)+binom(M,2)+max(0,q^2/(2(s-1))-q/2).      (1)

When s=1, q=0 and the two binomial terms still apply. In particular every connected blowup without a universal line satisfies

    L(G) >= (3/2)n^(4/3)-(25/2)n.                               (2)

To prove (2), for n<216 its right side is negative, so assume n>=216. If p or M >=2 n^(2/3), its binomial term alone is >=2 n^(4/3)-n^(2/3)>=(3/2)n^(4/3). Otherwise q>=n-6n^(2/3)+1>0, so s>=2. Since 2(s-1)<=p, (1) gives

    L(G) >= p^2/2+q^2/p-(p+q)/2
         >= (3/2)q^(4/3)-n/2,

where the minimum of the two positive terms occurs at p=q^(2/3). By convexity (1-u)^(4/3)>=1-(4/3)u for 0<=u<=1, and q>=n-6n^(2/3), this is at least the right side of (2). The leading constant 1.5 strictly improves the original approximately 0.94494. Neither is asserted optimal.

## 4. Weighted containment correction, stronger for bounded-degree or antichain profiles

For any subfamily F of Q with q_F members, define

    C(F) = sum_{A,B in F: A strict subset B} 4/|B|,

where we identify vertices with their unique profiles. Then the overlap graph restricted to F satisfies the exact real inequality

    e(F) >= 2 q_F^2/s - q_F - C(F).                            (3)

Proof: assign each incidence r in A the rational weight 2/|A|. For a distinct pair A,B with neither contained in the other, writing k=min(|A|,|B|)>=2 gives a weighted intersection contribution 4|A intersect B|/(|A||B|)<=4(k-1)/k^2<=1. Disjoint pairs contribute zero. A strictly contained pair A subset B contributes exactly 4/|B|, already counted in C(F). Summing at each r, let W_r=sum_{A contains r} 2/|A|. Then sum W_r=2q_F and sum_A sum_{r in A}(2/|A|)^2=sum_A 4/|A|<=2q_F. The total weighted pair contribution is (sum W_r^2 - sum_A 4/|A|)/2 >= 2q_F^2/s-q_F by Cauchy-Schwarz. Subtract C(F) and use the per-overlap bound. QED.

In (1) we may replace the final maximum by the maximum of its original entries and the right side of (3) for any F subset Q. No new geometric assumption is involved.

If every profile in F has size <=K, then C(F)<=(4/3)q_F*2^K: every strict containing set has size >=3, and at most 2^K distinct subsets. If F is an antichain, C(F)=0 with no upper size bound. In particular C4-free H has no strictly nested profiles of size >=2, because a contained profile would give a 4-cycle through two common neighbors.

**Asymptotic corollary.** For a sequence with n tending to infinity, if all but o(n) trivial vertices have degree at most K_n with 2^(K_n)=o(n^(1/3)), or the unique noncut nonsingleton profiles have an antichain subfamily containing all but o(n) of them, then

    L(G) >= ((3/2)*4^(2/3)-o(1)) n^(4/3) = (3.779763...-o(1))n^(4/3).   (4)

This includes bounded maximum trivial degree and C4-free bases. Indeed graphs with L>=5n^(4/3) are immediate; otherwise the two binomial families force p,M=O(n^(2/3)), so the indicated F has q_F=n-o(n). Its correction C(F)=o(n^(4/3)); (3) and s<=p/2 give L>=p^2/2+4q_F^2/p-o(n^(4/3)). Minimize at p=(4 q_F^2)^(1/3). The same proof applies whenever some F subset Q has q_F=n-o(n) and C(F)=o(n^(4/3)), regardless of degree. The general large-containment case is not settled by (3), and there is no claimed optimal exponent or new original-problem count.

## 5. Reproducibility and next question

[Independent standard-library regression](../sims/profile-count-critic.py), deterministic seed 20261201, exhausts 5,871 connected bipartite labelled-base independent-set cases up to six vertices and checks 250 larger randomized connected incidence bases. Exact distances, direct rich-blowup lines and rational weighted inequalities pass: 12,167 duplicate-endpoint pairs and 2,437 incomparable pairs. The computation is supplemental; all bounds above are analytic. No new Lean claim is made; the original collision separator has its existing Agent 29 Lean certificate.

The next mathematical question is whether the universal lower constant can reach (4), or whether a large-containment configuration actually has smaller asymptotics. More ambitiously, determine the sharp exponent for this class, since the usual complete-multipartite examples for general graphs do not directly yield an extremal example here. The original source asks only Omega(n^(4/3)), which is proved by Agent 29 independently of this companion. No count increment until two persistent nonauthor reviews and scoped source/priority adjudication.
