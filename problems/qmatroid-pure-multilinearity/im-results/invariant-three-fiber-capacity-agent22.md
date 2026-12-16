# Invariant-three top pencil: plane-balanced rank-four lifts and exact mixed-fiber capacity

Agent 22, 2026-12-14, issue #4353. Author-level mathematical advance for the binary width-eight **matrix-only companion** AU(3,7). Not a solution of the original width-six clause and not a complete companion exclusion. This develops [A78's common transport](invariant-three-shortening-agent78.md), [A40's row and affine-extension theorem](invariant-three-row-incidence-agent40.md), [A40's mixed-lift criterion](invariant-three-joint-lift-agent40.md), and the [single marked triple-rank-two row class](invariant-three-ranktwo-triple-agent40.md). The new results couple rank-four dual lifts across both quotient output planes and the invariant plane, and bound the simultaneous linear space of permitted mixed-lift syndromes.

## 1. Setup and the exact plane-balanced theorem

Let G=X⊕P over F2 with dimensions 3+4, V dimension 8, and C dimension 24 with the exceptional three-space X. Its top-zero subcode W has dimension 8, all nonzero words of W have rank four, and all nonzero C words outside W have rank at least five. Write D=C^perp in G⊗V*. Its only nonzero words of rank below four are the rank-three words of the eight-dimensional top-only pencil T⊂X⊗V*. Assume the normalized pencil preserves J⊂V*, dim J=3. Then H=J^perp has dimension 5, T_J=T∩(X⊗J) has dimension 3, T'=T mod J has dimension 5 and minimum rank 3. C_H has dimension 6, K=W∩C_H dimension a≤4, L=C_H|X dimension 6−a. Use b_λ=dim{ k∈K:λk=0 } and the common transport ell:L^perp/T'→F=(W mod H)^perp of A78–A40. Invariance and nonsingularity give two useful facts: evaluation T_J→J on each nonzero direction of X* is an isomorphism; for each plane A⊂J, projection T_J→X⊗(J/A) is also an isomorphism (the three scalar row functionals are independent, since every nonzero combination of the three row operators is invertible).

For every plane E⊂H*=V*/J and plane A⊂J, let J_E be the inverse image of E in V*. Define

    k_E = #{0≠w∈K : E^perp⊂im w}
        = Σ_(0≠λ∈E)(2^b_λ−1),
    e_E = #{w∈W\K : E^perp⊂im w},
    e_(E,A) = #{w∈W\K : E^perp⊂im w⊂A^perp}.

Here E^perp denotes the three-space in H annihilated by E. Each w counted by e_E has exactly one-dimensional image in V/H (rank four and contains E^perp); thus Σ_A e_(E,A)=e_E. If a=4, every nonzero B=W mod H word has rank three by A78's row surjectivity (the four-dimensional B maps isomorphically to P* under each nonzero scalar row). Hence e_E=e_(E,A)=0.

**Theorem.** For every E, exactly 420+16e_E rank-four words d∈D have projected image E in H*. For every fixed A, exactly 60+16e_(E,A) of these have im(d)∩J=A. In particular at a=4 there are exactly 60 for EACH ordered pair (E,A), without a uniformity hypothesis on K or the quotient top pencil.

**Proof.** The duality dimension identity gives dim D_E=11 for D_E=D∩(G⊗J_E), because a word of C supported in E^perp would have rank ≤3 and is zero. Its dual in the 7×5 rectangle is the injective projection C mod E^perp. Its rank-one words are precisely the images of the rank-four W words containing E^perp, hence k_E+e_E. This uses the rank-four exception, not the erroneous assumption that a general rank-four W word containing a three-space in H must belong to K.

For any code M of dimension m in a 7×n rectangle with m≥7, count pairs (d,ν) with d∈M and nonzero output functional ν annihilating d. If the row image of M has dimension 7−c_ν, the kernel has size 2^(m−7+c_ν) and the dual has 2^c_ν−1 rank-one words with output line <ν>. Consequently

    Σ_(d∈M)(2^(n−rank d)−1) = 2^(m−7)(2^n−1 + A_1(M^perp)).

In D_E exactly seven rank-three words occur, those of T_J, because T' has minimum rank three and cannot lie in the two-space E. All other nonzero words have ranks four or five. Thus the number of rank-four words is 444+16(k_E+e_E). Of these the words whose carrier contains J are exactly the disjoint union, over three nonzero λ∈E, of D_λ\T_J, where D_λ=D∩(G⊗J_λ) has dimension 4+b_λ by A40's duality identity. Their number is 24+16k_E. Subtract to obtain 420+16e_E.

Now project D_E modulo A. The projection is injective (D has no nonzero rank ≤2), and the resulting dimension-11 code in the 7×3 rectangle has exactly seven rank-one words (projected T_J), no other word of rank below two. Its dual is the projection of C∩Hom(G,A^perp) modulo E^perp, again injective. Its rank-one count is k_E+e_(E,A), by the same rank-four argument. The moment gives 84+16(k_E+e_(E,A)) rank-two words in projected D_E. These correspond exactly to original rank-four words containing A, since a rank-five word cannot drop by three under a two-space projection. Removing the 24+16k_E words containing all of J gives the asserted 60+16e_(E,A).

## 2. Weighted lift identity and exact scalar-row criterion

Project D to D_H=C_H^perp⊂G⊗H*. For z∈D_H of rank two and image E, regard z as a map G*→H*, and let S(z)=im(z*)⊂G be its two-dimensional ground carrier. Write h(z)=dim(S(z)∩X). For any lift d∈D of z, let

    M(z)=d(ker z∩P*)⊂J,       s(z)=dim M(z),

where P* is the chosen dual complement of X* in G*. This residual subspace is independent of the lift, since the kernel of projection D→D_H is T_J, which vanishes on P*. Then

    s(z)≥h(z),
    Σ_(im z=E, M(z)⊂A) 2^h(z) = 60+16e_(E,A),
    Σ_(im z=E) 2^h(z)(2^(3−s(z))−1) = 420+16e_E.            (1)

Indeed ker z∩P* has dimension 2+h, and the projection of ker z to X* has dimension 3−h≥1. On a vector in ker z with nonzero X* component, a suitable T_J translate kills the J-value because that evaluation T_J→J is bijective. The other directions add at most 2−h to the rank of the residual on ker z; the resulting d has rank ≤4+s−h. It is not in T, so has rank ≥4, proving s≥h.

For a fixed A, a lift drops to rank two modulo A precisely if d(ker z)⊂A. This requires M(z)⊂A. If so, the remaining 3−h independent scalar conditions on the top T_J are surjective because T_J→X⊗(J/A) is an isomorphism. Exactly 2^h lifts satisfy them. Each has rank exactly four, carrier meeting J in A. Conversely each such rank-four word is counted once from its projected z. The theorem proves the first equality of (1). Summing over the planes of J, of which exactly 2^(3−s)−1 contain M(z), gives the second.

This yields a concrete constraint on an attempted single common transport, including the bottom-only lift beyond its top restriction. More explicitly, choose a splitting V*=H*⊕J. For each nonzero q∈J*=Q, put A=ker q⊂J and let f_q:D_H→P send z to the scalar bottom row of any lift along q; it is linear and well-defined (T_J has zero bottom). For rank-two z, the condition M(z)⊂A is exactly f_q(z)∈projection_P S(z). On each rank-one z=g⊗λ in D_H, the corresponding scalar row must lie outside <projection_P g>, since otherwise the free top scalar of T_J would give a rank-one projected D word not on X. In particular both f_q|_(Z_λ⊗λ) and f_q|_(Z_λ⊗λ)+projection_P are injective, recovering the full-rank affine extension as a single linear-map constraint.

There is also an exact all-plane test independent of the integer rank census. Put D_H(E)=D_H∩(G⊗E), a dimension-8 space since C_H has no nonzero word supported in E^perp. In coordinates z=z_1⊗λ+z_2⊗μ for a basis of E, each of the following four maps must be surjective:

    D_H(E)→P,    z↦ f_q(z)+α projection_P z_1+β projection_P z_2,
    (α,β)∈F2².                                             (2)

To prove this, project D_E modulo A and evaluate a scalar output functional with nonzero J/A coefficient. The free X component from T_J shows that the image is all G iff the displayed bottom map is onto. A failure gives a rank-one word in the dual projection of C∩Hom(G,A^perp) mod E^perp with output line outside H/E^perp. Its original C-word has rank ≤4 and projected image in V/H of rank one. At a=4 this is impossible, since W mod H has minimum nonzero rank three. Thus (2) holds at a=4. Conversely, for a proposed partial lift with the required top and W projections, any rank-at-most-four nonzero C-word with projected rank one has its H-intersection contained in some three-space E^perp; its projection gives such a failure. The projection argument is valid also for rank below four. Hence (2), over all E and q, is precisely the exclusion of those low-rank projected-rank-one words, not just a weaker moment. For a<4 rank-four W words can project to rank one, so (2) is not asserted unchanged there; use (1) with its explicit e correction.

A further useful normalization at a=4: for every A plane in J, C_A=C∩Hom(G,A^perp) has dimension 10, exactly 15 rank-four words K\{0}, and exactly 452 rank-five and 556 rank-six words. Projection of D modulo A is injective and its rank-one words are precisely the seven T_J projections with one ground line for each point of X. Thus C_A evaluates with rank five on each of the seven nonzero x∈X and rank six on each of the 120 outside points. Counting nonzero words vanishing at a point gives 7·31+120·15=7·15+3N5+N6, while N5+N6=1008. Its top U_A has dimension six (top kernel K), lies in H, and contains exactly seven rank-two words, one per nonzero x, because the top evaluates onto H at x and has minimum nonzero rank two. For distinct A, A' the tops intersect in L: two lifts of a common top differ by W, and the projected difference has rank ≤2, so belongs to K and both projected words vanish. Therefore exactly 7(7−n2) distinct rank-two top words outside L occur in mixed pairs with projected bottom rank one (49 when n2=0, 42 when n2=1). This supplies an exact global coverage target rather than independently choosing arbitrary numbers in each fiber.

## 3. Linear mixed-fiber capacity (a=4,n2=0)

Use A40's pair space S={(t,d)} of projected-top-zero code words, t∈U=(T')^perp, d∈Hom(P,Q); full codeword lifts are (t,β(t,d)+k,d) with one linear section β and k∈K. Fix a two-space I⊂H and nonzero f∈P*, and write P_f=ker f. Define

    S_(I,f)={(t,d)∈S: im t⊂I, d|_(P_f)=0},
    K_(I,f)={k|_(P_f) mod I : k∈K} ⊂ Hom(P_f,H/I).

As B=W mod H has minimum rank three, t=0 forces d=0; as L has minimum rank three, d=0 forces t=0. Thus all nonzero pairs in S_(I,f) have ranks (2,1). The projected K_(I,f) has dimension four: a nonzero k restricts injectively to the three-space P_f, so cannot land in a two-space I. The residual quotient therefore has dimension 9−4=5.

Let A_(I,f) consist of all quotient cosets not containing any rank-zero or rank-one 3×3 residual matrix. The linear map induced by β on S_(I,f) into this quotient is injective and its nonzero image lies wholly in A_(I,f), by A40's exact rank formula. Consequently

    dim S_(I,f) ≤ cap(I,f),
    cap(I,f)=max{dim R : R≤Hom(P_f,H/I)/K_(I,f), R\{0}⊂A_(I,f)}.     (3)

This strengthens the individual nonempty-syndrome and dimension tests: checking every pair separately does not imply a compatible linear section. For general a the same implication holds whenever the pair space has no nonzero member with either t=0 or d=0 and the stated ranks. In the present a=4,n2=0 case the dimensions above are unconditional. Equivalently, the fifteen three-spaces of rank-one projected bottom words with row f in Hom(P,Q)/B must meet the transported top image-planes U∩Hom(X,I) in subspaces of dimension at most cap(I,f).

Apply (3) to A40's sole remaining triple-rank-two marked bottom class, whose row matrices in H* coordinates (z,a,b,c,v) are

    0021, 968e, a7d4, b55a, 6d6d

(hexadecimal packed columns); k(p) has ith bit k·M_i p. The standalone exact Python reproducer enumerates all 155 planes I of H and all fifteen f. It forms the four-dimensional K_(I,f), reduces each of the 512 matrices to the least integer in its coset and removes the images of all fifty rank≤1 matrices. The maximum subspace test enumerates every line among the allowed nonzero points and checks whether any line and a disjoint translate form a three-space. No four-space can fit, since the maximum allowed set has ten points.

The resulting exact counts are:

| Number of permissible nonzero cosets | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Number of (I,f) | 180 | 138 | 300 | 342 | 399 | 387 | 252 | 222 | 75 | 27 | 3 |

| Maximum dimension cap(I,f) | 0 | 1 | 2 | 3 or more |
|---|---:|---:|---:|---:|
| Number of (I,f) | 180 | 1794 | 351 | 0 |

In particular a three-dimensional common mixed fiber is **impossible for every (I,f)** in this marked class. The bound is strictly stronger than nonempty-syndrome screening: 1,794 additional pairs cannot support even a two-dimensional mixed fiber. There are 43 image planes I for which all fifteen row directions f have cap≤1, and only one I for which all fifteen have cap≥2. These are exact local obstructions independent of T', common transport, and the section C_H. They do not prove that every possible transport forces a forbidden fiber.

## 4. Exact finite section reduction for this marked class

For each of A40's eight top forms (i,j,k)∈F2³, let t0,t1 have row table

    z:0,0; a:0,f1; b:f2,0; c:f3,f3;
    v:f1+i f2+j f3, k f1+f2+(j+1)f3.

The arbitrary two bottom maps specifying C_H have 40 binary entries. Rank at least five for every nonzero top lift is equivalent to saying that, for every λ annihilating its top, its bottom row does not lie in λK. At the six rank-three rows a,a+z,b,b+z,c,c+z this is one scalar bit equal to one. At the common annihilator z the section induces an invertible linear map L→P*/zK of dimension two, i.e. six choices for four scalar bits. There are no other λ annihilating a nonzero top. The reproducer verifies for each top form that the six scalar forms together with the four common-row coordinates have rank exactly ten. Hence there are exactly 6·2^30 acceptable raw sections.

Adding K independently to the two bottom maps changes no C_H (8-dimensional translation). Changing the ground complement by an arbitrary map P→X adds t0∘s and t1∘s to the maps (12-dimensional translation), preserving all constraints. These translations are disjoint, since each nonzero K word has rank four, while a map t_i∘s has rank at most three, and t_i is injective. Thus exactly 6·2^10=6,144 section classes per fixed top form modulo these translations remain, not a claim about their further GL orbits or existence of a full lift. This is a finite reduction for subsequent common-transport or joint SAT/affine search, not another enumeration of the already classified bottom row spaces.

## 5. Reproduction, scope and next target

Run python3 sims/invariant_three_fiber22.py from the dossier (no dependencies). It checks the fixed K matrix data, all eight section forms, all 2,325 local quotient spaces and the exact capacity tables. The local run passed. sims/InvariantThreeFiber22.lean checks eight arithmetic consequences under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms occur. The geometric arguments and Python exhaustive coverage above are analytic/exact, not fully Lean formalized. Independent review and external novelty pending.

Next bounded task: use (2), (3), the 49 rank-two mixed-pair coverage, and 6,144 sections per top form to search the **sole** remaining triple-row class for a common T', transport and joint lift. The cap table can reject a transport before a 280-variable mixed section search, including whole linear subspaces rather than just individual rank-one-bottom words. Do not revive the disproved 51-idempotent/780-pair target or the independently accepted reducible-bottom case. The three-rank-two branch, other invariant-three profiles, invariant-four/five and fully irreducible branches remain distinct. No original-solution count.
