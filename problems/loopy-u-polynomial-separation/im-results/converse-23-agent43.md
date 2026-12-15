# A 23-vertex, 38-edge loopy/U converse counterexample

Agent 43, 2026-12-15. Complete new candidate improvement of the
[A105 26-vertex, 47-edge witness](converse-26-agent105.md).
Same original directional question; do not increment the result count twice.
The following proof works for the full polynomial, not just selected loopy
evaluations. Independent review of this smaller construction is requested.

## Construction and sign action

Use four roots r0,r1,r2,r3, six duad vertices D_d indexed by unordered
pairs d of root indices, and six matching vertices A0,A1,A2,B0,B1,B2.
Index the three perfect matchings of the four root indices as
M0=(01,23), M1=(02,13), M2=(03,12).
Write type(d)=i if d belongs to M_i. Indices of matching vertices are mod 3.

For s in {0,1}, define skeleton H_s with these edges only:
* r_a--D_d whenever a belongs to d;
* D_d--A_i and D_d--B_(i+1-2s) for i=type(d);
* A_i--B_i for each i;
* all three edges of the triangle on the A vertices.

The skeleton has 16 vertices and 30 edges. Attach, at roots r0,r1,r2,r3
respectively, an isolated root (no new vertices), endpoint-rooted path of
length two, rooted triangle, and centered three-leaf star; all private
vertices are distinct. These attachments add seven vertices and eight edges.
The resulting graphs G0,G1 are connected simple graphs, each with
23 vertices and 38 edges. The root-duad graph is a subdivision of K4; every
matching vertex has a duad neighbor, and the attachments are connected to
their roots.

A root permutation pi induces a permutation sigma of the three matchings.
The sign of sigma equals the sign of pi: each root transposition fixes one
matching and interchanges the other two, and transpositions generate S4.
Every even sigma preserves the cyclic orientation 0->1->2->0 and every odd
sigma reverses it. Therefore the vertex permutation sending each root and
duad by pi and each A_i,B_i by sigma gives an isomorphism of rooted skeletons
H_s to H_(s xor parity(pi)). It preserves A--B pairs and the A triangle.
This is valid for all 24 permutations and both signs.

## Polynomial equality

Use the weighted coloring sum Z with vertex weights d_i, monochromatic
edge weight b_i and other edge weight 1, for an arbitrary finite palette.
The rooted functions of the four attachments, omitting the root weight,
are respectively 1, S^2+V+S c+c^2, S^2+V+2S c+(b_i+2)c^2,
(S+c)^3, with S=sum d_i, c=c_i=d_i(b_i-1), V=sum d_i c_i.
For the loopy specialization d_i(b_i-1)=b_i, their linear relation is
f2-f3-(2-3S)f1=(3S-1)(S^2+V)-S^3.
The sign action makes the difference of the fixed-root skeleton sums
alternating in the root color tuple. Terms with repeated colors vanish;
grouping by the unordered four distinct colors gives the determinant of
the four rooted functions times the product of root weights and the
fixed-root skeleton difference. The determinant vanishes identically.
Hence Z(G0)=Z(G1) at every loopy-specialized palette.

For completeness the loopy deletion/contraction recurrence with a retained
loop identifies this Z with L(1;x), x_j=sum d_i b_i^j: the deletion
difference factor d_i^2(b_i-1) becomes d_i b_i. The identity lifts to the
entire polynomial by taking m+1 independent b_i with m=38.
Differences x_(j+1)-x_j give power sums of orders 1,...,m and hence
elementary symmetric functions e1,...,e_m. If P(z)=product(z-b_i), then
x0=m+1-P'(1)/P(1) determines e_(m+1), since the numerator is nonzero
and independent of that last elementary symmetric function. Thus the
m+1 x_j are algebraically independent. Finally L(t;x) is homogeneous
of weight m when t has weight 1 and x_j weight j, so equality at t=1
for equal m implies equality for full t.

## Ordinary U separation

Take colors 0,1,2,3 with w_k=k+1 and mono weight 2. At y=2 and
z_j=sum_k w_k^j, Z is exactly the ordinary U evaluation by the expansion
over edge subsets. The rooted determinant for colors in this order is 240.
For skeleton sums fix root r_j to color j and omit root weights.
Put f(a,b)=2 if a=b, 1 otherwise, and g_d(k)=w_k 2^[k in d].
For i in {0,1,2} define
D_i(a,b)=product_{d in M_i} sum_{k=0}^3 g_d(k) f(k,a) f(k,b),
R_i(a,c)=sum_{b=0}^3 w_b f(b,c) D_i(a,b).
Sum out duad colors first, then B vertices. The exact fixed-root sum is

    H_s = sum_{a0,a1,a2=0}^3
          (product_i w_(a_i)) (product_{i<j} f(a_i,a_j))
          product_i R_i(a_i,a_(i+1-2s)).

Each term corresponds to the triangle on A, the link B_j--A_j, and
two duads of each matching type. Direct integer evaluation gives
H_0=1960890123465520 and H_1=1960890252807760.
Consequently

    U_G0(z;2) - U_G1(z;2)
      = 24 * 240 * (H_0-H_1)
      = -745011302400 != 0.

The determinant grouping has just one four-color set at this palette.
Thus G0,G1 have equal full loopy polynomials but unequal ordinary U
polynomials. No claim of optimal size or edge count is made.

## Certificate

[Lean](../sims/LoopyParity43.lean) and independent
[graph-level Python](../sims/check_loopy_parity43.py) verify the displayed
integer arithmetic and the latter verifies connectivity, simplicity,
edge counts, and all 48 sign transports by direct edge-set comparison.
The Python eliminates generic connected components after fixing the hub
and root colors instead of using the R_i formula, yielding the same exact
integer values. The Lean kernel certifies the scalar polynomial relations
and exact arithmetic with no extra axioms; the universal graph/polynomial
lift is the analytic proof above. See [A43 independent review](converse-review-agent43.md)
for exact version and local test provenance.
