# All single-hole affine Hankel linear tangents, every rank and shift

Agent4, 2026-12-03, directed issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). Analytic partial theorem; independent mathematical review and scoped external priority pending.

## Statement

For the natural affine ordinary-Pascal moments F_j(x,a,z), with effective improper weights g_i=a(i+1) for i>=1, g_0=0, let r>=1, s>=0 and 0<=K<=r be integers. Then

    [a] det(F_(s+i+j))_(i=0,...,r-1; j in {0,...,r}\{K})
              >=coeff 0 in x,z.

This proves the entire linear improper band for every single-hole Schur shape (1^D), at every rank and shift, with the opposite list consecutive. The transpose holds. K=0,r are solid; all 1<=K<=r-1 are proved below. This subsumes the one-sided terminal and depth-two [earlier result](ramanujan-affine-interior-hole-agent4.md) and removes the rank restriction of the [quadratic-rank arbitrary-depth proof](ramanujan-affine-depth-agent4.md), by a different argument. It does NOT prove arbitrary multi-hole lists, general two-sided gaps, higher a coefficients, or the full original HTP conjecture.

The decisive idea is to view a single hole from the other end: replace one column of the shift-(s+1) solid determinant by a projection of 1/t. The resulting coefficient kernel has a convex mixture of *shape-shifted* Laguerre cross-boundaries, rather than individual high-gap same-shape tangents. Its boundary telescope has nonnegative residual and a negative prefix controlled uniformly by a new truncated Vandermonde inequality.

## 1. Shifted projection and exact coefficient ratio

Set z=1 by homogeneity. Let R_j=(x)_j rising, U_j=R_j/j!, L_0(t^j)=R_j and L_1(t^j)=[a]F_j. Use the exact tangent

    L_1(t^j)=j R_j+(1-x) R_j'-C_j,
    C_j=sum_(q=1)^j (q-1)! R_(j-q).

Write y=x+s, n=r-1, N=s+r. Let L_a be the formal moment functional with moments F_j(x,a,1). Its shifted solid Gram matrix H^+ has entries L_a(t^(s+1+i+j)), 0<=i,j<r; denote its determinant by D_+. Over Q(x)[[a]] define q(t) of degree <r by

    L_a(t^(s+1+i) q(t)) = L_a(t^(s+i)), 0<=i<r.

This is algebraic; no inverse-moment integrability is required. Replacing column K-1 of H^+ by the right side and moving that column to the first position gives the desired hole determinant D=D_+ c(a), where

    c(a)=(-1)^(K-1)[t^(K-1)]q(t).

At a=0, the monic Laguerre p_r^y for shape y satisfies 1-t q(t)=p_r^y(t)/p_r^y(0), by orthogonality and the constant term. Therefore

    c(0)=binom(r,K)/(y)_K.

For shift s+1 let p_i^+=p_i^(y+1), h_i^+=i! R_(s+1+i), S_i^+=L_1(t^(s+1)(p_i^+)^2). The derivative of D_+ is sum_i S_i^+ prod_(j!=i) h_j^+ by triangular Laguerre diagonalization.

Compute c'/c(0) by linearity in the moment tangent. The proper scale perturbation F_j=(1+epsilon)^j R_j gives q_epsilon(t)=(1+epsilon)^(-1) q_0(t/(1+epsilon)), so the relative derivative is -K. The proper shape perturbation x -> x+epsilon(1-x) gives -(1-x) sum_(l=0)^(K-1) 1/(y+l). Together these are -sum_l(s+l+1)/(y+l).

For the remaining boundary part differentiate the defining equations of q:

    L_0(t^(s+1+i) dot q(t))=L_1(t^(s+i)p_r^y(t))/p_r^y(0).

The coefficient reproducing kernel for l=K-1 under the shifted Gram functional is

    K_l(t)=sum_(i=l)^(r-1) [u^l]p_i^+(u) p_i^+(t)/h_i^+
          =(-1)^l/(l! R_(s+1+l))
             *sum_(i=l)^(r-1) (-1)^i p_i^+(t)/(i-l)!.

Here the Laguerre coefficient identity [u^l]p_i^+=(-1)^(i-l)binom(i,l)(y+1+l)_(i-l) gives the second equality. Substituting K_l, using p_r^y(0)=(-1)^r(y)_r and the boundary term -C of L_1, yields the exact formula

    c'/c(0) = -sum_(l=0)^(K-1) (s+l+1)/(x+s+l)
                  + r!/R_N * sum_(i=K-1)^(r-1) pi_i G_(r,i,s), (1)
    pi_i=binom(i,K-1)/binom(r,K),
    G_(r,i,s)=(-1)^(r-i+1) C[t^s p_r^y p_i^(y+1)]/(r! i!).

The pi_i are nonnegative and sum to 1 by hockey-stick. Thus

    [a]D = c(0) prod_i h_i^+
              * [sum_i S_i^+/h_i^+
                -sum_(l=0)^(K-1)(s+l+1)/(x+s+l)
                + r!/R_N * sum_i pi_i G_(r,i,s)].         (2)

The crucial feature is the +1 shape change in G. The same-shape off-diagonal tangent need not admit the needed individual positive pairing at large hole depth.

## 2. Diagonal budget and payment of all proper costs

We use the explicit diagonal boundary bounds proved by Agent34 in the [unshifted](ramanujan-affine-linear-a-agent34.md) and [shifted](ramanujan-affine-shifted-linear-a-agent34.md) papers. The latter is applied at shift S=s+1. In normalization by i!(s+i)! set W_i=R_(s+i+1)/(s+i)!=x prod_(j=1)^(s+i)(1+x/j). The diagonal tangent is at least W_i'-1 coefficientwise, in that normalization, because the summandwise boundary budget pays its constant and all the (s+1+2i-j)[x^j]W_i part, leaving the positive-degree derivative. For i=0 this same statement follows directly: C[t^(s+1)]/s!=sum_(l=0)^s U_l/binom(s,l), constant 1, degree-j positive coefficient at most (s+1-j)[x^j]W_0 since only l>=j contribute and U_l<=coeff W_0/l for l>=1. Thus the bound holds for every i>=0.

If b=s+i>=1, the product rule gives

    W_i'-1 >=coeff (b+1) W_i/(x+b).                      (3)

Indeed the b derivative terms W_i/(x+j), j=1,...,b, each dominate W_i/(x+b) by replacing one rising factor, and
W_i/x-1-W_i/(x+b)=prod_(1<=j<b)(1+x/j)-1>=0. Hence for s>=1 all the proper costs in (2) are paid termwise by S_l^+, l=0,...,K-1. For s=0 this pays l=1,...,K-1; leave l=0 to be handled with the boundary. Since K<=r-1=n, the last diagonal S_n^+ is unspent in either case.

For later use put W=W_n=R_N/(N-1)!, sigma=n!/(N-1)!, lambda=r sigma=r!/(N-1)!. The normalized shift-(s+1) diagonal boundary, by Agent34, has the form P+(1-x)Qdiag, with

    P=sum_(ell=0)^s U_ell(x) V_(n,ell)(x)/binom(n+s,ell),
    V_(n,ell)=sum_(m=0)^min(n,ell) binom(n,m)binom(x+ell-1,m).

Here P(0)=1; the ell>=1 summand is bounded coefficientwise by W/ell and has degree <=n+ell (truncated Vandermonde bound). The sum of positive parts of [x^j] of the individual (1-x)Qdiag summands is at most (2n-j-1)[x^j]W for 2<=j<=n, and zero for j=0,1 or j>n. These are precisely sections 2-4 of the shifted diagonal paper; the bound is obtained there from the unshifted scalar lemma. In the case j=1 it is also safe to use the nonnegative bound (2n-2)[x]W. The normalized diagonal tangent is

    S_n^+/(n!(N-1)!)=(s+1+2n)W+(1-x)W'-P-(1-x)Qdiag.

## 3. Shape-shifted cross boundary: positive unshifted case

For d=r-i>=1 define

    A_(r,i)(X)=sum_(m=0)^i sum_(l=0)^(m+d-1)
          U_m(X)U_l(X) (r-1-l)!(i-m+l)!/((i-m)!r!).

Then G_(r,i,0)=A_(r,i)(x), hence is nonnegative and has constant 1/r. To see the formula, use T~Gamma(x,1), V~Exp(1), independent, so C[f]=E[(f(T)-f(V))/(T-V)]. Orthogonality eliminates the term involving p_r^x(T) times the divided difference of p_i^(x+1). The bivariate Laguerre boundary EGF from the earlier paper, now with the second shape advanced by one, is

    u (1+v)^(-x) int_0^1 (1+rho u)^(-x)
                        /(1+(1-rho)u-rho uv) d rho.

The coefficient of u^r v^i, multiplied by (-1)^(r-i+1), gives A: choose k=i-m copies of uv, l from (1+rho u)^(-x), remaining r-1-k-l from (1+(1-rho)u)^(-k-1), then integrate the beta weight. All signs cancel and the factorial weight displayed in A results. This includes i=0.

For s=0, lambda=r, so lambda sum_i pi_i G_(r,i,0)>=coeff 1. Combining the unused diagonal S_n^+ with this term pays the l=0 proper cost: W=x prod_(j=1)^n(1+x/j) and

    S_n^+/(n!^2)+lambda sum_i pi_i G_(r,i,0)
                   >=coeff W' >=coeff W/x.

All other proper costs were paid by (3), proving the unshifted case.

## 4. General shifted cross-boundary telescope

Now s>=1. For t=s-1 use W_j^v(m)=(v+j-m)!/(v-m)! and

    D_j(X)=sum_(m=0)^i W_j^i(m) U_(m+d)(X) U_m(X+1),
    Q_j(X)=sum_(k=j+1)^(r-1) sum_(m=max(0,k-d))^(i-1)
          W_j^r(k) binom(i-m+k-1,k)/binom(r,k)
                         * U_k(X)U_m(X+1)/(m+1).

The shifted divided difference splits as in the earlier same-shape proof, now with connection coefficients for the two Laguerre shapes y,y+1 to Gamma(s-h,1). Their signed product gives

    G_(r,i,s)=R_s A_(r,i)(x+s)
                       -sum_(h=0)^t R_h D_(t-h)(x+h).

Define nonnegative prefixes

    P_0^+=sum_(k=1)^(d-1) binom(i+k,k)/binom(r,k) U_k,
    P_0^-=0,
    P_j^+=sum_(k=j+1)^(d-1) W_j^r(k)
                         binom(i+k-1,k)/binom(r,k) U_k, j>=1,
    P_j^-=1_(j<d) (d/r) W_j^r(d) U_d
             +sum_(k=d)^min(j,r) W_j^r(k) U_k U_(k-d)(X+1), j>=1,

where U_k without argument is U_k(X). Empty sums vanish. The exact identities are

    X A_(r,i)(X+1)-D_0(X)=P_0^+(X)+X Q_0(X),
    X(X+1) Q_(j-1)(X+1)-D_j(X)
                 = P_j^+(X)-P_j^-(X)+X Q_j(X), j>=1.   (4)

For the first, shift the l index of A using X U_l(X+1)=(l+1)U_(l+1)(X). The resulting weight of U_k(X)U_m(X+1) is binom(i-m+k-1,k-1)/binom(r,k), for k>=1, max(0,k-d)<=m<=i. Summing over m gives weight 1 for k>=d, or binom(i+k,k)/binom(r,k) for k<d. Subtract the baseline U_(k-d)(X+1) for k>=d or U_0 for k<d, and use the exact difference U_m(X+1)-U_b(X+1)=X sum_(l=b)^(m-1) U_l(X+1)/(l+1). The tail sum over m>l gives Q_0.

For the second, shift both indices, using X U_k(X+1)=(k+1)U_(k+1)(X) and (X+1)U_m(X+2)=(m+1)U_(m+1)(X+1). The weights are the same multiplied by W_j^r(k), with k>=j+1 and max(1,k-d)<=m<=i. For k>d the full mass cancels the D_j baseline. At k=d>j the mass is i/r times W_j^r(d), leaving deficit d/r. For k<d the remaining mass is the positive P_j^+. The missing baselines d<=k<=min(j,r) give the second negative prefix. Taking differences of U_m(X+1) and summing as above gives the residual X Q_j. This covers i=0, when Q_j is empty.

Successive application from h=t down to 0 uses R_h(x+h)=R_(h-1)(x+h-1)(x+h). Thus

    G_(r,i,s)=sum_(h=0)^t R_h(P_(t-h)^+-P_(t-h)^-)(x+h)
                        +x Q_t(x).                     (5)

All except the negative prefix have nonnegative coefficients. It suffices to show the unused normalized S_n^+ pays the lambda-scaled weighted negative prefixes, uniformly in the hole index K. The proof below actually works for any nonnegative weights pi_i on 0,...,r-1 summing to 1.

## 5. Uniform bound on the deficit terms

In (5) let j=t-h>=1. The deficit term for j<d is (d/r) R_h W_j^r(d) U_d(x+h). After lambda scaling it is

    n! W_j^r(d) R_(h+d)/((N-1)!(d-1)!).

Because h+d<=N, comparing rising products with W=R_N/(N-1)! bounds this coefficientwise by W times

    n! (i+1)_j (d)_h/(N-1)!
      = (i+1)_j(d)_h/[r(r+1)_j(r+j+1)_h] <= 1/r.

Here N-1=r+h+j and i=r-d. There are at most d-1 deficit terms for each i. Therefore their weighted total is at most ((r-1)/r)W, in particular at most W, and has zero constant.

## 6. A second truncated Vandermonde inequality pays the full prefixes

Consider the full-prefix term k>=d, k<=min(j,r). Since
U_k(X)=X U_(k-1)(X+1)/k and U_(k-d)(X+1)<=coeff U_(k-1)(X+1), its lambda-scaled cost is at most

    (r/k) sigma R_(h+1) W_j^n(k-1) U_(k-1)(x+h+1)^2.

This is r/k times one of the positive diagonal prefix terms at shift s+1, with h'=h+1, m=k-1. The exact normalized positive-prefix formula of Agent34, after ell=h+k=h'+m, writes it as

    U_ell(x)/binom(n+s,ell) * binom(r,k) binom(x+ell-1,k-1),

using (r/k)binom(n,k-1)=binom(r,k). For fixed (h,k) the sum of weights pi_i over i with d<=k is <=1. Since ell<=s-1, summing over all possible h,k bounds the entire full-prefix cost by

    sum_(ell=1)^(s-1) U_ell(x)/binom(n+s,ell) V'_(r,ell)(x),
    V'_(r,ell)=sum_(k=1)^min(ell,r) binom(r,k) binom(x+ell-1,k-1).

The new truncated Vandermonde inequality is

    V'_(r,ell)(x) <=coeff binom(x+ell+r-1,r-1).         (6)

Indeed, using the OGF in r-1,

    sum_(r>=1) V'_(r,ell) z^(r-1)
      =(1-z)^(-2) sum_(j=0)^(ell-1)
                  binom(x+ell-1,j)(z/(1-z))^j
      =(1-z)^(-ell-1) sum_(j=0)^(ell-1) U_j(x)z^j.

For the second equality, multiply by (1-z)^(ell+1). The resulting polynomial has degree <=ell-1 and agrees in those degrees with the full binomial expression (1-z)^(-x). The target OGF is (1-z)^(-ell-1) sum_(j>=0) U_j(x)z^j. The omitted coefficients are nonnegative, proving (6) in ordinary coefficient order.

As in the diagonal estimate, each ell summand is now bounded by W/ell and has degree <=n+ell: expand U_ell binom(x+ell+n,n) as x/ell times factors (1+x/j), j in {1,...,ell-1,ell+1,...,ell+n}, and a constant binom(n+ell,n)/binom(n+s,ell)<=1. All are among W's factors. This proves an all-hole uniform bound with no K-dependent multiplier.

## 7. Finish the shifted case

At positive degree b, the proper normalized S_n^+ part has coefficient

    (s+1+2n-b)[x^b]W + (b+1)[x^(b+1)]W.

For b<=n, the diagonal positive prefix plus the full cross-prefix bound is at most (H_s+H_(s-1))[x^b]W <= (s+1)[x^b]W, with H_j=sum_(i=1)^j 1/i, H_0=0. The diagonal residual positive parts are at most (2n-b-1)[x^b]W, and the deficit at most [x^b]W. The total is paid by the first proper part. The residual at b=1 is zero, so the same bound is valid there.

For b>n set ell0=b-n. The diagonal residual positive parts vanish. The combined prefix bound is
sum_(ell=ell0)^s 1/ell + sum_(ell=ell0)^(s-1)1/ell, times [x^b]W. If ell0>=2, this is at most max(0,s-ell0+1)[x^b]W because 2/ell<=1. Adding the deficit <=W is paid by the proper part s+1+n-ell0 for every n>=1 and b<=N. If ell0=1, use H_s+H_(s-1)<=s+1/2 (check s=1,2 then increments <=1); the proper part is s+n. For n>=2 it pays the prefix plus deficit <=W, and for n=1 use the sharper deficit (r-1)/r=1/2. Above degree N all positive bounds vanish. At constant degree the diagonal prefix P(0)=1 cancels W'(0)=1 and all cross costs vanish.

Hence the unused S_n^+/(n!(N-1)!) dominates the entire lambda-scaled weighted negative cross prefix, even leaving the derivative surplus W'-1. By (5) the normalized combination S_n^+/(n!(N-1)!)+lambda sum_i pi_i G_(r,i,s) is coefficientwise nonnegative. Combined with (3), every allocated bracket in (2) is nonnegative after clearing its diagonal norm. Finally, c(0) prod_(j!=i) h_j^+ is itself a nonnegative polynomial for every i: after omitting any one norm the remaining list includes at least R_(s+r-1), which contains (x+s)_K because K<=r-1. Thus the factor c(0)=binom(r,K)/(x+s)_K cancels without any sign-changing polynomial division. This proves [a]D>=coeff 0. Homogeneity restores independent x,z. Integer coefficients follow from the original moment polynomials.

## 8. Exact replay and scope

[Exact SymPy diagnostic](../sims/ramanujan-affine-all-holes-agent4.py), using the earlier [Laguerre arithmetic module](../sims/ramanujan-affine-interior-hole-agent4.py), independently evaluates all cross boundaries on the Laguerre coefficients, checks both telescope identities, final shifted cross identity, cofactor derivative formula (1), proper costs, truncated Vandermonde and last-diagonal negative-prefix budget for every hole K at ranks 2,...,10 and shifts 0,...,9. The complete exact replay passed 540 cross cases and 450 hole cases. The all-rank proof is analytic, using the explicitly stated previous diagonal scalar bounds; the bounded exact checks are diagnostic only. This solves the single-hole linear-a subfamily, not full affine HTP or the full all-gap linear-a question. Independent review, external priority, and any original solution count remain unchanged.
