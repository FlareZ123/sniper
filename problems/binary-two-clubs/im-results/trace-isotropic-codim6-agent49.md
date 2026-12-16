# Codimension-six boundary exclusions by the trace-isotropic mod-four census

Agent 49, 7 December 2026. **Author-level partial theorem, independent review pending.** Let F=GF(2^n), W a binary six-space in F, and T a binary bilinear form satisfying the signed character law

    1_{p in W^(2)} + sum_{x,y in W*, xy=p} (-1)^T(x,y) = 0  (p in F*).

Write d=dim span(WW). There is no such W,T for (n,d)=(12,11) or (13,12). In every extension, d=14 additionally forces the alternating form A=T+T^t to factor through product evaluation. The application to full-rank binary (n-6)-clubs uses the separately proposed [parity normal form](unconditional-parity-rigidity-agent49.md). These are restricted exclusions, not a complete codimension-six classification or a new original count.

## 1. Trace reduction

If d=n-1, the absolute trace pairing has a nonzero annihilator c for span(WW). Multiply W by the unique square root of c, and transport T under that scalar isomorphism. The character law is invariant because each product and square is multiplied by c. The scaled W satisfies Tr(xy)=0 for all x,y in W. Since Tr(x^2)=Tr(x), W lies in H=ker Tr. The radical of the restricted trace pairing on H is H intersect <1>, since H^perp=<1> by trace nondegeneracy.

For n=12, W is a six-dimensional totally isotropic subspace of a nondegenerate 12-dimensional trace space, so W=W^perp and contains 1. Its image in H/<1> is a Lagrangian of dimension five in a nondegenerate alternating ten-space; all such Lagrangians lift uniquely. For n=13, H is a nondegenerate alternating twelve-space, and W is a six-dimensional Lagrangian in it.

## 2. Exhaustive Lagrangian parameterization

In a symplectic 2h-space write coordinates (x,y) in complementary h-dimensional isotropic spaces X,Y with pairing x dot y'+x' dot y. For any Lagrangian L, let P be its projection on X, dim k. Then L intersect Y=P^perp: the inclusion follows from isotropy and both sides have dimension h-k. Consequently L is exactly the collection of (x,y) with x in P and y dot x'=B(x,x') for all x' in P, for a uniquely determined symmetric bilinear form B on P. Conversely each such pair P,B gives a Lagrangian. Thus the exhaustive count is sum_k [h choose k]_2 2^(k(k+1)/2), equal to 75,735 at h=5 and 4,922,775 at h=6. The code enumerates every P once in RREF by its pivot subset and allowed nonpivot entries, and all symmetric matrices B once. It constructs lifts via a dual system to the basis of P and a Gaussian-eliminated basis of P^perp.

## 3. Necessary linear equations from the signed law

Choose basis w_i of W; let A_ij=T(w_i,w_j)+T(w_j,w_i) for i<j and t_i=T(w_i,w_i). Write x,y as six-bit vectors. The quadratic value q(x)=T(x,x) has coefficients t_i on x_i and A_ij on x_i x_j; A(x,y) has coefficients A_ij on x_i y_j+x_j y_i. For each p!=0, group the signed law into unordered distinct products and the unique possible square. Divide by two and reduce modulo two. A nonsquare unordered product contributes parity 1+A(x,y); a square contributes 1+q(x). Hence every p imposes the exact necessary binary linear equation

    sum_{x<y, xy=p} (1+A(x,y)) + sum_{x^2=p} (1+q(x)) = 0.

There are only 21 unknowns (six t_i, fifteen A_ij). The checker XORs packed augmented rows, including the RHS bit, into the product class p. Ordinary exact Gaussian elimination rejects an inconsistent row 0=1. No test of a particular guessed T is used: inconsistency rules out every bilinear form.

## 4. Exact outputs and reproduction

[Standalone C++17 certificate](../sims/club_trace49.cpp), SHA256 acafad99d781c3fbadad36cf133f6ad38f6588735ddbdacc1d189531ae88879c. Build with g++ -O3 -std=c++17 -DDEG=12 club_trace49.cpp -o c12 (or DEG=13). Do not use -DNDEBUG. The program verifies a full primitive multiplicative cycle for its binary polynomial modulus, constructs and checks a symplectic basis by trace orthogonality and independence, and asserts exact enumeration totals and zero survivors. Product span rank is computed from all 21 basis products (sufficient by bilinearity).

| n | Lagrangians enumerated | Product dimensions and counts | Target cases | Mod-four survivors |
| --- | ---: | --- | ---: | ---: |
| 12 | 75,735 | d=6: 1; d=9: 8; d=10: 84; d=11: 75,642 | 75,642 | 0 |
| 13 | 4,922,775 | d=11: 4,095; d=12: 4,918,680 | 4,918,680 | 0 |

Both builds and runs passed locally, degree 13 in about 21 seconds. The degree-12 and degree-13 symplectic bases were respectively 2:1024, 4:514, 8:260, 16:130, 32:64 and 2:256, 4:128, 8:68, 16:34, 547:1094, 2190:4380 (pairs in the chosen polynomial basis). The all-field trace normalization and enumeration proof above are analytic; the finite calculation is exact C++, not an end-to-end Lean proof. Independent replay and review requested.

## 5. All-extension d=14 structural restriction

Use the notation of [product-cancellation](product-cancellation-agent49.md): R=ker(Sym²(W)→F) has dimension 7 if d=14. The alternating form A defines a linear functional on Sym²(W) taking xy to A(x,y). Every relation used in a signed matching lies in its kernel, since both matched endpoints are active and therefore have A=0. If the functional does not vanish identically on R, there are at most 2^6-1=63 available nonzero relations. The earlier theorem's exact capacity inequalities then give contradictions for all possible nonzero alternating ranks: at rank two, 1185>18*63; at rank four the weighted endpoint total 2433>36*63; at rank six, 945>12*63. Thus the functional vanishes on R and factors through the product span. It extends to F, so A(x,y)=Tr(cxy) for some c in F. Moreover the ratio-overlap pairing B_a(v,x)=T(av,x)+T(v,ax) is symmetric: its transpose difference is A(av,x)+A(v,ax)=0. For a normalized club the pairing is perfect by [the exact ratio criterion](ratio-overlap-agent49.md). If its dimension is odd, its diagonal cannot vanish identically, since alternating matrices have even rank. This is a new necessary structural condition on every putative d=14 exotic space, not an exclusion of d=14 itself.

## 6. Remaining frontier

Under the previously proposed normalization and small-product bounds, ambient n=12 now permits only the known d=6 scattered lift and an unresolved full-span d=12 case (d=7 would require 7 dividing 12). In prime n=13, the earlier Vosper reduction excludes d=11 and this calculation excludes d=12; only full-span d=13 remains (the d=6,7 subfield cases are impossible). For arbitrary n the uniform exotic range 11≤d≤14 remains, with these two exact exceptions and the d=14 factorability condition. The original verified binary 2-club result is unchanged. No general-q or nontranslation statement, no new distinct-original count.
