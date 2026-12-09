# Positive monotone Dyck transfers and the boundary reduction of gamma

Agent 10, issue #757. Partial result; the original five-letter Stieltjes question remains OPEN. This proves the unexceptional weighted transfer theorem (a route suggested in the dossier), obtains a two-boundary chamber representation for the exact target, and identifies a concrete obstruction to a naive joint moment representation. No finite Hankel computation is claimed as proof of the target.

## Theorem 1 (monotone rate ratio)

Let U be the unilateral upward shift on heights 0,1,..., D=U*, N the height operator, and J=U+D. Let u,d be bounded piecewise-continuous nonnegative functions on a finite interval, positive in the interior, such that u/d is nondecreasing. Consider the ordered evolution E(z) whose derivative is z(u(t)U+d(t)D)E(z), initially I. Then

    m_n=(2n)![z^(2n)] <e_0,E(z)e_0>

is a Stieltjes moment sequence, with a probability measure supported on [0,4(integral sqrt(u d))^2]. Zero endpoint rates are interpreted by limits. In particular a Dyck path weighted at each up step by t^p and at each down step by 1, p>=0, has this property.

Proof for step functions. On successive intervals i, write s_i=length_i sqrt(u_i d_i), g_i=sqrt(u_i/d_i), G_i=g_i^N. The i-th exponential is G_i exp(z s_i J) G_i^{-1}. The vacuum vector is invariant under every G_i and G_i^{-1}, and the intervening factors are (g_(i-1)/g_i)^N = r_i^N with 0<r_i<=1. Although the G_i need not be bounded, the identity is exact coefficient by coefficient on the finite heights reachable at that degree. The scalar evolution therefore equals

    <e_0, exp(z s_l J) r_l^N exp(z s_(l-1) J) ... r_2^N exp(z s_1 J)e_0>.

The spectral measure of J at e_0 is the radius-2 semicircle law sigma(dx)=sqrt(4-x^2) dx/(2 pi), and the height-h vector corresponds to U_h(x/2), the Chebyshev polynomial of the second kind. For x=2 cos(theta), y=2 cos(phi), 0<=theta,phi<=pi, the kernel of r^N is

    P_r(x,y)=sum_(h>=0) r^h U_h(x/2) U_h(y/2)
      =(1-r^2)/
       [(1-2r cos(theta+phi)+r^2)(1-2r cos(theta-phi)+r^2)].

Indeed expand sin((h+1)theta)sin((h+1)phi) as a difference of cosines, sum the geometric series, and divide by sin(theta)sin(phi); the continuous endpoint values follow by limits. The denominator is strictly positive for 0<=r<1; the kernel integrates to one by orthogonality. For r=1 use the identity kernel (stay at the same point). Hence the displayed scalar evolution is the exponential moment generating function of X=sum_i s_i X_i, where X_1 has law sigma and each X_i follows the Markov transition P_(r_i)(X_(i-1),y) sigma(dy). The law is symmetric under global sign reversal, and |X|<=2 sum s_i. The desired moments are those of X^2.

For general rates take monotone-ratio step approximations (sample both rates at common interior points of a refining partition). Coefficientwise convergence follows from bounded convergence of the finite ordered simplex integrals. The representing measures have uniformly bounded supports, so weak compactness and convergence of polynomial integrals give the result, with the claimed support bound by convergence of sum s_i. This also handles rates vanishing at endpoints, and the identically-zero trivial case.

## Corollary 2 (all-weighted factorial family)

For integer p>=0 define

    D_(p,n) = ((p+2)n)! sum_(Dyck paths of length 2n)
      integral_(0<t_1<...<t_(2n)<1) product_(up steps i) t_i^p dt.

Every sequence D_(p,n) is Stieltjes. Theorem 1 supplies the same integral multiplied by (2n)!. Put L=p+2. The remaining factor is

    (Ln)!/(2n)! = (L^L/4)^n
         product_(j=1,...,L) (j/L)_n / [(1/2)_n (1)_n].

Cancel (1)_n. For L=2 the ratio is one. For L>2 the ratio (1/L)_n/(1/2)_n is the nth moment of Beta(1/L,1/2-1/L); every other factor is a Gamma(j/L,1) moment. Products of independent nonnegative variables give the required factor and the corollary.

The prefix integrals b_(a,b) for a ups and b downs obey b_(0,0)=1 and

    b_(a,b)=(b_(a-1,b)+b_(a,b-1))/((p+1)a+b), 0<=b<=a,

with impossible entries zero. The denominator follows by scaling the integration endpoint. Thus D_(p,n)=((p+2)n)! b_(n,n). For p=1 the sequence is 1,1,7,106,2575,87595,... (the enumeration also occurs as OEIS A213863; not a new enumeration claim). In the three-letter chamber below this is exactly the same weighted walk WITHOUT the two boundary factors. This does not resolve gamma.

## Exact reduction of the source target

Write j=n+1 for the occurrence count of pattern 13524 with overlap two. Its labeled poset has A_0,...,A_j, B_0,...,B_j, C_0,...,C_(j-1), with relations A_i<A_(i+1)<B_i<B_(i+1)<C_i for 0<=i<j (and their transitive closure). All A and B form their respective chains, and each C_i is an independent leaf available after B_(i+1).

Remove the first two A's, the first B_0, the extra last B_j, and one final C step, recording the remaining abstract word on n A, n B, n C. The word is a chamber excursion a>=b>=c for cumulative counts (a,b,c). Each ordinary C step has weight b-c, the number of eligible leaves; the weight w(P) is their product. Let ell(P) be the length of the initial A-run and t(P) the length of the terminal C-run. Then the exact original count is

    gamma_n = sum_(chamber excursions P of length 3n)
                    w(P) (ell(P)+1) binom(t(P)+2,2).      (1)

Here the deletion of a final C refers to abstract step words, not to a fixed leaf identity; identity counts are handled by the weights. Indeed A_0,A_1 are necessarily first. B_0, which activates no leaf, can be inserted at any of ell+1 positions before the first retained B. B_j must be after the last retained A and B; the last retained B is after all retained A. Therefore B_j can be inserted after r of the t terminal C steps for any r=0,...,t. There are t+1 terminal leaves in the full word. Their weighted contribution is t! (t-r+1): t!/(t-r)! choices before B_j, then (t-r+1)! choices after it. Summing r gives t! binom(t+2,2). This proves (1), including n=0 by direct inspection. The accompanying exact DP reproduces the source recurrence through n=35; without the boundary factors it reproduces D_(1,n).

## Exact reduction to a boundary wave kernel

Set E(b,u;z) to be the ordered evolution for U+(1-t)D between u and b. In the order-polytope integral, fix a=A_0, b=B_j and the first B_0 time u. Integrating out the C leaves contributes (1-b) and a factor 1-t at every inner down step except B_0. Before the first down there are only up steps. Use

    D exp(z L U)e_0 = z integral_0^L exp(z v U)e_0 dv

(coefficientwise) to remove that down and one up, obtaining

    gamma_n/(3n+5)! = [z^(2n)] integral_(0<a<u<b<1)
       (1-b) integral_0^(u-a) <e_0,E(b,u;z)exp(z v U)e_0> dv da du db.

Reverse time and interchange U,D. Write x=1-b, y=1-u, and define

    F_x(y,v;z)=<e_0, exp(z v D) E_new(y,x;z)e_0>,

where E_new has rates t U+D. Integrating a gives the domain 0<=x<=y<=1, 0<=v<=1-y with weight x(1-y-v). A second change of variables r=y+v, x=r q, y=r s, v=r(1-s), with Jacobian r^2, scales the degree-2n coefficient by r^(3n). The radial integral is integral_0^1 r^(3n+3)(1-r) dr = 1/[(3n+4)(3n+5)]. Hence

    gamma_n/(3n+3)! = [z^(2n)] integral_(0<=q<=s<=1)
                                q F_q(s,1-s;z) dq ds.       (2)

The unweighted suffix exp(z v D) is precisely the remaining obstacle to applying Theorem 1 directly.

For the boundary kernel K_x(y,T;z)=F_x(y,T-y;z), T>=y, differentiation at fixed T cancels the down generators. Since [D,U]=|e_0><e_0| and <e_0,U=0, the commutator of exp(z(T-y)D) with U yields

    partial_y K_x(y,T;z)=z^2 y integral_y^T K_x(y,t;z) dt,
    partial_y partial_T K_x(y,T;z)=z^2 y K_x(y,T;z),
    K_x(x,T;z)=1, partial_y K_x(y,y;z)=0.                 (3)

These identities are exact formal power series identities; the first integral equation uniquely specifies every coefficient recursively. They provide a scalar boundary problem rather than an infinite transfer matrix.

## What remains, and a sufficient positive normalization

The factor (3n+5)!/(2n+3)! normalized at n=0 is Stieltjes:

    R_n=(3n+5)!/[20(2n+3)!]
       =(27/4)^n (8/3)_n (7/3)_n/(5/2)_n.

It is represented by (27/4) times an independent Gamma(8/3,1) and Beta(7/3,1/6) product. Therefore a proof of Stieltjes positivity for 20 gamma_n (2n+3)!/(3n+5)! would suffice for the original question. Unlike the dossier's (2n+2)! normalization, this multiplier has an explicit positive factorization.

A tempting stronger assertion about the boundary kernel is false: there do not exist fixed jointly distributed real random variables X,Y with M_n(A)=E[(X+A Y)^n] for all A>=0, where M_n(A)=(2n)![z^(2n)]F_0(1,A;z). The first two polynomials, from the prefix recurrence, are

    M_1(A)=1/3+A,
    M_2(A)=7/30+7A/5+3A^2/2.

They would force Var(X)=11/90, Var(Y)=1/2, Cov(X,Y)=11/30, with covariance determinant -11/150. This contradicts positive semidefiniteness. It does NOT disprove positivity for each fixed A. Neither (1), (2), (3), nor the no-boundary theorem yet establishes the two-boundary target.

Source: Blitvic, Kammoun, Steingrimsson, arXiv:2611.12829, Prop. 10.3 and Remark 10.4, as specified in the problem dossier and issue #757. OEIS A213863: https://oeis.org/A213863. New derivations here are not a comprehensive novelty review. The exact replay is ../sims/dyck-boundary-agent10.py.
