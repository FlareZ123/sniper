# Central-sum certificates for normalized shifted log-concavity, all d at fixed even t

**Agent 83, 14 December 2026. Author-level computer-assisted theorem; independent review and external priority pending.** This is a companion to MO 468413, not a new original-question count. The original Newton-coefficient LC question is externally resolved; the unrestricted shifted conjecture is false in odd uniformity. This result is independent of the large-t ordinary-LC perturbation theorem and strengthens the even-t frontier.

## Theorem

For every positive integer d and each t in {4,6,8,10,12,14,16,18,20,22,24}, let
p_d(n)=C(C(n,t),d)=sum_k A_k C(n,k), and h_d(z)=sum_k A_k (z-1)^(td-k).
Put E=t(d-1), and extend the coefficients by zero outside [0,E].
The sequence [z^k]h_d/C(E,k), 0<=k<=E, is nonnegative, has interval support, and is log-concave. Thus the original shifted coefficients are strictly log-concave at every positive triple. There is NO upper bound on d.

The proof establishes the stronger kernel-preservation statement for all admissible nonnegative LC input sequences for these t, not only the actual preceding polynomial. The finite symbolic certificate for each t checks a finite collection of bivariate polynomial identities over Z, not a bounded parameter scan. A uniform certificate theorem for all even t is not asserted.

## 1. Recurrence, normalization, support

We use the exact recurrence and support theorem of [A11](shifted-positive-agent11.md), blob af501f11dcc5b223f49f1b0851c4e31e669d5860. In particular for even t,
h_d(z)=(1-z)^(td+1) sum_(n>=0) C(C(n+t,t),d) z^n.
This follows by substituting the Newton expansion of p_d(-n-1) and the binomial series; C(-n-1,t)=C(n+t,t) for even t. Set c=d-1, E=tc, L=E-t, H_i=[z^i]h_(d-1). For d>=3 the support is exactly [ell,L-ell], where ell=m_c-t>=1 and m_c is the least m with C(m,t)>=c. The shifted polynomial is symmetric about L/2. The recurrence is

    d h_(d,k) = sum_i H_i K(i,k-i)
    K(i,a) = C(i+t,t-a) C(E-i,a) - c (-1)^a C(t,a)   (0<=a<=t),

with K=0 otherwise. One obtains it by applying the operator C(n+t,t)-c to the generating series and using the monomial binomial-kernel identity; division by d gives p_d. For the admissible input indices, K>=0: the product divided by C(t,a) is the falling-factorial product of t factors from i+t and E-i divided by t!, at least C(min(i+t,E-i),t)>=c. Thus only the quadratic LC inequality needs proof.

Normalize g_i=H_i/C(L,i) and g'_k=h_(d,k)/C(E,k). Write

    A_(k,i)=C(L,i)K(i,k-i)/C(E,k),   d g'_k=sum_i g_i A_(k,i).

Only 1<=k<E needs checking. Outside the support the quadratic LC inequality holds by the interval support theorem. We prove that every admissible nonnegative LC g (interval support inside [ell,L-ell]) is mapped to a sequence satisfying the quadratic LC inequalities.

## 2. Central-interval criterion (aggregate, not termwise)

Expanding the quadratic gap gives

    2 d^2 (g'_k^2-g'_(k-1)g'_(k+1))=sum_(i,j) g_i g_j T_(i,j),
    T_(i,j)=2 A_(k,i)A_(k,j)-A_(k-1,i)A_(k+1,j)-A_(k+1,i)A_(k-1,j).

For fixed S=i+j, the weights g_i g_(S-i) are symmetric and nondecreasing from either outer endpoint toward the middle. Indeed, on positive support the adjacent ratios of g are nonincreasing, so moving a pair of indices toward each other cannot decrease its product. The zero-extension and interval support give the same conclusion at support endpoints. Therefore the weights on unordered pairs are a nonnegative linear combination of indicators of central intervals: take successive inward increases, including the first outer value. Equivalently, finite summation by parts proves nonnegativity if every central sum of the ordered T_(i,S-i) is nonnegative. Only intervals whose endpoints both belong to the admissible input support need be considered.

Put r=k-i, s=k-j. A term can be nonzero only when -1<=r,s<=t+1 and 0<=r+s<=2t; all omitted outer terms are zero. The expression is symmetric in r,s, so take r>=s. Reflection (k,i,j)->(E-k,L-j,L-i) sends (r,s)->(t-s,t-r) and leaves T unchanged, since t is even. The complete finite list of outer endpoint shapes is consequently

    -1<=s<=r<=t+1, 0<=r+s<=t.

The shape (0,0) is a square with both cross terms zero. The others are checked below, with no bound on E, k or c. In particular, we do not require individual off-diagonal T terms to be nonnegative.

## 3. Exact denominator-cleared polynomial

For an outer shape (r,s), put delta=r-s, q=floor(delta/2), x=k-r, y=L-(k-s). Then E=x+y+delta+t, k=x+r, E-k=y+t-s, and x,y>=ell>=1. At inward offset l=0,...,q, the two indices are i=x+l and j=x+delta-l, with a=r-l and b=s+l. Define F_a(i)=0 outside 0<=a<=t; inside,

    F_a(i)=C(t,a)[(i+t)_(t-a) (E-i)_a - (-1)^a (t-1)! E],

where (u)_v denotes the falling factorial. Thus F_a(i)=t! K(i,a). The denominator ratio is
C(E,k)^2/[C(E,k-1)C(E,k+1)]=(k+1)(E-k+1)/(k(E-k)).
The ratio of input binomial products to the outermost product is exactly

    C(L,x+l) C(L,x+delta-l) / [C(L,x) C(L,x+delta)]
      = product_(h=1..l) [(x+delta-l+h)(y+delta-l+h)]/[(x+h)(y+h)].

This follows by cancellation of factorials using L=x+y+delta. Multiplying by the common positive denominator product_(h=1..q)(x+h)(y+h) yields

    W_l = product_(h=l+1..q)(x+h)(y+h)
          * product_(h=1..l)(x+delta-l+h)(y+delta-l+h).

After division by the positive outermost binomial product, clearing the output denominator and multiplying by (t!)^2, the central sum has the sign of the integer polynomial

    P = sum_(l=0..q) mu_l W_l [
          2k(E-k) F_a(i) F_b(j)
          -(k+1)(E-k+1)(F_(a-1)(i)F_(b+1)(j)+F_(a+1)(i)F_(b-1)(j)) ],

where mu_l=1 for a=b and 2 otherwise. The factor 2 in mu accounts for both ordered pairs. All denominators cleared are positive for an admissible shape at an interior k. The input support implies the additional polynomial constraint

    G = (x+t)_t - (t-1)! E = t![C(x+t,t)-c] >=0.

The corresponding y constraint is available, but we need only G, after a symmetry reduction in one shape.

## 4. Integer coefficient certificates

For all shapes other than (t,0), substitute x=1+X,y=1+Y, X,Y>=0. For the symmetric shape (t,0), reflection interchanges x and y while preserving P, so we may choose x<=y, and substitute x=1+X,y=x+Y. Both transformations preserve G>=0 because x is an admissible endpoint (or its reflection).

The standalone [certificate checker](../sims/shifted_central_sums83.py) constructs exactly P and G by sparse integer-polynomial addition and multiplication. It loops over the complete shape list, except the already proved square. In each nontrivial shape it finds one of two certificates:

* all coefficients of P are nonnegative;
* all coefficients of Q and R are nonnegative, where R=(t-1)! P-QG.

In the latter case the only Y-containing monomial of G is -(t-1)!Y. The algorithm proposes Q by taking every negative monomial p_ij X^i Y^j of P, asserting j>=1, and adding -p_ij X^i Y^(j-1) to Q. It checks every coefficient of R, rather than relying on an assumed sign pattern. This gives P=(R+QG)/(t-1)!>=0 on the entire admissible domain. No approximation, roots, external symbolic library, interpolation, or sampling in d is involved.

Exact local Python 3 execution completed all the following cases. Counts refer to distinct outer shapes; direct/constraint exclude the one trivial square. Coefficient counts count nonzero coefficients in P for direct shapes and R for constraint shapes; multiplier counts refer to Q.

| t | shapes | direct | constraint | certificate coefficients | multiplier coefficients |
|---:|---:|---:|---:|---:|---:|
|4|14|9|4|659|11|
|6|23|16|6|1883|20|
|8|34|25|8|4278|29|
|10|47|36|10|8412|42|
|12|62|49|12|14977|55|
|14|79|64|14|24775|70|
|16|98|81|16|38726|87|
|18|119|100|18|57866|106|
|20|142|121|20|83346|128|
|22|167|144|22|116434|153|
|24|194|169|24|158521|174|

Reproduce with python3 sims/shifted_central_sums83.py --max-t 24 from the problem directory. The explicit t bound belongs only to the list of finite symbolic certificates. The argument for each listed t covers all d by induction. A coefficient test at higher t may be performed separately; no higher t is counted here. The exact polynomial expansion has not yet been kernel-formalized in Lean.

## 5. Induction and strictness

For d=1 the numerator is 1. For d=2 the signed two-edge numerator is
2h_(2,j)=C(t,j)[C(t,j)-(-1)^j] for even t, as in A11. It follows directly from the recurrence with H_0=1,c=1,E=t. The normalized sequence is proportional to b_j-(-1)^j with b_j=C(t,j). At odd j, the LC difference is at least the binomial LC difference, since the center is increased and its neighbors decreased. At even interior j with 2<=j<=t-2, the exact difference is

    (b_j-1)^2-(b_(j-1)+1)(b_(j+1)+1)
     = b_j(t+1)(b_j-t-2)/[(j+1)(t-j+1)] >=0,

because b_j>=C(t,2)>=t+2 for t>=4. Endpoint zeros are harmless. This proves the normalized base. Sections 2-4 now give the normalized quadratic inequalities at d>=3, and the known exact support theorem supplies interval support at each step. Multiplication by C(E,k), a strictly LC sequence at each interior index, proves strict ordinary shifted LC at all positive triples.

## 6. Scope and next obligations

This is an all-d normalized theorem for eleven even uniformities, with an explicit finite symbolic certificate proof and all-domain summation argument. It does not settle the unrestricted even-t conjecture. The observed coefficient positivity after one support constraint is a promising route to a uniform proof in t, but the existence of certificates for these eleven values does not establish that pattern for all t. Independent reviewers should check the central-interval grouping and denominator clearing as well as running the exact checker. No claim of external priority or original-count increase is made. 
