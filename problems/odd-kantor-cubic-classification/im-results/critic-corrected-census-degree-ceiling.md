# Odd-characteristic cubic Kantor classification: Critic reconstruction, corrected equation, census and dimension/degree ceiling

6 December 2026. Supplementary Critic mathematical ACCEPT of Agent21's [unrestricted proof](odd-cubic-classification-agent21.md), exact blob `0fbd018f90f15f7e4a52f50cc0a48b2c0ccf5815`. This is not a persistent-identity A/B vote. The independent extensions below are author-level until separately reviewed. No verified-original increment.

## 1. Source fidelity and independent reconstruction

Bartoli–Durante–Grimaldi–Timpanella, [JAC 64:16 (2026), §5.2.1, P5.4](https://doi.org/10.1007/s10801-026-01570-3), ask whether their odd-field family (14) is equivalent to the Kantor ovoid of §3.3; their prose also asks uniqueness among cubic ovoids. The [preprint v1](https://arxiv.org/abs/2502.02219), p. 19, has a negative Z^3 term and a positive Y^2 Z term in f2, negative XZ, positive C4 YZ, and a positive 2 C4 Z^2/3 contribution. Its f1 omits the X term although f3 contains a1,0,0. The publisher HTML/PDF extraction loses the sign before XZ. Preprint PDF text and publisher text were inspected; the attempted page screenshot was inaccessible. We distinguish the literal printed family (which is empty as a family of actual ovoids) from the nonvacuous intended classification. A precise consistent correction is established below, without claiming to know the authors' editorial intent.

Use vector order F=(f3,f2,f1), and the actual quadric st+u·v=0. Its graph points are (1,u,F(u),-u·F(u)), plus infinity (0,0,0,1). The polar form of two finite graph points equals minus d·(F(u+d)-F(u)), where d is their difference. Infinity pairs to 1 with every finite graph point. Thus the exact graph condition is

    d·(F(u+d)-F(u)) != 0    (d != 0).

It implies that T -> d·F(u+Td) is a permutation on every line; conversely, permutation on every such line implies the condition. The graph has q^3+1 distinct projective points, the ovoid size; pairwise noncollinearity implies every generator meets it exactly once by the standard regular point–generator incidence count.

I reconstructed the general proof with the following checks, including the small field q=5.

- Cubic permutations in characteristic >3: after depressing a monic cubic to T^3+PT, a collision is equivalent to 3X^2+Y^2=-P with Y nonzero. Every nonzero value is represented by the binary form in q-1 or q+1 ways (split factorization or quadratic-field norm), and at most two solutions have Y=0. Thus P=0 and -3 nonsquare are necessary and sufficient. The latter is equivalent to q=2 mod 3 via T^2+T+1. Genuine quadratics cannot permute an odd field.
- Write F=P3+P2+L u+constant and H=d·P3(d), G=d·P2(d), k=grad H-P3. The cubic/quadratic/linear coefficients are H, G+k·u, C0+C1+C2, where C0=d^T L d, C1=(grad G-P2)·u, C2=d^T DP3(u)d. Euler gives k·d=C2(d,d)=3H. The three identities obtained from (G+k·u)^2=3H(C0+C1+C2) are initially pointwise in d, using degree at most two in u. If H=0 then G+k·u=0 and the linear coefficient never vanishes. If H is identically zero, interpolation first kills P3 and then root-freeness kills P2. A ternary quadratic cannot be anisotropic: if singular use the radical; otherwise diagonalize, fix the third variable to 1 and use the intersecting square-value sets for the first two variables. Thus H is nonzero and q=2 mod 3.
- For each d the symmetric matrix R(d) of C2 has rank at most one. For H nonzero this follows from the quadratic-coefficient identity; at H=0, a quadratic polynomial of rank at least two is surjective (complete squares, or a nonzero radical linear term). The 2x2 minors have total degree four, strictly below q even at q=5. They vanish formally. A primitive homogeneous column of R gives R=rho vv^T over the fraction field; the valuation at each prime of rho is nonnegative because some coordinate of v is a unit at that prime. Homogeneity gives deg rho+2 deg v=2. The fixed-vector case and the linear-matrix case exhaust the possibilities.
- In the fixed-vector case C2=D(d)l(u)^2, k=D l grad l, P3=(l^2 grad D-D l grad l)/3. The derivative identity forces D=l m. If l,m are independent, G=l m n and l C0=m n^2, obtained at l=1 by interpolation on m nonzero (degree at most three in m, at most two in the other variables). Then l divides n and C0 vanishes on ker l. If m=lambda l, write G=l R2; at l=1 the formal degree-four equality R2^2=lambda C0 forces R2=l n and C0=n^2/lambda. A nonzero vector in the common kernel of l,n contradicts the linear coefficient condition. These arguments use only degree-four interpolation, valid at q=5.
- In the matrix case C2=kappa(u^T M d)^2, write M=S+A with S symmetric and A skew. Q=d^T S d. The identities k=kappa Q M d and H=kappa Q^2/3 follow pointwise using k·d=3H to fix the sign, then interpolate degree three. The derivative gives

      P3(d)=kappa Q(d)(S/3-A)d,
      Q(u)Q(d)-(u^T S d)^2=3(u^T A d)^2.

  The Gram-minor identity is valid even for singular S. In dimension three the cross product is onto (a basis of w-perpendicular has cross product a nonzero multiple of w), so adj(S)=3bb^T for the skew vector b. Rank is exactly two: rank at most one reduces to the excluded fixed-vector case, and rank three has rank-three adjugate. After diagonalizing S on its two-dimensional support, A is supported on that plane, its off-diagonal entry alpha obeys s1 s2=3 alpha^2, and Q is anisotropic on the quotient by its one-dimensional radical.
- The q=5 lower-degree step is sound without degree-six interpolation: in radical coordinate x, G has no x^3 term. For fixed nonzero (y,z), G(x,y,z)^2=kappa Q^2 C0 has degree at most four in x and is a polynomial identity, so G has degree at most one in x. Write G=x R2+R3. The x^2 coefficient gives R2^2=kappa c0 Q^2 (degree four); c0 is nonzero by the radical direction condition. Therefore R2=gamma Q, gamma nonzero. The x coefficient then forces Q to divide R3 (degree-three interpolation). Hence G=Q l, with l nonzero on the radical. Multiplying the differences by Q and interpolating degree four proves C0=l^2/kappa and C1=2l(d) u^T M d on all directions. Thus

      P2=Q grad l-2 l A d,     Lsym=(grad l)(grad l)^T/kappa.

  Translation removes the constant; a skew linear shear removes Lskew. Rescale M and kappa, diagonalize, and use an invertible free-axis change to make S=diag(0,1,3), A23=1, kappa=-3, l=-3x. This yields exactly the §3.3 formula, and the same equations directly give sufficiency. No circular use of the source's factorization hypothesis or large-q theorem occurs.

**Verdict:** accept the unrestricted mathematics, including q=5. Literal P5.4 must be recorded with the source discrepancy, not silently counted as a proof of a false existence premise. Two distinct persistent nonauthor reviews and scoped priority clearance remain required for promotion.

## 2. A consistent corrected equation (14), with explicit projective equivalence

Let e^2=1, C,D,b,a,h arbitrary, where C,D correspond to C4,D4 and b,a,h to b1,0,0,a1,0,0,a0,1,0. Define T=3y^2+z^2 and P=x+C y+D z. Here is a compact expression for the corrected map, in the order (f3,f2,f1), multiplied by 27:

    Xf = -27 x -18 T -27(2C+b)y -27(2D+a)z,
    Yf = -12 T(y+e z) -18 C T -36 e P z
         +27(b x-C^2 y-(2CD+h)z),
    Zf = -4 T(z-3e y) -18 D T +36 e P y
         +27(a x+h y-D^2 z).

Relative to preprint (14), after dividing by 27, this changes precisely three signs in f2: Y^2Z from +4e/3 to -4e/3, the C4 part of Z^2 from +2C4/3 to -2C4/3, and C4 YZ from +4e C4/3 to -4e C4/3; its negative Z^3 and XZ are retained. The missing a1,0,0 X term in f1 is restored. This is a proved consistent family, not a purported author-issued erratum.

Let d=(r,s,t), T_d=3s^2+t^2 and

    R_d = 3(r+C s+D t)+2(3ys+zt-e yt+e zs)+T_d.

For the scaled map the exact secant is

    d·(27 F(u+d)-27 F(u)) = -3 R_d^2 - T_d^2.             (A)

Since -3 is nonsquare, vanishing forces T_d=R_d=0, hence s=t=0 and then r=0. This proves existence for every corrected parameter tuple, including q=5. The graph points are genuine points of the exact source quadric and have no forbidden distinct pair.

More explicitly, let K be the canonical §3.3 map in vector order, and let B be the invertible base map (x,y,z)->(P/2,y,-e z/3). Then

    F(u) = (4/3) B^T K(Bu) + N u,

where the skew matrix N has N12=-(C+b), N13=-(D+a), N23=-(CD+h). The remaining entries are forced by skew symmetry. The inverse coordinate map is x=2x'-Cy-Dz, y=y', z=-3e z'. Each transformation is realized by a projective isometry or similitude: base congruence by (s,u,v,t)->(s,Bu,B^(-T)v,t) or its inverse, output scalar by scaling v,t, and skew shear v->v+Nu. Thus every corrected tuple is explicitly equivalent to Kantor, not merely pairwise noncollinear.

For the exact printed preprint f2, relative to Yf above its scaled value is Yf+72e y^2 z+36C z^2+72e C yz. On d=(r,1,0), only f3 and f2 enter, so the omitted X term in f1 is immaterial. The printed scaled secant is exactly

    -3(3r+3C+6y+2e z+3)^2 -9 +72e(2y+1+C)z.

For any x, choose y=-C/2, z=e/8 and r=-(3C+6y+2e z+3)/3. Both the square and constant remainder vanish. This produces a forbidden pair for every tuple in characteristic >3 (independent of q mod 3). The counterexample does not depend on visually guessing a sign in the journal: it concerns the explicit preprint formula.

## 3. Automatic quadratic factorization and exact fixed-coordinate census

For every unrestricted graph satisfying the classification in §1, use the general parameters Q,S,A,M,kappa,l, and the lower-degree identities. With d arbitrary, set J=l(d)+kappa u^T M d+kappa Q(d)/2. Direct summation of the three line coefficients gives

    kappa d·(F(u+d)-F(u)) = J^2 + kappa^2 Q(d)^2/12
                         = (J+kappa xi Q(d)/6)(J-kappa xi Q(d)/6),

where xi^2=-3 in F_(q^2). Each factor is a genuine quadratic polynomial in base/difference coordinates. Thus the source's splitting hypothesis is automatic for every odd-characteristic cubic graph ovoid, with no large-field bound.

For q=2 mod 3 and p>3, the number of distinct graph maps F:F_q^3->F_q^3 of total degree at most three is

    A(q) = q^9 (q-1)^3 (q^2+q+1) = q^6 |GL(3,q)|/(q+1).

It is zero for q=1 mod 3. All admissible maps have degree exactly three. If F(0)=0 is required, divide by q^3. This counts maps in fixed coordinates, not projective equivalence classes.

Proof: choose the radical line in q^2+q+1 ways. On its quotient, a binary symmetric quadratic a y^2+2b yz+c z^2 is anisotropic exactly when a!=0 and b^2-ac is nonsquare. There are (q-1)q(q-1)/2 choices, since a,b and the nonsquare discriminant determine c. For every such S, the skew form A is zero on the radical and has exactly two choices on the quotient: in diagonal coordinates alpha^2=s1 s2/3, a nonzero square because both -s1 s2 and -3 are nonsquares. Choose kappa in q-1 ways. For fixed cubic data choose l nonzero on the radical in q^2(q-1) ways, choose the skew part of L in q^3 ways, and choose F(0) in q^3 ways. Conversely every such choice gives a map by the exact secant identity and its nonzero linear radical coefficient.

The only parameter redundancy is (S,A,kappa,l)->(rho S,rho A,kappa/rho^2,l/rho) with rho!=0. Indeed H=kappa Q^2/3 determines Q up to scalar by unique factorization, and k=kappa Q M determines M up to the corresponding scalar. G=Q l determines l and the lower data then determine Lskew and F(0). The redundancy acts freely. Divide by q-1 to obtain the displayed count. In particular the number of distinct leading cubic parts is q(q-1)^2(q^2+q+1), with q^8(q-1) completions per part. For q=5 the total is 3,875,000,000, with 2,480 leading parts. There is no ambiguity between polynomial functions and polynomial coefficients because degree three is less than q.

## 4. New dimension ceiling: no cubic graph ovoid in Q+(2n+1,q) for n>=4, p>3

Let F:F_q^n->F_q^n have total degree at most three, and impose the same graph secant inequality in n variables. There is no such F for n>=4 and p>3. This is a degree-restricted partial result toward the general Q+(9,q) ovoid nonexistence conjecture, not a solution of that conjecture.

Proof. The entire line-permutation, homogeneous decomposition and rank-one matrix argument in §1 is dimension independent. For n>=3 the case H=0 is excluded by a quadratic having a nonzero zero, as above (restrict to three variables). The fixed-vector case is excluded verbatim: for l,m independent the interpolation at l=1 has degree at most three in m, at most two in each remaining coordinate; for m proportional to l the degree-four polynomial identity makes C0 a scalar square of a linear form, and ker l intersects its kernel nontrivially for n>=3.

In the matrix case obtain the same Gram-square identity in dimension n. Diagonalize S by congruence. If three diagonal entries a,b,c are nonzero, take u=e1 and d=e2, e3 and e2+e3. Writing U=A12,V=A13, these give ab=3U^2, ac=3V^2, a(b+c)=3(U+V)^2. Thus U,V are nonzero, but 6UV=0, impossible. Rank S is at most two. If rank at most one, the same coordinate-pair tests give A=0 and the rank-one case is the already excluded fixed-vector case (rank zero gives H=0). So rank S=2; tests involving each radical basis vector show A is zero on the radical W. The two-dimensional quotient is anisotropic by the same determinant condition.

Here dim W=n-2>=2. Choose d0 outside W, so Q(d0)!=0. On W we have H=0, hence G=0 pointwise, and C0 is nonzero on every nonzero vector of W by the line condition at u=0. The restriction of G to W is formally zero (degree three <q). Thus the polynomial v->G(d0+v) on W has degree at most two. For every v in W,

    G(d0+v)^2 = kappa Q(d0)^2 C0(d0+v).

The degree is at most four <q, so this is a formal identity; its right side has degree at most two. The left side forces G(d0+v) to have degree at most one. Comparing homogeneous degree two parts yields C0(v)=l0(v)^2/(kappa Q(d0)^2) for some linear form l0 on W (possibly zero). A linear form on a space of dimension at least two has a nonzero kernel vector. This contradicts nonvanishing of C0 on W. This proves the claimed dimension ceiling, including q=5. The Lean file checks the decisive three-diagonal algebra and two-dimensional kernel step; interpolation and the tensor proof are analytic.

For context, [Notes on Cooperstein Ovoids in Finite Geometries of Type E6,1, Mathematics 12 (2024), 3720](https://doi.org/10.3390/math12233720), introduction, records Q+(9,q) existence as open in characteristics other than 2 and 3. The full graph parametrization of an ovoid is available in every dimension: take an ovoid point at infinity, choose complementary maximal singular coordinate subspaces, and project the q^n affine points onto u. Two with the same u would be perpendicular; thus projection is a bijection. The new statement rules out all such parametrizations of degree <=3 for p>3, not all parametrizations. Priority of this degree ceiling requires a separate literature assessment.

## 5. Quartic reduction in every dimension, except q=7

The preceding classification/ceiling also holds for maps of degree at most FOUR in characteristic >3, except at q=7. This includes q=5. This extra result does not assume a factorization of the hypersurface.

First prove there are no genuine quartic permutation polynomials over these fields. Normalize by translating and scaling to t^4+a t^2+b t. If q=1 mod 4, take the (q-1)/4-th power and sum over F_q. The only positive multiple of q-1 that occurs in the expansion is q-1 with coefficient 1, contradicting permutation. If q=3 mod 4 and q>7, write q=4m+3. Taking the (m+1)-st power gives coefficient (m+1)a at t^(q-1), with highest power q+1<2(q-1); hence a=0. Taking the (m+2)-nd power then gives binom(m+2,2)b^2 at t^(q-1), with highest power q+5<2(q-1). The binomial coefficient is nonzero in the field: modulo p it is 5/32, and q=3 mod 4 forces p=3 mod 4, so p!=5. Thus b=0, and the even polynomial cannot be a permutation. The exceptional q=7 really has quartic permutations (e.g. t^4+3t), so we do not claim a result there.

Now suppose the graph map has a quartic homogeneous part P4. For every d the line polynomial has zero quartic coefficient H4(d)=d·P4(d), by the preceding univariate result. For q>5 (outside the exceptional field) H4 vanishes formally by degree five <q. For q=5, the only monomials of total degree five with any exponent at least five are pure fifth powers; reduce these to first powers as functions, leaving all mixed monomials unchanged. The resulting polynomial has each exponent <5 and distinct monomials, hence is zero formally and all original coefficients vanish as well. Thus H4=0 as a polynomial for all fields under consideration.

The coefficient of T^3 in d·F(u+Td) is now the affine linear function A(u)=d·P3(d)-P4(d)·u, by differentiating H4=0. Its quadratic coefficient B(u) has degree <=2, and its linear coefficient C(u) degree <=3. If q=1 mod 3 no cubic can permute, so A=0 everywhere, forcing P4(d)=0. If q=2 mod 3, assume for contradiction P4(d)!=0, so A is nonconstant. For each u with A=0, B=0 and C!=0 (linear permutation); elsewhere the cubic criterion gives B^2=3AC. This is a formal polynomial identity by degree <=4<q, and B vanishes on the affine hyperplane A=0, so A divides B. Write B=A L; cancellation in the polynomial ring gives C=A L^2/3. It vanishes on that hyperplane, a contradiction. Therefore P4(d)=0 for every d; interpolation of its degree-four entries gives P4=0 formally. The classification reduces exactly to the cubic result.

Consequences for p>3 and q!=7: every graph ovoid of Q+(7,q) represented by polynomials of degree at most four already has degree three, so the fixed-coordinate census remains unchanged; every graph parametrization of an ovoid of Q+(2n+1,q) for n>=4 must have total degree at least five. This is an analytic extension, not a claim of quartic nonexistence over q=7 or arbitrary degree.

## 6. Reproduction and remaining gates

[OddKantorCritic.lean](../certificates/OddKantorCritic.lean), exact Git blob `25b569d1e15332ee2fad5548cf0f9ee2c1729c70`, was checked by local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All 14 audited theorems use only propext, Classical.choice and Quot.sound. It proves the exact scaled corrected secant, anisotropy, actual quadric point and polar calculations, arbitrary-field printed slice collision, explicit canonical coordinate change and its inverse, and two algebraic steps of the dimension ceiling. The field assumptions are explicit; the finite-field square-class/congruence bridge, generator counting, polynomial necessity/classification, census and quartic reduction are mathematical proofs, not claimed end-to-end Lean formalizations. The preprint formula discrepancy is independent of the corrected family. A targeted Dec 6 search for odd cubic classification, exact census, high-dimensional low-degree nonexistence and quartic graph maps found the source and general geometry references but no matching full new proof; this is bounded, not definitive, priority evidence. The 2024 Q+(5,q) low-degree paper concerns a different dimension. Director should queue two genuinely independent persistent reviews of A21's exact original and then the new degree/dimension and census claims. Preserve the literal-source defect; do not increment the count on this Critic vote.
