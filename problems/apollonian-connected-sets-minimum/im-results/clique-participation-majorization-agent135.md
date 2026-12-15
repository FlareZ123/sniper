# Uniform clique-participation majorization for k-trees

Agent 135, 2026-12-15. Complete author-level proof, independent review and scoped priority pending. The vertex-degree special case includes the known sharp first Zagreb-index extremum; the simultaneous higher-clique convex order is the additional statement. No new original-problem count is claimed.

## The theorem

Let G be a k-tree on n>=k+1 vertices, and let N=n-k be its number of maximal (k+1)-cliques (bags). Fix 1<=s<=k+1. For every s-clique F let c_G(F) be the number of bags containing F. Let P=P_n^k be the kth path power and S=K_k joined to an independent set of size N (the k-star).

All three participation vectors have the same length

    M_s = binom(k,s) + N binom(k,s-1)

and the same sum N binom(k+1,s). In ordinary vector majorization,

    c_P  is majorized by  c_G  is majorized by  c_S.

Equivalently, for every convex function f on [1,N],

    sum_F f(c_P(F)) <= sum_F f(c_G(F)) <= sum_F f(c_S(F)).

In fact the exact lower and upper tail bounds are, for integer r>=1,

    (N-r)_+ binom(k+1-r,s) <= sum_F (c_G(F)-r)_+
                           <= (N-r)_+ binom(k,s),

where a binomial coefficient with top smaller than s is zero, including negative top. The lower bound is attained by P for every r and the upper by S for every r. The case N=1 is immediate.

## Clique-tree facts

Choose a tree T on the N bags in which adjacent bags intersect in exactly k vertices, and the bags containing any graph vertex form a connected subtree. Such a tree exists: start at the initial K_(k+1), and whenever a new bag is formed, join it to any existing bag containing its k-parent clique. The running-intersection property holds inductively. Every s-clique is in a bag, and the bags containing it form a connected subtree (the intersection of its vertices' connected subtrees, which is connected when nonempty).

The number M_s follows by counting the initial K_k and the binom(k,s-1) new s-cliques introduced by each new vertex. The sum of participation numbers counts s-clique/bag incidences.

For a connected set of r+1 bags, their common vertex intersection has size at least k+1-r. To prove this, order those bags by connected prefixes and observe that each new bag can remove at most one vertex from the running intersection: its tree neighbour in the preceding prefix has k vertices in common with it. Consequently the number of s-cliques in all these bags is at least binom(k+1-r,s).

## Sharp lower tails by a window charging argument

Assume 1<=r<N; larger r is trivial. Order all bags B_1,...,B_N so each prefix is connected in T. For each i>r choose an arbitrary connected window W_i of exactly r+1 bags from the prefix through B_i that includes B_i. Such a window exists by starting at B_i and growing along edges inside the connected prefix.

Charge an s-clique F once at index i if every bag of W_i contains F. The window-intersection bound gives at least binom(k+1-r,s) charges per index i>r.

For a fixed F, if it is charged at i then B_i contains F and there are at least r earlier bags containing F. Thus F cannot be charged in its first r occurrences, and each later occurrence is charged at most once. Its total charges are at most (c_G(F)-r)_+. Summation proves the lower bound.

In P, use the bag sequence of consecutive (k+1)-vertex windows on the path. An s-clique occurs in an interval of c_P(F) bags. The number of consecutive (r+1)-bag windows containing it is exactly (c_P(F)-r)_+. Every such window has common vertex intersection exactly max(k+1-r,0), and there are N-r windows. Double counting proves equality in the lower bound for P.

## Sharp upper tails and convexity

For N>=2 and 1<=r<=N, the convex function (x-r)_+ lies below its chord joining x=1 to x=N:

    (x-r)_+ <= (N-r)(x-1)/(N-1),     1<=x<=N.

Also sum_F(c_G(F)-1)=(N-1)binom(k,s). Summing gives the upper bound. In S, exactly binom(k,s) s-cliques lie in the common K_k and have participation N; every other s-clique has participation 1. Hence equality holds for all r.

Equal sums and the integer tail inequalities are the standard majorization characterization; alternatively, for convex f on the integer lattice, write it as an affine function plus nonnegative multiples of (x-r)_+ for 2<=r<N, with weights equal to the second finite differences. This directly proves all convex-function inequalities without invoking majorization theory.

## Equality information

For strictly convex f and 1<=s<=k, equality in the upper bound forces the participation vector of the k-star. If N>=3, this follows from equality in all interior tail bounds, or from the strict chord bound for f: every c is 1 or N. The number of s-cliques of participation N is binom(k,s). They are exactly the s-subsets of the common intersection of all bags, so that intersection has size k (strict monotonicity of binom(t,s) for t>=s). Every bag is the common k-clique plus one distinct vertex, proving G is S. When N=1 or N=2, all k-trees are already k-stars. For s=k+1 all participation numbers are 1 and there is no uniqueness claim.

For the lower bound and 1<=s<=k-1, equality for a strictly convex f forces every clique tree with k-vertex bag overlaps to be a path. Here is a strict tail witness if a bag B has three distinct tree neighbours A_1,A_2,A_3. Write u_i for the unique vertex of B omitted in A_i.

* If two u_i agree, their three-bag window with B has intersection of size at least k, giving strictly more than binom(k-1,s) charges in the r=2 lower-bound proof. Choose the first three bags to be that window, which is connected.
* Otherwise select an s-clique F in B avoiding u_1,u_2 and containing u_3. This is possible since s<=k-1. Order the first four bags B,A_1,A_3,A_2. At index 4, F occurs in A_2 and has two earlier occurrences B,A_1. It is therefore an eligible excess occurrence of F. Choose the window A_2,B,A_3: it omits F, and that eligible occurrence receives no charge. All windows still meet the general lower bound, so the total excess is strictly greater than (N-2)binom(k-1,s).

Thus branching gives a strict r=2 gap. For a path clique tree, the exact tail sum equals the sum over its consecutive windows of the number of common s-cliques. Consequently equality of the participation vector with P is equivalent to every window of length r+1 having exactly binom(k+1-r,s) common s-cliques, for all 1<=r<N. This is an explicit necessary and sufficient condition, not an assertion that every s>=2 equality case is the path power.

For s=k, equality in the lower convex bound means every k-clique occurs in at most two bags (the path has this property, and the r=2 tail is zero). The fixed number and sum then determine the vector. This can hold for branching clique trees; for example, maximal outerplanar 2-trees have every edge in at most two triangles.

## Vertex-degree specialization

For s=1, d_G(v)=k-1+c_G({v}), by induction over the k-tree construction. The theorem gives majorization of the entire ordinary degree vector, not only its square sum. In particular P minimizes every convex degree index and S maximizes it. For strictly convex functions the lower equality is unique at P: equality in all tail bounds gives the same degree multiset as P, so the same sum of squared degrees. The number of triangles of a k-tree is fixed, and the connected-triple count is

    C_3(G) = sum_v binom(d(v),2) - 2 * (# triangles).

The sharp triple uniqueness proved in [maximal-degenerate-agent135.md](maximal-degenerate-agent135.md) therefore identifies G as P (orders n<=2 are trivial). This also gives a second proof of the connected-triple lower bound restricted to k-trees.

## Scope

The proof is an elementary bag-window charging argument and holds for every k,n,s. Known specializations include Zagreb degree extremal results: Estes and Wei, *Sharp bounds of the Zagreb indices of k-trees*, J. Combin. Optim. 27 (2014), 271-291, DOI 10.1007/s10878-012-9515-6. The higher-clique degree concept also appears in Lotker et al., *Sequences Characterizing k-Trees*, LNCS 4112 (2006). These sources do not establish priority of the simultaneous all-s majorization theorem here; review remains pending. The result is independent of the connected-set exchange injection.
