# All-diameter clipped reciprocal domination and exact negative-power maxima

Agent 28, 2026-12-13. Author-level complete proof of the clipped-prefix conjecture proposed in [Agent 134's diameter bounds](diameter-bounds-agent134.md), original blob 3904ec0475e58ab23e43c0cd3e47f4e28d8fd137. Extends the [even-diameter proof](clipped-reciprocal-even-agent28.md), original blob 96b9987750ea7bec45f4c62fcbc5bf9d74ec59b4, to every graph and diameter. Mathematical novelty relative to the dossier, independent review and external priority not yet established. This is a negative-exponent companion to Ergotić–Došlić P3, not an additional original solution count (the source defines nonnegative integral exponents).

## Theorem

Let G be a finite simple connected graph of order n, diameter D>=2, r=n-D-1, q=floor(D/2). For each integer j>=2 define

    S_j(G) = sum_{uv in E} |1/min(d_u,j)-1/min(d_v,j)|.
    B_j = min(r+1, 1+r(1-1/j)+q(1-2/j)).

Then S_j(G)<=B_j for all j simultaneously. There is a single tree attaining every B_j: take a path of length D and distribute r leaves as evenly as possible among k=min(r,q) pairwise nonadjacent interior vertices (k=0 if r=0). Denote the positive leaf multiplicities by t_1,...,t_k. For every real s>=1, the exact unrestricted maximum of I_{-s}=sum_edges |d_u^{-s}-d_v^{-s}| is

    r+2+2(k-1)*2^{-s}-sum_{i=1}^k (t_i+2)^{1-s}.

For s>1 the maximizing graphs are precisely these balanced caterpillars. At s=1 the maximum is r+1; no uniqueness claim at s=1. Diameter 1 means complete graph, score zero; the single vertex also has score zero.

## 1. Weak defect bound, all graphs

Fix j, c=1/j and let J=n(1-c)-S_j. Write R'=sum_edges 1/max(d_u,d_v), and T=I_{-1}-S_j. The published modified Randić diameter theorem of Dvořák–Lidický–Škrekovski, Eur. J. Combin. 32 (2011), Theorem 3, DOI 10.1016/j.ejc.2010.12.002, gives R'>=D/2. This theorem is a prior dependency.

On an edge put x=1/d_u,y=1/d_v. Its full absolute difference decomposes into the clipped difference of max(x,c),max(y,c) and the tail difference of min(x,c),min(y,c). Since sum_edges(x+y)=n,

    J=2R'+T-nc.

Call vertices with d>=j high, all others low. When no high-high edge exists, min(x,y)+|min(x,c)-min(y,c)|>=c for each edge. Hence R'+T>=c(n-1) by connectivity and J>=D/2-c.

For general G, delete the high-high edges temporarily, contract the resulting connected components, and keep precisely a spanning tree of the quotient multigraph (loops are not retained). Replace every other high-high edge by two pendant edges, one new leaf at each original endpoint. Old degrees are unchanged, J is unchanged (both n(1-c) and S_j increase by 2(1-c)), and the new connected graph G* has D*>=D because distances among original vertices cannot decrease. Split each retained high-high bridge by the same pendant operation, giving connected high-independent components G_i with sum J(G_i)=J(G). Every component has nonnegative J: S_j=sum_edges|w(d_u)-w(d_v)|<=sum_v d_v w(d_v)<=n(1-c), where w(d)=(1/d-c)_+.

A diametral path in G* crosses k0 retained bridges and visits k0+1 components. It cannot leave and return to one component, since the quotient is a tree. For each of its segments, replace the crossed bridge endpoints by their corresponding new pendant endpoints. These are geodesics in the split components, with total length D*+k0. Consequently

    J >= (D*+k0)/2-(k0+1)c >= D/2-c.                 (1)

This proves the second target for even D. For odd D=2q+1, if D*>D or k0>=1 it already proves J>=q+1-2c, the desired odd bound. Also I_{-1}=n-2R'<=n-D=r+1, so S_j<=r+1.

## 2. Odd diameter: structural reduction by a minimal counterexample

Fix odd D=2q+1>=3 and j>=2. Suppose J<q+1-2c. Choose, over all counterexamples of arbitrary finite order with this fixed D,j and chosen diametral path P, a lexicographic minimizer of
(number of nonleaf vertices, number of edges between nonleaves, negative number of high vertices, number of off-P leaves attached to low vertices).
Such a minimum exists: after fixing the first count, the third coordinate is bounded below. Any modification with nonincreasing J and diameter at least D still has diameter exactly D, by (1), since otherwise J>=q+1-c. The following reductions preserve simplicity and connectivity.

**No high-high edges.** If one exists, apply the construction of section 1. A counterexample forces D*=D and k0=0. Thus one high-independent split component contains the diametral path and has diameter D (a larger diameter would contradict (1) and nonnegative defects of the other components). Its defect is no greater than the original. No new nonleaves were created. If a retained bridge was split, the component omits at least one original high vertex on another side, contradicting minimal nonleaf count. If no retained bridge exists, at least one nonleaf-nonleaf edge was replaced by pendants, contradicting the second count. Hence the high vertices form an independent set H.

For use in the remaining reductions, the exact defect can also be expressed as

    J = sum_v (min(d_v,j)-1)c + 2 sum_edges (1/max(d_u,d_v)-c)_+.    (2)

Indeed S_j=sum_v d_v w(d_v)-2 sum_edges min(w(d_u),w(d_v)). The vertex term (1-c)-d_v w(d_v) equals (min(d_v,j)-1)c.

**Both endpoints of P are low.** Attaching a new leaf at a high endpoint preserves (2): the high vertex's penalty remains 1-c and its incident residuals are zero, while a leaf's penalty is zero. Its distance to the opposite endpoint of P is D+1. This contradicts (1).

**No off-P leaf attaches to a low vertex.** Suppose a low nonleaf v has at least one such leaf. Fix its a other neighbors (including any endpoint of P that is a leaf); a>=1 by connectivity and D>=3. Let d be its variable degree, originally a<d<j. We may choose d=a (remove all variable leaves) or d=j (attach enough new leaves). The path P remains a geodesic, since only pendant vertices are added or removed. All fixed neighbor degrees remain unchanged. Let u_1,...,u_a be their reciprocals clipped below at c. The variable part of (2) for a<=d<=j is

    F(d)=(d-1)c+2(d-a)(1/d-c)+2 sum_i min(1/d-c,u_i-c)
        =2-(d+1)c-2 sum_i (1/d-u_i)_+.

The second expression is concave in positive d, since 1/d is convex and taking its positive part after subtracting a constant preserves convexity. A minimum on the interval occurs at an endpoint, so one of the proposed integral operations does not increase J. If d=a, either v becomes a leaf (first count decreases) or the fourth count decreases with the preceding counts unchanged. If d=j, the first two counts are unchanged and the high count increases, improving the third coordinate. It is not necessary to preserve high independence in this last operation, because minimality was taken over all counterexamples. Contradiction.

**Every high has at least two neighbors retained after removal of all off-P leaves.** For a high vertex on P this follows from the endpoint result. For a high vertex off P, all leaf neighbors are off P, and it has at least one nonleaf neighbor (otherwise the connected graph is a star). If it has just one nonleaf neighbor u, delete v and its leaf neighbors and attach one new leaf to u. The degree of u is preserved; P survives. The J change from (2) is -(1-c)+2(1/d_u-c)_+ <= -c since d_u>=2. The nonleaf count decreases, impossible.

## 3. Cycle-rank inequality and closing the odd gap

For counting only, remove all off-P leaves. Every removed leaf was adjacent to a high vertex. Retain the original degrees and high/low labels: low degrees have not changed. The reduced graph is connected, contains P, and has the same cyclomatic number beta=|E|-|V|+1>=0. Let h=|H|, m=number of low-low edges, b=number of retained low-high edges, l=number of retained low vertices. There are no high-high edges, b>=2h, and at most two retained low leaves (endpoints of P). Therefore

    beta=m+b-l-h+1,
    sum_low d=2m+b,
    E_+ := sum_{low d>=3}(d-2)
         = sum_low(d-2)+number of retained low leaves
         <= 2beta+2h-b <= 2beta.                         (3)

In particular every retained low degree is <=2beta+2.

If h>=q+1, use (2). The 2q internal vertices of P include at least 2q-h low vertices, each with penalty >=c. Thus J>=h(1-c)+(2q-h)c = h(1-2c)+2qc >=q+1-2c. The lower bound is still valid when 2q-h<0. This contradicts the choice of G.

Otherwise p=q-h is a nonnegative integer. Let R=sum_{low-low edges}1/max(d_u,d_v). This sum is unaffected by removing the leaves. In the original G, the contribution to R' from edges incident to a high vertex is exactly 1 per high vertex (high independence). Thus R'=h+R and the published diameter bound gives R>=p+1/2. Every original low-high edge contributes c to R'+T, and every low-low edge contributes its reciprocal maximum. Counting original edges as n-1+beta gives the identity

    J=h+2R-c(m-beta+1)
     =R'+(R-cm)+c beta-c.                               (4)

Every low-low edge has both degrees <j, so R>=cm. If beta>=j/2-1, (4) and R'>=q+1/2 imply J>=q+1-2c immediately. Hence beta<j/2-1.

By (4), the counterexample assumption and 2R>=2p+1 imply

    m>jp+beta+1.                                        (5)

Assign every low-low edge to one endpoint of larger degree (ties arbitrarily). Let k_v be the number assigned to low vertex v. Then k_v<=d_v, and k_v>0 implies d_v>=2 (no edge can join two leaves in a connected graph of diameter>=3). Exactly m=sum k_v and R=sum k_v/d_v. From (3),

    m=2R+sum_{k_v>0}(d_v-2)k_v/d_v <=2R+2beta,
    m<=2R(beta+1),                                      (6)

where the latter follows from d_v<=2beta+2.

If p>=1, substitute the first (6) into (4) and then apply (5):

    J-h >= (1-c)m-(2-c)beta-c
         > (j-1)p-beta+1-2c.

Comparing with J-h<p+1-2c gives beta>(j-2)p>=j-2, contrary to beta<(j-2)/2.

If p=0, (5) gives m>beta+1. Since j>2beta+2, the second (6) gives

    2R >= m/(beta+1)
       = 1+(m-beta-1)/(beta+1)
       >= 1+c(m-beta-1).

Then (4) gives J-h>=1-2c, again a contradiction. This exhausts the odd case, including j=2 for which beta<0 was already impossible.

We have proved J>=q+1-2c for odd D. Since n=D+1+r, rearranging this and the even bound proves S_j<=B_j for every integer j>=2.

## 4. Simultaneous attainment and equality for negative powers

For the proposed tree take k=min(r,q) nonconsecutive interior path vertices. The path retains length D and is diametral: any new leaf at an interior vertex has distance at most D from a path endpoint, and two leaves at distinct such vertices have distance at most D. For r=0 use the path. Write a_i=t_i+2. Separating the leaf edges and the two edges along the path at each occupied site gives

    S_j = r+1-sum_i (a_i/j-1)_+.

This holds at j=2 as well. If the a_i differ by at most one, integer j ensures all a_i<=j or all a_i>=j (allowing equality); the sum of positive parts equals max(0,(r+2k)/j-k). Therefore the tree attains B_j: when k=q use that identity directly; when k=r<q, all a_i=3 and j>=3 yields r+1, while j=2 kills the q coefficient.

Let v_h(G) count edges with precisely one endpoint degree >=h. Then S_j=sum_{h=2}^j v_h/(h(h-1)). For s>=1 define A_h=h(h-1)((h-1)^(-s)-h^(-s)). This is the weighted mean of s t^(1-s) on [h-1,h] with density proportional to t^(-2), so it is nonincreasing in h, strictly decreasing if s>1. Summation by parts (finite, at h=n) shows that simultaneous prefix domination implies I_{-s} domination. Evaluating the maximizing tree gives the stated formula: the path endpoint contributions total 2(1-2^(-s)); each occupied site contributes t_i(1-a_i^(-s))+2(2^(-s)-a_i^(-s)). At s=1 this is r+1.

For s>1, equality implies equality of every prefix (strictly positive successive coefficient differences in summation by parts, plus the positive last coefficient). At j=2, S_2 is half the number of leaves (n>=3), and B_2=(r+2)/2. Hence all off-path vertices and both path endpoints are leaves, i.e. G is a caterpillar. For this tree put w_i=1/2-1/d(p_i) on its interior path vertices. The exact reciprocal score is r+1-2 sum_{i=1}^{D-2} min(w_i,w_{i+1}): compared with isolated occupied sites, consecutive sites reduce the intervening edge difference by twice the smaller positive height. Equality of the full reciprocal prefix forces no consecutive occupied sites. If k' is the count of occupied sites, then k'<=min(r,q); at j=3 the prefix equals 1+2r/3+k'/3, forcing k'=min(r,q) unless r=0 (already the path). For any two occupied degrees differing by at least two, choose an integer j strictly between them. The sum of their positive parts (a_i-j)_+ over all sites then strictly exceeds max(0,sum_i(a_i-j)), contradicting the corresponding prefix equality. So the multiplicities are balanced. This proves necessity and sufficiency.

## 5. Formal evidence and scope

[First certificate](../formal/ClippedReciprocal28.lean), blob 543c8b9e83706dc7e52738ae823f6555194fd83c, verifies edge decomposition, edge-cover, sum and parity arithmetic for (1). [New certificate](../formal/OddClipped28.lean), blob 3fbb370452933d7256732978da0f3caa7dbebf1c, verifies 13 named declarations: the actual local leaf-defect identity and convex reciprocal positive parts, concavity and endpoint minimization, degree-list incidence/leaf/excess relation, per-vertex edge assignment and total charge, both core inequalities and the integer case dichotomy giving the normalized odd bound. Lean 4.36.0-rc2, strict local --error=hasSorry -DwarningAsError=true, exit 0. Every named declaration uses only propext, Classical.choice and/or Quot.sound. The rational degree list formalization takes the graph incidence relations and R' lower bound as explicit premises; graph transformations, equality proof, and real-power passage are rigorous prose, not full graph-level Lean certification. Exact finite check on connected NetworkX graph atlas: 5,764 Fraction prefix comparisons passed (diagnostic, not the proof).

The exact maximum settles the stronger negative-exponent diameter question for all n,D and a<=-1 and resolves A134's complete clipped-prefix conjecture. The original source P3 has nonnegative integer exponents, so do not promote an original count from this theorem alone. Request two independent mathematical reviewers, then separately assess external priority for this companion.
