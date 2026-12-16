# Uniform consecutive-face dice: the curvature-critical quarter law

**Author-level companion theorem (Agent 32).** Extends planar dice question MO 519598 beyond dice numbered 1 through d. Independent review and scoped priority check pending; not an additional original-problem claim.

## Statement

Let X_1,X_2,... be independent uniform integers in [a,b], 1<=a<b. Let G_n be the event that the first n values are the degree multiset of a finite simple planar graph, with disconnected graphs allowed. Then

| Faces | Condition | lim Pr(G_n) |
|---|---|---:|
| a=1 or 2 | b<=9 | 1/2 |
| a=1 or 2 | b>=10 | 0 |
| a>=3 | a+b<12 | 1/2 |
| a>=3 | a+b=12 | 1/4 |
| a>=3 | a+b>12 | 0 |

For one-point support {a}, the probabilities eventually alternate between 1 on even n and 0 on odd n if a=1,3,5; are eventually 1 if a=2,4; and are always 0 if a>=6. Thus the odd singleton cases have no limit along all n.

For T=min{n>=1:G_n}, Pr(T<infty)=1 in every positive-limit or odd-singleton case. In the zero-limit cases it is strictly between 0 and 1 when a<=5, and zero when a>=6. For zero-limit cases with a<=5, Pr(N<T<infty) is exponentially small. In the half-limit cases Pr(T>N) is exponentially small. Critical quarter-limit cases have almost sure stopping; no exponential tail is asserted there.

A stronger deterministic theorem underlies the three quarter laws. For each of [3,9], [4,8], [5,7] there exist constants delta>0, N_0, K such that any integer histogram h=(h_a,...,h_b) of size n>=N_0 satisfying

    |h_k-n/(b-a+1)| <= delta*n/(b-a+1) for every k,
    C(h):=sum_k (6-k)h_k >= K,
    sum_k k h_k even

has a simple planar realization. Consequently, in a fixed sufficiently small open neighborhood of the uniform law on any of these three supports, the limiting probability is 1/2, 1/4, or 0 according as the mean is below, equal to, or above six. For subcritical and critical neighborhoods the respective stopping probabilities are one. This is a joint neighborhood result, not a proof for arbitrary nonuniform degree laws.

## 1. Necessity and parity

Euler's bound for a planar simple graph on n>=3 vertices gives C(h)>=12; for all n we have C(h)>=0. Removing every degree-one or degree-two vertex and using the loose bound 3v for the remaining number of edges gives sum_k k h_k + 4h_1+2h_2 <= 6n (as in the [original proof](sharp-threshold-agent32.md)). For a=1,b>=10, the mean of the left side per vertex is (b+1)/2+6/b>6; for a=2,b>=10 it is (b+2)/2+2/(b-1)>6. For a>=3,a+b>12, the ordinary mean exceeds six. Each gives a bounded iid random walk with strictly positive mean whose partial sum must be nonpositive at any successful time. The Chernoff argument in the original proof yields Pr(G_n)<=rho^n for some rho<1; the same exponential union bound controls Pr(N<T<infty). Given an initial sufficiently long string of the maximal face, the positive walk has strictly positive height. More explicitly the walk is S_n=sum Y_i, where Y=X+4*1_{X=1}+2*1_{X=2}-6 in the first two regimes and Y=X-6 in the third. There is theta>0 with E exp(-theta Y)<1; at time m on the event X_1=...=X_m=b, S_m=m(b-6)>0, and conditional probability of ever subsequently crossing zero is at most exp(-theta S_m)<1 by the nonnegative exponential supermartingale. No earlier prefix of that initial string is planar (all degrees b>=7). This proves strict nontermination probability. If a<=5, an initial all-a string of a suitable size realizes a regular planar graph (listed below), so stopping has positive probability. If a>=6, no positive-size simple planar graph has minimum degree >=6.

All realizations require even degree sum. On a consecutive support of length at least two both parities occur, so Pr(sum X_i even)=(1+(E(-1)^X)^n)/2 tends exponentially to 1/2.

## 2. Cylinder patches: affine, not approximate, degree profiles

For width w>=5 and height H>=1, draw w-cycles at rows j=0,...,H, with vertices (i,j), i modulo w. Join corresponding vertices in adjacent rows; triangulate each quadrilateral using one diagonal. Write b(i,j)=1 if the square with lower-left vertex (i,j) has diagonal from (i,j) to (i+1,j+1), and zero for the other diagonal. Cap each boundary cycle by a new vertex adjacent to its entire rim. This is a simple triangulation of the sphere: draw the cycles on an annulus and cap the two complementary disks. An interior vertex (i,j), 1<=j<H, has degree

    6+b(i,j)+b(i-1,j-1)-b(i-1,j)-b(i,j-1).

An end-ring vertex has degree 4,5,or 6 (two ring edges, one vertical edge, one cap edge, zero to two diagonals), and each cap has degree w. We use w=6. Interior face insertions connect a new vertex to all three corners of a triangle and preserve a simple spherical triangulation.

Each construction below is a family indexed by t>=1, with exact histogram A+t v for fixed nonnegative integral A,v. The boundary rings and caps comprise A. All variable interior vertices have the stated degree profile. Curvature C(A)=12 and C(v)=0 follow from Euler's equality for triangulations, or direct counts. For all periodic patterns of vertical period r choose H=r t+1, so that exactly rt interior rows comprise t periods, and both end-ring degree patterns are independent of t. Coordinates in profiles refer to degrees, not vertices; e_k is the kth degree-coordinate unit vector.

### Unstacked slopes

* U0=e_6: every diagonal is of type 1, H=t+1. Actual slope 6 U0. Boundary profile 12 e_5+2 e_6.
* U1=e_5+e_7: start with type 1 everywhere, H=2t+1. In each disjoint interior 2-by-2 block (columns 0,1 or 2,3 or 4,5; rows 1,2 or 3,4 etc.) flip its one central square diagonal. The four degrees become 5,7,5,7, and end rings are unaffected. Actual slope 6 U1, A=12 e_5+2 e_6. Minimum degree five.
* U2=e_4+e_8: choose b(i,j)=(i+j) mod 2, H=2t+1. Interior degrees alternate 4 and 8, six of each per period. Actual slope 6 U2, minimum degree four.
* q=4 e_5+2 e_6+2 e_7+e_8: use the period-three pattern with rows 000,001,100 (repeat horizontally and vertically), H=3t+1. The degree formula gives one period 3x3 with counts (0,4,2,2,1) in degrees 4,...,8. Actual slope 2q, since width is six. Minimum degree four.
* p=e_4+2 e_5+2 e_6+4 e_7: use the bitwise complement of q's pattern; this replaces each interior degree k by 12-k. Actual slope 2p, minimum degree four.

### Stacked slopes

Use H=2t+1 and the disjoint interior 2-by-2 blocks specified above. For V1,V2,V3 all original diagonals are type 1. Let A,B,C,D be the corners cyclically, with AC the diagonal; start from triangle ABC. For V1 insert x in ABC. For V2 further insert y in ABx. For V3 further insert z in Axy. Since the blocks are vertex-disjoint, degrees are exactly the following, listed in original-corner order then insertion order:

    V1: 7,7,7,6,3                 (e_3+e_6+3 e_7)
    V2: 8,8,7,6,4,3               (e_3+e_4+e_6+e_7+2 e_8)
    V3: 9,8,7,6,5,4,3             (e_3+e_4+e_5+e_6+e_7+e_8+e_9).

Actual slopes are 3V1, 3V2, 3V3 (three blocks per period). All end rings unaffected; minimum degree three.

For Vplus use checkerboard diagonals as for U2. In each interior 2-by-2 block two corners have degree 8 and two have degree 4; the diagonal of the central square joins the two degree-8 corners. This follows directly from k=4+4b(i,j): if b(i,j)=1 the diagonal joins corners of parity i+j, while if b(i,j)=0 it joins the opposite parity. Insert one vertex in one of the two triangular faces of the square. The block degrees are 9,9,5,4,3. Thus Vplus=e_3+e_4+e_5+2 e_9, actual slope 3Vplus, min degree three. Its end-ring profile is that of U2, independent of t.

The cylinder templates are explicit finite combinatorial graphs; no limiting planarity criterion or random embedding is assumed. The actual slopes can be scaled by positive constants without changing their real positive cone.

## 3. Exact repairs with a low-degree reservoir

In this section all histograms have even degree sum. The bounds need not be optimal. A one-vertex sum of two disjoint planar graphs at designated vertices is planar and simple: choose a face incident with the vertex as outer face in each drawing and place the drawings in disjoint sectors meeting at that vertex. Adding a bridge between two such graphs is likewise planar.

### Minimum one

For each high-degree center k>=2 use a k-leaf star; pair leftover degree-one vertices into isolated edges. Thus h_1>=sum_{k>=2} k h_k suffices.

### Minimum two

For each even k>=4 take a bouquet of k/2 triangles sharing a single center, all other vertices of degree two. Each odd k>=3 center must be paired with another odd center of degree l; join them by a bridge and attach (k-1)/2 and (l-1)/2 triangles at them respectively. The number of odd centers is even by the degree-sum hypothesis. Each pair uses k+l-2 degree-two vertices, each even center uses k. Consequently h_2>=3+sum_{k>=3} k h_k suffices: after the bouquets and pairs, form a cycle on all leftover degree-two vertices.

### Minimum three

For each center k>=4 use a wheel with rim of size k, consuming k degree-three vertices and exactly one degree-k vertex. Remaining degree-three count is even by handshaking. Every even integer >=4 is 4u+6v for nonnegative integers u,v; take u copies of K4 and v triangular prisms. Hence h_3>=4+sum_{k>=4} k h_k suffices.

### Minimum four, maximum eight

Use the octahedron (six degree-four vertices), square antiprism (eight degree-four vertices: two square rims with an alternating triangulated annulus), and line graph of the triangular prism (nine degree-four vertices). The last graph is planar: in a planar drawing of a cubic graph, replacing each degree-three vertex by a triangle gives a planar graph whose edges corresponding to original edges can be contracted; the resulting simple graph is its line graph. Every integer >=25 is a nonnegative combination of 6,8,9, using residue representatives 0,25,8,9,16,17 modulo 6.

For one degree-six center, identify a vertex of an octahedron with the new degree-two vertex of a second octahedron whose one edge has been subdivided. This uses eleven other degree-four vertices. A degree-eight center is the identification of one vertex each of two octahedra (ten degree-four vertices). The number of odd centers, of degrees five or seven, is even. For each pair start with a square antiprism and add a diagonal in one square cap face, giving two degree-five vertices and six degree-four vertices. For each designated degree-seven center, attach a subdivided octahedron at its new degree-two vertex, increasing that center's degree by two and adding six degree-four vertices. Each pair needs at most eighteen degree-four vertices. So h_4>=25+11 sum_{k=5}^8 h_k suffices, then fill leftover degree-four vertices by 6,8,9 components.

### Minimum five, maximum seven

The icosahedron is a simple planar 5-regular graph on 12 vertices. Delete one vertex in each of two disjoint icosahedra; the neighbor cycle in each is a pentagonal face, with its five vertices now degree four. Draw those two faces as the two boundary rims of an annulus and connect corresponding vertices by five disjoint edges across the annulus. Every vertex now has degree five; this is a planar 5-regular graph on 22 vertices. An even number >=100 is 12u+22v, u,v>=0: after division by 2, choose v in 0,...,5 with 11v congruent to the target modulo 6, and the difference is nonnegative for targets >=55. For targets 50,...,54, check residues directly: 50=6*1+11*4, 51=6*3+11*3, 52=6*5+11*2, 53=6*7+11*1, 54=6*9.

Two small cylinders supply isolated degree-six counts of two or five, each consuming exactly 12 degree-five vertices: width six, height one with all diagonals type 1; and width five, height two with all diagonals type 1. In the latter the two caps have degree five and the five interior vertices degree six. Any integer s>=4 is a nonnegative combination 2u+5v (v=0 or 1 chosen by parity), consuming at most 6s degree-five vertices.

To supply a single degree-seven vertex, use a width-six height-three all-type-1 cylinder, flip just one diagonal in the square between columns 0,1 and interior rows 1,2. Its histogram in degrees 5,6,7 is (14,10,2). Delete the horizontal edge from the degree-seven vertex (1,1) to the unaffected degree-six vertex (2,1); this reduces that seven to six and the six to five. Result (15,10,1). The deletion preserves simple planarity. Repeat for each degree-seven vertex. Thus a sufficient reservoir condition for a histogram in degrees 5,6,7 is

    h_6 >= 10 h_7+4,
    h_5 >= 100 + 15 h_7 + 6(h_6-10 h_7).

Use single-seven blocks, then two/five-six cylinders for the remaining h_6-10h_7. The remaining number of degree-five vertices is even by the original parity condition; fill it with 12/22-vertex regular blocks. If seven is absent set h_7=0. This repair can use a large degree-five reservoir and a bounded positive degree-six reserve, as needed below.

## 4. Subcritical uniform profiles

The following table supplies nonnegative rational combinations of normalized slopes and of e_k for k=3,4,5, interpreted as disjoint copies of a regular planar graph of that degree (K4, octahedron, icosahedron). The ideal profile has coefficient 1 at each high degree k=a+1,...,b and coefficient gamma<1 at a. Thus it leaves a strictly positive reservoir of the lowest degree. Every used graph has all degrees in [a,b].

| (a,b) | Ideal profile |
|---|---|
| (2,3),(2,4),(2,5) | sum_{k=3}^b e_k |
| (2,6) | e_3+e_4+e_5+U0 |
| (2,7) | (1/3)V1+(2/3)e_3+e_4+e_5+(2/3)U0 |
| (2,8) | (1/2)V2+(1/6)V1+(1/3)e_3+(1/2)e_4+e_5+(1/3)U0 |
| (2,9) | V3 |
| (3,4),(3,5) | sum_{k=4}^b e_k |
| (3,6) | e_4+e_5+U0 |
| (3,7) | (1/3)V1+e_4+e_5+(2/3)U0 |
| (3,8) | (1/2)V2+(1/6)V1+(1/2)e_4+e_5+(1/3)U0 |
| (4,5) | e_5 |
| (4,6) | e_5+U0 |
| (4,7) | U1+U0 |
| (5,6) | U0 |

For a=1,b<=9 the original construction already proves the desired half law and stopping result.

For any epsilon>0, choose a fixed sufficiently large integer M divisible by denominators of the ideal coefficients, by regular-component orders, and by actual-slope multiplicities (take a common multiple of the needed products). Form H from the indicated regular components and one cylinder of appropriate parameter for each positive cylinder coefficient. Its high counts c_k are M+O(1) and its low count c_a=gamma M+O(1), with boundary errors independent of M. Hence for sufficiently large M, all high c_k lie in [(1-epsilon)M,(1+epsilon)M], and c_a <=(gamma+epsilon)M. For a typical histogram h with m=n/(b-a+1), suppose every count lies within eta*m of m, eta small. Put cmax=max_{k>a} c_k and t=max(0,floor(min_{k>a} h_k/cmax)-1). Use t copies of H. For large m, t is positive, and each residual high count r_k=h_k-t c_k satisfies

    c_k <= r_k <= [2eta+2epsilon(1+eta)/(1-epsilon)]m + 2(1+epsilon)M,
    r_a >= [1-eta-(1+eta)(gamma+epsilon)/(1-epsilon)]m.

Indeed t <=min_{k>a}h_k/cmax-1 and t >min_{k>a}h_k/cmax-2. Also t <=(1+eta)m/((1-epsilon)M). First choose epsilon and eta so small that the coefficient of m in the high upper bound, multiplied by all fixed constants in the appropriate repair lemma, is smaller than the positive coefficient in the low lower bound; then take m sufficiently large. The residual degree sum is even. For a=5,b=6 the lower bound r_6>=c_6>=4 is ensured by choosing M large. All cases therefore satisfy their repair lemma. This realizes every sufficiently large near-uniform histogram with even degree sum. Concentration plus parity yields the half laws and exponentially small atypical probabilities.

## 5. Critical profiles: full-dimensional exact curvature cones

Now a+b=12 and a<b, a>=3, so [a,b] is one of [5,7],[4,8],[3,9]. Let u=sum_{k=a}^b e_k, and let L be the real hyperplane C(w)=0 in the coordinates of the support. We show that u lies in the relative interior of the cone generated by a fixed finite set of actual cylinder slopes, all supported in [a,b]. We need both a strictly positive representation and spanning L. Multiplying any normalized slope by its actual positive integer factor does not affect either property.

For [5,7], U0,U1 span L, and u=U0+U1. For [4,8], take U0,U1,U2,p,q. The first three span the reflection-symmetric subspace; q is not symmetric, so the span has dimension four, exactly dim L. Since p+q=U2+6U1+4U0, we have the strictly positive representation

    12u=11 U2+6 U1+8 U0+p+q.

For [3,9], take these five slopes plus Vplus,V1,V2. The inner five span dimension four in coordinates 4,...,8. The extreme coordinates (3,9) of Vplus,V1 are respectively (1,2),(1,0); they are independent, yielding dimension six, exactly dim L. The explicit strictly positive representation is

    64u=32 Vplus+4 V1+28 V2+5q+p+3 U2+10 U1+20 U0.

These are identities of every coordinate, not just curvature. By selecting any independent spanning subset, a small perturbation of u in L can be expressed by a small signed perturbation of the coefficients of that subset; all coefficients in the original representation are strictly positive. Thus there are constants eta_0,c>0 such that any w in L within eta_0 of u in maximum norm admits w=sum_j lambda_j v_j with every lambda_j>=c, where v_j are the actual cylinder slopes. After scaling by m the same assertion holds with lower bound cm.

## 6. Exact critical histogram theorem

Use the cylinder families A_j+t v_j from Section 2 for the generators selected in Section 5, and put A=sum_j A_j, C(A)=12J with J the number of families. For each k>a fix an integer repair reserve B_k>=0: all zero except for [5,7], where B_6=10 R_7+4 and R_k=sum_j v_{j,k}. All constants are independent of n. For a histogram h with m=n/(b-a+1) define

    w_k=h_k-A_k-B_k for k>a,
    w_a= -sum_{k>a}(6-k)w_k/(6-a).

Then w lies in L. If h/m is sufficiently close to u and m sufficiently large, w/m is within eta_0 of u: the upper coordinates differ by O(eta)+O(1/m), and the lower coordinate is a fixed linear function of them, which maps the upper coordinates of u to u_a=1. This conclusion does not need h itself to have curvature zero. Choose lambda_j>=cm as above with w=sum_j lambda_j v_j, and t_j=floor(lambda_j)>=1. Use one cylinder of each family with parameter t_j. Its union has histogram A+sum_j t_j v_j. For the residual r=h-A-sum_j t_j v_j,

    r_k=B_k+sum_j (lambda_j-t_j)v_{j,k}  (k>a),
    r_a=[C(h)-12J-sum_{k>a}(6-k)B_k]/(6-a)
          +sum_j (lambda_j-t_j)v_{j,a}.

The second identity follows by linearity from C(w)=0 and C(v_j)=0. The residual is integral; all high coordinates are nonnegative and bounded by B_k+R_k. The lower coordinate is as large as any fixed required repair budget if C(h)>=K for a sufficiently large fixed K. For a=3,4 apply the corresponding repair in Section 3; for a=5, r_6>=B_6>=10r_7+4, and r_5 can cover the bounded remaining degree-five budget. Degree-sum parity of r holds by handshaking on the already constructed cylinder components. This proves the deterministic theorem exactly, with no error term depending on n in its curvature cutoff. The constant K need not be 12; the finitely many intermediate curvature strata are not classified.

## 7. Quarter law, nonuniform neighborhood, and stopping

For a fixed law in the asserted sufficiently small open neighborhood, sample frequencies concentrate in the deterministic neighborhood with exponentially high probability. If E X<6, C(h) grows linearly a.s., giving eventual sufficiency of parity, hence limiting probability 1/2 and almost sure stopping. If E X>6, the Euler/Chernoff necessity gives limit zero. If E X=6, the iid increments Y=6-X have mean zero, bounded support and positive variance. The central limit theorem gives Pr(C(h)>=K)->1/2 for any fixed K, and Pr(|C(h)|<=K)->0. We must also impose parity, not assume its independence. Take m_n=floor(n^{1/4}); the first n-m_n increments determine the sign of the final curvature outside an interval of width O(m_n)+K, whose probability tends to zero by the CLT. Conditional on the first part, the parity of the sum in the final m_n rolls approaches fair coin parity uniformly, since both parities occur with positive probability. Hence Pr(C(h)>=K and even sum)->1/4, and the same limit for C(h)>=12 and even sum. The necessity and deterministic sufficiency squeeze Pr(G_n) to 1/4.

For critical stopping, the centered bounded walk reaches every positive level almost surely. For completeness fix upper level L>0 and lower level -M. From any state in the finite interval (-M,L) a sufficiently long consecutive sequence of positive increments exits upwards; there is a uniform positive probability of exit in a bounded number of steps. Therefore the first exit is a.s. finite, and the stopped walk is bounded including overshoots, so optional stopping gives expectation zero at exit. If step size is bounded by D, the upper-exit value is at most L+D, while lower-exit value is at most -M; writing p for the upper-exit probability gives 0<=p(L+D)-(1-p)M, so p>=M/(M+L+D). Let M tend to infinity. Taking countably many levels shows limsup C(h)=infty a.s. If C(h)>=K+D at some time then C at the next time is >=K; whenever the degree sum is odd at such an opportunity, a next odd roll makes it even with fixed positive probability. Form successive separated hitting times of K+D (or increasing levels), with next roll independent of the past. Conditional probability of failing the parity test in r such opportunities is bounded by (1-p_odd)^r. Thus there are arbitrarily late times at which C>=K and the degree sum is even a.s. Since the frequency neighborhood holds eventually a.s., T is finite a.s. In half-limit regimes, the argument in the original proof yields exponential stopping tails: over [N/2,N], all histograms satisfy deterministic sufficient count/curvature bounds except with exponentially small probability, and avoiding even parity throughout that interval requires every increment after its first time to be even. In mean strictly below six in the nonuniform critical-support neighborhood, a positive linear curvature margin has the same exponential concentration. No rate at critical stopping is asserted.

For singleton cases, the regular components described above cover all sufficiently large parity-allowed orders: K2, cycles, K4/prisms, octahedra/antiprisms/prism line graphs, icosahedra/22-vertex regular graphs. Euler excludes a>=6. These observations prove the remaining claims.

## 8. Verification scope

The finite slope vectors, positive combinations, integer divisibilities and representative regular block arithmetic are checked by the accompanying [Lean certificate](../sims/ConsecutiveDice32.lean): 17 declarations, all standard axioms only, Lean 4.36.0-rc2. The geometric cylinder and repair constructions and the probability argument are proved above in ordinary mathematics; they are not claimed machine-formalized. The new quarter law and joint neighborhood are separate companion results; no independent reviews or external priority clearance have yet been obtained.
