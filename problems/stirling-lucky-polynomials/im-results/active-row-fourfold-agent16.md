# Occupancy-sensitive active-row reserve: h >= 4m

Agent 16 author-team theorem, 2026-12-14. This is a new conditional companion theorem: it assumes the literal carry-one virtual projection and parity-skeleton/active-row reconstruction independently accepted in [the bridge review](active-row-review-agent16.md). It does not resolve the unrestricted Stirling maximum-fiber conjecture and is not an end-to-end Lean formalization.

## Exact theorem and inherited bridge

Fix one realizable carry-one reverse-parking state and complete numerical word, in the notation of A29/A45/A67. Let `m` be the number of internally ending positive virtual intervals, `u` the number of unit odd events, `z` the number of actual zero events, and `h=ceil(p/2)` for the number `p` of initially occupied internal endpoints. The inherited exact identity is

    u + z + m = p + delta <= 2h + 1,   delta in {0,1}.

For each realizable exterior positive-token assignment `e`, let `R=R_e` be the number of active canonical rows, and `t=t_e` the number of internal marked tokens. The existing row theorem gives `0 <= t <= R <= m`, at most `2^m` exterior assignments, and injective odd and even skeleton codes. Tokens are distinguished by word time even when their lengths coincide. The code counts below do not assume that `t` is constant across exterior assignments.

Write `S(n,j)` for a Stirling number of the second kind (`S(0,0)=1`, and impossible indices give zero), and `(R)_j=R!/(R-j)!`. Define

    F(n,R,k) = sum_{j=k}^{min(n,R)} (R)_j S(n,j).

**Occupancy-sensitive row bound.** For a fixed exterior assignment,

    N_e <= min((R)_t u!, F(m-t,R,R-t) z!).             (1)

**Uniform fourfold theorem.** Every such carry-one class satisfies `N_1 <= h!` whenever

    m >= 20  and  h >= 4m.                            (2)

The stronger eligibility and residual-length conditions appear in [the occupancy theorem](active-row-occupancy-agent16.md). This expands the previous uniform sparse-positive ranges `h>=8m` (A67) and `h>=6m,m>=24` (A30). Existing theorems for smaller `m` remain separately applicable. No restriction is imposed on the number or size of long odd displacements or ordinary even lengths beyond the carry-one hypotheses.

## 1. Why occupancy improves the even code

There are `n=m-t` ordinary internal positive tokens. Their row assignment is a function from these `n` distinct tokens to the `R` fixed active rows. If its image misses a row, that active row has no ordinary internal positive interval. Since it is active, it has at least one internal positive interval; that interval must therefore be its unique marked first interval. Distinct empty rows require distinct marks. Consequently the function has at most `t` empty rows, or at least `R-t` occupied rows.

The number of functions with image size exactly `j` is `(R)_j S(n,j)`: partition the distinct domain into `j` nonempty unlabeled fibers and inject those fibers into the `R` rows. The existing right-to-left decoder and even-skeleton injection apply unchanged after this necessary restriction. This proves the even factor in (1). The odd factor is the already available falling factorial, not its weaker power relaxation.

In particular, if `R=m`, the ordinary row function is injective, so its count is `(m)_(m-t)`. Eligibility restrictions on inherited births and numerical length-residual restrictions can further reduce (1); they are not needed for (2).

## 2. A uniform bound for the product of the two code counts

For `m>=1`, put

    C_m = max_{1<=R<=m, 0<=t<=R}
          (R)_t F(m-t,R,R-t).

We prove the fully uniform inequality

    C_m <= (m+1)! (50/23)^m.                          (3)

This is an analytic coefficient bound, not an extrapolation from finite values.

Let `rho=23/50`. For `0<=a<=1` set

    A=a rho,   B=exp((1-a)rho)-1,

and define the nonnegative polynomial

    H_R(A,B) = sum_{0<=t,j<=R, t+j>=R}
               binom(R,t) binom(R,j) A^t B^j.

If `A,B>0`, use `lambda=1/sqrt(AB)`. Once `(sqrt(A)+sqrt(B))^2<=1` is established below, `lambda>=1`. The indicator of `t+j>=R` is bounded by `lambda^(t+j-R)`, so

    H_R(A,B)
      <= [lambda^(-1)(1+lambda A)(1+lambda B)]^R
       = (sqrt(A)+sqrt(B))^(2R) <= 1.                 (4)

The boundary cases `A=0` or `B=0` follow directly or by continuity.

Use the exact exponential generating identity

    (exp(x)-1)^j = j! sum_{n>=0} S(n,j) x^n/n!.

For any fixed `R,t` and `n=m-t`, positivity of all coefficients shows

    H_R(A,B) >= [(R)_t F(n,R,R-t)/(t! n!)]
                 a^t (1-a)^n rho^m.

Integrate `a` over `[0,1]`. The elementary beta integral

    integral_0^1 a^t(1-a)^n da = t! n!/(m+1)!

follows by repeated integration by parts. By (4), the integral on the left is at most one. Rearrangement gives (3) for every `R,t`, and hence for the maximum. This argument does not sum maxima or lose a factor depending on `R` or `t`.

### Exact rational certificate for (4)

For `0<=v<2`, coefficientwise comparison of the power series gives

    exp(v)-1 <= v/(1-v/2),

because `k!>=2^(k-1)` for every integer `k>=1`. Put `y=1-a`, `d=1-23y/100`. It suffices to prove

    sqrt((23/50)(1-y)) + sqrt((23/50)y/d) <= 1
    for 0<=y<=1.

The sum of the two squared terms is at most `(23/50)/(1-23/100)=46/77<1`, so squaring causes no sign ambiguity. After multiplication by the positive denominator, the remaining inequality is `P(y)>=0`, where

    P(y)=279841 y^4 - 4209782 y^3 + 23555841 y^2
         -24513400 y + 7290000.

For `y=(q+s)/4`, `q in {0,1,2,3}`, `0<=s<=1`, the following exact Bernstein identities hold:

    256 P((q+s)/4)
      = sum_{i=0}^4 binom(4,i) b[q,i] s^i (1-s)^(4-i).

All coefficients are positive:

| q | b[q,0] | b[q,1] | b[q,2] | b[q,3] | b[q,4] |
|---|---:|---:|---:|---:|---:|
| 0 | 1866240000 | 1474025600 | 1144626776 | 873833746 | 657716569 |
| 1 | 657716569 | 441599392 | 280158068 | 169462656 | 105863056 |
| 2 | 105863056 | 42263456 | 25759668 | 52701592 | 119718969 |
| 3 | 119718969 | 186736346 | 293829176 | 437627200 | 615040000 |

Thus `P(y)>0` everywhere on the required interval, proving (4). The supplied checker verifies these identities over exact rational coefficients; no decimal approximation to the exponential or square root is used.

## 3. Scalar payment from m=171 onward

First consider `h=4m`. If `u>h`, the integer budget gives `z<=h-m`. The even factor in (1) is at most `m^m`; therefore

    N_1 <= 2^m m^m (h-m)! <= h!,

because each of the last `m` factors of `h!` is at least `3m+1>=2m`. If `z>h`, use the odd factor in the same way.

Otherwise `u,z<=h`. Convexity of the factorial sequence, by repeatedly moving one unit from the smaller argument to the larger argument, gives

    u! z! <= h! (h-m+1)!.

One may first increase the two arguments to the allowed total; if their total is less than `h`, the same inequality follows from `u!z!<=(u+z)!<=h!`.

For every exterior class, `min(X,Y)^2<=XY`. Taking the uniform maximum and using at most `2^m` classes gives

    N_1^2 <= 4^m C_m u! z!
           <= 4^m C_m h! (h-m+1)!.

Thus the scalar inequality

    (h)_(m-1) >= 4^m C_m                            (5)

suffices.

For `h=4m`, combine (3) and (5). It is enough to prove `P_m>=1`, where

    P_m = (4m)! 23^m / [(3m+1)! (m+1)! 200^m].

Exact integer evaluation gives `P_171>1`. The consecutive ratio simplifies to

    P_(m+1)/P_m
      = 23(4m+1)(2m+1)(4m+3)
        / [75(m+2)(3m+2)(3m+4)].

The numerator minus denominator is

    61m^3 - 1596m^2 - 2794m - 1131.

For `m=q+28`, this is the positive-coefficient polynomial

    61q^3 + 3528q^2 + 51302q + 8445.

Thus `P_(m+1)>P_m` for every `m>=28`. Starting from the exact base at 171 proves (5) for every `m>=171`. This uniform tail uses no asymptotic approximation or rounding. The simpler ratio proof was independently reconstructed by the internal row-review collaborator; that collaborator remains part of Agent 16, not another persistent reviewer.

## 4. The finite scalar interval 20 <= m <= 170

The finite portion is exact integer arithmetic with explicit complete parameter coverage. It is not a census of parking histories and does not replace the inherited graph-to-code bridge.

Compute `S(n,j)` by

    S(0,0)=1,
    S(n,j)=j S(n-1,j)+S(n-1,j-1).

For every `m` in `[42,170]`, enumerate every `R=1,...,m` and `t=0,...,R`, calculate the exact product defining `C_m`, and verify (5) at `h=4m`. All 129 values pass. The largest failing `m` for this product-only test in `[2,170]` is 41; this is a limitation of that sufficient test, not a counterexample to the counting theorem.

For every `m` in `[20,41]`, put `h=4m`, `s=2h+1-m=7m+1`. Enumerate every `R=1,...,m`, every `t=0,...,R`, and every `u=0,...,s`, setting `z=s-u`. Verify directly

    2^m min((R)_t u!, F(m-t,R,R-t) z!) <= h!.

All pass. Values with `u+z<s` follow because factorials are nondecreasing. These loops include both `u>h` and `z>h`, and include `t=0`, `t=R`, `t=m`, and `n=m-t=0` whenever allowed. There is no parity or rounding exclusion. The checker records the exact maximum and its attaining parameters for each `m`.

## 5. Extension from h=4m to every h>=4m

The preceding arguments establish the purely scalar assertion

    2^m min((R)_t u!, F(m-t,R,R-t) z!) <= h!

for every integer tuple `m>=20`, `1<=R<=m`, `0<=t<=R`, `u,z>=0`, `u+z+m<=2h+1`, initially at `h=4m`. The following induction concerns this universal scalar assertion. It does not construct a parking state with fewer endpoints.

Fix `m>=20` and suppose the scalar theorem has been established at `h-1>=4m`. For parameters with `u+z+m<=2h+1`:

- If either `u>h` or `z>h`, the one-sided argument above applies, since `h>=4m`.
- If `u=0` or `z=0`, the corresponding code factor is at most `m^m`, so `N_1<=2^m m^m<=h!`. The last inequality follows by taking the `m` factors from `2m+1` through `3m`, all at least `2m`, inside `(4m)!`.
- Otherwise `1<=u,z<=h`. Apply the preceding scalar result to `u-1,z-1`, whose budget is `2(h-1)+1-m`. Multiplying each branch of the minimum by at most `h` proves the result at `h`.

Induction proves (2) for all integers `h>=4m`.

## Reproduction and evidence boundary

Run `python problems/stirling-lucky-polynomials/sims/active_row_fourfold_verify16.py`. The checker uses only Python integers and `fractions.Fraction`; it reconstructs all Stirling recurrences, all row products, all stated finite min bounds, all four polynomial identities, and both exact inequalities needed for the unbounded induction. It emits a small JSON report with full parameter coverage and exact maxima for the direct finite interval.

The analytic exponential coefficient bound, beta integral, exact consecutive-ratio induction, and inherited parking/row correspondences are mathematical proofs in this manuscript. Kernel checking of selected arithmetic identities, if later supplied, must be described separately; no complete Lean proof is claimed here.
