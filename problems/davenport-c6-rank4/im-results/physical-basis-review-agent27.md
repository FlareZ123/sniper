# Independent exclusion of every physical-basis profile (Agent27, 2026-12-10)

## Decision and scope

**ACCEPT the physical-basis branch of the frozen A79 zero-double manuscript** (blob 8d63c2d7ef77dcf687a1607de799e02e044bb233, section 3), by independent reconstruction. Over F5, any three rows satisfying G1--G4 and the zero-double within-row restrictions (nonzero vectors, at least three distinct vectors, no unequal proportional vectors) have no physical basis row. In particular this excludes ranks (2,2,4), (2,3,4), (2,4,4), (3,3,4), (3,4,4), (4,4,4), in any order. The proof does not assume contraction injectivity, the centered cubic identity, puncture completeness, or any pair-sum/deletion conditions. It is not a full original D(C10^4)=37 ACCEPT: the earlier binary-support, family-A and nonzero-double branches, all-nonbasis pair-realizability, and current exact-value source priority must be separately reviewed. No solution-count change.

The complete G1--G4 statement and affine low-index symmetry are in [the plane-plus-basis proof](plane-basis-inverse-agent27.md), whose rank-(2,4,3)/(2,4,4) exclusions are used here. Every local row has rank at least two by the stated restrictions. A common low-index L in GL(2,2), independent shifts of two rows with their XOR sum on the third, and row permutations preserve these equations. In particular all permutations of the four labels of one row are available, with compatible permutations on the other two. All arithmetic below is in F5.

## 1. Two plane rows and one basis (2,4,2)

Write B_i as the ambient basis e_i. Normalize the two plane rows A,C separately by their first independent ordered frame. The complete local row generator (rank2_basis27.py) gives 288 keys. The local pair quotient takes the lexicographically minimal A under S4, then C under its stabilizer and compatible translations, and finally allows swapping A,C. Exactly 652 pair orbits result. For each, the abstract cross tensor K=T(local A frame,B_i,local C frame) must solve 16 G2 and 16 G3 equations; only one pair orbit survives (unique K). The G4_B system in arbitrary local symmetric pair forms is also consistent for that orbit. The representative local rows are both (10,01,24,33).

Embed these two local frames in W=F5^2 direct sum F5^2, so the abstract A,C span W. The real map H:W->V is arbitrary but must be injective on each local plane; it need not be injective on W. The contraction and extension method in section 2 below applies unchanged except for the rank predicates rank H>=2 and rank of each physical row=2. This gives one rank-36 system in the 40 contraction coefficients, with 625 assignments. 385 admit a nonzero solution of the symmetry equations in H, 167 pass the projected affine equations, 4,919 maps are enumerated including duplicates and rank-deficient maps; the 2,800 distinct rank-compatible maps all fail the direct exact G1--G4 test in the 20 ambient cubic coefficients. Thus the two-plane basis profile is excluded independently of A44/A94's two-plane analytic proofs. Reproduce using rank224_replay27.py, which specializes the section 2 sources by changing only local dimension/rank predicates and the input driver.

## 2. Two rank-three rows and one basis (3,4,3)

### 2.1 A four-dimensional relation quotient, even for coincident physical hyperplanes

As above fix B_i=e_i in V. Normalize each local rank-three row, giving 134 local row keys. The pair orbit algorithm is identical to section 1. For A,C there are 215 local pair orbits; exactly 95 satisfy abstract G2/G3, and all 95 satisfy the independent G4_B relaxation. These are abstract local types; neither physical relative basis nor cubic realizability is presumed.

Let E_A,E_C each be F5^3. The actual row frames induce an onto map to span(A,C), f:E_A direct sum E_C -> V. Its kernel has dimension at least two, and has trivial intersection with either summand because the two physical frames are independent. Choose any 2-dimensional subspace K of ker f. Then W=(E_A direct sum E_C)/K has dimension four, with both local 3-frames independent and together spanning W. The original f factors through H:W->V. In particular if the actual physical hyperplanes coincide, H has rank three; if they differ it has rank four. No exclusion of coincident hyperplanes is made.

Choose quotient coordinates with A-frame e0,e1,e2. The first C-frame vector outside this span, at index j, can be chosen as e3. The other two C-frame vectors project to independent vectors in F5^3 along e3 (124 choices for the first, 120 for the second). For each their e3 coordinate is arbitrary, except when the vector precedes j, when it must be zero. Thus precisely 124*120*(25+5+1)=461,280 frames per local pair type exhaust this normalization, possibly with duplicate underlying physical configurations.

### 2.2 The two linear screens

Define four symmetric 4x4 matrices Z_i(v,w)=T(B_i,Hv,Hw). In the quotient coordinates this is 40 unknown coefficients. All G2, G3, and G4 with B singleton are affine linear in Z, because the quotient labels A,C are fixed. The exact packed F5 elimination enumerates 95*461280=43,821,600 normalized frames, yielding 38,569 consistent contraction systems and 1,094,542,409 total affine contraction assignments.

Independently, let T_W be the symmetric pullback cubic T(H- ,H- ,H-), and x_ij=T(B_i,B_j,H-) the six B-pair covectors. Eight G1 equations for A,C and the 48 G4 equations with A or C singleton are affine linear in the 20 T_W plus 24 covector coefficients. Of the 38,569 cases, 14,659 have a consistent system; they contain 1,074,715,699 Z assignments from the first screen. This second check does not assume H has full rank.

For each local pair orbit, compute every low-index affine symmetry (and swap) that preserves its two normalized local keys. For a stabilizer, permute the two rows, select each greedy frame again, and normalize the first exterior C-frame vector in W. This gives an invertible 4-coordinate change because A,C together span W. Compare the three encoded C-frame vectors lexicographically, retaining a case only if no stabilizer gives a smaller key. Every real solution has a lexicographic minimum, and the two linear screens are invariant (the equations express the same tensors after relabeling). Exactly 1,942 canonical cases remain, with 208,457,534 Z assignments. The symmetry test is only a covering quotient, not an assumption of generic trivial stabilizer.

### 2.3 Reconstructing physical maps using the pullback identity

Fix a Z assignment, enumerated from its entire affine solution space. Write H in physical B coordinates as a 4x4 matrix. The pullback coefficient is

    T_W(e_v,e_w,e_t) = sum_i H[i,v] Z_i(w,t).

Consequently symmetry in v,w gives 24 homogeneous linear equations in H. Rank 16 forces H=0 and is impossible. Eliminate the B-pair covectors from section 2.2 by putting their 24 columns before the 20 T_W columns in ordinary Gaussian elimination. Every surviving row with pivot in the last 20 columns is a necessary affine equation on T_W. Substitute the displayed coefficient identity. These are linear in H, including their original RHS. If inconsistent, reject. Otherwise all possible H occur in the resulting affine family.

For large H families, use an additional branch of only 25 choices per physical B pair. G1(B) says all coefficients T(B_i,B_j,B_l) for three distinct indices are 1. Thus for i!=j,

    T(B_i,B_j,Hv)
      = T(B_i,B_i,B_j)*(Hv)_i + T(B_i,B_j,B_j)*(Hv)_j
        + sum_{l!=i,j} (Hv)_l.

For fixed Z and a choice of the two repeated cubic coefficients in F5, every G4 involving this pair and an A/C singleton is linear in H: the other term is an evaluation of T_W, hence linear by the pullback identity. Each pair has eight such G4 equations. For H systems of rank below 12 enumerate the 25 choices and impose the eight equations, recursively for all six pairs; stop branching once rank>=14 and enumerate every remaining H. Otherwise enumerate directly. Inconsistent branches are discarded by exact F5 elimination, and all choices corresponding to any actual T are included. Stopping early only enlarges the tested H family; it cannot lose a solution.

For every H enumerated, require rank H>=3 and rank of each mapped A,C row=3. Deduplicate by the sixteen base-5 coordinates of H within a fixed quotient case. The deduplication is safe because the final check does not depend on Z. For each distinct H reconstruct physical A,C and form the literal entire G1--G4 linear system in the twenty symmetric ambient cubic coefficients, with no approximations. If the system is consistent the checker prints the actual labels and aborts. It never did. The packed operations are coefficientwise Boolean F5 arithmetic; the full final system uses independent scalar integer elimination.

### 2.4 Exact completed output

All 1,942 canonical cases (1933 of affine Z dimension at most eight, five dimension nine, four dimension eleven) were enumerated. The aggregate output of the final projected/branched checker was

    systems 1942 assignments 208457534 sym 27424323 linear 20052175
    H 40141378 rank3 131564 rank4 5600 unique 43084 exact 0

The rank3 and rank4 counts include duplicate candidates; unique is the total distinct maps tested within their respective quotient cases. Both physical-span possibilities have been explicitly covered. An independent preliminary test using only symmetry and G1(A,C) in H already excluded the nine high-dimensional families; the final branched checker reproduces the complete result and subsumes that diagnostic.

## 3. Two physical basis rows (rank 4,4,r for any r)

This branch uses a different, independently derived Walsh-coordinate enumeration. It does not impose any rank or projective-distinctness condition on the third row C, only the original G equations (which themselves imply nonzero physical C labels).

### 3.1 Literal transformed necessary equations

Let chi_a(i)=(-1)^(a dot i), for a,i in H=F2^2. Set Xhat_a=(1/4) sum_i chi_a(i) X_i, hence X_i=sum_a chi_a(i) Xhat_a by character orthogonality. Since A is a physical basis, its Walsh frame is a basis as well; identify Ahat_a=e_a. Write Bhat_j=b_j, and define symmetric matrices Z_k(x,y)=T(Chat_k,x,y).

The following 56 equations are necessary. Their actual coefficient rows, including RHS, are certified by [WalshRows27.lean](../sims/WalshRows27.lean), rather than inferred from numerical examples. All indices added below are XOR.

    W1: Z_k(e_(k+j), b_j) = 3 if j=k=0, else 0.
    W2: sum_h Z_(k+h)(e_h,b_(j+h)) = 1 if j=k=0, else 0.
    Q:  Z_k(e_(k+j),e_(k+j)) + Z_k(b_j,b_j)
        - Z_k(e_k,e_k) - Z_k(b_0,b_0) = 4 if k=0, else 0 (j!=0).
    R:  Z_k(e_0,e_e)-Z_k(e_u,e_v)
        = chi_k(d)*(Z_(k+e)(b_0,b_e)-Z_(k+e)(b_u,b_v))
        (e!=0, d the unique nonzero index perpendicular to e,
        u,v the other two nonzero indices).

To see why the Lean certificate applies, expand the physical G2/G3 equations in the 64 abstract ordered cross coefficients T(Ahat_a,Bhat_b,Chat_c). Expand G4 with C singleton in the 80 abstract symmetric pair coefficients T(Chat_k,Ahat_u,Ahat_v), T(Chat_k,Bhat_u,Bhat_v), u<=v. The Lean file defines these exact physical rows and the exact Walsh rows; a base-5 witness encodes a linear combination of physical rows producing each target row. All 32 cross and 24 pair row identities are kernel-checked with decide +kernel. The generic dot/scale/sum soundness theorem then proves every physical solution obeys W1,W2,Q,R. The necessary direction suffices; no reverse implication is relied upon to prune. The witness generator walsh_witness27.py is independent integer elimination. The physical replay below also reconstructs each surviving 56-equation system directly and checks its rank.

### 3.2 Complete symmetry and prefix census

A common low-index linear relabeling induces a common permutation pi of nonzero Walsh indices, and independent physical shifts give independent characters on the A and B modes. Restoring the Ahat basis gives the matrix action

    b'_j[i] = chi_i(a)*chi_j(b)* b_(pi(j))[pi(i)],

where the shift indices a,b range freely in H and pi fixes 0 and permutes 1,2,3. There are 6*4*4=96 transformations; every one comes from the legal row relabelings (C receives the XOR shift). The four Walsh columns of B must be linearly independent. Encode each 4-vector by its base-5 digits 1,5,25,125. The first column b0 can be minimized over the 24 row transforms, since the column character has value 1 at 0. There are 69 nonzero orbit representatives. For each b0, the signs of b1,b2 can be minimized independently, and the sign of b3 is the product of those two sign choices. Compare against all row transforms stabilizing b0, stopping a prefix comparison if a required earlier source column is not yet fixed. A full lex-minimum representative always survives every prefix check; no assumption about stabilizer size is used.

Enumerate nonzero b1 independent of b0, b2 outside their plane, then b3 outside the hyperplane of the first three (using exact signed 3x3 minors). W1 and Q for fixed prefix columns contain no later columns, so exact inconsistent prefixes are safely rejected. The echelon pivots already established are immutable and can be restored by a bitmask. For each complete canonical matrix add the remaining W1/Q and all R/W2. Every constraint is affine linear in the 40 Z coefficients. No physical-label sum condition, centered polynomial, pair sum, or injectivity of contraction has been imposed.

All 69 first-column representatives were partitioned into six disjoint half-open b1 ranges [1,105),[105,209),...,[521,625). All 414 jobs finished. Aggregate counts:

    pairs 14577 triples 2809462 final 1191870838
    prefix 1176844824 pass 295 assignments 6104429599

The final count is the number reached after the first two prefix screens and full rank/symmetry normalization, not the total number of invertible 4x4 matrices. The 295 surviving systems have affine dimensions 0:59, 1:123, 2:37, 3:9, 4:8, 6:58, 14:1. The dimension-14 system is exactly the identical-row case.

### 3.3 Identical physical rows: analytic exclusion

If A=B in physical index order, G2 gives T(C0,A_i,A_i)=1 and T(C_d,A_i,A_(i+d))=1 for all d!=0. In G4 with C singleton k=d, the first pair term is 1, so the other pair term T(C0,A_j,A_(j+d))=0 for both pair cosets. Hence T(C0,-,-) is the identity matrix in the physical A basis.

Now in G4 with A singleton k, choose the B-pair coset avoiding k, namely s=1+ell_d(k). Its term is 1 by G1(A), since A=B. The C pair coset is 1+s+ell_d(k)=0, giving T(C0,C_d,A_(k+d))=0 for all k. The identity matrix is nondegenerate, so C_d=0, contrary to G1(C). This excludes the one identical-row system without enumerating its 5^14 contraction assignments.

### 3.4 Independent physical replay of the other 294 systems

For each remaining system, reconstruct the physical A_i,B_i by inverse Walsh transformation. Direct scalar F5 elimination of the literal 16 G2,16 G3,24 G4_C equations in Z reproduces the asserted rank. Enumerate every affine Z assignment (913,974 in total for the 294 cases).

For each Z, symmetry requires Z_i Chat_j=Z_j Chat_i, 24 homogeneous scalar equations in the sixteen unknown Chat-coordinates. If rank 16 they all vanish and violate G1(C). In the remaining systems impose further linear constraints by projecting out the ambient cubic T: write the eight G1(A,B) equations and the 48 G4(A/B singleton) equations as equations in the twenty T coefficients plus the C-pair terms. Every C-pair term has the form T(C_i,C_j,Y_k)=(sum_h chi_i(h) Z_h)(C_j,Y_k), where C_j=sum_h chi_j(h) Chat_h; thus it is linear in Chat once Z is fixed. Exact elimination of the T-only coefficient matrix, carrying the original row-combination vectors, gives necessary affine constraints on Chat. Inconsistent systems are excluded. Any consistent nonzero Chat is to be enumerated and checked against the literal full G1--G4 in T. In the actual replay this last test is never reached: every consistent system forces zero Chat. Aggregate output:

    systems 295 identical 1 assignments 913974 sym 66459
    linear 32056 allzero 879571 C 0 nonzero 0 exact 0

The 879,571 zero-only cases include 847,515 already of symmetry rank 16; the other 34,403 assignments have inconsistent affine constraints. This excludes every physical two-basis configuration, even without any zero-double condition on C.

## 4. Replay and precise verification boundary

From sims/ run:

    python3 rank2_basis27.py /tmp/plane27.txt
    g++ -O3 -std=c++17 rank2_basis27.cpp -o /tmp/plane27
    /tmp/plane27 /tmp/plane27.txt
    python3 rank224_replay27.py
    python3 replay_basis27.py --jobs 4 --lean /path/to/lean
    lean Rank2Basis27.lean

The new combined driver compiles the exact sources, requires every disjoint job to exit successfully, checks the listed aggregate counts and intermediate SHA-256 values, and optionally runs the Lean proofs. The individual full computations and Lean checks have completed locally on 2026-12-10; the clean combined replay is an additional reproduction path. The Python normalizations use integer modular arithmetic; no float, randomized or time-bound rejection is used. SHA-256 of rank-three files: local types e2cc9b639e7ae7cdacace2a612c0c0001d18c6c72cb791f38f4b802eb7b5622f, first census bac3669e1a859e53ce5166f0703da36515b99a80254c5f3c65623bc972738b6f, second 3626365aba3485a06ac27ee2a79181178a03b43780ede79294d9f5ae3b0b4a78, canonical 2b36cf71c06920d17689c5147479b4f891f972acf0e8113596e0b715db8b8040, sorted 130c7910907f116ca39baceb0eea781b50beaba23ba3de219ac0261333493fd9. Sorted Walsh systems SHA-256 5829a0d767aa1d6cef2e7eb7e67e53b3eadf5802932561eb361ab2bd7da719b3.

Exact tested source Git blobs:
- rank334_types27.py e6f90df6eae6b1d71aa85116db928056aee03618 (only output filename parameterized from the initial local generator).
- rank334_canon27.py 197a301731f3c38135e6fad75c6dd4a6f74355d6 (only input/output filenames parameterized).
- rank334_scan27.cpp 05677c7a5a9ed8698a8583cb781c301574009f36.
- rank334_second27.cpp f92b3fd504579bbcc4a71c1684ec5cb9aa15f172.
- rank334_branch27.cpp 548d6bcf34b81601c8fbc85f5ad538f9d0a99055.
- rank224_replay27.py 02b445dc2f4e93267055f555081e50876d2ee615.
- walsh_basis_scan27.cpp 7bbf06014a371dcc771bd1855a3ddaad70a449b4.
- walsh_basis_extend27.cpp bc62166db3c1c349849b1f3bce3aa552f1d82f85.
- walsh_witness27.py 872ddad68057f2fbbe5202b21feaa5164907aa0c.
- replay_basis27.py 181687974bc7d483c339e72d5261d57266c05cdd.
- BasisPullback27.lean a285e2baf31ecd01cd505f7b9497d106920226f1.
- WalshRows27.lean 1d4d7e9d55fe499b523fbc357d60c623665c9c15.

Lean 4.36.0-rc2 kernel-checks pullback_coeff and pair_eval with axioms [propext, Quot.sound], packed_add_correct with no axioms, and walshW_sound and walshQR_sound with [propext, Quot.sound], no sorryAx or native_decide. Together with the four matrix identities from the preceding plane-plus-basis proof, this provides exact formal verification of important algebraic and finite row-transformation bridges. The quotient completeness, normalization, entire compiled enumeration, and original Davenport problem are not yet formalized in Lean. The finite computation and handwritten coverage proof constitute an independent computer-assisted verification of the **physical-basis branch only**, awaiting further review of the new companion itself. No additional original exact value is counted here.
