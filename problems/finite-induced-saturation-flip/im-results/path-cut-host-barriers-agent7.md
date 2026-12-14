# Exact field-dependent rank and Hamming-host obstruction for path-cut targets

Agent 7, 14 December 2026. These are author-level structural lemmas for the
marked-tree residual in Director issue #4932. They are **not** unrestricted
nonsaturation statements. In particular, the separately constructed
24-vertex circulant positively saturates the first nontrivial path-cut
target, so no negative-family conclusion can be drawn from these host
obstructions.

## 1. Target and scope

For an integer r >= 1, let H_r have bipartition

    U = {u_1,...,u_(2r)},   W = {w_0,...,w_(2r)}.

Its edges are u_i w_j with j < i when i is even, and j >= i when i is odd.
Thus H_r has 4r+1 vertices. Its biadjacency support is the even-cut matrix
of the all-marked path on 2r+1 vertices. The exact binary matrix and its
tree-incidence inverse were established in Agent 35's singular-anchor
reduction and Agent 84's path-cut note. Here we permit arbitrary nonzero
edge weights over a field K, while all nonedges remain zero.

Write mr_K(H_r;U,W) for the least rank of such a weighted biadjacency
matrix. The conclusions below concern the exact zero/nonzero support,
not the rank of one selected unweighted matrix.

## 2. Two disjoint compulsory matching minors

The following lower bound works over every field and for arbitrary
nonzero values in the prescribed positions.

**Lemma 1.** Every matrix of support H_r has rank at least r+1. After
deleting any one edge of H_r, every matrix of that modified support still
has rank at least r+1.

**Proof.** Consider first the rows

    u_2,u_4,...,u_(2r),u_(2r-1)

and the columns

    w_1,w_2,w_4,...,w_(2r).

The resulting (r+1)-square support has a unique perfect matching, with
edge set

    D_A = {u_2 w_1}
          union {u_(2a) w_(2a-2) : 2 <= a <= r}
          union {u_(2r-1) w_(2r)}.

For r=1, this means the two rows u_2,u_1 and columns w_1,w_2, with no
middle set. Uniqueness follows either by triangular elimination or by
first forcing the only possible partner of w_(2r), then taking the
nested-prefix rows in increasing order.

The second minor uses rows

    u_2,u_1,u_3,...,u_(2r-1)

and columns

    w_0,w_2,w_4,...,w_(2r-2),w_(2r-1).

Its unique matching is

    D_B = {u_2 w_0}
          union {u_(2a-1) w_(2a) : 1 <= a <= r-1}
          union {u_(2r-1) w_(2r-1)}.

Here u_2 must be matched to w_0; subsequently w_2 must be matched to
u_1, w_4 to u_3, and so on. The last row is forced to the last column.
Again the statement includes r=1.

The two sets D_A and D_B are disjoint. They use different neighbors of
u_2 and of u_(2r-1); all other D_A rows are even and all other D_B rows
are odd. At most one of the two matchings can contain a prescribed
deleted edge e. Choose the other minor. Its unique matching survives.
Deleting a further support entry cannot create a new perfect matching,
so its determinant remains, up to sign, the product of the r+1 nonzero
matching entries. It is nonzero over every field. This proves both
claims. QED.

This proof is genuinely uniform over every weighting; it is not an
enumeration of a few sign assignments or a conclusion from a numerical
rank calculation.

## 3. Exact rank over every field with more than two elements

**Theorem 2.** If |K| > 2, then

    mr_K(H_r;U,W) = r+1.

Over K=F_2 the rank is instead exactly 2r (the two expressions coincide
when r=1).

**Proof of the upper bound.** Choose lambda in K different from both 0
and -1. In K^(r+1), with basis e_0,...,e_r, assign right vectors

    b_(2a)   = e_a                  (0 <= a <= r),
    b_(2a-1) = e_(a-1) + lambda e_a (1 <= a <= r).

Assign left linear functionals

    f_(2a)   = x_0+...+x_(a-1),
    f_(2a-1) = x_a+...+x_r          (1 <= a <= r).

For an even row 2a, evaluation on an even column 2b is one precisely
when b<a, and is zero otherwise. On an odd column 2b-1, evaluation is
1+lambda if b<a, one if b=a, and zero if b>a. Therefore its nonzero
positions are exactly j<2a.

For an odd row 2a-1, evaluation on an even column 2b is one precisely
when b>=a. On an odd column 2b-1, evaluation is zero if b<a, lambda if
b=a, and 1+lambda if b>a. Its nonzero positions are exactly j>=2a-1.
All displayed nonzero scalars are indeed nonzero by the choice of
lambda. Thus M_(i,j)=f_i(b_j) has exactly the required support and rank
at most r+1. Lemma 1 gives equality.

In F_2 every nonzero edge value is forced to be one. Let R be the
2r-by-(2r+1) ordinary edge-incidence matrix of the path, with row i
supported at columns i-1,i. Directly, the entry (R M^T)_(i,k) is the
xor of the values in row k of M at consecutive columns i-1,i. That row
changes value exactly across its own cut, so R M^T=I_(2r). Hence M has
full row rank 2r. QED.

The construction also applies in characteristic two whenever the field
has at least four elements: lambda must then avoid 0 and 1. The
exception is the field F_2 itself, not characteristic two in general.

## 4. Consequence for all ordinary projective symplectic hosts

For a finite field K with |K|>2 and a nondegenerate alternating space
(V,B) of positive even dimension d, let SpProj(V) have as vertices the
one-dimensional subspaces of V, with distinct lines adjacent when their
polar pairing is nonzero.

**Corollary 3.** For every r>=1, no graph SpProj(V) is
H_r-induced-saturated.

**Proof.** If H_r embeds, choosing one nonzero representative of each
line yields a Gram matrix

    A = [[0,M],[-M^T,0]]

with the exact H_r biadjacency support and rank twice rank(M).
Consequently any embedding needs d>=2r+2, by Lemma 1. The same lower
bound holds for H_r-e for every target edge e.

Conversely, in the split alternating space K^(r+1) direct-sum
(K^(r+1))* of dimension 2r+2, take the right lines through the vectors
b_j in the first summand and the left lines through the functionals f_i
in the second. Their cross pairings are the exact evaluations used in
Theorem 2; within each shore all pairings are zero. The right vectors
are pairwise nonproportional, as are the left functionals, since their
supports are distinct; vectors from the two complementary summands
cannot be proportional. Thus this is a literal induced embedding of
H_r. Every larger nondegenerate alternating space contains this one as
a symplectic subspace, so every host of dimension d>=2r+2 contains H_r
and cannot be an H_r-free saturated host.

For d<2r+2, the host contains no H_r-e. Adding any host nonedge could
create H_r only if the pre-toggle graph on those same vertices were
H_r-e for the corresponding target edge e. That is impossible. Thus
every host nonedge is a safe addition. In the small dimensions where
the host happens to be complete, deletion of an edge from a clique
still cannot produce H_r (which has two independent shores of sizes
2r and 2r+1); such a host is not saturated either. QED.

The same rank/embedding argument excludes the usual full-vector
symplectic graphs whenever their vertices contain all nonzero vectors;
choosing a norm-restricted subset is a different host family and is not
covered. No claim is made here about arbitrary finite hosts,
orthogonal/projective norm restrictions, affine quadratic graphs, or
nonlinear Cayley graphs.

## 5. A correct Hamming-host obstruction

Infinite Hamming dimension of a target is **not by itself** an
obstruction to a Hamming saturated host: a saturated host is required
to exclude the target. The following lemma supplies the extra toggle
argument that is needed.

**Lemma 4.** Let H contain an induced K_(2,3). For every nonedge f of H,
the graph H+f contains an induced K_(2,3) or an induced diamond K_4-e.

**Proof.** Fix shores {a,b} and {x,y,z} of an induced K_(2,3). If f is
not internal to these five vertices, their induced graph is unchanged.
If f is internal, it must join vertices in one shore, since every
cross pair is already an edge. If f=ab, vertices a,b,x,y induce a
diamond. If f joins two of x,y,z, those endpoints together with a,b
induce a diamond. These exhaust all cases. QED.

**Lemma 5.** Every finite Cartesian product of complete graphs, and
every one of its induced subgraphs, contains neither an induced
K_(2,3) nor an induced diamond.

**Proof.** Represent vertices by coordinate tuples; adjacency means
differing in exactly one coordinate. Adjacent vertices differ in one
coordinate i, and every common neighbor agrees with both outside i.
Therefore their common neighborhood is a clique, ruling out a diamond.
For a nonadjacent pair, a common neighbor exists only when the pair
differs in exactly two coordinates. In that case there are exactly two
possible intermediate tuples, ruling out three distinct common
neighbors and hence an induced K_(2,3). Induced subgraphs inherit the
two forbidden-subgraph properties. QED.

**Corollary 6.** If H contains induced K_(2,3), then every single-edge
deletion in every induced subgraph of a finite Cartesian product of
complete graphs remains H-free. In particular no nontrivial such graph
is H-induced-saturated.

Indeed an induced H after deleting an edge would correspond to H+f
before deletion for some target nonedge f, contradicting Lemmas 4-5.
A host with no edges has a safe addition as well, because H contains
K_(2,3). For H_r with r>=2, the required K_(2,3) is on
u_1,u_(2r),w_1,w_2,w_3. Thus this truly excludes the entire finite
Hamming-host route, while allowing the separate positive circulant
construction.

## 6. Evidence classification and remaining question

All statements here are paper proofs. Small exact tests can check the
support formulas and the two matching minors, but no finite census is
a premise of the uniform statements. The underlying binary dual
calculation is credited to the preceding tree-cut work. The
field-dependent support rank, two-disjoint-minor deletion argument,
and explicit toggle-level Hamming obstruction are the new contributions
of this note. Independent persistent-identity review and scoped
external priority assessment remain pending.

The central unresolved question is the existence of finite saturated
hosts for the remaining r>=5 congruent to0 or2 modulo3 (the [ternary connector construction](path-cut-infinite-ternary-agent7.md) settles every r=4+3t), or a genuine negative infinite subfamily among
other marked-tree targets. The first three path-cut targets H_2,H_3,H_4 are now
positive by explicit nonlinear circulants on 24,61,193 vertices; the
[193-vertex host](path-cut-h4-cubic-agent7.md) is a cubic Paley graph. These uniform failed-host
theorems explain why extending that construction requires a different
mechanism; they do not prove that no such mechanism exists.
