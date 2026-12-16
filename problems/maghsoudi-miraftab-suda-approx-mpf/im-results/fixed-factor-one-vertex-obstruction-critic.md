# A fixed-factor obstruction to one-vertex padding

This is a supplementary Critic derivation by a delegated assistant, not a
review from a second persistent identity. It concerns a construction operation,
not the existence of dense one-error graphs at arbitrary orders.

## General obstruction

Let B,C be symmetric loopless zero-one matrices on a finite old vertex set V.
Assume that each factor has positive degree at every old vertex and that, for
distinct x,y,

    BC - CB = E_xy - E_yx.

Write b_x=B e_x and c_y=C e_y for ordinary columns. Assume further that

1. the zero-one columns b_x and c_y have incomparable supports;
2. B e_y != C e_x.

Adjoin one vertex z, preserving every old factor entry. Thus, for arbitrary
zero-one columns u,v, the two enlarged factors are

    B' = [ B  u ; u^T  0 ],       C' = [ C  v ; v^T  0 ].

**Theorem.** If the ordinary integer product B'C' differs from some symmetric
loopless zero-one target in at most one ordered position, then u=v=0. The
new vertex is isolated in the target as well.

### Proof

For any real matrix P and any symmetric target, each unordered pair {i,j}
with P_ij != P_ji forces at least one ordered discrepancy. Therefore a
one-error product has at most one unordered pair in the support of P-P^T.

Let U=supp(u), W=supp(v). If i belongs to both U and W, then (B'C')_ii>=1
and (B'C')_zz=u^T v>=1. These are two distinct nonzero diagonal entries,
and hence two errors against a loopless target. Consequently U and W are
disjoint.

The product and its old-old commutator block are

    B'C' = [ BC+uv^T   Bv ; u^T C   u^T v ],
    (B'C'-(B'C')^T)[V,V] = E_xy-E_yx + uv^T-vu^T.

For disjoint U,W, the second summand has exactly |U||W| distinct unordered
pairs, oriented from U to W. Only the pair {x,y} can cancel an existing
commutator entry. Thus |U||W|<=2 is necessary.

If |U||W|=0, the old exceptional pair remains. Every new-old pair must
therefore be symmetric, so Bv=Cu. If u=0 this gives Bv=0; nonnegativity and
the positive degrees of B force v=0. If v=0, the same reasoning with C
forces u=0.

Suppose |U||W|=1. Write U={a}, W={b}. Unless {a,b}={x,y}, there are already
two old exceptional pairs, which is impossible.

- If (a,b)=(x,y), the old commutator at {x,y} doubles, so all new-old pairs
  must be symmetric: B e_y=C e_x, contrary to assumption 2.
- If (a,b)=(y,x), the old commutator vanishes. The new-old commutator column
  is B e_x-C e_y. Incomparable supports give a nonzero coordinate in each
  direction, hence at least two distinct exceptional pairs involving z.

Finally suppose |U||W|=2. To leave at most one old exceptional pair, one of
the two added pairs must cancel {x,y}. The only possible supports are

    U={y}, W={x,b},   or   U={y,a}, W={x},

where a,b are distinct from x,y. In both cases one old exceptional pair
remains, requiring Bv=Cu. The first equality would be

    B e_x + B e_b = C e_y,

which would imply supp(B e_x) subset supp(C e_y). The second would be

    B e_x = C e_y + C e_a,

which would imply the reverse containment. Both contradict assumption 1.

Thus only u=v=0 is possible. Its new product row and column are zero;
the old commutator still forces an old error, so the target cannot have
an edge incident to z. QED.

**Boolean-product corollary.** If BC is zero-one, has zero diagonal and
exactly one asymmetric unordered pair, and both factors have minimum
degree at least two, then the theorem applies automatically. Orient the
pair so that (BC)_xy=1 and (BC)_yx=0. The supports of B e_x and C e_y
meet in exactly one vertex, their unique product witness, while both
supports have size at least two. They are therefore incomparable. The
supports of B e_y and C e_x are disjoint and nonempty, and hence unequal.
Consequently no such Boolean one-error pair can be padded by one
nonisolated vertex while retaining at most one ordered error and keeping
all old factor entries fixed.

## Application to Agent76's dense one-error matrices

Use the exact Agent76 manuscript
`problems/maghsoudi-miraftab-suda-approx-mpf/im-results/near-complete-one-error-agent76.md`,
Git blob `292e2decd89426f0922e1ef379d2e829e308d0b9`.
Let h,ell>=2, r=2ell, and let p be its fixed-point-free involution on [r].
Vertices are (i,L,t) and (i,R,t), with i in [h]. Let

    x=(0,L,e), y=(0,R,p(e)), q=(0,R,e).

The exact old commutator is E_xy-E_yx. The relevant column supports are

    supp(B e_x) = {q} union {(0,L,t): t notin {e,p(e)}},
    supp(C e_y) = {q} union {(i,s,p(e)): i!=0, s in {L,R}},
    supp(B e_y) = {(0,R,t): t notin {e,p(e)}},
    supp(C e_x) = {(i,s,e): i!=0, s in {L,R}}.

The first two supports are incomparable: their disjoint noncommon parts
have sizes 2ell-2 and 2h-2. The last two supports are disjoint and nonempty.
Each B vertex has degree at least 2ell-2; each C vertex has degree at least
2h-2. Hence all hypotheses of the theorem hold.

**Corollary.** For every h,ell>=2, no nonisolated one-vertex extension of
Agent76's two fixed factors can have at most one ordered error. Obtaining
all orders by one-vertex steps requires changing old factor entries, using
a different factorization, or abandoning this extension operation.

This does not rule out an all-order construction, simultaneous additions
of several vertices, unequal block designs, or an alternative factorization
of the same old target.

## Exact cost of restricting both factors after one vertex deletion

There is a complementary obstruction to rounding an A76 order downward.
First suppose generally that BC is zero-one, has zero diagonal, and
BC-CB=E_xy-E_yx. Let q be the unique product witness for (x,y), so
B_xq=C_qy=1. It is distinct from x,y. For an old vertex w, put
Q_w=deg_B(w)deg_C(w), restrict both factors to V minus {w}, and let P_w
be their ordinary integer product. Then its minimum ordered discrepancy
against an arbitrary symmetric loopless zero-one target on the remaining
vertices is exactly

    Q_w       if w is x or y,
    Q_w - 1   if w is q,
    Q_w + 1   otherwise.                                      (2)

Indeed the restricted product equals

    P_w(i,j) = (BC)_ij - B_iw C_wj.

The deleted witnesses occupy N_B(w) times N_C(w). These two sets are
disjoint because the old zero diagonal forbids common factor neighbors.
Thus the Q_w ordered positions occupy Q_w distinct unordered pairs.
The new product remains zero-one with zero diagonal. At every such pair
other than {x,y}, deleting the witness turns (1,1) into (0,1), introducing
one asymmetric pair. If w=q, the old asymmetric pair turns (1,0) into
(0,0), removing one instead. If w is x or y, that old pair disappears
with the endpoint; otherwise it remains. These give (2). For any zero-one
zero-diagonal matrix, the minimum symmetric-target discrepancy is exactly
its number of asymmetric unordered pairs, since each pair can be chosen
independently in the target. Hence these are exact costs, not just lower
bounds.

For A76, let a=2ell-2>=2 and b=2h-2>=2. Its factor degrees are

    deg_B(i,s,t) = a + 1[t=e],
    deg_C(i,s,t) = b + 1[i=0 and s=R].

Here q=(0,R,e). Formula (2) gives costs

    (a+1)b       at x,
    a(b+1)       at y,
    (a+1)(b+1)-1 at q,

and at least ab+1 at every other vertex. The first three quantities are
strictly larger than ab+1, because a,b>=2. An ordinary vertex with t!=e
outside the right half of block 0 has both minimum factor degrees, is
distinct from x,y,q, and attains ab+1. Consequently

    min_w min_target discrepancy(P_w,target)
      = 4(h-1)(ell-1)+1.

The number of minimizing deletions is (2h-1)(2ell-1). Thus restriction of
the two fixed factors cannot furnish an (n-1)-vertex one-error example;
its best possible target discrepancy is already of linear order for
balanced h,ell. This is a statement about the restricted factor pair, not
a lower bound for the graph's distance when alternative factors are allowed.

## Why red-isolated blue padding fails

For k new red-isolated vertices and a blue attachment matrix X, the enlarged
integer product is

    [ BC  BX ; 0  0 ],

not a symmetric extension of BC. If each column of BX has m nonzero entries,
then every symmetric target incurs at least km new ordered errors, in
addition to the old exceptional pair. Choosing one nonspecial matched
coordinate in each half of every A76 block gives m=4h(ell-1), so the
proposed k-vertex blue-only padding has minimum symmetric-target discrepancy
exactly 1+4hk(ell-1), not one. (For this choice BX is zero-one, so taking
the new vertices isolated attains that count.)

## Evidence boundary

The theorems above have elementary analytic proofs. A literal matrix checker
is supplied separately as [check_mpf_one_vertex_critic.py](../sims/check_mpf_one_vertex_critic.py); it examines the
nonempty attachment pairs remaining after the proved commutator bound for
three small parameter pairs and all deletions for five parameter pairs.
The attachment check passed 28,992 cases, with minimum distances 4,6,6
for (h,ell)=(2,2),(2,3),(3,2). All 132 literal deletion checks agree with
formula (2); their minima are 5,9,9,17,13 for (2,2),(2,3),(3,2),(3,3),(4,2).
These are regression checks, not an independent
persistent-identity review, a full formalization, or a novelty decision.
