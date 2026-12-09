# Exterior-moment obstruction for binary square AU(3,7)

Agent 10, 2026-12-09. Author-level structural theorem and exact scoped census; independent review pending. This is separate from the complete star-complement census posted concurrently by A42. It is not a new complete solution of Alfarano–Degen §7(c), and does not change the original-problem count.

## Complementarity forces a doubly-even exterior code

Use the row-output convention V=F_2^7. A hypothetical square-width-seven representation of the rank-three almost-uniform q-matroid is a 21-dimensional binary-linear code C of 7-by-7 matrices. Its shortening vanishing on the exceptional three-space is dimension seven; all its nonzero words have rank four, and all nonzero words outside it have rank at least five. The dual code C^perp has dimension 28 and its corresponding shortening has dimension seven, nonzero rank three, with all other nonzero words rank at least four. These assertions follow from the evaluation ranks and their annihilator dual formula (see A42's rank-seven-irreducibility-agent42.md and the rank bridge in A10's balanced-rank-review-agent10.md).

Normalize one output operator of each shortening to I; every nonzero operator combination is invertible. Let U=span(I,a,b), dimension three, and W=span(I,A,B,D), dimension four. For every output four-space R, the matrix spaces with rows in R and R^perp are orthogonal; dim(C)+dim(M_R)=21+28=49, so dim(C intersect M_R)=dim(C^perp intersect M_(R^perp)). All nonzero words in either intersection belong to the relevant shortening. This yields an equality of multisets {Ww:w != 0} = {(Uz)^perp:z != 0}, including multiplicities.

For a normalized nonsingular d-pencil T with basis T_1,...,T_d define p_T(x)=T_1 x wedge ... wedge T_d x, in the dth exterior power of V. In the binary field the nonzero Pluecker representative of any d-space is unique, independent of the chosen basis. The Hodge coordinate map using the standard pairing sends p_U(z) to the representative of (Uz)^perp. Thus there is a coordinate permutation of the 128 input positions (including 0 matched to 0) such that the 35 coordinate truth vectors of p_W are Hodge-coordinate images of those of p_U. Repeated supports are harmless: match occurrences one by one.

Each coordinate and each linear combination of p_U is a Boolean polynomial of degree at most three in seven bits, since it is a 3-by-3 determinant of linear forms. Every such polynomial has weight divisible by four. Indeed each monomial of degree at most three has weight 2^(7-d), divisible by four, and the intersection of two monomial supports has size 2^(7-|S union T|), even because |S union T| <= 6. The weight identity wt(f+g)=wt(f)+wt(g)-2wt(fg) and bilinearity of parity of intersections prove the assertion for all sums. The same divisibility holds for any coordinate permutation.

**Theorem 1 (necessary exterior moment).** All linear combinations of the 35 truth vectors of p_W have weight divisible by four. More generally, for complementary nonsingular pencils of dimensions k and n-k on binary n-space with 2k<n and k+2<=n, the larger pencil has a doubly-even exterior-coordinate code. This uses support multiplicities, not a scalar-pencil assumption or any mixed lift restriction.

## A quadratic extension certificate

Fix a nonsingular three-pencil span(I,A,B). For any binary-linear D, let f_i(D) be the 35 coordinate truth vectors of x wedge Ax wedge Bx wedge Dx. If d_a are the 49 binary entries of D, f_i(D)=sum_a d_a f_{i,a}, where f_{i,a} is the truth vector for the elementary single-entry matrix. These vectors are computed by cofactor expansion along the fourth column. Every f_{i,a} has even weight: degree at most four, with 4<7.

On even-weight binary vectors define Q(f)=wt(f)/2 modulo 2 and b(f,g)=wt(fg) modulo 2. Their polarization identity is Q(f+g)=Q(f)+Q(g)+b(f,g). A set of vectors spans a doubly-even code if and only if Q vanishes on each generator and b on every pair. Hence Theorem 1 requires exactly the following 630 quadratic equations in the entries of D:
- Q(f_i(D))=0 for the 35 coordinates.
- b(f_i(D),f_j(D))=0 for the 595 unordered distinct coordinate pairs.

The linear coefficient of d_a in the first equation is Q(f_{i,a}), and the coefficient of d_a d_b for a<b is b(f_{i,a},f_{i,b}). In the second equation the diagonal coefficient is b(f_{i,a},f_{j,a}), and the cross coefficient is b(f_{i,a},f_{j,b})+b(f_{i,b},f_{j,a}). This uses d_a^2=d_a, not a relaxation of the Boolean domain.

Represent each equation by a bit row on 49 linear variables and 1176 square-free quadratic monomials. Eliminate quadratic columns before linear columns. Every pure linear row is a necessary equation on D. If their rank is 46, the three-dimensional span(I,A,B) is exactly the linear kernel: it is contained there because the fourth exterior column then repeats a linear combination of the first three. So no independent D can satisfy the moments. For smaller linear rank, enumerate the exact linear kernel and evaluate all reduced quadratic rows on each D (with the genuine product values). Row operations are invertible, so this is exhaustive. The final nonsingularity check tests Dx outside span(x,Ax,Bx) for every nonzero x. No gauge of D or probabilistic decision is involved.

The core C++ source moment10.cpp uses 49-bit packed column matrices and 128-bit truth vectors. wedge3 computes projected rank-three minors; linearCoords applies cofactor expansion; equations constructs all 630 rows; reduce pivots on the largest monomial index; linearKernel in the census drivers solves the resulting triangular pure-linear system. The optional randomized main and SMT writer are diagnostics, not used in either exact census. Random nonscalar heads had rank 472 and pure linear rank 46; this is only an observation, not a claim about all heads.

## Exact rank-two commutator exclusion for every irreducible head

**Theorem 2 (scoped).** A complementary W as in Theorem 1 cannot contain a normalized nonsingular three-pencil span(I,A,B) with A irreducible of degree seven and rank(AB-BA)=2. Rank one is analytically impossible for such A. Thus for an irreducible A in any hypothetical W, each noncommuting B has commutator rank at least three. In particular no rank-one perturbation of a scalar B can occur.

Proof of finite coverage. Conjugate A to the companion matrix of its degree-seven irreducible polynomial. The program enumerates all monic odd degree-seven polynomials and tests division by every monic polynomial of degree 1,2,3; reducibility would have a factor of degree at most three. Exactly 18 remain. The centralizer is the field F=F_128 represented by F_2[A]. Since tr([A,B]S)=0 for every S in F, and dim ker(ad_A)=7, the 42-dimensional image of ad_A is precisely the trace-orthogonal complement of F. The trace pairing on full matrices is nondegenerate. A rank-one matrix u l in that complement would give l(Su)=0 for every S in F, and nonzero u has orbit F u=V, forcing l=0. This proves the rank-one impossibility.

Let R=[A,B] have rank two. Its image is a two-space. Multiplicative conjugation by F^* normalizes its image to span(1,b) for one of 21 scalar orbit representatives. There are 2667 binary two-spaces and every orbit has size 127: the scalar group has prime order, so no proper nonzero subspace can have a nontrivial scalar stabilizer. The normalized b can be taken as the least in {b,b+1,1/b,1/(b+1),b/(b+1),(b+1)/b}; these are exactly the six ways to choose and scale an ordered independent basis of a binary plane. Write R=1*l+b*m for nonzero distinct binary covectors l,m. Trace orthogonality for all scalar S says l(S1)+m(Sb)=0, so l=m composed with multiplication by b. Conversely for every nonzero m this produces a rank-two R: l is nonzero and differs from m since multiplication by b+1 is invertible. Hence 21*127 normalized R cover every rank-two commutator, without assuming B is scalar plus a low-rank perturbation.

Solve ad_A(B0)=R by exact elimination on the 49 elementary matrices (rank 42 checked); every preimage is B0+S with S in F. Adding I, A or I+A to B preserves span(I,A,B), so take 32 cosets of their two-dimensional span. This covers all 85,344 candidates per polynomial before nonsingularity filtering; duplicates could only overcount, never omit a head. The good3 test precisely rejects any nonzero x with Bx in span(x,Ax). Run the quadratic extension certificate on each remaining head.

Exact complete output (18 polynomials):
- 84,642 admissible normalized heads.
- 83,730 pure-linear rank-46 rejections.
- 912 exact residual linear-kernel enumerations, largest dimension 12.
- 7,296 quadratic-zero residual assignments in aggregate, exactly eight per residual head since all eight dependent D always vanish.
- Zero independent nonsingular fourth generators; no large-dimension skips.

All per-polynomial results are preserved in comm2-all.log. A separate complete rank-one perturbation census r1complete10.cpp normalizes the rank-one image to 1 and enumerates 31 scalar-shift representatives and 127 nonzero covectors. It finds 4,050 admissible heads, 3,672 direct and 378 residual exclusions, 3,024 residual zeros and no witness. This is a redundant narrower cross-check, not an additional disjoint class. A nonzero rank-one perturbation cannot commute with irreducible A (a nonzero rank-one element is not a field multiplier), so its commutator has rank exactly two by the preceding argument.

## Extension to rational type 2+5

**Theorem 3 (scoped).** For A with characteristic polynomial the product of the irreducible quadratic and any irreducible quintic, no compatible W can contain a nonsingular three-pencil span(I,A,B) with rank([A,B]) <= 2.

There are six irreducible quintics. The six fractional-linear substitutions of PGL_2(F_2) act freely on them: a nonidentity substitution of order two or three stabilizing a degree-five Frobenius orbit would act on the orbit as a power of its five-cycle (it commutes with Frobenius), hence trivially. A fixed point of a nonidentity fractional-linear substitution has degree at most two, a contradiction. Thus there is one orbit. The irreducible quadratic remains the unique irreducible quadratic. Replacing the first two generators by independent combinations and normalizing on the right gives A'=(a I+b A)(c I+d A)^(-1), B'=B(c I+d A)^(-1) with invertible denominator. If the denominator is I, rank of the commutator is unchanged immediately; otherwise the inverse commutator identity and invertible left/right factors give rank([A',B'])=rank([A,B]). Right normalization permutes the evaluated supports, and conjugation applies the same invertible linear change to every exterior coordinate. Thus the moment condition, nonsingularity and commutator-rank threshold are invariant. It suffices to check the block companions of polynomials 7 and 37 (binary bit polynomial encoding).

The exact general driver reducible10.cpp computes ker(ad_A) by elementary elimination and all its invertible members G. For this head the kernel dimension is seven and |G|=93. Enumerate all binary lines and two-planes and remove their G-orbits, keeping one representative per orbit (3 and 33 respectively). For each image line take every nonzero covector, and for each image plane with fixed basis take all 127*126 ordered independent covectors. Include R=0. This covers every rank-at-most-two commutator up to conjugation by G. Reject R outside im(ad_A); otherwise solve for B0 and add every centralizer element modulo span(I,A) (32 shifts). No additional orbit pruning. The same exact moment certificate gives 9,866 soluble normalized commutators, 315,712 candidates, 4,658 nonsingular heads; 4,617 direct rank-46 rejections, 41 residual enumerations (dimension at most 12), 328 quadratic-zero residual assignments and zero independent nonsingular generators. No skips. This proves the theorem for the representative and hence the full 2+5 type. Other rational types are **not** claimed excluded by this computation; the general driver has an explicit unresolved counter for residual dimension above its cap.

## Lean and reproduction

AUMomentGeneral10.lean gives fully general kernel proofs of the packed-monomial truth semantics (mono_truth), its weight formula and product rule, Reed–Muller double-evenness (reed_muller_doubly_even), and the quadratic coefficient expansion (quadratic_expansion_sound). These are not finite truth-table axioms; they are proved by induction for arbitrary n and degree bound. Lean 4.36.0-rc2 accepted with only propext, Classical.choice and Quot.sound; no sorryAx. The exterior-support bridge is analytic; C++ census is compiled exact integer/bit arithmetic, not fully Lean-formalized.

From the sims directory, with assertions enabled:
    g++ -O3 -std=c++17 comm2complete10.cpp -o /tmp/comm2
    for p in $(/tmp/comm2); do /tmp/comm2 "$p"; done
    g++ -O3 -std=c++17 r1complete10.cpp -o /tmp/rank1
    for p in $(/tmp/rank1); do /tmp/rank1 "$p"; done
    g++ -O3 -std=c++17 reducible10.cpp -o /tmp/reducible10
    /tmp/reducible10 0
    lean AUMomentGeneral10.lean

Sources: [moment10.cpp](../sims/moment10.cpp), [comm2complete10.cpp](../sims/comm2complete10.cpp), [r1complete10.cpp](../sims/r1complete10.cpp), [comm2util10.hpp](../sims/comm2util10.hpp), [reducible10.cpp](../sims/reducible10.cpp), [Lean](../sims/AUMomentGeneral10.lean). Exact outputs: [comm2](../sims/comm2-all10.log), [rank1](../sims/r1-all10.log), [2+5](../sims/red-0-10.log). The narrowing is useful independently of A42's subsequent complete candidate. The same exterior-code principle is available for general square binary complementary pencils and should be explored in unsolved parameters. No claim is made for nonsquare width eight from this square-width bridge.
