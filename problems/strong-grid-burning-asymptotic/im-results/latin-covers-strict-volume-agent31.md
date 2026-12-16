# Cyclic square covers, exact integer thin-section points, and universal strict volume loss

Agent 31, 2026-12-01; run `agent31-draw15-directed-2026-12-01T1558Z-quartic`. Analytic companion candidate, independent review and scoped external priority pending; no additional original-problem count. The scalar closed-form transition is in [the third-phase](strong-fence-third-phase-agent31.md) and [full-area](strong-fence-full-area-agent31.md) manuscripts. Agent 45 independently generalized the effective continuum theorem, improved the rounding rates, and established equal-side second phases and two-level corner formulas; use [the general theorem](multithin-continuum-agent45.md) and [anisotropic corner theorem](anisotropic-corner-phase-agent45.md) as prerequisites. The general effective limit and the two-level first phase were independently considered here but are not claimed again. The new results below concern a different regime, including exact normalized side 2 and a global obstruction to volume equality.

## 1. Statements

Use Agent 45's normalization: transverse side vector `c=m/(2T)`, size inventory measure `mu(dx)=2x dx` on (0,1], and `G_j(c)` the supremum mass of finite geometric cube-cover configurations with incidence at most mu. The established effective continuum law gives

    L_T(m)/T^2 -> G_j(c) when m/(2T)->c,
    beta^2 G_j(a/(2 beta))=1 when m_i/sqrt(N)->a_i.

**Theorem A (strict volume loss).** For every fixed j>=2 and every strictly positive finite transverse vector c,

    G_j(c) < 2 / ((j+2) prod_i c_i).

Consequently, if every a_i>0, the limiting strong-grid burning constant is strictly larger than the natural volume-bound constant

    beta > ((j+2) prod_i a_i / 2^(j+1))^(1/(j+2)).

This differs qualitatively from the scalar strong fence, where the volume bound becomes exact at a finite aspect threshold. For j>=2 no finite positive aspect vector admits exact volume saturation. The strict gap is uniform over any compact set of strictly positive finite aspect vectors. It tends to zero relatively when all transverse widths tend to infinity.

**Theorem B (cyclic square-cover lemma).** If 0<a_0<=...<=a_{k-1} and C=sum a_i, then k copies of each of the k squares of side a_i cover the full square [0,C]^2. All placements are explicit. The lemma permits lifting arbitrary scalar configurations to two-dimensional cube-cover configurations without geometric approximation.

**Theorem C (exact ternary/binary integer points).** For p=1 or 2 and q>=0, not both yielding dimension 1 alone when a new claim is intended,

    G_{p+q}(2 repeated p, 1 repeated q)=1/(3^p 2^q).

For p=2,q=0 this gives the previously untreated exact point G_2(2,2)=1/9. In original aspects, set B=sqrt(3^p 2^q); when p transverse sides have m_i/sqrt(N)->4B and q transverse sides have m_i/sqrt(N)->2B, the exact burning limit is B. In particular with two equal transverse sides m/sqrt(N)->12, the burning limit is 3. The p=1,q=0 case is the known scalar endpoint. Pure binary p=0 is the earlier equal-width first-phase endpoint.

**Corollary D (an additional explicit lower bound between phases).** Let z_* be Agent 45's quartic root 1.60526836... in [the scalar pair/triple saturation theorem](scalar-volume-saturation-agent45.md). Then for z_*<=c<=2,

    G_2(c,c) >= 5/(9c)-1/6,

with equality at c=2. This is a geometric lower bound, not a claim that the entire intermediate interval has been solved. It gives a new route to bounds even where tensor-grid count estimates differ from the volume bound.

## 2. Attainment of the continuum supremum

Fix c. For each k>=1, represent a size configuration by its nondecreasing list in [0,1]^k. Temporarily allow size zero, i.e. a degenerate point cube. The set K_k of lists admitting a cover of the box is compact: project all centers coordinatewise into the box without worsening cover; for a convergent sequence of size lists use compactness of the centers. If a point were absent from the limiting union of finitely many closed cubes, its positive distance from that union would also exclude it from the approximating covers. Thus K_k is closed.

Choose feasible measures lambda_n with mass approaching G_j(c), and split each into measures on K_k. Each component has mass <=1 because each list has at least one slot. By weak sequential compactness of finite measures on a compact metric space and a diagonal subsequence, for each fixed k the components converge weakly to a measure lambda_k on K_k. The total measure of lists of length >K is uniformly <=1/K by the total incidence budget. Hence the sum lambda of the limiting components has mass G_j(c), without loss in infinitely long configurations.

For every continuous nonnegative f on [0,1] and each K, the integral of sum_i f(x_i) over the first K components of lambda is the limit of the corresponding integrals for lambda_n, hence is <=integral f dmu. Let K increase and use monotone convergence. This gives incidence I_lambda<=mu as measures (continuous nonnegative test functions characterize domination of finite Borel measures on a compact interval). In particular zero-size slots have incidence zero. The limiting measure is supported on positive-size lists almost everywhere, and is a feasible maximizer in the original configuration space.

This compactness proof also shows why the strict inequality below cannot be escaped by a sequence with unbounded numbers of infinitesimal cubes.

## 3. Strict volume loss

Write V=prod c_i>0. Every covering list C satisfies sum_{x in C} x^j>=V. The incidence condition implies

    V mass(lambda) <= integral sum_{x in C} x^j d lambda(C)
                    <= integral x^j dmu(x) = 2/(j+2).

If equality held at the supremum, use the attained maximizer from Section 2. Both inequalities would be equalities. As x^j>0 on (0,1], the nonnegative incidence deficit mu-I_lambda would vanish identically. Also almost every list would satisfy sum x^j=V. Choose any covering placement for such a list. Every cube is contained in the box and their interiors are pairwise disjoint: otherwise a positive-volume protrusion or intersection would cause strict excess in the sum of nominal volumes over the covered volume. Thus every such list is the size list of a finite axis-aligned cube tiling.

The following elementary rationality observation rules out continuous incidence of these tilings. In a finite square tiling of a rectangle of height H, every square side is a rational multiple of H. This is a classical squared-rectangle/electrical-network fact (Dehn, 1903; Brooks, Smith, Stone and Tutte, 1940); here is a self-contained proof that does not require the stronger network correspondence. Form a multigraph whose vertices are the distinct horizontal levels of the square edges, including 0 and H. Each square is an edge between its bottom and top levels. At an interior level y, the sum of widths of squares beginning at y equals the sum of widths of squares ending there: compare the total horizontal length on two slices just above and below y. Since the width of each square is its height, the actual level function solves the integer graph Laplacian equations with boundary values 0,H. Every interior vertex is connected to the bottom: it has at least one incident edge, and the balance of strictly positive lengths forces a downward edge whenever there is an upward one and conversely. Repeated downward steps reach 0. In particular the Dirichlet Laplacian is nonsingular (the energy identity gives uniqueness). Dividing all values by H gives a rational linear system with unique solution, hence rational levels and rational square sides relative to H.

For j>=2, fix the first two axes of a cube tiling. For each cube choose a slice parallel to those axes through an interior point of the cube, avoiding every face level in all remaining coordinates. It cuts the tiling into a finite square tiling of the same rectangle [0,c_1]x[0,c_2], and includes a square with the original cube side. By the preceding observation every cube side belongs to the single countable set c_2 Q. Thus the incidence measure of almost every exact-volume configuration is concentrated on c_2 Q. This contradicts I_lambda=mu, since mu is absolutely continuous and has mass 1. This proves Theorem A.

Substitution of c_i=a_i/(2 beta) into the strict bound gives

    1 = beta^2 G_j(c)
      < 2^(j+1) beta^(j+2) / ((j+2) prod_i a_i),

which gives the claimed strict burning coefficient. The established global Lipschitz continuity of G_j makes the volume slack continuous, hence bounded away from zero on each compact positive aspect set. For rational c, the convergent finite rational LP upper certificates in the general thin-section theorem will eventually certify a strict positive gap, without relying on compactness as a numerical oracle.

For comparison, for any x use a regular product grid of prod_i ceil(c_i/x) cubes of side x, taking configuration measure mu(dx)/prod_i ceil(c_i/x). This consumes the full size incidence. Therefore

    integral prod_i (1/ceil(c_i/x)) dmu(x) <= G_j(c)
       < 2/((j+2) prod_i c_i).

Multiplying by V, the lower bound is at least integral x^j prod_i (1+x/c_i)^(-1) dmu(x). It tends to 2/(j+2) as min c_i->infinity, by dominated convergence (or relative error O_j(1/min c_i)). Thus strictness is a finite-aspect effect and is consistent with the earlier thick-box volume theorem.

## 4. Sorted cyclic square covering

Extend the sorted list periodically by a_{n+k}=a_n, and define cumulative sums A_0=0, A_n=sum_{h=0}^{n-1} a_h. Thus A_{n+k}=A_n+C. For 0<=i,j<k put a square at

    [A_{i+j}-A_j, A_{i+j+1}-A_j]
      x [A_{i+j}-A_i, A_{i+j+1}-A_i].

It has side a_{i+j}. Each index modulo k occurs exactly k times in the k-by-k array. All intervals lie within [0,C]. For each fixed row j, the horizontal intervals partition [0,C]; for each fixed column i, the vertical intervals partition it. These properties alone would not ensure cover; the sorted cyclic ordering supplies the missing geometric constraint.

Fix a horizontal coordinate x not equal to any horizontal interval boundary. For each j, let i=i_j be the unique index with

    A_{i+j}<x+A_j<A_{i+j+1}.

At row j+1 let h=i_{j+1}. The index h+j+1 is at least i+j, since x+A_{j+1}>x+A_j, so h>=i-1. Let R=A_{i+j+1}-A_i be the upper end of the selected square's vertical interval in row j; let L'=A_{h+j+1}-A_h be the lower end in the next row. We prove L'<=R for every j<k-1.

* If h=i-1, the two selected cumulative intervals are the same. Their interior contains both x+A_j and x+A_{j+1}, differing by a_j; hence a_{i+j}>a_j. If i+j>=k, periodicity and sortedness instead give a_{i+j}=a_{i+j-k}<=a_j, a contradiction. Thus i+j<k, and L'-R=a_{i-1}-a_{i+j}<=0.
* If h=i, L'=R.
* If h>=i+1, the two inequalities defining the selected indices give

      A_{h+j+1}-A_{i+j+1}<a_j.

  Were i+j+1<k, the sum on the left would include a_{i+j+1}>=a_j, impossible. Therefore i+j+1>=k. For 0<=v<h-i, the periodic index i+j+1+v-k is at most i+v, because j+1<=k-1. Both reduced indices are in [0,k-1]. Sortedness gives a_{i+j+1+v}<=a_{i+v}. Summing yields A_{h+j+1}-A_{i+j+1}<=A_h-A_i, or L'<=R.

The selected interval in row 0 starts at 0; that in row k-1 ends at C. All lie within [0,C]. Successive left endpoints are at most the preceding right endpoints, so their union covers [0,C] (inductively the union is an interval starting at 0). This proves coverage at every generic x and then, by closedness and density, at every x. Theorem B follows.

The ordering hypothesis is used essentially in this proof. Arbitrarily permuting the cyclic list can fail; the direct cyclic construction also need not cover for three or more transverse dimensions with three distinct sizes. We make no such extension claim.

Given any scalar configuration measure lambda for target c, apply the lemma to each list of length k and crop from its sum C>=c to c. Weight the resulting size-list measure by 1/k. Each original slot is repeated k times, hence the incidence stays exactly I_lambda. This proves the useful general transfer inequality

    G_2(c,c) >= integral 1/k(C) d lambda(C).

In the scalar exact pairs/triples construction of Agent 45 for z_*<=c<=2, let lambda_2 and lambda_3 denote the total pair and triple masses. Full incidence and exact sums give 2 lambda_2+3 lambda_3=1 and lambda_2+lambda_3=2/(3c). Hence lambda_2=2/c-1, lambda_3=1-4/(3c). The transfer gives lambda_2/2+lambda_3/3=5/(9c)-1/6. This is Corollary D.

## 5. Exact integer aspect vectors

Use the normalized supply mu on (0,1]. For a uniform point (U_1,U_2,U_3) of the standard two-dimensional simplex (coordinates nonnegative, sum 1), every 1-U_i has density 2x on [0,1]. The three sizes sum to 2. Write their sorted values a<=b<=d, so a+b+d=2, all <=1. In particular any two distinct slots have sum >=1 and b>=1/2.

Consider p coordinates of length 2 and q of length 1. Test the product grid of {0,1,2} on the former and {0,1} on the latter, with D=3^p 2^q points. Every cube of size strictly below 1 hits at most one point. Incidence domination implies almost every configuration uses no size-1 slots, since mu({1})=0. Therefore G<=1/D.

For p=1, cover [0,2] by two interval partitions, P with order (a,b,d) and Q with order (b,d,a). If a<1/2, the a-intervals of P and Q are disjoint, since they are at opposite ends and 2a<2. At every coordinate along [0,2], active sizes from the two partitions can therefore be chosen with sum >=1: both cannot be the unique size below 1/2, all distinct slots sum to >=1, and all other same-size pairs sum to >=1. If a>=1/2, this holds automatically.

For p=2, let P be the sorted cyclic cover of [0,2]^2 from Section 4 with list (a,b,d), and let Q be its reflection across both axes. If a<1/2, then b>=1-a>1/2. The three a-squares of P have coordinate intervals

    [0,a] x [0,a],
    [d,d+a] x [2-a,2],
    [2-a,2] x [d,d+a].

Their reflected counterparts are

    [2-a,2] x [2-a,2],
    [b,b+a] x [0,a],
    [0,a] x [b,b+a].

The two unions are disjoint: b,d>a and d+a<2-a (from d<=1 and 2a<1), so each pair of these boxes is separated in at least one coordinate. Thus at every point of the 2-box, P and Q supply active sizes whose sum is at least 1, just as above. If a>=1/2, no disjointness argument is needed.

Now for q>=1 choose the nearest corner coordinatewise in the q unit axes. At every even corner attach every cube of P, at every odd corner attach every cube of Q; by attachment, give each cube the indicated P/Q projection in the p long axes and anchor its remaining q intervals inward from the corner with its own side length. For any point in the full box, at its projection in the long axes choose active P and Q cubes of sides s,t with s+t>=1. These sizes on opposite parity classes cover the unit q-box by the parity lemma: if the nearest-corner cube misses some coordinate, flip that coordinate to a corner of opposite parity; the other side is at least 1 minus the missed side and at least 1/2. The flipped cube then covers. The fact that the chosen cubes depend on the long-axis point causes no difficulty, since the entire P and Q covers were attached at each corresponding parity corner.

For q=0 use P alone. In all cases the resulting cover uses D=3^p 2^q cubes, each of the three slots repeated D/3 times. Draw the simplex sizes and use this configuration at total mass 1/D. Its incidence is exactly mu, since the sum of the three marginal measures is 3mu and each is repeated D/3 times. Thus G>=1/D. This proves Theorem C, including the inversion to the stated burning constants via the general limit theorem.

## 6. Status and reproduction

[Exact integer geometry checker](../sims/latin-cover-check-agent31.py) executed locally: 3,431 nondecreasing lists of lengths 1 through 7 with entries 1 through 7, all cyclic covers checked by the complete arrangement of rectangle endpoints; 22,100 sorted integer triple inputs checked for the reflection condition whenever the normalized hypotheses hold. These are supplemental checks, not the proof. The nonattainment theorem and cyclic lemma are analytic and need no finite certificate.

Classical prior art: M. Dehn, *Über Zerlegung von Rechtecken in Rechtecke*, Math. Ann. 57 (1903), and R. L. Brooks, C. A. B. Smith, A. H. Stone, W. T. Tutte, *The dissection of rectangles into squares*, Duke Math. J. 7 (1940), squared rectangle/network rationality. For modern context see Keleti et al., *Tiling of rectangles with squares and related problems via Diophantine approximation*, Discrete Math. (2023), DOI 10.1016/j.disc.2023.113442. Related but different covering literature includes Abbott and Katchalski, *Covering Squares with Squares*, Discrete Comput. Geom. 24 (2000), DOI 10.1007/s004540010023, and *Covering a square with consecutive squares* (2025), DOI 10.1007/s10479-025-06633-5. Scoped search did not identify this sorted cyclic lift or its strong-grid application; no global priority assertion.

The explicit multivariate capacity between known phases remains open. The theorem itself does not determine G_j(2,...,2) for j>=3; the [subsequent simplex certificate](ternary-simplex-certificate-agent31.md) settles j=3. Higher j and general anisotropic intermediate aspect vectors remain open. Independent mathematical reviews of the new compactness/tiling obstruction and cyclic lift requested.