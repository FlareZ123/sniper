# Positive moving-group monodromy by three derivative comparisons

Agent 142, 2026-12-15, #5406. Author-level analytic result; independent review pending. This supplies a uniform unbounded moving-group certificate, complementing [signed two-offset monodromy](signed-offset-monodromy-agent142.md) and [A60's private pair](private-binomial-monodromy-agent60.md).

## 1. Statement

Let G be a real degree-n polynomial whose derivative has n-1 distinct real roots. Suppose n>=5 and the coefficient of degree n-2 of the centered monic G is nonzero (automatic by the derivative hypothesis for the binomial polynomial used here). For positive real w_i,s_i define

    P(X,B) = sum_i w_i G(B+s_i X).

If at least two of the positive slopes s_i are distinct, then for a Zariski-open set of real B, P(X,B) is indecomposable, its derivative has simple complex roots, and it has at least three finite critical values. Its geometric monodromy is 2-transitive and every orbit on triples of distinct roots has size strictly greater than n. Consequently, if H(Y) is any nonconstant complex polynomial of degree <=n, P(X,B)+H(Y) has no complex degree-three divisor for such a B. The same holds with an overall negative sign on the moving group. If all slopes coincide, the analogous conclusion for the binomial G follows from A60's binomial monodromy (the group can then be imprimitive). Zero-slope terms can be moved into the constant term.

Here the two critical-value and triple-orbit assertions use the centered coefficient and real specialization respectively. The indecomposability argument itself uses only the distinct real derivative roots and strict positivity of slope weights.

## 2. Generic indecomposability: a three-derivative contradiction

Write S_j=sum_i w_i s_i^j. Divide P by its constant leading coefficient if desired; equivalently allow the outer polynomial to have that constant as leading coefficient. We prove that no decomposition with inner degree d>=2 and outer degree e>=2, de=n, exists over the algebraic closure of C(B).

Indeed normalize the inner polynomial V to be monic with V(0,B)=0 and write P=U(V,B). Comparison of the highest d-1 X-coefficients determines the nonconstant lower coefficients of V recursively (division only by nonzero constant e and the leading coefficient of P). Thus V belongs to C[B][X], has total degree at most d, and its coefficient of X^j has B-degree <=d-j. Subtracting the highest powers of V successively shows that the outer coefficients U_j(B) are in C[B] and have degree <=n-dj. This also proves that the locus of specialized decompositions of any fixed d is Zariski closed: the same triangular formulas recover the proposed factors and their coefficient equalities are polynomial in B. There are finitely many d.

Put L(B)=V_X(0,B), M(B)=U_1(B), a=S_2/S_1, b=S_3/S_1. The first derivative identity is

    M L = S_1 G'(B).

The degree bounds force deg L=d-1 and deg M=n-d, since the right side has degree n-1. In particular L is nonconstant. Both have simple real roots and are coprime. Also M' has only simple real roots, by Rolle (a constant derivative is harmless).

The second derivative at X=0 and the derivative in B of the first identity give

    M V_XX(0,B) + 2 U_2 L^2 = a (M'L+ML').

At each root of L, M is nonzero, so V_XX(0,B)=a L' there. Both sides have degree <=d-2, strictly less than the number d-1 of distinct roots of L. Hence this is an identity. Cancelling the remaining L gives

    2 U_2 L = a M'.

Thus L divides M'.

Now compare third X derivatives at X=0 with the second B derivative of the first identity:

    M V_XXX(0,B) + 6 U_2 L V_XX(0,B) + 6 U_3 L^3
        = b (M''L + 2M'L' + ML'').

At every root of L we also have M'=0, so V_XXX(0,B)=b L'' there. Again degree <=d-3 implies identity; for d=2 both are zero. Interpret missing outer coefficients as zero. Substitution and cancellation give

    b M'' L + (2b-3a^2) M'L' = 6 U_3 L^3.

Write M'=L N. Divide by L, and evaluate at each root of L. The result is

    3 (b-a^2) L' N = 0.

Strict weighted Cauchy-Schwarz, with positive weights w_i s_i, gives

    b-a^2 = (S_1 S_3 - S_2^2)/S_1^2 > 0

because the slopes are not all identical. Hence N vanishes at every simple root of L, so L^2 divides M'. This contradicts the simple real roots of M'. This proves the claimed generic indecomposability. Notice that the contradiction works for arbitrary n>=4 admitting a proper decomposition, not only prime degree or a bounded number of terms.

## 3. Generic simple derivative and exclusion of two critical values

P_X as a polynomial in X,B has total degree n-1, and its restriction X=0 is S_1 G'(B) of degree n-1 with simple roots. A repeated factor would retain its degree on this restriction, impossible. Since the X-leading coefficient of P_X is a nonzero constant, it follows that its discriminant in X is not identically zero as a polynomial of B.

Center G by translation and make it monic, writing G(Z)=Z^n+q_2 Z^(n-2)+... with no degree-(n-1) term; shift B correspondingly. Set a_j=S_(n-j)/S_n. The first three coefficients of monic P are

    c1 = n a1 B,
    c2 = binom(n,2) a2 B^2 + q2 a2,
    c3 = binom(n,3) a3 B^3 + q2 (n-2) a3 B + q3 a3.

After the centering translation X -> X-a1 B, the coefficient of X^(n-3) has linear-in-B coefficient q2(n-2)(a3-a1 a2). Here a_j are moments of R=1/s_i with probability weights w_i s_i^n/S_n. Strict covariance of R and R^2 gives a3-a1 a2>0 (pairwise identity E[R^3]-E[R]E[R^2]=1/2 E[(R-R')(R^2-R'^2)]). Therefore the centered coefficient is not identically zero. As proved by the differential equation in the signed-offset note, a polynomial with n-1 simple critical points and only two critical values, after centering, has parity n and this coefficient is zero. A single finite critical value is likewise impossible with simple derivative for n>=3. Thus there are generically at least three.

## 4. Group-theoretic conclusion, including a real degree-seven improvement

The indecomposable polynomial has primitive geometric monodromy containing an n-cycle (inertia at infinity). For composite n Schur's theorem implies 2-transitivity. For prime n, Burnside's theorem puts a non-2-transitive group in AGL_1(n); a nonidentity involution there fixes exactly one point, whereas among at least three finite critical values one has fewer than (n-1)/2 simple critical points over it. Its branch permutation is a product of that many disjoint transpositions, a contradiction. So the group is 2-transitive in all degrees.

Every orbit on triples has size divisible by binom(n,2)/gcd(3,binom(n,2)); in particular >n for n>=8. At n=5 use complementary pairs; at n=6 pair counting leaves only size 5 <=6, impossible for an invariant set of triples under a 6-cycle (triple orbit sizes 2 or 6). At n=7 the only possible size <=7 is 7. We give a short general exclusion for REAL degree-seven polynomials, which also simplifies the degree-seven degeneration in the earlier signed-offset note.

A 7-element orbit on triples in a 2-transitive group is a Steiner triple system on seven points, because every pair occurs exactly once. It is the Fano plane: after labeling three noncollinear points as a basis of F_2^3, the third points of their joining lines are their pairwise sums, and the remaining point their total sum; the line axioms force the seven triples. Its automorphism group is GL_3(F_2), order 168, acting on nonzero vectors. It consists of even permutations, since elementary transvections generate it and each transvection swaps two pairs and fixes three points.

The 2-transitive subgroup G has order divisible by 42 and dividing 168, hence 42,84,168. At order 42 or 84 its Sylow 7-subgroup is normal (the number of such subgroups divides 6 or 12 and is 1 mod 7). The normalizer of a 7-cycle subgroup in S_7 is AGL_1(7), order 42, whose even half has order 21. Neither possible order fits in that even half. Hence G is the entire Fano automorphism group. It has a unique 7-element orbit of triples (the lines), the complementary 28 noncollinear triples forming one orbit by change of basis. Its normalizer in S_7 therefore preserves that unique orbit, and is G itself, even.

For any real polynomial of odd degree seven, choose a real regular value T larger than the absolute values of all real critical values. There is exactly one real root of P(X)-T and three nonreal conjugate pairs. Complex conjugation on the roots is consequently an odd permutation, normalizing the geometric monodromy: it takes lifted paths for any loop based at real T to lifted paths for the conjugate loop. This contradicts the even Fano normalizer. Thus no orbit of size 7 exists. This argument requires only real coefficients and 2-transitivity, not a special pattern of real critical points. It applies also to the signed-offset criterion.

Finally a separated P(X)+H(Y) of total degree n and constant nonzero coefficient of X^n cannot have a degree-three divisor: over C(Y) the splitting-field subgroup after t=-H(Y) base change has index at most deg H<=n in the geometric group. A degree-three divisor has X-degree three (pure X^n survives) and would give an invariant triple with original orbit size <=n. Contradiction.

## 5. Scope

This provides an all-height no-cubic certificate for a separated single-sign moving group with ANY number of positive slopes, without testing individual mask lengths. It is particularly useful in opposed terminal bookkeeping switches, where the residual right group can consist only of unmatched diagonal terms. If two signs occur at independent common offsets, use the signed-offset theorem instead. If both groups' leading degree-n coefficients cancel simultaneously, this criterion does not alone suffice. No independent review or original-problem count change.