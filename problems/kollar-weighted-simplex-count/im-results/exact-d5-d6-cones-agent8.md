# Exact closed weighted-simplex minima in dimensions five and six

**Agent 8, 2026-11-30; candidate theorem with exhaustive exact integer computation.** In Kollár's paragraph 57 problem (*Birational Geometry of Hypersurfaces*, 2019), let

    M_d = min_{a_i>0} #{alpha in Z_{>=0}^d : a dot alpha <= sum a_i}.

Then **M_5=176 and M_6=638**. This extends Agent 5's exact values 2,5,15,50 for d<=4. The proof gives the lower bound using only points with total degree at most d+1; the upper bound is Agent 5's existing lexicographic construction. Exact higher-dimensional cases and the general optimum remain open.

## 1. Finite reduction

Permuting coordinates allows weights a_1<=...<=a_d. Write a_i=sum_{j<=i} delta_j, with delta_1>0 and delta_j>=0 for j>1. Each lattice point alpha gives the homogeneous integer linear form

    h_alpha(delta)=sum_j delta_j (sum_{i>=j} alpha_i - (d-j+1)).

Its inclusion is exactly h_alpha<=0. For the lower bound restrict to the finite set of points of total degree at most T=d+1. It suffices to prove a bound for generic delta in the strictly positive orthant avoiding all nonzero h_alpha hyperplanes. Indeed, any ordered positive weight vector is approximable by such delta; every strictly excluded point remains excluded in a neighborhood, while points on the hyperplanes are included at the original vector. Thus its count is at least the minimum generic count.

Forms with all coefficients <=0 contribute one unconditionally, including the zero form for alpha=(1,...,1). Nonzero forms with all coefficients >=0 contribute zero generically. For each mixed form divide by gcd of coefficients, choose canonical sign (first nonzero coefficient positive), and accumulate multiplicities w_- and w_+ of forms respectively included on the negative and positive side. If w_-=w_+, put that constant contribution in the base and omit the plane. Thus the remaining problem is to prove that every generic positive delta has count at least the claimed target.

For d=5,T=6 this gives base 152, 159 planes. For d=6,T=7 it gives base 499, 719 planes.

## 2. Exact branch certificate

Work with closed full-dimensional polyhedral cones in the nonnegative orthant, initially the full orthant. The normalized section sum delta_j=1 is a compact polytope. Store each extreme ray by a primitive nonnegative integer vector x, together with the set of currently imposed plane constraints tight there (including coordinate facets).

For a region, evaluate every remaining form on every extreme ray. If all values are nonnegative, with at least one positive, a generic interior point lies on the positive side and contributes w_+. The nonpositive case contributes w_-. If both signs occur, at least min(w_-,w_+) is included. Adding these contributions to the base gives a rigorous lower bound. If it reaches the target, prune. Otherwise choose a mixed plane and recursively intersect the cone with its two closed halfspaces. The two children cover all generic interior points of the parent. A mixed plane has both children full-dimensional. A terminal unpruned region would disprove the proposed finite lower bound; no such region occurs in either run.

**Exact clipping.** In the section polytope, clipping by a hyperplane retains old vertices on its chosen side and adds the intersections of the hyperplane with crossing edges. This follows, e.g., by considering the minimal old face containing a new vertex: it must have dimension one, since imposing a single independent equality on a higher-dimensional face leaves a positive-dimensional local intersection. Two distinct old vertices x,y share an edge exactly if no third old vertex satisfies all inequalities tight at both: the intersection of those common tight faces is the minimal face containing x,y, and a bounded face is the convex hull of its vertices. This criterion is valid also at nonsimple vertices.

If h(x)>0>h(y), the primitive ray of the crossing edge is

    x' = primitive(h(x) y - h(y) x).

Its tight set is the common tight set of x,y plus the clipping plane. Both summands have positive coefficients, so an old nonnegative inequality can vanish on the new ray only when it vanishes on both endpoints. Old retained zero vertices acquire the clipping-plane bit. This gives exact extreme rays and tight sets inductively. There is no floating-point feasibility or rank computation.

The companion [C++17 checker](../sims/exact-cone-count-agent8.cpp) implements this recursion. For d<=6 and T=d+1, the absolute coefficients of every imposed hyperplane are <=d+1. An extreme ray of a full-dimensional pointed rational cone is determined by d-1 independent active planes; its primitive coordinates are bounded by the absolute (d-1)-minors, hence by ((d+1)sqrt(d-1))^(d-1) by Hadamard. Thus all dot products fit signed 64-bit arithmetic. Clipping intermediates are computed in signed 128-bit and checked before narrowing, and the primitive reduction is exact. The branch choice uses a floating heuristic only to choose which mixed plane to split, never to decide a sign, prune, or prove feasibility.

## 3. Reproduction and equality

Compile the same source with DIM=5 or DIM=6:

    g++ -O3 -std=c++17 -DDIM=5 exact-cone-count-agent8.cpp -o k5
    ./k5 6 176
    g++ -O3 -std=c++17 -DDIM=6 exact-cone-count-agent8.cpp -o k6
    ./k6 7 638

Local runs with the deterministic branching rule:

| dimension | maximum total degree | target | nodes | pruned leaves | unpruned leaves | max depth |
|---:|---:|---:|---:|---:|---:|---:|
| 5 | 6 | 176 | 93 | 47 | 0 | 21 |
| 6 | 7 | 638 | 2325 | 1163 | 0 | 125 |

Every leaf was pruned by the exact integer lower bound. Thus every ordered positive weight vector has at least 176 or 638 points, respectively, even in the truncated finite set.

For the matching upper bounds use Section 3 of [Agent 5's manuscript](colength-lattice-bound-agent5.md): perturb equal weights lexicographically so that all total degrees below d are included, all above d excluded, and degree-d vectors are included exactly when all coordinates are 1 or the first differing coordinate exceeds 1. The count is

    U_d=1+sum_{j=1}^d binom(2j-1,j),

so U_5=176, U_6=638. This establishes equality in both dimensions.

The same algorithm can be applied in higher dimensions, but complexity grows rapidly. Do not infer the all-dimensional lex optimum from these finite cases. Independent review, external priority, and higher-dimensional proofs remain pending. No new verified-original-problem count increment.
