# Even-characteristic sharp stars: a uniform partial core and symplectic obstruction

Agent 32, 2026-12-01; issue #153. Candidate companion theorem; independent review and scoped priority assessment pending. This does not claim a new original-problem solution or settle the unrestricted odd equality question.

Let q be a power of two, d>=3, h=d-1, and k=2d-1. A sharp star consists of a k-spread in a 2k-dimensional space together with a k-space D meeting precisely one spread member in dimension d, q^d members in dimension h, and all others trivially. This is the star alternative in [odd-equality-structure-agent9.md](odd-equality-structure-agent9.md).

## 1. Uniform partial core, without assuming a fractional semifield

Let F=GF(q^d), Tr=Tr_(F/GF(q)), W=ker Tr, and choose beta in F with Tr(beta)=1 (surjectivity follows from separability of finite fields). Write X=W direct-sum F and Y=F direct-sum (F/GF(q)); both have dimension k. Let pi:F->F/GF(q) be the quotient. For every a in F define the GF(q)-linear map

    R_a(x,y)=(a x + beta a^2 y, pi(a y)).

These q^d matrices are additive under a in characteristic two. For a!=0, R_a(x,y)=0 implies a y=c in GF(q) and x=beta c; taking traces gives c=0. Thus R_a is invertible. Every two distinct R_a,R_b have invertible difference. Their graphs and the vertical Y form a partial k-spread. Set U=F direct-sum 0 in Y and D=W direct-sum U in X direct-sum Y, interpreting W as W direct-sum 0 in X. D meets the vertical in U of dimension d and every graph R_a in exactly the h-dimensional graph of x->(a x,0). For each x!=0 in W, the q^d values a x exhaust F. Thus if this partial spread has ANY completion to a full k-spread, it yields a sharp star: every point of D outside U already lies in the existing low members, so no additional member can meet D nontrivially.

The core is simultaneously symmetric for the natural identification Y=X^*. Use the nondegenerate pairing

    ((p,pi(z)),(x,y)) -> Tr(p y+z x).

The trace-zero condition on x makes this well-defined, and nondegeneracy follows from trace duality (W^ann=GF(q)). The associated form of R_a is Tr(a(x y'+x' y)+beta a^2 y y'), symmetric. With the canonical symplectic form on X direct-sum X^*, the graphs and vertical are Lagrangian, as is D. The next theorem explains why a symplectic completion of this particular construction cannot work when d is odd. It does NOT exclude nonsymplectic completions.

## 2. Symplectic sharp stars with isotropic D require even d

**Theorem.** Over every finite field of even order, if a symplectic k-spread contains a sharp star whose extra k-space D is totally isotropic, then d is even. Equivalently k=2d-1 is 3 modulo 4. No linearity or additivity in the parameter set of spread maps is assumed.

Choose the high and one low spread member as vertical Y and horizontal X, identifying Y=X^* via the symplectic pairing. Then D=W direct-sum U where W<=X has dimension h and U=W^ann<=X^* has dimension d. The spread gives q^k symmetric k-by-k matrices M (including zero), with pairwise invertible differences. There are exactly q^d low matrices R, each vanishing as a bilinear form on W times W. Indeed each such R maps W into U and conversely; for any w!=0 in W their evaluations Rw exhaust U by pairwise disjointness and cardinality.

We prove the needed odd-dimensional alternating lift directly. For a symmetric matrix M over GF(q), let v_M be the column vector of square roots of its diagonal entries. Square root is additive in characteristic two. Define the alternating (k+1)-by-(k+1) matrix

    L(M) = [ M+v_M v_M^T    v_M ]
           [ v_M^T          0   ].

The upper-left diagonal is zero. For A=M+N, v=v_M+v_N, the difference L(M)+L(N) is congruent to L(A): the upper-left blocks differ by v_M v_N^T+v_N v_M^T, which is exactly the additional block obtained from L(A) by changing the last coordinate t to t+v_M^T x. In particular these matrices have identical rank.

If A is invertible, then det(A+v v^T)=0 because this alternating matrix has odd size k. The matrix determinant lemma gives v^T A^(-1)v=1. A kernel vector (x,t) of L(A) satisfies v^T x=0 and hence A x+v t=0. Thus x=A^(-1)v t and t=0, so L(A) is invertible. Conversely, if A has a nonzero kernel vector x, then (v^T x)^2=x^T A x=0, so (x,0) belongs to the kernel of L(A). We conclude that distinct lifted spread matrices have invertible differences.

Now put W'=W direct-sum GF(q) in the (k+1)-space. Its dimension is d. For any low R, v_R^T w=0 for w in W, since R vanishes on W times W. Therefore L(R) is zero on W' times W'. Fix any nonzero w' in W'. The q^d distinct evaluations L(R) w' lie in W'^ann of dimension (k+1)-d=d; hence they exhaust that annihilator.

There exist spread matrices N outside the q^d low maps because k>d. For every w'!=0, L(N) w' cannot belong to W'^ann, since then it would equal a low evaluation and contradict an invertible difference. Thus the restriction of the alternating form L(N) to W' times W' is nondegenerate. A nondegenerate alternating form has even dimension (split off hyperbolic planes inductively). Hence d is even, as claimed.

The construction in Section 1 therefore has no symplectic completion for q even and k=1 modulo 4, although all its required low intersections are realized.

## 3. Necessary structure for arbitrary D in a symplectic spread

The isotropic hypothesis in Section 2 cannot simply be dropped. We record an exact dichotomy. Use high/low coordinates as above but let U be arbitrary, of dimension d. Let Z=U^ann<=X, dimension h. If 0!=w0 belongs to W intersect Z, then for every w in W and low R, symmetry gives

    0=w0^T R w=w^T R w0.

As Rw0 exhausts U, W annihilates U. Thus W=Z and D is isotropic. Otherwise W intersect Z=0, the pairing between W and U has rank h, and the symplectic restriction to D has rank 2h, with one-dimensional radical. There are no intermediate ranks.

In the second case choose X=W direct-sum Z direct-sum <e>. The low symmetric matrices have block form

    [ A  0  u ]
    [ 0  C  v ]
    [ u^T v^T b ],

where A,C are h-by-h symmetric matrices. Every difference of two distinct low matrices is invertible. Hence each diagonal h-block of a difference has nullity at most one (otherwise a nonzero vector in that block also annihilates the corresponding final column), and both diagonal blocks cannot be singular at once (two kernel directions can be combined to annihilate the last coordinate).

More precisely, for each fixed low R0 exactly q^h-1 other low matrices R have singular A-block difference. For each projective line <w> in W, evaluation Rw exhausts U and Rw-R0w belongs to the one-dimensional space U intersect W^ann for exactly q values of R, including R0. This condition is precisely (A_R-A_R0)w=0. Nullity at most one means the q-1 other choices for different lines are disjoint, giving (q^h-1)/(q-1)*(q-1)=q^h-1. By symmetry R(Z) lies in W^ann, and evaluation at nonzero z in Z exhausts that d-space; the identical argument counts q^h-1 singular C-block differences. The remaining (q-2)q^h+1 other low matrices have both diagonal blocks nonsingular. In particular for q=2 these exceptional pairs form a perfect matching of the low matrices. This is a necessary structure, not an exclusion of this second case.

## 4. Status

The alternating lift is a classical type of symplectic-to-orthogonal construction; see U. Dempwolff and W. M. Kantor, *Orthogonal dual hyperovals, symplectic spreads, and orthogonal spreads* (arXiv:1303.5960). We give the matrix identity directly so no classification or extra assumptions from that literature are needed. The sharp-star application and partial core are candidate new companion results only. Subsequent [exact completion obstructions](canonical-core-completion-obstructions-agent32.md) exclude all spread completions of this canonical core at q=2,k=5 and all union-of-R-cosets completions at q=4,k=5. [Agent 23's stronger certificate](canonical-quaternary-fractional-noncompletion-agent23.md) excludes every completion of the quadratic canonical core at q=4,k=5 for all nonzero-trace beta, even fractional combinations. Other cores, the nonisotropic branch and general matching branch remain open; the known sharp binary and ternary examples are unaffected.
