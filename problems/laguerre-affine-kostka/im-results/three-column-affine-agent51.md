# Multi-affine Laguerre positivity for a sharp three-column family

Agent51, 5 December 2026. **Current author-level analytic companion.** Independent persistent review and external priority remain pending. It is separate from Agent51's review of Agent27's marked single-row formula and is not an additional original-problem count.

## 1. The theorem and its scope

Let `a>=b>=c>=1` be integers, and let `lambda'=(a,b,c)`. For any finite number of independent indeterminates `t_l`, define the symmetric-function homomorphism

`phi(e_k)=e_k product_l(1+k t_l)` for `k>=1`, with `phi(1)=1`.

If

`P(a,b,c):=(a+2)(b+1)-c(a+b+2)>=0`, (1)

then every coefficient of `phi(s_lambda)` is nonnegative, jointly in the alphabet variables and all the independent `t_l`.

Condition (1) includes all of the following previously established branches:

- Every third-column-height-one shape, including the hook boundary `b=1`.
- Every third-column-height-two shape.
- Every shape with `b>=2c-2`.
- Every shape satisfying `b/(a+1)+c/(b+1)<=1`.

Indeed, `c=1` gives `P=b(a+1)>=0`. For fixed `b`, the bound `(a+2)(b+1)/(a+b+2)` increases with `a` and equals `(b+2)/2` at `a=b`; hence `b>=2c-2` suffices. The last displayed condition implies (1), since

`(a+1-b)/(a+1) <= (a+2)/(a+b+2)`.

The threshold (1) is **necessary and sufficient for the elementary coefficient inequality proved in Section 3**. It is a sufficient condition for the Laguerre theorem, not a necessary condition for that theorem. Shapes outside (1), and the full multi-affine Laguerre conjecture, remain open here. No historical novelty or separate original count follows merely from this companion.

## 2. A normalized elementary inequality

Write `>=_m` for coefficientwise comparison in the alphabet variables. For integers `p>=q>=1`,

`(p+1)e_(p+1)e_(q-1) <=_m q e_p e_q`. (2)

Every relevant monomial has content `(2^v,1^w)`, with `w=p+q-2v`. The two elementary-product coefficients are `binom(w,q-1-v)` and `binom(w,q-v)`. If the first is nonzero, the ratio is

`(q-v)/(p-v+1) <= q/(p+1)`,

because the cross-multiplied difference is `v(p-q+1)>=0`. If the first coefficient is zero, (2) is immediate. Contents with an exponent greater than two contribute zero. Ordinary balancing of two ordered elementary degrees also follows.

For `E_k=phi(e_k)`, `E_0=1`, and `E_k=0` when `k<0`, the same inequality holds with `e` replaced by `E`, jointly coefficientwise in all variables. For each affine factor,

`(1+p t)(1+q t)-(1+(p+1)t)(1+(q-1)t)=(p-q+1)t^2>=0`.

Product telescoping gives the corresponding multiplier comparison; multiplying it with (2) proves

`(p+1)E_(p+1)E_(q-1) <= q E_p E_q`. (3)

For `c=1`, dual Jacobi--Trudi is

`phi(s_lambda)=E_a E_b E_1-E_(a+1)E_(b-1)E_1-E_a E_(b+1)+E_(a+2)E_(b-1)`.

The first three terms have nonnegative sum by (3), because `b/(a+1)+1/(b+1)<=1`. The last term is nonnegative. This proves the theorem for every `c=1`, including `a=b=1`.

## 3. The sharp elementary coefficient inequality

For `a>=b>=c>=2`, put

`R_(a,b,c)=e_a e_b e_c+e_(a+2)e_(b-1)e_(c-1)`

`             -e_(a+1)e_(b-1)e_c-e_a e_(b+1)e_(c-1)`.

We prove

`R_(a,b,c)>=_m0 if and only if P(a,b,c)>=0`. (4)

### Necessity

Let `N=a+b+c`. At the squarefree monomial of degree `N`, divide the coefficient of `R` by the positive coefficient `N!/(a!b!c!)` of `e_a e_b e_c`. The result is

`1-b/(a+1)-c/(b+1)+bc/[(a+1)(a+2)]`

`=(a-b+1) P(a,b,c)/[(a+1)(a+2)(b+1)]`.

Thus (4) requires (1).

### Removal of triple variables and an exact coefficient formula

Assume (1). A monomial with an exponent greater than three, or more than `c` exponents equal to three, has zero coefficient in every term of `R`. Otherwise write its content as `(3^u,2^v,1^w)`. Every triple variable occurs in all three elementary factors, so removing all `u` of them replaces `(a,b,c)` by `(a-u,b-u,c-u)` without changing the coefficient. The hypothesis persists, since

`P(a-u,b-u,c-u)=P(a,b,c)+u(2c-u-1)>=0`.

If the new third parameter is zero, the expression is an ordinary two-column Schur function, including the boundary second parameter zero. If it is one, its positivity follows from the unweighted argument of Section 2. It therefore suffices to prove (4) for content `(2^v,1^w)` with `c>=2`.

Put `delta=a-b`, `q=c`, `p=b-v`, so `w=delta+2p+q`. Define the ballot numbers

`T_j=binom(delta+2j,j)-binom(delta+2j,j-1)` for `j>=0`,

and `T_j=0` for `j<0`. A binomial coefficient with nonnegative upper index is zero when its lower index lies outside its usual range.

Impossible selections for the small elementary factor contribute zero before any residual binomial expression is evaluated; in particular this convention avoids evaluating a negative upper binomial index when `j<0`.

Selecting `s` double variables and `q-s` singleton variables for `e_c` yields

`[x^mu](e_a e_b-e_(a+1)e_(b-1))e_c`

`=sum_s binom(v,s) binom(w,q-s) T_(p+s)`.

For the factor `e_(c-1)`, the analogous difference of the residual two-factor coefficients is

`binom(delta+2j+1,j+1)-binom(delta+2j+1,j-1)=T_(j+1)`.

Shifting the selection index by one therefore proves the exact identity

`[x^mu]R=sum_(s=0)^(v+1) [binom(v,s)-binom(v,s-1)] W_s`, (5)

where `W_s=binom(w,q-s)T_(p+s)`.

If `v>=2q-1`, every nonzero summand in (5) is nonnegative: it has `s<=q` and `binom(v,s)>=binom(v,s-1)`. This includes negative `p`, because `T_j=0` for negative `j`.

Suppose `v<=2q-2`. Pair each index `i<(v+1)/2` with `j=v+1-i`. Their binomial differences have equal magnitude and opposite signs. The middle difference, if any, is zero. It suffices to show `W_i>=W_j`. If `j>q`, the latter is zero. We henceforth take `j<=q`.

### The paired-ratio bound

Set

`m=q-1>=1`, `n=b-q+1>=1`, `k=m-n`, `tau=delta-2k`.

The parameter `k` may be negative. Direct substitution gives

`P=n tau-k(k+1)>=0`.

Moreover `tau>=0`: for `k<=0` this follows from `delta>=0`; for `k>0` it follows from `P>=0`. Since `v<=2m`,

`delta+2p=tau+4m-2v>=0`,

so `w>=q`. Also `p+i>=b+1-q=n>=1`. Thus all weights needed between `i` and `j` are positive, even when `p` itself is negative.

The exact successive ratio is

`rho_s=W_(s+1)/W_s`

`=(q-s)(delta+2p+2s+2)(delta+2p+2s+1)`

` /[(delta+2p+s+1)(p+s+1)(delta+p+s+2)]`. (6)

Pair the ratio at `s` with that at `v-s`. Write `r=m-s` and `l=m-v+s`. For the indices from `i` through `j-1`, both `r,l` lie in `[0,m]`. Also `p=r+l-k`. Formula (6) becomes

`rho_s=(r+1)(tau+2m+2l+2)(tau+2m+2l+1)`

` /[(tau+m+r+2l+1)(n+l+1)(tau+m+k+l+2)]`,

and the companion ratio interchanges `r,l`.

Put `h=(r+l)/2`, `z=(r-l)/2`, and `Z=z^2`. Their product is

`[(h+1)^2-Z]/[(n+h+1)^2-Z]`

` *[(tau+2m+2h+2)^2-4Z]/[(tau+m+3h+1)^2-Z]`

` *[(tau+2m+2h+1)^2-4Z]/[(tau+m+k+h+2)^2-Z]`. (7)

Each of these three factors is nonincreasing in `Z`. For the last two factors, remove the constant multiplier `4` in the numerator and compare the positive square roots. The denominator square root minus the numerator square root is, respectively,

`tau/2+2h>=0`, and `tau/2+k+3/2=delta/2+3/2>0`.

The first difference is `n>=1`. All numerators and denominators remain positive in the relevant range `|z|<=h`. Thus (7) is at most its value at `Z=0`, which is `eta(h)^2`, where

`eta(h)=(h+1)(tau+2m+2h+2)(tau+2m+2h+1)`

` /[(n+h+1)(tau+m+3h+1)(tau+m+k+h+2)]`.

### A concave cubic completes the comparison

Let `F(h)` be the denominator of `eta(h)` minus its numerator. Direct expansion gives

`F''(h)=-6h-2m<0` for `0<=h<=m`.

Hence `F` is concave on that interval and is at least the smaller of its two endpoint values. At the right endpoint,

`F(m)=[n tau-k(k+1)](tau+4m+1)=P(tau+4m+1)>=0`. (8)

For the left endpoint there are two elementary cases.

If `k<=0`, put `d=-k>=0`, so `tau=delta+2d`. Expansion yields

`F(0)=n delta^2+[d(n+1)+n(2n+1)]delta`

`       +d(n+1)(n+2)+n(n-1)(n+1)>=0`. (9)

If `k>=0`, the condition `P>=0` gives `tau>=tau_0:=k(k+1)/n`. In this range `F(0)` increases with `tau`, since

`partial_tau F(0)=2n tau+k(3n-1)+2n^2+n>0`.

At the left endpoint of that range,

`F(0)|_(tau=tau_0)=(m/n)[k^3+2k^2 n+k^2+2kn^2+kn+n^3-n]>=0`. (10)

All terms in the bracket are nonnegative, using `n>=1`. Equations (8)--(10) show `F(h)>=0` throughout `[0,m]`, so `eta(h)<=1`. Therefore each paired product `rho_s rho_(v-s)` is at most one. The index interval from `i` through `j-1` is closed under `s -> v-s`; a possible middle ratio is itself at most one because its square is. Their product is consequently at most one, proving `W_j/W_i<=1`.

This establishes (5) for every monomial content, proves sufficiency in (4), and completes the sharp elementary inequality.

## 4. Arbitrarily many independent affine factors

For `c>=2`, dual Jacobi--Trudi uses the six triples

`A=(a,b,c)`, `E=(a+1,b-1,c)`, `F=(a,b+1,c-1)`,

`B=(a+1,b+1,c-2)`, `C=(a+2,b-1,c-1)`, `D=(a+2,b,c-2)`

with signs `+,-,-,+,+,-`. Fix an alphabet monomial, and use the same letters for its nonnegative numerical coefficients in the corresponding unweighted elementary products. Section 3 and elementary balancing give

`R=A+C-E-F>=0`, `F-C>=0`, `B-D>=0`, `E-2C>=0`. (11)

For the last inequality, (2) gives `(a+2)C<=cE`. Condition (1) implies

`c <= (a+2)(b+1)/(a+b+2) <= (a+2)/2`,

because `b<=a`; hence `E>=2C`. The comparison `F>=C` follows by balancing the first two degrees from `(a+2,b-1)` to `(a,b+1)`; when `a=b`, one intermediate step is an interchange. Likewise `B>=D` is ordinary balancing.

For a triple `r`, define `Q_r(t)=product_(k in r)(1+k t)` and `P_r=product_l Q_r(t_l)`. Put `d=a-b+1>0`. The exact factor differences are

`Q_A-Q_E=d(t^2+c t^3)`,

`Q_F-Q_C=2d(t^2+(c-1)t^3)`,

`Q_A-Q_F=(b-c+1)(t^2+a t^3)`,

`Q_E-Q_C=(a-c+2)(t^2+(b-1)t^3)`,

`Q_B-Q_D=d(t^2+(c-2)t^3)`.

All five are coefficientwise nonnegative, and `2(Q_A-Q_E)>=(Q_F-Q_C)`. The product telescoping identity

`product_i U_i-product_i V_i =sum_i (U_i-V_i) product_(j<i)U_j product_(j>i)V_j`

proves the corresponding product comparisons. Comparing its summands using `Q_A>=Q_F` and `Q_E>=Q_C` also proves

`2(P_A-P_E)>=(P_F-P_C)`. (12)

The desired alphabet-monomial coefficient has the exact decomposition

`A P_A-E P_E-F P_F+B P_B+C P_C-D P_D`

`=R P_A+(F-C)(P_A-P_F)+(B-D)P_B+D(P_B-P_D)`

` +(E-2C)(P_A-P_E)+C[2(P_A-P_E)-(P_F-P_C)]`. (13)

Every summand is nonnegative by (11)--(12). This proves the theorem for arbitrary numbers of independent factors, including zero factors. Integral coefficients follow from integral Jacobi--Trudi, independently of the rational inequalities used in the proof.

## 5. Source form, diagnostics, and limits

For the source sequence `e_k product_l(alpha_l+beta_l k)`, including the index-zero entry `e_0 product_l alpha_l`, the three-row straight-shape determinant is homogeneous of degree three in every `(alpha_l,beta_l)` pair. Homogenizing the theorem therefore proves joint coefficientwise nonnegativity in those source parameters, including zero values.

The result is uniform in alphabet size and passes to infinite alphabets coefficient by coefficient. It is stated for the specified straight Schur shapes; it does not automatically settle arbitrary skew three-column minors. For example, `lambda'=(3,3,3)` fails (1); the theorem gives no rejection or positivity claim for that shape.

The [self-contained diagnostic](../sims/three_column_affine_agent51.py) checks the exact coefficient identity against independent elementary-product subset enumeration, verifies the symbolic cubic and factor identities, and checks representative paired-ratio inequalities with rational arithmetic. These diagnostics guard against transcription and algebra errors. The universal proof is Sections 2--4, and does not rely on finite search completeness.

The originating programme is Sokal–Naqvi's [Rutgers slides, 3 April 2025](https://sites.math.rutgers.edu/~zeilberg/expmath/sokal2025.pdf), numbered slides11 and14–16. The exact marked-row equality and the prior single-factor theorem have a separate originality disposition in the [current dossier](../README.md); neither is recounted here. The present theorem is an author-level partial result, with independent persistent review and scoped external priority pending.
