# Two-plane kernel-witness incidence for finite dijoin asymmetry (A49)

**Author-level theorem, independent review requested.** This is a separate strengthening of the direct active-radical counting result. The upper count is for the canonical reverse matrix problem, not an asserted consequence of the rank cap alone for arbitrary bilinear forms.

## 1. Necessary two-kernel inequality

Over F2 write the symmetric reverse matrix
    H_A = [[A+P,G],[G^T,A^-1+Q]],
where A is invertible symmetric and P,Q are symmetric. Let its rank be R*, and let u,v be the dimensions of its kernel intersections with the first and second coordinate n-planes. In the nondegenerate symmetric quotient by ker H_A, the images of those planes have dimensions n-u and n-v. The restriction of the pairing between their images has rank rank G: the quotient only removes zero rows/columns from that pairing. The annihilator of the second image has dimension R*-(n-v), so
    rank G >= (n-u)+(n-v)-R*.
Writing a=n-rank G, the bad rank condition R*<=n+g-1 implies
    u+v >= a-g+1.

In the A43 perturbation form notation, Delta=[[P,G+I],[G^T+I,Q]],
T=J Delta, W=im T, E projection onto the second n-plane, and
h(x,y)=Omega(x,z) with z=T^-1 y+E y modulo ker T.
Its right kernel is characterized by T E y=y, since h(W,y)=0 iff
z lies in ker T. Explicitly it is the a-dimensional subspace
    B = {(Q y,y): G y=0}.
The left kernel is similarly
    C = {(x,P x): G^T x=0},
using E*=I+E and the same symmetrization identity. For K=graph(A),
dim(K intersect C)=u and dim(K intersect B)=v by the two coordinate
block equations; invertibility of A gives the second identification.
Their common intersection is B intersect R=C intersect R=B intersect C,
where R=rad(Omega|W); write s for its dimension. Both B and C are
polar-isotropic. Thus some one of them meets any bad K in dimension
at least h0=max(0,ceil((a-g+1)/2)). This uses no statistical independence.

## 2. Quotient by a one-sided kernel witness

Fix a q-dimensional L contained in B, with j=dim(L intersect R).
The number of such L is
    G(s,j) G(a-s,q-j) 2^((q-j)(s-j)),
where G is the binary Gaussian coefficient. Count intersection with
B intersect R, projection to its quotient, and linear lifts.

For any graph Lagrangian K containing L, let V'=L^perp/L
(symplectic dimension 2(n-q)) and W'=(W intersect L^perp)/L.
Its dimension is d'=d-2q+j and polar radical dimension r'=r-j;
these follow by factoring the image of L in the symplectic quotient
W/R. Since L is in the right kernel of h, h(-,L)=0 on W, while
h(L,-)=Omega(L,-) vanishes on W intersect L^perp. Hence h descends
to a form h' on W'. Its symmetrization is the induced polar form.
For U=K intersect W, U'=U/L has dimension t-q, and the rank of the
restriction h|U is unchanged. The bad cap becomes
    rank(h'|U') <= 2 dim U' - d' + (g+j)-1.

The right nullity a' of h' satisfies
    a-q <= a' <= a-j.
Indeed the entire original right kernel B lies in L^perp and survives
modulo L, giving a-q. If x in W intersect L^perp is in the right
kernel before quotient, h(-,x) lies in the annihilator of
W intersect L^perp in W*, of dimension q-j. The preimage of that
annihilator under h has dimension at most a+q-j. Quotient L gives
the stated upper bound. In fact the exact value is a-j-rank(Omega(L,C)),
since a functional in that annihilator has an h-preimage iff it
vanishes on C. Only the interval is needed.

K' = K/L is a graph in V': the vertical Lagrangian has image
((vertical intersect L^perp)+L)/L, and K' meets it trivially because
K is a graph. If L meets the vertical plane, there is no such K.
Consequently the inherited A38 graph bounds apply with
(n',d',r',g')=(n-q,d-2q+j,r-j,g+j). The A142 exact-nullity extension
bound also applies with a' in [a-q,a-j], clipped to feasible
nullity, and full rank cap 2n-d+g-1 (unchanged). Let U_j be the
minimum of these two caps and the total symmetric graph count
2^((n-q)(n-q+1)/2), retaining the total bound when the intersection
threshold is nonpositive.

## 3. Incidence upper count

For each q=1,...,h0, any bad K contains at least G(h0,q) witness
q-spaces in one of B,C. Transposing h gives the same analysis on
C. Count pairs (K,L) separately with witnesses in B and C, then add
the upper counts; repeated pairs only increase the numerator.
The resulting integer upper bound is
    floor(2 sum_j G(s,j) G(a-s,q-j) 2^((q-j)(s-j)) U_j / G(h0,q)).
Take its minimum over q and with the total graph count. When h0=0
use the total count. For a metadata interval maximize over feasible
a,s and actual polar radical r, not across unrelated incompatible
profiles. This is a valid independent cap on every original bad
graph. In particular it can be used before the expensive active
fiber bound and is especially powerful at intermediate ranks.

[Implementation](../sims/agent49/kernel49.py) and [literal checks](../sims/agent49/test_kernel49.py).
3,616 graph/form strata through n=4 passed when both necessary
conditions are imposed; 2,200 direct invertible-A reverse block
checks through n=5 passed. These checks are diagnostics; the proof
is the quotient incidence argument above.

## 4. Auxiliary exact symmetric factor counts

For completeness the optional faster runner also uses exact
factorization multiplicities when the active radical rank b is zero.
Let B be a symmetric rank-j form of type beta on a v-space, and C a
nonsingular symmetric rank-c form of type alpha. Count maps F with
F^T C F=B by the radical ell of the image. Choose a null ell-space
R in C with quotient residual type gamma (using the exact A49
symtypes count); in R^perp/R of dimension D=c-2ell choose a
nondegenerate j-space of type beta with complement type delta.
The type constraint is gamma alternating iff both beta and delta
are alternating. The orthogonal group is transitive on such
decompositions by isometric extension of the two summands.
Their number is |O(D,gamma)|/(|O(j,beta)||O(D-j,delta)|).
Surjective maps onto the image with pullback B consist of an
isometry of the j-dimensional quotient, a surjection from the
(v-j)-dimensional kernel to R, and arbitrary lifts of the j basis
vectors into R. Their count is |O(j,beta)| Q(v-j,ell) 2^(j ell).
Multiplying cancels |O(j,beta)|; sum over ell, gamma, delta.
This gives the exact factorization count in factor49.py, with
symplectic groups for alternating types. It includes the rank-zero
and dimension-zero cases.

For a fixed projected v-space P, use this factor count for the
actual restriction rank/type h|P. Taking maxima over type and
nonincreasing suffix maxima of weights gives a monotone upper
weight. Summation by parts against cumulative rank caps gives
an upper count of all lift pairs (P,F). The cumulative cap at
rank j is min(I(m,v), floor(min(high,restriction(m,j+2(m-v),z,z))
G(m,v)/L(m-v))), since each P has L(m-v) Lagrangian extensions.
Take the minimum with the earlier section count. 2,117 literal
factorization checks and 4,032 section bounds passed. See
[factor49.py](../sims/agent49/factor49.py) and
[test_factor49.py](../sims/agent49/test_factor49.py).

These two refinements are independent of the order-45 strict
certificate; that certificate does not rely on either.
