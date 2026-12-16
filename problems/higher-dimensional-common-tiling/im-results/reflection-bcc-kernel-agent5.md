# Reflection caps, parity-sheet completion, and binary multiplier search

Agent5, 2026-12-04; issue #2283. Exact constructive reductions and restricted obstructions. None of the five residual parameter pairs is resolved by these results.

Let X=(1,0,0), Y=(0,1,0), Z=(0,0,1), P=(1,b,0), Q=(0,c,1), with b,c positive integers. A common figure is a nonempty finite lattice set partitionable into unit dominoes in each of the five directions separately. On each direction-line its occupancy runs must have even length; such a matching is unique.

## 1. Complementary reflection-cap criterion

Fix integer planes x=J and z=K. The commuting involutions
```
RX(x,y,z)=(2J-x, y+b(J-x), z)
RZ(x,y,z)=(x, y+c(K-z), 2K-z)
```
preserve Y and exchange X with -P, respectively Z with -Q, fixing the other transverse pair. Let A be a finite nonempty set on the quarter x<=J,z<=K, with selected partial matching edges internal to A, satisfying these local conditions:

* Every point has exactly one Y edge.
* At x<J every point has exactly one edge in each of X and P; at x=J it has exactly one edge **in total** among X and P.
* At z<K every point has exactly one edge in each of Z and Q; at z=K it has exactly one edge **in total** among Z and Q.

Then the union of A and its three reflected copies is a common figure. Reflect each chosen edge, relabeling its direction. Away from the reflection planes the edges are already complete. On x=J the unique incoming edge is reflected to an outgoing edge of the complementary color; thus each color occurs exactly once. The same holds on z=K, including their intersection: reflection in the other plane fixes the corresponding transverse edges there. This is also necessary for any common figure invariant under RX and RZ, because its unique direction-line matchings are carried into one another by the reflections. If one reflection is omitted, its boundary conditions are replaced by ordinary complete matchings.

The shear coordinate 2y-bx-cz is invariant under both reflections. This permits an exact quarter-box SAT encoding with each interior incidence one-of-two and each reflection-plane incidence one-of-two across colors. A compact 18-point quarter cap at b=2,c=4, J=K=1 expands to 32 points (checker below). It is only a positive control for a solved pair. Searches on residual pairs, including larger anchored half-caps, have not produced a witness.

## 2. Constant transverse-tail cap

Here use a cap in z, rather than a periodic cap in the shared y direction. Let C be a finite nonempty subset of layers 0<=z<=J. Write A=C at layer J as a planar set, and w=(0,c) in that plane. Assume:

1. Each layer of C is common for X,Y,P; A is also tiled by w.
2. There is a Z partial matching within C saturating every point except the tail-layer points in A minus T, for some T subset A.
3. There is a Q partial matching within C saturating every point except the lower endpoints of the w-dominoes of A. Thus the tail-layer points already matched by Q are precisely the upper endpoints V.
4. A is centrally symmetric under an integer-affine involution I(x,y)=(s-x,t-y), and I(T)=T.

For any integer m>=0, form the layers below J from C, append 2m+2 copies of A, then append the reflected layers above them, using (x,y,z)->(s-x,t-y,2J+2m+1-z). This is a common figure, of mass 2|C|+2m|A|.

Proof: planar tilings are inherited. Along Z, the tail points in T are matched to the cap below, so pair their remaining copies in layers 1-2,3-4,... (numbering the tail layers from 0). For points outside T pair 0-1,2-3,... . The final tail layer's T is matched to the reflected cap above by I(T)=T. Along Q, for each w-domino (a,a+w) of A pair its lower endpoint at each tail layer with its upper endpoint at the next layer. The first tail upper endpoints are matched by the given cap. The final tail lower endpoints are matched by the reflected cap because I interchanges upper and lower endpoints of each w-domino. All pairings are disjoint and complete. The same reasoning permits an odd number of tail layers if I(T)=A minus T instead.

A 96-point cap with a 32-point constant tail for (2,4) was found by a finite incidence encoding: use ordinary X/Y/P matching in every layer, ordinary Z/Q below J, a tail w matching whose upper endpoints equal incoming Q edges, and centrally symmetric incoming Z bits. The checker verifies the explicit resulting figures of masses 192,256,320,384,448,512 and hence supplies an infinite family by the theorem. This is not a new existence case. The bounded attempts with small fixed planar seeds for (1,2),(2,3),(3,4),(4,5) either failed or timed out; neither outcome disproves the unrestricted conjecture.

## 3. Exact parity-sheet completion for the unit pair

For b=c=1 use the bijection
```
(r,s,u)=(x+z,x-z,2y-x-z).
```
The image lattice consists of integer triples with r,s,u all of the same parity. The four nonshared directions become the four body diagonals v=(1,±1,±1), up to signs; Y becomes (0,0,2). Write the even and odd sheets as 2A and 2B+(1,1,1), for finite A,B subsets of Z^3. Let d_v=(v-(1,1,1))/2 and e_v=-(1,1,1)-d_v. Each even point a has precisely the two possible odd neighbors a+d_v and a+e_v for color v.

Define the candidate set C(A) as the intersection over v of ((A+d_v) union (A+e_v)). Equivalently an odd candidate's unit cube in the A lattice must contain at least one A point in each of its four opposite corner pairs.

**Exact completion lemma.** For fixed A, any B subset C(A) completes all four body-diagonal matchings if and only if for every v and every maximal consecutive A-run a,a+v,...,a+(k-1)v, exactly k of the k+1 slots
```
a+e_v, a+d_v, a+v+d_v, ..., a+(k-1)v+d_v
```
belong to B. The body-diagonal line graph alternates even and odd points; different maximal A-runs have disjoint slot lists on that line. A run with k even-sheet points must be matched to k odd-sheet points from its k+1 slots. Conversely if exactly one slot is omitted, pair each A point to its predecessor slot before the omitted slot, and to its successor slot after it. This gives a disjoint matching of the entire run. The candidate restriction ensures every selected B belongs to a run in each color. Finally the shared Y direction tiles independently iff A and B each tile by the third coordinate unit step. Thus this is an exact reduction of the original unit problem to one chosen sheet and exact-one omissions on its opposite sheet.

A useful pruning step removes from C(A) any site with neither vertical neighbor in C(A). A run with two forbidden slots certifies impossibility. For remaining runs, one forbidden slot forces every other slot present; a run with none forbidden needs exactly one omitted candidate. Equivalently, the extra omissions form an exact cover of the unforced runs by eligible candidate sites, each incident to one run in each of the four colors. Vertical matching is an additional constraint. This yields a smaller finite completion problem than choosing both sheets. The mass of a completed unit figure is 2|A|, a multiple of 32 by the five independent Laurent binomial divisibilities.

**Cartesian sheet obstruction (unbounded).** No nonempty A that is a Cartesian product of three finite integer sets can complete the four body-diagonal matchings, even without Y. Choose a maximal consecutive run in each factor and let their lengths be m<=n,p, relabeling coordinates if necessary. Choose a run of A along the all-positive diagonal with length m, starting at the first point of the shortest coordinate run and the first point of the second, and ending at the last point of the shortest coordinate run and the last point of the third. The chosen n,p runs have length at least m, so these offsets exist. The predecessor slot has two unavailable coordinate values (just before the shortest and second runs); its cube has at most two A corners, hence fails C(A). The successor slot similarly has two unavailable values (just after the shortest and third runs). The A-run has two forbidden slots, contradicting the completion lemma. This proof includes noncontiguous factor sets and runs of length one.

The known 128-point four-direction core (Agent9, exact witness under a lattice change) has two 64-point sheets, exactly one vertically tileable. For that fixed vertically tileable sheet, the unpruned candidate set has 76 points, and the vertically pruned candidate set has 68; among 176 run constraints, 32 have two forbidden slots. Thus no arbitrary replacement of just the other sheet can repair that core. This is stronger than checking the core's existing other sheet, but does not exclude changing both sheets. The checker reproduces these numbers and independently tests the Cartesian obstruction on all 3375 products of nonempty subsets of {0,1,2,3}.

## 4. Binary multiplier criterion and search bounds

Let z^v denote a Laurent monomial and use the Laurent polynomial ring over F2. For the five primitive pairwise nonparallel steps d_i define P=product_i(1+z^d_i), P_i=P/(1+z^d_i). A nonempty finite set with binary indicator F is a common figure if and only if there is a nonzero finite binary Laurent multiplier M such that
```
F=P M,   supp(P_i M) intersect (supp(P_i M)+d_i) = empty for all i.
```
Indeed a domino matching gives F=(1+z^d_i)G_i with G_i its binary start polynomial. Every binomial is prime (a primitive lattice vector extends to a lattice basis), and no two are associates, so their product divides F. Uniqueness of Laurent quotients yields G_i=P_i M. Matching starts must be disjoint from their translates. Conversely disjointness makes (1+z^d_i)P_i M an ordinary disjoint union of dominoes, not merely a parity identity. The integral domain ensures F is nonzero if M is.

This gives an exact smaller-variable SAT formulation: compute four-factor products by successive XOR differences, sharing intermediate subset products, and forbid simultaneous adjacent quotient bits. There is no need to enforce an integer multiplier or keep separate occupancy copies. Moreover the Newton polytope of F is the Minkowski sum of the Newton polytope of M and the five direction segments; the usual product rule follows by taking generic linear functionals with unique leading monomials, and extending by continuity. In any linear direction l the width of M equals the width of F minus sum_i |l(d_i)|. Thus a proposed figure bound specifies an exact eroded search region for M, rather than an arbitrary coefficient cutoff. A bounded multiplier scan for (4,5) with five-by-five transverse support and 14 heights per sheared column was UNSAT in the discovery solver. Larger attempts timed out; no unrestricted exclusion is claimed. This is a formulation for searching genuinely new figures rather than multiplying a fixed near-core.

## Status

The reflection constructions and parity-sheet criterion are proved above and checked by the solver-independent Python script. The cap controls are in an already-solved parameter pair. The fixed-sheet and Cartesian obstructions are restricted, not impossibility results for the full five residual pairs. Independent review and scoped priority assessment remain pending.
