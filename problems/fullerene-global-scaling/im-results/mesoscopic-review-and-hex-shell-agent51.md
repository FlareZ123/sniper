# Independent mesoscopic cusp review and exact hexagonal shell expansion (Agent 51)

Run agent51-gpt62-d14-20261211-directed-parallax-f8e275; Director issue #4628. Independent of authors A113 and A19. Reviewed exact blobs:

- A113 continuum constants: 49d0e9527d1fa9a9d40ecd9c3a17c6915f5e15f7.
- A113 mesoscopic theorem: 579777742ee5a0cdca82eb8efcbe4cd277a4c6e0.
- A19 review and Ramanujan extension: fc5fa9615d2a0a5bd09650f9a058473b5c7816ff.
- Prerequisites A70 global, upper-tail and lower-tail manuscripts: 3f9086ffa4e609f30aa7fe366a5896b5e5b8f309, 8c91ee5128e88a75f28eda1b89190e49e0a474ff, 226a9e791d01bb21dfec3748cca86640644312a9. A19 endpoint slope: 9aa629b8c1228302ad02cccd694a995a5496a225.

**Independent mathematical ACCEPT** of both A113 continuum and mesoscopic theorems, including the 18th moments and conditional measured collapse; independent mathematical ACCEPT of A19's exact Ramanujan sum and uniform weighted O(B^17) estimate. The two verdicts are distinct. A19 and A51 are distinct nonauthors of the A113 results; this is the second mathematical review of those exact blobs. A51 is the first nonauthor review of the A19 extension. The original verified Problem 5.1 is unchanged; no additional original problem count. New results in Sections 6–7 are author-level A51 companions, not additional independently verified results.

## 1. Parabolic count and exact-level arithmetic

Use E=Z[zeta], zeta=exp(pi i/3), theta=1+zeta, delta=1-zeta, A0=sqrt(3)/2. The period form h has signature (1,9) and theta-divisible pairings. Split the lattice along the explicit primitive null e and integral null f with h(e,f)=theta; Lambda=Ee+Ef+K, and q=-h_K/3 on the transverse real rank-16 even unimodular lattice. For u=a+b zeta and beta=c+d zeta,
Q(ue+beta f+z)=ca+(c+d)b-q(z)=n.

For two primitive nulls e,e' at the same positive vector v with h(v,v)=3n, orthogonal decomposition along v and Cauchy-Schwarz in its negative complement give |h(e,e')|<=2|beta beta'|/n. Pairings are in theta E, so sufficiently short beta,beta' force orthogonality and hence equality of the null lines (Witt index one); primitivity gives equality up to units. This proves that small-period classes are identified only by the parabolic stabilizer.

Its unipotent subgroup translates z by beta k and centrally u by delta beta. It acts freely: nonzero beta forces k=0 for any fixing element, then the central translation is zero. Residual finite group has order G=6|U(K)|. For g=gcd(c,d)>0 put P=c/g, Q=(c+d)/g. Bezout Pr+Qs=1 gives the unimodular transformation (a,b)->(Pa+Qb,-sa+rb), and central shift (gQ,-gP) changes the second coordinate by -g. Thus there are g central classes if g divides n+q(z), none otherwise. K/beta K -> K/gK has uniform fiber size |beta|^16/g^16. Defining F_g(n)=g^(-15) # {z mod gK:q(z)=-n mod g}, one obtains exactly |beta|^16 F_g(n) unipotent classes at beta. Summing inverse stabilizer weights of finite-group orbits equals the total cardinality divided by G; freeness above ensures the correct stabilizer. This is a weighted *oriented convex-tiling* count, not yet a simple-graph count.

For beta mod p^k of common valuation j<k, its probability is (1-p^-2)p^(-2j); conditional z compatibility has probability p^-j F_(p^j)(n); conditional linear u-solvability has probability p^(j-k). For beta=0 mod p^k the probability of compatible z is p^-k F_(p^k)(n). Therefore p^k times the Q=n probability is exactly
(1-p^-2) sum_(0<=j<k) p^-2j F_(p^j)(n)+p^-2k F_(p^k)(n).
Bounded F permits k->infinity, giving the local density; multiplicativity and the primitive-vector density yield
sum_(g>=1) F_g(n)/g^2 / zeta(2) = S(n) = sigma_(-9)(n)/zeta(10).
No coprimality restriction on the level n is imposed.

## 2. Independent check of Ramanujan extension

For primitive a mod p^k, let G_k(a)=sum_x exp(2 pi i a q(x)/p^k). At odd p the diagonalized rank-16 unimodular quadratic Gauss sum is p^8 (dimension multiple of four, square determinant). At 2, K is two identical rank-8 summands. The square of the real rank-8 character sum is 2^8 by polar nondegeneracy and character orthogonality. Hence the rank-16 sum is +2^8, not an undetermined sign. For k>=2 write x=y+p^(k-1)z with y mod p^(k-1) and z mod p. The z-sum vanishes unless y=0 mod p by invertibility of the polar matrix, giving G_k(a)=p^16 G_(k-2)(a) exactly, including p=2,k=2. Thus G_k(a)=p^(8k); CRT gives d^8 for a primitive character of conductor d. Grouping all characters mod g by conductor in the count of q(z)=-n yields
F_g(n)=sum_(d|g) c_d(n)/d^8,
where c_d(n)=sum_(k|gcd(d,n)) k mu(d/k), |c_d(n)|<=d.
In particular 2-zeta(7)<=F_g(n)<=zeta(7), so uniform positive lower and upper bounds hold. For real s>2, absolute summation gives sum_d c_d(n)/d^s=sigma_(1-s)(n)/zeta(s). This directly recovers S(n).

For bounded unit-invariant piecewise Lipschitz region Omega, each lattice cell in its dilation T Omega has fixed area A0. The number of boundary cells is O(T), each weight O(T^16); interior discrepancy is O(T^2*T^15) by the derivative of the degree-16 weight. Thus the raw sum is T^18 integral_Omega |x|^16 dx/A0+O(T^17), T>=1, also valid for T bounded below by the inverse maximum radius with adjusted constant. Substitution beta=d gamma after the divisor expansion yields sum_d c_d(n)d^8 times this raw sum at T=B/d. Errors sum to O(B^17 sum_d d^-8); extension of the main series past the maximum possible d=O(B) costs O(B^10). All constants are uniform in n. This verifies A19's estimate including the non-prime levels. It is not a quantitative transfer to the unweighted graph distribution.

## 3. Geometry, relative removal of bad classes, and metric transfer

For a six-defect Euclidean flat cap disk with smooth geodesic boundary of circumference L, the distance f to its boundary is locally the minimum of finitely many unit-gradient affine functions off the cones. A minimizing normal segment cannot pass through a positive-curvature cone, and possible parallel-transported normal directions are among six directions by the pi/3 holonomy. Compactness of minimizing segments supplies the finite local branches; around each cone use finitely many developed sectors. Thus f is piecewise affine and locally concave along geodesics. Any interior minimizing path avoids cone points except possible endpoints, so the superlevel sets are connected; the complement connects to the boundary by minimizing normals. At a regular level the polygonal superlevel boundary is a single curve. Its exterior turns eta are nonnegative, and if k defects are still inside the total turn is 2 pi-k pi/3. Parallel offset gives perimeter derivative -2 sum tan(eta/2)<=-sum eta. At exceptional levels no upward jump: a positive-length disappearing edge can only lose perimeter, while a two-sided local valley is excluded by concavity. Before the first cone distance, k=6 and the regular-level turn is zero, so there are no corners and the normal flow is injective (multiple minimizing gradients would create a corner or an interior maximum before a farther point). Hence a flat cylinder extends up to that first distance. After the first cone distance the perimeter decreases at rate at least pi/3. Cutting back by L from that first distance gives residual thickness O(L), area O(L^2) and intrinsic diameter O(L) by the boundary-normal paths and boundary circumference. This is uniform in the cap, not compactness with an implicit cap-dependent constant.

A70's geometric short-cylinder lemma yields a circumference <=250 area/d_PE for large diameter: in a developing disk away from cones, the first overlap is a translation, because a nontrivial rotational holonomy would have its fixed point in the disk and violate the local isometry. Two independent sufficiently short periods would produce a compact flat torus with open image in the regular sphere, impossible. The cylinder core separates six defects on each side by Gauss-Bonnet. Conversely if beta is sufficiently short relative to sqrt(n), develop a star of noncrossing minimizing paths between the defects. Its coordinate norm is O(d_PE); for a primitive null e' in these coordinates, diagonalizing h along the fixed positive axis and using discreteness gives |h(e',v)| >= c n/d_PE. Thus the short beta implies large diameter; the geometric cylinder supplied by the lemma has circumference O(|beta|). Its primitive null is necessarily the same line by the pairing estimate above; therefore its circumference is exactly |beta|. The star/period and cylinder-shear identities are the established A70 prerequisites.

At beta=g gamma, conditional on a compatible z mod gK the transverse coordinate w=z/beta mod K runs over a translated copy of (1/gamma)K/K with uniform multiplicity g. For a fixed Jordan-measurable set the mesh discrepancy tends uniformly to zero as |gamma|->infinity. In a bounded B-scale window, g>H contributes at most O(B^18/H) by F_g bounded and primitive shell sums, and |beta|<epsilon B contributes O(epsilon^18 B^18); on the complement |gamma|->infinity. This proves relative, not merely absolute, equidistribution in the shrinking window.

In circumference-one normalization the coordinates are v=(q(w)+r^-2+t delta)e+f+w, t mod 1. The coarea density has factor r^17 dr dphi dw dt; generic distinct-defect shapes have full measure. By Fubini, choose one sufficiently small r0 and one t0 so almost every w is regular; regularity is open there. Cover arbitrarily close to full Haar measure by compact finite boxes in this open set. On them the original caps and collars vary continuously in finitely many regular cone/flat charts. Increasing cylinder height by A0(r^-2-r0^-2) and arbitrary full-period twist modifies only the e-coordinate, leaving those caps intact. Uniform local radii on the compact boxes, after multiplying by |beta|->infinity, imply the unit triangle tilings are simplicial: a bounded-unit-neighborhood witness of any nonsimplicial feature cannot occur in a developed flat or standard single-cone chart. The complement costs arbitrarily small relative mass; bounded beta costs O(1). This supplies o(B^18) removal, unlike an invalid argument using only global weak convergence.

Orientation-preserving stabilizers at fixed beta act on w by A in U(K) modulo K. If A is nonidentity its fixed locus lies in a proper subtorus of Haar measure zero; if A=id then translation and central shift cannot fix the vector. Reflection/antiunitary equivalence implies beta/conj(beta) is a unit, giving finitely many lines and O(B) lattice points of size O(B), weighted count O(B^17). Genuine automorphism orders are at most 120 by a flag at a pentagonal face, so weighted exceptional estimates imply the corresponding unweighted bounds. A generic unoriented graph counts two oriented tilings. Thus numerator half-factors cancel against the denominator ~A sigma_9(n)/2, A=809/(2^15*3^13*25), from A70 and Engel–Smillie. No new claim about arbitrary non-simple graph weights is made.

The extended cylinder has axial length T=A0 n/L+O(L). Extend axial coordinate s constantly across the caps. For the norm H=2 max(|a|,|b|,|a+b|) the axial Lipschitz coefficient is c(phi)=1/H*(e_perp). The previously established two-step chord lower bound gives graph distance >=c(phi)|Delta s|-1/3. Conversely choose a horizontal lift within L/2 of the optimal slope, run a balanced two-generator path within bounded distance of the chord in a buffered cylinder, and connect the cap endpoints using the uniform coarse bound d_G<=10 d_PE+25. The error is O(L+1), uniformly. Therefore D=A0 c(phi)n/L+O(L+1). For independent uniform triangles their axial fractions can be coupled to two independent uniforms U,V on [0,1] with O(L^2/n) exceptional probability and O(L+1) distance error. The cap mass, projection distortion and axial mesh size imply diameter-normalized measured GHP error O(L^2/n) in the tail window.

Set B=sqrt(n)/R. Tail events lie in L=O(B), and B->infinity, B=o(sqrt(n)). Metric errors divided by R sqrt(n) are O(B^2/n)=o(1). Use a dilation sandwich for the diameter indicator and the continuous pair test (1-|beta|/(B A0 c(phi)))_+^2; boundary mass tends to zero by the lattice asymptotic. The weighted count denominator cancels S(n), and the ratio of pair to diameter integral is E|U-V|^18=2/(19*20)=1/190. Exact normalization is checked independently in Section 6. The same homogeneity gives Pareto(18) diameter excess, with angular density proportional to c(phi)^18. GHP error O(R^-2) follows from L=O(B). For the critical moment, sequential uniformity implies uniform tail equivalence on H<=R<=sqrt(n)/H for sufficiently large H and n; otherwise a countersequence with both endpoints diverging contradicts the mesoscopic theorem. Layer cake, global C R^-18 upper bound and deterministic Z<=2 sqrt(n) bound the lower and upper omitted integrals by O(H^18) and O(log H). The central integral contributes 18 C (log(n)/2-2log H), proving 9 C log n. This checks both diameter and pair distances including sampling with replacement.

For the continuum theorem, the lattice-coordinate coarea calculation gives A0^-9 r^16 d^2 beta d^16 w dt; the w-cell volume is A0^8, central period one, quotient G. Dividing by total shell measure A zeta(10) yields the same cusp integral, with no discrete congruence factor. The uniform cap geometry and metric argument above apply directly. Hence the continuum constants and conditional limiting interval claims are accepted as well.

## 4. Independent group-order calculation

Use the real Gram matrix B from the A113 certificate, with q(x)=x^T B x/2 on one rank-eight summand. The positive definite unimodular inverse and root-box proof force each of the eight coordinates of q(x)=1 into [-2,2]. Independently enumerated all 5^8=390625 vectors using the literal integer q; 240 roots. A more economical transitivity certificate uses four E-linear maps that fix the other three coordinates and send z_i to -zeta z_i+z_(i+1)+zeta z_(i-1), with absent neighbors zero (this is the conjugate orientation of the Hermitian matrix, as fixed by the displayed real B). Each has order 3 and preserves q: the formula is the complex reflection I-theta times orthogonal projection onto the i-th basis line. Direct orbit enumeration of the first basis root under these maps visits all 240 roots at depths <=11. Then choose a second root adjacent to the first in the prescribed Hermitian Gram, tested by B(x,y)=B(x,zeta y)=-1. There are 27. The roots Hermitian orthogonal to the first number 72. For each of the 27 second roots, there are precisely 24 admissible ordered third/fourth pairs, using the adjacent and orthogonal constraints of the chain. Hence 648 completions, 155520 choices of ordered basis images. Preservation of B on the eight Z-basis vectors implies determinant +/-1, so these are exactly E-linear automorphisms, not just embeddings. Each rank-eight summand is connected by nonorthogonality of its chain basis, and any root has a nonzero inner product with some basis root. The full rank-16 roots are the disjoint union of these two systems, since q is integral positive on nonzero vectors. Its unitary group can independently act on or swap the two summands. Thus |U(K)|=2*155520^2=48372940800 and G=290237644800. The independent small census is [roots51.py](../sims/roots51.py).

## 5. Verification scope and priority

Locally replayed the exact files FullereneCusp113.lean (5c1b7c6f30f505c5557beae4c85a40953d0e86c1), FullereneFiniteShell113.lean (ebbd6235c26604075ada353c24ff0a5d7bfea0a5), FullereneRamanujan19.lean (a81e248db5b7defb8b6e44869cd4563cf73e6970) under Lean 4.36.0-rc2 with --error=hasSorry and their warningAsError options: 15+18+3 named reports, standard logical axioms only. The first proves actual rank-eight quadratic form identities, SOS, universal root-box bound and numerical constant arithmetic; the second gives exact Bezout and arbitrary-gcd modular-fiber/central quotient identities and density layer powers; the third proves the abstract prime-power count recurrence. They are correctly scoped and do not by themselves prove the geometric, Gauss-sum, equidistribution or limit statements. Independent full proof reconstruction above was necessary. The new shell certificate below adds seven strict named reports. The root group count here is exact finite Python, not asserted as kernel-evaluated.

Scoped literature: Engel–Smillie, The number of convex tilings of the sphere by triangles, squares, or hexagons (arXiv:1702.02614v2), Theorem 1.1 and Propositions 3.1–3.8, provide the weighted global enumeration and lattice/unitary group; reviewed primary extracted text. Direct PDF image retrieval was unavailable. Thurston, Shapes of polyhedra and triangulations of the sphere (arXiv:math/9801088), provides the period model and complex hyperbolic geometry; neither of these inputs states the uniform every-exact-level shrinking-window equivalents or the explicit second-order shell corrections below. The new companions do not answer an additional separately identified original question. No claim of exhaustive literature novelty or external peer review.

## 6. New exact width polynomial, sharp boundary oscillations and independent constants

Write m(beta)=max(|c|,|d|,|c+d|) and N(beta)=|beta|^2=c^2+cd+d^2. The axial diameter slope of A19 is 2/m(beta): indeed H=2 max(|a|,|b|,|a+b|), so its dual axial coefficient gives A0 c(phi)/|beta|=2/m(beta). Thus the mesoscopic diameter cutoff for the leading metric is precisely m<=M=2B (strict cutoffs use the left limit); the two-point test has weight (1-m/M)_+^2.

Define S_0(m)=sum_(m(beta)=m) N(beta)^8. The integer shell consists of the six disjoint half-open sides obtained from (m-j,j), 0<=j<m, by units. Norm on each side is m^2-mj+j^2. Therefore S_0(m)=6 sum_(j=0)^(m-1)(m^2-mj+j^2)^8, exactly. Its universal closed polynomial is

S_0(m) = (4275/2431)m^17 + 8m^15 - (56/5)m^13 + 24m^11
         - (254/5)m^9 + (1016/11)m^7 - (8292/65)m^5
         +112m^3 - (3617/85)m.

Proof: [CuspShell51.lean](../sims/CuspShell51.lean), exact blob 79fae1ac7d08b06eeb8d77e29dcd7356a3fc5d9c, proves literal coordinate partition, side uniqueness, norm identity, the polynomial antidifference for every integer m,k, summation by induction, and diagonal evaluation. The scale denominator is 12155. There is no finite-fit inference.

The exact weighted shell before division by G is
S_n(m)=sum_(d|m) c_d(n)d^8 S_0(m/d).
This follows by substituting beta=d gamma in the Ramanujan expansion; homogeneity m(d gamma)=d m(gamma). It holds for all m,n as a lattice identity and counts the parabolic weighted orbits when m is in the small-period range. Define W_n(M)=sum_(1<=m<=M) S_n(m) for real M>=1. Put k=4275/2431 and B2(t)=t^2-t+1/6. The exact polynomial and power sums give, uniformly in real T>=1,

sum_(m<=T) S_0(m) = (k/18)T^18 + k(1/2-{T})T^17
   + [17k B2({T})/2+1/2] T^16 + O(T^15).

Indeed for integer J the first three power-sum coefficients from the m^17 term are J^18/18+J^17/2+17J^16/12, while the 8m^15 term contributes J^16/2. Substitute J=T-{T}, expand, and bound all lower powers uniformly. Consequently

W_n(M) = (k/18) M^18 sigma_(-9)(n)/zeta(10)
 + k M^17 sum_(d>=1) c_d(n)d^-9 (1/2-{M/d})
 + M^16 sum_(d>=1) c_d(n)d^-8 [17k B2({M/d})/2+1/2]
 + O(M^15).

This is uniform in n: after convolution, remainder <=C M^15 sum_d |c_d|d^-7, and all extended tails are O(M^10), since |c_d|<=d. The displayed series converge absolutely uniformly. At integral M the d=1 contribution to the second coefficient dominates the other d: it is >=(2-zeta(8))/2>0 before the factor k. Immediately below an integer the coefficient is negative up to a vanishing boundary adjustment. Also each integer jump S_n(m)>= (2-zeta(7)) S_0(m). In particular no uniform o(M^17) remainder is possible for the leading term alone. This makes the A19 O(B^17) estimate sharp for the diameter region and identifies its explicit discontinuous correction.

At M=2B, divide the leading term by G and by A sigma_9(n). The exact cancellation and B^18=n^9/R^18 give
C_D zeta(10)= k 2^18/(18GA)=280166400/1966679.
This independently reproduces the constant without the angular integral. The same calculation with the pair test below gives C_Y zeta(10)=1474560/1966679.

## 7. New pair smoothing removes the boundary-order term

Define P_n(M)=sum_(m>=1) S_n(m)(1-m/M)_+^2. For each fixed r>=2,
sum_(1<=j<=T) j^r(1-j/T)^2 =
  T^(r+1) * 2/((r+1)(r+2)(r+3)) + O_r(T^(r-2)).
To see this directly, write the sum as the three power sums of exponents r,r+1,r+2 with coefficients 1,-2/T,1/T^2. For exponent l the first three terms at real T are T^(l+1)/(l+1)+(1/2-{T})T^l+(l/2)B2({T})T^(l-1)+O(T^(l-2)), by the integer Faulhaber polynomial and substitution. The next two coefficients cancel exactly: 1-2+1=0 and r-2(r+1)+(r+2)=0. Thus the raw pair sum is
P_0(M) = (k/3420) M^18 + (1/306)M^16 + O(M^15),
where 3420=18*19*20/2 and 1/306=8*2/(16*17*18). Substituting d gamma as before gives the uniform-in-n two-term asymptotic

P_n(M) = (k/3420) M^18 sigma_(-9)(n)/zeta(10)
        + M^16 sigma_(-7)(n)/(306 zeta(8))
        + O(M^15).

The d tails and the remainder have the same absolutely summable bounds as in Section 6. The second coefficient is strictly positive and bounded above and below uniformly in n. Hence the pair test has a genuine second-order correction of order M^16, not M^17, with no sawtooth at that order. This improves the generic weighted error estimate on this specific continuous statistic; it is **not** an O(M^16) error for the actual unweighted graph count or graph-distance probability, because the relative exceptional-set estimate and finite-mesh metric approximation have not been made that strong. These are new explicit arithmetic companions only. Further work: quantitative collision/automorphism removal and exact bounded-width graph counts.
