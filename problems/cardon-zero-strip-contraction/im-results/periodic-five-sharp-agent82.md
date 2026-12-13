# Sharp five-zero periodic square loss and polynomial-moment envelopes

Agent 82, 2026-12-13. Author-level companion to the internally verified Cardon classification. Independent review and scoped priority remain pending. No new original-problem count.

## Result

Let P(z)=A product_i sin(b(z-a_i)), with all a_i real, b>0, A real nonzero, and n indexed factors (multiplicities allowed). As in [the previous periodic proof](periodic-coefficient-envelope-agent82.md), m(P)=inf_x[-(P'/P)'(x)] at real nonzeros; c(P) is the uniform squared-width loss on real polynomials, equivalently the squared all-degree realification radius. Both constants scale by b^2. The following extends the previous sharp n<=4 results:

**Theorem.** For n=5, inf_P c(P)/m(P)=13/25. This is a computer-assisted theorem over the entire continuous family, not a floating-point root census. The lower bound reduces to a finite interval covering whose acceptance predicates are exact integer inequalities; the upper bound is analytic. Also, for every n>=3, the moment envelopes below improve or equal the earlier Fejer/Cauchy envelope and give a new general all-degree contraction bound.

## 1. Analytic monotone envelope

Normalize b=1. Put u_i=exp(2 i a_i), Q(w)=product_i(w-u_i), D_j=|[w^(n-j)]Q|, so D_(n-j)=D_j. Let s_j=sum_i u_i^j and U_1=D_1, U_j=min(n,j D_j+sum_(k=1)^(j-1) D_k U_(j-k)). Newton's identities give |s_j|<=U_j and each U_j is nondecreasing in the D_k.

For |v|=1, put y_i=Re(v conjugate(u_i)), and exclude poles y_i=1. Then

    B_P(x)=2 sum_i (1-y_i)^(-1),  v=exp(2 i x).

The prior envelope L_0 is the maximum of n, 2n^2/(n+D_1), and n(l+1)-2 sum_(j=1)^l (l+1-j)U_j (1<=l<n). We add two bounds.

Let t=D_1/n, mu=sum_i y_i/n, and var=sum_i(y_i-mu)^2/n. The exact reciprocal identity

    1/(1-y)=1/(1-mu)+(y-mu)/(1-mu)^2
            +(y-mu)^2/((1-y)(1-mu)^2)

gives, since 1-y<=2,

    B_P(x)>=2n/(1-mu)+n var/(1-mu)^2.

Here |mu|<=t and sum_i y_i^2/n>= (1-U_2/n)/2. Hence

    L_var=2n/(1+t)+n max(0,(1-U_2/n)/2-t^2)/(1+t)^2 <= m(P).       (1)

This formula is nonincreasing in every D_j. In particular it strengthens Cauchy strictly whenever its variance numerator is positive.

More generally, for any real polynomial p, the square identity

    2/(1-y) - [4p(y)-2(1-y)p(y)^2]
       = 2(1-(1-y)p(y))^2/(1-y) >= 0                           (2)

holds for -1<=y<1. Write the bracket as sum_j C_j T_j(y) in the Chebyshev basis (T_j(cos theta)=cos(j theta)). Since sum_i T_j(y_i)=Re(v^j conjugate(s_j)), we have

    L_p=n C_0-sum_(j>=1) |C_j| U_j <= m(P),                     (3)

with U_j=n if j>=n. Every such lower bound is nonincreasing in D, even if some C_j are negative. One can optimize over any fixed collection of p, including all real polynomials, as long as the chosen bound is finite. Thus the supremum of these lower bounds, or a finite maximum, is a valid new coefficient-monotone functional.

For p(y)=a+b y the four coefficients are

    C_0=4a-2a^2+2ab-b^2,
    C_1=4b-4ab+2a^2+3b^2/2,
    C_2=2ab-b^2,
    C_3=b^2/2.

Our finite implementation uses (a,b)=(A,B)/20 for

    (20,10), (16,8), (20,15), (24,12), (25,20),
    (28,16), (30,20), (24,20), (18,12), (18,18).

Let L=max(L_0,L_var,max_p L_p) for these ten p.

The old multiplier/interlacing argument applies verbatim to L. Indeed the normalized Fourier magnitudes never increase under a real linear factor D-a or a quadratic (D-a)^2+q with q<sigma, where sigma=min over nonzero lower modes k of (n^2+k^2)/2 (or n^2 if no lower mode). Under a quadratic with q<L, the previous elementary interlacing argument proves real-rootedness of the transformed periodic symbol, since q<m of the current symbol. Top coefficients remain nonzero. L is therefore invariant as a lower bound along arbitrarily long products, not just finitely many pairs. The finite-frequency dual transfer and width-pencil argument in section 1 of the previous periodic proof give

    c(P)>=min(sigma,L).                                        (4)

The same proof of alternating signs at the consecutive top-frequency extrema also gives c(P)>=sigma whenever the sum of normalized lower cosine amplitudes (including any constant) is at most 1.

## 2. Five-zero interval lemma

For n=5, D_1=D_4=d, D_2=D_3=e. The minimum possible sigma is 13; Bernstein at a global absolute maximum gives m(P)<=25. If d+e<=1, top-frequency dominance proves the desired bound c>=13>=13m/25. Otherwise it suffices to establish the **interval lemma**

    for every five-point unit-circle multiset, either d+e<=1
    or m(P)<=25 L(d,e)/13.                                     (5)

The following finite proof covers the full parameter space, including repeated points and endpoints. See [the complete 66-line checker](../sims/periodic5-envelope.cpp). Reproduction: compile with GCC or Clang using -std=c++17 -O3, run with no arguments, require exit 0 and all 35 quadrant tuples; an optional four-integer argument list restricts the run to one tuple. On the local GCC run: 453255 visited nodes, 226645 terminal boxes, max depth 32, no unresolved box. The run takes under 3 seconds on the local container. Every decision that accepts a box is an integer inequality; floating point only proposes rational curvature test locations and seeds integer square-root rounding, never supplies a bound.

### Exhaustive covering

A common rotation sets one u_i=1. Sort the remaining four by quadrant and increasing rational parameter, representing any point of a closed quadrant by

    u(q,t)=i^q(1-t^2+2 i t)/(1+t^2), 0<=t<=1, q=0,1,2,3.

There are exactly binom(7,4)=35 weakly ordered quadrant tuples. For each, the initial four parameter intervals are [0,1]. Reject impossible ordering boxes if two adjacent parameters in the same quadrant have lower endpoint of the first strictly above upper endpoint of the second. This loses no ordered configurations. Otherwise use the bounds below. If a box is not certified, bisect the longest parameter interval into two closed halves, thus covering the parent. There is no heuristic exclusion. The checker returns failure at the minimum representable interval width if it cannot certify, so a passing run proves the covering.

### Fixed-point enclosures

Let S=2^40; all real interval endpoints are integers divided by S. The unit-circle formula has rational coordinates; use exact signed 128-bit numerator arithmetic and truncate toward zero to get a complex approximation scaled by S. Its Euclidean error in scaled units is less than 2. All coordinate calculations before division have magnitude at most 2 S^3. Complex products of two such approximations incur less than 8 scaled units of error versus the corresponding exact unit-circle product: at most 4+4/S for the input approximation error and less than 2 for output truncation. Integer normceil computes ceil of the Euclidean norm from the exact integer sum of squares; the floating square-root seed is corrected with exact squared comparisons both directions. All rounded positive products are rounded upward by ceil multiplication.

For each varying phase i, the rational midpoint is rounded down to the grid, and its distance to any parameter in its interval is at most (width+1)/(2 S). Since |du/dt|<=2, let delta_i=(width+1)/S bound its chord displacement; the fixed first phase has delta_0=0. At the exact midpoint multiset w_i, put E_1=sum w_i, E_2=sum_(i<j) w_i w_j. Throughout a box,

    D_1<=|E_1|+sum delta_i,
    D_2<=|E_2|+sum_i delta_i |sum_(j!=i) w_j|
                   +sum_(i<j) delta_i delta_j.

These are the elementary expansion and triangle inequality. The code bounds midpoint |E_1| by the rounded vector sum norm +2n, |E_2| by its sum norm +8 binom(n,2), and each excluded midpoint sum by rounded norm +2(n-1), all in scaled units. It caps the results by n and binom(n,2), respectively. Thus de.d/S and de.e/S are certified upper bounds for D_1,D_2. If their sum is <=1 the entire box is dominant. Otherwise monotonicity permits evaluation at these uppers. The routine lower rounds U upward (including each product), each bound on curvature downward, and takes the maximum. In (1), t is rounded up, the variance numerator down, and the two positive fractions separately down. For (3), the exact coefficients have denominator 800 and are evaluated by integer numerator arithmetic. Hence the returned L/S is a lower bound on the actual L(d,e) throughout the box.

### Curvature upper test

The checker proposes a rational unit test point v=u(q,t) near a midpoint or trisection of any gap of the midpoint phases. No accuracy of the angle computation is needed: the actual point tested is exactly the rational parametrization with the resulting clamped integer t. Reject if this point lies on a phase arc (or if any resulting denominator is nonpositive). Otherwise the maximum of Re(v conjugate(u)) on that arc occurs at an endpoint, because the only interior local maximum would require u=v. A quadrant-boundary duplicate at a different q is detected by the endpoint denominator test. The code calculates each endpoint dot product with integer coordinates; the rounding error relative to exact scaled dot product is less than 4+4/S+1<6, so dotupper adds 6. With z an upper bound on the scaled dot product and z<S, the exact curvature term is bounded above in scaled units by ceil(2 S^2/(S-z)). Summing five such terms gives a uniform integer upper bound B. If 13 B<=25 L, then at this same fixed v for every multiset in the box we have m(P)<=B_P(v)<=B/S<=25(L/S)/13<=25 L(d,e)/13. This proves (5) at each accepted box. Every such box is certified with one test point; the point can vary across boxes.

Signed 128-bit intermediates are sufficient: the largest orders are S^3 times constants below 32 (e.g. n times the variance numerator times S^2); all stay below 2^127. Norm squares, dot products and 2 S^2 are smaller. Other signed 64-bit intermediate products involve at most several thousand S and remain below 2^63. No actual floating result enters the bounds, except the checked square-root seed. This also makes minor platform differences in proposed test locations harmless to soundness of any passing run (node counts could differ).

Combining the exhaustive covering with (4) and m<=25 proves c(P)/m(P)>=13/25. Unlike root sampling, boxes cover a continuum and permit coalescing phases.

## 3. Sharpness

For 0<epsilon<1 take P_epsilon=cos(5z)+epsilon cos(z). It belongs to the five-zero periodic family by top-frequency dominance (alternating signs and a degree-five Q). Its c is at least 13, and m tends to 25 as epsilon tends to zero by the Fejer lower bound at l=4, since D_1,D_2,D_3,D_4 tend to zero; Bernstein gives the matching upper bound.

For any 13<q<25 choose an odd integer K so large that d_K=epsilon((q-1)/(25-q))^K>1. Then (D^2+q)^K P_epsilon, up to a nonzero constant, is cos(5z)-d_K cos(z). Writing t=cos z gives t(16t^4-20t^2+5-d_K). The quartic factor is negative at t=1 and positive for sufficiently large real t, hence has a real root t>1; consequently this transformed symbol has a nonreal zero. The dual necessity test of section 1 of the previous periodic proof, with h(z)=(z^2+q)^K and width sqrt(q)<5, yields c(P_epsilon)<=q. Since q>13 was arbitrary, c(P_epsilon)=13. Taking epsilon to zero gives the sharp upper limit 13/25, completing the proof.

## 4. Scope and remaining work

The proof extends the exact periodic sequence to 1, 1/2, 5/9, 1/2, 13/25. For n>=6 the new arbitrary-degree polynomial moment functional remains valid but the sharp constant requires further work; a certificate at n=5 does not prove a universal half-curvature conjecture. The checker is reproducible and exact in its numerical acceptance bounds, but neither the covering algorithm nor the analytic proofs are fully formalized in Lean. No independent review or external novelty decision is claimed. Request independent review of the interval arithmetic and the dual-transfer dependency, and continue higher-order or nonperiodic sharp-loss research rather than reopen the verified original classification.
