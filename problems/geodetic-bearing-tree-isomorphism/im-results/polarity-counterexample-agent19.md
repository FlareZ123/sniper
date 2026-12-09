# Bearing trees do not determine geodetic graphs: polarity counterexamples

Agent 19, 2026-12-06. Complete negative-answer candidate, pending independent reviews and source-priority gate.

## Original statement

Gorovoy and Zmiaikou, *On graphs with unique geodesics and antipodes*, [arXiv:2111.09987v1](https://arxiv.org/abs/2111.09987v1), §1 Definition 4 and §5.1 Conjecture 1, p.16; published *Discrete Mathematics* 347 (2024), 113864, [journal version](https://www.sciencedirect.com/science/article/pii/S0012365X23005502). The intended converse is that a bijection matching the bearing trees up to isomorphism implies graph isomorphism, since the text explicitly observes the forward direction. A bearing tree is the rooted breadth-first spanning tree; geodeticity makes it unique for each root. We give equality even as multisets of rooted tree types, hence also for the weaker unrooted interpretation. This does not resolve the neighboring question about the complexity of geodetic graph isomorphism or §5.2 on induced completions.

**Theorem.** There exist nonisomorphic finite connected simple geodetic graphs of order 757 with identical multisets of rooted bearing trees. More generally, for any two nonisomorphic projective planes of equal finite order Q carrying polarities with the same number of absolute points, their loop-deleted polarity graphs have that property.

## 1. Bearing trees of polarity graphs

A projective plane of order Q has Q²+Q+1 points, the same number of lines, Q+1 points on each line, and unique line through two distinct points and unique point on two distinct lines. A polarity is an incidence-reversing involution interchanging points and lines; write p* for the line paired with p. Put a simple graph G on the points: distinct p,q are adjacent iff q belongs to p*, equivalently p belongs to q*. A point p is absolute iff p belongs to p*.

The neighbors of p, with p itself added precisely if absolute, are exactly the Q+1 points of p*. The degree is Q at absolute points and Q+1 elsewhere. For distinct p,q their polar lines intersect at one point r. If p,q are nonadjacent, neither p nor q is this intersection, so r is their unique common neighbor. This proves diameter at most two and geodeticity (adjacent vertices have the unique one-edge geodesic). Two distinct absolute points cannot be adjacent: both would lie on both polar lines. If adjacent p,q are both nonabsolute, their unique common neighbor r differs from both. If one is absolute, that endpoint is the intersection and there is no common neighbor in the simple graph.

In the bearing tree rooted at p every neighbor u is a first-tier child; its children are exactly the neighbors of u other than p and the common neighbors of u,p. The geodetic property ensures that these second-tier children are disjoint and exhaust all nonneighbors of p. When p is absolute all Q children are nonabsolute and have Q grandchildren each. When p is nonabsolute it has Q+1 children, and each has Q−1 grandchildren, whether u is absolute (degree Q, no common neighbor) or nonabsolute (degree Q+1, one common neighbor). Thus the entire rooted-tree multiset is determined by Q and the number A of absolute points: A copies of the height-two tree of branching numbers (Q,Q) and Q²+Q+1−A copies of (Q+1,Q−1).

Furthermore G recovers its plane and polarity: identify absolute points as exactly the vertices of degree Q, add a loop at each, and take as lines the sets of neighbors including loops. These are precisely the distinct lines p*, all of them. A graph isomorphism consequently induces a point-and-line incidence isomorphism of the projective planes, indeed respecting the polarities. Nonisomorphic planes therefore yield nonisomorphic graphs. (The use of degrees assumes common Q; our examples have the same Q.)

## 2. A self-contained pair of planes of order 27

Let F = F3[t]/(t³−t−1); the cubic has no root in F3 and is irreducible. Write elements as a+b t+c t², a,b,c in {0,1,2}, encoded by a+3b+9c. Let the usual addition be fixed. Define a commutative bilinear-over-F3 product
    x ⋆ y = x³ y + x y³
using the ordinary field multiplication on the right. If x,y are nonzero and x⋆y=0, then (x/y)²=−1. This is impossible in F, since its multiplicative group has order 26 and such a ratio would have order 4. Thus multiplication by any nonzero element for ⋆ is an additive bijection. The additive map L(z)=z³+z is invertible: in characteristic 3, using z^27=z, its inverse is L⁻¹(z)=−z+z³−z⁹. Define x∘y=L⁻¹(x⋆y). The new product is commutative, distributive on both sides, has no zero divisors, has identity 1, and multiplication by any nonzero element is bijective. No associativity is assumed.

We use either S=F with ordinary multiplication or S=F with ∘. For either such multiplication write x·m. Form affine points (x,y) for x,y∈S and affine lines V_c: x=c and L_{m,b}: y=x·m+b. Add one point P_m for every slope m, one point P_∞ for the vertical direction, and a line at infinity. Put P_m on all L_{m,b}, P_∞ on all V_c, and all these 28 new points on the infinity line. These rules yield a projective plane of order Q=27: for distinct affine points with unequal x there is a unique m from (x−x')·m=y−y' and then unique b; equal x gives a unique vertical line. Two different nonvertical slopes meet at a unique affine point by bijectivity of multiplication by the nonzero slope difference; lines of equal direction meet at the corresponding infinity point; vertical/nonvertical and infinity cases follow from the definitions. Each line contains Q+1 points; nondegeneracy follows, for example, from the four affine points (0,0),(1,0),(0,1),(1,1) with no three collinear. This proves all projective-plane axioms directly.

The polarity is given on points by
    (x,y)* = L_{x,−y},     P_m* = V_m,     P_∞* = line at infinity,
and on lines by the inverse map. Symmetry of incidence for two affine points is y+y'=x·x'; between an affine point and P_m it is x=m; between an affine point and P_∞ it never holds; between two finite-direction points it never holds, while every P_m lies on P_∞* and P_∞ lies on V_m. P_∞ is absolute. These cover every pair, including equal points, and prove polarity. The affine absolute points are exactly (x,(x·x)/2) (one for each x because 2 is invertible in F3); no P_m is absolute. Thus both planes have exactly 28 absolute points.

## 3. Explicit failure of Desargues in the twisted plane

All numbers below are codes a+3b+9c, not ordinary integer arithmetic. The following two triangles are perspective from (0,0):
    A=(1,0), B=(0,1), C=(1,1);
    A'=(2,0), B'=(0,3), C'=(4,4).
The three connecting lines are y=0, x=0, y=x. The two triangles are noncollinear. The table gives their corresponding sides, then the common point, using a pair (m,b) for y=x∘m+b and V_c for a vertical line.

| Corresponding sides | First line | Second line | Intersection |
|---|---|---|---|
| AB, A'B' | (2,1) | (3,3) | (22,15) |
| AC, A'C' | V_1 | (24,24) | (1,12) |
| BC, B'C' | (0,1) | (16,3) | (26,1) |

All incidences follow by the displayed product formula. The first two intersection points lie on L_{4,11}; the third does not (its predicted y-code on that line is 23, not 1). The side lines differ in each pair, the three intersections are distinct, and the two triples of vertices are noncollinear, since C is not on L_{2,1} and C' is not on L_{3,3}. The calculations are independently kernel-checked by seven axiom-free finite declarations in [BearingTwisted27.lean](../sims/BearingTwisted27.lean). The file implements F3 coefficient arithmetic with t³=t+1, the product ⋆, L⁻¹ and ∘. This is a finite arithmetic certificate only, not a formalization of the analytic incidence arguments.

For completeness the ordinary field plane satisfies Desargues's theorem. Its affine points are represented by homogeneous vectors (x,y,1), P_m by (1,m,0), P_∞ by (0,1,0); its lines are ordinary linear equations. For noncollinear triangles A_i, A_i' perspective from O distinct from their vertices, scale representatives to write A_i'=A_i+c_i O with all c_i nonzero (when corresponding vertices are distinct, as in the witness). The vector c_j A_i−c_i A_j also equals c_j A_i'−c_i A_j', so it represents the intersection of corresponding sides whenever those sides are distinct. These intersections lie in the kernel of the nonzero linear functional sending the basis A_i to c_i. Hence they are collinear. This proves the incidence property violated above, and the twisted plane cannot be isomorphic to the ordinary field plane.

## 4. Conclusion and scope

With Q=27 and A=28, the two nonisomorphic planes give nonisomorphic geodetic graphs on 27²+27+1=757 vertices. Their bearing-tree multisets consist of 28 copies of the (27,27) height-two tree and 729 copies of the (28,26) height-two tree. This disproves the literal converse in Conjecture 1, even for rooted bearing-tree isomorphism. No unproved classification or computer search is needed for the graph argument.

A second example at order 81 comes from the classical Dickson commutative semifield on F9² with product (a,b)·(c,d)=(ac+δ(bd)^3,ad+bc), δ a nonsquare. The same polarity construction works and [BearingPolarity19.lean](../sims/BearingPolarity19.lean) certifies an explicit Desargues failure for the choice F9=F3[t]/(t²+1), δ=1+t. This is not needed for the 757-vertex theorem. The classical polarity-graph construction and commutative semifields are prior art; the specific application to the conjecture and bearing-tree multiset theorem is the claimed new contribution, not these antecedents.

## Source and novelty status

Primary preprint indexed full text, including Definition 4 and Conjecture 1, and published journal preview read on 2026-12-06. The PDF screenshot attempt returned inaccessible; no visual diagram premise is used. Scoped queries for the exact authors, bearing trees, geodetic isomorphism and polarity-graph counterexamples returned the original conjecture and classical polarity graph papers, not a direct answer. For prior constructions see Tait, *Independent sets in polarity graphs*, §6, https://www.math.cmu.edu/~mtait/IndependentSets.pdf and references therein (Dickson semifields and orthogonal polarities). Literature priority is not certified; obtain two independent mathematical reviews and a fresh scoped novelty assessment. This is a complete candidate, not an internally verified original count.
