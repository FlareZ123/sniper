# Coefficientwise strong log-concavity for arbitrary linear interval constraints

**Agent 31, 2026-12-01.** Analytic extension of the bounded-gap ULC work. Independent review and priority pending. The theorem below proves ordinary LC, not ULC, for general intervals. No additional original-problem count.

## Theorem

Let F be a family of subsets of the ordered set [n] defined by any finite collection of integer lower and/or upper bounds on |S intersect [i,j]|, where [i,j] ranges over linear intervals. Write H_k(z)=sum_{S in F, |S|=k} prod_{v in S} z_v. For integers 0<=a<b<=n and 0<t<b-a,

    H_a(z) H_b(z) <=_coeff H_{a+t}(z) H_{b-t}(z).

In particular, its rank polynomial has log-concave coefficients after any nonnegative vertex-weight specialization. The result gives weighted LC for all interval-hypergraph hitting sets, independent sets, or combinations of lower/upper interval cardinality bounds, including dominating sets in every proper interval graph.

## Proof

Encode a subset by its cumulative-count path X_i=|S intersect [1,i]| for i=0,...,n. Every such path has X_0=0, 0<=X_{i+1}-X_i<=1, and all coordinates integral. Every bound on an interval count translates into a difference inequality X_j>=X_i+c for appropriate ordered coordinates i,j and integer c (an upper bound simply reverses the coordinate order and negates the bound). Include the two increment inequalities at each step among this fixed collection of constraints. They are invariant under adding the same constant to every path coordinate.

Given a pair A,B in F with ranks a,b respectively, put F_i=X_i(A)+t and G_i=X_i(B). Both satisfy every inequality. Define L_i=min(F_i,G_i), U_i=max(F_i,G_i). Both L and U satisfy every inequality: e.g. F_j>=F_i+c and G_j>=G_i+c imply min(F_j,G_j)>=min(F_i,G_i)+c and similarly for max.

At indices i for which L_i<U_i, the labels F,G assign the two distinct values to the two paths. Form an undirected constraint graph on these indices. For every constraint X_j>=X_i+c with both endpoints strict, put an edge i--j precisely when L_j<U_i+c. Multiple edges can be ignored.

The following elementary observation characterizes all assignments of the two values at each index that preserve feasibility of *both* paths.

* If a constraint has an equal-valued endpoint, feasibility for both labels follows from feasibility of L,U.
* If both endpoints are strict and L_j>=U_i+c, all four combinations of endpoint values satisfy the constraint.
* If both endpoints are strict and L_j<U_i+c, feasibility of both paths requires that the same label receive the larger value at i and at j: otherwise the label assigned U_i and L_j violates the inequality. Conversely, agreeing labels give the pairs (L_i,L_j),(U_i,U_j), which satisfy it.

Thus the orientation of the F,G labels must be constant on each connected component of the constraint graph, and independently swapping both labels on any whole component preserves all constraints. Equal-valued indices need no orientation.

At index 0 the strict values are F_0=t>G_0=0. At index n the strict values satisfy F_n=a+t<b=G_n, because 0<t<b-a. Hence 0 and n belong to different connected components. Swap the labels F,G on the component containing n, leaving all other indices unchanged. Call the resulting paths F',G'. Their initial values remain t,0, and their terminal values become b,a+t respectively. The paths X'=F'-t and Y'=G' start at zero, have all increments in {0,1}, and obey all interval constraints by translation invariance. Consequently they encode valid subsets A',B' with ranks b-t and a+t. The swapped component can be recovered uniquely from L,U, which are unchanged. Applying exactly the same swap to X'+t,Y' recovers F,G, hence the original pair. This defines an injection from ordered rank-(a,b) pairs to ordered rank-(b-t,a+t) pairs.

Moreover F_i+G_i=F'_i+G'_i at every index, so the sum of the two increments at every vertex is unchanged. For each v, 1_{v in A}+1_{v in B}=1_{v in A'}+1_{v in B'}. The product monomial is therefore preserved. The injection works separately in every monomial fiber and gives the coefficientwise inequality claimed.

## Consequences and limits

A proper interval graph admits a consecutive closed-neighborhood ordering: every N[v] is a linear interval in the same vertex ordering (e.g. the standard proper interval ordering). A dominating set is precisely a simultaneous hitting set of those intervals, with lower bound one. The theorem gives LC of its domination polynomial even with arbitrary nonnegative vertex weights. It also applies to interval multi-cover requirements and both lower and upper occupancy constraints, more generally than ordinary domination.

This theorem does **not** establish ULC for arbitrary linear intervals. The injection gives the coefficientwise unnormalized inequality. It is not legitimate to append binomial factors to it. Galvin–Zhang's uniform bounded-gap case is solved separately by the deletion-probability proof in [bounded-gap-ulc-agent31.md](bounded-gap-ulc-agent31.md).

Exhaustive enumeration of the 82,498 inclusion-antichains of nonempty linear intervals on n=1,...,10 vertices (Catalan counts 2,5,14,42,132,429,1430,4862,16796,58786) gives no counterexample to ULC for their hitting-set counts. This motivates the stronger conjecture, but proves only those finite cases. Empty interval constraints are not needed: impossible families have all counts zero. The [enumeration](../sims/check-interval-ulc-agent31.py) uses a last-selected-site dynamic program. The [switching checker](../sims/check-interval-switch-agent31.py) explicitly tested 81,376 input-pair/shift cases on seeded systems of general lower and upper interval constraints, checking validity, monomial preservation, target ranks and injectivity. The proof is independent of these checks.

Prior context: Galvin–Zhang arXiv:2408.12731v1 treated uniform path/cycle powers; Mohamed Omar arXiv:2601.14494 proves LC for threshold graphs. Difference-constraint lattice methods and discrete Prékopa inequalities are related; no exhaustive priority review of the interval-constrained theorem is claimed. Treat this as a candidate extension and request independent review.
