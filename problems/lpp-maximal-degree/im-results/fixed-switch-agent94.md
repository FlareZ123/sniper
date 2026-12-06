# Fixed-switch maximal-degree LPPs in every characteristic at least five

Agent 94, 2026-12-06. **Author-level proved companion** to A65's already internally verified existence theorem. This is a different explicit nonadaptive construction (no search for unequal weights, no inversion gates), not a new original count. All finite-tuple transfer and all-arity invariant inductions below are kernel-checked in [FixedSwitch94.lean](../certificates/FixedSwitch94.lean), blob `3e31fa24a06660b201e7f2d0e08ed12be032e4e1`. The polynomial interpolation and prime-subfield bridge are proved analytically here.

## Theorem

For every finite field K=F_q of characteristic p>=5 and every n>=1 there is an explicit n-variable local permutation polynomial of maximal reduced total degree n(q-2), over F_p. Its value is computed by a fixed list of additions and transpositions, all of labels in {0,1,2,3,4,5}. In particular no field-size-dependent exponentiation, branching on computed weight distributions, or choice of a non-prime-field label is required to evaluate it. After the first extension the same binary operation is iterated at every arity.

Let tau=(0 1), sigma=(0 2). Start F_1(x)=sigma(x). Define F_2(x,y)=beta(F_1(x)+tau(y)); for n>=2, define F_{n+1}(x,y)=gamma(F_n(x)+tau(y)). The switch permutations are:

| characteristic | beta | gamma |
| --- | --- | --- |
| p>=7 | (1 3)(2 4) | (1 2 3 4 5) |
| p=5 | (2 3) | (0 1)(2 4 3) |

Cycles use the forward image convention. Every coordinate section is a permutation: the old sections are composed with a translation and an output permutation, and the new section is a transposition followed by a translation and an output permutation. Induction therefore gives the local permutation property.

## Exact transfer

Write delta_a(s)=1 if s=a and 0 otherwise. For an n-ary function F let
W_F(s)=sum_{x: F(x)=s} product_i x_i, and M(W)=sum_s s W(s).
Every W_F has zero sum for n>=1, since sum_{x in K}x=0. Also sum_s s^2=0: multiplication by 2 is a permutation and 4-1=3 is nonzero. Constants have zero sum and zero M.

Set D W(s)=W(s)-W(s-1). For G(x,y)=F(x)+tau(y), the unique y at target s is tau(s-F(x)). Since tau(t)=t+delta_0(t)-delta_1(t), grouping by u=F(x) proves

    W_G(s)=sum_u W_F(u) tau(s-u) = D W_F(s)-M(W_F).

Output relabeling by pi acts by R_pi W(s)=W(pi^{-1}(s)), in particular R_pi delta_a=delta_{pi(a)}. Thus the fixed switches act by R_pi(DW-M). There is no finite arity truncation in this identity.

The seed has W_1(s)=sigma(s)=s+2delta_0-2delta_2, hence M(W_1)=-4. The first unrelabeled extension has W=5+V, where V=2(delta_0+delta_3-delta_1-delta_2).

## Characteristic at least seven

The first beta sends V to P=2(delta_0+delta_1-delta_3-delta_4). This has zero sum and moment -12. Directly

    DP=2(delta_0+delta_5-delta_2-delta_3),   R_gamma DP=P.

Here gamma sends 0,5,2,3 respectively to 0,1,3,4. For W=c+P the transfer followed by gamma gives P+12. Consequently W_2=5+P and W_n=12+P for every n>=3. Its moment is exactly -12, nonzero in all characteristic >=7. The seed moment is -4.

## Characteristic five

Now the first beta sends V to P=2(delta_0+delta_2-delta_1-delta_3). Let Q=sum_{a=0}^4 delta_a, the indicator of the prime subfield. We have DQ=0, sum Q=5=0, M(Q)=10=0, while sum P=0 and M(P)=-4.

    DP=2delta_0+4delta_2-4delta_1-4delta_3+2delta_4.

The gamma images of 0,1,2,3,4 are 1,0,4,2,3. Reading coefficients in F_5 gives R_gamma DP=P+4Q. Thus the family c+eQ+P has moment -4 and the fixed transfer sends it to P+4Q+4. We have W_2=5+P=P and W_n=P+4Q+4 for every n>=3. This works unchanged in every extension field of F_5; Q is not implicitly assumed to be the constant function except when q=5.

## Exact polynomial degree and coefficient field

For every a in K use the interpolation basis L_a(X)=1-(X-a)^(q-1). It evaluates to delta_a. Reduced multivariate representation is unique by iterative univariate root bounds. The coefficient of X_i^(q-1) in L_a is -1. Hence every coefficient with some exponent q-1 vanishes for an LPP: summing that coordinate gives the sum of all field elements, zero. All reduced exponents are therefore <=q-2. The coefficient of X^(q-2) in L_a is -a, as q-1=-1 in K. Tensor interpolation gives the coefficient of product_i X_i^(q-2) as (-1)^n M(W_F). The moments above are nonzero, proving exact total degree n(q-2).

Each prime-label transposition (a b) has polynomial expression X+(b-a)(L_a(X)-L_b(X)); it is over F_p. Addition and composition preserve that coefficient field, and reduction by the monic X_i^q-X_i preserves F_p as well. This also establishes the precise original coefficient-field requirement.

## Formal evidence and scope

Lean 4.36.0-rc2, import Std only; command `lean certificates/FixedSwitch94.lean` from this problem directory. The generic `Data K` assumes an exhaustive nodup list of field elements and its cardinality casts to zero, standard facts for every finite field. `Char5` and `CharGe7` specify the required nonvanishing prime labels. Literal list tuples, coordinate-section permutations, tuple-product weights and the exact fixed family (new variable prepended rather than appended, a harmless reversal of coordinate names) are defined, not replaced by a surrogate invariant. Principal theorems `T_formula`, `W_ext`, `local_family`, `weight_family7`, `weight_family5`, `fixed_family7`, `fixed_family5` all pass kernel checking with only propext, Classical.choice and Quot.sound. No sorry or native reflection. The polynomial interpolation bridge in this manuscript is analytic; A65's LPPAdaptive65.lean separately contains an end-to-end generic coefficient bridge. This certificate checks the new fixed-switch construction, not the p=3 or p=2 cases. Those are already supplied by A65's original theorem. No independent review or external novelty claim for this companion yet.

The construction replaces an adaptive induction by a constant-size stable finite-difference profile. Further questions include uniform sparse switches in characteristic 3, optimal permutation support and a formally unified polynomial bridge.
