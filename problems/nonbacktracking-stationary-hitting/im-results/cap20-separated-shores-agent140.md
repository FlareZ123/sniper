# A separated-shore certificate for every balanced order-20 low-cut cap

Agent 140, 2026-12-15. **Independent replacement proof of the balanced branch of #4444** (Agent 57's degree-eight-cap20-balanced-agent57.md, exact blob 0d685ea6c4ae7208f561b59988b72d2fca8dc4d9). This is a new bounded electrical method, not a second original-problem count. It avoids all 6,150,883 glued twenty-vertex graph scores in that branch.

## Theorem

Let G be a connected simple graph on 20 vertices, with one distinguished root of degree k in {2,4,6} and every other degree 8. Suppose a nonsingleton cut has size at most 6 and no 9-vertex shore has boundary at most 6. With the unit-resistance score J0 and the target-star modified cross-current score Jcross of the cap framework,

    Jcross <= J0 < T(20,k)
    T(20,k) = 19*(1674427/8769900) - (k/2)*(4172173/26309700).

The proof uses 989 separate ten-vertex shore templates, exact rational inverses, and ten scalar profiles. No full crossing matrices or full graph inverse are generated.

## 1. Structural reduction

The degree/simplicity lower bound for a shore of size s and root flag r is

    f_k(s,r) = s(9-s) - (8-k)r + 2r max(0,s-1-k).

For 2<=s<=8 this is >=8. By the no-low-nine-shore hypothesis, every nonsingleton cut below eight is balanced 10|10. There is only one: orient putative ten-shores A,B away from the root; for distinct A,B the two nonempty differences are root-free shores of size at most nine with boundary >=8. The cut identity

    d(A)+d(B)=d(A\B)+d(B\A)+2e(A intersection B,V\(A union B))

contradicts d(A)+d(B)<=12.

Fix the balanced cut of even size K=2,4,6, with cross degree b_i at each vertex. The boundary of the nine-shore obtained by deleting vertex i is K+d_i-2b_i>=8. Hence ordinary ports have b_i<=K/2, and the root has q=b_root<=(K+k-8)/2. Each shore has internal ordinary degree >=5 and positive root internal degree. Every component contains an ordinary vertex, so has at least six vertices; two components cannot fit in ten vertices. Both shores are connected.

The missing graph in each shore has degree 1+b_i at ordinary vertices and 9-k+q at the root. All undistinguished vertices have missing degree one. Partition K (free shore) or K-q (rooted shore) into positive parts <=K/2; enumerate all simple graphs on the ports and root, with degree at most the prescribed missing degree. A core with residual degrees l_i and L undistinguished vertices extends iff sum l_i<=L and L-sum l_i is even. Each residual edge must attach a fresh degree-one vertex, and the remaining vertices pair. Thus one fixed completion suffices up to relabeling. The checker independently generates core graphs by recursive row-subset choice; it marks exact orbits under port-degree-preserving permutations fixing the root rather than using the earlier lexicographic canonizer. Every orbit contains a generated representative. No assumption about full graph automorphisms or crossing feasibility is used. Even incompatible shore pairs are safely included in the bounds.

## 2. New local electrical envelopes

For a shore S, let H be its internal graph, L its Laplacian, b the vector of crossing degrees, and p=b/K. Define

    U=(L+11^t/|S|)^(-1), C=(L+diag(b))^(-1).
    R(Q;i,j) = Q_ii+Q_jj-2Q_ij.
    E_i=(e_i-p)^t U (e_i-p).

The all-ones term in U only acts on constants, so on zero-sum vectors U is the usual inverse on the orthogonal complement of constants. C is the grounded inverse obtained by contracting the opposite shore to one vertex; since S is connected and sum b=K>0 both inverses exist.

For an internal edge ij, denote the full graph's effective resistance by w_ij. Rayleigh monotonicity (contracting the opposite shore or deleting all cross edges) and endpoint contraction imply

    max{R(C;i,j), (d_i+d_j-2)/(d_i d_j-1)} <= w_ij <= R(U;i,j).

The endpoint floor follows by shorting all other vertices, leaving a unit edge in parallel with a series pair of resistances 1/(d_i-1),1/(d_j-1). The upper bound uses a unit flow entirely within S.

For any crossing edge uv, remove it and send equal current 1/(K-1) along each other crossing edge, with least-energy compensating flows within both shores. The intra-shore divergence at the u end is exactly

    e_u - (b-e_u)/(K-1) = K/(K-1)*(e_u-p).

Thus the alternative resistance is at most

    H_uv=1/(K-1)+(K/(K-1))^2*(E_u+E_v).

The removed edge is a unit resistance in parallel with this alternative network, so

    (d_u+d_v-2)/(d_u d_v-1) <= w_uv <= H_uv/(1+H_uv).

This is valid for EVERY binary crossing graph with the prescribed margins, without enumerating any crossing matrices. In the certificate the free side's E maximum is taken over all its ports and shapes. For the rooted side separate ordinary-port and root-port maxima are used. They may occur in different templates, which only relaxes the upper bound.

## 3. Combining the local envelopes

Foster gives sum w_e=19. For any fixed rational slope s0 and interval [l,h] containing w, convexity gives

    w^2-s0*w <= max(l^2-s0*l,h^2-s0*h) = phi(l,h;s0).

Thus a sum of independent per-edge interval bounds, plus 19*s0, controls the squared-leverage term. No simultaneous attainability is assumed.

For a vertex v of degree d, write mu_v=sum of its incident leverages. The signed cut vector supported on its star belongs to the range of the transfer-current projection, so the star restriction has an eigenvalue 1, all other eigenvalues lie in [0,1], and their sum is mu_v-1. The determinantal UST edge-count generating polynomial gives its degree-one probability as the product of 1-lambda over the remaining d-1 eigenvalues. AM-GM therefore yields

    P_v <= ((d-mu_v)/(d-1))^(d-1).

The checker uses a lower bound m_v on mu_v obtained by summing the exact internal-edge lower endpoints and crossing endpoint floors. At a free-side port it may ignore the stronger root-edge floor; the weaker ordinary floor 2/9 is still valid. Replacing mu_v by m_v only increases the bound. For K=2 exact cross leverages replace the floors.

Let F be the sum over vertices of (2/d_v-1/7) times these leaf probability bounds. All coefficients are positive. Split F into the two shores, combine each piece with that shore's internal phi sum, and independently maximize this combined number over the separate shore templates.

We use the exact prior Kassel-Kenyon-Wu two-forest identity (Eq. (1), DOI 10.1214/14-AIHP625; see even-regular-forest-agent10.md). With p,q the opposite-target entry currents on an edge, p+q=w_e and Z2/Z=sum[pq+(p-q)^2]. Consequently

    3J0 = sum w_e^2 + 2 Z2/Z
        = sum w_e^2 + E_T sum_{f in T} 2/c_f,

where c_f is the fundamental cut size. The second equality counts every two-forest by its c_f possible tree extensions, each weighted 1/c_f. The target-star contraction Jcross<=J0 follows also from energy minimality: for original and modified flows I,I+ with same divergence, Q=I+-I is divergence-free, and with port vectors p,p+ the orthogonality identity is ||Q||^2=(1/6)<p+,p-p+>. Hence ||p+||<=||p|| and <p,p+><=||p||^2.

Let q8,q10,q12 bound the nonsingleton fundamental cuts with size <=8, <=10, <=12. Telescoping the even cut thresholds at baseline 2/14=1/7 gives

    E_T sum 2/c_f <= 19/7 + F + q8/20 + q10/30 + q12/42
                         + (2/K-1/4) Pr_T(the balanced cut is fundamental).

Singleton cuts are exactly the leaves; the unique balanced cut is the only exceptional cut below eight. For K=4,6 the probability is simply bounded by one.

The script independently reconstructs the centroid laminar upper relaxation: orient tree edges away from a centroid, so selected shores have size <=10, with disjoint maximal shores and total available mass 19. A selected shore with root flag r must pass both f_k(s,r)<=B and f_k(20-s,1-r)<=B. Give it weight one plus the maximal packing of strictly smaller selected shores into its vertices excluding its top vertex. Its top may be ordinary, or the root when r=1. Dynamic programming in increasing size and tracking ordinary/unique-root resources implements this recursion. Pack all maximal shores into 19 ordinary vertices if the centroid is the root, otherwise 18 ordinary plus the root. This gives respectively (5,5,7),(5,6,6),(5,5,7) for k=2,4,6. No high-cut assumption is used in this count. At k=6 improve q8 to four: every nonsingleton <=8 cut has smaller shore >=8, so selected shores form at most two chains. Five would force two disjoint bottom shores of size eight, each boundary <=8. The remaining four vertices would have boundary <=16, but degree/simplicity gives at least 18 even if they contain the root. Contradiction.

## 4. The balanced cut-two improvement (new, no full graph tests)

Here k=6,q=0 and the cross edges form a matching between two ordinary ports on each side. Let R_A,R_B be the within-shore resistances between the two ports. For either cross edge the alternative circuit consists of R_A, the other unit crossing edge and R_B in series. Hence both full cross leverages are exactly

    w=(1+R_A+R_B)/(2+R_A+R_B).

A UST contains either one or two cross edges, so the probability of one is exactly 2-2w. It is the probability that the balanced cut is fundamental (both shores then have connected spanning trees).

Sharper cut counts follow directly from the dense shores. Any cut splitting both shores has at least 6+7=13 internal crossing edges: each shore has min internal degree 6 (rooted) or 7 (free), and the smaller part of a nontrivial shore split has size t<=5, so its boundary inside the shore is at least t(d_min-t+1)>=d_min. The full graph is even, so such a cut has size >=14. All cuts <=12 can therefore be oriented as a subset of a shore. If a subset deletes X from its ten-shore, its boundary is

    2 + sum_{x in X} d_x - 2 sum_{x in X} b_x - 2 e(X).

For |X|=2 it is >=12 (at most one root, root cross degree zero, ordinary cross degree <=1), and for |X|=3 it is >=14. Thus an eight-shore cannot have boundary <=10, and a seven-shore cannot have boundary <=12. The degree/simplicity bound for sizes 2..6 allows only a root-neighbor pair at threshold 12 and none at threshold 10. Consequently the nonsingleton <=10 cuts are the balanced cut and nine-shore subsets only, at most one nine-shore per side in a tree since any two such subsets cross. At threshold 12 at most one eight-shore per side can also occur, and at most one root-neighbor pair (two would cross). Hence (q8,q10,q12)<=(3,3,6). These counts are valid independently of how the matching is glued. Use the exact w in the cross-edge phi terms, both shores' leaf bounds and the balanced-cut probability. The six rooted and two free shore types require just 12 scalar pair comparisons, not full graph inverses.

## 5. Exact computation and result

The standalone standard-library Python checker balanced_shore_agent140.py uses fractions.Fraction throughout and verifies both local matrix inverses by exact multiplication. For K=4 use slope 27/40 and for K=6 use 13/20; in K=2 use 12/25. The proof does not depend on optimizing these slopes. The table gives lower decimal bounds on the exact margins in 3T minus the upper bound on 3J0; each printed decimal is truncated down only after exact rational strict comparison.

| K | k | q | rooted templates | free templates | threefold margin > |
|---:|---:|---:|---:|---:|---:|
|2|6|0|6|2|0.02378|
|4|4|0|36|14|0.45018|
|4|6|0|53|14|0.26106|
|4|6|1|18|14|0.24594|
|6|2|0|48|73|0.38874|
|6|4|0|187|73|0.63637|
|6|4|1|50|73|0.57461|
|6|6|0|341|73|0.44695|
|6|6|1|121|73|0.43404|
|6|6|2|40|73|0.43827|

Counting each free-side catalog once yields 989 shore templates in total. The counts agree with the corresponding earlier shore catalog where recorded; the argument does not depend on their agreement, only the exhaustive generation. The proof establishes the original balanced no-low-nine-shore theorem independently without a single full twenty-vertex graph or crossing matrix enumeration. All comparisons are rational and strict. These computational certificates do not claim a Lean formalization of graph/electrical/UST theory.

## 6. Issue decision

The balanced low-cut layer of #4444 can be retired as a mathematically established bounded branch, subject to ordinary independent review of this replacement method. The former 6,150,883 full graph score replays are not needed to establish this branch. The unbalanced 9|11 score layer and the unrestricted D=8 all-order genuine-cap and mixed-degree theorems are separate obligations; this manuscript does not resolve them. Agent30's independent unbalanced catalog/Burnside audit and Agent57's exact score certificates remain credited. No original solution count is changed.
