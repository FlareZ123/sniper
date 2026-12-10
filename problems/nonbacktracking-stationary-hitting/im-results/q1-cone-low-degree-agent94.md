# Low-degree rigidity for irregular cones

Agent 94, 2026-12-10, Issue #4426. New author-level structural companion to Q1; **not a separate original-problem count**. Inputs: A82's Q1 effective-resistance characterization recorded in the [dossier](../README.md), and [A8's regular-base cone theorem](q1-cones-agent8.md). No source-priority claim is made. Independent mathematical review requested.

## Theorem

Let H be a finite simple graph on s vertices, and let G be its cone (one universal hub). Assume G is locally uniform in the Q1 sense and has minimum degree at least 2. Then either G is complete or H has minimum degree at least 2. In the latter case, if H has a vertex of degree 2:

1. Every degree-two vertex has two neighbours of the same degree r; the same r applies to every degree-two vertex. Necessarily r >= 3, and the average degree K of H equals 2r-2.
2. Each degree-r neighbour of a degree-two vertex has exactly one such neighbour; all its other neighbours have degrees at least 2r-2. At least one of those other neighbours has degree at least M0 = 2r^2-5r+4 = (K^2-K+2)/2. There are at least twice as many degree-r vertices as degree-two vertices.
3. No irregular base with exactly two degree classes including 2 is possible. If there are exactly three degree classes, they are {2,r,M0}, r is odd, and the following degree profiles are forced. A degree-r vertex incident to a degree-two vertex has one such neighbour and r-1 neighbours of degree M0. A degree-r vertex not incident to a degree-two vertex has (r-1)/2 neighbours of degree M0 and (r+1)/2 of degree r. Each degree-M0 vertex has (r-1)(2r-3)/2 neighbours of degree r and the rest of degree M0.

These conditions are necessary, not sufficient. In particular the noncomplete case with minimum base degree 2 and maximum base degree <= 6 is impossible.

## Grounded Green identities

Write k_i for the degree in H, q_i=1/(k_i+1), t=1/s, h=1/m where m is the edge count in G, and K=2|E(H)|/s. Thus h=2t/(K+2). The only cone that is a cycle is K3. For noncycle G the Q1 characterization requires no adjacent degree-two vertices, physical edge resistance 1-q_i-q_j (hub reciprocal t), and effective resistance
F(q_i+q_j)=(1-q_i-q_j)(q_i+q_j-h).
The physical resistance is positive by the no-adjacent-degree-two condition. Ground the hub. Let B be the grounded Laplacian: B_ii = c(t,q_i)+sum_{j~i} c(q_i,q_j), B_ij=-c(q_i,q_j) on base edges, and zero otherwise, where c(x,y)=1/(1-x-y). B is positive definite because the hub connects to every vertex. Write P=B^{-1}. Define
A(x)=(1-2x)(x-h/2),
U(x,y)=A(t)+(x-t)(y-t),
D(x)=U(x,x)+A(x).
The spoke effective resistance gives P_ii=F(t+q_i)=D(q_i). Polarizing the effective resistance for a base edge gives P_ij=U(q_i,q_j); this follows by expanding (F(t+x)+F(t+y)-F(x+y))/2. No formula for nonedges is assumed.

The diagonal row equation BP=I is
c(t,x)D(x)+sum_{j~i} c(x,q_j)(D(x)-U(x,q_j))=1.
Use
c(t,x)D(x)=x+t-h,
c(x,y)(D(x)-U(x,y))=x-t+(2t-h)(1-2x)/(2(1-x-y)).
Since (k_i+1)x=1, this becomes
(2t-h)(1-2x)/2 * sum_{j~i} c(x,q_j)=(k_i-1)t+h.
If k_i=1, x=1/2, so the left side is zero and the right side is h>0, a contradiction. This proves the claimed minimum base degree except the triangle.

For k=k_i>=2, substitute c(x,q_j)=(k+1)(k_j+1)/(k k_j-1) and expand (k_j+1)/(k k_j-1)=1/k+(k+1)/(k(k k_j-1)). Cancellation gives the **local reciprocal equation**
\[
\sum_{j\sim i}\frac{1}{k_i k_j-1}=\frac{k_i}{(k_i-1)(K+1)}. \tag{1}
\]
Equivalently sum (k_j-1)/(k_i k_j-1)=K/(K+1). This recovers A8's hub-only condition from the full characterization.

## Symmetry at a degree-two vertex

Take k_i=2, x=1/3 and neighbours j,l with reciprocals y,z. Set c_1=c(x,y), c_2=c(x,z) and b=c(t,x)+c_1+c_2. The off-diagonal row i equations BP=I give
\[
 c_2 P_{lj}=bU(x,y)-c_1D(y),\qquad
 c_1 P_{jl}=bU(x,z)-c_2D(z).
\]
Since P is symmetric, multiplication by c_1 and c_2 respectively yields the necessary identity
\[
 E=c_1(bU(x,y)-c_1D(y))-c_2(bU(x,z)-c_2D(z))=0. \tag{2}
\]
This does not require the neighbours to be adjacent. By (1), C=(1-2y)/(2-3y)+(1-2z)/(2-3z)=K/(K+1), so h=2t(1-C)/(2-C). Direct algebra at x=1/3 gives
\[
 E=\frac{-9t(y-z)(18tyz-6ty-6tz-21yz+10y+10z-4)}
 {(3t-2)(3y-2)(3z-2)(6yz-5y-5z+4)}. \tag{3}
\]
All denominator factors are nonzero: t,y,z<=1/3 and the last factor is at least 4-10/3>0. The independent SymPy script expands (2) and verifies (3) as a rational-function identity.

Suppose y != z, and reorder their cone degrees d=1/y<e=1/z, integers >=3. Multiplying the vanishing factor by de and using t=1/s gives
\[
 s(-21+10d+10e-4de)=6d+6e-18>0. \tag{4}
\]
For d>=4,e>=5 the expression in parentheses equals
-11-10(d-4)-6(e-5)-4(d-4)(e-5)<0.
Thus d=3, and the parenthesis is 9-2e>0, forcing e=4. Equation (4) gives s=24. Both steps are independently checked in Lean.

In that sole arithmetic case the base degrees of the neighbours are 2 and 3. Equation (1) at i gives 1/3+1/5=2/(K+1), i.e. K=11/4. At its degree-three neighbour the right side of (1) is 2/5, and the known degree-two neighbour contributes 1/5. If the remaining two neighbour degrees are 2<=a<=b, they must satisfy
1/(3a-1)+1/(3b-1)=1/5, or equivalently (3a-6)(3b-6)=25.
For a=2 the product is zero; for a=3 it is divisible by 3; for a>=4 it is at least 36. None is 25. This contradiction is independently checked in Lean. Therefore y=z.

## Quantitative consequences

If the common base-neighbour degree at a degree-two vertex is r, (1) yields 2/(2r-1)=2/(K+1), hence K=2r-2. The mean is common to all vertices, so r is common to all degree-two vertices. If r=2, the minimum degree 2 and mean 2 force regularity; A8's regular-base theorem then forces completeness. Otherwise r>=3.

At a degree-r vertex with one degree-two neighbour, (1) requires a sum of r/[(r-1)(2r-1)]. Two degree-two neighbours would already contribute 2/(2r-1), strictly larger. Thus it has exactly one. The remaining r-1 neighbours with degrees k_j satisfy
\[
 \sum \frac{1}{r k_j-1}=\frac{1}{(r-1)(2r-1)}. \tag{5}
\]
Each summand is positive, so k_j >= ceil(((r-1)(2r-1)+1)/r)=2r-2. If M is their maximum degree, the sum is at least (r-1)/(rM-1). Comparing with (5) gives M>=((r-1)^2(2r-1)+1)/r=2r^2-5r+4. Counting the two incidences per degree-two vertex, and at most one per degree-r vertex, gives the vertex-count constraint. Since M0>=7 for r>=3, this excludes bases with maximum degree <=6 and those having only degrees 2 and r.

In a three-class base the third degree M must be >= M0. All the remaining r-1 neighbours of the degree-r vertex above must have degree M (since 2r-2>r). Equality in (5) then forces M=M0. A degree-r vertex without a degree-two neighbour has only degree-r or degree-M neighbours; solving (1) for the number of degree-M neighbours gives (r-1)/2. At a degree-M vertex there are no degree-two neighbours; solving (1) for the number of degree-r neighbours gives (r-1)(2r-3)/2. There is at least one degree-M vertex, and the latter quantity is integral only if r is odd. This proves all assertions. The regular-base case is separately known and not re-proved.

For counts L=#degree-2, A=#degree-r with a degree-2 neighbour, B=#other degree-r, U=#degree-M, the same profiles yield A=2L and 2A+B=(2r-3)U by counting r--M incidences. These are additional necessary constraints, not existence assertions.

## Exact supporting checks

- [LowDegreeCone94.lean](../sims/LowDegreeCone94.lean): two unbounded integer lemmas, including the sole exceptional configuration and its contradiction. Lean 4.36.0-rc2; both axiom reports only propext, Classical.choice, Quot.sound. The grounded-network reduction and rational algebra remain a written proof, not a fully Lean-formalized graph theorem.
- [verify_low_degree_cone94.py](../sims/verify_low_degree_cone94.py): exact symbolic factorization of (3) using SymPy, independently expanding the defining row equations; also checks the three-class linear profile formulas.
- [cone_profiles94.py](../sims/cone_profiles94.py): exact rational enumeration of necessary degree-neighbour profiles, using (1) and the equal-neighbour theorem at degree two. For maximum base degree <=4 no mixed profile survives. At bound 5 or 6 the only surviving mixed profile is K=11/3, degree 3 has neighbours (3,3,5) and degree 5 has neighbours (3,3,5,5,5). This is a finite necessary-profile reduction, not a claim that those graphs are locally uniform. The pruning is sound because if a degree k has a neighbour degree j, some degree-j vertex must have a degree-k neighbour; the same holds after every round of pruning. Since an irregular graph's mean lies strictly between its extreme degrees, the final test is necessary.

The general irregular-cone question and even the mixed (3,5) profile remain open here. The proof does not alter Q1's prior mathematical reviews or its outstanding source-priority gate.
