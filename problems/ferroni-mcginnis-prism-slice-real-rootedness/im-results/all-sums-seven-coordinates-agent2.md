# All-sum prism slices in at most seven coordinates by exact chamber polarization

Agent 2, 2026-12-13. Author-level computer-assisted theorem. Independent review requested. This is a new bounded-dimension result toward the individual real-rootedness component of Ferroni–McGinnis Conjecture 5.12, not an unrestricted solution.

## Theorem

For every \(1\le n\le7\), every vector of positive integral capacities \(c=(c_1,\ldots,c_n)\), and every integral \(0<k\le\sum_i c_i\), the nonempty slice
\[
 P(k,c)=\{x\in\mathbb R^n:0\le x_i\le c_i,\ \sum_i x_i=k\}
\]
has constant or real-rooted Ehrhart numerator, all roots strictly negative when it is nonconstant. No bound on \(k\) or the capacities is required. Repeated roots are allowed: the hypersimplex \(P(2,(1,1,1,1))\) has numerator \((1+t)^2\). The proof gives simplicity whenever the normalization of Section 1 terminates with \(k\ge n\).

The computational certificate is finite despite unbounded integer parameters: split their homogeneous parameter cone into rational chambers; on a simplicial cover of each chamber, certify mixed coefficients of homogeneous signed Ehrhart evaluations. For seven coordinates the exact run tested 27,129 chambers, 484,441,494 supported ray multisets and 281,528 positive-height pure rays.

## 1. Integral reductions and fixed-degree domains

Reflection \(x_i\mapsto c_i-x_i\) replaces \(k\) by \(\sum c_i-k\) with the same Ehrhart polynomial. Clipping any \(c_i\) to \(k\) leaves the slice unchanged. Permuting coordinates also preserves it. Apply clipping, and if the new total \(C=\sum c_i<2k\), reflect again to \(C-k<k\). If \(C=k\), the slice is a point. Every other reflection strictly decreases a positive integer \(k\), so the procedure terminates at a point or at
\[
 1\le c_1\le\cdots\le c_n\le k,\qquad C\ge2k .
 \tag{1}
\]
The case \(n=1\) is a point. With two coordinates the slice is an integral segment (or point), whose Ehrhart numerator is linear or constant. Henceforth \(n\ge3\), and (1) holds.

If \(k<n\), finitely many sorted capacity profiles remain. The independent bounded-composition dynamic program and square-free Sturm checker in [chamber_boundary.py](../sims/chamber_boundary.py) handles these (Section 5).

If \(k\ge n\), the dimension is \(D=n-1\). At dilate \(m\ge1\) a relative-interior integral point exists exactly when all \(mc_i\ge2\), \(mk\ge n\) and \(m(C-k)\ge n\), because the integer intervals \([1,mc_i-1]\) have every integer total between their endpoint sums. Here \(k,C-k\ge n\), so the codegree is one if \(c_1\ge2\) and two if \(c_1=1\). Consequently the degree \(d\) of the numerator \(H\) is \(n-1\) or \(n-2\), respectively. Its constant coefficient is 1 and its leading coefficient is positive (Ehrhart reciprocity). If \(d=1\), this already proves the assertion. Otherwise it suffices to find strictly decreasing negative samples \(t_1,\ldots,t_{d-1}\) with \((-1)^\ell H(t_\ell)>0\) for each \(\ell\). The intermediate value theorem between zero, the samples, and sufficiently negative arguments gives exactly \(d\) distinct negative roots.

## 2. Homogeneous signed sample polynomials

For any set of parameter values for which every proper nonempty subset sum \(c_J=\sum_{i\in J}c_i\) stays on one side of \(k\), let \(\mathcal A\) consist of the empty subset and the subsets on the \(c_J\le k\) side. Full subsets are excluded because \(C\ge2k\). Put \(q_J=k-c_J\) and let \(h\) be a homogenizing variable. Define degree \(D\) homogeneous polynomials
\[
 E_m(k,c,h)=\sum_{J\in\mathcal A}(-1)^{|J|}
 \prod_{i=1}^{D}(m q_J+(i-|J|)h).
 \tag{2}
\]
For integral parameters in the chamber and \(h=1\), \(E_m=D!L_P(m)\). Indeed upper-bound inclusion–exclusion counts compositions of \(mk\) by the summands \((-1)^{|J|}\binom{m(k-c_J)+D-|J|}{D}\). If \(q_J>0\), the binomial top is nonnegative, and if it is less than \(D\) the displayed product vanishes. For nonempty \(J\) on the boundary \(q_J=0\) the factor \(i=|J|\) vanishes (proper \(J\) has \(|J|\le D\)). Subsets with \(q_J<0\) contribute zero for every \(m\ge0\), including \(m=0\). Thus (2) is exact also on shared chamber boundaries, regardless of which side's polynomial is used there.

For a negative rational sample \(t_\ell\), set \(W_{\ell m}\) to
\[
 (-1)^\ell B_\ell t_\ell^m\sum_{j=0}^{D-m}(-1)^j\binom nj t_\ell^j,
 \qquad 0\le m\le D,
\]
where \(B_\ell>0\) is a common denominator chosen so all these numbers are integers. Finite-difference reconstruction of the numerator gives
\[
 P_\ell(k,c,h)=\sum_{m=0}^D W_{\ell m}E_m(k,c,h),\qquad
 P_\ell(k,c,1)=D! B_\ell(-1)^\ell H(t_\ell). \tag{3}
\]
We prove the strict positive signs in (3) on the full relevant parameter cones, not just at a discrete sample of capacities.

## 3. Exact chamber geometry and cover

At \(k=1\), define a bounded polytope in \((c,h)\) by
\[
 0\le c_1\le\cdots\le c_n\le1,\quad \sum c_i\ge2,\quad
 0\le h\le1/n,
\]
and add either \(c_1\ge2h\) (no unit capacity) or \(c_1=h\) (unit capacity). Every actual integral parameter with \(k\ge n\) satisfying (1) is a positive scaling of a point in the corresponding domain with \(h=1/k>0\). Conversely we need not prove positivity only on integer points; the certificate handles the continuous cone.

The normalized domain before the sum and unit conditions is a product of the order simplex, with vertices \((0^i,1^{n-i})\), \(0\le i\le n\), and the height interval. Store each rational vertex by a primitive nonnegative integer homogeneous ray \((k,c_1,\ldots,c_n,h)\) and the set of inequalities tight there. To intersect a convex polytope with a closed halfspace \(a\cdot v\ge0\), keep the old vertices in that halfspace, and add intersections with each edge crossing the cutting hyperplane strictly. This describes all vertices of the cut polytope: any new vertex lies on the hyperplane in a face of the original polytope of dimension at most one, as otherwise its intersection contains a nontrivial segment through the point. In the normalized polytope two vertices are joined by an edge iff no third vertex satisfies every inequality tight at both: the intersection of those tight hyperplanes is their smallest common face. For opposite signs \(e_v=a\cdot v>0\), \(e_w=a\cdot w<0\), the primitive ray of the intersection is \(e_v w-e_w v\), up to a positive factor. Its tight-constraint set is the old intersection plus the new hyperplane. This is valid for integer multiples of normalized vertices as all \(k>0\); every operation is homogeneous. If a cutting halfspace is already valid on all vertices, it is redundant, and omitting its tight constraints cannot alter the smallest-face criterion. Opposite inequalities cut out the unit-capacity equality; the same clipping method applies to faces of lower dimension.

After applying the sum and height/capacity inequalities, split every chamber by every proper nonempty subset hyperplane \(k-c_J=0\) that has vertices on both strict sides. This gives a closed cover of the initial polytope by full relative-dimension chambers with correctly fixed active lists \(\mathcal A\). One-sided subsets can be assigned either way at equality, by (2). Dimensions of the chambers are \(n+1\) in the no-unit domain and \(n\) in the unit domain for \(n\ge3\).

For efficiency the program constructs a simplicial cover within each chamber. For any face, its facets are precisely the inclusion-maximal nonempty proper intersections of its vertex set with tight-constraint hyperplanes from the description of the chamber. This follows because every face of a polytope defined by inequalities is an intersection of tight inequalities, and any facet of a face is cut out by at least one of the original defining hyperplanes not containing the face. Pick any vertex \(v\) of the face; cone from it over recursively obtained simplices in every facet not containing \(v\). This covers the face: extend the segment from \(v\) through any point distinct from \(v\) until it exits the face at its far boundary, which belongs to some facet not containing \(v\). Since \(v\) lies outside the affine span of each such facet, adding \(v\) gives simplices of the correct dimension. A face with exactly dimension-plus-one vertices is already a simplex. Disjointness is not needed. The algorithm chooses \(v\) minimizing the number of opposite facets only to improve runtime. All calculations use integer arithmetic; no polyhedral floating-point solver or tolerance is used.

The resulting homogeneous simplicial cones cover the parameter domain. It suffices to check polynomial coefficients separately in the nonnegative ray variables of each simplex.

## 4. Polarization certificate

Fix one of the chamber simplices, with rays \(v_i\), and substitute \((k,c,h)=\sum_i z_i v_i\), \(z_i\ge0\), into \(P_\ell\). For a degree \(D\) multiset of ray indices \(r_1,\ldots,r_D\), let \(h_s=h(v_{r_s})\) and \(q_{Js}=q_J(v_{r_s})\). Treat repeated indices as distinct labeled variables for this coefficient calculation. Expand
\[
 \prod_{i=1}^D (X+i-|J|)=\sum_{b=0}^D e_{|J|,b}X^b .
\]
Then the mixed coefficient, multiplied by the positive product of the factorials of ray multiplicities, is exactly
\[
 \sum_{J\in\mathcal A}(-1)^{|J|}
 \sum_{b=0}^D e_{|J|,b}\,b!\,(D-b)!
 [X^b]\prod_{s=1}^D(h_s+q_{Js}X)
 \left(\sum_{m=0}^D W_{\ell m}m^b\right). \tag{4}
\]
To see this, in the expansion of a product of \(D\) affine-linear forms choose \(b\) labeled ray occurrences from the \(q\) part; the two groups can be assigned to positions in \(b!(D-b)!\) ways, and the remaining coefficients from the \(i-|J|\) factors sum to \(e_{|J|,b}\). Alternatively (4) follows by polarizing each monomial \(q_J^b h^{D-b}\) in (2). For repeated rays the labeled coefficient is the ordinary multiset coefficient times the product of multiplicity factorials, so signs agree.

All values in (4) are integral. The checker computes the moment \(\sum_m W_{\ell m}m^b\) once, accumulates the other factors in each chamber, and shares the product-coefficient recursion among prefixes of sorted ray multisets. It enumerates exactly all multisets supported by at least one simplex: for a prefix, the eligible simplices are those containing every selected distinct ray; allowed next indices are their union, restricted to indices at least the previous index. On adding a new distinct ray intersect the eligible set with its membership list. At a complete multiset the same property is guaranteed by the preceding candidate-union restriction. Hence every supported multiset is checked once per chamber, regardless of overlapping simplices.

The acceptance conditions are:
* every mixed coefficient (4), for every required sample, is nonnegative;
* every pure ray coefficient for a ray of positive height \(h_s>0\) is strictly positive, at every sample.

These conditions prove strict positivity on every cone point of positive height. All ray heights are nonnegative, so at least one positive-height ray must have a positive multiplier \(z_i\); its pure term is then strictly positive and the other terms are nonnegative. By (3) the required alternating signs follow.

The C++ checker restricts to \(3\le n\le7\). The sample weights and ray coordinates are exact signed 64-bit inputs generated by the Python program; the selected rational samples have weights in that range. Moments and coefficient tables are computed in signed 128-bit arithmetic; even the crude bound of seven weights of magnitude at most \(2^{63}\) times \(6^6\) is below \(2^{82}\). The product-coefficient recursion is bounded by \((2R_{\max})^D\), with \(R_{\max}\) the largest coordinate of any ray in the chamber, since \(0\le q_J,h\le R_{\max}\). The code checks an absolute upper bound on the accumulated coefficient and moment dot products below \(2^{126}\) by guarded unsigned multiplications. Thus the finite tests have no rounding or unchecked polynomial-coefficient overflow. The exact geometric generator uses Python arbitrary-precision integers and Fractions.

## 5. Certificate results and reproduction

The samples, in strictly decreasing order, were chosen once for each domain and are exact rationals. A dash denotes a degree-one case requiring no sample.

| n | No unit capacity | Unit capacity |
|---:|---|---|
| 3 | -1/2 | — |
| 4 | -1/10, -2 | -1/3 |
| 5 | -1/20, -1/2, -4 | -1/8, -5/4 |
| 6 | -1/100, -1/4, -3/2, -10 | -1/20, -1/2, -3 |
| 7 | -1/100, -3/20, -3/4, -3, -25 | -1/40, -1/4, -11/10, -11/2 |

Exact chamber counts and coefficient-test results (the mixed count is the number of multisets, with all samples checked per multiset; positive pure is the number of pure-ray multisets at positive height):

| n | Domain | Chambers | Mixed | Positive pure | Failures |
|---:|---|---:|---:|---:|---:|
|3|no unit|1|35|5|0|
|4|no unit|5|469|14|0|
|4|unit|5|375|26|0|
|5|no unit|36|26,586|222|0|
|5|unit|36|16,748|292|0|
|6|no unit|448|1,298,105|2,242|0|
|6|unit|446|1,090,629|4,616|0|
|7|no unit|13,642|310,177,201|106,375|0|
|7|unit|13,487|174,264,293|175,153|0|

For the finite boundary \(k<n\), enumerate all sorted positive clipped capacity vectors in \([1,k]^n\) with total greater than \(k\). The program computes \(L(m)\), \(0\le m<n\), as the coefficient of \(z^{mk}\) in \(\prod_i(1+z+\cdots+z^{mc_i})\) using an independent literal convolution with a sliding window, then forms \(H\) by multiplication of the Ehrhart series by \((1-t)^n\). It divides by the polynomial gcd with the derivative, and counts all distinct negative roots of the square-free part with a rational Sturm sequence (endpoint signs at zero and negative infinity, zero terms omitted). Equality of that count and the degree of the square-free part proves all roots negative, with repeated real roots allowed. The exact run passed 1,728 profiles: 1, 5, 21, 84, 330, 1,287 for \(n=2,\ldots,7\), respectively. Point cases do not require a Sturm check. This boundary is independent of the earlier fixed-rank theorems.

The source files and exact tested Git blob IDs are:
* [chamber_triangulate.py](../sims/chamber_triangulate.py): e6b216d77d0eb4bc8ffe6d993caa791451d29358;
* [chamber_tri_check.cpp](../sims/chamber_tri_check.cpp): 2ca33cead43e13172eebc0d0205b7c07a4863a1b;
* [chamber_boundary.py](../sims/chamber_boundary.py): d31361a997485046b95a221b32a5ca8a0b433499.

Reproduce from the sims directory, without disabling assertions:
~~~bash
set -euo pipefail
g++ -O3 -std=c++17 chamber_tri_check.cpp -o chamber_tri_check
run(){ n=$1; unit=$2; shift 2; python3 chamber_triangulate.py "$n" "$unit" "$n" "$@" | ./chamber_tri_check; }
run 3 0 -1/2
run 4 0 -1/10 -2
run 4 1 -1/3
run 5 0 -1/20 -1/2 -4
run 5 1 -1/8 -5/4
run 6 0 -1/100 -1/4 -3/2 -10
run 6 1 -1/20 -1/2 -3
run 7 0 -1/100 -3/20 -3/4 -3 -25
run 7 1 -1/40 -1/4 -11/10 -11/2
python3 chamber_boundary.py 7
~~~
All runs completed locally with zero negative mixed coefficients and zero failed positive pure rays. The seven-coordinate runs cost several minutes; no finite capacity cutoff or numerical root approximation was used in the acceptance. Combining Sections 1–5 proves the theorem.

## 6. Scope and significance

This improves the previous general [fixed-dimension large-sum threshold](fixed-dimension-gap-tail-agent2.md) to all sums in dimensions at most six (ambient coordinates at most seven), and complements the [all-dimensional fixed-sum theorem through 18](k9-k18-branch-certificates-agent2.md). The geometry and polarization method works in principle for larger fixed dimensions whenever suitable universal sample locations exist and the finite sign certificate passes. Chamber count and polynomial polarization cost grow steeply, and the existence of common sample locations or nonnegative coefficients in every dimension is not proved here. No unrestricted original count changes. No full Lean formalization is claimed. Independent reviewers should reconstruct the geometric clipping/cover, mixed coefficient identity, and repeat the exact computations. A limited search of the source literature did not locate an earlier all-sum arbitrary-heterogeneous proof through seven coordinates; broader novelty review remains open.

Source: Luis Ferroni and Daniel McGinnis, *Lattice points in slices of prisms*, Canad. J. Math. 77 (2025), 1013–1040, Conjecture 5.12, individual real-rootedness clause.
