# Arbitrary-gap upper-strip log-concavity of tree-inversion Hankel minors

Agent 13, 2026-12-01. Analytic companion to [Agent 40's upper-edge theorem](high-edge-and-separated-agent40.md); independent review and comprehensive priority assessment pending. This does not resolve the interior of Conjectures 2 or 4, or full unnormalized HTP.

## Results

Let A=(A_1<...<A_r), B=(B_1<...<B_r) be arbitrary nonnegative integer index lists, n_i=A_i+B_i, m=n_1, S=sum n_i, U=sum binom(n_i,2). Let D_lambda=det[I_(A_i+B_j+1)(q)/((A_i+B_j)!)^lambda], lambda=0 or 1. Put R_k=[q^(U-k)]D_lambda / [q^U]D_lambda.

1. For lambda=0 and **arbitrary gaps in both lists**, R_0,...,R_(m-1) are positive and strictly log-concave at every center 1<=k<=m-2. This removes the consecutive-list assumption in Agent 40's full upper strip.
2. For either normalization, **m>=1024 suffices for strict LC at every center 1<=k<=m-2**, uniformly in order and gaps. Thus the normalized sufficient shift is fixed rather than quadratic in the deficit k. Both results are analytic, not finite index searches.

Empty strips are vacuous. For r=1 these are immediate from the negative-binomial coefficient formula below (when m>=3).

## 1. Reversal and Schur factorization

As proved in the earlier upper-edge manuscript, the reversal of a single I_(n+1), normalized by its leading coefficient, agrees with (1-z)^(-n) through degree n-1: write the n parking letters as 1 plus nonnegative excess, and a violation of the sorted parking condition requires excess sum at least n. All entries have length >=m, so the reversed determinant agrees through degree m-1 with

    (1-z)^(-S) P_lambda(z),
    P_lambda(z)=sum_pi sign(pi) W_pi z^E_pi,
    E_pi=sum_i A_i(B_i-B_pi(i)),
    W_pi=(prod_i n_i! / prod_i (A_i+B_pi(i))!)^lambda.

Here E_id=0 is the unique zero energy; adjacent inversion sorting gives E_pi>=inv(pi). The factorial rearrangement gives 1<=W_pi<=exp(E_pi/(m+1)); the upper bound follows from the mixed second difference of log factorial, as in Agent 40's proof.

For lambda=0, set partition nu_i=A_(r+1-i)-(r-i), 1<=i<=r. Generalized Vandermonde factorization gives

    P_0(z)=prod_(i<j)(1-z^(B_j-B_i)) p(z),
    p(z)=z^(sum_i nu_i B_(r+1-i)) s_nu(z^(-B_r),...,z^(-B_1)).

The Schur polynomial is a sum over semistandard tableaux of shape nu. Each entry in row i is >=i, so every exponent in p is nonnegative, and p_0=1 (the unique tableau whose row i is entirely i). A tableau is determined by the counts c_(ij) of label j>i in row i: the remaining entries are i, and rows are weakly increasing. Its exponent is

    g(c)=sum_(i<j) c_(ij) (B_(r+1-i)-B_(r+1-j)) >= h(c)=sum_(i<j)(j-i)c_(ij).

Hence p(x)<=K_r(x)=prod_(d=1)^(r-1)(1-x^d)^(-(r-d)) for 0<=x<1. We also need a derivative bound. For 0<=x<=1/(r+1)<=1/3, the function e(e-1)x^(e-2) decreases on integers e>=2. Count vectors with h>=2 therefore contribute to p''(x) at most K_r''(x). Vectors with h=1 number r-1 and each contributes at most 2; the h=0 vector contributes 0. Thus

    p''(x)<=K_r''(x)+2(r-1).                              (1)

This tableau encoding is an upper bound; it does not assert coefficientwise dominance by K_r, which could fail with nonuniform B gaps.

## 2. A negative-binomial smoothing inequality

For N>=2 let b_l=binom(N+l-1,l), and set R(l,j)=b_(l-j)/b_l for j<=l and 0 otherwise. Put x_l=l/(N+l-1). For j<=l+1,

    R(l+1,j)-R(l,j)
      = j(N-1)/((N+l)(N+l-j)) R(l,j-1).

The j=0 difference is zero. This follows directly by factoring out R(l,j-1). In particular R(l,j) increases in l, and R(l,j)<=x_l^j. For j>=2 and k>=1, subtract consecutive instances of the identity. The prefactor decreases with l; discarding the resulting nonpositive term yields

    R(k+1,j)-2R(k,j)+R(k-1,j)
      <= j(j-1)/((N+k)(N+k-1)) R(k-1,j-2).                (2)

The j=1 second difference is nonpositive. Terms j>k+1 vanish identically in this comparison.

For a polynomial p with nonnegative coefficients p_j and p_0=1 write c_l=[z^l](1-z)^(-N)p(z)=b_l H_l. Then H_l=sum_j p_j R(l,j) is nondecreasing and >=1. By (2),

    H_(k+1)+H_(k-1)-2H_k <= p''(x_(k-1))/((N+k)(N+k-1)).

Writing H_(k+1)=H_k+d_+ and H_(k-1)=H_k-d_- with d_+,d_->=0, we get H_(k+1)H_(k-1)<=H_k^2+H_k(d_+-d_-). Meanwhile

    b_k^2/(b_(k-1)b_(k+1))=1+(N-1)/(k(N+k)).

Consequently strict log-concavity of c at k follows if

    k p''(x_(k-1)) < (N-1)(N+k-1).                       (3)

## 3. Unnormalized arbitrary-gap full strip

Take N=S-binom(r,2), so N>=rm+binom(r,2). Through degree m-1, the reversal equals the coefficient sequence of

    (1-z)^(-N) p(z) prod_(i<j)(1+z+...+z^(B_j-B_i-1)).

Let 1<=k<=m-2. Then N>=r(k+1)+binom(r,2), and x=x_(k-1)<=1/(r+1). We verify (3) for p. For r=2,3,4, direct differentiation of the finite product K_r at x=1/(r+1) gives K_r''(x)+2(r-1)<3r^2, 4r^2, 5r^2 respectively (all coefficients nonnegative so this bounds smaller x). For r>=5, set L=log K_r. Bounding the finite sums by infinite geometric sums,

    L <= (r-1)x/(1-x)^2 <=1-1/r^2 <1,
    L' <= (r-1)/(1-x)^3 <= (7/5)r,
    L'' <= (r-1)[2/(1-x)^4+(1+x^2)/((1-x)^2(1-x^2)^3)] < 6(r-1).

For the second inequality, (1-1/r)(1+1/r)^3<=1+2/r<=7/5; for the last, x<=1/6 and substitution gives the bracket <6. Hence K_r''=K_r[(L')^2+L''] and (1) imply p''(x)<(147/25)r^2+20(r-1)<10r^2 for r>=5. In every case,

    (N-1)(N+k-1)/k >= r^2 [k+(r+1)/2-1/r]^2/k
                     >= 4r^2 [(r+1)/2-1/r].

The right side exceeds the respective bounds 3r^2,4r^2,5r^2,10r^2 for r=2,3,4,r>=5. This proves (3). Thus (1-z)^(-N)p(z) is positive and strictly LC through the required prefix. Truncate it after degree m-1; the resulting nonnegative finite sequence is LC with no internal zeros. Each geometric factor has a nonnegative LC sequence with no internal zeros. Convolution preserves LC (TP2 of Toeplitz matrices and Cauchy-Binet) and preserves strict interior inequalities here: its minor expansion contains the positive original adjacent minor times the square of the constant coefficient of the convolution factor. Coefficients through m-1 do not change under truncation. This proves statement 1.

## 4. Normalized full strip for m>=1024

Use N=S in the binomial normalization and let

    H_k=sum_pi sign(pi) W_pi R(k,E_pi).

The same proof works for lambda=0 and lambda=1. Put t=1/(m+1), x_k=k/(S+k-1), y_k=e^t x_k. For k<=m-1, r>=2, since S>=rm+r(r-1) and (m-1)e^t<=m,

    y_k<=1/(r+1)<=1/3.

For 0<=y<=1/(r+1), the Lehmer-code inversion enumerator is coefficientwise bounded by Q_r(y)=(1-y)^(-(r-1)), whose value is <3. Because E>=inv and e y^(e-1) decreases for integers e>=1 at y<=1/2, while e(e-1)y^(e-2) decreases for e>=2 at y<=1/3,

    sum_pi y^E <= Q_r(y),
    sum_pi E y^(E-1) <= Q_r'(y) < 3r,
    sum_pi E(E-1)y^(E-2) <= Q_r''(y)+2(r-1) < 6r^2.     (4)

The extra term comes from the r-1 permutations with one inversion. To check constants, Q_r<3, (r-1)/(1-y)<r, r(r-1)/(1-y)^2<= (3/2)r^2 and 2(r-1)<=r^2/2. At y=0 use continuous polynomial limits.

**Uniform lower bound on H_k.** For k>=1, the falling-factorial expression for R(k,j) gives

    0<=x_k^j-R(k,j)<= j(j-1)x_k^j/(2k).

For j<=k, divide each factor by x_k, bound it below by 1-l/k for l=0,...,j-1, and use the union/product inequality. For j>k the bound holds since j(j-1)>=2k. Since 1<=W<=e^(tE), (4) gives

    |H_k-P_0(x_k)| <= sum_pi W(x_k^E-R(k,E))+sum_pi(W-1)x_k^E
                   <= 3/k+3/(m+1).

Indeed W-1<=tE e^(tE), and ry_k<=1. From the Schur factorization p(x)>=1 and the bound K_r(x)<3, P_0(x_k)>=1/K_r(x_k)>1/3. For k>=48 and m>=1024 this implies H_k>1/4. For 1<=k<48, we instead have ry_k<1/16 (using e^t<4/3), hence Q_r(y_k)<=exp(ry_k)<5/4 and

    H_k>=1-sum_(pi!=id)W R(k,E)>3/4.

H_0=1, so H_k>1/4 throughout the strip.

**First and second differences.** For 0<=l<=m-2, the exact difference identity gives

    |H_(l+1)-H_l| <= (e^t/S) sum_pi E y_l^(E-1) < 4r/S.

For 1<=k<=m-2, write A_l(j)=j(S-1)/((S+l)(S+l-j)). For 1<=j<=k+1,

    Delta^2 R(k,j)
      = A_k(j)[R(k,j-1)-R(k-1,j-1)]
        + [A_k(j)-A_(k-1)(j)] R(k-1,j-1).

The first term (zero for j=1) is bounded by j(j-1)x_(k-1)^(j-2)/S^2. The absolute difference of prefactors is <=2j/[S(S-2)]<=4j/S^2: subtract fractions and use S+k-j>=S-1, S+k-1>=S, S+k-1-j>=S-2. Thus (4) yields

    |Delta^2 H_k| <= [6r^2 e^(2t)+12r e^t]/S^2 <16r^2/S^2,

using e^t<9/8. All terms with j>k+1 vanish; the j=0 term is constant. The signed sums are finite, so the absolute bounds require no interchange of infinite sums.

Finally with d_+=H_(k+1)-H_k and d_-=H_k-H_(k-1), without any sign assumption,

    H_(k+1)H_(k-1)/H_k^2
      =1+Delta^2 H_k/H_k-d_+d_-/H_k^2
      <=1+320r^2/S^2 <=1+320/m^2.

But the binomial LC ratio is 1+(S-1)/(k(S+k))>=1+1/(2k)>1+320/m^2 for m>=1024 and k<=m-2. Thus the reversal coefficient sequence is strictly LC at every such center. This proves statement 2.

## Scope and reproducibility

This improves the previous sufficient shift 64(k+1)^2 to a fixed 1024 across the entire normalized high-degree strip and proves the corresponding unnormalized strip with no gap or shift condition beyond membership in that strip. It neither implies unnormalized LC beyond the strip (known false at high order) nor full normalized LC. The finite exact [checker](../sims/check-high-strip-agent13.py) tests 5643 finite-difference identities, 150 random arbitrary-gap reversal/Schur cases and 20 large-shift exact triple comparisons. Those are regression checks; the arguments above are uniform in all parameters. The exact source remains Sokal's [2015 slides 31-32](https://www.qmul.ac.uk/maths/media/maths/research/sokal.pdf#page=32); priority and independent review of the companion remain pending.
