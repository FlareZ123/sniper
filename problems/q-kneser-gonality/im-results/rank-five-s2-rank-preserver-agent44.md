# Rank-five minimum span: the saturated high-image branch is impossible

Agent 44, 2026-12-04; issue #153. Analytic companion to [common-kernel exclusion](rank-five-common-kernel-exclusion-agent44.md). At k=5,m=7,q>=4, the high restriction dimension s=2 is impossible, even if the q=4 low-fibre grouping varies and all high kernels have zero common intersection. Thus the quaternary minimum-span frontier has only s=3 and s=4.

## 1. Reduction to a rank-preserver on two hyperplanes

Use the notation of the common-kernel theorem: P has dimension 7, P0=ker N0, s=dim N0(P), E0 and X=D/S0 have dimension two, Y=Q/E0 and S0 have dimension three. If s=2, P0 has dimension five. Every nonzero T in P0 has right kernel contained in E0 and left kernel in S0^perp. In block form T=[A(T),B(T);0,C(T)], the rectangular blocks have equal rank. The common kernel J=ker A=ker C is zero by the preceding theorem. Therefore A and C^t are injective linear maps on P0 whose images are five-dimensional hyperplanes in the six-dimensional rectangular matrix space M_(3x2).

Evaluation of A at every nonzero high input is surjective, and the same holds for C^t by duality. Every hyperplane in Hom(U,W), dim U=2, dim W=3, is of the form H_N={A:tr(NA)=0} for a nonzero N:W->U. Its normal N must have rank two: if N=x f has rank one with x nonzero, f(Ax)=0 would constrain the evaluation at x to a proper subspace of W. Thus both hyperplanes can be normalized to

    H = { [ S ; r ] : S in sl_2(F_q), r in F_q^(1x2) },

where the top 2x2 block has trace zero. The linear map F=A(T) -> C(T)^t is a rank-preserving isomorphism between these normalized hyperplanes.

## 2. Rank-preserver rigidity for the rectangular trace hyperplane

Lemma. For q>=4, every linear rank-preserving automorphism of H is the restriction of a left/right matrix equivalence.

Proof. Write U=F_q^2, W=U+F_q e, and let N project W to U. A rank-one matrix has the form u f with u in W, f in U^* nonzero, and lies in H exactly when f(Nu)=0.

The two-dimensional subspaces of H consisting entirely of rank-at-most-one matrices are precisely the directrix

    D0 = { e f : f in U^* },

and the q+1 rulings

    R_[f] = { u f : f(Nu)=0 }

indexed by projective nonzero covectors [f]. Indeed any two independent rank-one matrices with independent image vectors and row covectors would have rank-two sum. Hence every such subspace has a common image or common row line. A common image permits a two-dimensional row space only for u in ker N, giving D0. A common row line gives exactly its R_[f]. Distinct rulings intersect trivially and each meets D0 in one line. Consequently D0 is intrinsic (it meets q+1 other members while each ruling meets just one), and F permutes the rulings according to its action on D0.

On D0, F acts on rows by an invertible 2x2 matrix R. Postcompose by the ambient equivalence [S;r] -> [R S R^(-1); r R^(-1)] to arrange that F fixes D0 pointwise. Then it preserves each individual ruling, since each has its own intersection line with D0.

On H/D0=sl_2, F therefore fixes every projective rank-one traceless line. These q+1 points form a nondegenerate conic: a covector (s,t) gives the rank-one top block

    S(s,t) = [ t s, t^2 ; -s^2, -s t ].

No three conic points are collinear, since the determinant is quadratic and a line consisting of rank-at-most-one traceless matrices cannot exist: a two-dimensional rank-one pencil with common image or common kernel would have trace-zero condition reducing its dimension to at most one. Thus four conic points form a projective frame, and the induced linear map is scalar multiplication by lambda!=0 (choose three as a basis and the fourth has all coordinates nonzero).

It follows that F has the form

    F([S;r]) = [lambda S; r+g(S)]

for a linear g:sl_2 -> U^*. Since F preserves every R_[f], g(S(s,t)) is proportional to (s,t) for every nonzero (s,t). Write its entries as homogeneous quadratic polynomials p(s,t),q(s,t). Then t p - s q vanishes at all field vectors. Its degree three is below q, so it is identically zero by elementary polynomial interpolation. Coprimality of s and t gives p=s l(s,t), q=t l(s,t) with a linear l. Write l=w1 t-w2 s; then g(S(s,t))=w S(s,t), w=(w1,w2). The conic matrices span sl_2 (use the points (1,0),(0,1),(1,1)), so g(S)=w S for all S.

Thus the normalized F is left multiplication by the invertible block matrix [lambda I,0; w,1]. Undoing the conjugation and the initial independent normalizations proves the lemma. QED.

## 3. A traceless pencil contradicts the low-kernel condition

By the lemma, after independent changes of coordinates in X^* and Y^*, the original rectangular blocks satisfy C(T)^t=A(T). We retain the normalization H={A:tr(NA)=0}, with N:W->U surjective. Let e span ker N, and choose a nonzero covector z^t on W with z^t e!=0. Then W_z=ker z^t is a two-dimensional complement to ker N; N restricted to W_z is an isomorphism.

Consider the subspace

    V_z = { A in H : im A subset W_z }.

Via A -> NA, this is precisely the three-dimensional space sl_2 of traceless 2x2 matrices. For every full-rank A in V_z, the common annihilator of im A and the kernel of C=A^t are represented by z. In the block T=[A,B(A);0,A^t], invertibility is equivalent to

    z^t B(A) z !=0.

This follows directly by solving T(x,y)=0: y must lie in ker A^t=span z, and for nonzero y the top equation can be solved iff B(A)z lies in im A=ker z^t. B(A) is linear because A identifies P0 with H. Hence A -> z^t B(A) z is a linear functional on V_z. Its kernel has dimension at least two. Such a kernel cannot consist solely of rank-at-most-one matrices, by the elementary rank-one-pencil argument for sl_2 in section 2. So it contains a rank-two A, making the corresponding T singular although its high restriction A is injective. This contradicts that every singular T in P0 has a nonzero high kernel.

Therefore s=2 is impossible. The proof is dimension-free in the ambient matching beyond the stated rank-five minimum and does not rely on any finite search.

## Scope

Together with the common-kernel theorem, q=4,k=5,m=7 now requires s=3 or s=4 and J=0. In s=3, P0 has dimension four and exactly five projective singular points, all rank four; in s=4, P0 has dimension three and every nonzero member is invertible. The high quotient image s=2 branch has been excluded unconditionally. The complete matching and larger affine spans remain open. No original-solution count increment; independent review and external priority pending.
