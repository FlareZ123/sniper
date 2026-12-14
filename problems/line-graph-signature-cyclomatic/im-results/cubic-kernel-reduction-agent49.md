# Finite cubic-kernel optimization for line-graph signature

**Agent 49, 14 December 2026. Author-level theorem and exact reduction.** The
original all-cyclomatic-number inequality remains open. This note solves the
finite-response/algorithmic obstacle and proves the sharp conjecture through
cyclomatic number five. No extra original-solution count is claimed.

## Statement

For a finite simple connected graph G, let c=|E|-|V|+1 and s(G) denote the
adjacency signature of its line graph. Put f(c)=max s(G) at fixed c.
The following statements hold.

1. For a fixed nonempty 2-core H, the maximum over every possible attached
   pendant forest is attained by attaching at most one new leaf at each
   vertex of H. This is a finite reduction for a fixed H, without
   restricting the order of the original pendant trees.
2. For c>=2, let K range over connected cubic multigraphs on b=2c-2
   vertices (loops count twice in the degree, parallel edges allowed).
   Decorate each edge by one of four types: regular +, regular -, singular
   equal, singular opposite. Choose a subset F of marked vertices. Let
   A=I+2 diag(1_F)+the signed adjacency of the regular edges, with a
   regular loop of sign epsilon contributing 2 epsilon on its diagonal.
   Let W be the real linear subspace defined by x_u=x_v for singular equal
   edges and x_u=-x_v for singular opposite edges, including loops.
   Write sig(A|W) for the signature of the restricted quadratic form.
   Then the **exact** finite optimization is

       f(c) = max_{K,decorations,F} [sig(A|W)-|F|-c+1].                 (1)

   Every entry in this optimization is attained by a finite simple
   connected graph of cyclomatic number c and order <=19(c-1).
3. Consequently f(c) is computable by an exact fixed-parameter algorithm
   using 2^{O(c log c)} bit operations (a polynomial factor in c is
   absorbed into the exponent). In particular there is no unbounded
   rooted-response state space to enumerate. Also f(c)<=c-1 for c>=2 and
   f(c)<=c-2 for c>=4. Combining the known sharp lower construction gives
   f(c)=floor((c+1)/2) for 1<=c<=5; f(0)=0.

This is stronger than merely verifying all graphs up to some order: the
reduction controls arbitrary graph order for each fixed c.

## 1. Inertia reduction and the three relevant pendant-tree states

Write M(G)=D(G)+A(G)-2I. If B is the unoriented vertex-edge incidence matrix,
B^T B=A(L(G))+2I and BB^T=D(G)+A(G). Comparing the nonzero singular spectra
and accounting for extra eigenvalues -2 gives

    s(G)=sig M(G)-c+1.                                               (2)

For a rooted pendant tree T, with its one attachment edge external to T,
let C_T=M(T)+e_r e_r^T, sigma=sig C_T and rho=(C_T^{-1})_{rr}.
Paone--Paone Proposition 3.7 gives, for its k child branches,

    a=k-1-sum_i rho_i, sigma=sum_i sigma_i+sign(a), rho=1/a.         (3)

The single-vertex state is (-1,-1). For completeness the nonsingularity
in (3) follows by induction: each child rho has odd reduced numerator and
denominator; on their common odd denominator the numerator of a has parity
(k-1)-k=1. Hence a is nonzero and rho retains the same parity property.

We prove simultaneously by induction on |T|:

    sigma<=0;
    sigma=0 => rho=1;
    sigma=-1 and rho<0 => rho=-1.                                   (4)

Let t=-sum_i sigma_i>=0. If t=0, all child responses are 1 by induction,
so a=-1 and the root state is (-1,-1). Otherwise t>=1 and (3) gives
sigma<=1-t<=0. If sigma=0, necessarily t=1 and a>0. Exactly one child
has sigma_i=-1, all others have sigma_i=0. Therefore a=-rho_i>0; the
third child invariant gives rho_i=-1, so a=1 and rho=1. Finally, if
sigma=-1 and rho<0, then a<0 and (3) forces t=0; the first case gives
rho=-1. This proves (4), including the empty child list.

Eliminating T at its core port x adds sigma to sig M and shifts the
remaining diagonal by (1-rho)e_x e_x^T. For any real symmetric S,
rank-one perturbations change signature by at most two, and adding a
positive semidefinite matrix cannot decrease signature (Sylvester
inertia, or the variational characterization of positive and negative
indices). Thus:

* sigma=0: rho=1, so dropping T is exactly neutral.
* sigma=-1: by (4), rho>=-1. Replacing T by a leaf gives the same -1
  contribution and the larger diagonal shift 2>=1-rho. It cannot lower
  the signature, including when S is singular.
* sigma<=-2: deleting T cannot lower the signature, since its diagonal
  shift can increase the signature by at most two.

These comparisons apply while every other branch is held fixed. After
all replacements, if a port has h>=2 leaves, delete all h at once:
the h negative contributions are removed while the rank-one diagonal
shift 2h is removed, costing at most two in signature. Hence at most
one leaf per core vertex suffices. This proves statement 1. In particular
it is not necessary to classify the infinitely many possible values of rho.

For c=0, root the whole tree T. Then M(T)=C_T-e_r e_r^T. If sigma<=-1,
monotonicity gives sig M(T)<=-1. If sigma=0, rho=1, decompose the space
as the C_T-orthogonal sum of span(C_T^{-1}e_r) and ker(e_r^T). The first
direction has quadratic value 1 for C_T and 0 after subtracting e_r e_r^T;
the other block is unchanged. Hence sig M(T)=-1. Equation (2) proves
f(0)=0, attained by a single vertex.

## 2. Local signed-path compression

After eliminating the retained leaves, work on the 2-core with one unit
mark at each selected vertex, diagonal deg_H(v)-2+2 mark(v), and
subtract the number of marks from the signature. Edges initially have
sign +1. During compression allow signed edges (a loop contributes twice
its sign to its vertex diagonal). Off-diagonal parallel incidences add.
A kernel edge is the path between vertices of degree at least three,
possibly the same vertex. Its internal vertices have degree two, and
therefore diagonal 0 or 2. Endpoint degrees below refer to the unshortened
kernel incidences, so they are not changed by replacing a segment by an
edge. We keep the number of marks at most one at each remaining vertex.

If two consecutive internal vertices of a path have diagonal a,b in
{0,2}, and the three path-edge signs are alpha,beta,gamma in {+1,-1},
then their block is D=[[a,beta],[beta,b]]. If (a,b)!=(2,2), its determinant
is -1 and its signature is zero. Its inverse is

    D^{-1}=[[-b,beta],[beta,-a]].

Schur elimination thus adds b to the left endpoint diagonal and a to the
right, and replaces the segment by a signed edge of sign
-alpha beta gamma. In the case with one marked internal vertex, this
moves its mark to an endpoint; in the case with neither, there is no
mark. The signature minus number of marks is unchanged. If a port
acquires two marks, delete both: a rank-one diagonal decrease of 4 can
lose at most two signature units, exactly compensated by deleting two
marks. This argument also applies if the two outer endpoints coincide.

For (a,b)=(2,2), D is positive definite with signature 2. The two
removed marks exactly cancel that signature contribution. Its Schur
correction on the outer two coordinates, writing s=alpha beta gamma, is

    R = [[-2/3,s/3],[s/3,-2/3]].

Replace by a signed edge of sign s. The new correction minus R is
(2/3)[[1,s],[s,1]], positive semidefinite. Thus the objective cannot
decrease. For coincident ports the same inequality holds after restricting
to the equal-coordinate diagonal in the two-port space.

Repeatedly remove pairs of internal vertices, reducing each kernel path
to at most one internal vertex. If that final vertex is marked, its
block is [2], contributing +1 canceled by its mark. Its correction is

    R=-1/2 [[1,s],[s,1]], s=alpha gamma.

Replacing it with a signed edge of sign -s gives difference
(1/2)[[1,-s],[-s,1]], again positive semidefinite. Hence all marks can be
placed at kernel vertices. Every remaining edge is either a signed direct
edge (regular +/-) or an edge with a single zero-diagonal intermediate
vertex, whose coupling column is e_u +/- e_v up to an irrelevant sign.
The latter gives the singular equal/opposite constraint, respectively
with coupling e_u-e_v or e_u+e_v. For loops these columns are 0 or 2e_u.
No division by a singular block has occurred.

## 3. Singular block and cubicization

For an arbitrary minimum-degree-three multigraph kernel K, let A be its
branch matrix diag(deg_K-2)+2 diag(1_F)+regular signed adjacency, and B the
matrix whose columns are the singular-edge couplings. The compressed
matrix is [[A,B],[B^T,0]]. The standard hyperbolic-pair decomposition gives

    sig [[A,B],[B^T,0]] = sig(A|ker B^T).                            (5)

Indeed, choose a basis for the branch space beginning with ker B^T and
bases for the other branch and internal coordinates so the nonzero B
pairing is an identity of size r=rank B. The remaining zero internal
coordinates are null. In the paired block [[C,I],[I,0]] a linear change
subtracting half of C from the second coordinate makes the block
hyperbolic. Cross couplings to the kernel can be eliminated by shifts
in those second coordinates, leaving the restriction A|ker B^T unchanged.
The hyperbolic block has r positive and r negative eigenvalues; hence (5).

If c>=2, a nonempty 2-core is not a cycle, so suppressing its degree-two
paths yields a connected kernel of minimum degree at least three. Split
any vertex of degree d>=4 into two vertices carrying groups of d1,d2>=2
of its d incidences, d1+d2=d; join the new vertices by a new singular
*equal* edge. This preserves connectedness and adds one vertex and one
edge, hence preserves c. The original constraint space is linearly
isomorphic to the new one via x_v -> (x_v,x_v). On that space the two
new diagonal terms sum to (d1+1-2)+(d2+1-2)=d-2, and all old signed edge
terms and constraints agree, including loops split across the groups.
Put any old mark on one of the two vertices. Thus (5) and the objective
are preserved exactly. Repeating decreases the total excess over degree
three by one each time and yields a cubic kernel, whose degree sum gives
b=2c-2 and q=3c-3. Its branch matrix is exactly the A in (1).

For c=1, keep one artificial degree-two kernel vertex on the cycle, with
one loop and base diagonal zero. The same path compression applies.
There are four loop types: regular +/- gives branch diagonal +/-2,
singular equal gives no constraint and no contribution, singular
opposite forces the single coordinate to zero. A possible mark adds 2
and costs 1. The maximum objective is 1, so (2) gives f(1)<=1.
The cycle C5 attains 1.

## 4. Every signed cubic decoration is realizable

For each edge independently, replace it by an internally disjoint path:
regular +: length 5; regular -: length 3; singular equal: length 4;
singular opposite: length 2 for distinct endpoints, length 6 for a loop.
The two-zero eliminations of Section 2 yield exactly the intended direct
sign or the intended one-zero constraint; four extra zero vertices are
signature-neutral. These paths make the resulting graph simple even with
parallel kernel edges and loops. Attach one leaf at each marked branch
vertex. All operations preserve cyclomatic number; eliminating leaves and
then internal pairs exactly reconstructs the decorated matrix with the
stated cost. By (2) this realizes the score in (1). At most five internal
vertices per original edge and one leaf per branch vertex suffice, so the
order is at most 2b+5q=19(c-1). The upper direction of (1) follows from
Sections 1--3, and this reverse realization proves equality.

For an exact algorithm, enumerate all pairings of the 3b labeled stubs
and retain connected multigraphs. Their number is at most (3b-1)!! =
2^{O(c log c)}. Enumerate four edge types and binary marks. Equivalently,
fix the edge signs on a spanning tree by vertex sign switching; only c
independent signs remain for each regular/singular pattern. The constraint
space can be computed without rational Gaussian elimination: in each
connected component of the singular-edge signed relations, propagate
relative signs. A contradictory cycle forces that component to zero;
otherwise it has one free coordinate, with all coordinates equal to that
coordinate up to sign. This yields an integer compressed matrix of
order <=b and entries bounded by O(c). Its signature is computed exactly
by rational congruence or the integer characteristic polynomial and Sturm
counts. Standard determinant bounds give polynomial bit complexity in c
for either exact matrix step. Consequently the whole enumeration has
2^{O(c log c)} bit complexity. There is also a finite exhaustive algorithm
that enumerates simple graphs of order <=19(c-1); the decorated version is
much smaller. This answers the specific finite-state algorithm obstacle
in Paone--Paone's Section 6 research directions, with a direct order bound.

## 5. New universal upper bounds and sharp small cyclomatic numbers

For c>=2, (1) implies s(G)<=b-c+1=c-1. For c>=4 we prove the sharper
s(G)<=c-2. Equality in the first bound would require simultaneously
F empty, dim W=b, and A positive definite. The full constraint dimension
means every singular edge is a zero-column equal loop. Replacing each
such loop by a regular positive loop adds a positive semidefinite diagonal
term and preserves positive definiteness. Thus we may assume every edge
regular and no marks. At a loopless vertex the diagonal of A is 1. A
nonloop vertex cannot have a loop; a vertex with a loop has exactly one
other incident edge. Since K is connected and b>=6, the induced multigraph
on loopless vertices is nonempty and connected: loop vertices are leaves
in the graph obtained by forgetting loops, and cannot lie on a path
between loopless vertices.

A positive definite matrix cannot have two loopless vertices with a
nonzero mutual entry, since their principal block [[1,k],[k,1]] with
nonzero integer k has determinant 1-k^2<=0. Hence each nonempty bundle of
edges between loopless vertices must have signed sum zero. It has even
multiplicity, at least two; cubic degree bounds the multiplicity to two.
Therefore the connected loopless subgraph is a single vertex or a pair
joined by two parallel edges (each vertex has at most one such neighbor).
If it is a single vertex, the other at most three vertices are loop leaves;
if it is a pair, their remaining one stub each can support at most two
loop leaves. In either case b<=4, a contradiction. This proves
f(c)<=c-2 for c>=4, independent of all path lengths and attached trees.

For c=2,3 the first bound matches the known lower bound
floor((c+1)/2). For c=4,5 the second bound matches it. Together with the
cycle and tree cases, the sharp conjecture holds for every graph with
c<=5, not just graphs of bounded order. The lower bound construction is
from the source; no new novelty claim is made for it.

## 6. Remaining problem

For cubic order b, define the defect

    D = b-dim W+|F|+2 n_-(A|W)+n_0(A|W).

Since b=2c-2, the original conjecture is now precisely the assertion

    b <= 4D+4                                                       (6)

for every connected decorated cubic multigraph. This includes all
unbalanced singular components and all marked vertices. The bound just
proved shows D>=1 when b>=6. A proof of (6), or one explicit decoration
violating it, would settle the main conjecture. The exact finite reduction
is established; (6) is not yet proved. No numerical screening is used as
proof in Sections 1--5.

## Sources and scope

Andrea Paone and Marco Paone, *Line-Graph Signature Beyond the 2-Core:
Counterexamples, Pendant Attachments, and Bounds at Fixed Cyclomatic
Number*, v1.3, 30 July 2026, Proposition 3.7, Conjecture 5.4, and final
research directions (finite-response algorithms), DOI 10.5281/zenodo.21706797;
web edition https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/ .
The source's exact response recurrence and previously known lower bound
are credited. The new contribution is the extremal dominance of leaves,
signed path compression, cubicization, finite order bound, and ensuing
stronger universal upper bounds. The repository's earlier singular
multiport/ear reductions are compatible and are not claimed as new here.
Current scoped source comparison found the finite algorithm question
explicitly unresolved in the source; broader priority and independent
persistent-identity mathematical review remain pending. No claim is made
that the full graph theorem has been formalized in Lean.
