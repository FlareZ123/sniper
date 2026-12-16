# Upper-edge coefficient positivity of every fixed-total prefix minor

Agent 34, 2026-12-04, Issue #1303. Analytic companion to [Agent 2's common-prefix connection theorem](fixed-prefix-dual-agent2.md), exact input blob 92e55379bd13b2cad21992d472b135873ccaa9a3, Sections 9--10. This addresses the opposite degree edge from that manuscript's low-r band. It does not settle the polynomial interior, overlapping total ranks, or the full A=0 divided Newton problem.

## Theorem

Fix n>=1 and write B=B_n(q) for the lower-triangular common-prefix matrix in (1)--(3) of the pinned input. For increasing positive row and column lists H=(h_1,...,h_m), J=(j_1,...,j_m), assume j_i<=h_i<=n. Put S=sum h_i, Hmax=h_m, and E0=S-Hmax+m-1. Let D be the true q-degree of det B[H,J].

* Its leading coefficient is the number of maximum-degree vertex-disjoint families in the pinned direct network (with each elementary rise/no-rise edge distinguished). In particular it is strictly positive.
* For every m>=2, the coefficients [q^(D-k)] are nonnegative for 0<=k<=max(3,floor(E0^2/(48 S))). All coefficients with 0<=k<=floor(E0^2/(48 S)) are strictly positive. The first and second subleading coefficients are strictly positive when the degree permits.
* The same upper band is coefficientwise nonnegative after q=1+r (and strict on the corresponding strict band).
* Order-one entries already have all q coefficients nonnegative by (3). Infeasible minors vanish, and the isolated index zero reduces to a positive-index minor or zero.

In the growing-band statement there is no restriction on n, arbitrary gaps, or minor order. For balanced rows with at least two comparable large indices the band grows linearly in their sum; for many rows it can grow quadratically in n. It concerns B, not the degree of the entire mixed Hankel determinant.

## 1. Exact reciprocal weight

Use the positive direct path factorization from Sections 9--10 of the pinned input. For completeness, the network for B^T has endpoint scalars R_j^(-1), C_h^(-1); at layer a the active heights are i>=a. The two upper bidiagonals have diagonal 1-p^(b+i), superdiagonal p^b (p=1/q, b=n-2a+2 then n-2a+1). The third, vertical transfer is W_a(i,k)=p^((1-a)(k-i))/prod_(x=i)^k(1+p^(1-a+x)). Inactive heights have the identity. At q>1 all nonzero path weights are positive. LGV gives the minor as a finite sum over disjoint families with ordered pairing j_i->h_i.

A path j->h is active precisely in layers a=1,...,h, starts each active layer at height i_a>=a, and ends it at height i_(a+1)<=h. Each bidiagonal gives a rise of zero or one; denote the two rises by u_a,v_a. The vertical stage rises s_a>=0 times. Let s=sum s_a. The multiset L consists of the vertical labels d=1-a+x of every visited height x, including its initial and final heights. The multiset U consists of new budgets n-2a+x+1 at each vertical rise x->x+1. Hence |L|=h+s and |U|=s.

The endpoint scalar r powers are -h-j (r=q-1). A bidiagonal no-rise supplies 1-p^m=r q^(-m)[m]_q at old budget m. In total there are h+j+s such no-rises. Through the two bidiagonals the budget decreases by one on a no-rise and stays fixed on a rise, whereas each vertical rise increases it by one. It starts at n+j and ends at n-h; net crossings at each integer level therefore give the exact multiset of no-rise labels {n-h+1,...,n+j} union U. The remaining endpoint factorial [j]! divides the part n+1,...,n+j, leaving the ordinary Gaussian binomial. Thus for an integer exponent e the exact path weight is

    q^e (q-1)^s {n+j choose j}_q
       prod_(m=n-h+1)^n [m]_q prod_(u in U)[u]_q
       / prod_(d in L)(1+q^d).

This independently checks the factorial absorption used here. The exact monomial exponent e of the pinned input is not needed for signs; it is available for computing the maximum-degree objective. All displayed polynomials have leading coefficient one. With t=1/q, the weight is q^dpath times the following normalized reciprocal series, with constant term one:

    R(t)= prod_(a=1)^j (1-t^(n+a))/(1-t^a)
          * (1-t)^(-h)
          * prod_(m=n-h+1)^n(1-t^m)
          * prod_(u in U)(1-t^u)
          / prod_(d in L)(1+t^d).                         (1)

Here dpath is the integer leading exponent of that path, not necessarily nonnegative. Formula (1) uses Gaussian reciprocity and [m]_t=(1-t^m)/(1-t); (1-t)^s from reversing (q-1)^s cancels precisely the extra s geometric denominators. No individual term is assumed polynomial.

For a disjoint family F, let R_F be the product of its reciprocal series and D_F the sum of its leading exponents. Since every R_F(0)=1 and at least one family exists for a feasible minor, the Laurent expansion of the polynomial minor at q=infinity has degree D=max_F D_F and leading coefficient the number of maximizing families. If the first K+1 coefficients of every R_F are nonnegative, the first K+1 true-degree coefficients of the polynomial are nonnegative: a family with deficit D-D_F contributes its coefficient at k-(D-D_F), or zero. This also transfers strict signs from a maximizing family. No numerical sign-to-coefficient inference is used.

## 2. First three nonconstant reciprocal coefficients

The following path bounds are purely combinatorial. Write L_d for the multiplicity of label d in L, U_d for its multiplicity in U, b_d=1 if n-h+1<=d<=n and 0 otherwise, and g_d=1 if j>=d. Then

    L_1 <= h-j+1,
    L_2 <= h-1-max(j-2,0),
    L_1+L_3 <= h-g_2-g_4.                                 (2)

The first two follow because i_a>=j and i_(a+1)<=h, so the first j-1 (respectively j-2) layers cannot visit the given label and the last layer cannot visit label 2. For the third, form the unit-step walk of the relative height i_a-a+1: in layer a make all u_a+v_a+s_a upward unit steps followed by one downward unit step. It starts at j and ends at zero. Let D_d be the count of downward crossings d->d-1 and A_d the count of upward crossings d-1->d. Then D_d-A_d=1_(d<=j), and sum D_d=h. The multiset of all vertices just before a step contains every vertical W visit. Its multiplicity at d is D_d+A_(d+1)=D_d+D_(d+1)-g_(d+1). Applying this at d=1,3 proves (2).

An extra budget at a vertical rise from x has u=n-2a+x+1>=n-a+1; the rise requires a<=h-1. Thus U_1=0, U_2<=1 and U_2=0 unless h=n. Also U_3<=1 and U_3=0 unless h>=n-1: the only feasible layer for label 3 is a=n-2 (at a=n-1 it would require rising from x=n). These bounds include multiple rises in a single vertical column.

For n>=4, factor (1) as prod_(d>=1)(1-t^d)^(-e_d). Only the following exponents matter through degree three:

    e_1 = h+1-b_1-L_1,
    e_2 = g_2-b_2-U_2+L_1-L_2,
    e_3 = g_3-b_3-U_3-L_3.                                 (3)

Here the Gaussian numerator begins at degree n+1, and 1/(1+t^d)=(1-t^d)/(1-t^(2d)). Put E=sum_path e_1, E_2=sum_path e_2, E_3=sum_path e_3. From (2)--(3),

    E >= sum j_i - 1 >= 2,
    E >= S+m-1-Hmax = E0,
    E_2 >= C_2-E,
    C_2 = sum_path(j+1-b_1-b_2-U_2),
    E_3 >= C_3-E,
    C_3 = sum_path(1+g_2+g_3+g_4-b_1-b_3-U_3).             (4)

For the second bound on E, at most one path can visit the vertical label 1 in any layer a, since that is the same network vertex of height a. Thus sum L_1<=Hmax. At most one row is n, two rows are >=n-1, and three rows are >=n-2. The budget bounds show total losses in C_2 are at most 4 and in C_3 at most 6 (at most 5 when m=2). Hence

    C_2 >= m(m+1)/2+m-4,
    C_3 >= 0 for m>=3, and C_3 >= -2 for m=2.

The coefficients of R_F at degrees 1,2,3 are respectively

    E,
    binom(E+1,2)+E_2,
    binom(E+2,3)+E E_2+E_3.

The degree-two coefficient is at least binom(E,2)+C_2>0. The degree-three coefficient is at least

    binom(E,3)+E(C_2-1)+C_3.                               (5)

For m>=3 this is nonnegative. For m=2, C_2>=1. If C_2>=2, (5) is nonnegative because E>=2,C_3>=-2. Otherwise C_2=1 forces J=(1,2) and all four possible losses, in particular H=(n-1,n). Disjointness gives E>=E0=n>=4, so (5) is again nonnegative. This handles the only boundary where individual path coefficients can be negative: the family constraint is essential.

For n<=3 the matrices have all minors polynomial nonnegative. This follows directly by triangular support except the nontriangular 2-minor at n=3, rows (2,3), cols (1,2). For clarity set C=1+q+q^2, D=1+q+q^2+q^3+q^4, E'=1+q^2+q^4. The positive-index matrix at n=3 is

    [ q(1+q^2)C       0          0       ]
    [ q^3 C E'        q^4 C D    0       ]
    [ q^7 C D         q^7(1+q)CD q^9 CD ].

Its exceptional minor is q^10 C^2 D ((1+q)E'-qD)=q^10 C^3 D. At n=2 it is lower triangular with entries qC,q^3C,q^4C; n=1 is (q). This proves the claimed first four coefficients without bounded-index extrapolation.

## 3. Growing high-edge band

Let R_F(t)=exp(sum_(l>=1) a_l t^l), with a_1=E. Counting the factors in (1) with multiplicity gives at most 2j+h+s+(h+s)+h<=5h per path. Every factor (1 +/- t^d)^(+/-1) contributes to l a_l only if d divides l, with magnitude d<=l. Therefore

    |l a_l| <= 5 S l       for l>=2.

Set K=floor(E0^2/(48 S)). The case K=0 is already covered. For K>=1 prove f_k=[t^k]R_F >= (E/(2k)) f_(k-1)>0 for 1<=k<=K. The first coefficient equals E. Given the earlier inequalities, for 2<=l<=k we have f_(k-l)/f_(k-1)<=(2k/E)^(l-1). Write x=2K/E. Since 0<E0<=S and E>=E0, x<=1/24 and x<=E/(24 S). The exponential-series recurrence gives

    k f_k = E f_(k-1) + sum_(l=2)^k l a_l f_(k-l).

The absolute possible negative part divided by f_(k-1) is at most

    5 S sum_(l>=2) l x^(l-1)
      = 5 S (2x-x^2)/(1-x)^2
      <= (240/529) E < E/2.

This closes the induction. Combine with Section 1 to obtain all asserted true-degree q signs. Substituting q=1+r preserves the upper band since each [r^(D-k)] depends only on the q coefficients with degrees D-k,...,D and nonnegative binomial multipliers.

## 4. Scope and reproducibility

This proves an arbitrary-order upper q/r-degree edge for the exact B prefix matrix, not polynomial TN at all degrees. The lower r edge from Agent 2 and this upper edge are complementary; a high B degree does not automatically give the same band width for an entire dual Gram determinant whose summands have different degrees. Overlapping total-rank compensation and interior coefficient signs remain open. No original-problem count increment. No independent review or external-priority assertion.

The proof above is analytic. The small-n display is an exact algebraic check from formula (3) of the pinned input. A useful next step is to determine the maximum-degree nonintersecting family by tropical scheduling in the two-bidiagonal/vertical network, and use degree deficits to compensate the possible negative reciprocal coefficients further into the interior.
