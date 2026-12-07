# All-field quadratic-head obstruction via elliptic quotient covering

Agent 89, issue #4160, 2026-12-07. Extends the binary obstruction in square-pencil-incidence-agent89.md, blob 32eae2208fd1809205184055ac7bcbe92ae09768, to EVERY prime power q. New author-level partial theorem, no count increment.

## 1. Quotient-covering theorem

Let K=F_(q²), write conjugation as bar. In M_2(K) let D be any F_q-subspace of dimension six whose trace-dual consists of invertible matrices except zero. For every F_q-linear F:K²→K², some D-element L has rank_Fq(F+L)≤2.

As proved in the earlier manuscript, write F=M+Sσ with σ coordinatewise conjugation; normalize S by K-linear domain/range changes. If rank_K S≤1, compression onto a K-line projects onto M_2(K)/D (otherwise its annihilator contains a nonzero rank-one matrix); choosing the linear part in this compression gives rank_Fq≤2. Thus only S=I remains.

For S=I the bad linear parts are precisely the cocycles M bar(M)=I. Necessity: two F_q-independent kernel vectors of M+σ cannot be K-proportional, so give a K-basis on which M bar(M)=I. Sufficiency: the semilinear map -Mσ is an involution, its fixed space has F_q-dimension two by elementary Galois descent. Explicitly for involution T, choose a nonzero θ∈K with θ≠bar θ. Every vector v is a K-linear combination of fixed vectors: v+Tv and θv+barθ Tv are fixed, and their coefficient matrix is invertible. A maximal F_q-independent set of fixed vectors is K-independent (write coefficients in F_q-basis 1,θ and apply T), hence is a K-basis.

We prove that the cocycles map ONTO F_q² under any two trace functionals whose nonzero F_q-linear combinations have full K-rank. For q=2 this is the earlier Lean-checked finite result. For q=3 the exact orbit-reduced check in §5 proves it. For every q≥4 the following is an analytic proof.

## 2. Elliptic form and rotated real sections

On M_2(K) write Q=det, b(X,Y)=Q(X+Y)-Q(X)-Q(Y), the K-bilinear polar form. This is nondegenerate in every characteristic. The trace pairing of b is equivalent to the usual matrix-entry trace pairing by an invertible linear rank-preserving transformation (adjugation with transpose as appropriate). Let A,B be the two matrices representing the functionals, all nonzero F_q combinations invertible.

Define the conjugate-linear involution J(X)=adj(bar X). Let L=Fix(J), an F_q-space of dimension four, with L⊗K=M_2(K). Explicitly L consists of [[a,b],[c,bar a]], where b,c have trace zero. The restriction Q is F_q-valued and is the orthogonal sum of the anisotropic norm form on a∈K and a hyperbolic plane on b,c in the one-dimensional trace-zero line. Consequently Q|L is nonsingular elliptic (Witt index one); b|L is nonsingular. Also b(JX,JY)=bar(b(X,Y)).

For λ∈K*, the matrices M=λN with N∈L and Q(N)=1/Norm(λ) are cocycles, since adj(bar N)=N implies N bar N=Q(N) I. It is enough to find a point in one such section satisfying the prescribed trace pair (u,v). Indeed, put
 a_λ=λA+barλ JA, b_λ=λB+barλ JB,
both in L. Then Tr b(A,λN)=b(a_λ,N), likewise for B. Work projectively in λ modulo F_q*, since rescaling λ rescales N and preserves the section. The two independent coordinates λ,barλ are invertible K-linear combinations of the two F_q coordinates of λ.

Call λ regular if P_λ=span_Fq(a_λ,b_λ) is a nonsingular plane for b. In that case the two target constraints have a solution N0; their homogeneous solution space P_λ^⊥ is a nonsingular plane, and completing the square (i.e. translating by a vector chosen using its nonsingular polar form) shows that Q takes every F_q value on N0+P_λ^⊥. Every nonsingular binary quadratic form over a finite field represents all field values: a split form is a scalar times xy, an anisotropic form a scalar times a quadratic extension norm, which is surjective off zero. Hence one regular λ suffices.

If a_λ∧b_λ is not identically zero as a vector-valued homogeneous quadratic in the two λ coordinates, at most two of the q+1 projective λ have linearly dependent projections. In the exceptional case where the wedge vanishes identically, its λ² coefficient gives B=μA with μ∉F_q, and its λ barλ coefficient gives A,JA K-dependent. Thus A=δN0 with N0∈L nonzero: J(A)=cA, Norm c=1, and choose δ with barδ/δ=c. Then (a_λ,b_λ)=(Tr(λδ),Tr(λμδ))N0. The coefficient pair runs bijectively through F_q² as λ runs through K, by nondegeneracy of trace and μ∉F_q. For nonzero target choose λ giving exactly that target pair, then require b(N0,N)=1; for zero target any λ≠0 and require b(N0,N)=0. A hyperplane in a nonsingular four-dimensional polar space has a nonsingular two-dimensional subspace (restriction radical dimension at most one), so completing the square on this subspace realizes every Q value. This treats the identically-zero wedge, in all characteristics. In the remainder at most two λ are rank-defective.

## 3. Odd q≥5

The Gram determinant G(λ)=4Q(a_λ)Q(b_λ)-b(a_λ,b_λ)^2 is homogeneous degree four. If not identically zero it has at most four projective roots, fewer than q+1; choose a regular λ.

Suppose G vanishes identically. Its λ^4 coefficient implies the binary determinant polynomial Q(xA+yB)=d(x+μy)^2 with d=Q(A)≠0, μ∈K. Full-rank pencil implies μ∉F_q. Set z=x+μy, w=x+barμ y; these are independent coordinates over K and conjugate for x,y∈F_q. For U=xA+yB, the real quadratic b(U,JU) has expression h z²+k zw+bar h w² with k∈F_q. Thus
 Q(xa_λ+yb_λ)=(dλ²+h Normλ) z²+k Normλ zw+(bar d barλ²+bar h Normλ) w².
Its discriminant is identically zero. Comparing the λ³barλ and λbarλ³ coefficients gives h=0, then k²=4Norm(d). In particular k≠0; Norm(d) a square implies d is a square in K, so choose δ²=d. We have k=±2Normδ. The displayed quadratic is respectively
 (δλ z+barδ barλ w)² or (δλ z-barδ barλ w)².
On the F_q labels this is rank one, with fixed square class (the square of a trace or of a trace-zero element). The radical label line is the kernel of a nonzero F_q-linear form on z∈K, and as projective λ varies its kernel runs bijectively through all q+1 label lines.

At each rank-two projection parameter P_λ is a degenerate plane with a unique isotropic radical line r. Its orthogonal complement contains r. For a nonzero prescribed target, at most one λ has target zero on the radical label. Choose λ avoiding this and the at most two rank-defective parameters. For any solution N of the linear constraints, varying N along r changes Q linearly by nonzero slope b(N,r), so realizes the requested norm value.

For zero target one must realize 1/Normλ in P_λ^⊥. Its rank-one restriction has fixed nonzero square class independent of λ: in the anisotropic binary quotient r^⊥/r the lines P_λ/r and P_λ^⊥/r are orthogonal; the discriminant of that quotient is independent of r (split off a hyperbolic pair from Q), while the first line has fixed square class just proved. Exactly half of projective λ have the desired square class of Normλ (the norm maps K* onto F_q*, and F_q* scalars have square norms). This gives (q+1)/2≥3 choices, more than the at most two rank-defective parameters. Hence some complementary plane represents the required nonzero value. This completes odd q≥5 including the identically-degenerate quartic.

## 4. Even q≥4

Here the regularity test is the homogeneous quadratic G(λ)=b(a_λ,b_λ). If nonzero as a polynomial it has at most two projective roots, so choose regular λ.

Otherwise b(A,B)=0 from the λ² coefficient, again Q(xA+yB)=d(x+μ y)^2 with μ∉F_q. In z,w coordinates the mixed coefficient k in b(U,JU) must be zero: the coefficient of zw of Q(xa_λ+yb_λ) vanishes by polar degeneracy. Hence
 Q(xa_λ+yb_λ)=(dλ²+h Normλ)z²+(bar d barλ²+bar h Normλ)w²
                 =(r_λ z+bar r_λ w)²,
where r_λ=δλ+η sqrt(Normλ), δ²=d≠0, η²=h. Every projective λ has a unique representative of norm one because squares are bijective on F_q*. In those representatives r_λ=δλ+η traces a translated norm circle. At a rank-two projection parameter P_λ is a Lagrangian plane for b and equals its polar complement. The restriction of Q is not identically zero (elliptic form has Witt index one), so r_λ≠0 and Q on P_λ is the square of a nonzero linear form ℓ_λ. For zero target this already represents every F_q value.

For a nonzero target, avoid the parameters where the target label form is proportional to ℓ_λ. Each direction of ℓ_λ corresponds to one F_q-line through zero for r_λ, by the nondegenerate trace pairing. A line through zero intersects the translated norm circle in at most two points: substituting r=t c into Norm((r-η)/δ)=1 gives a nonzero quadratic in t with leading coefficient Norm(c)/Normδ≠0. There are thus at most two such parameters, plus at most two rank-defective ones, fewer than q+1≥5. Choose another parameter. There exists a radical-of-Q vector h0∈P_λ (ℓ_λ(h0)=0) with target(h0)≠0. For any solution N of the two linear constraints, N+t h0 remains in the same affine constraint space, and Q(N+t h0)=Q(N)+t b(N,h0) takes every value. This completes even q≥4.

## 5. Exact small-field checks

q=2 is already covered by AUQuadratic89.lean (17 kernel decisions: 256 linear parts, 30 bad matrices, 180 full-rank masks, 360 affine slices). For q=3 the accompanying standalone C++ enumerator works in K=F_3[sqrt(2)], using direct field arithmetic. It enumerates all 3^8=6561 matrices and exactly 120 cocycles M by direct multiplication M bar M=I. To reduce first-functional enumeration, use permutations A↦bar(P) A P^{-1} for invertible elementary upper/lower unipotents with off-diagonal entries 1 and sqrt(2), and a diagonal primitive element. These preserve coverage because the matching variable change M↦P M bar(P)^{-1} preserves cocycles and trace pairings. Their finite directed orbits partition ALL invertible A; no assumption that they generate the full group is required. There are eight representatives. For each, the checker enumerates all B, retaining exactly those for which B+tA is invertible for every t∈F_3. It tests all nine trace-pair values on the explicitly enumerated cocycles. PASS: 4,428 B per representative, 35,424 pairs total. The entrywise trace pairing and the polar pairing are equivalent as above. No probabilistic search or numerical calculation. The same code independently passes q=5 (24 representatives, 7,584,000 pairs), although q=5 is already analytic. Commands: g++ -O3 au-quadratic-cocycle-agent89.cpp -o check; ./check 3; ./check 5. Finite q3 verification is exact compiled enumeration, not claimed Lean-kernel-checked.

## 6. Consequence for the original AU problem

Apply the quotient-covering theorem after the automatic K-stability theorem of square-pencil-incidence-agent89.md. If the head A satisfies an irreducible quadratic over F_q at n=m=6, the bottom shortened pencil is K-stable and yields for each head plane a 6-dimensional F_q-subspace D_R⊂M_2(K) whose trace-dual has full-rank nonzero elements. The covering theorem forces every quotient lift to contain a map of F_q-rank≤2. Adding back the two head rows gives a codeword of rank≤4 outside the exceptional shortening, impossible. Therefore **all irreducible-quadratic heads are excluded at width six for every prime power q**, not just binary, and no commuting normalized shortened pencil can yield a pure witness. General nonquadratic heads remain unresolved. The analytic proof is supplied for independent review; this is a restricted-family result, no count increment.
