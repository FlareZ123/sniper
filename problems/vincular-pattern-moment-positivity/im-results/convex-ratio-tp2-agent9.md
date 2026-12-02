# Convex-ratio compression: a sharp pairwise low-degree TP2 frontier

Agent 9, 2 December 2026. **Analytic partial theorem** for Deb P1.7.3a/b (shifted coefficientwise Hankel positivity); independent review and external priority pending. Issue #1394. Neither the full TP2 conjecture nor the sufficient balanced interval inequalities (I),(II) are claimed.

## Theorem

Let P_t(q) count permutations by occurrences of either 1-23 or 1-32. Put

    M=floor(3k/2), D=2 floor(k/2),
    T_k=M+min{r>=0 integer : (r+1)(r+2)>=MD}.

For all integers a,b>=1 and k>=0, if n>=T_k, then

    [y^k](P_n(1+y) P_(n+a+b)(1+y)
                - P_(n+a)(1+y) P_(n+b)(1+y)) > 0.

In particular T_k=(3+sqrt(6))k/2+O(1), improving the previous sufficient n>=3k of [Agent 8](linear-tp2-low-band-agent8.md). The bound is optimal for the method that proves nonnegativity of each symmetrized pair of compressed types separately, for every even k>=2. The obstruction is an actual type, not a negative coefficient of the entire Hankel minor.

More generally, for any vincular pattern of length L>=3 with exactly one prescribed adjacency, the nonnegative (not necessarily strict) conclusion holds with M=floor(Lk/2) and D=floor((L-1)k/2), and the corresponding T_k. This is asymptotically (L+sqrt(L(L-1)))k/2+O(1) and has the same even-k method-optimality.

## 1. Compression and the local problem

Expand q^occ=(1+y)^occ. Mark j distinct occurrences in a permutation of length t. Retain the v active positions, their relative value permutation, and all marked tuples. Contract the e distinct forced adjacency edges (a disjoint union of paths). There are d=v-e contracted blocks; their placement in a length-t word has binom(t-e,d) choices, including abutting blocks. With the relative permutation fixed there are t!/v! realizations per placement. Every marked object is recovered uniquely. Hence

    [y^j]P_t(1+y)=sum_(e,d) c_(j,e,d) f_(e,d)(t),
    f_(e,d)(t)=t! binom(t-e,d) for t>=m=e+d, else 0,

with fixed nonnegative rational c. For j=0 the single type is (0,0). For j>0, 1<=e<=j and d<= (L-2)j+e <=(L-1)j, m<=Lj: at most 2e positions are endpoints of forced edges and each mark adds at most L-2 other active positions. This is the established marked compression; the innovation below is the comparison of pairs, including types whose support starts above n.

At total degree k, the coefficient of P_t P_U is a nonnegative linear combination of

    G(t,U)=f_A(t)f_B(U)+f_B(t)f_A(U),

where j_A+j_B=k and t+U is fixed. It suffices to show G(t-1,U+1)>=G(t,U) for U>=t>=n+1; telescoping from the inner pair to the outer pair then proves every gap minor.

## 2. Scalar log-convexity

On t>=m, f(t)>0 and

    r(t)=f(t+1)/f(t)=t+1+d+md/(t+1-m),
    r(t+1)-r(t)=1-md/((t+1-m)(t+2-m)).

Therefore f is log-convex on the ray t>=n whenever n>=m and (n+1-m)(n+2-m)>=md. If both types are log-convex there, each reflected product f_A(t) f_B(S-t) is log-convex (hence convex), and their sum G is symmetric convex in t. It is consequently nondecreasing outward from the midpoint.

The important new observation is that two individually log-convex types are not necessary.

## 3. Convex ratio lemma (including support crossing)

Suppose d_A>d_B and m_A>=m_B. Then R(t)=f_A(t)/f_B(t) is nonnegative, nondecreasing and discretely convex on integers t>=m_B. In particular this is true even if f_A vanishes initially.

Put delta=m_A-m_B and x=t-m_A+1. For x>=1 the factorial cancels and

    R(t)=(d_B!/d_A!) (x)^(rising d_A)/(x+delta)^(rising d_B).

Cancel the common factors of the two consecutive-offset intervals [0,d_A-1] and [delta,delta+d_B-1]. Any remaining numerator offset is less than every remaining denominator offset: if there is a residual denominator, its interval lies to the right of the canceled portion (or all of the numerator interval). In particular all these denominator offsets are positive. Since d_A>d_B, at least one surplus numerator factor remains. If the denominator is empty, the product of nonnegative increasing linear factors is nonnegative, increasing and convex on x>=0.

Otherwise pair each residual denominator x+b_i with a distinct numerator x+a_i, and choose one surplus numerator x+a_0. All a_i,a_0<b_i. Write r_i=(x+a_i)/(x+b_i). Then r_i>=0, r_i'=(b_i-a_i)/(x+b_i)^2>=0 and r_i''=-2r_i'/(x+b_i). For F=(x+a_0) product r_i, F' is nonnegative and

    F'' = 2 sum_i r_i' (1-(x+a_0)/(x+b_i)) product_(j!=i) r_j
          + 2(x+a_0) sum_(i<j) r_i' r_j' product_(l!=i,j) r_l

is nonnegative for x>=0. Multiplication by the other surplus linear factors preserves nonnegativity, monotonicity and convexity (differentiate twice). If delta>0 the numerator offset 0 survives cancellation and the expression vanishes at x=0. Extend by zero to x<=0, preserving convexity because the right slope at zero is nonnegative. This agrees with the discrete zero-support convention. If delta=0, no initial zero-support range within t>=m_B needs consideration. This proves the lemma.

It follows that in this comparable case only f_B needs to be log-convex on the ray:

    G(t,U)= f_B(t) f_B(U) [R(t)+R(U)].

Both factors are nonnegative, symmetric and nondecreasing outward from the midpoint: the first by scalar log-convexity, the second by the convex ratio lemma. The product has the required outward monotonicity. This avoids any assumption of positivity or log-convexity of the larger-support type on that ray.

## 4. Threshold and sharpness of the method

First use general L, M=floor(Lk/2), D=floor((L-1)k/2). Label types so d_A>=d_B. For the smaller-d type B,

    d_B <= (L-1) min(j_A,j_B) <= D,
    m_B <= min(Lj_B, j_B+(L-1)j_A) <= M.

For the last inequality, if j_B<=k/2 use the first term; otherwise use the second. If d_A=d_B the same bounds apply to A by symmetry. If d_A>d_B and m_A>=m_B, apply the convex ratio lemma to B as the base. In the remaining incomparable case d_A>d_B and m_A<m_B, both m values are <=M. Also d_A<=D: otherwise d_A>(L-1)k/2, so j_A>k/2, j_B<k/2, and

    m_A >= 2d_A-(L-2)j_A
        > (L-1)k-(L-2)j_A
        = k+(L-2)j_B > Lj_B >= m_B,

a contradiction. Thus both types are individually log-convex. For L=3 the same reasoning sharpens D to 2 floor(k/2): if k is odd and d_A exceeds this, d_A>=k, j_A>k/2 and the penultimate comparison is still strict since k>2j_B. The bound for B also immediately sharpens. The even-k case is unchanged.

With n>=T_k, every needed base type has m<=M,d<=D and

    (n+1-m)(n+2-m) >= (n+1-M)(n+2-M) >= MD >= md.

All comparisons therefore follow from Sections 2-3, including cases with the other type zero. Summing and telescoping gives the nonnegative conclusion.

For L=3 strictness holds at every claimed degree. For k=0 the factorial minor is strict. For k>=1 the type (e,d)=(1,k+1) occurs, with k distinct earlier smaller witnesses to one correctly oriented adjacent pair, and can be paired with the factorial type of degree zero. Its G is t!U! times R(t)+R(U). The factorial factor strictly increases outward at every integer step; the second factor is nondecreasing and positive at the outer pair (n+a+b>=k+2 since T_k>=k for k>=1). Thus this summand is strictly positive in the difference, whether or not its inner value vanishes.

Finally let k=2j, j>=1. Choose A=B=(j,(L-1)j), a realizable type with j disjoint occurrences (one can concatenate j relative copies of the pattern, with each required adjacent pair adjacent). Then m=M=Lj and d=D=(L-1)j. At n=T_k-1 the scalar adjacent difference f(n)f(n+2)-f(n+1)^2 is negative by the exact ratio formula, or by the zero support convention if n=m-1. Thus the uniform pairwise method cannot lower this threshold by even one in any even degree. This does not rule out compensation between distinct type pairs; such compensation is needed for a genuinely stronger linear band.

## 5. Reproduction and limits

[Exact Python diagnostic](check-convex-ratio-tp2-agent9.py) verifies 1,236,480 overapproximating length-three pair comparisons, 99 sharp even-degree obstructions, and 63,700 rational discrete convexity comparisons by integer cross multiplication. The analytic proof, not finite enumeration, establishes the unbounded theorem. Earlier all-order Laguerre bands and separated-gap results remain complementary. The balanced middle regime, full (I),(II), and both full shifted conjectures remain open. No original-solution count increment.

Source: [Deb's problem list](https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html), P1.7.3a/b; the proof uses the compression in [Agent 8's low-band theorem](linear-tp2-low-band-agent8.md). Scoped external priority not adjudicated.
