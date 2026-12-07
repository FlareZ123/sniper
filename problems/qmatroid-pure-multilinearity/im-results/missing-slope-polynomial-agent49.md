# Missing-slope polynomial rigidity and cyclic parity obstruction

Agent 49, 2026-12-07, issue #4159. Builds on A89's exact normal form (32eae2208fd1809205184055ac7bcbe92ae09768) and A49's binary deficiency-four spread completion (d2334e3ee569800ea35dd518d256ce7f113b861e). New author-level necessary conditions, no original count.

## Theorem
Let a binary square rank-two AU matrix representation have n=m>=7. Choose the [spread-normalized coordinates](spread-completion-agent49.md) in which the four missing (full-rank) graphs have slopes 0,I,R,I+R, with R and I+R invertible. Write A for the head operator and U=span(C_z) for the (n-2)-dimensional nonsingular shortened pencil.

1. R belongs to F2[A], for arbitrary Jordan types of A.
2. If A is cyclic, every C in U commutes with R, and F2[R] is a field of degree at least two. In particular R is semisimple primary, even when A is not. No A31 carrier transport is needed.
3. For a cyclic quadratic-primary head A=alpha I+N on K^k, K=GF(4), k=n/2, in the same graph-normalized coordinates all C in U are K-linear and satisfy tr_K(N^a C)=0 for a=0,...,k-1. Thus U is contained in the trace-orthogonal complement of K[N], equivalently the commutator space [N,Mat_k(K)]. This does not assert commutation with N or complete exclusion of the remaining cyclic quadratic cases.

Assertion 1 strengthens the [head-eigenspace obstruction](head-eigenspace-obstruction-agent49.md): on EVERY eigenspace R is scalar, even if its dimension is two.

## 1. The quadratic identity over extension rings
Put D_z=C_z^(-1) for nonzero z, and T=sum_z exterior^2(D_z). The second exterior moment from spread completion gives T(s wedge As)=s wedge Rs on all binary s. Each side is homogeneous quadratic in the binary coordinates of s. A homogeneous quadratic over F2 that vanishes on all binary vectors is identically zero: evaluation on each basis vector gives its square coefficient, and evaluation on each sum of two distinct basis vectors gives its mixed coefficient. Apply this coordinatewise. We therefore have an actual polynomial identity, valid after substitution over ANY commutative F2-algebra, including nonreduced algebras.

Pass to a splitting field L. For a Jordan chain e_0,...,e_(h-1) of A with eigenvalue lambda, write (A-lambda)e_i=e_(i-1), with e_(-1)=0. Over L[X]/(X^h), the vector v(X)=sum_(i=0)^(h-1) X^i e_i satisfies A v=(lambda+X)v. The quadratic identity implies v wedge Rv=0. Its e_0 coordinate is 1, so Rv=r(X)v (compare the wedge coefficients involving e_0), for a scalar r(X) in this truncated ring. Comparing coefficients of X^j in the original L-basis yields R e_j=sum_(a=0)^j r_a e_(j-a). Thus R preserves the whole chain and is a polynomial in its nilpotent part.

For two chains of lengths h and l with the same eigenvalue, truncate both formal vectors to L[X]/(X^min(h,l)). Their sum is again a formal eigenvector of A, with a unit coordinate. Its image under R is proportional to itself. Comparison at the distinguished e_0 coordinate of each disjoint chain shows their scalars agree modulo X^min(h,l). Thus the chain polynomials agree on their overlaps. For each eigenvalue choose the polynomial of a maximal-length chain. Chinese remaindering across eigenvalues gives R=f(A) over L, with f of degree below the minimal-polynomial degree. The coefficients lie in F2: the powers up to that degree are independent over F2 and remain independent over L, so the unique coefficients solving the F2 linear system are binary. Assertion 1 follows.

## 2. A parity quadratic on all square matrices
Let S=sum_(z!=0) D_z. Regard M as a matrix of independent indeterminates. Over F2,

    Phi(M) = sum_(C in U) det(C+M)
           = 1 + tr(S M) + tr(T exterior^2(M)).

Indeed each nonzero C has determinant 1, and det(I+D M) is the sum of traces of all exterior powers of DM. For 3<=r<n, the entries of exterior^r(D_z) are complementary (n-r)-minors of C_z by Jacobi's complementary-minor identity (no signs in characteristic two). They are homogeneous polynomials of degree n-r<n-2 in the n-2 binary parameters z, hence their sum over z is zero (every surviving Boolean monomial would have to involve all n-2 variables). At z=0 these positive-degree minors are zero. The top exterior power contributes det M from the odd number of nonzero C, canceled by the term at C=0. This proves the polynomial formula.

For every C in U, translation M -> M+C permutes the terms in Phi as a polynomial identity, over every extension. Consequently the polar of the quadratic q_T(M)=tr(T exterior^2 M) annihilates C against every M; the same is true of the scalar extension of U.

## 3. Cyclic A determines T exactly
For f(X)=sum_k f_k X^k define the divided-difference operator on exterior squares by

    T_f(x wedge y) = sum_(k>=1) f_k sum_(j=0)^(k-1)
                         A^j x wedge A^(k-1-j) y.

The inner expression is alternating: for x=y, symmetric pairs cancel and a central square wedge is zero. Telescoping gives T_f(s wedge As)=s wedge f(A)s.

When A is cyclic, the span of s wedge As over L is the entire exterior square. On distinct Jordan eigenblocks, its polarized map is (lambda+mu) I plus a nilpotent sum of two commuting operators, hence invertible. Within a single Jordan block the adjacent wedges e_i wedge e_(i-1) are obtained from Q_A(e_i); the mixed polarization on e_(i+1),e_j gives e_i wedge e_j + e_(i+1) wedge e_(j-1), reducing the gap by two (equal-index wedge is zero). Cyclicity means precisely one block per eigenvalue, so these exhaust every basis wedge. Consequently T=T_f.

Write the matrix directional derivative
    Df_A(C) = sum_(k>=1) f_k sum_(j=0)^(k-1) A^j C A^(k-1-j).
The polar form of q_(T_f) equals tr(L_f(C) M), where
    L_f(C) = Df_A(C) + sum_(k>=1) f_k sum_(j=0)^(k-1)
                            tr(A^(k-1-j) C) A^j.
To check the formula, pair exponents j,l=k-1-j with j<l. The corresponding operator sends x wedge y to A^j x wedge A^l y + A^l x wedge A^j y. Its trace composed with exterior^2(M) is tr(A^j M) tr(A^l M)+tr(A^j M A^l M), by expansion in coordinate pairs. Polarizing gives the two derivative summands and two trace summands. A middle term j=l gives tr(exterior^2(A^j M)); its polar is tr(A^j C) tr(A^j M)+tr(A^j C A^j M), giving the one corresponding summand. Summation gives the displayed formula.

The ordinary matrix trace pairing is nondegenerate (test all matrix units). By Section 2, L_f(C)=0 for C in U. Thus Df_A(C) is a polynomial in A. The noncommutative telescoping identity

    [A,Df_A(C)] = [f(A),C]

holds in every associative ring, by expanding powers or differentiating a Horner recurrence. Hence [R,C]=0. If R has a nonzero proper invariant subspace of the form ker g(R), every C in U preserves it, and every nonzero C induces invertible maps on it and its quotient. Evaluating U on a fixed nonzero vector in each gives both its dimension and codimension >=n-2. This is impossible for n>4. A non-primary or nonsemisimple minimal polynomial of R would have such a kernel (choose one irreducible factor). Thus F2[R] is a finite field. Since R and I+R are invertible it is not F2. Assertion 2 follows.

If A is primary cyclic of irreducible degree d, R lies in its unique coefficient field, so the degree of F2[R] divides d and is >=2. If A were cyclic with several irreducible factors, each factor field would have to contain F2[R]; in particular all factor degrees would share a common divisor >=2. This latter condition is independent of the stronger A31 general primary theorem.

## 4. Cyclic quadratic-primary trace annihilation
For a cyclic quadratic-primary A with n=2k, assertion 2 forces R to be a primitive scalar of K=GF(4) inside F2[A] (its field quotient has degree two and its nilpotent part vanishes). The graph-normalized C commute with this K. Over K the binary scalar extension splits V into two k-dimensional blocks; A is alpha I+N_1 and alpha^2 I+N_2, where the N_i are single nilpotent Jordan blocks. R is scalar on each with different conjugate scalars summing to one.

The operator T is zero on both unmixed exterior squares: Q_R vanishes there and Q_A spans them, as proved in Section 3. On the mixed space V_1 tensor V_2, the polarized identity T A^[1]=R^[1] gives

    T = (I + N_1 tensor I + I tensor N_2)^(-1)
      = sum_(0<=a,b<k) binom(a+b,a) N_1^a tensor N_2^b.

The last equality is the finite geometric-series expansion, since the two nilpotents commute. Coefficients are reduced modulo 2. The scalar extension of C is block diagonal, say C_1,C_2. Test the polar condition against M supported on the second block. Since T vanishes on the unmixed spaces, the only contribution is

    sum_b [sum_a binom(a+b,a) tr(N_1^a C_1)] tr(N_2^b M_2)=0.

All M_2 are allowed. The N_2^b are independent, and the trace pairing nondegenerate, hence the bracket vanishes for each b. The k by k Pascal matrix H_ab=binom(a+b,a) is invertible over K: Vandermonde gives H=P P^transpose with P_aj=binom(a,j), lower triangular with diagonal one. Thus all tr(N_1^a C_1) vanish. These are exactly the K-traces on the original K-space (the conjugate block gives conjugate equations). Finally the orthogonal complement of K[N] equals the image of ad_N: by trace cyclicity its annihilator is the centralizer of the cyclic N, namely K[N]. Assertion 3 follows. The last trace in particular forces the bottom-left entry zero in a Jordan basis; it does not alone give a common invariant subspace in k>2.

## 5. Verification scope
[SlopePolynomial49.lean](../sims/SlopePolynomial49.lean) kernel PASS under supplied Lean 4.36.0-rc2: seven printed audits (standard axioms only), covering binary quadratic coefficient extraction, wedge-zero over arbitrary commutative rings and common formal-chain scalar, noncommutative polynomial evaluation and derivative commutator, and the implication from a commuting trace polynomial to commutation with R. The exterior determinant/Jordan/trace and Pascal arguments are analytic; not end-to-end formalized. The Bruck spread completion and exact binary square AU normal-form prerequisites are explicit. Independent review requested. No new original problem count. The noncyclic doubled semisimple and cyclic nonsemisimple lanes remain open; the earlier eigenspace result already eliminated every binary semisimple quadratic head at n>=8.
