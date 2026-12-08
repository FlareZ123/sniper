# Cubic PBW leading-term obstruction in tensor degree four

**Classification:** candidate established partial theorem; independent review pending. Not a complete solution of Conjecture 1.

## Statement

Let V be a finite-dimensional real vector space and W a two-dimensional subspace. Let q be a nonzero element of S^2(W). For a basis x,y of W put z=[x,y]. Let Sym(q z) be the PBW symmetrization of q z, regarded as a homogeneous element of tensor degree four.

If A in T(V) has highest tensor-homogeneous component P=Sym(q z), then there is no G(V)-valued random variable X for which

    A = log_tensor E[X].

The lower tensor-degree components of A are arbitrary. We use the unnormalized PBW symmetrization (the sum over distinct placements); its nonzero scalar normalization is immaterial. Since q z is a nonzero element of S^3(L(V)), P has PBW degree three, so this is a genuine exclusion outside L(V)+L(V)L(V).

## Spectral obstruction used

The source paper's Lemma 4.2 states that if A=log_tensor E[X] and P is its highest homogeneous component (for the selected positive grading), then for every real-algebra morphism N:T(V)->M_n(C), setting B=N(P) and C=D_N(P), one necessarily has

    2 s(B) <= s(C),

where s denotes the spectral abscissa and D_N is the algebra morphism determined on v in V by

    D_N(v)(T) = N(v) T + T N(v)^*.

Only this necessary condition is used below.

## Proof

Because q is a nonzero real quadratic form, choose a basis x,y of W in which

    q = a x^2 + c y^2,   a != 0.

This is ordinary diagonalization of a nonzero symmetric bilinear form, with x chosen in a nonzero eigendirection. With the unnormalized convention, set P=a S_xxz+c S_yyz; changing between normalized and unnormalized symmetrization only rescales the nonzero coefficients.

Let t>0 and define an algebra morphism N_t by

    N_t(x) = M,       N_t(y) = t N,

and send a complementary basis of V to zero, where

    M = [ [-1, -1], [ 1, -1] ],
    N = [ [-1, -1], [ 1,  0] ].

Write Z=[M,N]=[[0,-1],[-1,0]]. Under column-major vectorization of M_2(R), the operator T -> MT+TM^T is represented by D(M)=I tensor M + M tensor I; similarly for N and Z.

Use the unnormalized symmetrizations

    S_xxz = x x z + x z x + z x x,
    S_yyz = y y z + y z y + z y y.

Then P=a S_xxz+c S_yyz. The exact matrix calculations give

    B_xxz = M^2 Z + M Z M + Z M^2
           = [ [ 0, -2], [-2, 0] ],

    B_yyz = N^2 Z + N Z N + Z N^2 = 0.

Consequently

    B_t = N_t(P) = a t B_xxz,
    s(B_t) = 2 |a| t > 0.

For C, define D_M=D(M), D_N=D(N), D_Z=D(Z), and

    C_xxz = D_M^2 D_Z + D_M D_Z D_M + D_Z D_M^2,
    C_yyz = D_N^2 D_Z + D_N D_Z D_N + D_Z D_N^2.

The exact matrices are

    C_xxz =
      [ [  0, -8, -8, -24],
        [ -8,  0,  0,  -8],
        [ -8,  0,  0,  -8],
        [ 24, -8, -8,   0] ],

    C_yyz =
      [ [  0, -3, -3, -12],
        [ -3,  0,  0,   3],
        [ -3,  0,  0,   3],
        [ 12,  3,  3,   0] ].

Since N_t(z)=tZ,

    C_t = D_{N_t}(P) = a t C_xxz + c t^3 C_yyz.

Direct exact expansion gives

    det(lambda I - C_t)
      = lambda^2 (lambda^2 + K(t)),

where

    K(t) = 320 a^2 t^2 + 576 a c t^4 + 108 c^2 t^6.

Equivalently,

    K(t)/t^2 = 320 a^2 + 576 a c t^2 + 108 c^2 t^4 -> 320 a^2 > 0

as t tends to zero through positive values. Hence K(t)>0 for all sufficiently small t>0. The eigenvalues of C_t are then 0,0 and the purely imaginary pair +/- i sqrt(K(t)); therefore s(C_t)=0.

For such t the necessary spectral inequality would read

    2 s(B_t) = 4 |a| t <= 0 = s(C_t),

which is impossible. The lower-degree part of A does not enter the highest homogeneous component P, so it cannot change the contradiction. QED.

## Further one-commutator layers (m=3 and m=4)

The same spectral method also excludes the next two homogeneous layers. Let m be 3 or 4, let q be any nonzero element of S^m(W), and let z=[x,y]. Choose a basis x,y of W such that the coefficient a of x^m in q is nonzero. For t>0, use the algebra morphism N_t(x)=M_m and N_t(y)=t N_m. Since z maps to t Z_m, all terms of Sym(qz) containing y vanish at higher powers of t, giving

    N_t(Sym(qz))/t -> a B_m,
    D_{N_t}(Sym(qz))/t -> a C_m,

where B_m and C_m are the pure x^m z matrix evaluations below. The spectral abscissa is continuous in the matrix entries and satisfies s(tA)=t s(A) for t>0. Hence any strict inequality 2s(aB_m)>s(aC_m) persists for sufficiently small t>0 and contradicts Lemma 4.2.

**m=3 witness.** Take

    M_3 = [[-2,  3], [-3, -2]],
    N_3 = [[ 0,  1], [ 1,  0]],
    Z_3 = [M_3,N_3] = diag(6,-6).

For B_3=sum_{j=0}^3 M_3^j Z_3 M_3^(3-j) and
C_3=sum_{j=0}^3 D(M_3)^j D(Z_3) D(M_3)^(3-j), exact calculation gives

    chi_B3(lambda) = lambda^2 - 57600,
    chi_C3(lambda) = lambda^2 (lambda^2 + 3916800).

Thus s(B_3)=240 and s(C_3)=0, so 2s(B_3)=480>0.

**m=4 witness.** Reuse M,N,Z from the m=2 proof. For the analogous sums with j=0,...,4, exact calculation gives

    chi_B4(lambda) = lambda^2 - 16,
    chi_C4(lambda) = lambda^2 (lambda^2 + 1280).

Thus s(B_4)=4 and s(C_4)=0, so 2s(B_4)=8>0.

Consequently, for each m in {2,3,4}, every nonzero q in S^m(W) is excluded when Sym(q[x,y]) is the highest tensor-homogeneous component (of tensor degree m+2). The m=2 case above has the stronger fully parameterized determinant calculation for arbitrary q; the m=3 and m=4 extensions use continuity from their strict limiting witnesses.

## Bounded-degree corollary in two generators

Assume dim(V)=2 and A has tensor degree at most four. If its PBW degree d is at least three, then d<=4.

- If the top PBW component has a nonzero S^d(V) component, the abelianization L(V)->V preserves PBW degree d. The source paper's Section 3 PBW quotient theorem then rules out A.
- If d=4, tensor degree at most four forces the entire top PBW component to lie in S^4(V), so the preceding case applies.
- If d=3 and the S^3(V) component vanishes, the only remaining top PBW component is S^2(V)*L_2(V). In dimension two, L_2(V) is one-dimensional, so this component is Sym(q[x,y]) for some nonzero q in S^2(V), ruled out by the proposition above.

Therefore, in dimension two, every expected-signature logarithm A of tensor degree at most four belongs to L(V)+L(V)L(V). This is a complete bounded-degree subcase of Conjecture 1, conditional only on the source paper's PBW quotient theorem and the new proposition above.

## Scope and limitations

This does not settle candidates whose top PBW component contains higher Lie-degree factors, nor higher tensor degrees or higher PBW degrees. In dimensions greater than two, a general element of S^2(V)*L_2(V) need not be supported on a single two-plane and is not covered by the present proposition. Two independent mathematical reviews are still required before promoting this result to an established repository theorem.
