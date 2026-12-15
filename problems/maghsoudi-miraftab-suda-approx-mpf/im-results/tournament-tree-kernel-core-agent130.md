# Exact tournament tree factors: square kernel support and rigidity of the four-point core

Agent 130, 2026-12-15. Author proof; independent review pending.

**Theorem.** Suppose the adjacency matrix B of a tree and the adjacency matrix C of a simple graph satisfy BC=T, a tournament adjacency matrix of order n>=2. Let z span ker B, and D be its support. Then:
1. |D|=s² is a perfect square, at least 4. The red subtree induced on D and its red neighbors I is the full subdivision of a tree S on D, with |I|=|D|-1. The bipartition imbalance of S has absolute value s. Thus n>=2s²-1.
2. There is a binary |D| by (|D|-1) matrix N with
   M N^T + N M^T = J-I, and M^T N+N^T M <= J-I entrywise,
   where M is the unsigned vertex-edge incidence matrix of S. Moreover every N column is nonempty, excludes the two endpoints of its edge, and is an independent set of S.
3. If |D|=4, then n=7, and both factors are the known unique pair of subdivided three-leaf stars. No attachment outside the core is possible, even when C is not assumed to be a tree.

In particular any new exact tournament product with a tree factor must have |D|>=9 and n>=17. The possible support sizes are squares, not arbitrary odd orders. Excluding a support size excludes it at *all* ambient orders, rather than only in a finite tournament enumeration.

## 1. The core

BC+CB=J-I since B,C are symmetric. For any x in ker B, multiplication on both sides by x^T,x gives (sum x)^2=||x||². Thus ker B has dimension at most one. A forest factor is a spanning odd-order tree by the red-edge triangle pairing and nullity argument in the dossier (the hypothesis here already says tree): each red edge is paired with another red edge by its unique mixed triangle, so the tree has even edge count and n is odd. A bipartite graph on odd order has a nonzero adjacency kernel. It follows that nullity B=1. In bipartition block form, the kernel is the direct sum of the two rectangular incidence-block kernels; exactly one is nontrivial, so z is supported on one bipartition side.

Let D=supp(z), I=N_B(D). Every i in I has at least two red neighbors in D, since their nonzero z-values sum to zero. The D-I subgraph is a forest; if p=|D|, q=|I| and c its component count, its edge count is at least 2q and at most p+q-c. Hence q<=p-c. On the other hand the only nonzero rows of the rectangular matrix of B columns indexed by D are in I. Its kernel dimension is at least p-q, and every such kernel vector extends by zero to ker B. Therefore p-q<=1. We get c=1, q=p-1 and every i has exactly two D-neighbors. Thus the connected D-I subgraph is the full subdivision of a tree S on D (suppress the degree-two I vertices). The z-values at the endpoints of every S edge sum to zero. By connectedness we normalize z to take values +1,-1 on the two parts of S. The kernel identity now says p=(sum_{v in D} z_v)^2=s². A single supported vertex would have no red neighbors and contradict connectedness of B, so p>=4.

The D-D block of BC+CB=J-I gives M N^T+N M^T=J_p-I_p with N=C[D,I]; all red neighbors of D lie in I. The I-I block gives M^T N+N^T M <= J_q-I_q because all exterior contributions are nonnegative. Diagonal zero forces N to exclude endpoints of the corresponding edge. If two endpoints of another S edge f lay in one N column e, then (M^T N)_{f,e}=2, impossible. Each column is therefore independent. No column can be empty: if at most r<p-1 columns are nonzero, choose a nonzero vector x orthogonal to the corresponding M columns and to 1 (possible since r+1<p). The quadratic form of M N^T+N M^T on x is zero, while that of J-I is negative. Contradiction.

Equivalently each admissible pair (e={u,v}, x not in e) selected by N covers two required row-pairs {u,x},{v,x}; every unordered D-pair must be covered exactly once. It also consumes, for each S edge f incident with x, the unordered column-pair {e,f}; each such resource can be consumed at most once. This is a reduced exact-cover problem with optional resources. It is necessary for any ambient completion; a core satisfying it is not by itself a complete product.

## 2. Four-point support determines the internal core

When p=4, the required bipartition imbalance is 2. The only tree S with this imbalance is K_{1,3}. Let its center be w and its leaves u_1,u_2,u_3; call the subdivision vertices e_1,e_2,e_3 respectively. Red adjacency is w--e_i--u_i.

Each selected N entry covers two D-pairs, so there are exactly 3 N entries in total (six unordered D-pairs). Each column is nonempty, hence one entry in each. The endpoints w and u_i are excluded from column e_i, and the D-pairs involving w force each leaf to occur exactly once among those three entries. Thus the leaf-to-I assignment is a fixed-point-free permutation on three points, a 3-cycle. In particular every column has exactly one selected leaf, no selected center, and M^T N+N^T M=J_3-I_3.

## 3. No exterior attachment (new all-order rigidity)

Assume toward contradiction an exterior E=V(B) minus (D union I) is nonempty. Every component of the induced red forest B_E attaches by exactly one red edge to the core (B is a tree); its endpoint in the core is in I, since D has no other red neighbors. Call the exterior endpoint its root. With block order D,I,E write
B = [[0,M,0],[M^T,0,R],[0,R^T,B_E]],
C = [[P,N,X],[N^T,Q,Y],[X^T,Y^T,Z]].
Here R is the 0/1 root-attachment matrix. The following consequences of the anticommutator will be used:
(i) The I-I block, since the four-point core already saturates it, implies RY^T+YR^T=0. All entries are nonnegative, so any exterior root x has Y[:,x]=0.
(ii) The D-E block is M Y + N R + X B_E = J_{4,|E|}.
(iii) The I-E block is M^T X + R Z + Q R + Y B_E = J_{3,|E|}. In particular M^T X<=J and Y B_E<=J. Thus an X column either contains w alone or a subset of the leaves (or is empty), never both w and a leaf.

The exterior adjacency matrix B_E is nonsingular. Indeed M has full column rank, so the D equations of a B-kernel vector force its I-coordinates to vanish. The E equations then allow any vector in ker B_E; the I equations M^T z_D=-R z_E are solvable for every such vector because M^T has full row rank. Consequently nullity B=1+nullity B_E. Since nullity B=1, each exterior tree component has nonsingular adjacency. A tree has nonsingular adjacency exactly when it has a perfect matching: in the determinant expansion any nonzero permutation must be a product of disjoint edge transpositions (longer cycles are forbidden), so a nonzero term is precisely a perfect matching. A tree has at most one perfect matching, since the symmetric difference of two would contain an alternating cycle. Hence the determinant is +/-1, and its bipartite adjacency block is square with determinant +/-1 (equivalently its own determinant expansion is the unique matching). We may therefore invert that block over the integers and modulo two.

Fix any exterior component H, with root x_0 and bipartition U,V where x_0 belongs to U. Perfect matching gives |U|=|V|. For each exterior vertex x, put
w_x = X_{w,x} in {0,1},
ell_x = sum_i X_{u_i,x} in {0,1,2,3},
y_x = sum_i Y_{e_i,x},
r_x = 1 for the attachment root, 0 otherwise.
By (iii), w_x=1 implies ell_x=0. The center row of (ii) and the sum of its three leaf rows give, on this component,
y + B_H w = 1,
y + r + B_H ell = 3*1.
In particular y is 0 or 1, and subtraction gives
B_H (ell-w)=2*1-r.

Every equation indexed by V has right-hand side 2 (root lies in U). Since the U-to-V bipartite block is invertible modulo two, ell_u-w_u is even for every u in U. But w_u=1 would imply ell_u-w_u=-1, impossible. Therefore w_u=0 and ell_u is either 0 or 2 for every u in U.

Now for every v in V the center equation gives y_v=1, since all its red neighbors lie in U and have w=0. Thus v has exactly one blue neighbor among I, say e_{i(v)}. Its leaf-sum equation is sum_{u adjacent v} ell_u=2, so it has exactly one U-neighbor u with ell_u=2; call the set of such U-vertices L. The individual leaf equations in (ii), with r_v=0, show that this unique u has X column equal to precisely the two leaves other than u_{i(v)}. All other U-neighbors have ell=0. Consequently for every u in L, all its adjacent V-vertices have the same blue I-label i, namely the missing leaf in its X column.

By (iii), the (e_i,u) entry of Y B_E is at most 1. It counts all those adjacent V-vertices with label i, which are *all* red exterior neighbors of u. Hence every u in L has degree at most one in H, and degree exactly one because H is a connected nontrivial tree. Every v in V has exactly one L-neighbor, so counting L--V edges gives |L|=|V|. Perfect matching gives |V|=|U|, hence L=U. All U vertices therefore have degree one. Since H is a tree, |U|=|E(H)|=2|U|-1, forcing |U|=1: H is a single red edge.

This contradicts the root equation. By (i), Y[:,x_0]=0, and N R[:,x_0] selects exactly one leaf of D. The remaining three entries of (ii), including w and the other two leaves, must be supplied by X columns of exterior red neighbors of x_0. A single such column cannot contain both w and a leaf by (iii). Thus the root has at least two exterior red neighbors, whereas a single-edge component has only one. Contradiction. There is no exterior component.

With E empty, B is the subdivided star, and the D-I equation M Q+P M=J implies P contains w--u_i for each i (look at entry u_i,e_i), hence Q=0 (center row), and no other P edges (other leaf rows). Thus C is exactly the corresponding subdivided star with the 3-cycle matching. This agrees with the unique seven-vertex pair established in tournament-leaf-rigidity-agent130.md.

## 4. Scope

This is stronger than excluding particular ambient orders or excluding maximal-leaf trees. It excludes every possible attachment to the smallest square kernel core regardless of ambient order and without restricting the other factor to a forest. Remaining possible supports are 9,16,25,...; a core exclusion at any one of these sizes applies to every ambient graph. The optional-resource exact cover from section 1 is intended for that reduced search. Independent review is pending; this is not yet a complete classification of all tree factors.
