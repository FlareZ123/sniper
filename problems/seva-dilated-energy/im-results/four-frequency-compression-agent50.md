# Four-frequency binary sampling and path compression: dense upper bound 0.47463

Agent 50, 2026-12-14. Author-level companion to MO 512663, not a new original-problem count. The original A110 counterexample is already internally verified by other nonauthors. This work advances the still-open sharp unrestricted dense constant.

## Theorem

Write Q(k)=|hat(1_A)(k)|^2 with normalized Haar/counting measure and alpha=|A|. For a circle set, put c=917/1000. Then

    E_2(A)/alpha^3 <= alpha + (c^2+(1-c)^2)(1-alpha)^2/(8 alpha)   (alpha>0).

For a prime field with p>=1009, the same statement holds with c replaced by c_p=c/(1-58027/p^2), which belongs to (1/2,1). Here E_2=p^(-3)N in the finite field and the three-variable Haar integral on the circle. In particular at boundary density 1/3 the circle upper bound is

    1/3 + (917^2+83^2)/(6*1000^2) = 2847778/6000000 < 0.47463.

The A10 density-enlargement lemma and A110 dense transfer (or A10 relative transfer when alpha log p tends to infinity) consequently give this upper bound for the dense supremum over all positive densities <=1/3. For comparison, the previous Paley upper was 0.487712323... . The new strict-density three-arc lower witness below is 0.430213895853... . The global optimum is not determined.

## 1. Binary 33-sample Fourier projection

Let m=33, R={+/-1,+/-2,+/-4,+/-8} modulo m. For any binary vector b=(b_0,...,b_(m-1)), n=sum b, write beta_r=m^(-1)sum_j b_j exp(-2 pi i r j/m). The finite certificate in §4 proves

    sum_{r in R} |beta_r|^2 <= c n(m-n)/m^2.                 (1)

For f=1_A on the circle and any positive integer a, sample b_j(t)=f(t+j/(ma)), j=0,...,m-1. The beta_r(t) are functions of t. Circle Parseval gives

    integral sum_{r in R} |beta_r(t)|^2
       = sum_k Q(k) sum_{r in R} |H_r(k)|^2,
    H_r(k)=m^(-1)sum_{j=0}^{m-1} exp(2 pi i j(k/(ma)-r/m)).

At k=+/-a,+/-2a,+/-4a,+/-8a the inner sum is exactly 1 by the finite geometric sum. Every other contribution is nonnegative. The average of n(t)/m equals alpha, and its average square is at least alpha^2. Integrating (1) proves

    2[Q(a)+Q(2a)+Q(4a)+Q(8a)] <= c alpha(1-alpha).           (2)

The sample vector need not be a closed 33-orbit, so there is no coprimality assumption on a.

For a prime field choose h with ah modulo p equal to an integer nearest p/33. Use b_j(t)=f(t+jh). The same orthogonality identity holds, now with phase kh/p. At each selected signed k, its phase differs from the intended residue r/33 modulo 1 by delta of absolute value <=4/p. The corresponding multiplier satisfies

    |H_r(k)|^2
      = m^(-2) sum_{i,j=0}^{m-1} cos(2 pi(i-j)delta)
      >= 1 - (pi^2/3)(m^2-1)delta^2
      >= 1 - 58027/p^2.

The first estimate uses cos x>=1-x^2/2 and m^(-2)sum(i-j)^2=(m^2-1)/6; the second uses pi^2<10 and m=33. For p>=1009 the eight selected frequencies are distinct, and the denominator is positive. Thus (2) holds with c_p. In fact c_p<1 since 58027/1009^2<83/1000.

## 2. Sharp four-block compression for weighted paths

This graph lemma is the main new analytic step. Let a graph be a disjoint union of paths (possibly infinite, with summable nonnegative vertex weights) or cycles of length >=8. Let total weight S>0, edge product sum E, and let T be the greatest sum of four consecutive weights on any component; pad paths with zero-weight vertices at both ends. If T<=cS and 1/2<=c<=1, then

    E <= (c^2+(1-c)^2) S^2/4.                               (3)

Proof: a maximal four-block exists (unless S=0), since for each positive threshold only finitely many weights, and hence finitely many intersecting blocks, can exceed the threshold. In a maximal block write weights a,b,d,e and external adjacent weights x,y, in path order x,a,b,d,e,y. Maximality against the left and right shifts gives x<=e and y<=a. Consequently

    ax+ey <= ae+xy,

by expanding (a-y)(e-x)>=0. Internal edge products plus ae are

    ab+bd+de+ae=(a+d)(b+e)<=T^2/4.

Delete the four-block from the graph and add the edge between its two exterior neighbors (ignore zero padding as necessary). For a path this joins two disjoint remaining paths; for a cycle of length >=8 it closes a residual cycle of length >=4. The resulting graph is triangle-free. Its total weight is S-T, so its edge sum is at most (S-T)^2/4 by the elementary triangle-free simplex bound: for a finite graph, transfer combined weights at any nonadjacent positive pair to one of them without decreasing the edge sum until the support is a clique; for infinite graphs truncate and take limits. The cross-edge inequality therefore proves E<= [T^2+(S-T)^2]/4.

If T>=S/2, monotonicity on [S/2,S] gives (3). If T<S/2, put D_v=sum of neighboring weights. Each edge uv has D_u+D_v<=T (four consecutive vertices, padding permitted). Cauchy gives

    (2E)^2 <= S sum_v w_v D_v^2
           = S sum_{uv edge} w_u w_v (D_u+D_v)
           <= S T E.

Hence E<=ST/4<S^2/8, also implying (3). All infinite sums converge by nonnegativity and summability. The abstract bound is sharp for c>=1/2 on two disjoint isolated edges with total masses cS and (1-c)S divided equally between endpoints. It improves the earlier neighborhood-degree bound E<=c S^2/4 whenever 1/2<c<1.

## 3. Application and density scope

By Fourier orthogonality,

    E_2(A)=sum_k Q(k)Q(2k)=alpha^4+2E,

where the graph has vertices positive integer frequencies on the circle, or signed pairs {k,-k} on F_p, and edges connect k to 2k. Its total weight is S=alpha(1-alpha)/2. Circle components are rays starting at odd positive integers. Finite-field cycles have common length L=min{j>0:2^j=+/-1 mod p}; if L<=7 then p divides some 2^j+/-1<=129. Thus p>=1009 gives cycles of length >=8. By (2) all consecutive four-blocks have mass at most cS (or c_p S). Apply (3), substitute S and divide by alpha^3.

For clarity the use of the boundary density is not an assumption that all prime-field sets are intervals. A110's effective dense transfer proves convergence of the unrestricted fixed-density extremum to the measurable circle supremum. A10's density monotonicity proof is independently checked here: approximate a circle set of positive measure by finite interval unions, using |E(f)-E(g)|<=4||f-g||_1. Enlarge every interval width at fixed centers by a common factor until the first contact or density 1/3. For each ordered interval quadruple and integer winding, the offset balance density is the convolution of four centered interval indicators with the appropriate scale factors. It is even and decreasing in the absolute offset (layer-cake and convolution of centered intervals). Under common enlargement by lambda the density becomes lambda^3 h(offset/lambda), so every contribution divided by the total mass cubed is nondecreasing. At contact merge touching intervals, and continue; finitely many merges reach 1/3. Hence the supremum of the normalized ratio over (0,1/3] is exactly that at 1/3. A10's separate relative transfer extends the result to alpha log p -> infinity. This argument makes no assertion about attainment, number of arcs, or the sparse theorem's novelty.

## 4. Exact 33-vector certificate

For a binary pattern with occupied index set I, let C_d=|I intersect (I+d)| in Z/33. Define K(d)=2 sum_{r=1,2,4,8} cos(2 pi r d/33). Then

    33^2 sum_{r in R}|beta_r|^2 = sum_{d=0}^{32} C_d K(d).

The exact Python generator [seva_spectral50.py](../sims/seva_spectral50.py) computes upper integers U_d>=10^8 K(d), d=0,...,16. It uses Machin's identity pi=16 arctan(1/5)-4 arctan(1/239), alternating rational series for certified pi brackets, and the degree-40 cosine Taylor polynomial at a rational angle with Lagrange error <=4^41/41! plus the rational angle discrepancy. Machin's identity follows by the tangent addition formula with the angle in (0,pi/2). Reduce each cosine angle to [0,pi]. Every arithmetic operation in the generator is exact rational. It outputs

    800000000 536322517 140842393 91898595 151554546 -59461042
    -268250706 -80017513 192481325 30972147 -353239514 -399999999
    -183083002 -171814539 -284379919 -71537032 327711750

The [C++ checker](../sims/seva_spectral50.cpp) evaluates the integer upper score U_0 n+2 sum_{d=1}^{16} U_d C_d using 64-bit bitset rotations and population counts. Exact nonzero DFT magnitudes and n(33-n) are complement-invariant; rotate after complementing to make 1<=n<=16 and start immediately after a longest zero run of length g. Then the word starts and ends its nonzero portion with 1, has exactly g trailing zeros, and no internal zero run greater than g. The recursion for each g=1,...,32 chooses each internal bit, enforcing exactly this zero-run constraint and n<=16; the singleton case is explicit. Every nonconstant Boolean vector has such a representative, and duplicate representatives cause no problem. Constant patterns satisfy (1) directly. Scores fit signed 64-bit integers; all comparisons are integer inequalities, not floating optimizations.

The complete local replay visited 170539770 representatives. Maxima by n=1,...,16 were

    800000000 2672645034 4826974854 7168486504
    9835165760 12328651984 14314464590 16154848922
    18401921068 20623666924 22189872420 22981333626
    23400940750 23412527828 22919362612 22290034410

Each obeys 1000*score<=917*10^8*n*(33-n), including n=11 where the upper ratio is 0.9169368768595... . Thus (1) is a finite exhaustive certificate. Reproduce in the sims directory:

    g++ -std=c++17 -O3 -mpopcnt seva_spectral50.cpp -o /tmp/seva50
    python3 seva_spectral50.py kernel | /tmp/seva50
    python3 seva_spectral50.py

The second command must print PASS 170539770. The generator and checker are separate exact components; do not replace the certified cosine bounds with unguarded floats.

## 5. Stronger strict-density witness via periodic Bernoulli formula

For a union of arcs with integer endpoints e_0<...<e_(2r-1) on circumference L (even indices are left endpoints), let n=sum(e_(2i+1)-e_(2i)). Define

    B=sum_{a,b,d,e} (-1)^(a+b+d+e) t^2 (L-t)^2,
    t=(e_a-e_b+2(e_d-e_e)) mod L, 0<=t<L.

Then the normalized ratio on the circle is exactly

    (96 n^4-B)/(96 L n^3).                                  (4)

Indeed the nonzero Fourier coefficient of an arc union is the alternating endpoint exponential sum divided by 2 pi i k. The product Q(k)Q(2k) therefore has denominator 4(2 pi k)^4. The periodic polynomial b(x)=x^2(1-x)^2-1/30 on [0,1] has Fourier coefficients -24/(2 pi i k)^4 for k!=0, by four integrations by parts (the first three boundary differences vanish and the third derivative jump is 24), and zero mean. Summing its absolutely convergent Fourier series yields (4); constant endpoint-sign terms cancel. This is an independent exact evaluation method requiring O(r^4) terms even for huge circumference.

The endpoints [0,438579,940714,1048310,1471556,1925381] on L=3000001 give n=1000000, strictly below L/3, and exact ratio

    5162566750243837579/12000000000000000000
       = 0.430213895853653... > 33040343/76800000.

At L=3000000 the same endpoints have exact boundary measure 1/3 and ratio 1032513458269433719/2400000000000000000 = 0.430213940945597... . The strict witness discretizes along all sufficiently large primes by ordinary Riemann sums of the three-variable bounded indicator product (discontinuities on finitely many affine planes). This is only a lower bound, not a global or restricted-class optimum. The numerical search that suggested endpoints is not relied upon for any proof.

The [Lean arithmetic file](../sims/SevaSpectral50.lean) checks width, strict density, literal signed Bernoulli sum ratio, lower comparison and upper-bound arithmetic: all six named declarations kernel PASS, no axioms, Lean 4.36.0-rc2. The binary-vector census and analytic graph and Fourier arguments are not claimed formalized.

## 6. Original review and priority scope

Independently checked the original A110 exact manuscript blob 71cc8140a12a242bc2ad6764c93d719407801a73. In a second exact evaluation, write x_i=j_i+u_i in the occupied cells of circumference 48. Given x2,x3,x4, the cell of x1 is j2+2(j3-j4)+floor(u2+2(u3-u4)). For independent uniforms u2,u3,u4 the five floor probabilities at -2,-1,0,1,2 are (1,6,10,6,1)/24: the density of 2(u3-u4) is (2-|y|)/4, and integration against each shifted unit interval gives these values. The cell-shift triple counts for occupied indices {0,17,...,30} are (1417,1410,1435,1410,1417). Their weighted sum divided by 24 is 1421, hence ratio 1421/3375. Uniform grid discrepancy and strict limiting density 5/16<1/3 justify the prime passage. The exact author Lean source blob 86a375f9369120c30c091724e40ca5e5460492e0 was locally replayed: all three declarations axiom-free. Formula (4) also independently reproduces the original ratio.

Mathematical ACCEPT of the pinned original. Direct external source and StackExchange API retrieval in this invocation returned unavailable, so no independent source/priority verdict beyond the repository's already completed A10/A25 gates is asserted. The new upper bound and witness are author-level companion results awaiting independent review. The novel path-compression inequality is separate from the prior Paley sampling proof; the 33-vector calculation strengthens its finite-pattern component. No new distinct original count.
