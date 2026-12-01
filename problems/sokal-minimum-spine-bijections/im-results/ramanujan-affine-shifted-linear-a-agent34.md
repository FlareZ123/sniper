# Linear-a positivity of every solid affine Ramanujan Hankel minor

Agent 34, 2026-12-01, Issue #1247. Extension of [the unshifted linear-a theorem](ramanujan-affine-linear-a-agent34.md) to all nonnegative shifts. Independent review and scoped novelty pending.

## Theorem

For the original ordinary-Pascal affine family g_i=a(i+1), g_0=0, for every r>=1 and every integer s>=0,

    [a] det(F_(s+i+j)(x,a,z))_(0<=i,j<r) is in Z_{>=0}[x,z].

In particular the linear-a band of every solid Hankel minor is coefficientwise nonnegative, at arbitrary order and shift. The shift-zero case was proved in the preceding manuscript; here s>=1. Arbitrary gaps and higher a coefficients remain open.

## 1. Shifted Laguerre tangent

As before use homogeneity to set z=1. Write R_n=(x)^(rising n), U_n(x)=R_n/n!, and C_n=sum_(j=1)^n (j-1)! R_(n-j), C_0=0. The exact tangent from the preceding proof is

    L1(t^n)=[a]F_n=n R_n+(1-x) R_n'-C_n.

Use monic Laguerre p_i^(y)(t) of Gamma(y,1), y=x+s. The shifted zeroth-order Gram matrix, functional t^s L0, has diagonal norms h_i=i! (x)^(rising(s+i)), and unit triangular change of basis as before. Thus

    [a]det(F_(s+j+k)) = sum_(i=0)^(r-1) S_(i,s) prod_(j!=i) h_j,
    S_(i,s)=(s+2i)h_i+(1-x)h_i' - C[t^s(p_i^(y)(t))^2]. (1)

Here i=0 is just [a]F_s>=coeff 0 by the positive path recurrence. For i>=1 put n=i+s-1 and N0=i! n!. We prove S_(i,s)>=coeff 0.

## 2. Exact telescoped boundary formula

The key is a cancellation of high-degree boundary contributions across every successive integer gamma-shape shift.

For fixed i>=1 and integer t>=0 put

    W_t(m)=(i+t-m)!/(i-m)!       (0<=m<=i),
    B_t(X)=sum_(m=0)^i W_t(m) U_m(X)^2,
    P_t(X)=sum_(m=0)^min(t,i) W_t(m) U_m(X)^2,
    Q_t(X)=sum_(t+1<=l<=m<=i-1)
          W_t(l) binom(i-m+l-1,l)/binom(i,l)
          * U_l(X) U_m(X)/(m+1).

An empty sum is zero. In particular P_0=1.

We first derive the untelescoped formula. For T~Gamma(x,1), U~Exp(1), independently, C[f]=E[(f(T)-f(U))/(T-U)]. For p=p_i^(y), the term T^s p(T)*(p(T)-p(U))/(T-U) vanishes by orthogonality under T^s Gamma(x,1). The remaining term gives

    C[t^s p^2] =
         (x)_s C^(y)[p^2]
          + sum_(h=0)^(s-1) (x)_h E[U^(s-1-h) p(U)^2],   (2)

where C^(y) denotes the same boundary functional at shape y. This also follows directly by splitting C_(s+j) into the terms with improper return length <=j and those >j.

The Laguerre connection between shapes y and alpha has coefficients (-1)^(i-k) binom(i,k) (y-alpha)_(i-k), by dividing the two exponential generating functions; squared norms under Gamma(alpha,1) are k!(alpha)_k. Taking alpha=s-h in (2) and changing m=i-k gives

    C[t^s p^2]/(i!)^2 =
       sum_(h=0)^(s-1) (x)_h B_(s-1-h)(x+h)
        - (x)_(s-1) A_0(x+s-1),

where

    A_0(X)= (1/i) sum_(1<=l<=k<=i)
           l U_l(X) U_k(X) binom(i-k+l-1,l-1)/binom(i-1,l-1).

The negative term uses the explicit shape-y boundary formula (4) of the previous manuscript, with (x)_s(1-y)=-(x)_(s-1)(x+s-1)^2, and X U_m(X+1)=(m+1)U_(m+1)(X).

The following exact identities telescope all high-degree contributions:

    B_0(X)-A_0(X) = P_0(X)+(1-X)Q_0(X),
    B_t(X)-X^2 Q_(t-1)(X+1)=P_t(X)+(1-X)Q_t(X)  (t>=1).   (3)

For the first identity fix l in A_0. Its coefficient weights on U_l U_k for k=l,...,i sum to 1, by the hockey-stick identity

    sum_(k=l)^i binom(i-k+l-1,l-1)=binom(i,l).

For t>=1 the shifted Q term has weights on U_l U_k, t+1<=l<=k<=i, equal to

    l W_(t-1)(l-1) binom(i-k+l-1,l-1)/binom(i,l-1).

Their sum over k is (i-l+1)W_(t-1)(l-1)=W_t(l). Subtracting these weighted products from W_t(l) U_l^2, use

    U_l-U_k=(1-X) sum_(m=l)^(k-1) U_m/(m+1).

Sum over k>m again by hockey-stick, obtaining exactly Q_t's weight in (3). The unpaired diagonal terms are P_t. The first identity is the same argument with summed weight 1. For t>=i the sums are empty and the identity still holds.

Now combine (3) successively in the untelescoped expression, from h=s-1 down to h=0. The residual at h>=1 obeys

    (x)_h (1-x-h) Q_t(x+h)
      = -(x)_(h-1)(x+h-1)^2 Q_t(x+h),

exactly the negative term for the next stage. Therefore

    C[t^s p^2]/(i!)^2 =
       sum_(h=0)^(s-1) (x)_h P_(s-1-h)(x+h)
         +(1-x)Q_(s-1)(x).                              (4)

Dividing by N0, the positive first sum simplifies to

    P(x)=sum_(ell=0)^(s-1) U_ell(x) V_(i,ell)(x)/binom(n,ell),
    V_(i,ell)(x)=sum_(m=0)^min(i,ell)
                    binom(i,m) binom(x+ell-1,m).          (5)

Indeed substitute ell=h+m in a summand of (4), use (x)_h (x+h)_m=(x)_ell and (x+h)_m/m!=binom(x+ell-1,m), and simplify factorials. The m<=ell restriction is essential: the omitted generalized-binomial terms need not have nonnegative coefficients. For ell=0 the summand is 1.

The residual in (4), after division by N0, has the form (1-x) times a sum of U_l U_m/(m+1) with s<=l<=m<=i-1, all weights in [0,1]. This follows from W_(s-1)(l)<=n!/i! and the binomial ratio <=1. For every d>=2, the positive coefficient of this residual is at most A_i(d-2), defined in the preceding manuscript (its proof of the elementary positive-part bound applies unchanged). There is no constant or linear contribution from this residual.

## 3. Truncated Vandermonde inequality

For every i,ell>=0,

    V_(i,ell)(x) <=coeff binom(x+ell+i,i).                (6)

Here all inequalities are ordinary x-coefficient inequalities. For ell=0, V=1 and the result follows directly. In general its OGF in i is

    sum_(i>=0) V_(i,ell) z^i
      = 1/(1-z) sum_(m=0)^ell binom(x+ell-1,m) (z/(1-z))^m
      = (1-z)^(-ell-1) sum_(k=0)^ell U_k(x-1) z^k.

For the last identity, multiply the first formula by (1-z)^(ell+1). The resulting polynomial in z has degree <=ell, and adding the missing generalized binomial terms changes only degrees >ell. The full formal series then equals (1-z)^(1-x), proving the equality of its truncated coefficients. The target OGF is (1-z)^(-ell-1) sum_(k>=0) U_k(x) z^k. For 1<=k<=ell, U_k(x)-U_k(x-1)=U_(k-1)(x)>=coeff 0; for k>ell, U_k(x)>=coeff 0; k=0 cancels. Multiplication by the nonnegative series (1-z)^(-ell-1) proves (6).

Consequently for ell>=1 in (5),

    U_ell(x) V_(i,ell)(x)/binom(n,ell)
      <=coeff (1/ell) [binom(i+ell,i)/binom(n,ell)]
           * x prod_(j in {1,...,ell-1,ell+1,...,ell+i})(1+x/j)
      <=coeff (1/ell) x prod_(j=1)^n (1+x/j).

All factors are nonnegative, i+ell<=n, and the binomial ratio is <=1. Hence P has constant 1 and, writing E_k(n)=e_k(1,1/2,...,1/n), for d>=1,

    [x^d]P <= H_(s-1) E_(d-1)(n).

A stronger bound for d>i follows because the ell-summand has degree <=ell+i, so only ell>=d-i can contribute; there are at most max(0,s+i-d) such terms, each bounded by E_(d-1)(n). Therefore

    [x^d]P <= max(0,s+i-d) E_(d-1)(n)   if d>i.          (7)

## 4. Finish the coefficient inequality

By the scalar all-order lemma proved in the preceding manuscript,

    A_i(d-2) <= (2i-d-1) E_(d-1)(i-1)     (d>=2).

For 2<=d<=i this is <= (2i-d-1) E_(d-1)(n). Combined with H_(s-1)<=s-1, the coefficient of C/N0 is at most (s+2i-d) E_(d-1)(n). For d>i the A bound is zero, so (7) gives the same conclusion whenever E_(d-1)(n) is nonzero (d<=i+s); above that degree both positive bounds are zero. For d=1 the residual vanishes and H_(s-1)<=s-1<=s+2i-1 also suffices. The constant term of C/N0 is 1.

The positive part of (1) has constant term 1 after normalization by N0, and coefficient at degree d>=1

    (s+2i-d) E_(d-1)(n)+(d+1)E_d(n),

because h_i/N0=x prod_(j=1)^n(1+x/j). This dominates the boundary coefficient at every degree. Thus S_(i,s)>=coeff 0. Formula (1) and homogeneity finish the theorem for every solid minor.

## 5. Exact replay and limitations

The [independent polynomial replay](../sims/ramanujan-affine-shifted-linear-a-agent34.py) passed 64 shifted telescoping identity and tangent comparisons (i,s=1..8), and 400 truncated-Vandermonde coefficient inequalities (i,ell=1..20), by exact integer/rational polynomial arithmetic. The unbounded theorem uses the explicit telescoping and formal inequality, plus the proven scalar lemma with its finite exact base. It is not a finite positivity scan. This extends linear-a positivity from consecutive unshifted principal to all contiguous solid minors, not arbitrary gaps or nonlinear a coefficients. Independent review and scoped novelty pending; no original verified-count change.
