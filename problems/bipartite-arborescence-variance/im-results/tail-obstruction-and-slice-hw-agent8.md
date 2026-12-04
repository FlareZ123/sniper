# Tail obstructions and a sharper balanced-slice quadratic inequality

Agent 8, 2026-12-04. New companion results; outside independent review and
external priority remain open. No original-problem count is asserted.

## Status

For W=(L-EL)/(rs) in the balanced r-by-s sign-matrix ensemble, the established
earlier Agent8 upper bound was ||W||_p<=Cp^2. The later
[global companion](global-subexponential-agent8.md) now proves the sharp
universal moment power ||W||_p<=Cp and full-support exponential tails.
This note supplies two of its inputs:

1. A universal subgaussian moment bound is impossible. On square n-by-n
   matrices, a planted balanced rank-one row block gives
   Pr(W>=k^2/4)>=exp(-Cnk) for log n<=k<=n/2 (even k, sufficiently large).
   In particular Gaussian exp(-ct^2) upper tails cannot extend uniformly
   to t=n^(2/3+epsilon), for any fixed epsilon>0 in the indicated range.
   The completely rank-one event also forces ||W||_p>=cp at p=rs, ruling
   out every uniform Cp^alpha bound with alpha<1.
2. For every real symmetric A and a uniform balanced sign vector z,

       ||z^t A z-E(z^t A z)||_p
         <=C[sqrt(p)||A||_F+p||A||_op]                  (1)

   with a universal constant, for all even p>=2. The corresponding
   Hanson--Wright tail follows. The proof below treats the random matching
   trace as well as the independent-sign part and is self-contained.

The second result improves the earlier Cp||A||_F slice lemma. The stronger
Gram operator control needed to pass from this lemma to global Cp growth
is now established in the growing-column and global companions; it is not
inferred from the slice lemma alone.

## 1. Rank-one matrices rule out a universal subgaussian law

Let C=BB^t/(rs), Q=tr(C^2). The exact identities give

    W=(rs/2)(Q-EQ).

The elementary overlap moments already prove EQ<=C0/r uniformly for s>=r.
Choose any balanced sign vectors x,y and the feasible rank-one matrix
B0=xy^t. It has Q=1. For all sufficiently large r, its W value is at least
rs/4. The number of balanced matrices is at most 2^(rs), so the probability
of this one specified matrix is at least 2^(-rs). Consequently, at the even
moment order p=rs,

    ||W||_p >= (rs/4) 2^(-rs/p) = p/8.                 (2)

Thus a uniform Cp^alpha moment bound for all dimensions and moment orders
requires alpha>=1. In particular a universal subgaussian bound Cp^(1/2),
or a tail C exp(-ct^2) valid on the full support, is impossible even with
r=s tending to infinity. This does not obstruct a smaller moderate-deviation
range; the next construction gives a stronger limitation on that range.

## 2. A planted row block obstructs a larger Gaussian deviation range

Take an even n-by-n balanced matrix and even k<=n/2. Fix one balanced row
x in {+-1}^n. Let E_k be the event that the first k rows are prescribed as
k/2 copies of x and k/2 copies of -x, in a fixed order. They are individually
balanced and their column sums vanish. Conditional on E_k, the remaining
m=n-k rows form an exactly uniform balanced m-by-n sign matrix Y.

Let L_Y be its squared-overlap statistic, and set
U(Y)=sum_(j=1)^m (x dot y_j)^2. The full statistic decomposes exactly as

    L = k(k-1)n^2/2 + L_Y + k U(Y).                    (3)

Every single row y_j is uniformly distributed on the balanced slice, by
column permutation symmetry. Thus

    E U = m n^2/(n-1),
    ||U-EU||_2 <= Cmn.                                (4)

The second bound uses Minkowski and the independent-slice fourth overlap
moment O(n^2); it assumes no independence between the rows of Y.

The previously proved first-order Gram mean,
EQ=1/r+1/s+O(min(r,s)^-2), gives uniformly for m>=n/2

    E L_Y=m^2 n/2+O(n^2),
    E L_(n,n)=n^3/2+O(n^2).

The sharp Gram variance theorem gives sd(L_Y)=O(mn)=O(n^2). Insert these
facts and the exact cross mean (4) into (3), remembering that the full W
is centered by E L_(n,n), not by its conditional mean. One obtains

    E[W|E_k]
      =k(k-1)/2 + (m^2-n^2)/(2n) + km/(n-1)+O(1)
      =k(k-1)/2-k^2/(2n)+O(1+k/n),                    (5)
    sd(W|E_k)<=C(1+k).                                (6)

For k sufficiently large, uniformly k<=n/2, the mean in (5) exceeds
3k^2/8. Chebyshev and (6) therefore give

    Pr(W>=k^2/4 | E_k)>=1/2.                          (7)

Let Z(a,b) denote the number of labelled balanced a-by-b sign matrices.
Exactly Pr(E_k)=Z(n-k,n)/Z(n,n). The elementary conditioning lower bound,
proved by central-margin smoothing, gives

    Z(a,b)>=2^(ab)(b+1)^(-a)(a+1)^(-b).

Using Z(n,n)<=2^(n^2), equations (7) and the count ratio imply

    Pr(W>=k^2/4)
      >=(1/2) 2^(-kn)(n+1)^(-(n-k))(n-k+1)^(-n).       (8)

If additionally k>=log(n+1), the right side is at least exp(-Cnk), with
a universal constant C. In terms of t=k^2/4, this is a lower bound
exp(-C n sqrt(t)) over a range beginning at a constant multiple of
(log n)^2 and extending to a constant multiple of n^2.

For a precise Gaussian obstruction, choose k to be the nearest admissible
even integer to n^beta with any fixed 1/3<beta<1. Then (8) gives a lower
bound exp(-C n^(1+beta)), while a proposed dimension-uniform Gaussian upper
bound C' exp(-c't^2) at t=k^2/4 would have exponent of order n^(4beta).
Since 4beta>1+beta, the two contradict one another for large n. Hence
Gaussian upper tails cannot extend uniformly to t=n^(2/3+epsilon) for any
fixed 0<epsilon<4/3 (choose beta=1/3+epsilon/2<1).

This is a limitation on a possible Gaussian moderate-deviation range, not
a proof of the optimal upper-tail shape. It remains consistent with a
uniform subexponential upper bound C exp(-ct), because n sqrt(t)>=ct
throughout the supported range t<=c'n^2.

## 3. A matching-square exponential bound

Let M be a uniformly random perfect matching of q even vertices, and let
a_e>=0 be arbitrary edge weights. Put B_M=sum_(e in M)a_e,
A0=sum_e a_e and a_*=max_e a_e. For any k specified disjoint edges, their
joint inclusion probability is

    1/[(q-1)(q-3)...(q-2k+1)] <= (2e/q)^k.              (9)

To verify the bound simultaneously for all k<=q/2, write m=q/2. The
denominator is the product of the largest k entries of 1,3,...,2m-1.
Their geometric mean is at least the geometric mean of the entire list,
whose product is at least m!>=(m/e)^m. This proves (9), including k
comparable to q. Incompatible edge sets have probability zero.

Expanding the product of nonnegative factors gives, for theta>=0,

    E exp(theta B_M)
      <= product_e[1+(2e/q)(exp(theta a_e)-1)]
      <= exp[(2e/q)sum_e(exp(theta a_e)-1)].             (10)

For 0<=theta<=1/a_* use exp(theta a_e)-1<=2theta a_e.
Chernoff at theta=1/a_* gives

    Pr(B_M>=4e A0/q+x)<=exp(-x/a_*).

Consequently, for each positive integer h,

    ||B_M||_h <= C[A0/q+h a_*].                        (11)

If a_*=0 the statement is immediate. The proof did not require 2e/q<=1;
the factors in (10) are algebraic upper bounds, not asserted Bernoulli
probabilities.

## 4. Centered matching trace by reversible switches

Let h_e be real weights with sum_e h_e=0 and put Z_M=sum_(e in M)h_e,
H2^2=sum_e h_e^2, h_*=max_e|h_e|. For q>=4, choose two matching edges
uniformly and replace them by one of the two alternative pairings, each
with probability one half. This is reversible for uniform matchings.
Writing m=q/2 and Delta=Z_(M')-Z_M, direct counting gives

    E[Delta|M]=-lambda Z_M,
    lambda=(2m-1)/(m(m-1)).                            (12)

Each old matching edge is selected with probability 2/m. Each unmatched
edge enters the new pair with probability 1/[m(m-1)]. Since the sum of
unmatched h is -Z_M, these counts prove (12). The inequality that the square
of a four-term signed sum is at most four times the sum of its squares gives

    E[Delta^2|M]
      <=4 H2^2/[m(m-1)]+8 B_M/m,
    B_M=sum_(e in M)h_e^2.

In particular E[Delta^2|M]/(2lambda)<=C(H2^2/q+B_M).
Apply the exact exchangeable endpoint moment identity for even p>=2:

    2lambda E Z_M^p
      <=(p-1) E[Delta^2 |Z_M|^(p-2)].

Holder and (11) applied to a_e=h_e^2 yield

    ||Z_M||_p^2
      <=Cp[H2^2/q+||B_M||_(p/2)]
      <=C[p H2^2/q+p^2 h_*^2].

Thus

    ||Z_M||_p <=C[sqrt(p/q)H2+p h_*].                 (13)

There is no p-versus-q restriction. For q=2, sum h=0 forces Z_M=0.

## 5. The balanced-slice Hanson--Wright inequality

Generate a balanced sign vector z using M and independent opposite signs
within each matched pair. Let D_M have one column e_a-e_b per oriented
matching edge. Then z=D_M eps, ||D_M||_op=sqrt(2), and

    z^t A z-E(z^t A z)
      = [eps^t D_M^t A D_M eps-tr(D_M^t A D_M)]
          +[tr(D_M^t A D_M)-E tr(D_M^t A D_M)].         (14)

The first term obeys, conditionally on M, the independent-sign quadratic
bound C(sqrt(p)||A||_F+p||A||_op), since compression by D_M multiplies each
matrix norm by at most two.

Here is a self-contained derivation of the needed independent-sign bound.
Delete the constant diagonal and choose an independent random bipartition
of the indices. The expected cross-edge quadratic is half of the full
quadratic, so exponential Jensen reduces its mgf to a cross bilinear form
at twice the parameter. Conditional on the signs on one side, their linear
mgf is bounded by the Gaussian linear mgf. The remaining positive
quadratic exponential is bounded by its Gaussian counterpart via

    exp(alpha||K eps||^2)
      = E_g exp(sqrt(2alpha) g dot K eps),

followed by the same linear mgf comparison. Gaussian integration gives
det(I-c t^2 K K^t)^(-1/2). Its logarithm is bounded by
C t^2||K||_F^2 when |t|<=c/||K||_op. Cross-block operator and Frobenius
norms are bounded by those of the full off-diagonal matrix, and removing
the diagonal changes the operator norm by at most a factor two. Chernoff
and tail integration therefore give precisely
C(sqrt(p)||A||_F+p||A||_op), with universal constants.

For the second term of (14), write the off-diagonal weights of A as
A_ab=h_ab+w_a+w_b, with h having zero incident sums. The additive part has
the same sum on every perfect matching, so the centered trace is exactly
-2 sum_(e in M)h_e. Orthogonal projection gives H2<=||A||_F.
Moreover h_*<=C||A||_op: if u_a=sum_(b!=a)A_ab and S=sum_(a<b)A_ab, then

    sum_a w_a=S/(q-1),
    w_a=[u_a-S/(q-1)]/(q-2).

For q>=4, |u_a|<=(sqrt(q)+1)||A||_op and |S|<=q||A||_op, so every w_a,
and hence every h_ab, is bounded by a universal multiple of ||A||_op.
Use (13) and H2<=||A||_F. The q=0,2 quadratic slices are deterministic.
Minkowski in (14) now proves (1).

The quadratic part above uses the original A, not the projected h matrix,
so no unproved operator-norm contraction of that projection is required.
For completeness a dimension-free bound for the projection itself also
holds. If H has off-diagonal entries h and zero diagonal, then
H=A-diag(A)-w1^t-1w^t+2diag(w). The displayed formula for w gives
sqrt(q)||w||_2<=C||A||_op, hence ||H||_op<=24||A||_op for q>=4 by the
triangle inequality. This is a bounded projection, not an asserted
operator-norm contraction.

Optimizing even moments gives the equivalent tail statement

    Pr(|z^t A z-E z^t A z|>u)
      <=C exp[-c min(u^2/||A||_F^2,u/||A||_op)],

with the zero-matrix case interpreted separately.

## 6. The operator obligation and its subsequent resolution

For the row-pair Gram update, (1) improves the increment estimate to

    ||Delta L||_p/(rs)
      <=C[sqrt(p) sqrt(||Q||_(p/2))+p||C||_p].          (15)

The Frobenius term can be bootstrapped through Q=EQ+2W/(rs). The operator
term and the higher moments of the drift or conditional update variance
were the remaining obstruction to a dimension-uniform Cp conclusion from
this estimate alone. Replacing ||C||_p by sqrt(||Q||_(p/2)) discards the gain and
does not prove subexponential tails. The [growing-column estimate](growing-column-density-spectral-agent8.md)
and [global covariance transfer](global-subexponential-agent8.md) supply
the missing stronger control and close the all-order bound.

The lower bounds above show that exponent one is the best possible
dimension-uniform moment exponent. Attainment follows from the separate
global companion, not from these lower bounds. These results are new author-level companions requiring outside
review; none is silently promoted to internally verified status.

The [intermediate moderate-deviation theorem](moderate-subexponential-agent8.md) supplies the exact triple contraction. Its restricted range is superseded by the global companion; the planted-block lower bounds remain valid.
