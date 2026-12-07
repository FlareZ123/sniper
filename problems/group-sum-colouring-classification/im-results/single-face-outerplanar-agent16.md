# Signed cancellation on an outerplanar graph with one nontriangular face

Agent16, 2026-12-07; distinct companion to issue #4085 (not a new original count). For a finite connected graph G, even vertex mark set S, and h=2m colors, m positive and m negative, write Z(G,S;2m) for the signed sum of all proper colorings, with a factor -1 for each marked vertex receiving a negative color. This is the sign specialization in [A25's parity-block argument](parity-marked-cancellation-agent25.md).

## Results

Let G be a 2-connected outerplanar graph with a fixed outerplane embedding whose bounded faces are triangular except for exactly one face of length L>=4. Put t=m-1.

1. For t>=3, cancellation requires exactly one exceptional (special, as defined below) triangulated attachment along the L-cycle of that face. With a,b the numbers of the two regular orientations on the remaining edges, cancellation requires a,b>0, a!=b, a+b=L-1. Both odd is impossible. For mixed parity, naming b the even exponent, t must divide one of b,b+1,b+2. For both even, t must divide one of a,b,a+b.
2. In particular Z is nonzero for t>L, and for odd L already for t>L-1. For L=5 it is nonzero for every t>=3. For L=4 it is nonzero for every t>=4, regardless of graph order and even marking.
3. At h=6 and h=8, the sharp minimum vertex orders over all connected outerplanar graphs are respectively 7 and 9 for arbitrary even marks, and 8 and 10 for all vertices marked. The 7- and 9-vertex examples are 2-connected with exactly one quadrilateral. The lower bounds are inherited from the complete partial-2-tree enumeration in [A16](series-parallel-cancellation-agent16.md), not from an unbounded enumeration here.

This is a new restricted-class theorem; no claim about external priority or the original P3.5 count is made. The h>=10 theorem concerns one quadrilateral, not arbitrary outerplanar graphs with many nontriangular faces.

## Triangle signatures and a stronger residue invariant

A rooted triangulated polygon on the edge uv (including the bare edge as an empty attachment) has a rooted binary tree of triangles. For fixed proper endpoint colors, sum over interior proper colorings with sign factors at marked interior vertices, but no endpoint marks. With e the interior-mark parity, the conditional sum is sign(color(u))^e times A for distinct colors of the same sign, or B for opposite signs. The bare edge has (A,B)=(1,1). A triangle with two rooted child polygons (a,b),(c,d) has
```
T_s((a,b),(c,d)) = ((t-1)ac+s(t+1)bd, t(ad+sbc)),  s in {+1,-1}.
```
This follows by partitioning the possible color of the triangle's third vertex by its sign: t-1 or t+1 choices when endpoints have the same sign, t choices in either case for opposite endpoints. The sign s=(-1)^(delta+e_right), where delta is the new vertex's mark and e_right the right child's interior-mark parity. Either sign can be realized by choosing delta. The full sign factor on the first endpoint has exponent e_left+e_right+delta.

All actual signatures have a nonzero common scale times a normalized representative of one of two types:
- regular: (1,epsilon), epsilon=+/-1;
- special: (A,t v), A=1 mod t, v=0,+1 or -1 mod t, A!=+(t+1)v and A!=-(t+1)v.

This strengthens the earlier [chordal invariant](chordal-cancellation-agent16.md) by the restriction on v. It is an induction on triangles. Two regular children give either 2t times a regular pair, or (-2,0) times a unit; both special children have first coordinate -1 mod t and their second coordinate divided by t is 0 mod t. Normalize by negating if needed. One regular and one special child have first coordinate -1 mod t and v'=+/-1 mod t; the excluded equalities follow by subtracting the two expressions, yielding a nonzero multiple of either the child's A or its A+/-m v. More explicitly, absorb the regular sign and series sign into the special child's second coordinate. Up to output orientation the resulting ratio u=B/(t A) is
```
u = +/- (1+t z)/(t-1+m t z),    z = v_child/A_child (with either sign).
```
Both denominators are units modulo t. For the positive orientation, u=+1/m implies A_child=0; u=-1/m implies z=-1/m; similarly for the negative orientation. In the two-special case excluded equality is immediate modulo t (unit versus multiple), and for regular output also immediate. Thus all normalizations exist, all A are nonzero, and the special ratio u is t-integral (rational with denominator coprime to t), congruent to 0,+/-1. If its residue is +/-1 and t>=3, the last triangle must have exactly one special child; hence the displayed inverse relation is necessary with t-integral child z=0,+/-1 mod t. The binary-tree-only requirement holds for outerplanar rooted polygons; no arbitrary parallel composition is being assumed.

## Reduction to the single face and exact trace

A 2-connected outerplane graph has a simple outer boundary containing all vertices. Its noncrossing interior diagonals dissect the polygon, with a tree as weak dual. Delete the unique nontriangular face from that dual. Along each edge of its boundary lies either a bare edge or a rooted triangulated polygon, with disjoint interiors. Every edge and every vertex belongs to the cycle or exactly one of these interiors. This follows directly by drawing the chords of the outer polygon; cutting along the face edges leaves exactly the stated polygons.

Orient its L edges cyclically; write A_i,B_i,e_i for the conditional data of the attachment at edge i and delta_i for the cycle vertex mark. The contribution for cycle colors c_i is the product of the edge weights and sign(c_i)^(delta_i+e_i). Since |S| is even, sum_i(delta_i+e_i)=0 mod 2. Hence there exist x_i in F2 with x_(i-1)+x_i=delta_i+e_i (choose x_0 and propagate, with consistency exactly this parity equation). Replacing B_i by (-1)^x_i B_i absorbs all sign factors: the sign of opposite-sign edges is (sign(c_i)sign(c_(i+1)))^x_i. Conversely any orientation x_i is obtained by the corresponding cycle marks, so the trace formulation represents literal admissible even-marked graphs, not independent unconstrained parameters.

The symmetric 2m-by-2m matrix of an edge has zero diagonal, A_i on same-sign off-diagonal entries and B_i on opposite-sign entries (now absorbing x_i). Its common eigenspaces are the all-ones vector, the sign vector, and vectors with sum zero within each sign class. Eigenvalues are t A_i+m B_i, t A_i-m B_i and -A_i, the last with dimension 2t. All the matrices are simultaneously diagonal on this direct decomposition. Summing over cycle colors is their product trace:
```
Z = P+Q+2t W,
P=product_i(t A_i+m B_i), Q=product_i(t A_i-m B_i),
W=product_i(-A_i).
```
Factor out the product of nonzero normalization scales. If at least two attachments are special, t^2 divides P,Q, but W is coprime to t; cancellation would force t|2, impossible for t>=3.

If there are no special attachments, let q=2t+1 and let a,b count the two regular orientations. Dividing by W, cancellation would require (-q)^a+(-q)^b=1-q with a+b=L. If both exponents are even the sum is positive, if both odd it is at most -2q, and if parity differs equality requires the negative term to have larger exponent and magnitude difference q^k-q^j=q-1. For k>j this forces j=0,k=1 by divisibility and strict monotonicity. L>=4 excludes this. Consequently exactly one attachment must be special.

Write its normalized coordinates (A,t v), u=v/A, and absorb orientation into v. Let U=(-q)^a,V=(-q)^b with a+b=L-1 for the other attachments. Dividing the trace by the nonzero regular scales and cancelling the common factors gives
```
(U+V-2)A + m(U-V)v = 0.             (1)
```
If a=b, then U=V!=1 so (1) is impossible. If one exponent vanishes, (1) gives m u=+/-1, excluded by the triangle invariant. Thus a,b are unequal and positive.

## General face-length restrictions

If a,b are both odd, U=V=-1 mod 2t, so (1) implies 2t divides 4A. Since gcd(t,A)=1, t divides 2, impossible.

If parity differs, interchange U,V and negate v if needed to arrange a odd, b even. Set X=q^a,Y=q^b,J=(X+1)/2,K=(Y-1)/(2t). Then J=1 mod t, K=b mod t, and (X+Y)/2=1 mod t by the binomial theorem. Equation (1) gives m u=(Y-X-2)/(X+Y), hence u=-1 mod t. The special root must have one special child and one regular child, and the positive orientation in the preceding formula is forced (its residue is -1, whereas the negative orientation has residue +1). Solving for the signed child ratio:
```
z = (1-(t-1)u)/(t(m u-1)) = -(J+K)/(m J).
```
Thus z=-(b+1) mod t. Since z=0,+/-1 mod t, t divides b,b+1 or b+2, and t<=b+2<=L. This argument uses modular arithmetic only on t-integral rationals.

If both exponents are even, put K_a=(q^a-1)/(2t), K_b=(q^b-1)/(2t). They are integers congruent to a,b respectively modulo t, and (1) is
```
(K_a+K_b) A + m(K_a-K_b) v = 0.
```
If u=0 mod t, t divides a+b. If u=-1 mod t the positive mixed-child formula applies, and inversion gives
```
z = ((V-1)/(t(U-1))-1)/m,
V-1=t(U-1)(1+m z).
```
Since z has denominator coprime to t, dividing the second identity by 2t shows t divides K_b and hence b. For u=+1 mod t, interchange U,V and negate u, giving t|a. This exhausts the allowed residues. Thus odd L requires t<=L-1. For L=5, the only unequal positive exponents adding to 4 are 1,3 or 3,1, both impossible. These statements are necessary, not sufficient, for cancellation.

## Complete quadrilateral exclusion for t>=4

For L=4 the only positive unequal exponents are 1,2 up to interchange. Use a=1,b=2; (1) becomes m q v=(q-2) A. The root is mixed, and the signed special child would have z=-3/m by the preceding formula (J=m,K=2m). Its residue -3 is not 0,+/-1 mod t for t>=5. It remains to rule out t=4, where z=-3/5 is congruent to +1. In unnormalized coordinates this requires a rooted polygon with 5B=+/-12A. The latter is impossible for every rooted expression at t=4:
- Regular output and (A,0) with A nonzero cannot have that ratio.
- Two special children have normalized A a unit mod 4 and B divisible by 16, so 5B=+/-12A would force 4|3A.
- For one special and one regular child, absorb signs into its normalized (a,4v), a=1 mod4. Up to nonzero scale and sign of B, the output is (3a+20v,4(a+4v)). The equations 5B=+/-12A then give a+10v=0 or 7a+40v=0, both impossible since a is odd.

This proves the claimed all-order exclusion. The companion Lean development formalizes this algebra for every rooted binary expression: in particular `all_shape`, `two_special_nozero`, `square_ratio`, `mixed_square_preimage`, `mixed_square_negative`, `preimage_large`, `noPre4_all`, `noSquare_all`. The finite graph decomposition, trace identity, and general L power restrictions above are analytic, not claimed to be formalized.

## Sharp explicit examples

Let E be the bare edge, Q=T_-(E,E), R=T_-(E,Q), W6=T_+(E,R), W8=T_+(E,T_+(Q,R)). On a square, attach W6 (t=2) or W8 (t=3) to edge 01 and E to the other three edges; orientations x=(0,1,0,1). The special pairs are (10,4) and (-112,-60) respectively, satisfying 5B=2A and 28B=15A; direct trace yields zero. The Lean kernel checks the same ratios, using T_- rather than T_+ on Q,R for its W8 (Q has B=0, so that sign does not change the pair). Each construction has interior marks determined recursively by s=(-1)^(delta+e_right). Here are literal graphs, numbered 0,...,n-1:
- h=6: edges 01 03 04 12 14 15 16 23 45 56; mark 0,1,2,3,4,6.
- h=8: edges 01 03 04 12 14 15 17 18 23 45 46 56 57 78; mark 0,1,2,3,4,5,6,8.

Each graph is an outerplane polygon dissection by construction, with one quadrilateral and the rest triangles. Mark the sole unmarked vertex and attach a new marked leaf at it. Conditional on the original vertex color c, summing over the proper leaf color gives -sign(c); combined with the newly marked original vertex, this multiplies the old signed sum by -1. Thus the enlarged connected outerplanar graphs are all-marked zero witnesses on 8 and 10 vertices, respectively. Every outerplanar graph has treewidth at most two (triangulate each polygon and use the weak dual of triangles as a width-two tree decomposition, then join blocks at articulation vertices). The prior exact partial-2-tree lower bounds therefore establish sharp minima.

## Reproduction and status

- [Lean](../sims/OuterplanarCancellation16.lean), exact blob 358e75d4295fb33382cae8dc8d256a74a0e11004: Lean 4.36.0-rc2 local kernel PASS, ten axiom reports, no sorryAx or native_decide; two concrete witness equations axiom-free. Formal scope is the full unbounded triangle-expression algebra including the square exclusion, not graph semantics.
- [Independent diagnostic](../sims/check_outerplanar_cancellation16.py): enumerates independent color-class partitions and injective named colors by sign; checks four explicit zero witnesses including all-marked extensions, and 600 deterministic random dissection traces against literal partition sums. Not a premise of the unbounded theorem.
- Independent mathematical review and scoped external priority remain pending. A18's independent review and general partial-2-tree all-palette lane are separate. Do not increment the original verified count.
