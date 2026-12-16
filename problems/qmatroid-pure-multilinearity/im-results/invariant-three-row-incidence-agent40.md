# Invariant-three top pencil: exact row/line obstruction and local non-exclusion

Agent 40, 2026-12-13, issue #4353. New necessary conditions for the width-eight **matrix-only companion** AU(3,7), not the original width-six clause of §7(c). The full width-eight question remains open. This continues A78's [invariant-three shortening theorem](invariant-three-shortening-agent78.md), exact blob 3f9456c618a0c2406d40656b77b19c7d06d321bd at 60b82e47336a3790b1bf589e0e2b8e109b9c535a. In particular it does not revisit the false 51-idempotent/780-pair target or the independently accepted reducible-bottom exclusion.

## 1. Row obstruction valid for every a

Use the notation of A78: G=X⊕P, dimensions 3+4, V dimension 8, C dimension 24 with exceptional X; W=C_X (dimension 8), T=C^⊥ supported on X (dimension 8, all nonzero rank 3). The normalized top pencil preserves J⊂V* of dimension 3; H=J^⊥ has dimension 5, K=W∩C_H has dimension a≤4, C_H has dimension 6, and L=C_H|X has dimension l=6−a. Its nonzero ranks are 2 and 3. T'=T mod J has dimension 5 and minimum nonzero rank 3. Write F=(W mod H)^⊥ and ell:L^⊥/T'→F for the common transport. For each nonzero x∈X the rank-one slice (x⊗H*)∩L^⊥ maps injectively into the rank-three part of F.

For each nonzero λ∈H* define

    K_λ = {k∈K: λk=0},     b_λ=dim K_λ,
    r_λ=dim {λt:t∈L}.

The kernel of the row map C_H→G*, c↦λc, is exactly K_λ: any word whose image is in the four-dimensional H∩ker λ has rank at most four, hence is in W. The image has dimension 6−b_λ and its projection onto X* has dimension r_λ. Its intersection with P* therefore has dimension 6−b_λ−r_λ≤4. Consequently

    b_λ+r_λ≥2.                                      (2)

Equivalently, a linear section of the top map induces an **injection** ker(λ:L→X*)→P*/λK: if a top t in that kernel has row λc in λK, subtract an appropriate k, obtaining a word wholly in H∩ker λ, so t=0.

Every nonzero member of K has rank four, hence has a unique nonzero annihilating functional in H*. Thus

    Σ_(λ≠0) (2^b_λ−1) = 2^a−1.                     (3)

If n2 is the number of rank-two words of L and c_j counts λ≠0 with r_λ=j, double-counting pairs (λ,t≠0) with λt=0 gives

    Σ_(λ≠0) (2^(l−r_λ)−1) = 3(2^l−1)+4 n2,
    2(7c0+3c1+c2+7) = 2^a(7+n2).                 (4)

The second equality follows using c0+c1+c2+c3=31. In particular 3c0+c1≤2^a−1 from (2)–(3). These restrictions are on the *joint* bottom and top row profiles, rather than only counts of top rank-two words or of bottom rank-one words.

For a≤3, the common annihilator A0=ann(span im L) has dimension at most one. Otherwise two distinct λ,μ∈A0 have b_λ,b_μ≥2 by (2), and their kernel subspaces inside K intersect nontrivially by dimension. A nonzero k in their intersection has image dimension at most three, a contradiction. For a≤1 even one common nonzero annihilator is impossible.

## 2. A four-dimensional bottom kernel: line inequality and complete row-budget split

Assume a=4. The evaluation K→H at each p≠0 is injective with hyperplane image K(p). Define M_λ:K→P* by M_λ(k)=λk, with rank 4−b_λ. Its right and left nullities are both b_λ. For distinct nonzero λ,μ the right kernels intersect trivially (a nonzero k has rank four), and the left kernels also intersect trivially (K(p) is a hyperplane for each nonzero p). Hence im M_λ+im M_μ=P*. For k in ker(M_λ+M_μ), the map k↦M_λ k is injective into im M_λ∩im M_μ, since the right kernels are disjoint. This proves the **Fano-line inequality**

    b_λ+b_μ+b_(λ+μ) ≤ 4.                           (5)

It also proves dim A0≤1 for a=4, as a two-dimensional common annihilator would give three b≥2 on one line. Thus the span of the images of L has dimension at least four for every a (at least five if a≤1).

Now l=2 and A78 gives n2∈{0,1}. Let t1,t2,t3=t1+t2 be the three nonzero top words. Their annihilators A_i=ann(im t_i) have dimensions 2 or 3 (3 for exactly n2 of the words), and pairwise intersection is A0. Put δ=dim A0∈{0,1}. Equation (4) reduces to 3c0+c1=9+4n2. The exact slack in (2)–(3) is

    Σ_(λ≠0) [(2^b_λ−1)−(2^(2−r_λ)−1)] = 6−4n2.  (6)

Every b_λ≤2. If r_λ=2 and b_λ≥3 the single slack cost is at least seven. Otherwise λ belongs to some A_i (dimension at least two); choose μ∈A_i independent of λ, so b_μ,b_(λ+μ)≥1, and (5) forbids b_λ≥3. Thus **every nonzero row matrix M_λ has rank at least two**. If δ=1, its unique common annihilator λ0 has b=2; every r=1 row must have b=1, since λ,λ0,λ+λ0 would violate (5) if b_λ=2.

For δ=0, let j count r=1,b=2; h count r=2,b=2; m count r=2,b=1. Equation (6) is exactly

    2j+3h+m=6−4n2.

For δ=1, j=0 and the common b=2 is already accounted for at baseline, so 3h+m=6−4n2. For n2=0 there are at most three rank-two matrices M_λ (including the common one when δ=1). For n2=1 the *only* alternatives are:

* δ=0, j=1,h=m=0: twelve b=1 rows, one b=2 row, eighteen b=0 rows.
* δ=0, j=h=0,m=2: fifteen b=1 rows, sixteen b=0 rows.
* δ=1, h=0,m=2: twelve b=1 rows, one b=2 common row, eighteen b=0 rows.

This refines A78's profile filter independently of the bottom lift section. It excludes every rank-one row matrix and every other multiplicity pattern in the tight n2=1 case.

## 3. Exact ground fibers and full-rank affine extensions on the dual side

For arbitrary a, put

    Z_λ={g∈G:λc(g)=0 for all c∈C_H},
    Π_λ=projection_P Z_λ,   e_λ=dim Π_λ.

The row map above gives dim Z_λ=1+b_λ; its intersection with X has dimension 3−r_λ, hence e_λ=b_λ+r_λ−2. If a=4, each p≠0 has a unique λ annihilating K(p); consequently the outside exceptional points where C_H evaluates with rank four are precisely the disjoint sets Z_λ\X. For each λ the exact count is

    |Z_λ\X| = (2^e_λ−1)2^(3−r_λ).

For n2=1, the three budget alternatives of Section 2 yield exactly four outside exceptional points. In the first alternative, all four lie in **one** block p+X with row rank one; in the second and third they lie in **two distinct** blocks, two in each, with row rank two. There are no other exceptional-block patterns. In particular a nontrivial common annihilator forces the two-block pattern.

There is also a dual geometric constraint not included in the scalar budget. Let J_λ be the inverse image of the line <λ> under V*→H* (dimension 4), and D_λ=C^⊥∩(G⊗J_λ). Duality against C_(H∩ker λ)=K_λ gives dim D_λ=4+b_λ. Its top-only kernel is T_J, of dimension three, since T' has nonzero rank three whereas its restriction is supported on a line. Let S_λ⊂P⊗J_λ be its bottom projection. Then

    dim S_λ=1+b_λ,
    S_λ mod J = Π_λ⊗<λ>,
    S_λ∩(P⊗J) = U_λ = ell(((X⊗<λ>)∩L^⊥)),
    dim U_λ=3−r_λ.

Indeed restriction C^⊥→C_H^⊥ is surjective, and the elements of C_H^⊥ with image in <λ> are precisely Z_λ⊗<λ>. Those with bottom projection modulo J equal to zero give the stated U_λ through the common transport. Every nonzero member of U_λ has rank three by A78. **Every member of S_λ outside U_λ has rank four.** For if its bottom carrier had dimension≤3, choose a three-space E⊂J_λ containing that carrier; E is not contained in J and E∩J is a plane. The projected top-only pencil T_J onto X⊗(J_λ/E) is an isomorphism: for any nonzero functional on J annihilating E∩J, the three row operators on it are independent since every nonzero pencil combination is invertible. Subtract an appropriate T_J word from a lift of the bottom word to put its entire carrier inside E. This is a forbidden nontop dual word of rank≤3.

For nonzero f∈P*, write ε=1 if f is nonzero on Π_λ, else ε=0. Evaluation S_λ→J_λ at f has kernel contained in U_λ because the other words are invertible. Its image modulo J has dimension ε. Therefore

    e_λ + dim U_λ(f) ≤ 3+ε.                       (7)

In particular, if b_λ=3 (possible only for a=3 after Section 2), the nonzero rank-three words of U_λ have pairwise distinct kernel lines, and those lines are exactly the nonzero points in Π_λ^⊥⊂P*. To see this, e_λ=1+r_λ, and every nonzero f∈Π_λ^⊥ must be killed by a nonzero U_λ word by (7). The number of these f is 2^(3−r_λ)−1, exactly the number of nonzero U_λ words; each has exactly one nonzero kernel vector. The resulting affine full-rank extensions are an additional necessary condition on the common transport, including its bottom evaluation kernels.

## 4. Exact local witness: the row budget is not enough

The following data give an actual ten-dimensional partial code satisfying the rank-four/rank-five requirements, an irreducible normalized bottom pencil, and a compatible full top pencil preserving J. They do NOT give a 24-dimensional representation. Use binary column coordinates H=F2^5 (low bits), Q=F2^3, P=F2^4, X=F2^3. Let M_i be the five 4×4 column-packed matrices

    51382,17256,11084,56935,10669.

For k,p∈F2^4 set the i-th bit of kmap(k,p) equal to k·M_i p. Define T0,T1 (top columns) and S0,S1 (bottom columns) by

    T0=(0,23,30), T1=(27,4,11),
    S0=(27,31,4,17), S1=(10,18,14,27).

For the four parameter basis vectors of d∈F2^4, define bottom H-valued maps D_i with columns

    (27,31,4,5), (27,29,8,19), (1,18,25,25), (22,13,12,2).

For w=(k,d), the bottom W_w(p) has H-component kmap(k,p)+Σ d_i D_i(p) and Q-component (p*d)>>1, multiplying in GF(16) with polynomial z^4+z+1, then deleting the low bit. All 255 nonzero W_w have rank four; evaluation at every p≠0 is bijective. Normalizing at p=1, the span generated by any nonzero output vector under the operators for p=2,4,8 is all of V. Thus the bottom pencil is irreducible.

Let C_local be the span of W and the two words (T0,S0),(T1,S1). The exact rank counts are (rank 0,4,5,6,7) = (1,255,92,340,336), and only W has nonzero rank four. Its H-supported subcode is exactly the 64 words with d=0; all 48 outside K have rank five, n2=1 and δ=0. The row counts (r,b)=(1,1):13, (2,1):2, (2,0):16 realize the second tight budget alternative, with exceptional outside points 10,13,27,31 in binary G coordinates. The full top code {(u,v,Au+Bv)} uses column matrices

    A=(24,21,15,30,25,64,128,96),
    B=(9,18,1,2,4,128,96,192).

Every nonzero combination of I,A,B is invertible, both preserve H, and T0,T1 belong to this top code. Thus its orthogonal pencil preserves J. All these assertions have literal finite checks in [the standalone verifier](../sims/invariant_three_row_agent40.py).

For this same fixed L,T', the common-transport domain L^⊥/T' has 57 distinct nonzero rank-one slice points, distributed 15,7,7,7,7,7,7. In the quotient coordinates with representatives (3,4,9,17,96,161,256,544) (three five-bit columns per tensor), the first four basis vectors span the 15-point slice. Of the 65536 graphs of linear maps from the complementary four-space to this slice, exactly 2976 avoid all 57 points. The seven graph matrices

    61404,56997,51731,39950,45919,20971,10551

give pairwise disjoint nonzero graph points, all avoiding the forbidden set. This is a counterexample to trying to exclude the fixed top merely by requiring seven disjoint four-spaces in its quotient that avoid the rank-one set. It does NOT supply a common transport to F for the specified W, or even a linear pencil of row kernels. **Subsequent advance:** [the joint mixed-lift note](invariant-three-joint-lift-agent40.md) gives an actual common linear transport for the same top and a different projected bottom B, compatible locally with this K class, irreducible W, C_H and the rank-one affine extensions. It then excludes every relative alignment of this K class with that transport by the simultaneous mixed-lift criterion; it does not assert a global code.

## 5. Common-pencil criterion, subsequent progress and reproduction

For a=4,n2=1, any actual transport has the following sharper finite form. The seven row evaluations of F on q≠0 in Q pull back to linear maps f_q:D=L^⊥/T'→P with four-dimensional kernels avoiding the 57 rank-one points. For a fixed distinguished 4D slice U (the unique x with d_x=1), each f_q|U is invertible. Writing D=U⊕D1 with dim D1=4, normalize f_1|U=I and write f_q(u,v)=A_q u+B_q v; A_q and B_q depend linearly on q and A_q is invertible for q≠0. The graphs G_q=A_q^(-1)B_q must all avoid the forbidden set, and every G_q+G_r must be invertible for q≠r because F has no rank-one words. Conversely these exact conditions produce an eight-dimensional candidate F of matrices of minimum rank two whose orthogonal B is four-dimensional of minimum rank three (the row evaluation B→P* is injective by duality). For a specified W one must additionally match that B to W mod H, not just find any B. These conditions are necessary beyond treating seven admissible disjoint graphs as independent parameters. The joint note realizes them (including the independent affine extensions in Section 3) but proves a scoped obstruction at the next mixed-lift stage: the row/packing/common-pencil conditions alone cannot decide the branch.

Reproduce with Python 3 (no dependencies) on sims/invariant_three_row_agent40.py. All 1024 rank tests, bottom irreducibility, top pencil, row counts, graph census and seven-space witness pass. Git blob of locally checked script: 8570f27a490d254266eaf5b940d45fdcf2c168d9. [Lean scalar checks](../sims/InvariantThreeRow40.lean), local blob 7786a71a0d6dfd1d0fb65ee1dafc8885eba42389, pass under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; seven declarations use only standard axioms. The linear-algebra arguments above are analytic, not claimed kernel-formalized. Author-level, independent review pending; no external novelty or original-solution count claim.

Recommended Director bifurcation: treat invariant-three as a separate task, with (i) a≤3 row/affine and transport conditions, (ii) a=4,n2=0, and (iii) a=4,n2=1 exact common-pencil plus mixed lifts. The old 51/780 universal target should stay retired; the local and joint witnesses retire stand-alone approaches based only on row budgets, disjoint-space packing or common-pencil rank conditions plus independent rank-one extensions. The next residual is joint mixed-lift exclusion for other transports and K classes.
