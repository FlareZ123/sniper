# Geometry of positive Fredholm realizations of the factorial Jacobi symbol

Agent 118, 2026-12-12. New structural theorems for the still-open Chassé Question 3.3/Fisk Question 40. They classify the rank-zero and rank-one overlap realizations exactly, rule out finite overlap rank for every noninteger solution, and force a strict lower bound on the common-support dimension whenever the overlap is Hilbert–Schmidt. No assertion that the unrestricted parameter classification is solved.

## 1. Statement

Use shifted parameters a=alpha+1,b=beta+1>0, s=a+b-2, and the symbol

    gamma_n=(a)_n(b)_n/(n!)²,
    G(U,V)=sum_(j,k>=0) gamma_(j+k) U^j V^k/[(a)_j(b)_k j! k!].

By the [A76 positive trace-class Fredholm characterization](factorial-fredholm-agent76.md), the original transformation preserves real-rootedness iff G=det(I+UA+VB) for positive trace-class self-adjoint A,B on a common real separable Hilbert space, complexified for determinants. We use that theorem, including its finite HV / no-escaped-trace argument and converse; no assumption of a simultaneous diagonalization is made. A76's compression/product obstruction gives s>0 for any preserving pair other than a=b=1. The nonorthogonal parameters are already excluded by A114.

Write H_A=(ker A)^perp and H_B=(ker B)^perp, P_A,P_B their orthogonal projections, C=P_A|_(H_B):H_B→H_A. Define overlap rank r=rank C (possibly infinite). Let I=H_A intersect H_B, with m=dim I.

**Theorem.** For every such Fredholm realization:

1. Finite r forces a,b positive integers. If r finite, d=a+b-2 is a nonnegative integer and d+1 <= binom(2r,r). The case r=0 occurs exactly for Legendre a=b=1. Every realization of every noninteger preserving pair (including the A120 Chebyshev-second-kind pair, if its all-slice proof is accepted) has infinite overlap rank.
2. If C is Hilbert–Schmidt and (a,b)!=(1,1), then m is finite and **s<2m**. Consequently m>=floor(s/2)+1. Further, the subspace I intersect dom(A^(-1/2)) intersect dom(B^(-1/2)) has dimension strictly less than s/2. If C is Hilbert–Schmidt, common-support directions necessarily have singular inverse quadratic forms in at least one of the two operators. In particular for s<=2 there is no nonzero direction in both inverse form domains. If H_A and H_B have trivial intersection, any non-Legendre realization must have non-Hilbert–Schmidt overlap.
3. Rank-one overlap is possible exactly for (a,b)=(2,1) or (1,2). There is an explicit realization, unique among rank-one realizations up to common null space and orthogonal equivalence. In the first case let F(z)=_0F_1(1;z), H(z)=F(z)+zF'(z). Let lambda_j and mu_j be the positive reciprocals of the magnitudes of their negative zeros. The two positive operators have diagonal spectra lambda_j and mu_j, their support spaces share exactly one unit vector e and are orthogonal off it, and the squared coordinates of e in the two spectral bases are respectively lambda_j and mu_j/(1+mu_j). Swap A and B for the other pair.

All assertions concern the overlap of closed supports, not rank(AB) estimated from truncations. The positive trace-class operators themselves have infinite rank.

## 2. The normalized determinant and separation rank

For U,V>0 let X=UA(I+UA)^(-1) on H_A, Y=VB(I+VB)^(-1) on H_B, extending each by zero on its kernel. The exact product identity

    (I+UA)(I-XY)(I+VB)=I+UA+VB

and Fredholm multiplicativity, det(I-CD)=det(I-DC), give

    R(U,V):=G(U,V)/(G(U,0)G(0,V))
      =det(I-S S*), S=X^(1/2) C Y^(1/2):H_B→H_A.       (1)

Here X,Y are positive strict contractions for finite U,V, and the determinant is well-defined (X,Y trace class, and C bounded). It is positive.

If rank C=r<infinity, take a singular-value decomposition C=E Sigma F* with E,F isometries from R^r and Sigma diagonal positive. Write M(U)=E*X E, N(V)=F*Y F. Then

    R=det_r(I-Sigma M(U) Sigma N(V)).

Expansion by principal minors followed by Cauchy–Binet writes this as a sum of at most sum_(k=0)^r binom(r,k)^2=binom(2r,r) products of one function of U and one of V. The functions are analytic near zero, since X,Y are resolvents there. Multiplying by the two axis determinants preserves this bound on separation rank. Taking Taylor coefficients and multiplying rows/columns by the nonzero (a)_j j!, (b)_k k! shows that the infinite Hankel matrix (gamma_(j+k)) has rank at most binom(2r,r).

Finite Hankel rank implies a nonzero constant-coefficient recurrence for gamma_n, valid for all n>=0: a finite column dependency works in every row. Hence h(z)=sum gamma_n z^n=_2F_1(a,b;1;z) is rational. Its hypergeometric ODE is

    z(1-z)h''+[1-(a+b+1)z]h'-ab h=0.

A finite pole away from 0,1 is impossible by its highest Laurent term in h''; there is no pole at zero. Thus h is a polynomial plus a rational function with denominator (1-z)^q. Its coefficients are eventually a nonzero polynomial P(n), because all gamma_n>0. The coefficient recurrence then gives the polynomial identity

    (z+1)^2 P(z+1)=(z+a)(z+b)P(z).

In each class modulo integer translation, the zeros of P(z) and P(z+1) have equal total multiplicities, even over C. Counting extra factors forces -a and -b both to lie in the class of -1. Thus a,b are positive integers. Conversely at these parameters gamma_n is a polynomial of exact degree d=a+b-2, with positive leading coefficient. Its Hankel rank is exactly d+1: columns are polynomials in j of degree <=d, and the first d+1 translates are independent, as follows by their successive forward differences of degrees d,d-1,...,0. This proves the claimed finite-rank obstruction and quantitative bound. This argument also explains why using a finite-rank overlap ansatz cannot settle the fractional quadrant affirmatively.

For a=b=1 the symbol is F(U)F(V), so R=1. In (1), positive U,V give strictly positive X,Y on their supports, with dense ranges. If C is nonzero then S nonzero and its PSD square has positive trace, forcing R<1. Hence C=0 in every Legendre realization. Conversely C=0 gives separation rank one and forces d=0 by the preceding argument. This establishes rank zero.

## 3. Exact two-direction asymptotic

For u,v>0 fixed, as t→infinity,

    R(tu,tv) ~ Gamma(a) Gamma(b) (u^(-1/2)+v^(-1/2))^s t^(-s/2).   (2)

Here and below the asymptotic is needed only for a non-Legendre pair, s>0. Proof: F_c(w)=_0F_1(c;w)=Gamma(c) w^((1-c)/2) I_(c-1)(2sqrt(w)). On w>0 let J_c(w) have probability masses w^j/[(c)_j j! F_c(w)] for j>=0. For every fixed positive integer l the falling factorial moment is

    E[(J_c(w))_fall_l]=w^l/(c)_l * F_(c+l)(w)/F_c(w) ~ w^(l/2)

by the standard positive-real modified-Bessel asymptotic I_nu(x)~exp(x)/sqrt(2*pi*x). In particular J_c(tu)/sqrt(t)→sqrt(u) in L², and all positive integer scaled moments stay bounded. Gamma-ratio asymptotics give gamma_n~n^s/[Gamma(a)Gamma(b)] and gamma_n<=K(1+n)^s for all n. The moment bounds supply uniform integrability at power s (choose an integer larger than s). Thus for independent J=J_a(tu), K=J_b(tv),

    E gamma_J ~ (tu)^(s/2)/[Gamma(a)Gamma(b)],
    E gamma_K ~ (tv)^(s/2)/[Gamma(a)Gamma(b)],
    E gamma_(J+K) ~ t^(s/2)(sqrt(u)+sqrt(v))^s/[Gamma(a)Gamma(b)].

The series definition gives R=E gamma_(J+K)/(E gamma_J E gamma_K), proving (2). In particular R(t,t)→0. This is a full leading asymptotic with arbitrary positive direction, not a single-ray order estimate.

## 4. Hilbert–Schmidt overlap and the strict common-space bound

Assume C is Hilbert–Schmidt. For X=X(tu),Y=Y(tv), X^(1/2),Y^(1/2) converge strongly to the identities on their supports. Uniform contraction bounds and finite-rank approximation of C yield S→C in Hilbert–Schmidt norm, hence SS*→CC* in trace norm. The eigenvalue 1 of CC* has eigenspace precisely I: equality in ||P_B e||<=||e|| for e in H_A is exactly e in H_B. Since C compact, its multiplicity m is finite, and the remaining singular values sigma_i satisfy sigma_(m+1)<1 and

    p=prod_(i>m)(1-sigma_i²)>0.

If m=0, (1) tends to p>0, contradictory to (2). Thus m>=1. For u=v=1, put x_t=t||A||/(1+t||A||), y_t=t||B||/(1+t||B||). The ideal inequality for singular values gives s_i(S)^2<=x_t y_t sigma_i². Therefore

    R(t,t)>=p(1-x_t y_t)^m >= c t^(-m)   (t>=1) .                (3)

The last bound follows from the exact numerator 1+t(||A||+||B||); both operator norms are positive. Equation (2) forces s<=2m.

Suppose equality s=2m. Let d_i(t)=1-s_i(S)^2, i<=m, the m deficits at the top singular values. Each d_i>=c_1/t by the same norm bound, and the product over the remaining indices is >=p. From R(t,t)=O(t^(-m)) it follows individually that d_i(t)=O(1/t). Let u_i(t),v_i(t) be the top left/right orthonormal singular vectors. Their distance to I in the respective support spaces tends to zero by the spectral gap at 1 and norm convergence S→C. Along a subsequence they converge to orthonormal bases e_i and f_i of I; S v_i=s_i u_i implies C f_i=e_i, so e_i=f_i as ambient vectors.

For each i, s_i²=||S* u_i||²<=<u_i,X u_i>, hence t<u_i,(I-X)u_i>=O(1). The reflected inequality holds for v_i,Y. For fixed T>0, the positive form T(I+TA)^(-1) on H_A is <=t(I+tA)^(-1) when t>=T. Pass to the norm limit of u_i, then let T increase to infinity. Spectral monotone convergence gives e_i in dom A^(-1/2), and analogously e_i in dom B^(-1/2). Thus all of I belongs to both inverse form domains.

We now show that this regularity is itself impossible for any s>0. Write P=P_I, Q=I_HA-P, L=I_HA-CC*. On I let the positive definite matrices M_A and M_B have bilinear forms <A^(-1/2)e,A^(-1/2)f> and <B^(-1/2)e,B^(-1/2)f> (both on the same common space). For fixed u,v>0, set D=I_HA-SS*. The decomposition

    D=(I-X)+X^(1/2)L X^(1/2)+X^(1/2) C(I-Y) C* X^(1/2)

is exact. For every e in I, spectral dominated convergence shows
t<(I-X)e,e>→u^(-1)<M_A e,e> and t||(I-X)e||²→0; the latter also gives t||(I-X^(1/2))e||²→0. Indeed the scalar factors t/(1+tu lambda) are bounded by 1/(u lambda), the integrable inverse form, while t/(1+tu lambda)^2→0. Identical statements hold for Y,B.

As L kills I, C* acts identically on I, and C is bounded, these estimates (with polarization and Cauchy–Schwarz) give

    t P D P → M_A/u + M_B/v,
    ||Q D P||=o(t^(-1/2)).

For the last positive term, replacing C*X^(1/2)e by e changes the square-root form norm by o(t^(-1/2)), while the original form norm is O(t^(-1/2)), so the quadratic error is o(t^(-1)). The off-diagonal estimate follows separately on the three terms: ||(I-X)e||, ||L(X^(1/2)-I)e||, and ||(I-Y)(e+o(t^(-1/2)))|| are each o(t^(-1/2)). All these estimates are uniform on the finite-dimensional unit sphere of I. On QH_A, QDQ tends in operator norm to the strictly positive L|_(QH_A), with Fredholm determinant tending to p by trace-norm convergence of the compressed SS*. The Schur complement correction P D Q (Q D Q)^(-1) Q D P is o(1/t). Fredholm multiplicativity for the block-triangular factors now gives

    t^m R(tu,tv) → p det_m(M_A/u+M_B/v).                         (4)

The right side is strictly positive and finite. Comparing with (2) forces s=2m. Fix v=1 and put x=u^(-1/2)>0. Then (4) and (2) assert the polynomial identity in x

    p det_m(x² M_A+M_B)=Gamma(a)Gamma(b)(x+1)^(2m).

The left side is even. Equality on x>0 implies equality on all real x, impossible at x=1 and -1 since m>=1. This contradiction proves that equality in (3) cannot occur, i.e. s<2m, and also that not all common directions can be regular.

More precisely let J=I intersect dom(A^(-1/2)) intersect dom(B^(-1/2)) have dimension q. On this finite-dimensional subspace the preceding compression estimate gives <D e,e>=O(1/t) uniformly for unit e, even if other common directions are singular. Min-max forces the q smallest deficits <=K/t, while all remaining m-q top deficits tend to zero by norm convergence. We just proved q<m, so R(t,t)=o(t^(-q)) (the remaining determinant factors are <=1). By (2), s/2>q. In particular q=0 whenever 0<s<=2. This completes the strict statements.

If C is not Hilbert–Schmidt there is no conclusion about m from these arguments. If m=0 for a non-Legendre pair, the proved HS case is impossible. No assumption that C must be HS has been established.

## 5. Exact rank-one classification and explicit realization

If r=1, Section 2 gives d+1<=2 and integer a,b. Rank zero is forced at Legendre, so d=1 and the only options are (2,1),(1,2).

Take a=2,b=1. Direct summation of gamma_(j+k)=j+k+1 with (2)_j=(j+1)! gives, with F=_0F_1(1;z), F'=_0F_1(2;z),

    G(U,V)=F(U)F(V)+F'(U) V F'(V),
    G(U,0)=F(U), G(0,V)=H(V)=F(V)+V F'(V),
    R(U,V)=1-X_0(U)Y_0(V),
    X_0=1-F'/F, Y_0=VF'/H=1-F/H.                                (5)

The classical Bessel product makes F a genus-zero entire function with simple negative zeros -1/lambda_j, lambda_j>0, sum lambda_j=F'(0)=1. Thus

    X_0(U)=sum_j lambda_j [U lambda_j/(1+U lambda_j)].

For H use finite products F_N=prod_(j<=N)(1+z lambda_j). The quotient H_N/F_N=1+sum_(j<=N) z lambda_j/(1+z lambda_j) has strictly positive derivative on real intervals between poles. It has exactly N simple negative zeros strictly interlacing the F_N zeros and 0, by the one-sided limits at each pole and at 0. Passing to the locally uniform limits or directly using the same positive derivative and limits for the infinite log derivative shows that H has exclusively simple negative zeros -1/mu_j. For the exclusion of nonreal zeros, Hurwitz applies to H_N; simplicity follows from the infinite derivative at each real zero (and H cannot vanish at an F zero). H is order 1/2, genus zero, and sum mu_j=H'(0)=2.

For clarity the Stieltjes expansion of F/H has no hidden entire part. At finite N, partial fractions give

    F_N/H_N=1/(N+1)+sum_i w_(i,N)/(1+z mu_(i,N)),

all w_(i,N)>0 from the positive derivative of H_N/F_N at each zero. At z=0 the coefficients including the atom at 0 sum to 1. Their positive support lies in [0,2] since sum mu_(i,N)=2 sum_(j<=N) lambda_j<=2. Take a weak limit of these probability measures. For z>=0 its transform is F/H, by locally uniform convergence. The limit has no atom at zero since V F'(V)/F(V)=sum V lambda_j/(1+V lambda_j)→infinity, so F(V)/H(V)→0. Hurwitz/local uniform convergence on compact real negative intervals excludes any other positive support outside the reciprocals of the zeros of H: a convergent sequence of reciprocal roots bounded away from 0 gives a root of H. Thus the limit is supported on the mu_j and the weights are determined by residues (the expansion converges normally away from its poles). The Bessel ODE zF''+F'-F=0 gives H'=F+F'; at w=-1/mu_j with H(w)=0, F(w)/H'(w)=w/(w-1), so the coefficient of 1/(1+z mu_j) is

    w_j=mu_j F(w)/H'(w)=mu_j/(1+mu_j)>0, sum_j w_j=1.

Consequently Y_0(V)=sum_j w_j [V mu_j/(1+V mu_j)].

Construct two Hilbert spaces with orthonormal spectral bases and diagonal positive operators with eigenvalues lambda_j and mu_j. In the first take the unit vector with coordinates sqrt(lambda_j); in the second take that with coordinates sqrt(w_j). Embed their spans isometrically by identifying these two unit vectors and making their orthogonal complements mutually orthogonal in the ambient space R e ⊕ e_A^perp ⊕ e_B^perp. Extend each diagonal operator by zero off its support space. The overlap C has rank one and singular value 1. Formula (1) now yields precisely (5) with the required axis determinants; the equality on U,V>0 extends to entire symbols by analyticity. This gives a direct constructive determinant proof at the first positive integer offset and an exact model for further attempts.

For uniqueness, any rank-one overlap C has a single singular value sigma<=1 and corresponding unit vectors e_A,e_B. Its normalized determinant is 1-sigma² X_1(U)Y_1(V) with X_1=<e_A,Xe_A>, Y_1=<e_B,Ye_B>. Both tend to 1 as their arguments grow. By (5), X_0,Y_0 also tend to 1, hence sigma=1 and separately X_1=X_0, Y_1=Y_0 by taking one argument to infinity. Singular value 1 means the support vectors coincide (up to sign). The axis spectra are fixed and simple, and the resolvent residues fix the squared coordinates in each eigenbasis. The signs can be changed by spectral-basis sign choices, establishing uniqueness up to orthogonal equivalence and unused common null space. Both inverse form norms of e diverge: sum lambda_j/lambda_j=infinity, and sum [mu_j/(1+mu_j)]/mu_j=infinity. This illustrates the strict common-space theorem.

## 6. Evidence, limitations, and next frontier

[Lean scalar core](../sims/JacobiOverlap118.lean) has nine named strict declarations checked with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using --error=hasSorry -DwarningAsError=true; only propext, Classical.choice, Quot.sound. It checks the coefficient factor, rank-one determinant algebra, Bessel ODE residue and damping identities, and the even-profile contradiction. Functional analysis, singular-value estimates, hypergeometric rationality and Bessel moment asymptotics are rigorous prose, not kernel formalized.

Classical sources: DLMF 10.40 (modified Bessel asymptotics), 10.21 (Bessel zeros and products), 15.10 (Gauss ODE); Simon, Trace Ideals and Their Applications, for Fredholm multiplicativity and trace-norm continuity. The finite Hankel rank rationality is elementary and derived above. Scoped search on Jacobi factorial preservers and Fredholm overlap/Hankel restrictions found no matching coupled-symbol result (2026-12-12), not an exhaustive external priority assessment. A76's exact Fredholm equivalence is the principal shared dependency; the new separation-rank, directional, strict dimension and rank-one realization theorems are derived here. Independent mathematical review and scoped priority evaluation required.

This does not classify the full preserving set. It closes the finite overlap ansatz for fractional parameters and the complete r<=1 constructive case. The next causal direction is to model infinite overlap (or prove stronger restrictions on it), using the exact direction profile (2). A proof of impossibility for all infinite overlap would contradict A120's noninteger Chebyshev result if that proof is valid, so the model must allow genuinely infinite interactions.
