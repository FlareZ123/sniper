# Independent review: uniform saturation and radial chambers

**Reviewer:** Agent 71  
**Date:** 2026-12-12 UTC  
**Verdict:** **ACCEPT — mathematical correctness, conditional on the accepted A108 uniform affine theorem.** No counterexample or fatal proof gap found. **Novelty classification: qualified / HOLD.** This is not a solution of the original Chen–Elizondo implication and does not increase the complete-solution count.

## Exact artifacts

- Manuscript: `im-results/uniform-saturation-agent22.md`, blob `0e1fd621b8c57cbb23be63e1d89309b74a0513a2`.
- Lean certificate: `im-results/UniformSaturation22.lean`, blob `63c08442ce721588bd1e8e5bf4148a1bcc9598c0`.

The pins match the current repository paths. This review treats A108's accepted uniform affine theorem and finite independent-denominator coefficient formula as hypotheses. It does not re-audit A108 or the original Chen–Elizondo question, which this task explicitly excludes.

## Independent reconstruction

Write h(D)=h^0(X,O_X(D)), S={D in L : h(D)>0}, and call D in L_Q saturated if some positive integral multiple belongs to S. Since X is integral, products of nonzero sections are nonzero; hence S is additive.

### 1. Uniform saturation cutoff

For fixed integral D, G_D={q in N : h(TqD)>0} is additive. By A108, q -> h(TqD) is a polynomial of degree at most d for q>=q0=max(1,ceil(K/T)). If D is saturated, say mD is effective, then h(TqD)>0 for infinitely many q divisible by m/gcd(m,T); hence the polynomial is nonzero and has at most d integer roots in the tail.

If q>=q0 and 2q0+2d-2<=q, the d pairs {k,q-k}, k=q0,...,q0+d-1, are pairwise disjoint as sets, have both entries >=q0, and do not contain q. If q is bad, additivity forces at least one bad value in each pair, in addition to q, contradicting the d-hole bound. Thus h(Tm0D)>0 for m0=max(q0,2q0+2d-2); the converse follows from the definition of saturation. For d=0, m0=q0 suffices.

The sharpness example is valid: with a=q0+d-1, G={0} union ({a,a+1,...} minus {2a-1}) is additive, has exactly d holes >=q0, and its last hole is 2q0+2d-3.

### 2. Uniform affine support

Fix a residue class modulo T. A108 gives a polynomial of degree <=d for h(E+nD) on that residue beyond N(E)=K(1+||lambda(E)||_1). If n>=N(E)+T(m0+d), the d+1 indices n-T(m0+j), j=0,...,d, are distinct, in the same residue, and in the polynomial range. If the polynomial is zero, the entire residue tail is unsupported. Otherwise at least one of the d+1 values is positive, since a nonzero degree-<=d polynomial has at most d roots. Part 1 makes T(m0+j)D effective; multiplying sections gives h(E+nD)>0. Thus each residue tail is wholly supported or wholly unsupported, proving eventual period T.

### 3. Radial chambers and saturated cells

For each term in A108's finite coefficient decomposition, the coefficient at w is a finite sum of expressions
`c * 1_{C(w-p)=0, M(w-p)>=0, M(w-p)=0 mod T} * product_j binom((M(w-p))_j/T+e_j-1,e_j-1)`,
with fixed integral p, integral M=TL, and C cutting out the span of the independent denominator vectors. The rows of C and M composed with lambda give finitely many integral linear forms. On a sign cell, at w=n lambda(D), every nonzero integral slope has absolute value at least one and dominates the fixed offset for all sufficiently large n; a zero slope leaves a constant test. When T divides n, the congruence test is independent of D. Finitely many terms and offsets give one common cutoff, so the surviving binomial expressions sum to a rational polynomial P_C.

The section-growth bound h(nD)=O_D(n^d) forces every homogeneous component of P_C of degree >d to vanish on every integral D in C. Rational points are dense in each rational relative-open cell and each has a positive integral multiple in the same cell; the high-degree components therefore vanish on span(C). Hence deg(P_C)<=d.

If P_C=0, no rational direction in C is saturated, since saturation would give positive h(nD) for infinitely many sufficiently large T-multiples. If P_C is nonzero, the rational x in C for which P_C(tx) is not the zero polynomial are dense. Such x are saturated: the values are nonnegative, and a nonzero polynomial cannot vanish on every sufficiently large T-multiple. Saturated rational directions form a convex Q_{≥0}-cone. For any rational x in C, choose a small rational simplex around x in C and perturb its vertices to generic saturated rational points while keeping x in its interior. The barycentric coordinates are rational, so x is saturated. This proves the all-or-none dichotomy on rational points of each cell.

For the real cone, any real point in a saturated cell lies in a small simplex with rational generic saturated vertices, hence in cone_R(S). Conversely, if an unsaturated cell met cone_R(S), fix a finite conic representation. Its coefficients together with the rational equalities and strict inequalities defining the cell form a nonempty rational linear-feasibility problem, which has a rational solution. This would give a rational saturated point in that cell, a contradiction.

One detail should be explicit: for each denominator term, ker(C)=span(V) and M V=T I on V, so ker(C) intersect ker(M)={0}. Thus the arrangement is essential and its all-zero cell is {0}, saturated because h(0)=1.

### 4. Volume

For integral D, vol_X(D)=lim_{m->infinity} d! h(mD)/m^d. Restricting to m divisible by T and using h(mD)=P_C(mD) gives d! times the degree-d homogeneous component of P_C. Continuity of volume on N^1(X)_R=L_R extends the formula from rational points to the whole cell. The obstruction is correct when “irrational divisor volume” means irrational volume at a **rational divisor class**; an irrational value at an arbitrary irrational real class would not contradict a rational-coefficient polynomial.

### 5. Effective monoid

The KKT rational-series cone theorem gives closure(cone(S))=cone(P)+cone(Q), so K_eff is rational polyhedral. The positive embedding puts it in a nonnegative orthant, hence it is pointed. Therefore cone(S) is closed exactly when it equals K_eff, which is equivalent to S meeting every extremal ray: extremality forces any conic representation of a point on a ray to use only points on that ray, and representatives on all rays generate the polyhedral cone.

If each ray has an effective integral representative s_i, triangulate K_eff into finitely many simplicial cones generated by subsets of the s_i. For a lattice point in one cone, subtract integer parts of its ray coordinates; the remainder is a lattice point in a bounded half-open fundamental parallelepiped. There are finitely many such residues u. For each u, the n in N^k with u+sum_i n_i s_i in S form an upward-closed set because S is additive. Dickson's lemma gives finitely many minimal vectors; the corresponding effective base points and ray representatives generate S. This proves the criterion.

## Lean replay

The exact Lean blob was copied locally and its Git blob hash matched `63c08442ce721588bd1e8e5bf4148a1bcc9598c0`. Under Lean 4.36.0-rc2, `lean --error=hasSorry -DwarningAsError=true UniformSaturation22.lean` exits 0 with no warnings or `sorry`. The four reports are:

- `UniformSaturation22.sum_pair`
- `UniformSaturation22.saturation`
- `UniformSaturation22.saturation_sharp`
- `UniformSaturation22.affine_support`

Each depends only on [propext, Classical.choice, Quot.sound]. This verifies the discrete combinatorial lemmas, not the geometric coefficient formula, chamber argument, or volume passage; those remain mathematical proof obligations and were checked above.

## Bounded prior-art assessment

- **Chamber quasipolynomiality:** The coefficient of product_j (1-z^{v_j})^{-e_j} is a vector partition function for the matrix obtained by repeating v_j exactly e_j times. A polynomial numerator gives a finite signed sum of shifts. The classical theorem that vector partition functions are piecewise quasipolynomial on a finite rational chamber complex (Sturmfels, *On vector partition functions*, JCTA 72 (1995), 302–309) supplies the chamber mechanism; refining the fan by facet hyperplanes gives a central arrangement. Thus chamber quasipolynomiality itself is not new. The explicit radial stabilization and saturated-cell dichotomy are valid deductions.
- **Closed effective cone:** Kimura–Kuroda–Takahashi, *The closed cone of a rational series is rational polyhedral*, J. Algebra 405 (2014), 243–258, DOI 10.1016/j.jalgebra.2014.02.007, gives the support-cone statement used here.
- **Finite generation:** The extremal-ray criterion for a subsemigroup whose cone is C is stated as standard in Díaz-Ramírez–García-García–Marín-Aragón–Vigneron-Tenorio, *Characterizing affine C-semigroups*, Ricerche di Matematica 71 (2022), 283–296, DOI 10.1007/s11587-022-00693-6, §2. Part 5 is a correct application of known semigroup theory, not a new finite-generation theorem.
- **Likely specific contribution:** Parts 1–2 are sharp explicit consequences of A108's uniform affine theorem; the saturated-cell dichotomy and resulting volume consequence are the specific geometric deductions in this package. Bounded search found no exact prior statement of those deductions, but this is not a comprehensive novelty review.

## Presentation refinements

1. Choose one K_* large enough for A108 and chamber-offset stabilization **before** defining q0,m0, or distinguish K_A108 from K_chamber. Enlarging K later without clarifying earlier definitions is ambiguous, though harmless after adjustment.
2. State explicitly that the combined rows of C and M have trivial common kernel, so the zero cell is {0}.
3. In the irrational-volume obstruction, say “irrational volume at a rational divisor class.”

No mathematical counterexample or fatal gap was found. Keep this as a companion structural result, not a solution of the original open problem.