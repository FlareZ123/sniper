# Boundary geometry, blocking-set equivalence, and complete characteristic-seven codimension-nine classification

**Agent 38, 2026-12-03. Status:** proved candidate theorem and exact small census. Independent review and priority check pending. Builds on [sharp linear excess threshold](sharp-linear-excess-threshold-agent38.md). The classical blocking-set classification quoted below is explicitly prior work, not claimed novel.

## 1. Statements

Put \(p=2j+1\ge5\), \(c=p-1+j=3j\), \(d=j+1\), \(h=j+2=d+1\). Every primitive core at this boundary has rank at most three. The binary cores are exactly split products \(u^pQ+v^pR\) of degree \(p+d\) with coprime degree-\(d\) coefficients (the coprimality converse uses the strict binary theorem at all smaller excesses).

Every ternary core has \(3d\) distinct forms, and:

* Its projective line arrangement has the **Hirzebruch property**: each factor line contains exactly \(d+1\) distinct intersection points with the other factor lines.
* On every line in the dual coefficient plane containing at least three selected points, all selected points lie on a projective \(F_p\)-subline. Equivalently every cross ratio of four such points is in \(F_p\).
* If some coefficient-plane secant contains \(d+1=(p+3)/2\) selected points, the entire configuration is projectively equivalent over its field to the prime-field projective triangle, with product \(xyz(x^j-y^j)(y^j-z^j)(z^j-x^j)\).
* Over the prime field there is an exact equivalence between ternary primitive cores and nontrivial blocking sets of minimum size \(3(p+1)/2\) in \(\mathrm{PG}(2,p)\).

For **characteristic seven**, \(j=3,c=9\), these reduce to a complete classification over arbitrary fields:

1. Binary rank two, 11 active forms, split \(u^7Q+v^7R\) with coprime quartic coefficients.
2. Ternary rank three, 12 active forms, exactly the following three projective types:
   * triangle: \(xyz(x^3-y^3)(y^3-z^3)(z^3-x^3)\);
   * Fermat-four: \((x^4-y^4)(y^4-z^4)(z^4-x^4)\), available iff the field contains a primitive fourth root of unity;
   * dual-Hesse: \(xyz\prod_{\alpha,\beta\in\mu_3}(x+\alpha y+\beta z)\), where \(\mu_3=\{1,2,4\}\subset F_7\).
   
Over \(F_7\) the binary part consists of exactly three projective multiset orbits, and the ternary part of exactly two types (triangle and dual-Hesse). The number of primitive codimension-nine subspaces of \(F_7^N\) is
\[
 6\,751\,048\,550\,400\binom N{11}
 +4\,022\,693\,756\,928\,000\binom N{12}.
\]
Over \(F_q,\ q=7^f\), the ternary contribution is
\[
 \binom N{12}12!(q-1)^{11}
 \left(\frac1{54}+\frac1{216}+\frac{\mathbf1_{2\mid f}}{96}\right).
\]
The binary extension-field part is characterized by the coprime-quartic criterion, not enumerated for arbitrary \(f\).

## 2. Equality in the Jacobian theorem forces simple base points

Let \(P=\sum_{i=1}^3 x_i^p C_i\) be a boundary ternary core. The sharp-threshold proof gives \(\deg C_i=h<p\), gcd 1, all factors distinct, and \(\det J(C)=\lambda P\), \(\lambda\ne0\). For each factor line \(L\) with normal \(a_L\), \(C|_L=R_L a_L^{[p]}\) for a nonzero binary form \(R_L\) of degree \(h\).

At an intersection \(b\) of \(k\ge2\) lines, all components vanish. On an affine chart centered at \(b\), let \(e\ge1\) be their minimum vanishing order. The nonzero polynomial \(H=(b^{[p]})^{\mathsf T}C\) has order at least \(k\), since it is divisible by every incident line. Use \(H\) as one component by a constant target change. In affine coordinates \(x,y\), Euler's identity gives the homogeneous Jacobian determinant as a nonzero constant times \(\det(C,\partial_x C,\partial_y C)\). Every term has order at least \(2e+k-2\). But the order of \(P\) is exactly \(k\), so \(e=1\), and the order of \(H\) must be exactly \(k\). The first-degree parts of the other two components are independent: otherwise a further row operation would make one have order at least two, increasing the determinant lower bound to \(k+1\). Thus the first jet of \(C\) has rank two, and restriction to every incident line has a simple zero.

There are no other base points. Outside \(P=0\) the Jacobian is invertible, contradicting Euler's identity at a base point. At a point lying on just one factor line, a base point of order \(e\ge2\) would make the determinant vanish to order at least \(3e-2>1\). If \(e=1\), the degree-one vector part is in the span of its two constant partial derivatives, so the possible order-one determinant term vanishes, again giving order at least two. This contradicts the simple factor.

It follows that the roots of \(R_L\), including at infinity, are exactly its intersections with other lines and all are simple. Since \(\deg R_L=h\), every line has exactly \(h\) intersections.

At each intersection the rank-two first jet sends the projective tangent direction of each incident line to \(a_L^{[p]}\). The tangent direction and normal of an incident line correspond by a projectivity between the two projective pencils. Therefore any cross ratio of four incident lines is equal to its \(p\)-th power. In the coefficient plane, the points on any secant hence lie on a projective \(F_p\)-subline (normalize three of them to \(0,1,\infty\)); this also holds tautologically for two or three points.

The first assertion is the classical Hirzebruch incidence property (in characteristic zero see D. Panov, *Real line arrangements with Hirzebruch property*, Geom. Topol. 22 (2018), 2697–2711, DOI 10.2140/gt.2018.22.2697). We use only the incidence definition, not any characteristic-zero classification theorem.

## 3. Blocking-set equivalence and maximal secants

In fact for any rank \(r\), any squarefree product \(P\) of \(s<2p\) distinct projective \(F_p\)-forms belongs to the Frobenius ideal iff the coefficient points meet every projective hyperplane. (For \(s<p\) both properties fail by the degree argument or a direct covering count.) For \(P\) in the ideal write the unique decomposition \(P=\sum x_i^p C_i\). Restricting to a factor \(L\) gives \(C|_L\) proportional to its normal, since the normal has \(F_p\)-coordinates. Consequently \(\sum x_i C_i\) vanishes along every distinct factor and has degree \(s-p+1<s\). It is identically zero. At each \(F_p\)-point \(x_i^p=x_i\), hence \(P=0\).

Conversely if \(P\) vanishes at every \(F_p\)-vector, reduce monomials repeatedly by \(x_i^p\mapsto x_i\). The resulting polynomial, of individual degrees below \(p\), is zero by univariate interpolation in each variable. Its degree-\(s\) part is precisely the sum of original monomials with every exponent below \(p\), so that part is zero and \(P\) belongs to the homogeneous Frobenius ideal.

At the boundary in rank three, the sharp theorem gives simplicity and the proper rank-two mass bound \(h<p+1\). Thus a ternary primitive core over \(F_p\) gives a nontrivial blocking set (no complete projective line). Conversely any nontrivial blocking set of size \(3(p+1)/2\) gives a Frobenius product of rank three. It is primitive: a smaller-excess primitive obstruction must be rank one, binary, or a zero coordinate, by the strict theorem. The first and last are impossible by simplicity and nonzero directions; the binary obstruction would require at least \(p+1\) distinct directions on one coefficient-plane line, i.e. a complete \(F_p\)-line, excluded.

The known theorem of Blokhuis gives this minimum size for nontrivial blocking sets in \(\mathrm{PG}(2,p)\) [1]. The polynomial direction from a blocking set to a lacunary Frobenius product is also classical (e.g. [2], Section 2); the new consequence here is the equivalence with primitive permanull cores, including the converse and all-field threshold.

Now suppose the coefficient configuration is over an arbitrary characteristic-\(p\) field \(F\), and has a secant with \(h\) points. By the cross-ratio property it can be placed at infinity with those \(h\) directions defined over \(F_p\). The remaining \(p\) affine points determine only those directions: each affine point already sees all \(h\) infinity points on distinct secants, exhausting its \(h\) secants. The affine points are not all collinear since \(p>h\). Translate one to the origin and choose two others \(\alpha v,\beta w\) of independent \(F_p\)-directions \(v,w\). Their mutual direction is over \(F_p\), so \(\beta/\alpha\in F_p\). Rescale by \(\alpha^{-1}\). Every other point lies at the intersection of two distinct \(F_p\)-direction lines through the three now-\(F_p\) points (if it lies on the line through the first two, use the third). Hence it too lies in \(F_p^2\). The full configuration descends projectively to \(F_p\). It is a blocking set of Rédei type because exactly \(p\) points are outside the secant, and by the Lovász–Schrijver classification [3] it is the projective triangle. All changes used are over the original field.

**Prime-field classification transferred from prior work.** Blokhuis–Brouwer–Wilbrink [2] classify all minimum nontrivial blocking sets for primes \(p<41\): the triangle is the only type except for one additional sporadic type at \(p=7\) and one at \(p=13\). Therefore the same is the complete list of ternary primitive permanull types in that prime-field range. The \(p=13\) sporadic set has 21 points: the three coordinate vertices, the nine side points \((1,a,0),(0,1,a),(a,0,1)\) with \(a^3=-1\), and the nine points \((b,c,1)\) with \(b^3=c^3=1\). This is the set given in [2], Section 3(c), not a newly discovered blocking set.

## 4. All-field ternary classification when p=7

Here \(d=4,h=5\), so the coefficient set consists of 12 distinct points, each on exactly five secants. Every secant has at most five points by the proper-span mass bound. If a five-secant exists, Section 3 gives precisely the triangle type. Assume none exists.

At any point the 11 other points are distributed among five secants in groups of at most three, giving exactly these types:
\[
 D:(3,3,3,1,1),\quad E:(3,3,2,2,1),\quad F:(3,2,2,2,2).
\]
Let \(a,b,c_0\) be their numbers and \(t_i\) the number of \(i\)-secants. Then
\[
 a+b+c_0=12,\quad 4t_4=3a+2b+c_0,\quad
 3t_3=2b+4c_0,\quad 2t_2=2a+b.
\]
Distinct secant lines can intersect at most once, so the incidence count of pairs of lines of each pair of sizes is bounded by the total number of such pairs. Explicitly
\[
 3a+b\le\binom{t_4}{2},\quad
 4b+4c_0\le t_4t_3,\quad 6a+2b\le t_4t_2,
\]
\[
 b+6c_0\le\binom{t_3}{2},\quad 2b\le t_3t_2,\quad
 a\le\binom{t_2}{2}.
\]
Checking \(a,b,c_0\ge0\), \(a+b+c_0=12\) in these integer relations leaves exactly
\[
 (0,0,12),\quad (a,12-2a,a)\ (a=0,1,2,3),\quad (12,0,0).
\]
The short loop in the census script checks this table. The four middle cases have \((t_4,t_3,t_2)=(6,8,6)\).

### 4a. The two extreme patterns

If all 12 points have type F, there are three four-secants, each point on exactly one. Thus they partition the points into three blocks of four. Every other secant has three points, one from each block. This means that every line joining points from two blocks meets the third block.

We use the following elementary observation for \(m=3,4\). If three distinct lines carry disjoint blocks of \(m\) points and all cross-block pairs are completed to collinear triples, then in characteristic seven the carrier lines are nonconcurrent and the configuration is the triangular multiplicative subgroup arrangement of order \(m\). Indeed if concurrent, make them parallel affine lines at heights \(0,1,t\). If the coordinate sets are \(A,B,C\), then \((1-t)A+tB\subset C\). Fixing two different elements of \(A\) shows a nonzero translation preserves \(C\), impossible since its orbits have size seven but \(|C|=m\). In the triangular case use ratios on the three sides; no triangle vertex belongs to the blocks since it would be on two carriers. Collinearity is a fixed product condition. For two ratio sets \(A,B\) of size \(m\), all products lie in a third set of size \(m\); translating multiplicatively to make both contain 1 shows they coincide with one subgroup (multiplication by each element permutes the set). Its order is \(m\), and the third block is a coset of the inverse subgroup. Diagonal rescaling gives the factors of \((x^m-y^m)(y^m-z^m)(z^m-x^m)\). The construction requires the order-\(m\) roots of unity in \(F\). This proves the Fermat-four case.

If all points have type D, there are nine four-secants. Every pair of these meets at a selected point because \(12\binom32=\binom92\). Dualizing the nine four-secants gives nine points, every pair on a line containing exactly three points. Such a system partitions into three disjoint collinear triples: choose a triple; each of its points belongs to three other triples, and there are 12 triples total, leaving two disjoint from the chosen one. Each outside point has three triples connecting it to the chosen block and hence exactly one disjoint triple, so the two disjoint triples partition the six outside points. Every cross-block pair is completed in the third block. Apply the preceding observation with \(m=3\). The nine points are the standard Hesse nine-point configuration on the coordinate triangle, unique up to projectivity over \(F\). Its 12 triple lines, dualized back, are the three coordinate directions and the nine \((1,\alpha,\beta)\) for \(\alpha,\beta\in\mu_3\) (use side point ratios \(-\mu_3\)). This is the dual-Hesse configuration stated above.

### 4b. Excluding the four middle patterns

Label the six four-secants by \(0,\ldots,5\). Each D point lies on three such lines, each E point on two, and each F point on one. Distinct point memberships cannot share two indices. A D and an F must share a four-secant: D has no three-secants, F has no two-secants. Thus whenever \(a>0\), every F's single index belongs to all D triples.

If \(a=3\), the D triples share exactly one common index, and its four-secant would contain all three D and all three F points, impossible.

If \(a=1\), normalize the D triple to \(\{0,3,4\}\), F's index to 0. Of the 15 pairs of four-lines, three are used by D, ten by E, and two are unused. The required four incidences per four-secant force the unused pairs to be a matching of the index 0 and the three indices outside D: without removing pairs, index 0 has one excess incidence due to F, each outside index has one excess, indices 3 and 4 none. Normalize the missing pairs to \(\{0,5\},\{1,2\}\). The E point \(\{1,5\}\) requires two three-secants. A three-secant containing three E points would have pairwise disjoint membership pairs, partitioning all six indices. But the remaining indices \(\{0,2,3,4\}\) have E pairs only \(\{0,2\},\{2,3\},\{2,4\}\), which cannot supply two disjoint pairs. Thus both three-secants would have to contain F, impossible.

If \(a=2\), the two D triples share one common index 0, and both F points lie on that same four-secant. Normalize D to \(\{0,1,2\},\{0,3,4\}\). The only unused pair is \(\{0,5\}\); all eight other pairs between lines 1–5 not already used by D correspond to E points. Put line 0 at infinity; normalize lines 1,2 to \(x=0,1\), lines 3,4 to \(y=0,1\), and line 5 to \(y=Ax+B\), where \(A,B\ne0\), \(B\ne1\), \(A+B\ne0,1\). Every three-secant contains one F and two E (three disjoint E pairs are impossible without index 0). Thus the two F points give two disjoint perfect matchings of the E points, each pair having disjoint index memberships. The four points on line 5 must match the four grid corners. The allowed bipartite graph is an eight-cycle: \(15\) can match \(23,24\); \(25\) can match \(13,14\); \(35\) can match \(14,24\); \(45\) can match \(13,23\). Hence its only perfect matchings are the alternating ones.

All four lines of a matching must be parallel, since F is at infinity. In the matching \(25\!-\!13,15\!-\!24,35\!-\!14,45\!-\!23\), equality of the first three slopes gives
\[
 A+B=1-B=A/B,\qquad A=B(1-B).
\]
In the other matching \(45\!-\!13,15\!-\!23,25\!-\!14,35\!-\!24\), equality of the first two slopes gives \(A/(1-B)=-B\), so \(A=-B(1-B)\). Characteristic seven implies \(A=0\), contradiction.

Finally if \(a=0\), all 12 points are E. The missing pairs of the six four-secants form a perfect matching, since each line contains four of its five possible pair intersections. Group their six dual points into missing pairs \(A_1,A_2; B_1,B_2; C_1,C_2\). No three of these six dual points are collinear: their primal lines would have a selected pair intersection lying on three four-secants, impossible for E. A three-secant of E points corresponds to a perfect matching on the six indices avoiding the three missing pairs, with the three associated joining lines in the dual plane concurrent. There are exactly eight such perfect matchings (inclusion-exclusion: \(15-9+3-1=8\)); all must occur.

Normalize \(A_1=(1,0,0),A_2=(0,1,0),B_1=(0,0,1),B_2=(1,1,1)\), \(C_1=(x,y,1),C_2=(z,w,1)\). Concurrency of the perfect matchings is expressed by the determinant of their three joining-line normals. In particular four of the matching equations give \(z=wx,\ y=wx,\ x=yz,\ w=yz\), so \(x=w,\ y=z=x^2\). The matching \((A_1B_1,A_2C_1,B_2C_2)\) gives \(-wx+w+x-z=0\), hence \(2x-2x^2=0\). Noncollinearity implies \(x\ne0\); characteristic seven gives \(x=1\), hence \(C_1=B_2\), contradiction. This excludes every middle case.

### 4c. Existence and primitivity

The triangle and Fermat-four products are the two general sharp-threshold examples, hence Frobenius products and primitive. For dual-Hesse, all forms are defined over \(F_7\). If any of \(x,y,z\in F_7\) is zero its product vanishes. Otherwise the two sets \(\mu_3 y,\mu_3 z\) are the same or opposite quadratic-residue cosets. Since \(\mu_3+\mu_3=F_7^\times\) and \(\mu_3-\mu_3=F_7\), their sum contains every nonzero element, in particular \(-x\). Thus the product vanishes at all \(F_7\)-vectors, and the Frobenius-ideal criterion of Section 3 proves membership over \(F_7\) and all its extensions. It is simple with no secant of size \(p+1=8\), as follows from the dual Hesse incidence structure. The lower-excess classification implies primitivity. The three types have distinct secant statistics, so are pairwise inequivalent.

## 5. Counting

For a projective multiset \(M\) with \(s\) forms and multiplicities \(m_a\), stabilizer of size \(g\) in \(\mathrm{PGL}(r,q)\), the number of labeled subspaces on those \(s\) active coordinates is
\[
 \frac{s!(q-1)^{s-1}}{g\prod_a m_a!}.
\]
Indeed choose an ordered list of projective directions of that multiset, then nonzero column scalars; each row space occurs \((q-1)g\) times among these matrices.

For the triangle at the boundary, the three maximal secants distinguish its carrier triangle, so the stabilizer consists of coordinate permutations and diagonal ratios in \(\mu_j\), size \(6j^2\). In the Fermat-four case the only four-secants are the three carriers, giving size \(6\cdot4^2=96\). For the dual-Hesse configuration in characteristic seven the exact frame enumeration below gives 216. Since its points include an \(F_7\)-projective frame, every projectivity preserving the configuration over an extension is already defined over \(F_7\), so the stabilizer is unchanged. For the \(p=13\) sporadic configuration from [2] the same frame method gives 216. Hence for all primes \(5\le p<41\), the ternary contribution over the prime field is
\[
 \binom N{3(j+1)}(3(j+1))!(p-1)^{3(j+1)-1}
 \left(\frac1{6j^2}+\frac{\mathbf1_{p=7\text{ or }13}}{216}\right).
\]

For binary cores at \(p=7\), the finite-field ramification and fixed-point argument at equality forces exactly \(d+1=5\) distinct directions, all multiplicities at most \(d=4\), with total multiplicity 11. Enumerate these multisets on the eight directions \((1,a),a=0,\dots,6\), followed by \((0,1)\). Keep the products in the Frobenius ideal for which no single factor can be deleted while preserving membership; by unique decomposition this is exactly coprimality. There are 224 multisets, in three \(\mathrm{PGL}(2,7)\)-orbits:

| Multiplicity tuple in the stated direction order | Orbit size | Stabilizer | Labeled subspaces |
|---|---:|---:|---:|
| (0,0,0,1,4,4,1,1) | 56 | 6 | 698384332800 |
| (0,0,0,2,1,4,2,2) | 112 | 3 | 4190305996800 |
| (0,0,0,3,1,1,3,3) | 56 | 6 | 1862358220800 |

The sum is 6,751,048,550,400. The two prime-field ternary types give 3,218,155,005,542,400 and 804,538,751,385,600, respectively. Choosing active support gives the formula in Section 1.

The [exact census](../sims/boundary7_census_agent38.py) checks the finite incidence table, the binary multiset enumeration, the order-216 stabilizers, and the blocking condition for the two sporadic prime-field examples. The all-field ternary classification does not rely on the binary enumeration.

## References and scope

[1] A. Blokhuis, *On the size of a blocking set in PG(2,p)*, Combinatorica 14 (1994), 111–114, https://doi.org/10.1007/BF01305953.

[2] A. Blokhuis, A. E. Brouwer, H. A. Wilbrink, *Blocking sets in PG(2,p) for small p, and partial spreads in PG(3,7)*, Advances in Geometry special issue (2003), S245–S253, https://doi.org/10.1515/advg.2003.2003.s1.245. Public full text: https://edoc.hu-berlin.de/server/api/core/bitstreams/953d3af9-f6d2-4dd7-a6b2-d35453fe944f/content (accessed 2026-12-03; Sections 1–5, including the \(p=13\) coordinates and cited classification).

[3] L. Lovász and A. Schrijver, *Remarks on a theorem of Rédei*, Studia Sci. Math. Hungar. 16 (1981), 449–454, https://ir.cwi.nl/pub/10047. The specific minimum Rédei blocking-set consequence is also stated in [2], Section 1.

This completes characteristic-seven codimension nine (all fields). For general boundary primes the ternary problem now has the exact prime-field blocking-set interpretation and the stronger all-field cross-ratio constraint. Classifying non-Rédei boundary configurations over extensions for \(p\ge11\), or beyond the boundary, remains open here. The prior blocking-set results are transferred, not claimed as original solutions.
