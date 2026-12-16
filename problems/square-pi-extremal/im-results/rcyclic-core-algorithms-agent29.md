# Fixed-cyclomatic-number SPI extrema: exact structural algorithms and eventual maximum

**Original question.** Alex–Gutman–Heidari–Rostami, DML 16 (2025), 73–79, [DOI 10.47443/dml.2025.118](https://doi.org/10.47443/dml.2025.118), Problem 4.3: determine the extrema among r-cyclic connected simple graphs of order n, for r>=3. Below are an exact parameterized determination algorithm for both extremizer sets, and a closed-form unique maximum for n>=10r²−7r+1. The minimum does not yet have a general closed-form structural classification beyond the bounded-attachment result, so this is not entered as a fully resolved original problem.

Write m=n−1+r, M=(n−1)²+1, and D(G)=mM−SPI(G), the total deficit from pendant-edge contributions.

## 1. Maximum: a uniform bounded core

The rooted 2-core reduction in [the bicyclic proof](bicyclic-maximum-agent29.md) applies unchanged to every r>=1. Every maximizer consists of a connected minimum-degree-two core H, of order t and size t−1+r, with all n−t other vertices pendant and attached at one root rho (if n=t no root choice matters). Briefly, replacing any rooted attached tree by the same number of leaves preserves the core-edge counts and strictly increases the bridge contributions unless they were all pendant. For fixed H, the squared norm of the vector of core nearer counts is a strictly convex function on combinations of the distinct single-root concentration vectors. A mixture of leaves at different roots therefore cannot attain the maximum.

Every core edge has deficit at least 2n−6: if a vertex is equidistant from its ends, the contribution is at most (n−2)²+1; if none is equidistant, each endpoint's degree at least two implies both nearer counts are at least two, and the contribution is at most (n−2)²+4.

For n>=r+3 consider F_{n,r}, the graph K_{2,r+1} with all n−r−3 leaves attached to one vertex in the part of size r+1. The two edges at the attachment root have nearer counts n−r−1,r+1, and the other 2r core edges have nearer counts n−2,2. Thus

    D(F_{n,r}) = 8rn−4r(r+5).                         (1)

If t>=3r+2, the core has at least 4r+1 edges, giving deficit at least (4r+1)(2n−6). Subtracting (1) gives at least 2n+4r²−4r−6>0 for n>=r+3 and r>=1. If n<r+3, trivially t<=n<=r+2<=3r+1. In all cases,

    every maximum core has t<=3r+1.                  (2)

Consequently the maximum and all maximizers are determined exactly for every feasible (n,r) by a finite list depending only on r: enumerate connected simple minimum-degree-two H of order <=3r+1 and size t−1+r; for each root, attach n−t leaves when t<=n, and maximize SPI. Equivalently compare quadratic deficit polynomials in n (the per-edge recipe is in the bicyclic proof). This is an FPT algorithm in r for the exact value and a compact description of all extremizers, polynomial in the bit length of n after precomputing the finite list; explicit graph output of course takes Omega(n) time. Isomorphism duplicates may be removed from that finite list.

## 2. A sharp outward count in bipartite cores

Let H be connected bipartite with minimum degree at least two, root rho, t vertices, and cyclomatic number r. Orient each edge u→v from the nearer endpoint to the farther endpoint with respect to rho. Write a_v for indegree and b_v for outdegree. For every v≠rho, a_v>=1. Let c_e be the number of core vertices nearer the farther endpoint v of edge e. All neighbors of v other than u are strictly nearer v (no triangles), and v itself counts, so c_e>=a_v+b_v.

Define S=sum_e(c_e−1). Then

    S >= sum_{v≠rho} a_v(a_v−1) + sum_{v≠rho} a_v b_v
      >= sum_{v:a_v>=2} [a_v(a_v−1)+a_v]
       = sum_{v:a_v>=2} a_v²
      >= 4 sum_{v≠rho}(a_v−1)
       = 4r.                                        (3)

For the second inequality, any vertex with a_v>=2 lies at depth at least two (layer one has only rho as possible predecessor), so all its incoming edges originate at nonroot vertices. Each contributes its source indegree, at least one, in the second sum. The last inequality uses a²−4(a−1)=(a−2)². The final equality counts m_H incoming edges and t−1 nonroot vertices.

The equality classification in (3) is exact. If S=4r, every a_v>=2 equals two. Every edge leaving a nonroot source must go into such a vertex, and its source must have indegree one, since otherwise the second inequality is strict. Thus H has only layers 0,1,2. Every layer-two vertex has indegree two, outdegree zero, and every layer-one vertex has the root as its sole predecessor and at least one layer-two neighbor. Model layer-two vertices as subdivided edges of a loopless multigraph Q on layer-one vertices.

Also c_e=deg(v) on every oriented edge. Suppose a layer-two vertex z joins layer-one vertices u,w, and a second layer-two vertex z' joins w to a vertex other than u. Then d(z,z')=2 while d(u,z')=3 (they are not adjacent, and u−rho−w−z' is a path). Thus z' is an additional vertex nearer z on edge u→z, beyond z and its other neighbor w, contradicting c_e=deg(z)=2. Interchanging u,w shows every component of Q is a bundle of parallel edges on a disjoint pair of vertices. Each bundle of k>=1 edges gives a K_{2,k+1} block in H, with rho in its size-(k+1) part. Different blocks meet only at rho. Conversely this rooted bouquet realizes equality S=4r, with sum of its k values equal to r.

## 3. Eventual closed-form maximum

For bipartite H with n−t leaves attached at rho, nearer counts on every core edge are n−c_e,c_e. Consequently

    D = 2 sum_e (c_e−1)(n−c_e−1)
      = 2nS−2 sum_e(c_e²−1).                         (4)

Because both nearer sets inside H have size at least two, c_e<=t−2; by (2), c_e+1<=3r. For n>=3r and S>=4r+1, (4) gives

    D >= 2(n−3r)(4r+1).

The difference from (1) is at least 2n−20r²+14r, strictly positive whenever n>=10r²−7r+1.

A nonbipartite H has at least one core edge whose endpoints are equidistant from rho; otherwise distance parity from rho would give a bipartition. All attached leaves are equidistant from this edge too. Its contribution is at most t², so D>=n²−2n+2−t². For r>=2 and n>=10r²−7r+1, we have n>=10r+5, and (2) gives

    D−D(F_{n,r}) >= n²−(8r+2)n−(3r+1)²+2 > 0.

For the last inequality, at n=10r+5 the lower bound is 11r²+34r+16>0 and then strictly increases.

It remains only the S=4r rooted bouquets. A K_{2,k+1} block has two core edges with c_e=k+1 and 2k edges with c_e=2. Thus in a bouquet with sizes k_i summing to r,

    D=8rn−4 sum_i k_i²−20r.

This is minimized uniquely when a single k_i=r. Hence for all r>=2 and n>=10r²−7r+1, the unique maximizer is F_{n,r}, and its index is

    (n−1+r)(n²−2n+2)−8rn+4r(r+5).

The r=1 case is already known (C4 with leaves at one vertex), and the all-order r=2 case is proved separately. The threshold is sufficient, not claimed sharp. For smaller orders the exact finite-list algorithm of Section 1 applies.

## 4. Minimum: bounded number of attached paths

Let G minimize SPI for fixed n,r>=1, and H be its 2-core. For a fixed number L_v of vertices outside H attached at core vertex v, the core-edge contributions depend only on the L_v, not on the rooted tree shapes. Each bridge with one side of size s contributes n²−2s(n−s). Within the rooted attached tree T at v of order L_v+1, the sum of s(n−s) over its bridges equals

    W(T) + (n−|T|) sum_{x in T} d_T(v,x).

Indeed each bridge counts pairs inside T separated by it and pairs with one vertex outside T. The Wiener index of a tree of fixed order is uniquely maximized by a path (classical, also follows by the leaf-block relocation argument in [cactus minimum](cactus-minimum-agent29.md)). The root transmission is at most 1+...+L_v, with equality only if there is exactly one vertex at each distance 1 through L_v, i.e. a path rooted at an end. To see the bound, sort the distances increasingly; the j-th positive distance is at most j, since a shortest path to a vertex at distance d has vertices at all smaller positive distances. Both bounds are attained simultaneously by a path rooted at its end. Since n−|T|>0 (H has other vertices), any different rooted tree is strictly suboptimal. So at most one pendant path is attached at each core vertex.

Now suppose there are positive-length paths at k different roots. For each vertex v of H define a 0/1 vector b_v indexed by oriented core edges, with coordinate 1 if v is strictly nearer the indexed endpoint and 0 otherwise. Its pairwise squared Euclidean distance obeys

    ||b_u−b_v||² <= 2|E(H)| = 2(t−1+r).             (5)

Consider two attached paths of lengths a,b at distinct roots u,v. Compare the original with two alternatives: merge the two into one path of length a+b at u, or into one at v, leaving every other path untouched. The bridge SPI in either alternative decreases by exactly

    2ab(n−a−b−1),

because sum_{s=1}^{a+b}s(n−s) − sum_{s=1}^{a}s(n−s) − sum_{s=1}^{b}s(n−s) = ab(n−a−b−1). The original core count vector is the convex combination of the two alternative vectors with respective coefficients a/(a+b), b/(a+b). Their difference is (a+b)(b_u−b_v). Thus their weighted mean core SPI exceeds the original core SPI by exactly ab||b_u−b_v||² (squared-norm variance identity).

If ||b_u−b_v||²<2(n−a−b−1), the weighted mean total SPI of the alternatives is strictly smaller, so at least one improves the minimizer, contradiction. At a minimum this inequality must therefore fail for every pair of attached paths. In particular if k>=r+3, then outside these two paths there are at least r+1 other attached vertices, so n−a−b−1>=t−1+r+1, contradicting (5). Hence

    every minimum has at most r+2 attached paths.     (6)

A useful stronger bound: for any three roots, each core edge contributes at most four to the sum of squared distances between their three pairs of b-vectors (possible local symbols are the two unit vectors or zero). Some pair therefore has squared distance <=4(t−1+r)/3. When k>=3 the remaining path mass is at least one, so n−a−b−1>=t. If t>2r−2, then 4(t−1+r)/3<2t, yielding a strict improving merge. Thus every minimum with core t>=2r−1 has at most two paths. Moreover if k>=3 no path can have length >r, since choosing a pair excluding that path would violate (5). Together with (6), if n> (2r−2)+r(r+2)=r²+4r−2, every minimum has at most two attached paths.

## 5. Exact XP algorithm for the minimum

For r>=2, suppress every maximal chain of degree-two vertices of H, recording its positive edge length. The resulting connected multigraph kernel K has minimum degree at least three, with loops counted twice, because H cannot be a cycle when r>=2. If it has b vertices and e edges, e=b−1+r and 3b<=2e, so b<=2r−2 and e<=3r−3. Enumerate all such finite multigraphs (including loops and parallel edges). Enumerate positive integer subdivision lengths at most n for their edges, rejecting nonsimple resulting graphs and those of order t>n. This covers every core, including ones with bridges connecting cyclic blocks. For each resulting H, enumerate up to r+2 distinct attachment vertices and positive lengths of the attached paths summing to n−t. The zero-path case is allowed. Calculate SPI exactly by graph distances, retaining all minimizers up to isomorphism.

By the structural proof, the candidate set contains every global minimizer; every candidate is feasible, so this determines the value and entire minimizer set without enumerating arbitrary n-vertex graphs. The subdivision enumeration costs n^(3r−3), and selecting up to r+2 roots and lengths costs at most O_r(n^(2r+3)). Thus total running time is f(r)n^(5r+O(1)), with elementary all-pairs BFS evaluation. This is XP, not FPT for the minimum. For sufficiently large n as above, the attachment enumeration reduces to at most two paths. The r=1 kernel is simply a cycle, and the cactus proof already gives its exact minimum.

## Scope

These are exact algorithms for both extrema, plus a closed-form eventual maximum and a strong bounded-path description of the minimum. They do not purport to supply a closed-form minimum for all r,n, nor the sharp threshold at which the eventual maximum takes effect. Independent review and priority assessment are pending. Do not count Problem 4.3 as a completed original question solely on the basis of these algorithms.
