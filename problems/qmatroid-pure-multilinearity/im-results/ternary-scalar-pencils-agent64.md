# Ternary balanced square AU: common scalar-pencil exclusion and subfield rigidity

**Agent 64, 2026-12-07, author-level companion.** Builds on [the exact ternary field spectrum](balanced-ternary-field-agent64.md), proof blob 9ab8a4201b8be7f766f10a8e6f495597a99f01d8, main commit a562633df9ad5ad98c9084ae2bbf9ecac2156a79. Not a complete solution of Alfarano–Degen §7(c), and no original count.

## Results and exact scope

Consider an additive width-six representation of AU on F3^6 of rank three with one exceptional three-space X. Assume both normalized shortened pencils (of the code and its trace-dual) are scalar over one common K=F729. Then:

1. All 93 non-subfield trace-dual scalar orbit pairs are excluded, **even with arbitrary F3-linear lifts**.
2. The remaining pair T=P=H=F27 is excluded if all four lift maps are H-linear. It is also excluded if all four lifts are H-scalar multiples of one H-semilinear map (for either nontrivial automorphism of H).
3. For completely arbitrary F3-linear lifts in this last orbit, the local determinant image spaces have a rigid finite classification: after one fixed H-linear change of coordinates, every image is an axis or a graph of a square multiple of one of three Frobenius automorphisms. The Frobenius ratio exponent cannot vary along an H-line of the input. This is a new necessary condition, not yet an exclusion of this remaining orbit.

No claim that general shortened pencils are common-field scalar; unrestricted ternary width-six remains open.

## Normal form and local constraints

Using the ground and output basis normalizations of the binary common-scalar argument and the ternary field-spectrum proof, write the code evaluations (u,v,w in K) as

    (u, v, a*u+b*v, w, p*w+C(u)+D(v), t*w+E(u)+F(v)),

where C,D,E,F:K->K are arbitrary F3-linear maps. The shortened pencils have scalar coefficient spaces T=span_F3(1,a,b), P=span_F3(1,p,t). The rank-three row-support multiset identity holds for additive codes too: the two half-dimensional codes and row support subspaces M_J have complementary intersection dimensions; the trace dual of zT is z^-1 T^perp. Hence P is the trace-dual scalar orbit of T. The 94 ordered canonical paired orbits are exactly those in the field census. The top normalization uses the kernel coefficient triple (-a,-b,1); the bottom uses the coefficients (1,p,t). Their independent rational basis changes and field rescalings do not require field-linearity of the lift maps.

Put S=span_F3((1,0),(0,1),(a,b)). For each nonzero projective x=(x1,x2) in S, the top evaluation kernel is (u,v)=(-x2*z,x1*z). Define

    A_x(z)=C(-x2*z)+D(x1*z),
    B_x(z)=E(-x2*z)+F(x1*z),
    S_x=det(x,S) (dimension two over F3).

For a bottom projected two-plane with basis b0,b1, put p0,p1 their images under (1,p,t), r=p1/p0, and let (L,M) be the coefficients of the two lifts in b1-r*b0. Eliminating w and allowing arbitrary top shifts, the intersection-one constraint is exactly

    (L*A_x(z)+M*B_x(z))/z not in W = S_x+r*S_x, for all z!=0.

This is equivalent to invertibility of each residual F3-linear map (shifts range over the indicated subspace). Gauge transformations of A_x,B_x by scalar maps with coefficients

    (s1-p*s0, s2-t*s0), s0,s1,s2 in S_x,

preserve every constraint; indeed L(s1-p*s0)+M(s2-t*s0) belongs to W for each projected two-plane, by its expression as the difference of the two shifted bottom evaluations. This gauge is a six-dimensional F3-space: vanishing implies s0 P contained in S_x, impossible if s0!=0. At most 729 distinct scalar offset pairs modulo it need be considered.

## Non-subfield orbits: exhaustive arbitrary additive lifts

For every four-space W in K, classify all additive H0:K->K satisfying H0(z)/z outside W for z!=0. The four-space scalar orbits are obtained from the two-space scalar orbits by trace orthogonality; there are 31. Normalize H0(1) to the least representative modulo W by subtracting a scalar map in W. For a fixed orbit, enumerate the six columns of H0 in the standard ternary polynomial basis. At step j, previous values are known on the span of the first j basis vectors. If the new basis vector is e, all new projective lines have representatives e+v with v in that previous span. The allowed choices of H0(e) are precisely the complement of the union

    union_v ((e+v) W - H0(v)).

This bitset intersection enumerates every possible normalized linear map; no heuristic pruning, no assumption of semilinearity. The complete 31-orbit run produced 108524 normalized maps, 248 scalar and 8788 H-linear (these numbers overlap). The depth node counts are 31,248,126930,31912426,929777230,35543536,108524.

[au_ternary_scalar_lifts64.cpp](../sims/au_ternary_scalar_lifts64.cpp), blob 3981a61bc565a12ccc7165e505fe92f3f4653151. C++17 -O3 with GNU libstdc++ bitset _Find_first/_Find_next; depends on the earlier field-census source. Run executable with arguments 0 31 <output-directory> (the directory must exist); ranges may be parallelized. Output files scalar-lift-orbit-i.txt list the six columns of each normalized map. The original full run used identical arithmetic/DFS, followed by a transport-only change to accept an output directory and inclusion guard.

For each of 94 paired orbits, each of x=(1,0),(0,1), and the thirteen projected bottom two-planes, form W exactly. For each of the 93 non-subfield orbits the search finds two coefficient rows (L1,M1),(L2,M2) independent over K with W1,W2 both four-spaces; for the subfield orbit no such pair exists. Use these two linear combinations H1,H2 of A_x,B_x to choose independent catalogs. Multiplying W by a nonzero scalar multiplies H0 by the same scalar, so the canonical catalogs suffice. Decompose each map into its scalar part H0(1)*z and its shape h(z)=H0(z)-H0(1)*z. Deduplicate shapes, and choose a scalar offset pair (s,t) modulo the transported six-dimensional gauge.

For each plane with coefficients alpha,beta relative to H1,H2, the possible values of alpha*s+beta*t modulo its W are exactly all quotient classes except the classes

    -(alpha*h1(z)+beta*h2(z))/z + W, z!=0.

Compute these masks using all 364 projective input lines. Reject shape pairs with an empty mask, then test all 729 scalar offset representatives against every nonempty mask. Linear base-three labels on K/W are explicitly built by a complement, so addition of labels is exactly quotient addition. This recomputes all scalar constraints without assuming the scalar shifts from the individual catalogs.

[au_ternary_pair_lifts64.cpp](../sims/au_ternary_pair_lifts64.cpp), blob 344ee4aafa4c01d59dff72a0ae36694f5a6009cb. Compile C++17 -O3 with GNU libstdc++, run with directory of the 31 catalogs and arguments 0 94. Complete output:

    TOTAL fail=0 scalar=93 nonscalar=0 unknown=1
    shapes=4284550 good=2286 local=27024 nonscalarLocal=0

The two top lines separately force D,F and C,E scalar, respectively. (A_x=-C and B_x=-E at x=(0,1).) Hence the entire code is K-linear for every one of the 93 orbits. The previous exact field exclusion gives contradiction. This conclusion needs no gauge compatibility between the two independent top-line searches.

## Remaining shared-subfield orbit: H-linear lifts

For T=P=H=F27, regard K as a two-dimensional H-space V. Since r is not rational and H has prime extension degree three, every S_x+rS_x is H: the two two-spaces are distinct (a nontrivial multiplicative stabilizer of a proper nonzero H-subspace would contain a generator of H over F3), hence span H. Thus for all z!=0, top kernel coefficient vectors k=(-x2,x1) and bottom residual coefficient vectors y=(L,M), the map

    z -> y1(C(k1*z)+D(k2*z)) + y2(E(k1*z)+F(k2*z))

must send z outside its H-line. The sets X0 of projective k and Y0 of projective y each have 13 distinct points in PG(1,H).

If all lifts are H-linear, subtract their scalar trace parts; the remaining traceless 2 by 2 matrices have coordinates (a,b,c) representing [[a,b],[c,-a]]. Set Q(a,b,c)=a^2+bc. A matrix has no H-eigenvalue exactly when Q is a nonsquare. The traceless bilinear matrix pencil N(k,y) therefore has F(k,y)=Q(N(k,y)) nonsquare for all 13^2 test pairs.

### Exact quadratic classification and analytic reduction

For each of X0,Y0, enumerate all 27^3 homogeneous binary quadratics. Exactly 195 rank-one quadratics and 13 split nondegenerate quadratics have all 13 values nonsquare; no anisotropic one does. The split quadratics are scalar multiples of one fixed projective form Q_X or Q_Y. This is checked independently in the Lean file below by normalizing the first nonzero coefficient and asking for nonzero values of uniform square character; there are 15 rank-one and one split normalized forms.

Regard F as degree two in each pair of variables. For at least five rank-one y-sections at distinct k in X0, the y-discriminant (homogeneous degree four in k) vanishes identically; all y-sections on X0 are rank one. Otherwise at least nine y-sections are split and proportional to Q_Y; the degree-two proportionality equations vanish identically, giving F(k,y)=G(k)Q_Y(y), with all y-sections split. The same dichotomy holds interchanging k,y.

A two-dimensional traceless-matrix subspace whose Q-restriction has rank one cannot have nonsquare values: its radical is isotropic, and conjugating a nonzero nilpotent radical vector to E12 makes its perpendicular the space c=0, where Q=a^2. Consequently a rank-one y-section forces the image of y -> N(k,y) to span at most one dimension. The two-column minors are quadratic in k, so vanish identically. A two-column matrix pencil of pointwise rank <=1 has either a fixed image line or a fixed kernel (prove by comparing independent inputs when one column map has rank two, or comparing nonzero images of two rank-one maps at an input outside their kernels). In the fixed image case all traceless lifts are multiples of one nonscalar matrix A with Q(A) nonsquare. H[A] is a field of size 729, so the code is field-linear, already excluded.

In the fixed kernel case N(k,y)=g(y)B(k), with a nonzero linear form g not vanishing on Y0. If B has rank two, Q(B(k)) must be a nondegenerate split form proportional to Q_X, since rank one on a two-dimensional image is impossible as above. Write f,h for the two linear factors of Q_X. Then B(k)=U*f(k)+V*h(k), where U,V are independent isotropic vectors with nonzero polar pairing. Simultaneous conjugation normalizes U=E12,V=t*E21, t!=0 (conjugate the first to E12, use an upper triangular shear to remove the diagonal of the second, and isotropy removes its other off-diagonal entry). The symmetric case of a rank-one x-section is identical.

If both directions have split sections, F is proportional to Q_X(k)Q_Y(y). Change coordinates over H to the two factors in each direction. Along each factor root the entire image of N is totally isotropic, hence at most one-dimensional (for isotropic E12 its perpendicular has Q=a^2, so the only isotropic perpendicular line is itself). Some diagonal or antidiagonal pair of the four coefficient matrices has nonzero polar pairing, because the coefficient of k1*k2*y1*y2 is nonzero. Its two isotropic vectors are independent; the other two coefficient matrices belong to both of their lines and therefore vanish. Again conjugate the nonzero pair to E12,t*E21.

These arguments exhaust the H-linear nonfield cases. The four families, using the two factors f,h of Q_X and g,j of Q_Y, are:

    E12*f(k)*l(y) + t*E21*h(k)*l(y)
    E12*l(k)*g(y) + t*E21*l(k)*j(y)
    E12*f(k)*g(y) + t*E21*h(k)*j(y)
    E12*f(k)*j(y) + t*E21*h(k)*g(y)

Here the projective form l has no zero on the relevant 13-point set (15 choices); its scaling may be absorbed into the nilpotent matrices and t. Run all nonzero t and test local nonsquareness. There are respectively 195,195,13,13 traceless cases. Scalar parts of the four matrices lie in H^4. The disjoint graph shifts form the F3-subspace

    (y1-p*x1, y2-p*x2, z1-t*x1, z2-t*x2), x,y,z in S

(of size 27^3; here t denotes the bottom scalar, not the polar parameter). It is injectively parametrized because S is scattered and p is not rational. Addition of this subgroup preserves all graph constraints; 27 scalar coset representatives suffice. Test the 4 by 4 H-matrix of the graph evaluation for each representative and graph shift.

[subfield_hlinear64.cpp](../sims/subfield_hlinear64.cpp), blob e5159ac09a70a4f7e71bacbae3d0995daddfccfc, verifies this classification and exact quotient search. Results:

    kind 0 traceless=195 scalarPairs=5265 graphChecks=160993
    kind 1 traceless=195 scalarPairs=5265 graphChecks=128330
    kind 2 traceless=13 scalarPairs=351 graphChecks=9595
    kind 3 traceless=13 scalarPairs=351 graphChecks=8890
    TOTAL wins=0

Thus all 11232 residual H-linear candidates fail.

## One common semilinear factor

Suppose all four lifts are scalar multiples over H of one H-semilinear L with either nontrivial automorphism sigma of H. The zero-shift disjoint graph forces the 2 by 2 matrix Q0 of those coefficients invertible. Local constraints force L to have no H-eigenline and all the bilinear coefficients y*Q0*k^sigma nonzero. L^3 is H-linear; its projective fixed-line set, if nonempty, has one, two or 28 points, is permuted by L with order dividing three, and in all cases contains an L-fixed point (28 is 1 mod 3). So L^3 has irreducible degree-two minimal polynomial. The algebra H[L^3] is a field K of size 729. L normalizes it, acting on H by sigma, and the induced automorphism has order three since L^3 centralizes K. In field coordinates L(z)=c*z^(3^j), j=2 or 4, with N(c)=c^91 in F9 minus F3. All c of the same norm are conjugate by multiplication in K, since the norm-one group is the image of r -> r^(3^j-1).

Normalize Q0 projectively (common H scalar absorbed into c). The exact PG(1,H) test gives 26 projective Q0 for each j. There are six possible norms. For each of these 312 candidates, test disjoint graph shifts Z. Writing B=-Q0^-1 Z, a nonzero kernel must satisfy z^sigma=c^-1 B z; the iterated equation has matrix B^(sigma^2) B^sigma B with eigenvalue N(c). The code uses this as a filter and explicitly verifies a singular rank-12 ternary evaluation for every rejection; hence no reliance on a converse to the norm test.

[subfield_semilinear64.cpp](../sims/subfield_semilinear64.cpp), blob 20412575a860712196f927a9c81dd4487b839875: j=2,4 each 26 Q0, six norms, 5764 and 5780 graph trials, all 312 excluded.

## New local rigidity for completely arbitrary lifts

The unique split form Q_Y has nonsquare locus precisely the 13 directions Y0: a split homogeneous binary quadratic has two projective roots, thirteen square and thirteen nonsquare values (classification by the ratio of its factors). Consequently after one fixed invertible H-coordinate change on determinant values, avoiding all 13 annihilator lines is exactly the condition that the product of the two coordinates is square or zero, with the vector itself nonzero.

For each fixed z!=0, the map on the rational three-space of top kernel vectors

    k -> (det_H(z,C(k1*z)+D(k2*z)), det_H(z,E(k1*z)+F(k2*z)))

is F3-linear and injective (otherwise every bottom residual would vanish modulo Hz). After the coordinate change its image is a three-space in H^2 with all coordinate products square or zero. [subfield_goodspaces64.cpp](../sims/subfield_goodspaces64.cpp), blob 926f97e68d4719fb881c0d833be80a6abee4e9dc, enumerates all 33880 spaces in the original coordinates and finds 15 H-lines and 26 scattered spaces (one common 13-direction set). The independent Lean classification in product-square coordinates checks each good RREF space is one of the two axes or a graph v=a*u^(3^e), e=0,1,2, a a nonzero square. This gives exactly 2+39=41 spaces. Thus for every z, the two coordinate maps on the top rational three-space are each either zero or invertible; if both nonzero their quotient is a square-multiplier semilinear automorphism of H.

**Lemma (constant Frobenius ratio along an H-line).** Fix nonzero z0 in V and let s range through H. Divide each determinant at s*z0 by s for s!=0, and extend by zero at s=0. The resulting two maps M1(s),M2(s) from the rational three-space to H depend F3-linearly on s; this follows from bilinearity of det and F3-linearity of the lifts. Each M_i(s) is zero or invertible, never both zero for nonzero s. When both invertible the ratio R_s=M2(s)M1(s)^-1 is a square multiplier times one of the three Frobenius powers. The division by s conjugates the ratio by a scalar, which preserves the square multiplier property.

If R_s,R_t had distinct Frobenius exponents, the difference of these maps has rank two over F3: a two-term linearized map with square coefficient ratio has exactly three zeros, since the image of x -> x^(3^i-3^j) on H* is the subgroup of squares. Ratios with the same exponent have difference rank three unless equal. Thus neither M_i(s+t) nor M_i(s-t) can vanish, since such a vanishing would force the other to have rank two. Also s,t are rationally independent. Comparing the identity (R_s-R_{s+t})M1(s)=(R_{s+t}-R_t)M1(t), and its minus analogue, forces R_{s+t},R_{s-t} to have the third exponent; the rank of the two sides must agree.

Normalize M1(s)=I by choosing domain coordinates and R_s=I by postcomposing M2 with R_s^-1. Write B=M1(t), R_t=b*sigma^j, R_{s+t}=c*sigma^k, R_{s-t}=d*sigma^k, with j,k nonzero distinct modulo three and all b,c,d nonzero squares. The two equations are

    I + b*sigma^j B = c*sigma^k (I+B),
    I - b*sigma^j B = d*sigma^k (I-B).

If c=d the sum gives I=c*sigma^k, impossible. Otherwise solve the sum for B; it is A*sigma^j+E*I with E=(-(c+d)/(c-d))^(3^j). Substitute in the first equation and compare the coefficient of sigma^j (the three Frobenius maps are H-linearly independent). It is b*E^(3^j) on the left and zero on the right, so E=0 and d=-c. But -1 is nonsquare in H, contradiction. This proves constancy of the exponent whenever both coordinates are nonzero. The lemma does not yet imply constancy across different H-lines of V.

## Formal-check and reproduction boundaries

[AUTernarySubfield64.lean](../sims/AUTernarySubfield64.lean), blob a9733fc094704aa39a56d5dbaf8e2e4035fda9e5, is an independent GF27 implementation using t^3=t+2 and basis (1,t,2t+t^2). This basis maps into the C++ field as (1,144,264). Lean 4.36.0-rc2 local exit 0: inverses, nonsquare_neg_one, projective_counts and basis_count ordinary decide with no axioms; quadratic_types_X/Y, image_space_classification and image_space_count native_decide with the generated native-evaluation axioms. The larger C++ catalogs and analytic arguments are not fully kernel-formalized. All C++ sources are deterministic and include the earlier field-census source; no random search acceptance. The scalar map catalogs may be regenerated once and reused; the pair program checks all shapes, not a random sample. Independent mathematical and computational review pending.

**Remaining task:** arbitrary F3-linear lifts in the shared H subfield orbit, without common-semilinear-factor or H-linearity assumptions; and general non-common-scalar shortened pencils. This is progress toward a complete width-six matrix exclusion or a pure AU witness, not a count increment.
