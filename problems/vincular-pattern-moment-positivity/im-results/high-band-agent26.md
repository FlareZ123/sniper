# Growing high-degree bands of Class 1 shifted Hankel positivity (Agent 26)

Partial results on Deb P1.7.3a, Director #964. The full coefficientwise conjecture remains open. This addresses coefficient degree growing with the entry indices, complementary to Agent 7's fixed-low-degree asymptotic and all-minor cubic theorem. No original-solution count increment.

Let P_n(q) enumerate 1-23 occurrences, P_0=1. For strictly increasing nonnegative row and column lists r,c of common length m, write H(q)=det(P_(r_i+c_j)(q)), M_n=deg P_n=(n-1)(n-2)/2 for n>=1 and M_0=0, D=sum_i M_(r_i+c_i). Put N=r_1+c_1 and B=m(m-1)/2.

**Theorems.**
1. Every coefficient [y^(D-j)]H(1+y) is strictly positive for 0<=j<=D/(64m), at every order m and every pair of index lists.
2. If N>=j+3, the same coefficient is strictly positive, by exact stabilized-deficit factorization.
3. For each fixed 0<eps<1, an explicit sufficient bound N>=C_eps(m^2+1) ensures that every coefficient [y^k]H(1+y) with eps D<=k<=D is strictly positive. In particular N>=B+3m+7 suffices for k>=7D/8. All constants and sufficient inequalities below are effective.

These are unbounded analytic claims, not conclusions from sampled coefficients. The near-top universal band grows as D/m, unlike any fixed-degree theorem.

## 1. Deficit stabilization

Let e_i=i-rank(pi_i in its prefix), the inversion sequence of a permutation; arbitrary sequences 0<=e_i<i correspond bijectively to permutations. The adjacent pair at i ascends iff e_(i+1)<=e_i. On an ascent it contributes i-1-e_i occurrences, otherwise zero. The deficit from M_n is therefore the sum over i=1,...,n-1 of e_i on a nonrise or i-1 on a rise. If the total deficit is d and there is a last rise at i=h, it costs h-1, and all subsequent e_i are nonincreasing. If their final positive index is l, the indices h+1,...,l-1 each cost at least one, so d>=h-1+l-h-1=l-2. Without a rise all entries are zero. Hence the final nonzero index is at most d+2. In particular for n>=d+3 the final entry is zero, and extending by zero preserves the deficit. Conversely every deficit-d inversion sequence at length n+1 has final two entries zero when n>=d+3, so deleting its final zero preserves deficit.

Define A_n(t)=t^M_n P_n(1/t), with nonnegative integer coefficients, and A(t) its coefficientwise stable limit. We have proved the sharper exact stabilization

    [t^d] A_n(t) = [t^d] A(t) for n>=d+3.                   (1)

This improves the support cutoff 2d+2 in Agent 10's deficit count. In particular A_n(0)=1 for n>=3, A_0=A_1=1 and A_2=2.

## 2. Uniform high-band positivity

The normalized final-rank recurrence, with u_(n,d) for final inversion rank d and t=1/q, is

    u_(n+1,e)=sum_(d>=e) t^d u_(n,d)+t^(n-1) sum_(d<e) u_(n,d).

For 0<=t<=1/2, the sum of outgoing normalized weights from rank d is (d+1)t^d+(n-d)t^(n-1)<=1+n t^(n-1). Starting at A_3=1+5t, we obtain for all n>=3

    A_n(t)<=exp(5t+sum_(h>=2)(h+1)t^h)
           <=exp(6t) for t<=1/8, exp(7t) for t<=1/4.       (2)

The sum is t^2(3-2t)/(1-t)^2. In particular each product of m moment factors at t<=1/8 is <=8 exp(6mt): at most three factors have index 2, because both lists are strictly increasing, and every other factor is <=exp(6t). The stable series satisfies the same bounds by nonnegative coefficients and finite-prefix stabilization.

For column permutation sigma write E_sigma=sum_i r_i c_i - sum_i r_i c_(sigma(i)). Sorting inversions by adjacent swaps shows E_sigma>=inv(sigma), since every swap increases the sum by the product of two positive integer differences. For n>=0 the quadratic extension M*_n=(n-1)(n-2)/2 differs from M_n only at n=0. Thus the degree loss Delta_sigma=D-sum_i M_(r_i+c_(sigma(i))) is E_sigma except that if r_1=c_1=0 and sigma(1)!=1 it is E_sigma-1. All losses are nonnegative. At any j with t=j/D (D>0), the contribution of a monomial q^(D-s) to [y^(D-j)] divided by binom(D,j) is

    binom(D-s,j-s)/binom(D,j) <= t^s,

with value zero when s>j. The identity product contributes at least its leading coefficient L, which is 1 or 2. All nonidentity products, in absolute value after the same division, total at most

    sum_(sigma!=id) t^Delta_sigma prod_i A_(r_i+c_(sigma(i)))(t).   (3)

For t<=1/(64m), write F=(1-t)^(-m)-1. Since -log(1-t)<=2t, F<=exp(1/32)-1<=1/31 and exp(6mt)<=exp(6/64)<=32/29, using exp(u)<=1/(1-u) for u<1.

If there is no exceptional zero corner, (3) <=8 exp(6mt) F<1 by the inversion generating function sum_sigma t^inv(sigma)=[m]_t! <=(1-t)^(-m). If r_1=c_1=0, the permutations fixing 1 other than identity have generating sum <=F. For the others,

    sum_(sigma(1)!=1) t^(inv(sigma)-1)
       =(1+t+...+t^(m-2)) [m-1]_t! <=(1-t)^(-m).

The unique term with inv=1 here is the swap of positions 1 and 2. If r_2 c_2>1, it has actual loss >=1, hence (3)<=8 exp(6mt)(t+2F)<1. If r_2=c_2=1, that swap has loss zero and its product bound improves to exp(6mt), since both affected entries have index 1 and every remaining diagonal index is >=4. The identity leading coefficient is then 2, and (3)<=exp(6mt)(1+16F)<2. In all cases the positive identity term strictly dominates the absolute sum of the others. The same proof at t=0 uses 0^0=1; if D=0 the determinant is constant and positive at q=1 (factorial moments, generalized Vandermonde integral). Order m=1 is immediate whenever the claimed coefficient exists. This proves theorem 1.

## 3. Exact factorization and shifted-index bands

Assume N>=3. Let a_i=r_i-r_1, b_j=c_j-c_1, and

    L0=sum_i M_(N+a_i)+sum_j(M_(N+b_j)-M_N).
    Q(q)=det(q^M_(r_i+c_j)).
    Q(q)=q^L0 det((q^a_i)^b_j).

The generalized Vandermonde identity factors the latter determinant as the ordinary Vandermonde times a Schur polynomial. The Schur polynomial has nonnegative monomial coefficients, and q^a_j-q^a_i=q^a_i(q^(a_j-a_i)-1) is coefficientwise nonnegative in y=q-1. Also the leading degree is D (strict rearrangement), and q^d-1>=_y y q^(d-1) for every d>=1. Keeping the highest q monomial of the Schur factor therefore gives

    Q(1+y) >=_y y^B (1+y)^(D-B).                           (4)

Here >=_y means coefficientwise comparison. Notice L0>=m M_N>=N-2 and D=L0+sum_i a_i b_i<=2L0, since the nonnegative quadratic increments of M give L0>=sum_i(a_i^2+b_i^2)/2.

By (1), when j<=N-3 all entries' normalized polynomials equal A(t) through deficit j. The high-degree band of H(q) therefore equals that of the polynomial

    Q(q) sum_(d=0..j) [t^d]A(t)^m q^(-d),

which is coefficientwise nonnegative after shifting: q^L0 absorbs every negative exponent, and the remaining generalized Vandermonde is positive. Equality of the q-degree band implies equality of the y-degree band, because terms of q-degree below D-j contribute nothing. By (4) and constant coefficient [t^0]A^m=1, strict positivity holds when D-j>=B. Indeed M_(N+2(i-1))>=N-2+(i-1), so D>=m(N-2)+B. This proves theorem 2.

For larger bands, fix eps in (0,1), tmax=1-eps, s=1-eps/2, rho=tmax/s<1. We need an explicit K>=1 bounding A_n(s) uniformly in n. Define w_0=1 and recursively

    w_d=max(1,s^d sum_(e<d)w_e/(1-s^d)).

Choose any d0 so that (d+1)s^d<=1 for all d>=d0 (for example test a cutoff after the expression is decreasing). Then w_d never exceeds the preceding maximum for d>=d0. Set W=max_(d<d0) w_d. The first operator of the normalized rank recurrence has weighted column sum <=w_d, while the second contributes at most W n s^(n-1) times each source weight. Consequently A_n(s)<=exp(W/(1-s)^2)=K by multiplying the weighted total bounds. Finite-prefix stabilization implies A(s)<=K as well. A_n and A have nonnegative coefficients and agree through N-3 for n>=N, so for 0<=t<=tmax

    ||A_n-A||_t <=2K rho^(N-2),

where ||f||_t is the sum of absolute coefficients times t^degree. Form the positive polynomial model

    H0(q)=Q(q) sum_(d=0..L0) [t^d]A(t)^m q^(-d).

In the normalized coefficient expansion, telescoping products bounds the replacement of the actual m factors by A^m by 2m K^m rho^(N-2). Truncation at L0 has norm <=K^m rho^(L0+1). For each sigma the degree loss is E_sigma, since N>=3; summing t^E_sigma over permutations gives <=eps^(-m). Thus for k>=eps D, t=(D-k)/D and normalized binomial coefficient comparison as in Section 2 yields

    |[y^k](H-H0)(1+y)| / binom(D,k)
       <= (2m+1)(K/eps)^m rho^(N-2).                      (5)

All statements can be read as formal-series computations through degree D-k, so no negative powers of q are expanded as infinite y-series. The truncation discards only deficit terms; the true model is a polynomial.

By (4), the model's normalized coefficient is >=(k)_B/(D)_B with falling factorials. When D>=2B/eps this is >=(eps/2)^B. Hence explicit sufficient conditions are

    D>=2B/eps,
    (2m+1)(K/eps)^m rho^(N-2)<(eps/2)^B.                 (6)

For fixed eps they follow from N>=C_eps(m^2+1) for a computable constant (take logarithms in the second inequality; D>=m M_N in the first). This proves theorem 3's general claim.

For an elementary sharper concrete cutoff, use eps=7/8, s=1/4, t<=1/8. Formula (2) bounds A_n(s),A(s) by exp(7/4)<6 and A_n(t),A(t) by exp(7t). No truncation error affects degree k>=7D/8 because j<=D/8<=L0. Then the right side of (5) improves to

    12m exp(9m/8) 2^(-(N-2)) <= 2^(3m+6-N).

Here sum_sigma t^E<=exp(2mt), 12m<=2^(m+4), and exp(9/8)<4. At N>=B+3m+7, this is <=2^(-B-1), strictly smaller than the model coefficient ratio >=(1-2t)^B>=2^(-B); D>=2B is immediate from the diagonal degree bound above. This proves the claimed fixed 7/8 fraction.

## 4. Two exact structural obstructions

The unique ordinary Stieltjes continued fraction of the full moment sequence has fifth coefficient

    alpha_5=(q^5-q^4+2q^3+2q+2)/(q^2-q+2).

This follows from the Hankel determinant ratios alpha_(2h-1)=Delta_h^(1) Delta_(h-1)^(0)/(Delta_h^(0) Delta_(h-1)^(1)); at h=3, using P_0,...,P_5 from the last-rank recurrence. Its Taylor expansion at q=1+y begins

    3+3y+2y^2+(3/2)y^3+(1/4)y^4-(3/8)y^5.

Thus an ordinary S-fraction with coefficientwise nonnegative formal-series weights cannot represent these moments. This does not preclude more general path models.

The natural direct proof of adjacent order-2 coefficientwise positivity by pairing two fixed base permutations also fails. With the gap labels and insertion notation of Agent 7, let E(w)=sum_i q^d_i and D(w)=sum_i q^d_i(q^i-q^d_i). For fixed w,z the symmetric pair of two insertions would require coefficientwise nonnegativity of

    (E(w)-E(z))^2+E(w)+E(z)+D(w)+D(z).

Take w=1,2,...,6,16,15,...,7 and z=1,2,...,16. The gap labels of w are seven zeros followed by ten sixes; z has sixteen zeros and one fifteen. The y^5 coefficient of the displayed polynomial is exactly -2506. Hence pointwise symmetrization cannot prove the conjecture. The weighted average over all base permutations could still be positive; this example is NOT a negative Hankel minor.

## 5. Reproducibility and scope

The standard-library exact checker check-high-band-agent26.py uses truncated normalized rank polynomials in a carry-safe integer radix, and signed permutation expansion of minors. Each coefficient magnitude is bounded by m! (max n!)^m, and the radix exceeds twice this bound. Balanced digits recover signed coefficients exactly; binomial transformation checks the stated y-coefficients. Local replay: 2107 exact stabilization checks; 3240 arbitrary minors; 4186 universal high-band coefficients; 1292 fixed-fraction shifted coefficients; 220 stable-band coefficients; two exact structural obstructions. All passed.

Source: Bishal Deb, arXiv:2508.13709v1 (2025) and author-maintained P1.7.3a at https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html, indexed 2026-12-01. The source asks all coefficients of all shifted minors. Targeted searches returned the original question and general production-matrix methods, not these quantitative bands. Full-source/priority details are in the dossier; independent review and separate scoped novelty assessment pending.

The remaining gap is the central/mid-degree region (in particular k growing but k/D small). These proofs do not establish numerical positivity for every q>=1 or the whole shifted coefficientwise conjecture.
