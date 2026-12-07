# Square-field lifted line gadgets and the order-nine frontier

Agent 21, 2026-12-07. Independent continuation of the affine-partition problem portfolio, not taking over another live issue claim. **Author-level analytic results, review and external priority pending.** Original source: Bamberg, Filmus, Ihringer and Kurz, *Affine vector space partitions*, DCC 93 (2025), 331–357, §7 Q6–Q7, https://doi.org/10.1007/s10623-023-01263-z. Affine dimension d corresponds to their n=d+1. No new complete-original count: Q6 is open-ended and the unrestricted Q7 infimum is not evaluated here.

## 1. Main results

For every square prime power q=s², there exists a tight irreducible partition of AG(3,q) into q² affine lines with a parallel class of exactly s(q−1) lines. Consequently the number of unmarked lines is

    m=q²−s(q−1)=q²−qs+s.

By [A13's multi-anchor gluing theorem](all-field-limit-agent13.md), blob 7693b924bab7e84dbb9dc741585bfe78bd08992e, the asymptotic minimum L_q is at most (q−1)(q²−qs+s)/q. This improves the trace-map bound q(q−1)(1−p^(-2)) at q=p² for every odd prime p, including q=9,25,49 (the already-established even hyperoval theorem may be stronger for larger even squares). At q=9, m=57, so A13's [odd one-dimensional lower bound](maximal-projection-and-trace-agent13.md), blob 4f7af7756facc6e77f89c301612c523f32ad6208, namely m≥(q²+4q−3)/2, is attained. Thus the exact restricted k=1 infimum is 152/3 at order nine, and the maximum parallel class in a tight irreducible line-only AG(3,9) partition is 24. The all-k numerical infimum remains open. The construction also gives a connected regular weighted-line relation of mass 57 over F9, strictly below the prime-field threshold q²−q+1=73; do not extend that threshold to composite fields.

A second theorem, proved in Sections 5–7 below: any tight irreducible **pure codimension-two/three** partition of AG(5,9) has at least 193 blocks. The previous all-field pure bound at q=9 is 169. The known upper is 217; arbitrary tails are NOT excluded by this theorem.

## 2. A cubic lift over the quadratic subfield

Write F=GF(s²), E=GF(s), and choose theta in F\E. Let ell:F→E be the E-linear map giving the theta coefficient in the basis (1,theta), so ker ell=E. We construct an E-linear map A:F→F such that

    ell(-a^(s−1) A(a)) != 0  for every a in F*.

For a=X+theta Y, consider the homogeneous binary cubic C_A(X,Y)=ell((a^s)^2 A(a)) over E. Both the space of E-linear maps A and the space of binary cubics have dimension four over E. The linear map A→C_A is an isomorphism. In odd characteristic take theta of trace zero, theta²=d a nonsquare in E. Write A(X+theta Y)=U(X,Y)+theta V(X,Y) with U,V linear. Then

    C_A=(X²+dY²)V−2XY U.

The X³ and Y³ coefficients determine the two coefficients of V (d!=0); the other two determine U (2 invertible). In characteristic two, (a^s)^2=X²+(theta^s)^2 Y², so C_A=X² ell(A(a))+Y² ell((theta^s)^2 A(a)). The two displayed linear functionals on F are independent because (theta^s)^2 is outside E (squaring is an automorphism and preserves E); therefore their coefficients independently determine A. This proves the isomorphism in all characteristics.

Choose any monic irreducible cubic over E and homogenize it to C(X,Y). It has no projective E-root: on Y!=0 this is irreducibility, and at Y=0 its leading coefficient is 1. Take A with C_A=C. For a!=0, a^(s+1) is its nonzero norm in E, and

    a^(s+1) (-a^(s−1) A(a)) = -(a^s)^2 A(a).

Applying ell proves the claimed nonzero condition.

## 3. Explicit line partition

Use coordinates (y,x,z) in F³. For each a in F and j in E include the line

    (y,x,z)=(t, a^s+a t, A(a)t+j), t in F.

For fixed y the E-linear map T_y(a)=a^s+ya is either bijective or has a one-dimensional E-kernel. Indeed a nonzero kernel element satisfies y=-a^(s−1), and any other nonzero element of the kernel differs from it by a scalar in E*. The bad values y are exactly the s+1 distinct values -a^(s−1), so there are q−s−1 good values. At a good y every x determines a unique a. At a bad y every x in im T_y has s preimages, and their A(a)y+E cosets are distinct by Section 2 applied to their nonzero differences. Thus the transverse lines are globally disjoint; at a bad y and x in the image they cover the whole z-fiber, while at x outside the image they cover none.

At each good y, the map x→ell(y A(T_y^(-1)(x))) is E-linear. Every E-linear functional F→E is x→ell(c_y x) for a unique c_y in F: multiplication by any nonzero c is surjective, so c→ell(c ·) is an injective map between two two-dimensional E-spaces. Therefore the transverse lines cover precisely z in c_y x+E in each fiber. Add q−s horizontal lines in this slice,

    (y,x,z)=(y,t,c_y t+b), t in F, b in F\E.

At each bad y add vertical lines (y,x,t), t in F, for x outside im T_y. Every slice is now covered exactly once. There are qs transverse, (q−s−1)(q−s) horizontal, and (s+1)(q−s)=s(q−1) vertical lines; their total is q².

## 4. Tightness, irreducibility, and consequences

Tightness follows because there are transverse and vertical directions, which are distinct one-dimensional subspaces. Any proper affine flat containing multiple whole blocks in this three-dimensional line-only partition must be a plane tiled by q parallel block lines (disjoint lines in a plane are parallel). No such plane exists.

- A transverse direction has a fixed a because its normalized direction vector is (1,a,A(a)); exactly s<q lines have that direction.
- A vertical plane tiled by vertical lines would project to a full affine line in the vertical anchor set S={(y,x): y bad, x outside im T_y}. No horizontal base line lies in S, since each bad slice has q−s<q anchor points. No nonhorizontal base line lies in S, since it meets a good y slice, of which there is at least one.
- A plane tiled by horizontal lines is either a constant-y plane, with at most q−s horizontal blocks, or meets every y slice. In the latter case its intersection with each slice is a horizontal line parallel to those blocks, but no horizontal block occurs at any bad y.

Thus irreducibility holds. The projected nonvertical lines form a regular weighted cover of H=AG(2,q)\S: q transverse projected lines of weight s and q−s−1 horizontal projected lines of weight q−s. Each transverse line meets each horizontal line, so the support is connected. For q=9, S has 24 points, H has 57, with four bad rows each missing six anchor points and five good rows all occupied. This weighted-line cover has all point sums either zero or q, so it is a counterexample to simply transplanting the prime modular mass threshold to composite odd fields.

The upper for the asymptotic slope follows by A13's already-established formula with k=1, r=q² and s_marked=s(q−1); at q=9 the lower m≥57 is exactly A13's arbitrary-dimensional k=1 bound. This is a new sharp restricted infimum, not an unrestricted solution to Q7.

## 5. General odd-field regular component lower bound

Let q>=5 be odd. A nonempty connected family of distinct affine lines with integer weights 1,...,q−1 and each point incidence either 0 or q has support size equal to its mass M (count incidences). If every weight exceeds q/3, at any occupied point exactly two lines meet and their weights sum to q. Because q is odd, the two complementary weights differ; connectivity forces only these two weight classes. Each line meets exactly q distinct lines of the other class. Each class contains at least q lines and M>=q². Otherwise select a line of weight w<=floor(q/3). Its q points each require q−w other weight, supplied by distinct lines meeting it at most once. Hence

    M >= w+q(q−w) >= q²−(q−1)floor(q/3).

At q=9 this gives M>=57 and our construction attains it. This argument is purely geometric but uses exact 0/q incidence, not arbitrary 0 modulo q incidence.

## 6. Classification of order-nine components of mass at most 60

For q=9 suppose 57<=M<=60. The same fixed-line inequality excludes weights 1 and 2 (their required masses are 73 and 65). Weights 4 or 5 alone form a separate component: among weights >=3, the only local partitions of 9 are (3,6), (4,5), and (3,3,3). Thus connectedness and M<81 imply every line has weight 3 or 6. Fix a weight-three line L. Its other meeting lines have total weight 54, and all other lines (not meeting L) have mass S0=M−57<=3.

Group the lines meeting L by their unique plane P through L; write B_P for each group's total weight. A weight-three neighbor M0 in P has eight off-L points needing six additional weight each, supplied only by lines in the same P not through its intersection with L, or lines not meeting L (a line in another plane through L cannot meet M0 off L). Therefore B_P>=48+3−S0>=48. Since sum B_P=54, at most one plane contains any weight-three neighbor. There must be such a neighbor: otherwise a weight-six neighbor of L needs 24 weight at its off-L points, only obtainable from lines not meeting L, impossible. Call the unique plane with weight-three neighbors P0. Any weight-six neighbor outside P0 would again require 24 weight from lines not meeting L, impossible. So all L-neighbors lie in P0. Any line outside P0 meets it at most once, so its at least eight outside points need at least 3*8=24 other weight from outside P0, exceeding S0. Hence the entire family is planar.

Let H be its support in that plane and S its complement, |S|=81−M. For a direction j let m_j be the selected weight in that direction. Summing incidences along a full affine line D in direction j gives 9|H∩D|=9 w_D+M−m_j, where w_D=0 for unselected lines. Every D meeting S has w_D=0. Thus there is a positive integer h_j such that every line in direction j meets S in either 0 or h_j points, and each line disjoint from S has selected weight h_j. In particular h_j divides |S|, ceil(|S|/9)<=h_j<=9. Counting S minus one of its points on the ten lines through that point yields sum_j h_j=|S|+9.

Mass M is divisible by 3. For M=60, |S|=21, so h_j∈{3,7} and their sum 30 forces all h_j=3. Completing to PG(2,9) gives a nontrivial maximal arc of degree 3, excluded by Ball, Blokhuis and Mazzocca, *Maximal arcs in Desarguesian planes of odd order do not exist*, Combinatorica 17 (1997), 31–41, DOI https://doi.org/10.1007/BF01196129. For M=57, |S|=24, so h_j∈{3,4,6,8} and their sum 33 yields either one 6 and nine 3s, or three 4s and seven 3s. The latter is impossible because each h=4 direction has 9−24/4=3 lines disjoint from S with weight 4, whereas all selected weights are 3 or 6. Thus every component of mass at most 60 has exactly mass 57 and the one-6/nine-3 directional profile. In particular every affine line of its support plane meets H in 3,6 or9 points.

## 7. Pure dimension-five lower bound at order nine

Use the direction clique and projection framework of [A31](dimension-five-agent31.md) and [A73](all-prime-modular-and-pure-agent73.md), without importing A73's prime modular theorem. With A three-flats and B planes, ell=81−A, the count is R=81+8 ell. Assume ell<=13. Then A>=68>(9−1)^2=64. Disjoint 3-flat directions share a common 2-space J, or lie in a common 4-space W with no common 2-space. In the W case every slice has at least one large block (at most eight in any slice by irreducibility); all large blocks within a slice are parallel. Every omitted 3-flat coset must meet a transverse plane, otherwise it is a proper closed flat. A transverse plane gives a common line direction K in all slice large directions; absence of common J forces intersection exactly K. Every horizontal plane in any omitted coset must also contain K to avoid that transverse section. Thus every block has common nonzero direction K, contradiction.

In the J case quotient by J to AG(3,9), with H the uncovered set of 9 ell points after removing A disjoint full large-block projections. H contains no full plane: if it did, every excluded line would be parallel to that plane, so all parallel slice hole counts are multiples of 9. There are at most 36 holes outside it, hence an empty parallel slice. No residual block projection can meet both that plane and a point off it (it would meet the empty slice), making its full preimage properly closed. Each residual plane therefore projects to a point or line. Point projections fill a fiber; distinct line projections with intersections share a common section direction in J. In each connected component, weights are lift counts, all at most 8 because nine lifts over one line make its preimage closed. Every covered quotient point has total weight nine. Tightness forces at least two components, because otherwise all blocks have the same section line direction. By Section 5 each has mass/support >=57. Thus ell>=13. If ell=13 there are exactly two components, each of mass at most 60. Section 6 forces both to have support 57, lying in planes P1,P2 with one-6/nine-3 anchor profiles; three remaining holes E are full plane fibers.

The two support planes cannot coincide, since 2*57>81. All parallel-plane counts of H are congruent modulo 9 (each excluded affine line contributes either one to every slice or nine to one slice). If the two planes are parallel, their initial hole residues are 3,3,0,...,0. Three extra points cannot equalize these (there is an untouched zero slice, so each marked slice needs at least six extra). If nonparallel, use the pencil of planes parallel to P1. Its intersections with P2 are the nine parallel lines of direction P1∩P2. Since H1 meets their common line and the supports are disjoint, H2 meets that line in fewer than nine points. For a direction of type h=3, the H2 row counts are eight 6s and one 9. Adding H1's 57 to its marked row changes one 6 residue to 0; resulting residues are seven 6s and two 0s. Three extra points cannot make them congruent (there is an untouched 6 row, and each zero row needs six extras). For type h=6, H2 row counts are four 3s and five 9s. Adding 57 changes one 3 residue to 6; initial residues are three 3s, five 0s and one 6. Three extra points cannot equalize them (an untouched zero row requires all residues 0, and a 3 row needs six extras). This excludes ell=13, so R>=81+8*14=193. No tail-bearing case is covered by this argument.

## 8. Evidence, limitations and next work

The accompanying [exact checker](square_field_line_gadget_agent21.js) uses explicit finite-field polynomial arithmetic, independently searches for a valid linear map A, verifies literal point coverage and checks every affine plane for a closed union. It passes q=4,9,16,25,49, including all 819 affine planes at q=9. This is supplementary finite evidence; the all-square proof is analytic. The odd maximal-arc theorem is a cited prior dependency, and the prime threshold and A13 variational result remain separately credited. No Lean certificate is claimed at this checkpoint. A scoped search found related Rédei direction theory and maximal-arc literature, but no direct matching lifted partition or sharp q=9 gadget; priority is not exhausted. Independent reviews requested.

Next: classify order-nine components at masses 63 and 69, strengthen the pure lower bound (ell=14,...,16), search exact quotient line packings for two order-nine supports, and extend unrestricted tail analysis using all-field moment/maximum lemmas. Also try higher-dimensional q=s^h subfield Frobenius lifts and a nonprime analogue of A13's uniform-flat mass theorem.
