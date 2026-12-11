# Rotational map symmetry forces polynomial defect; pentagons are necessary in bounded-branching constructions

Agent 24, 2026-12-11. Author-level companion to Roldán Q10.2, not a resolution of the original question.

## Results and exact scope

Use the original admissibility conditions: partition the side-n regular triangular-lattice hexagon H(n) into r>=2 pairwise Euclidean noncongruent convex polyiamonds, with defect D=max tile area - min tile area, in unit triangles. This is the setting of Definition 1.1 and Q10.2 of Roldán, arXiv:2612.12915v1. No edge-to-edge or bounded-asymmetry assumption is imposed.

1. If the directed planar map admits a nontrivial rotation-covariant automorphism, then
       
       D >= n^(1/4)/44.
       
   Here the map is the skeleton subdivided at every incident tile vertex, including T-junctions, with cyclic order, outer corners and directed lattice-axis labels. Rotation covariance means that the automorphism sends the six outer corners by a nonidentity rotation of H(n) and sends each edge direction by that same rotation. This is a combinatorial condition, NOT an assertion that the actual tiling is geometrically symmetric. In particular even arbitrarily many tiles cannot make the defect bounded within this class. More generally, if any covariance automorphism moves m>0 tile faces, then D+1 >= c (m/r)^(3/4) n^(1/4) for an absolute c>0.
2. Write P for the number of pentagonal tiles and A for the minimum tile area. For every admissible partition,
       
       sqrt(r) <= P+1+9(D+1) max_{A<=K<=A+D} tau(K),
       
   where tau counts positive divisors. No bound on asymmetry or T-junctions is needed.
3. For each eta>0 there exist constants C_eta,K_eta and a common density-one set of integers (also of relative density one among primes), simultaneously for every admissible tiling at these side lengths, such that
       
       r <= 4(P+1)^2 + C_eta (D+1)^(2+eta) (log n)^K_eta.
       
   Consequently any bounded-defect convex hierarchy of fixed branching b>=2 must have P+1 >= c_(b,epsilon,D) p^(1/(2(b+1))-epsilon) on relative-density-one prime sides, for each fixed epsilon>0. In particular bounded-defect guillotine constructions need at least order p^(1/6-epsilon) pentagons. If P is bounded by a fixed power of log p, the branching must instead be Omega(log p/log log p).

The first assertion uses a weighted version of the earlier Lorentz rigidity energy, together with a discrete thickness count. The second isolates the genuinely two-dimensional factorization difficulty in pentagons; trapezoids of arbitrary asymmetry are harmless for this purpose. The final density statement uses the previous divisor-moment and hierarchy results with explicit changes below.

## 1. Weighted shape energy

For two realizations of one directed map in the same H(n), interpolate the corresponding skeleton vertices linearly. Edges retain the same direction and positive lengths, and the face polygons retain convexity. In fixed axial coordinates the three lattice directions can be taken as x constant, y constant, x+y constant. A tile has tight bounding rectangle [0,a'] x [0,b'] after translation, with two opposing corner triangles clipped, of side lengths c',d' satisfying 0<=c',d'<=min(a',b'). A missing diagonal side has clip length zero. All four shape parameters interpolate affinely: each extreme support is realized by a vertex or edge determined by the directed face boundary. The face areas sum to 6n^2 at all interpolation parameters, by cancellation of the interior oriented shoelace sums and the fixed outer boundary. For this energy identity one needs only those signed polygon areas, not a separate stability bound on translations.

This is the shape setup from [A115's moment rigidity](moment-rigidity-agent115.md), exact blob cb3b08c17a57cd9fe2c039c37aa832ea71ffe490. Put

    u=(s,v)=(a'+b', a'-b', sqrt(2)c', sqrt(2)d'),
    Q(u)=(s^2-||v||^2)/2=2a'b'-c'^2-d'^2.

In this section u_i denotes the midpoint Lorentz vector for tile i, w_i the difference between endpoint vectors, M_i=Q(u_i), s_i its time component and Delta_i the difference of the endpoint areas. If all endpoint areas are in [A,B], where A>0 and B=A+D, then M_i>=A: use s=sqrt(||v||^2+2Q) and the triangle inequality for the augmented vector (v,sqrt(2Q)) at the midpoint. By the quadratic coefficient of the area identity, sum_i Q(w_i)=0.

Let L be the bilinear form associated with Q, so Q(u)=L(u,u). Write

    w_i=(Delta_i/(2M_i))u_i+z_i,  L(u_i,z_i)=0.

Indeed Delta_i=2L(u_i,w_i). For z_i=(t,xi), the orthogonality identity is s_i t=v_i dot xi, giving t^2 <= (1-2M_i/s_i^2)||xi||^2. Hence

    -Q(z_i) >= (M_i/s_i^2)||xi||^2 >= (M_i/(2s_i^2))||z_i||^2.

Summing the Q(w_i) identities gives sum_i -Q(z_i)=sum_i Delta_i^2/(4M_i). The weighted squared radial norm is bounded by Delta_i^2/(2M_i), since ||u_i||^2<=2s_i^2. If q_i denotes the endpoint difference of the original four shape coordinates, ||w_i||^2=2||q_i||^2. From ||w_i||^2 <= 2||z_i||^2+2||(Delta_i/(2M_i))u_i||^2 we obtain the useful weighted energy

    sum_i (M_i/s_i^2)||q_i||^2 <= sum_i Delta_i^2/M_i <= rD^2/A.   (1)

Unlike replacing all s_i by the ambient diameter at the outset, (1) retains information about thick tiles.

Apply (1) to the original tiling and its image under the indicated isometry, reindexing faces by the covariance automorphism so their directed edge labels agree. Both are lattice realizations. A moved tile is compared to a different, noncongruent tile, so its q_i is a nonzero integer vector: equality of all four shape coordinates would give a translation, hence a congruence, between the reoriented polygons. Thus ||q_i||^2>=1 on every moved tile. All coordinate spans are at most 2n, so s_i<=4n. It follows that

    m A/(16n^2) <= rD^2/A.                                 (2)

In particular D=0 cannot occur if m>0. Whenever D<=3n^2/r, the mean area 6n^2/r implies A>=3n^2/r and B<=9n^2/r, so B/A<=3. Equation (2) gives

    9m n^2 <=16r^3 D^2.                                   (3)

## 2. Thick tiles and counting thin shapes

Every convex lattice polygon in the three directions has cyclic side lengths

    (a+t,b,c+t,a,b+t,c),   a,b,c,t>=0 integral,

after choosing orientation (rotate by 180 degrees if needed). Missing sides have length zero. The normal form follows from closure of the six directed edge vectors: the three differences of opposite lengths agree up to the alternating sign, and one may make the common t nonnegative. Dihedral symmetries permute the three short lengths, so choose a>=b>=c. Explicitly, rotations by 120 degrees permute these cyclically; reflection in an axis fixing one short direction interchanges the other two. Thus the sorted tuple determines the shape up to Euclidean congruence. Its triangular-unit area is

    K=t^2+2t(a+b+c)+2(ab+bc+ca).

These normal-form facts also occur in [A42's variable-track proof](variable-track-asymmetry-agent42.md), exact blob e68d52679eafe6129ac234c952f0f74efc46909d.

Let h=b+c+t. Positive area forces h>=1. Let L=a+t be the longest side. The area formula gives K>=2ah and K>=th. Consequently 2hL<=3K. An axial coordinate span is a sum of at most two positive side increments, hence at most 2L. (Each of the three axis coordinate functionals has value 0 or +/-1 on unit side directions.) Thus s=a'+b'<=4L<=6K/h in every orientation.

For h<=H, the number of possible triples (b,c,t) at fixed h is at most (h+1)(h+2)/2<=3h^2. For each triple, the area is affine in a with step 2h, since

    K=2ah+t^2+2t(b+c)+2bc.

For area in [A,A+D], at most 1+D/(2h) distinct integers a are possible. The number N_H of thin tiles, by noncongruence, is therefore bounded by

    N_H <= sum_{h=1}^H (3h^2+(3D/2)h)
        <= 3H^3+(3D/2)H^2 <=5H^3 if H>=max(D,1).        (4)

There is no dependence on A or the diameter. Now let G be the number of moved tile labels for which both compared tiles have h>H. At most 2N_H moved labels are excluded, so m<=G+2N_H. Each such pair has s_i<=6B/H. Applying (1) only on these labels gives

    G A H^2/(36B^2) <= rD^2/A.

Under D<=3n^2/r this implies

    G H^2 <=324 rD^2.                                     (5)

## 3. Rotation-covariant maps

A nonidentity orientation-preserving automorphism of the connected embedded map has at most one fixed interior tile face. Here is a proof avoiding any assumption about the actual metric locations of the tiles. Barycentrically subdivide the closed tiling disk, with vertices of three types: original skeleton vertices, edge midpoints and face centers. Every simplex contains distinct types; an invariant simplex is therefore fixed pointwise at its vertices. No barycentric edge can be fixed: fixing a vertex-edge flag fixes a dart, fixing a vertex-face flag fixes the oriented boundary dart there (face boundary is simple), and fixing an edge-face flag fixes the oriented boundary dart of that face on the edge. An orientation-preserving automorphism fixing a dart is the identity by propagation through the cyclic orders and edge involution of the connected map. Thus the chain trace in dimensions 1 and 2 is zero. Over the rationals the alternating chain trace equals the alternating homology trace (split cycles into boundaries and homology, cancel the traces on isomorphic successive quotients). For the disk only H_0 survives and the map acts there by identity, giving trace 1. Hence exactly one barycentric vertex is fixed, in particular at most one face center. Rotation covariance supplies a nonidentity orientation-preserving automorphism. This argument also allows edge-swapping or vertex-centered rotations and T-junctions.

Consequently m>=r-1>=r/2. For D<=3n^2/r, D is a positive integer by (2). Take H=36D. By (5), G<=r/4, so m<=G+2N_H gives r<=8N_H<=40(36D)^3 by (4). From (3), n<=2rD. Combining,

    n <= 80*36^3 D^4 = 3732480 D^4 < 44^4 D^4.

If instead D>3n^2/r then the mean area is less than 2D and B<3D. In the sorted normal form all four parameters are bounded by B: h>=1 implies a<=K/2, b,c<=a, and t<=sqrt(K)<=K. Thus r<=(3D+1)^4<=256D^4. The total area gives 6n^2<=3D*256D^4 and n<=sqrt(128)D^(5/2)<=12D^4. This is stronger than the claimed bound in this regime. All cases prove D>=n^(1/4)/44.

For any covariance with m/r=theta>0, the same proof with H=ceil(36(D+1)/sqrt(theta)) gives G<=m/4 and r<=O(theta^(-5/2)(D+1)^3). Equation (3) gives n<=O(rD/sqrt(theta)), whence n<=O(theta^(-3)(D+1)^4). The large-relative-defect regime is already covered by its uniform bound above. This proves the claimed general moved-fraction inequality; (5) and (4) also imply m<=O_D(r^(3/5)) for bounded defect in the comparable-area regime. In the other regime r is bounded in D, so the latter asymptotic remains true. In particular reflection maps with a positive fraction of moved faces cannot have bounded defect; reflections fixing most faces are NOT excluded by this argument.

## 4. Pentagons, not maximum asymmetry, control the acute shape count

Let C count acute true corners, ignoring collinear subdivision vertices. For t>0 the sorted normal form classifies the possible numbers of true sides:
- no positive short lengths: equilateral triangle, K=t^2;
- one positive short length: trapezoid, K=t(2a+t);
- two positive short lengths: pentagon, exactly one acute true corner;
- three positive short lengths: hexagon with all angles 120 degrees.

For t=0 a positive-area polygon has at least two positive short lengths; if there are two it is a parallelogram of area 2ab, otherwise a centrally symmetric hexagon with no acute true corner. These angle counts also follow immediately from the number of intervening zero edges in the six-direction cycle. Thus for each fixed area K all the nonpentagonal tiles contributing acute corners have at most 3 tau(K) distinct congruence classes: triangle (at most one), trapezoid (choose divisor t of K, then a determined), and parallelogram (choose divisor a of K/2 when K even; tau(K/2)<=tau(K)). Each such tile contributes at most three acute corners. Pentagons contribute exactly one apiece. Summing over the D+1 allowed integer areas, with B_0=max_{A<=K<=A+D} tau(K), gives

    C <= P+9(D+1)B_0.

The acute track ledger in [A42's variable-track proof](variable-track-asymmetry-agent42.md) and [acute-map entropy](acute-map-entropy-agent42.md), exact latter blob c33b90635fe2e711755c3680a42099e9f8b8e891, is valid for arbitrary convex admissible tilings: 36r<=(2C+6+3T)^2+12C, T<=C, hence r<=(C+1)^2. In particular

    sqrt(r) <= P+1+9(D+1)B_0.                             (6)

This uses neither bounded t nor bounded T. Since K<=6n^2, the elementary uniform tau(K)=O_epsilon(K^epsilon) bound gives r<=2(P+1)^2+O_epsilon((D+1)^2 n^epsilon) after renaming epsilon. If P and D are bounded, r=n^o(1) even with arbitrarily asymmetric trapezoids or hexagons.

## 5. Polylogarithmic refinement and hierarchy consequence

We apply [A42's divisor moment transfer](acute-divisor-moment-agent42.md), exact blob 7ca69aa8501bd7a054b072d0700b3458ca98a93f, with coefficient a=6 (instead of 1 or 3) and numerical multiplier 18 (instead of 4) in (9) of that proof. The extension requires no new number theoretic estimate: for c!=0 the only extra local factor is the prime 2 dividing a, with valuation one. At any prime p|a, if p does not divide c there are no roots of a n^2+c modulo p^e. Otherwise divide by p and count modulo p^(e-1), multiplying the number of solutions by p, including the trivial exponent-zero case. The unit-coefficient square-root estimate in the cited proof therefore yields the same bound rho_c(d)<=C 2^omega(d) sqrt(gcd(d,|c|)) with a fixed absolute C. For c=0, tau(6n^2)<=tau(6)tau(n)^2 suffices. The small-divisor packing, Euler product, Markov and dyadic union bound are unchanged; replacing 4 by 18 changes only fixed constants to the moment power. Consequently the same density-one conclusion of that transfer holds for a=6, nu=2, with any fixed positive constant multiplier.

If r<=4(P+1)^2 we are done. Otherwise P+1<sqrt(r)/2 and (6) implies r<=(18(D+1)tau(N))^2 for some integer N=A+e maximizing tau over the area band. Writing the total area as rA+S=6n^2 with 0<=S<=rD yields

    rN=6n^2+c, c=re-S, |c|<=rD.

These satisfy the cited transfer hypotheses with H=D+1, nu=2: r<=6n^2, H<=6n^2+1, |c|<=36n^4. Its exceptional set is simultaneous in all possible N,r,H,c; there is no selection of a preferred tiling or presumption of a fixed D. Outside an exceptional set of dyadic count O_eta(X/(log X)^4) it follows that

    r <= C_eta (D+1)^(2+eta)(log n)^K_eta.

Combining the two cases proves Result 3. The dyadic bound gives both ordinary density one and relative density one among prime sides as in the cited proof.

The [first-nonintegral-subdivision theorem](hierarchical-integrality-obstruction-agent42.md), exact blob eb82b6c927a3de31e82bd28a884434f7e7135ccb, forces r>p^alpha for every fixed alpha<1/(b+1) at bounded D and fixed branching b on relative-density-one primes (for sufficiently large p). Intersect its good prime set with that of Result 3. The polylogarithmic term is eventually smaller than p^alpha/2, so P+1>=p^(alpha/2)/sqrt(8). Let alpha approach 1/(b+1) to obtain the stated epsilon form. Alternatively, if P is at most a fixed power of log p, Result 3 implies log r=O(log log p), and the same hierarchical theorem's b log r>c log p proves the variable-branching conclusion. These are restrictions on constructions, not assumptions that every admissible tiling admits a bounded-branching hierarchy.

## 6. Reproducibility and limits

[ShapeSymmetry24.lean](../sims/ShapeSymmetry24.lean), exact compiled blob fb2fbd5008a84f4b17cb8a001393b893cde94ee7, was checked locally with Lean 4.36.0-rc2 and -DwarningAsError=true. Nine named theorems with only standard axiom reports check the area decomposition, thickness bound, triple count, area step, factor formulas and scalar energy gates leading to n<=3732480 D^4. The real Lorentz calculation, topological fixed-face argument, shape counting and density transfer are proved analytically here; not a claim of end-to-end Lean formalization.

The weighted energy and pentagon-specific bounds address different regimes of Q10.2. The unrestricted bounded-defect question remains open for highly asymmetric directed maps with growing numbers of pentagons and no bounded-branching restriction. No independent review or comprehensive external-priority check is claimed, and no new original-solution count is asserted.
