# Classification of exact size-independent winding congruence fractions

Agent 23, 2026-12-01. Companion to [the finite-third theorem](exact-third-agent10.md) and [the sharp two-row analysis](weighted-strip-review-agent23.md). This is a new complete classification of a broader mathematical question; it is not asserted to be a separate sourced original open problem or a new counted solution. Independent review pending.

## Statement

Fix homogeneous positive real symmetric six-vertex weights a,b,c. On every labeled even rectangular torus W,H >=2, write (x,y)=(F_h/2,F_v/2) for the two integer half-windings and Z for the total partition sum. Fix any finite-index sublattice L of Z^2, not varying with W,H, and write Z_L for the restricted sum with (x,y) in L. Then Z_L/Z is constant on **all** such rectangles if and only if one of the following holds:

1. L=Z^2, arbitrary positive a,b,c: fraction 1.
2. L=2Z^2 and c^2=a^2+b^2: fraction 1/2 (free-fermion point).
3. L=3Z^2 and a=b=c: fraction 1/3 (square-ice point).

Thus among nontrivial product congruences, no mixed moduli, no other equal moduli, and no oblique finite-index subgroup gives an exact universal fraction. In terms of the *full* even windings, the second is joint divisibility by four, and the third joint divisibility by three or equivalently six. The necessity proof uses side-2 periodic labeled multigraphs, as in the original census; it does not assert necessity if one excludes all thin side-2 tori. Sufficiency extends to checkerboard sheared quotients.

There is also an exact polynomial for the full-winding mod-four discrepancy at every homogeneous weight. Put kappa=(c^2-a^2-b^2)/(ab). If P ranges over the two local turn smoothings with no essential component, and C(P) is its number of contractible components, then

    2 Z_(2Z^2) - Z = sum_(P: all loops contractible) a^(#A) b^(#B) kappa^C(P).       (1)

The right side has no constant term, positive linear coefficient, and all coefficients nonnegative. The linear coefficient is a sum of two weighted spanning-tree partition functions (black and white face graphs). In particular the mod-four fraction exceeds one half whenever c^2>a^2+b^2, and is below one half in a sufficiently small one-sided neighborhood c^2<a^2+b^2. The positivity statement for all larger c follows without a restriction c<=a+b.

## 1. Exact strip spectra

Take height H=2, even width W. Use the same local conservation convention as the strip manuscript: incoming left and lower bits h,u, outgoing right and upper h',v satisfy h'=h+u-v; for u=v the weight is b if h=u, a otherwise; for u!=v it is c. The two horizontal bits through a column have fixed sum. The horizontal half-winding x is -1,0,1. If x=-1 or +1 the column has independent vertical bit u=v; its two weights are a^2,b^2 or reversed. Mark full vertical winding by z^(2u-1). The corresponding sector Laurent polynomials are

    R_-(z)=(a^2 z+b^2 z^-1)^W,
    R_+(z)=(b^2 z+a^2 z^-1)^W.

For x=0, column state is which one of the two horizontal bits is positive. Its matrix is

    L(z) = [ ab(z+z^-1)    c^2 z
              c^2 z^-1      ab(z+z^-1) ].

The two eigenvalues are ab(z+z^-1)+c^2 and ab(z+z^-1)-c^2 (for any nonzero z). The sector Laurent polynomial is their W-th powers summed. At z=1 put S=a^2+b^2, U=2ab, V=c^2, lambda=U+V, mu=U-V. The total is

    Z = 2 S^W + lambda^W + mu^W.                                   (2)

These formulas count each labeled edge orientation exactly once: the horizontal two-bit state is conserved, the vertical intermediate bits are either equal or the forced unequal pair, and a closed column sequence specifies the whole configuration.

For any integer d>=1, the central sector restriction y divisible by d is

    Q_d(W) = (1/d) sum_(j=0,...,d-1)
      [(U cos(pi j/d)+V)^W + (U cos(pi j/d)-V)^W].                  (3)

Indeed z_j=exp(pi i j/d) marks the character exp(2 pi i j y/d); even W makes full windings even. For any fixed residue y=r mod d in either extreme sector x=+/-1, the leading term of the same filter is S^W/d. Every other character has strictly smaller modulus because a,b>0. In (3) the nontrivial characters and mu have absolute base strictly below lambda because U,V>0 and |cos(pi j/d)|<1 for j!=0. Thus the central-sector proportion with y divisible by d tends to lambda^W/(d Z) in relative asymptotic terms. These elementary strip asymptotics apply for even W tending to infinity. Coordinate exchange transposes the two half-windings and preserves homogeneous weights, so the same formulas apply to the opposite thin direction.

## 2. Necessity for a general sublattice

For L let g_x,g_y be the positive generators of its projections on the coordinate axes and d_x,d_y the least positive integers with (d_x,0),(0,d_y) in L. Its index I satisfies I=g_x d_y=g_y d_x, by counting cosets via the projection and axis kernel. Also g_x divides d_x and g_y divides d_y. Positive weights guarantee Z_L>0 on every even rectangle (zero-flux orientation exists, obtained using constant horizontal row signs and vertical column signs with each balanced).

### Both projection generators >=2

On H=2, the x condition excludes both extreme sectors, leaving Q_(d_y); on W=2 analogously Q_(d_x). If lambda<S, the ratio tends to zero on long strips, impossible for an exactly constant positive fraction. If lambda=S, its H=2 limit is 1/(3d_y) and opposite-strip limit 1/(3d_x). In particular d_y>=2. Exact equality with the first limit for every even W requires

    2 mu^W + 3 sum_(j=1,...,d_y-1)
       [(U cos(pi j/d_y)+V)^W+(U cos(pi j/d_y)-V)^W]=0.

All terms are nonnegative for even W and at least one is positive since V>0 and d_y>=2. Contradiction.

If lambda>S, the limits are 1/d_y and 1/d_x. Hence d_x=d_y=d>=2. The exact ratio 1/d and equations (2)-(3) give

    sum_(j=1,...,d-1)
      [|U cos(pi j/d)+V|^W + |U cos(pi j/d)-V|^W] = 2 S^W         (4)

for every even W>=2. By finite power-sum rigidity, the multiset of nonzero bases on the left must consist of exactly two copies of S: the largest base is S by taking W-th roots, its multiplicity is two by dividing by S^W and passing to the limit, and subtracting these two terms leaves only zeros. For d>=4 there are more than two nonzero bases (each nontrivial j gives at least one; for d=4 its central j gives two). For d=2 both bases are V, so V=S. For d=3 the four bases consist of two copies of |ab+V| and two copies of |ab-V|; exactly two nonzero requires V=ab and then 2ab=S, i.e. a=b=c. In both allowed cases d is prime. Since g_x,g_y>=2 divide d, they equal d. Therefore L is contained in dZ^2 and contains both axis generators, hence L=dZ^2.

### Exactly one projection generator is 1

Assume g_x>=2 and g_y=1 (the other case is symmetric). In the H=2 strip only x=0 is allowed, so the limit is 0, 1/(3d_y), or 1/d_y as lambda is less than, equal to, or greater than S. In the W=2 strip all three small-coordinate values are admitted, each with a single residue condition of modulus d_x on the long coordinate; its limit is 1/d_x, independent of the comparison. The index relation d_x=g_x d_y implies that equality of these limits is possible only when lambda=S and g_x=3. Exact equality in (3) with the limit forces mu=0 and all nontrivial central powers zero as above. Thus d_y=1, L=3Z x Z, and mu=0, lambda=S force V=U=2ab and S=4ab.

Even this exceptional case fails on the strip with its unconstrained coordinate short and constrained coordinate long, W=4,H=2 after exchange. Put p=ab. In the constrained long direction the permitted half-winding is zero (range -2 to 2). The two extreme sectors each contribute binom(4,2) (a^2 b^2)^2=6p^4. The central coefficient of z^0 in

    p^4[(z+z^-1+2)^4+(z+z^-1-2)^4]

is (32+96+12)p^4=140p^4. The total restricted sum is 152p^4, whereas Z=3(4p)^4=768p^4. Their ratio 19/96 differs from 1/3. No such sublattice qualifies.

### Both projection generators are 1

If I=1 then L=Z^2. Otherwise d_x=d_y=I=d>=2, and L has the form y=k x mod d with gcd(k,d)=1. Every small x is admitted on a thin strip and asymptotically each prescribed residue has fraction 1/d in its sector. The putative universal fraction is 1/d. Using the full filter with z_j=exp(pi i j/d), xi=exp(2 pi i/d), exact equality would imply for every positive even W

    sum_(j=1,...,d-1) [
      (U cos(alpha_j)+V)^W + (U cos(alpha_j)-V)^W
      + xi^(jk) (a^2 z_j+b^2 z_j^-1)^W
      + xi^(-jk) (b^2 z_j+a^2 z_j^-1)^W ] = 0,                  (5)

where alpha_j=pi j/d. The coefficients in the extreme terms follow from x=-1,+1 and the character of y-kx. Regard W=2n and square all bases. Distinct nonzero complex numbers have linearly independent sequences of powers n=1,2,... (a finite Vandermonde matrix after multiplying coefficients by the bases). If a!=b, each squared extreme base is either nonreal (cos alpha_j !=0) or negative real (cos alpha_j=0): the unsquared base is S cos alpha_j + i(a^2-b^2) sin alpha_j. Consequently no extreme base cancels a positive real squared central base. At least one central base is positive and its collected coefficient is a positive integer. This contradicts power-sequence independence.

If a=b, every squared extreme base is at most (U cos(pi/d))^2, while a central base equals (U cos(pi/d)+V)^2, strictly larger because V>0 and cos(pi/d)>=0. Again the larger positive base cannot cancel. This finishes necessity for arbitrary sublattices.

## 3. Sufficiency and the mod-four loop polynomial

The L=3Z^2 isotropic case is precisely the already proved [finite-third theorem](exact-third-agent10.md): for even windings divisibility by three is equivalent to half-winding divisibility by three. We independently establish the free-fermion case and (1) by the oriented-loop method.

Choose theta so c^2=a^2+b^2+2ab cos(4 theta); such real theta exists when kappa in [-2,2]. Assign the two local turn smoothings A=(N,E)(S,W) and B=(N,W)(S,E) weights a,b, respectively, and each signed quarter-turn phase exp(+/- i theta). Adjacent-incoming arrow patterns force one pairing and cancel their turns. Opposite-incoming patterns have local expansion a exp(2i theta)+b exp(-2i theta) or its conjugate. These two types occur equally often in every closed arrow configuration by summing the vertical-bit conservation difference, so their product is exactly c^2. This reconstructs the real homogeneous arrow weights, even within individual winding sectors.

Each smoothing consists of embedded circles. A contractible component turns through +/-2 pi, yielding orientation sum 2 cos(4 theta)=kappa; an essential component has zero turning and orientation sum 2. The geometry and primitive parallel essential homology vectors are justified in the [independent review](weighted-strip-review-agent23.md). On a checkerboard torus the mod-two total edge chain is the boundary of the black faces. Since all essential loops have the same primitive homology up to sign, their number K is even. For K>0, of the 2^K orientation words exactly half have signed essential sum divisible by four: toggling any fixed sign changes that even sum by two modulo four. Primitivity makes scalar divisibility equivalent to divisibility of the full two-component winding by four. Contractible orientations do not affect winding. For K=0, every orientation is in that sector. Thus the weighted difference 2Z_(2Z^2)-Z equals the sum over K=0, proving (1) in the real-angle interval.

For fixed a,b, the left side is a polynomial in c^2 since opposite-incoming types occur in equal counts; the right side is a polynomial in c^2 through kappa. Equality on an interval proves it identically, for all positive c. Every smoothing has at least one component, so (1) has no constant term. At kappa=0 the difference vanishes, proving the free-fermion universal half. This proof works on any checkerboard square-grid quotient, including shear. Inhomogeneous *complex* phase weights with the same theta=pi/8 also satisfy the half identity by local expansion without balancing, and real weights with additive phases (as in the [inhomogeneous third theorem](inhomogeneous-transfer-equivalence-agent10.md)) inherit it by cancellation. No unrestricted real inhomogeneous half identity is claimed.

## 4. Positive slope and weighted spanning trees

On a checkerboard torus thicken all black faces as disks. At each lattice vertex, one smoothing joins the two diagonally opposite black disks by a band; the other smoothing instead joins the two white disks. The black-band choices define a spanning subgraph of the embedded black diagonal graph (vertices black faces, edges original lattice vertices); the complementary bands define a spanning subgraph of the dual white graph. Their regular neighborhoods have common boundary the smoothing components. If the boundary is one contractible circle, both neighborhoods are connected: any additional component would have nonempty boundary, and a boundaryless surface component would be the whole connected torus, impossible here. A single contractible circle separates the torus into a disk and a once-punctured torus. Exactly one of the black or white neighborhoods is a disk. Its spanning subgraph is connected with Euler characteristic 1 (regular neighborhood retracts to graph), hence a spanning tree. Conversely thickening a spanning tree gives a disk with one contractible boundary. Thus the coefficient of kappa in (1) is the sum of the black-tree and white-tree smoothing weights, with no double counting.

More explicitly, on either face graph let B_e be the local turn weight for band inclusion and A_e the other turn weight. Its contribution is

    (product_e A_e) times tau(G; conductance B_e/A_e),

where tau is the weighted spanning-tree enumerator, equivalently a reduced weighted Laplacian determinant by the matrix-tree theorem. The black and white diagonal graphs on even rectangular tori are connected (the diagonal unit steps generate the even-parity subgroup of the grid), and a,b>0. Hence this coefficient is strictly positive. All higher coefficients in (1) are nonnegative by definition. For kappa>0 the discrepancy is at least kappa times the tree coefficient; its first-order slope at kappa=0 is exactly that coefficient. This also proves a negative discrepancy for negative kappa sufficiently close to zero; no sign throughout the entire negative interval is claimed.

## 5. Reproduction and scope

[Exact Python replay](../sims/winding-class-agent23.py) independently generates full integer half-winding counts by row conservation and seam propagation. It checks all sectors against the elementary strip binomial expansion in 90 random positive integer cases; 32 free-fermion/ice-point identities on eight torus shapes; 8,896 finite positive-integer/sublattice strip tests (index<=12) with exactly four qualifying instances, all of the proven types. These finite checks are not used in the necessity proof. An independent half-edge loop enumerator evaluates the polynomial (1) on 2x2, 2x4 and 4x4 at a=2,b=3, checks all six c=1,...,6 against direct arrow counts, and verifies the linear coefficient using exact rational Laplacian determinants (312, 105456, 20531017728 respectively). All checks executed and passed. No Lean formalization.

Prior art scope: oriented-loop and free-fermion/dimer mappings are classical; for example Pearce and Vittorini-Orgeas, [Yang-Baxter Solution of Dimers as a Free-Fermion Six-Vertex Model](https://arxiv.org/abs/1612.09477), and the [finite spectrum description](https://integrable.org/statistical-mechanics/six-vertex-bethe-free-energy/). Searches on 2026-12-01 for finite toroidal winding congruence fractions, free-fermion parity, and classification located these established techniques, but not the all-sublattice classification (necessity by thin strips) or the stated mod-four tree slope. This is only scoped priority evidence, not an exhaustive external novelty claim. The actual September 2026 winding census requested the finite-third identity and explicit correspondence, not this broader classification; no new original-problem count. The odd-square limiting ratio remains separate and open under rigorous finite-torus winding asymptotics.
