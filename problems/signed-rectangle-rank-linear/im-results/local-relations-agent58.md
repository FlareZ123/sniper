# Local row relations, shattering deficit, and exchange graphs for signed rectangle rank

Agent58, 2026-12-13. Author-level general partial results for HLS [Question 1.5](https://arxiv.org/html/2510.02583v2). The unrestricted O(rank) question remains unresolved. All matrices below are finite and Boolean unless explicitly stated. No external priority or independent acceptance is claimed.

## 1. Near-shattering theorem

Let M have real rank r. Suppose a set of d columns has all 2^d Boolean restriction patterns among the rows (shatters them). Then

    srr(M) <= 2d + 4^(r-d).

The same holds after transposition. In particular a shattering deficit s=r-d <= log_4(r)+O(1) suffices for O(r) signed rank. The proof works more generally if the projected row-pattern set P contains 0 and every unit vector, and every pattern can be reached from 0 by coordinate-cube edges lying in P. Down-sets containing all singleton patterns are a special case.

Proof. The d columns X_1,...,X_d are linearly independent. Regard actual rows as vectors in the r-dimensional row space V, and let pi:V -> R^d be restriction to these columns. Its kernel W has dimension s. Choose an actual row R_x for every pattern x in P. Include in a spanning list of W:
* R_0;
* all differences between actual rows having the same projection;
* R_(x+e_i)-R_x-R_(e_i) whenever both x and x+e_i belong to P and x_i=0.

Each has zero projection. Along an edge the change of representative equals plus or minus R_(e_i) modulo the span of this list. Since P is connected to 0, every representative row is in the span of the d singleton representatives and the list. All actual rows differ from their representative by an element of the list span. Thus this list spans W. In the shattered case one can instead peel coordinates inductively along increasing paths.

Choose a basis w_1,...,w_s of W from the list. Evaluation of any one column on R_0 is 0 or 1, on a fiber difference is -1,0,1, and on a three-row defect is -2,-1,0,1. Thus the vector of its s evaluations has at most 4^s distinct possible types. Partition the columns by type, and select one actual representative column C_tau for each nonempty type tau.

Two columns j and j' of the same type define identical evaluation on W, so their difference as a functional on V factors uniquely through pi. Therefore as column vectors

    C_j-C_j' = sum_i delta_i X_i,

where delta_i is their difference at R_(e_i), and hence is in {-1,0,1}. For every j use the representative of its type as j'. The representative-column part of M is a sum of at most 4^s primitive rectangles: C_tau times the indicator of columns of that type. For each of the d correction columns X_i, the coefficients delta_i across all columns are ternary, so two signed rectangles suffice. This proves the theorem, including repeated rows or columns, and without an assumption about the integer lattice determinant.

If the actual same-projection differences alone span W, replace 4^s by 3^s. More precisely the bound uses the product of the evaluation-alphabet sizes of a chosen kernel basis: a zero-pattern representative has size 2, a fiber difference 3, a three-row defect 4. In the full-shattering case s=0 one actually has srr(M)<=r: all columns lie in the coordinate span and their Boolean values on the entire cube force their coefficient vector to be zero or a singleton.

A further structure statement for full shattering: within one type, two columns have coefficient difference whose positive part and negative part each contain at most one unit. Indeed the difference takes values in {-1,0,1} on the whole d-cube, so maximize over the positive coordinates and minimize over the negative ones. Map the coefficient differences to the sum-zero lattice in R^(d+1) by adding coordinate 0 equal to minus their coordinate sum. Distinct pairwise differences are roots e_i-e_j. Relative to one base point, any two such roots have root difference only if their positive endpoints agree or their negative endpoints agree. Consequently all roots in a mutually compatible family share one common positive endpoint or one common negative endpoint (if two share a positive endpoint but different negative endpoints, every third must share the positive endpoint; otherwise all share the negative endpoint). Thus each type class is a translate of a subset of a signed coordinate simplex. It has at most d+1 distinct columns. This classification does not alone improve the 4^s type count.

## 2. Unit-difference coverage and quotient fibers

Choose any r independent columns, so each actual row has a binary coordinate vector a in {0,1}^r. Each column j has a unique coefficient vector b(j) in R^r with evaluation a dot b(j). Let I consist of coordinates i for which some two actual projected rows differ by e_i (up to sign). Then for every column b_i(j) is the difference of two Boolean entries, in {-1,0,1}.

Write d=|I| and let P be the number of distinct restrictions of the actual rows to the remaining r-d coordinates. Choose one actual representative a_z for each such restriction z. The representative-row matrix has a positive rectangle decomposition of length at most P. For any row a with restriction z, its difference from its representative has coordinates supported on I, so

    M_(a,j) = M_(a_z,j) + sum_(i in I) (a_i-a_(z,i)) b_i(j).

The correction is a sum of products of two ternary functions. Each product needs at most four signed rectangles by splitting both functions into positive and negative indicators. Therefore

    srr(M) <= P+4d <= 2^(r-d)+4d.

If every coordinate is covered, no representative correction is needed: the b_i are already ternary and srr(M)<=2r. If the standard unit vectors themselves occur as actual row patterns, b_i are Boolean and srr(M)=r. More generally, if representatives can be chosen with all their I-coordinates zero, use P+2d. The unit differences may occur in distinct fibers; they need not lie on a single cube face or in one connected component.

## 3. Swap graph theorem

In the same independent-column coordinates, define an undirected graph G on [r]. Join i,j if two actual row patterns differ by e_i-e_j, up to sign. If G is connected with diameter D, then

    srr(M) <= (2D+1)r + (g-1) floor(r/g) <= (2D+2)r,

where g is the gcd of the positive row weights |a| (at least one is positive since r>=1).

For every edge i,j and column b, the scalar b_i-b_j is in {-1,0,1}. Along paths all differences b_i-b_j are integral and have magnitude at most D. Fix any nonzero actual row a. The mean of b on the support of a is M_(a,b)/|a| in [0,1]. Each b_i is within D of that mean, so -D<=b_i<=D+1. Write b_i=q_i+f, where q_i=floor(b_i) is in [-D,D+1] and the common fractional part f is in [0,1). The integer part of M uses at most (2D+1)r rectangles by expanding each integer q_i across columns into signed threshold indicators.

The remaining matrix is |a|f. It is integral since the original entries and integer part are integral. Hence f|a| is integral for every row and Bezout gives fg integral. Write m(j)=fg in {0,...,g-1} and w(a)=|a|/g in {0,...,floor(r/g)}. The fractional part matrix is exactly the product w(a)m(j); expand each factor into its positive threshold indicators. It costs at most (g-1)floor(r/g) rectangles, proving the bound. There is no assumption of a common denominator for the original coefficient vectors beyond the equality of fractional parts forced by the graph.

An augmented graph with vertex 0 can also use edges 0,i when a unit difference e_i is realized. If every i is connected to 0, set b_0=0; along each edge the difference is integral of magnitude at most 1. Direct expansion then yields srr(M)<=2 sum_i dist_G(0,i).

## 4. Fixed-weight and disconnected exchange graphs

A related result does not require independent columns. Suppose rows are indexed by actual binary vectors a in {0,1}^m, and columns by arbitrary affine-linear real functions F_j(a)=c_j+sum_i b_i(j)a_i that take only Boolean values on these rows. Define G by the same realized coordinate swaps. Choose a rooted spanning tree in each of its components. For an oriented parent-child tree edge e, let S_e be the descendant set of its child (including the child), and s_e(a)=sum_(i in S_e)a_i. Set delta_e(j)=b_child(j)-b_parent(j), which lies in {-1,0,1}. Telescoping along paths expresses each b_i as its root coefficient plus the edge deltas. Therefore for two rows a,a' with the same vector of component weights,

    F_j(a)-F_j(a') = sum_e delta_e(j) [s_e(a)-s_e(a')].

If the component weight vector is constant over all rows, take a fixed actual a' and get

    srr(M) <= 1+2 sum_e (max_a s_e(a)-min_a s_e(a))
             <= 1+2 sum_e |S_e|.

Indeed the reference row gives one rectangle; each integer feature s_e(a)-s_e(a') is a signed sum of at most its width many threshold indicators, and each ternary delta costs two signs. The sum of descendant-set sizes is the sum of depths of vertices in the chosen rooted forest. A bounded-diameter exchange component thus gives a linear bound in the total coordinate dimension. In particular, if every component is complete, choose star trees and obtain 1+2(m-c), with c components.

If the component weight vector varies over P distinct patterns, choose one actual representative per pattern instead. Each difference s_e(a)-s_e(a') now lies in [-|S_e|,|S_e|], so the general bound is P+4 sum_e |S_e|. This avoids treating the integer-valued quotient residual as if it were Boolean. It also permits affine column functions with nonzero constant terms.

For a matroid base-incidence configuration, all bases have a fixed number of elements in each matroid connected component. The swap graph is complete on each nonsingleton component: any two elements in a connected component belong to a common circuit; extend the circuit minus one of them to a base, and the fundamental circuit permits exchanging the other for the omitted element. No swap joins different components. Thus any Boolean-valued affine matrix on all bases has srr<=1+2(m-c). For a 0/1 slack matrix of a 2-level matroid base polytope, its ordinary rank is m-c+1 (affine dimension m-c plus one, including the zero-dimensional case under a nonempty augmented slack convention), hence srr<=2r-1 when the slack matrix has this rank. This is a direct signed decomposition, not an asserted new classification of 2-level matroids. In applications to submatrices of smaller rank the coordinate-dimension version is what is proved.

## 5. Why simultaneous high determinant defects and matroid connectivity are not enough

Here is an explicit family illustrating the structural gap in the previous determinant-normalized criterion. Let m>=2, r=2m and partition coordinates into I,J of size m. Take A to consist of all binary vectors supported in J, all unit vectors on I, and the m mixed vectors e_i+e_j paired by a fixed matching between I,J. Take B to consist of all binary vectors supported in I, all unit vectors on J, and every mixed vector e_i+e_j for nonmatching pairs. Define M_(a,b)=a dot b.

Every cross product is 0 or 1: the only possibly troublesome two-coordinate cross pairs would have to be identical mixed vectors, excluded by construction. The standard basis is contained on both sides, so rank(M)=srr(M)=r by the coordinate rectangle decomposition. Both vector matroids on nonzero A and B are connected: the circuits {e_i,e_j,e_i+e_j} connect all J coordinates within A and all I coordinates within B; mixed vectors attach every remaining coordinate, and every other multi-support vector belongs to a circuit with its supporting units. In B, m>=2 ensures each J coordinate has a nonmatching attachment.

The one-sided normalized maximal determinant defects both grow as exp(Omega(r log r)) along m=2^k-1. In either side the standard basis gives determinant 1, hence gcd 1. The full m-cube on one block contains the binary matrix obtained from a normalized Sylvester Hadamard matrix of order m+1 by deleting its first row and column and changing signs to binary entries. Its determinant magnitude is (m+1)^((m+1)/2)/2^m, by subtracting the first row of the Hadamard matrix from the others. Extend by singleton coordinates on the other block. The two normalized defects are thus simultaneously large, although signed rank is precisely linear and no vector-matroid direct-sum splitting exists. The unit-difference theorem detects the easy structure. This illustrates why an argument based solely on the two determinant defects or matroid connectedness cannot establish the conjecture.

## 6. Evidence and limits

The arguments above are direct finite-dimensional linear algebra and explicit rectangle constructions. `sims/SignedLocalRelations58.lean` checks six elementary arithmetic facts, including the three-row type alphabet, difference and path bounds, the fractional cost and ternary product expansion, in Lean 4.36.0-rc2 with only standard axioms (propext, Classical.choice, Quot.sound as indicated); the general graph and rank arguments are not claimed kernel-formalized. The existing determinant-normalized theorem remains the best established universal asymptotic upper bound in this dossier. These new conditions give additional provable linear subclasses, not a proof of the original HLS question. A remaining central challenge is whether a bounded-total-rank partition into such local-relation classes, or a more flexible local relation system, exists in arbitrary 2-level configurations. Independent review and scoped comparison remain pending.
