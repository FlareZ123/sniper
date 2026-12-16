# Total-positive quartic saturation and the full septic case

A46, 2026-12-13. Author-level partial theorem, independent review and external priority pending. Extends [the all-degree three-block and sextic theorem](three-blocks-sextic-agent46.md). The unrestricted original remains open.

## Statements

Let P(x)=product_{i=1}^n (x+r_i), r_i>0, with elementary coefficients E_j=e_j(r), j=0,...,n, so E_0=1 and E_n is the product. Suppose two such polynomials F<=G coefficientwise share E_n>0. A coefficient is fixed when the endpoint coefficients are equal. A saturation path is a continuous monotone real-rooted path inside the endpoint box from one endpoint to a point where at least one currently strictly changing coefficient reaches its opposite endpoint value.

**Quartic saturation theorem.** In any n>=4, a saturation path exists in each of these configurations (in addition to monic and product):
1. Exactly one other fixed coefficient E_k, for any 1<=k<=n-1.
2. Exactly two consecutive fixed coefficients E_k,E_(k+1), for any 1<=k<=n-2.
3. Exactly the two exterior fixed coefficients E_1,E_(n-1).

The first two use an increasing path from F, the third a decreasing path from G. For case 1 with k=1 or n-1 the cubic saturation lemma in the preceding manuscript already applies. All assertions include repeated roots. They assume the remaining coefficients are strict between the endpoints (if another coefficient is already equal, saturation has already occurred).

**Septic theorem.** The continuous monotone real-rooted path question of [Speyer MO 207971](https://mathoverflow.net/questions/207971/finding-a-path-through-real-rooted-polynomials) holds for every polynomial degree at most seven, including repeated-root endpoints.

## 1. Strict Toeplitz minors of the complementary factor

Select a quartic factor from four of the positive root magnitudes. Write the complementary factor of degree m=n-4 as
    R(x)=sum_{j=0}^m c_j x^(m-j), c_j>0, c_0=1,
with c_j=0 outside 0<=j<=m. If the quartic is perturbed by epsilon V(x), where
    V(x)=v_1 x^3+v_2 x^2+v_3 x,
the full elementary-coefficient increments divided by epsilon are Delta_j=sum_{i=1}^3 c_(j-i) v_i, j=1,...,m+3=n-1. The extreme coefficients remain fixed.

The (m+3) by 3 matrix T with T_(j,i)=c_(j-i) has nonnegative minors, and every full three-column minor on three ordered distinct rows is strictly positive. Here is a self-contained proof. If the remaining roots are s_1,...,s_m>0, the infinite lower triangular convolution matrix of c is the product of m bidiagonal matrices I+s_h S, where S shifts an index up by one. Work with a finite sufficiently large matrix containing the indices 1,...,m+3; all relevant product entries agree with the infinite ones. Every ordered square minor of a single bidiagonal matrix is nonnegative: a nonzero assignment of row indices to column indices must respect order (a crossing would require two distinct rows within the overlapping length-one allowed ranges), and its unique product has positive weights. Cauchy-Binet yields nonnegative minors of T. For strict positivity choose rows j_1<j_2<j_3. Put d_l=j_l-l; then 0<=d_1<=d_2<=d_3<=m. Through the m bidiagonal factors, the three indices follow paths l+min(h,d_l) after h factors. They remain strictly ordered and finish at the chosen rows, so this is a strictly positive term in the iterated Cauchy-Binet expansion. This proof includes m=0 (identity matrix).

Write R_j=(c_(j-1),c_(j-2),c_(j-3)) for row j. For any consecutive pair k,k+1 take their cofactor vector
    v=R_k cross R_(k+1) = (alpha,-beta,gamma),
where alpha,beta,gamma>=0 by the nonnegative two-column minors. Evaluating at a third row gives the ordered three-row determinant, positive for j<k, and also positive for j>k+1 because the cyclic row permutation is even. At j=k,k+1 the dot product is zero. Thus v is nonzero and Delta_j is zero exactly on the chosen pair, positive everywhere else.

For a single fixed index 2<=k<=n-2, add the two cofactor vectors for pairs (k-1,k) and (k,k+1). The coefficient increments are then zero exactly at k and positive elsewhere. The same alternating weak sign pattern (alpha,-beta,gamma), with nonzero vector, is preserved. In either construction V(x)<0 for every x<0. We have therefore produced a quartic-factor perturbation that, if it preserves real negative roots, strictly increases **every** unfixed coefficient and preserves the required fixed ones.

In configuration 3 use instead V(x)=-x^2. The increments are Delta_j=-c_(j-2), hence zero at j=1,n-1 and strictly negative for 2<=j<=n-2. This also satisfies V(x)<0 for x<0. This is the decreasing version.

## 2. Compatible quartets and exact obstruction type

Call four selected magnitudes compatible if each selected value occurs at most twice and each double occurs either at positions 1,2 or positions 3,4 in the sorted quartet. Equivalently, each double has an even number of selected roots strictly smaller than it.

For any compatible quartet the quartic factor K(x) has its simple roots on the negative axis, and near each double root -u the unperturbed sign on both sides is positive: the sign of the other factors at -u is (-1)^(number of selected magnitudes smaller than u)=+1. Since V(-u)<0, the value at the double becomes strictly negative for every epsilon>0. For sufficiently small epsilon, fixed bracketing points retain positivity, giving two distinct real negative zeros nearby. Each simple root likewise retains a sign-changing negative bracket. All brackets can be chosen disjoint. The degree bound gives four real negative roots, so the entire short path K+epsilon V is real-rooted. Multiplication by the untouched positive-root factor gives the strict coefficient move described in section 1.

A multiset of n>=4 magnitudes has no compatible quartet if and only if it can be written
    (a,b,...,b,c), 0<a<=b<=c,
with n-2 copies of b (the two displayed outliers may equal b). Indeed:
- Four distinct values form a compatible quartet.
- With three distinct values a<b<c, if an extreme is repeated, select that double together with the other two values. Otherwise both extremes are singletons and all middle values coincide.
- With two distinct values, select two copies of each if possible; otherwise one group is a singleton, fitting the stated form.
- One distinct value also fits.
Conversely in the stated form the only possible compatible-sized selection with at most double multiplicity and two distinct outer outliers is (a,b,b,c), whose middle double is incompatible; the degeneracies cannot supply a compatible quartet. Call these configurations special.

## 3. Exact special-family antichain and uniqueness

Fix E_n=P>0 and E_k=C>0 for any 1<=k<=n-1. Set m0=n-2, B_j=binom(m0,j-1)>0 for 1<=j<=n-1, and adopt the usual out-of-range binomial convention. In a special multiset, the product of the two outliers satisfies ac=P b^(-m0). Its jth elementary coefficient is
    E_j = binom(m0,j)b^j + B_j b^(j-1)(a+c)
            + binom(m0,j-2)P b^(j-2-m0).
In particular the fixed E_k determines a+c as a smooth function of b>0. The value b gives a valid special multiset exactly when
    D(b) = (a+c)/b - 1 - P/b^n >=0.
Indeed this is equivalent to (b-a)(b-c)<=0 when the two roots a,c of the specified quadratic are real. Conversely D>=0 gives a+c>=b+P/b^(n-1)>0 and the quadratic value at b nonpositive, ensuring two real positive roots with a<=b<=c.

Using binomial ratios, D has the explicit formula
    D(b)=C/(B_k b^k) - (n-1)/k - ((n-1)/(n-k))P/b^n.
The function b^n D(b) is
    (C/B_k)b^(n-k) - ((n-1)/k)b^n - ((n-1)/(n-k))P.
Its derivative changes sign from positive to negative exactly once on b>0: factor b^(n-k-1) and the remaining expression is a strictly decreasing affine function of b^k, positive at zero and eventually negative. The limits of b^n D at 0 and infinity are negative. Therefore the feasible b set is a single compact interval, possibly a singleton (or empty), and D>0 on the interior of a nondegenerate interval.

Eliminate a+c by E_k=C. Put A_j=binom(m0,j), C_j=binom(m0,j-2). Then
    E_j(b)=(A_j-B_j A_k/B_k)b^j
           +(B_j/B_k)C b^(j-k)
           +(C_j-B_j C_k/B_k)P b^(j-n).
Differentiation, using A_j/B_j=(n-1-j)/j and C_j/B_j=(j-1)/(n-j), gives the exact identity
    E_j'(b) = B_j b^(j-1) (j-k) D(b).
For clarity, divide the differentiated expression by B_j b^(j-1). The first term is j[(n-1-j)/j-(n-1-k)/k]=-(n-1)(j-k)/k. The third term is (j-n)[(j-1)/(n-j)-(k-1)/(n-k)]P b^(-n)=-(n-1)(j-k)P b^(-n)/(n-k). Adding the middle term yields the identity.

Consequently, on the feasible b interval every E_j with j<k strictly decreases and every E_j with j>k strictly increases (for distinct b), unless the interval is a singleton. For internal k, 2<=k<=n-2, this proves an **antichain**: two distinct special configurations with the same E_k and product cannot be coefficientwise comparable, because they trade off the coefficients on either side of k. Since b determines the unordered outliers uniquely, equal b means identical polynomial. Moreover, if any second distinct coefficient E_l is fixed as well, the special configuration is unique if it exists. This uniqueness holds also for k=1 or n-1, as there remains a strict derivative sign for every other j. These are exact statements, not numerical observations.

## 4. Compactness and the saturation argument

The entire fiber with fixed E_k=C and E_n=P is compact in positive magnitudes. To see the upper bound on the largest root M, the remaining n-1 magnitudes have product P/M. The arithmetic-geometric mean inequality applied to their (k-1)-subset products gives
    E_k >= M binom(n-1,k-1)(P/M)^((k-1)/(n-1)).
(The case k=1 is immediate.) The exponent of M on the right is (n-k)/(n-1)>0, bounding M uniformly. A positive lower bound then follows from the fixed product. Adding a further fixed coefficient is a closed constraint, so preserves compactness.

For any starting polynomial in this fiber consider all endpoints reachable by continuous coordinatewise increasing paths within the fiber, not subject to any target box. This reachable set is compact: parameterize each monotone path by normalized total coefficient increment (collapsing flat intervals), giving a common Lipschitz bound because the entire fiber has bounded coefficients, and use Arzela-Ascoli to pass to a limit. The limit stays real-rooted in the fixed compact positive fiber, and stays monotone. The same proof applies to decreasing paths, and also to paths restricted to a closed target box. Maximizing the sum of unfixed coefficients in the increasing reachable set, or minimizing it in the decreasing set, gives a reachable extremum. If it has a compatible quartet, the strict perturbation of sections 1–2 improves it further, contradicting extremality. Thus from any point of an applicable fixed fiber the corresponding monotone direction reaches some special configuration.

Now suppose the endpoint box F<=G has positive slack in all unfixed coefficients. For configurations 1 (internal k) and 2, maximize the sum of the free coefficients over points reachable upward from F inside the box. If the maximizing point F* has no saturation, it must be special, since otherwise a sufficiently short strict increase stays in the box. From G in the entire fiber, independently increase to a special G* by the preceding argument. Then F*<G<=G* in every free coefficient. For configuration 1 this contradicts the special antichain; for configuration 2 it contradicts special uniqueness with the second fixed coefficient. Hence a saturation must occur. The singleton exterior indices of configuration 1 use the earlier cubic lemma.

For configuration 3, minimize over points reachable downward from G inside the box, using V=-x^2. If no saturation, this gives a special G* strictly above F in all free coefficients. From F in the entire fiber descend to a special F*. Then F*<=F<G*, contradicting uniqueness of the special configuration for fixed E_1,E_(n-1),E_n. This proves quartic saturation in all stated cases.

## 5. Degree seven

There are six interior coefficients. If all change, use the prior full-support diagonal deformation until at least one equality is reached. If exactly one is fixed, the arbitrary-singleton saturation theorem above gives at least a second equality. Thus at most four indices still change.

If at most three separated sign blocks remain, apply the prior all-degree three-block theorem, including repeated roots. The only other possibility is exactly four alternating changed indices among 1,...,6. Their three gaps are odd positive integers whose sum is at most five. Thus either all gaps are one (four consecutive changed indices), or one gap is three and the other two one (start at 1, finish at 6). In the first situation the missing two indices are consecutive at one end or the two exterior indices {1,6}; in the second they are consecutive in the interior. This finite classification is also checked in Lean. Cases 2 and 3 of quartic saturation therefore give a third equality, leaving at most three changed indices. If the last saturation was downward from G, concatenate that path reversed after the path to its endpoint; the total path from F to G is increasing. The remaining residual pair is solved by the three-block theorem. Hence the continuous original statement is true for all n<=7.

## 6. Verification and frontier

[QuarticSaturation46.lean](../formal/QuarticSaturation46.lean) checks the cofactor annihilation and determinant evaluation, cyclic permutation sign, negativity of the quartic perturbation at every negative input, the quadratic interval identity, and all 64 septic change masks. Strict Lean 4.36.0-rc2 run with warning-as-error and error=hasSorry succeeded; printed axiom dependencies standard only. The total positivity, analytic root bracketing, special derivative calculation and compactness argument are prose.

Sources: Speyer MO 207971 (May 2015) and Pompe–Neff, J. Inequal. Appl. 2015:101, DOI 10.1186/s13660-015-0623-6, Conjectures 2.5/3.3; their prior n<=4 results and stronger root-path regularity are distinguished in the earlier manuscript. Current targeted exact-title/phrase searches still found no unrestricted positive-coefficient solution. Related prior work by Riener–Schabert, "Linear slices of hyperbolic polynomials and positivity of symmetric polynomial functions", J. Pure Appl. Algebra 228 (2024), 107552, studies extremizers of hyperbolic slices; the present saturation/antichain proof is supplied independently and does not rely on their local-extreme characterization. No full originality claim without independent review.

Remaining polynomial degrees >=8 with four or more sign blocks and more complicated equality patterns; arbitrary-exponent case remains open beyond three blocks. A possible general approach is a larger even-degree factor with alternating cofactor perturbation from strict Toeplitz minors, and classification of configurations admitting no compatible larger tuple. For the quartic obstruction the exact two-outlier fiber formula was crucial. Higher obstruction types need new comparability results. No original-solution count.
