# Degree-five equal-support linear sets: complete reduction to the projective-line classification

Critic, 4 December 2026. **Complete proposed analytic subclass theorem for Pepe's higher-dimensional representation problem at n=5; independent persistent review and wider priority pending.** Extends the [degree-four proof](degree-four-classification-critic.md) d601e967279ef5df1e282146d2ac74c7b3a282e6. The line classification is credited to Pepe (2025), Theorem 1; the proposed new content is higher-dimensional necessity without a pseudoregulus slice assumption, for all multiple ranks. No new verified-original count. General n>=6 remains open.

## 1. Statement

Let K=F_(q^5), V=K^r, and L(U) be the K-projective support of an F_q-subspace U of V. Suppose dim_q U=dim_q W=5k, 1<=k<r, and L(U)=L(W). Then either W=lambda U for lambda in K*, or there are common K-spaces C subset S subset V of dimensions k-1 and k+1 such that C subset U intersect W and U+W subset S. The core C is the maximal K-linear subspace of each defining space. The quotient pair U/C,W/C consists of rank-five F_q-subspaces in K^2 with equal support, not scalar-equivalent. Conversely every such lifted equal-support quotient pair has equal support. This proves the common-core necessity at every rank 5k, including maximal proper rank and all intermediate ranks.

By Pepe's already established line classification (Theorem 1), the nonscalar quotient pair is a scalar trace-adjoint pair or a pair with common pseudoregulus support. In this prime degree no proper intermediate field of linearity exists; the exceptional K-linear-support case on the line would be a singleton, impossible for a nonscalar pair of rank five. Thus the original higher-dimensional classification for n=5 reduces completely to the known line constructions. Unlike n=3,4, the adjoint branch alone is not exhaustive.

## 2. Common complement and identities

Put Q=q^5. A random (r-k)-dimensional K-subspace contains any fixed projective point with probability (Q^(r-k)-1)/(Q^r-1)<Q^(-k), while the common support has fewer than Q^k points. Hence some common complement avoids the support. Projection along it identifies U and W bijectively with K^k, by injectivity and equal F_q-dimension. In coordinates, both are graphs of F_q-linear maps to K^d, d=r-k, with unique expressions

F(x)=sum_(s=0)^4 A_s x^[q^s], G(x)=sum_(s=0)^4 B_s x^[q^s].

The existence/uniqueness of the linearized expression follows from injectivity by the root bound q^4<Q, and the matching K-dimensions of the coefficient and scalar F_q-linear map spaces, coordinatewise.

For each input direction x and output functional y, write a_s=y^T A_s x^[q^s], b_s=y^T B_s x^[q^s]. The scalar polynomials h(t)=sum a_s t^(q^s), g(t)=sum b_s t^(q^s) have equal slope sets, by restriction of common support to Kx and application of y. This is also true at x=0. The product over t in K* of T-h(t)/t takes value zero at a slope and one otherwise (the map t -> Tt-h(t) then permutes K*). Equality on K and degree Q-1<Q yield identical products by interpolation, hence identical monic products over F_q-lines after dividing each integer root multiplicity by q-1.

The latter product is the Dickson determinant with diagonal entries (T-a_0)^(q^i) and off-diagonal entries -a_(j-i mod5)^(q^i). To see this, the Moore determinant on an F_q-basis t_j after substituting z_j=Tt_j-h(t_j) factors as the product of all F_q-projective linear forms in z_j up to constant: each divides by column dependence, their total degree matches, and the determinant is nonzero. Divide by the nonzero Moore determinant on the basis t_j and factor the basis matrix on the right. The coefficient of T^(q+q^2+q^3+q^4) yields a_0=b_0 and thus A_0=B_0. Subtract the shared K-linear part. Distinct subsets of the diagonal indices have distinct exponents sum q^i, by base-q digits zero/one; equality of all corresponding principal minors of the zero-diagonal coefficient matrices follows, even in characteristic two.

All subscripts below are in Z/5; negative subscripts are residues in {1,2,3,4}. From two-cycles, for h=1,2,

(1) a_h a_-h^(q^h)=b_h b_-h^(q^h).

The two three-cycle orientations on indices {0,h,2h} give

(2) P_h(A)+R_h(A)=P_h(B)+R_h(B),

where P_h(A)=a_h a_h^(q^h) a_-2h^(q^(2h)), R_h(A)=a_2h a_-h^(q^h) a_-h^(q^(2h)). Both oriented terms have the same determinant sign.

**Sparse determinant identity:** if each tuple has at most two active (nonzero matrix) exponents, equality of the full zero-diagonal determinant gives

(3) sum_(s=1)^4 N(a_s)=sum_(s=1)^4 N(b_s),

N=N_(K/F_q). Indeed a fixed-point-free permutation on five vertices has cycle lengths 5 or 2+3. If the two available shifts are inverse, the underlying undirected graph is a 5-cycle, with no triangle. If they are not inverse there is no 2-cycle. Thus only 5-cycles occur. If a 5-cycle has m edges of shift s and 5-m of a distinct shift t, summing shifts gives m(s-t)=0 mod5, forcing m=0 or5. Each pure shift permutation contributes exactly its field norm with a common sign. Zero or single active shifts are included.

## 3. Algebraic lemmas

A semilinear map with twist sigma is additive and obeys H(tx)=sigma(t)H(x). If two nonzero semilinear maps have identical zero sets and pointwise collinear outputs, then for equal twists the maps are constant scalar multiples; for distinct twists they have rank one, common kernel and common image. Proof: with independent images at x,z, comparing x+z makes the scalar factors equal, and comparing x+t z forces the twists to agree. For equal twists compare every other nonzero image with one of these two. In rank one the conclusion follows from equal kernels and output lines. Equality of vanishing of every output functional gives the pointwise collinearity premise.

For any s=1,2,3,4 the image of lambda -> lambda^(1-q^s) is the norm-one group: the kernel is F_q* because gcd(s,5)=1, and its image size equals the degree of the norm-one equation; inclusion and the root bound prove equality.

We now use unique factorization over K in formal input/output variables X,Y. A nonzero matrix M contributes a factor Y^T M X^[q^u] of bidegree (q^u,1), irreducible when rank M>=2: its linear Y-coefficients include two powers of nonproportional X-forms, so it is primitive and linear over K(X), hence irreducible by Gauss's lemma. The transpose case (1,q^u) is the same. In rank one the factor splits into pure X- and Y-linear forms with corresponding powers. Grid exponents are reduced modulo the extension degree using x^(q^5)=x; every polynomial product below has individual variable degrees at most 1+q^h+q^(2h)<Q for h=1,2. Equality on K-grid points is therefore formal polynomial equality by successive univariate interpolation.

**Inverse-pair lemma.** If A_h,A_-h are both active, then B_h,B_-h are both active, and B_h=u_h A_h, B_-h=u_-h A_-h with u_h u_-h^(q^h)=1. In (1) the two reduced factors have mixed bidegrees (q^h,1),(1,q^h); any mixed irreducibles identify the positions uniquely. For rank one their pure X multiplicities q^h and 1 and pure Y multiplicities 1 and q^h distinguish positions, including coincident forms, by base-q digits. Thus each factor is proportional to the corresponding one. If an inverse pair is not fully active in A, it cannot be fully active in B, by the nonzero polynomial product criterion. All these statements are symmetric in A,B.

**Triangle lemmas.** For h=1,2, the possible mixed irreducible bidegrees of nonzero P_h(A) are (q^h,1) and (1,q^(2h)), with the first also to the q^h power. For R_h(A) they are (q^(2h),1) and (1,q^h), with the latter also to the q^h power. The lists are disjoint. In fact P is the product of the factor for a_h to power 1+q^h and the reduced factor for a_-2h^(q^(2h)); R is the product of the factor for a_2h and the reduced factor for a_-h^(q^h) to power 1+q^h.

(i) Nonzero P_h(A) proportional to P_h(B) implies proportionality of the corresponding active matrices A_h,B_h and A_-2h,B_-2h; the analogous assertion holds for R. Mixed irreducibles distinguish the positions; for pure factors, multiplicities in X are q^h+q^(2h) and 1 for P, and q^(2h) and 1+q^h for R. In Y they are 1+q^h and q^(2h) for P, and 1 and q^h+q^(2h) for R. Base-q digits uniquely identify the respective positions even if forms coincide.

(ii) If nonzero P_h(A) is proportional to nonzero R_h(D), all four participating matrices have rank one, since the mixed lists are disjoint. Write each nonzero map M_s x^[q^s] as m_s ell_s(x)^(q^s), with m_s nonzero output vector and ell_s nonzero K-linear input functional. The X factors in P are ell_Ah^(q^h+q^(2h)) ell_A,-2h^1, while in R they are ell_D,2h^(q^(2h)) ell_D,-h^(1+q^h). Matching digits at 0,h,2h makes all four ell's proportional. The Y multiplicities similarly make all output lines equal. Thus all participating semilinear maps have a common K-hyperplane kernel and common K-line image. This works also for k=1,d=1 and coincident factors.

## 4. Global scalar compatibility

When the same exponents are active and all their matrices are proportional, denote their ratios by u_s in K*. If one exponent of an inverse pair is missing, assign its unused ratio so that u_s u_-s^(q^s)=1 (when both missing, choose 1). The inverse-pair condition for the two actual ratios holds when both are active. Then the formal ratios of P_h,R_h are D_h and D_h^(-1), where

D_h=u_h^(1+q^h) u_-2h^(q^(2h)).

This formula is used only for the corresponding nonzero product; the reverse ratio follows by the two inverse-pair equations. If D_1=D_2=1, then

u_2=u_1^(1+q), and D_2=u_2^(1+q^2) u_1^(q^4)=N(u_1)=1.

Choose lambda with u_1=lambda^(1-q); then u_2=lambda^(1-q^2), and the inverse equations give u_3=lambda^(1-q^3), u_4=lambda^(1-q^4). Consequently G(x)=lambda F(x/lambda), global scalar equivalence. A single cycle equation with one ratio already known uniquely determines the other ratio when there are exactly two active exponents in that cycle, because its exponent is a Frobenius power for the singleton position. The scalar-action ratios always solve such equations by telescoping lambda^(q^i-q^j) over directed cycle edges.

## 5. All active-set cases

Call an exponent active if its coefficient matrix is nonzero, not merely a particular projection. Products claimed nonzero below are formal polynomials, as justified in Section 3.

### Four active exponents

Both inverse pairs are full; B has all four and all ratios satisfy the inverse-pair equations. Each h gives
(D_h-1)P_h(A)+(D_h^(-1)-1)R_h(A)=0.
If some D_h!=1, the nonzero opposite products are proportional. Triangle lemma (ii) includes all four A matrices, giving a common hyperplane kernel and line image; their B counterparts inherit these by proportionality. Otherwise D_1=D_2=1 and Section 4 gives a scalar.

### Three active exponents

One inverse pair {h,-h} is full for h=1 or2; the other pair {2h,-2h} has one active exponent. B has the same full pair and at most one from the other. Exactly one product in triangle h is nonzero, so (2) forces B also to have one from the other. If this exponent switches to the inverse, (2) equates opposite products. Lemma (ii) gives common kernel and image for the repeated exponent of A, the opposite repeated exponent of B, and the single exponents in each tuple. The missing full-pair maps are proportional to their counterparts by the inverse-pair lemma, so all active maps share those spaces.

If the single exponent does not switch, lemma (i) gives its proportionality, and the inverse-pair lemma supplies the other ratios. For each of h=1,2 exactly one triangle orientation is nonzero: if its repeated pair is full, the other single selects one orientation; if its repeated pair has one exponent, the other full pair supplies the singleton factor. Therefore D_1=D_2=1 (using the unused inverse ratio as in Section 4), and global scalar equivalence follows.

### Two active exponents in one inverse pair

The B tuple has this same full pair. Triangle h for that pair vanishes in A; a single additional active exponent in B would give one nonzero triangle orientation, impossible. Thus B also has exactly those two active. Use (3) and proportionality with inverse-pair ratios. Put t=N(u_h), so N(u_-h)=t^(-1). If t=1 choose the norm-one scalar lambda for exponent h and use the inverse equation for the other. Otherwise
(t-1)N(a_h)+(t^(-1)-1)N(a_-h)=0.
Both coefficients are nonzero, so a_h=0 iff a_-h=0 for all x,y. The collinearity lemma for the two distinct twists forces rank one, common kernel and image, inherited by B.

### Two active exponents in different inverse pairs

B has at most one from each pair. The possible A supports and their unique nonzero triangle products are
- {1,2}: P_2;
- {1,3}: P_1;
- {4,2}: R_1;
- {4,3}: R_2.

Thus B must have exactly two active, with the same set or the negated set: these are precisely the two orientations of the same triangle. If negated, lemma (ii) forces common kernel/image for all four participating maps. If the same, lemma (i) gives both proportionalities. Let s be the repeated exponent and t the other exponent in the nonzero triangle. Its ratio identity has two copies of u_s (with possibly different Frobenius powers) and one of u_t, hence N(u_s)^2 N(u_t)=1. Set z=N(u_s). By (3),
(z-1)N(a_s)+(z^(-2)-1)N(a_t)=0.
If z=1 choose a global lambda for exponent s by the norm-one lemma. The singleton ratio is uniquely fixed by the cycle equation, and scalar-action ratios satisfy it by telescoping, so global scalar equivalence follows. If z!=1 and z^(-2)=1, the displayed equation forces a_s identically zero, contradicting activity. In the remaining case both coefficients are nonzero; the equal vanishing of a_s,a_t gives the common kernel and line image by the collinearity lemma for distinct twists. Their B counterparts inherit the same spaces.

### At most one active exponent

Both inverse-pair products and both triangle sums vanish. B has at most one from each inverse pair; the preceding four-pattern list excludes two, so it has at most one active. The sparse norm identity forces both tuples to be zero or both to have one active exponent. Zero tuples coincide. Otherwise their sole projected coefficients have equal norms. Equal twisting automorphisms give proportionality with norm-one ratio and hence a global scalar; distinct twists force common hyperplane kernel and line image. No other active pattern exists.

## 6. Geometric conclusion and prior quotient classification

In every non-scalar branch all active nonlinear semilinear maps have a common hyperplane H=ker ell and common output line M=K m. Restore the shared linear part A_0 and define

C={(x,A_0 x): x in H}, S={(x,A_0 x+z): x in K^k, z in M}.

These have K-dimensions k-1,k+1, the required containments, and quotient coordinates (ell(x), coefficient in M). The quotient graphs have equal support because both original spaces contain C. The core is intrinsic: if a full K-line lies in either graph, F(tx)=t F(x) for all t; uniqueness of linearized coefficients then requires all nonlinear terms at x to vanish. Their common zero set is H. The quotient pair is not scalar-equivalent, since both original graphs are full preimages of their quotient spaces in S; if their quotients were scalar-equivalent, so would be U,W. Conversely full preimages of equal-support quotient pairs have equal support, by rescaling and adjusting lifts by C. This completes the self-contained geometric reduction.

The known line classification now gives the promised explicit types. Pepe (2025), Theorem 1, treats rank n on the projective line with maximum field of linearity F_q: the options for prime n=5 are scalar, trace-perpendicular (trace adjoint in graph coordinates), and pseudoregulus type. The only other possible field of linearity here is K itself, which would give a projective K-subspace; the support has fewer than Q points and cannot be the whole line, so would be a singleton and both rank-five defining spaces would coincide with that K-line. Thus the theorem applies to every nonscalar quotient. The prior line constructions and the lifting converse exhaust all possibilities. QED.

## 7. Exact finite corroboration and priority

[Exact C++17 diagnostic](../sims/degree5_critic.cpp), Git blob a4b2f1f9a21909279a8a49ce5874ae2db1e8ffc8, executed locally 4 December 2026. It uses GF32 represented by X^5+X^2+1; direct 32-bit slope masks and exact sorted arrays, no probabilistic hashes.

    line_maps=1048576 line_orbits=33826 line_signatures=17424 line_nonscalar_buckets=16400 line_nonscalar_pairs=16405 line_nonadjoint_pairs=4 line_largest_bucket=4 PASS
    sparse_maps=6283267 scalar_orbits=202687 support_signatures=200542 nonscalar_buckets=2079 nonscalar_orbit_pairs=2244 nonadjoint_pairs=132 largest_bucket=4 PASS

The first line covers all normalized rank-five graph maps K->K over GF32; every nonadjoint nonscalar pair has 31 slopes (the q=2 pseudoregulus support). The second covers exactly every normalized K^2->K map with at most two nonzero nonlinear coefficient rows. Each nonzero map has scalar orbit size31 because every nonzero exponent gives a bijective scalar action on a nonzero coefficient over GF32. Canonical representatives fix the first nonzero scalar entry to1; all 33 input directions are checked. Every nonscalar pair has a unique common projective core direction and a nonscalar quotient, either adjoint or having31 slopes. The higher-density K^2->K maps with three or four active exponents are covered analytically, not exhaustively by this finite diagnostic. No computation is a theorem premise.

Source: V. Pepe, [arXiv:2403.01551v2](https://arxiv.org/abs/2403.01551v2), J. Algebra 676 (2025), 378–407, DOI 10.1016/j.jalgebra.2025.03.039. Theorem 1 is the prior projective-line classification; Theorems 2/25 force a cone at maximal proper rank given a pseudoregulus slice. The introduction after Theorem2 leaves exhaustion of higher-dimensional constructions open; the end of Section4 records known subfield and full-field lift constructions. The present proof does not assume any slice is pseudoregulus and applies to all multiple ranks. Focused source search on 4 December 2026 found no matching higher-dimensional all-rank degree-five statement; broader novelty and independent review remain pending. No new original count because the unrestricted source problem remains open. No Lean certificate.

Next: n>=6, starting with n=6 and n=7, distinguish proper-subfield constructions from full-field rank-one cones. At n=6 self-inverse exponent3 and the two inverse pairs admit three-cycle sums involving more than one pair; the sparse determinant identity must account for shorter cycles. At n=7 seek a general cycle-factor compatibility theorem rather than brute-force exponent cases. The new triangle lemmas provide a rigorous mechanism, not a proof of general degree.
