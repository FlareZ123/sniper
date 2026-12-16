# Complete exact generating-function answer for all 31 same-shading distribution classes

**Status:** consolidated candidate solution of the enumeration question in Gao–Kitaev–Li–Li, *Distributions of mesh patterns of short lengths on separable permutations*, arXiv:2610.08865, §5. Agent 14, 1 December 2026. All 31 classes are specified explicitly here by small algebraic equations, closed product/linear-operator sums, or compact q-series equations. The general finite overlay formula also supplies a direct finite coefficient expression for every case, including the intrinsically non-D-finite ones. Independent reviews and external priority remain pending; this is not yet a counted verified solution. The source diagrams remain unavailable, so we use explicit masks rather than claiming a diagram-label crosswalk.

## 1. Complete statement and conventions

A length-two increasing mesh pattern with shading mask m has points (1,1),(2,2) and shaded gaps (i,j) exactly when bit 3i+j of m is one (0<=i,j<=2); for the decreasing pattern use points (1,2),(2,1) and the same shading. For each mask write Z_m(x,t)=sum_{pi nonempty separable} x^|pi| t^occ_m(pi). Add 1 to include the empty permutation. The theorem below gives the entire exact distribution for **every** mask m for which the two orientations have equal distribution, hence includes all 14 original unenumerated classes without needing to identify their source picture labels.

The full equivalence proof in `equivalence-agent14.md` establishes that exactly 124 masks are equal across the two orientations and that they form precisely these 31 classes. For completeness, each row here names the representative and the full mask list:

| Representative | Type | Full same-shading class |
|---:|:---:|---|
|0|N|0|
|2|N|2,8,32,128|
|5|N|5,65,260,320|
|7|A|7,73,292,448|
|16|N|16|
|18|A|18,24,48,144|
|21|N|21,81,276,336|
|23|A|23,89,308,464|
|40|N|40,130|
|42|N|42,138,162,168|
|45|A|45,105,135,195,300,360,390,450|
|47|A|47,203,327,333,357,422,453,488|
|56|A|56,146|
|58|A|58,154,178,184|
|61|A|61,211,376,406|
|63|A|63,219,365,438,455,504|
|97|N|97,133,268,322|
|113|A|113,149,284,338|
|121|A|121,151,316,466|
|170|N|170|
|173|A|173,227,362,398|
|175|A|175,235,430,490|
|186|A|186|
|189|A|189,243,378,414|
|191|A|191,251,367,446,463,487,493,506|
|247|A|247,253,379,381,382,415,445,471,478,499|
|255|A|255,383,447,479,495,503,507,509,510|
|325|N|325|
|341|N|341|
|343|A|343,349,373,469|
|511|A|511|

A means algebraic over Q(x,t); N means non-D-finite in x for every fixed real t>1. This latter obstruction is rigorous: the maximum count grows quadratically and the coefficients at t>1 have super-P-recursive growth. Therefore a demand for algebraic expressions in all 31 cases is impossible, not just an unresolved symbolic elimination issue. The N cases below have well-defined formal q-series expressions, not algebraic solutions.

## 2. Twenty exact algebraic equations (independent of source diagram labels)

For each algebraic representative, the following table specifies Z_m as the **unique** formal root z=x+(1+t)x^2+O(x^3) of sum_{j=0}^d p_j(x,t) z^j=0. Entries in the last column are the coefficient tuple (p_0,...,p_d). All polynomials are given over Q[x,t] (a common nonzero factor is immaterial).

These are exact annihilators obtained from the finite proper polynomial systems in `algebraic-dichotomy-agent14.md`, using the fully reproducible exact elimination/irreducible-factor procedure of `equivalence-agent14.md`. At t=2 the first nonzero coefficient of the derivative P_z(x,t,Z_m) has order <=2 in every table row. Hence its symbolic valuation is <=2, and the same formal-root separation argument shows no second formal series with the stated prefix can solve the equation. Existence follows from the actual occurrence distribution and its finite system, not from numerical root selection. The two common initial coefficients hold for every mesh mask: a singleton has no pair, and at size two exactly one permutation has the chosen orientation and one does not. This makes the table an unambiguous exact answer for all coefficients. The four short nested formulas for masks 18,23,58,113 in the equivalence manuscript provide additional convenient alternatives.

| m | d | (p_0,...,p_d) |
|---:|---:|---|
|7|4|`(8*x^3, 8*x^2*(t*x + x - 2), 2*x*(t^2*x^2 + 3*t*x^2 - 3*t*x + x^2 - 3*x + 5), (x + 1)*(t*x + 1)*(t*x + x - 2), t^2*x^2 + t*x^2 - 4*t*x + t + 1)`|
|18|4|`(2*x^2, x*(t*x + 4*x - 3), 2*t*x^2 + 2*x^2 - 2*x + 1, t*x^2 + t*x + x - 1, t*x)`|
|23|4|`(2*x^2*(t^2*x^2 - 2*t*x^2 - 3*t*x + t + x^2 + 3*x + 1), x*(2*t^2*x^3 - 8*t^2*x^2 + 2*t^2*x - 5*t*x^3 + 15*t*x^2 + 10*t*x - 2*t + 3*x^3 - 6*x^2 - 12*x - 3), 2*t^2*x^2 - t*x^4 + 7*t*x^3 - 17*t*x^2 - t*x + x^4 - 6*x^3 + 10*x^2 + 9*x + 1, -t*x^2 + 3*t*x + 2*x^2 - 6*x - 2, 1)`|
|45|4|`(2*x^2, x*(4*t*x + x - 3), 2*t^2*x^2 + 2*t*x^2 - 2*t*x + 1, t*(t*x^2 + t*x + x - 1), t^2*x)`|
|47|4|`(x/2, (t*x^2 + t*x - 3*x - 1)/2, (2*t^2*x^2 - t*x^2 - 5*t*x + 3*x + 4)/2, (4*t*x - x - 5)/2, 1)`|
|56|3|`(x, t*x + x - 1, t*x, t)`|
|58|2|`(x, t*x - 1, 1)`|
|61|2|`(x*(t^2*x - t*x + t + 1), 2*t^2*x^2 - 3*t*x^2 + 4*t*x - t + x^2 - 2*x - 1, t^2*x^2 - 2*t*x^2 + 3*t*x - t + x^2 - 3*x + 3)`|
|63|2|`(x*(t^2*x - t*x + t + 1)/2, (3*t*x - t - x - 1)/2, 1)`|
|113|2|`(x*(t^2*x^2 - t*x^2 - 4*t*x + t + 4*x), t^2*x^3 - 4*t^2*x^2 + t^2*x - t*x^3 + 2*t*x^2 + 6*t*x - t + 2*x^2 - 6*x, t^2*x - t*x - t + 2)`|
|121|2|`(x*(t^2*x - 3*t*x + t + 2*x), -t*x^2 + 4*t*x - t + x^2 - 3*x, 1)`|
|173|2|`(x, 2*t*x - x - 1, t^2*x - t*x - t + 2)`|
|175|2|`(x, t*x^2 + t*x - x^2 - 1, 2*t^2*x^2 - 3*t*x^2 - 3*t*x + x^2 + 3*x + 1)`|
|186|2|`(-x, -t*x + 1, t*x - x - 1)`|
|189|2|`(x*(t*x - x + 1)^2, (t*x - x + 1)*(2*t*x^2 - 2*x^2 + x - 1), t^2*x^3 - 2*t*x^3 + t*x^2 - t*x + x^3 - x^2 + x + 1)`|
|191|2|`(x*(t*x - x + 1)^2, (x - 1)*(t*x - x + 1), 1)`|
|247|2|`(x*(4*t^2*x^3 - 9*t*x^3 + 4*t*x^2 + t*x + 5*x^3 - 4*x^2 - x + 1), -(x - 1)*(t*x^3 - 5*t*x^2 - x^3 + 5*x^2 - 1), 1)`|
|255|2|`(x*(2*t^2*x^3 - 4*t*x^3 + t*x^2 + t*x + 2*x^3 - x^2 - x + 1), t*x^3 - 3*t*x^2 - x^3 + 3*x^2 + x - 1, 1)`|
|343|2|`(x*(2*t^2*x^4 - 3*t*x^4 - 7*t*x^3 + 10*t*x^2 - 2*t*x + x^4 + 7*x^3 - 10*x^2 + 2*x + 1), 2*t^2*x^5 - 12*t^2*x^4 + 12*t^2*x^3 - 2*t^2*x^2 - 3*t*x^5 + 15*t*x^4 - 2*t*x^3 - 9*t*x^2 + 3*t*x + x^5 - 3*x^4 - 10*x^3 + 11*x^2 - 2*x - 1, 2*t^2*x^2 - 3*t*x^2 - 3*t*x + x^2 + 3*x + 1)`|
|511|2|`(x*(t^2*x^3 - 2*t*x^3 - t*x^2 + t*x + x^3 + x^2 - x + 1), -2*t*x^2 + 2*x^2 + x - 1, 1)`|

Reproduce the table from the exact systems by `python equivalence.py --mask MASK` for each of the 20 representatives (each run produces an exact normalized irreducible polynomial and derivative bound). `mesh_algebraic.py` gives the independent direct coefficient system. Thus the table is checkable without relying on the source's printed formulas or diagram labels.

## 3. Shared one-point record functions and non-D-finite forms

Let F be the unweighted nonempty separable series, the unique formal root with F(0)=0 of F^2+(x-1)F+x=0. Let L=F/(1+F)=(F+x)/2 be the mass of either indecomposable class including the singleton, and I=(F-x)/2 the mass of either nonsingleton root class. For each mask, use its unique alternating n-ary tree (maximal direct or skew root with at least two indecomposable components). Write D and S for the weighted direct-root and skew-root series, Z=x+D+S when there are no catalytic variables; if one-point weights are present, the singleton has the corresponding weight and the ordinary distribution is obtained by setting those weights to 1.

One unweighted auxiliary record series serves several cases. Write A(x,u) for the direct-indecomposable one-point pgf of the count of points with no strictly southwest point (left-to-right minima). Then its singleton contributes xu; at a direct root this count is that of its first component, and at a skew root it is the sum of all child counts. The direct-root pgf is F A (arbitrary nonempty suffix of direct-indecomposable components, whose sequence mass is L/(1-L)=F). Hence put

    B(x,u)=xu+F A(x,u),
    A(x,u)=xu+B(x,u)^2/(1-B(x,u)),
    W(x,u)=(1+F) A(x,u),
    Q(x,u)=B(x,u)/(1-B(x,u)).                                  (1)

These are algebraic; B is equivalently the zero-constant-term root of

    (1+F) B^2 - (1+xu(1+F)) B + xu(1+F)=0.

A is the direct-indecomposable pgf, W the whole-class pgf, Q the nonempty sequence pgf of skew-indecomposable components carrying this record count. Reflection/rotation shows that all four one-corner record counts have the same W over the whole class, and southwest/northeast have the same A over direct-indecomposable permutations. Coefficient notation a_j=[u^j]A(x,u), w_j=[u^j]W(x,u).

For all formal operations below, coefficients are polynomials in the catalytic variables and t at each fixed x-degree. Infinite sums and matrix products are interpreted x-adically; each positive-size sequence or sum over attainable counts is coefficientwise finite. A displayed proper functional system determines a unique formal solution by increasing x-degree, as follows also from its unambiguous n-ary grammar. These systems, and the direct finite coefficient formula of the overlay theorem, are exact enumeration, not finite-prefix guesses.

### 3.1. Masks 325 and 341: explicit record products

For mask 325, a direct root with children indexed 1,...,r has K=U_1 V_r, where U is the southwest record count, V the northeast record count. Skew roots have K=0. The direct-indecomposable endpoint components have pgf A for either U or V by rotation. The middle components are arbitrary direct-indecomposables, with sequence factor 1/(1-L). Hence the full nonempty series is

    Z_325 = L + (1/(1-L)) sum_{i,j>=0} a_i a_j t^(ij).          (2)

For mask 341, both U,V count points with neither southwest nor northeast point. At a direct root U=V=0, at a skew root U,V sum. Define the direct-indecomposable unweighted pgf

    A*(x,u)=xu+(xu+I)^2/(1-xu-I),    b_j=[u^j]A*(x,u).

A direct root with exactly two components has K=U_1 V_2; one with at least three has K=0 because the binary right child is direct and has V=0. Skew roots have K=0. Therefore

    Z_341 = F - L^2 + sum_{i,j>=0} b_i b_j t^(ij).              (3)

Both formulas are direct explicit sums of products of coefficients of small algebraic one-point functions. They contain no unknown occurrence series on the right.

### 3.2. Mask 21: explicit rational expression in algebraic-record q-sums

Here the one-point U count vanishes at direct roots and sums at skew roots, while V is the southwest record count. A direct root's pair count is K_1+U_1 V_2, involving only its first two direct-indecomposable components. A skew root's K is that of its first component, while U sums. Let D(x,t) be the direct-root occurrence series (U=0), and A_21(x,u,t) the direct-indecomposable series with weights u^U t^K. The skew root's first skew-indecomposable component has series xu+D, and its remaining nonempty sequence has the unweighted U-pgf factor

    Q_0(x,u)=(xu+I)/(1-xu-I).

Thus A_21=xu+(xu+D)Q_0. The direct root uses this series at its first component, the unweighted record A at its second, and arbitrary middle/suffix sequence of mass 1/(1-L). Consequently define

    H_0 = sum_{j>=0} a_j Q_0(x,t^j),
    H_1 = sum_{j>=0} a_j x t^j (1+Q_0(x,t^j)).

Then

    D=H_1/(1-L-H_0),
    Z_21 = D + x + (x+D) Q_0(x,1).                             (4)

The denominator has constant term one, so this is an explicit formal expression. It follows directly by solving D=(H_1+D H_0)/(1-L).

### 3.3. Masks 5 and 97: explicit Neumann q-series

For both masks U is the southwest record count; at a direct root it is the first component's U, at a skew root it sums. At a skew root K is the first component's K for mask 5 and the last component's K for 97. Since children are independent ordered choices, their aggregate joint (U,K) series in either case is

    A_m(x,u,t)=xu+(xu+D_m(x,u,t)) Q(x,u),                       (5)

where D_m is the direct-root joint U,K series and Q is (1). For mask 5 a canonical first direct cut gives K=K_left+U_left * size(right). For 97 it gives K=K_left+U_left * V(right), where V is a one-corner record count with whole pgf W. Define linear x-adically continuous diagonal operators on u-series by

    T_5(f)  = sum_{i>=0} u^i [u^i]f(x,u,t) F(x t^i),
    T_97(f) = sum_{i>=0} u^i [u^i]f(x,u,t) W(x,t^i).

The direct equation is D_m=T_m(A_m). Put C=xu(1+Q) and let M_Q denote multiplication by Q. Since T_m and M_Q each raise x-order by at least one, the explicit Neumann sum

    D_m = sum_{r>=0} (T_m M_Q)^r T_m(C),
    Z_m = D_m(x,1,t) + x + (x+D_m(x,1,t)) Q(x,1)               (6)

converges coefficientwise and is exactly the unique solution of (5). The formula contains only the unweighted algebraic record functions and explicitly iterated linear operators, not recursively unknown occurrence series. This also supplies a fast direct evaluation for these non-D-finite cases.

### 3.4. Mask 170: a one-variable partial-theta equation

At a skew root both U,V vanish and K is additive. At a direct root U,V sum, so each direct-indecomposable component contributes U=V=1 if it is a singleton, and U=V=0 otherwise. Its K is the sum of child K's plus binom(r,2), where r is the number of singleton components. Define the formal partial theta series Theta(z,t)=sum_{r>=0} t^(r(r-1)/2) z^r. The skew-root series is S=(x+D)^2/(1-x-D)=Z^2/(1+Z). Enumerating all direct-component sequences, including empty and one-component sequences, gives

    1+Z_170 = (1/(1-S)) Theta(x/(1-S),t),
    S=Z_170^2/(1+Z_170).                                       (7)

Indeed, for each r singleton components, arbitrary skew-root components are distributed in their r+1 gaps, each gap contributing 1/(1-S). This is a single explicit partial-theta equation for Z_170 with zero constant term. At t=1 it reduces to the unweighted separable equation, as required. The right side after subtracting 1 has derivative zero in Z at x=Z=0, giving unique formal solution by coefficient recursion.

### 3.5. Mask 42: one-catalytic partial-theta product equation

At a skew root U=0, V is the first component's V, and K sums. At a direct root U,V sum and K is the sum of child K's plus sum_{i<j} U_i V_j. Each direct-indecomposable component has U=1 if singleton and U=0 otherwise, so only preceding singleton components create cross tolls. Write Z(v)=Z_42(x,v,t) with weight v^V, and put C=Z(1)/(1+Z(1)). The skew-root pgf equals C Z(v): if B(v)=Z(v)-S(v) is the skew-indecomposable pgf, the first component has B(v) and remaining nonempty sequence B(1)/(1-B(1)), so S(v)=B(1) Z(v) and B(1)=C. For r singleton direct components, the r+1 gaps have respectively 0,...,r preceding singletons. Every skew-root component in gap j gets V-weight v t^j, and the singletons themselves contribute (xv)^r t^binom(r,2). Thus

    1+Z(v) = sum_{r>=0} (xv)^r t^(r(r-1)/2)
                         product_{j=0}^r (1-C Z(v t^j))^(-1),
    C=Z(1)/(1+Z(1)),    Z_42=Z(1).                            (8)

The single-catalytic q-product equation is proper: C=O(x), so every appearance of Z on the right multiplied by C has positive x-degree delay, and singleton terms are explicit. It determines the full series uniquely.

### 3.6. Mask 40: twisted product and ordinary endpoint product

Use variables u,v for U,V. At direct roots both sum and K adds the cross toll sum_{i<j}U_i V_j. Define the associative product star on monomials by

    (x^n u^a v^b t^k) star (x^m u^c v^d t^h)
       = x^(n+m) u^(a+c) v^(b+d) t^(k+h+a*d).

Associativity is the identity a*d+(a+c)*f=c*f+a*(d+f). For direct-indecomposable A=xuv+S, all direct sequences of length>=2 give D=sum_{r>=2} A^(star r). At a skew root U is the last component's U, V the first component's V, and K adds. With B=xuv+D,

    S=B(x,1,v,t) B(x,u,1,t)/(1-B(x,1,1,t)),
    D=sum_{r>=2} (xuv+S)^(star r),
    Z_40=(xuv+D+S)|_{u=v=1}.                                 (9)

The two operations exactly encode endpoints and cross tolls. The inverse of 1-A in the star algebra can be used to abbreviate the sum. All terms have at least two factors of positive x-order.

### 3.7. Mask 16: transfer kernel with adjacent products

At a direct root U is the last component's U, V the first component's V, and K is the sum of child K's plus sum_{i=1}^{r-1} U_i V_(i+1). At skew roots U,V,K all add. Let A_{b,a}=[u^a v^b](xuv+S) be the matrix of direct-indecomposable joint counts, and T_{a,b}=t^(ab) the transfer matrix. Then the matrix of direct-root coefficients is

    Dmat = sum_{r>=2} A (T A)^(r-1) = A T A (Id-T A)^(-1).

Interpret D(x,u,v,t)=sum_{a,b} u^a v^b Dmat_{b,a}. With B=xuv+D, the full equations are

    S=B^2/(1-B),  Z_16=(xuv+D+S)|_{u=v=1}.                    (10)

The matrix formula gives exactly one cross factor between successive components and keeps only the two exterior record counts as catalytic endpoints. For each x-degree only finitely many indices can appear in any term containing A, so the infinite matrix notation is a well-defined formal shorthand. Both root equations are proper.

### 3.8. Mask 2: size-shift product with one record variable

Here V=size, U sums at direct roots and is the first component's U at skew roots, and K adds at both signs with direct cross toll sum_{i<j} U_i size_j. On monomials in x,u,t define

    (x^n u^a t^k) star (x^m u^b t^h)
       = x^(n+m) u^(a+b) t^(k+h+a*m).

The same bilinear cocycle argument proves associativity. For A=xu+S, B=xu+D,

    D=sum_{r>=2} A^(star r),
    S=B(x,u,t) B(x,1,t)/(1-B(x,1,t)),
    Z_2=(xu+D+S)|_{u=1}.                                      (11)

This is equivalently a single-record q-shift equation D=sum_i u^i [u^i]A * (xu+D+S)(x t^i,u,t), because the canonical first direct component has weight U=i. Skew K adds and U is inherited from the first child, giving its ordinary product in (11).

### 3.9. Mask 0: the classical q-Schroeder product

Both windows are free, so U=V=size. On monomials in x,t define

    (x^n t^k) star (x^m t^h) = x^(n+m) t^(k+h+n*m).

This star product is isomorphic to the ordinary product under the coefficient transform x^n -> x^n t^(-binom(n,2)) over Q(t), since binom(n+m,2)=binom(n,2)+binom(m,2)+nm. Thus the classical count has the compact system

    D=sum_{r>=2} (x+S)^(star r),
    S=(x+D)^2/(1-x-D),
    Z_0=x+D+S.                                                (12)

This is the well-defined q-Schröder enumeration of increasing pairs (the inversion-count distribution by symmetry). Equations (9)–(12) can all be evaluated with coefficientwise finite convolution and the unique proper grammar; they do not presuppose algebraicity.

## 4. Proof of the root formulas and reproducibility

For clarity, the following table lists the exact n-ary recurrence for the two one-point coordinates and K at a root with children (U_i,V_i,K_i,n_i), i=1,...,r, r>=2. Write UΣ=sum_i U_i, VΣ=sum_i V_i, KΣ=sum_i K_i, N=sum_i n_i, C=sum_{i<j}U_i V_j, C_adj=sum_{i=1}^{r-1}U_i V_(i+1). The singleton has U=V=1,K=0. Every row follows by iteration of the universal binary corner-window recurrence; a direct root is decomposed into its first direct-indecomposable child and the remaining direct sequence, and analogously for skew.

| mask | direct (U,V,K) | skew (U,V,K) |
|---:|---|---|
|0|(N,N,KΣ+C)|(N,N,KΣ)|
|2|(UΣ,N,KΣ+C)|(U_1,N,KΣ)|
|5|(U_1,N,K_1+U_1(N-n_1))|(UΣ,N,K_1)|
|16|(U_r,V_1,KΣ+C_adj)|(UΣ,VΣ,KΣ)|
|21|(0,V_1,K_1+U_1 V_2)|(UΣ,VΣ,K_1)|
|40|(UΣ,VΣ,KΣ+C)|(U_r,V_1,KΣ)|
|42|(UΣ,VΣ,KΣ+C)|(0,V_1,KΣ)|
|97|(U_1,VΣ,K_1+U_1 sum_{i>1}V_i)|(UΣ,V_1,K_r)|
|170|(UΣ,VΣ,KΣ+C)|(0,0,KΣ)|
|325|(U_1,V_r,U_1 V_r)|(UΣ,VΣ,0)|
|341|(0,0,U_1 V_2 if r=2 else 0)|(UΣ,VΣ,0)|

For example at mask 16, V of the remaining direct sequence is V of its first component; hence the binary cross toll is adjacent rather than all pairs. At mask 341, the direct right child contributes V=0 unless it is one direct-indecomposable component. At 97 the skew keep flags select the rightmost component, whereas at 5 they select the leftmost; the aggregate U,K product is nevertheless (5), since U sums and the other components are unweighted K. These are exact all-size identities.

The checker `mesh_qforms.py --check 10` evaluates this n-ary recurrence independently of the binary first-cut DP, and all 110 exact distribution comparisons passed through n=10. The full algebraic equivalence and exact elimination certificates are reproduced by the earlier `equivalence.py` tools. The unweighted record functions and all infinite products above are explicit consequences of the unique decomposition; no equality is inferred merely from those finite checks.

For an entirely nonrecursive coefficient expression even for equations (7)–(12), use formula (1) of `overlay-formula-agent14.md`: a finite sum over r-marked occurrence overlays, rational skeleton factors, binomial inversion and Lagrange extraction. This supplies every coefficient [x^n t^k] of every class, with neither size recursion nor moment recursion. The polynomial-time catalytic coefficient algorithm is faster in general, but the explicit finite formula is useful if the word "enumerate" is intended to rule out an implicit generating-function equation.

## 5. Original open question and remaining status

The source reports 31 same-shading distribution classes and 14 left to enumerate. This manuscript supplies an exact generating-function or direct coefficient answer for all 31: twenty explicit low-degree algebraic equations and eleven exact non-D-finite q-series/product/kernel forms, with proofs and independent executable comparisons. The full 103-class theorem proves the global classification, and the algebraic/non-D-finite result explains why an exclusively algebraic answer cannot exist. The formulas cover every source case regardless of the inaccessible picture labels. The finite-prefix source formula comparison matches 16 distinct displayed expressions; it is not asserted to settle the exact published label correspondence or identify a source error. Independent review, exact source-table crosswalk, scoped external priority, and possible stronger source-specific requirements remain the obligations before incrementing the verified original-problem count.
