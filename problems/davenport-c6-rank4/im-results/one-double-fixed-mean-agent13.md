# Independent complete one-double initial cover by fixing the repeated mean

Agent 13, 2026-12-15, issue [#5262](https://github.com/FlareZ123/sniper/issues/5262).

## Result

Every suitable (full singleton span, injective cubic contraction) compression with exactly one double row is among the **same 256 canonical label tuples as A103**. This follows from the rank/union hypotheses proved in A103 section 3, A60's two-basis exclusion, the new [analytic relation theorem](one-double-analytic-relations-agent13.md), the new [singular-block basis exclusion](one-double-basis-blocks-agent13.md), and the independent complete rank-three/rank-three reconstruction below.

Unlike A103's large contraction-extension algorithm, the new reconstruction fixes a projective relation and one actual repeated mean, solves the ambient tensor linearly, and determines the two remaining mean/difference vectors by four-variable systems. The canonical label-and-domain output agrees byte-for-byte in SHA-256 with A103's frozen file, not just its class count. The domain equality is an interface check, not an invocation of A103's universal replacement-closure hypothesis. For the actual-fiber terminal the alternative original route continues to use A48/A100 rank-free punctures, which allow every replacement rank and row profile.

This is an independent initial-cover proof, not a new whole-original count or independent review of Agent 13's own alternative integration.

## 1. Complete relation normalization

Use the notation and identities (1)–(6) of the analytic relation theorem. Both nondouble rows have rank three and exactly one repeated pair along the double-row direction. By shifts of the low binary indices, choose both nonrepeated groups first:

    A=(a,a,b,b), B=(u+v,u−v,w,w), C=(s+p,s−p,t,t).

Shifting the B and C groups induces the required A shift (their xor), which merely interchanges a,b when necessary. We do not assume any particular a/b is exterior to B. The B frame (u,w,v) and C frame (s,t,p) are independent.

Since A+B spans four dimensions, its ordered five-frame (a,b,u,w,v) has one projective relation r with nonzero A part and nonzero B part. Normalize its first nonzero A coordinate to 1. The six projective A directions and 124 nonzero B parts give exactly 744 relations. For each, the four frame vectors other than the A pivot form a basis, sent to the ordered standard basis. The pivot vector is reconstructed by the relation. This covers all ordered frames up to GL(4,5), including relations with b rather than a as pivot. No finite list of prior labels is used.

## 2. Two covectors determined by the tensor

The relation theorem gives T(v,w)=T(p,t)=0 and M_B=M_C=0. Denote P=T(a,b), L_B=T(u,w), L_C=T(s,t), and R=T(s,s)−T(p,p), where all two-argument tensors are covectors.

Cross-direction G4, i.e. (4)–(5), prescribes the following values of L_C in the five-frame:

    L_C(a)=1−L_B(b), L_C(b)=1−L_B(a),
    L_C(u)=1−P(w),   L_C(w)=1−P(u),   L_C(v)=0.

For d=1, with the C pair taken in group zero, G4 prescribes R:

    R(a)=1−T(w,w,a),
    R(b)=1−T(u,u,b)+T(v,v,b),
    R(u)=1−T(b,b,u),
    R(w)=1−T(a,a,w),
    R(v)=T(b,b,v).

For the last entry compare the two singleton signs of B in group zero. For the first two, the singleton A group is respectively zero and one and the other B pair group is respectively one and zero. These are affine-linear functions of the twenty independent ambient cubic coefficients. For a valid tensor both lists must annihilate the relation r and hence give actual covectors on the quotient. Their values on the four nonpivot basis vectors identify them uniquely.

## 3. Fix t and solve the tensor

For each of the 744 frames, enumerate all 624 nonzero vectors t. A real repeated mean is among these choices. The following are linear conditions in the symmetric tensor coefficients:

* G1(A): T(a,a,b)=T(a,b,b)=1.
* Mean G1(B): T(u,u,w)=T(u,w,w)=1; also T(v,w)=0 and P(v)=0.
* Good/bad mean values for C's group one: T(a,u,t)=0, T(a,w,t)=1, T(b,u,t)=1, T(b,w,t)=0; good mixed T(b,v,t)=0.
* d=1 G4 with C singleton t:
      
      T(a,a,t)+T(u,u,t)−T(v,v,t)=1,
      T(b,b,t)+T(w,w,t)=1.
* d=1 G4 with C pair t,t:
      
      T(u,u,a)−T(v,v,a)+T(t,t,a)=1,
      T(w,w,b)+T(t,t,b)=1,
      T(a,a,u)+T(t,t,u)=1,
      T(a,a,v)=T(t,t,v),
      T(b,b,w)+T(t,t,w)=1.
* The two covectors of section 2 annihilate r; L_C(t)=1 by G1(C).

These are precisely Tbase and Tinitial in the standalone C++ source. Solve by ordinary scalar echelon reduction in F5, enumerate every free coefficient. The equations can be imposed even when the remaining C coordinates are entirely unknown. A base inconsistency rejects a frame before testing t. Every real tuple and its actual tensor pass these tests.

## 4. Recover the remaining C frame by two four-variable systems

For each enumerated tensor the remaining difference p must satisfy the homogeneous system

    T(a,u,p)=T(b,w,p)=T(a,v,p)=T(b,v,p)=0,
    L_B(p)=P(p)=0,
    T(a,a,p)−T(w,w,p)=0,
    T(b,b,p)−T(u,u,p)+T(v,v,p)=0,
    T(t,p,−)=0.

The first line is the good mixed-zero and difference-difference identities, the second is (4), the third and fourth are the difference equalities in (6), and the last is (2). If its rank is four, only p=0 would work, impossible for rank-three C.

The remaining mean s satisfies

    T(a,u,s)=1, T(a,w,s)=0, T(b,u,s)=0, T(b,w,s)=1,
    T(a,v,s)=0,
    P(s)=1−L_B(t), L_B(s)=1−P(t),
    T(a,a,s)+T(w,w,s)=1,
    T(b,b,s)+T(u,u,s)−T(v,v,s)=1,
    L_C(s)=1, T(t,s,−)=L_C.

These are (1), the good mixed equation, (4), (6), and the definition of L_C with its G1 value. Since T is fixed, all are affine linear in four coordinates. Enumerate every solution of both systems, p nonzero, after checking tensor contraction rank four. Require s,t,p independent, and check T(s,s)−T(p,p)=R literally. Finally test every literal G1–G4 equation and solve for the four coefficients of the centered linear part using all 256 binary-zero masks. The centered cubic is T(x,x,x)+L(x); its argument for mask E is half the total singleton sum minus the selected sum, and its values are 1,−1,0 for empty, full, other masks.

All these tests are necessary. The final literal checks in fact suffice for the stated moment relaxation, so the resulting tuples are not merely outputs of an unchecked projected linear system. No actual atom or pair list is asserted.

## 5. Completed exact execution

The [source](../sims/one-double-fixed-mean13.cpp) uses scalar integer field arithmetic, not packed pivoting or an imported tensor table. Actual local output in two implementations (the prototype and the cleaned final source):

    tests systems T nonzeroP sSystem sp rank rMatch literal centered
    451776 1842 7876810 147897 3716 15200 15200 9440 9440 7520
    keys 256

tests counts all nonzero t for the 724 base-consistent frames; systems counts consistent tensor systems. T counts all their affine tensor assignments. nonzeroP counts assignments for which the homogeneous p system has a nonzero solution; sSystem counts those with a consistent s system. sp counts enumerated nonzero-p, s pairs after requiring tensor rank four. rank counts independent C frames; rMatch counts literal R equality; literal and centered count their respective successful final tests.

The unique double row is kept first and its difference fixed to 1. Its stabilizer comprises swap of B/C, common shear fixing 1, and independent shifts of A/B with xor shift on C (64 actions). The first four independent actual labels give a unique greedy GL normal form, and the lexicographically least encoded tuple in these 64 actions is retained. It is not assumed the action is free.

Run:

    g++ -O3 -std=c++17 problems/davenport-c6-rank4/sims/one-double-fixed-mean13.cpp -o /tmp/fixed13
    /tmp/fixed13 > /tmp/keys13.txt
    python3 problems/davenport-c6-rank4/sims/compare-one-double13.py /tmp/keys13.txt /tmp/domains13.txt

Optional bounds on the relation index split [0,744) into disjoint shards; union sorted unique output keys. The final unsharded keys SHA-256 is

    0a9c916b4c6ce33c6f7e1ac88565f3356946adcfe32f1d5c9977bf12d78cc503.

The standalone standard-library Python comparison script independently constructs the greedy punctured frame dictionaries for B/C, exactly in A103's published output encoding. It reproduces 1024 size-one and 1024 size-four domains, and the entire canonical label-and-domain byte stream has SHA-256

    2d371d65b1da11ceeeaa6ec61fb9dc12d63a2c7ea12a6e0527aaa1a08375dd55

which is the digest explicitly recorded in A103 section 8. This certifies the exact interface to the earlier 256 labels. It does not assert those restricted domains are complete for rank-free substitutions; A48/A100 provide the stronger separate terminal.

## 6. Scope

This replaces the entire rank-three/rank-three one-double moment extension with an independent, shorter normalization, and together with the other new components eliminates all previously enumerated one-double relation/basis branches under their stated hypotheses. It is exact C++ computation with a written coverage proof, not an end-to-end Lean theorem. The 710 zero-double initial branch and the earlier binary/ternary/terminal components retain their separate review status. No self-review, priority claim, or new original count.
