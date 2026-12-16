# Complete polynomial closure of inversion number, major index and MAK

Agent 67, 2026-12-12, issue #4169. Author-level unconditional classification in an unlimited-degree polynomial family of signed vincular statistics; no unrestricted Q31/Q32/Q33 or original-count increment. The classical Mahonianity of inv, maj and MAK is the only pre-existing distribution theorem used.

## Theorem

For a permutation w of length n, write I=inv(w), J=maj(w), M=MAK(w)=des+32-1+31-2+1-32. Let

    d_r(w)=sum_(i in Des(w)) i^r,  r=0,...,s,

with positions one-based and s>=1 fixed, d=d_0 and J=d_1. Let P be any real polynomial in n,I,M,d_0,...,d_s (arbitrary finite degree). If P has the inversion-number histogram at every n>=4 (or even at every sufficiently large n, provided its values are integral on S5), it is one of exactly ten functions:

    I, N-I;
    S, n*d-S, N-S, N+S-n*d   (S=M or J),

where N=binom(n,2). All ten are positive integral vincular pattern expressions of length at most three. The statement for s=0 is the analogous six functions with J omitted. In particular no nonlinear polynomial of arbitrarily many polynomially weighted descent-position sums can manufacture a new Mahonian law from these three cores. This covers signed expressions of unbounded permitted pattern length: products of finite vincular counts expand by union of their selected positions, and each d_r is a signed sum of adjacent-descent counts with up to r earlier selected positions by expressing i^r in the binomial basis.

## 1. Exact interval on every fixed descent set

Use d_i=[w_i>w_(i+1)]. For each nonadjacent outer pair i<j, j>=i+2, its total MAK triple charge is

    d_i [w_i>w_j] + d_(j-1) [w_i<w_j].

Indeed these are the two possible contributions of that outer pair, respectively to the adjacent descent starting at i and ending at j. If both flags are one the charge is exactly one, with a bijection from such pairs to pairs of distinct descents. If both are zero it is zero. Thus M=binom(d+1,2)+R, where R is the sum of the remaining mixed-flag charges, all nonnegative.

For a prescribed descent set D, let B={i+1:i in D} be the descent-bottom positions and A its complement. Assign increasing ranks in the following priority order: B in reverse positional order, then A in forward positional order. This word has exactly the prescribed D: every appended bottom is a new minimum of its prefix, every appended nonbottom a new maximum. It makes every mixed-flag charge zero, because for i<j a mixed charge with d_i=1,d_(j-1)=0 prefers w_i<w_j (j is a nonbottom and i either a bottom or earlier nonbottom), and one with d_i=0,d_(j-1)=1 prefers w_i>w_j (j is a bottom and i either a nonbottom or earlier bottom).

Conversely R=0 forces consecutive B positions in positional order to decrease: if adjacent this is their prescribed descent; otherwise the earlier bottom is not a descent start and the mixed charge forces the inequality. Likewise consecutive A positions increase: if not adjacent, the earlier A position starts a descent and the mixed charge forces the inequality. Position 1 belongs to A. If the first edge descends, position 2 is the largest B and is below position 1; otherwise the mixed charge against the first B forces it below position 1. Hence all B lie below all A. This proves uniqueness of the minimizing word.

Let rc be reverse-complement of the word. Each old descent contributes exactly n in total to M(w)+M(rc(w)): the earlier-letter comparison with the old bottom is replaced by its complement, as is the later-letter comparison with the old top, and each descent contributes two unit terms. Thus M(rc(w))=nd-M(w), with d unchanged and D reflected. Applying this to the minimizing word for the reflected set proves uniqueness of the maximizing word for D and gives maximum nd-binom(d+1,2).

All intermediate integers occur for that same D. Sort the list of positions in increasing rank order towards the above canonical priority by swapping adjacent entries of this list which are inverted in priority order (so the swapped values are consecutive ranks). Such positions cannot be physically adjacent: both words must obey the same prescribed comparison there. The swap preserves D and changes no pair comparison except the swapped pair, hence changes M by at most one by the displayed outer-pair formula. Inversion distance from priority strictly decreases, so this gives a path from the maximizer to the minimizer. We have proved the literal interval

    {M(w):Des(w)=D} = [binom(d+1,2), nd-binom(d+1,2)] intersect Z,

with both extreme multiplicities exactly one. This argument requires no refined Euler-Mahonian equidistribution theorem. It also shows that for fixed d the joint support of (M,J) is the Cartesian square of this interval: every sum of d distinct elements of 1,...,n-1 in the interval occurs as J (slide ordered chosen positions one at a time from the first d to the last d), and each such descent set has the full M interval.

## 2. Arbitrary polynomial degree collapses to weight two

Assign weight 1 to n, weight 2 to I,M, and weight r+1 to d_r. Suppose the nonzero highest weighted homogeneous part P_k has k>2. Since 0<=P(w)<=N on all large permutations, its normalized limit P_k(1,I/n^2,M/n^2,d_0/n,...,d_s/n^(s+1)) must vanish on all attainable limit points.

Here those limits are sufficiently rich to force the polynomial identically zero. Fix a fraction 0<alpha<1, put a gadget of length L=2 floor(alpha*n/2) in the first positions with exactly two increasing runs of length L/2 and all its ranks lower than the remaining word v. In the gadget every positive integer inversion count up to (L/2)^2 is attainable by choosing the two increasing rank sets: adjacent exchanges in the binary rank-allocation string connect the zero-inversion and full-inversion allocations, changing the inversion count by one each time. Any positive count forces its single boundary descent. The gadget has d=1 and M=O(n), with fixed descent position regardless of the count. The join to v is ascending. Exact direct-sum identities are

    I(w)=I(gadget)+I(v),
    M(w)=M(gadget)+M(v)+L*des(v).

For the remaining descent positions, choose s+1 disjoint ordered nonempty intervals strictly within (alpha,1), and choose arbitrary densities rho_j in (0,1) of positions in each interval. Such descent sets exist: any subset of adjacent comparisons is realizable by the canonical word of section 1. The normalized weighted sums tend to sum_j rho_j integral_(interval j) x^r dx for r=0,...,s, using a bounded-discrepancy selection (the successive differences of floor(rho_j*k) along each interval) and Riemann sums. The square matrix of these integrals is invertible: by multilinearity its determinant is the integral over the ordered disjoint intervals of the Vandermonde determinant, strictly positive. Thus the limits of the weighted descent sums fill an open set. Write u for the d/n coordinate; 0<u<1-alpha. By the fixed-set interval theorem, for every point of this open set the scaled M coordinate can vary independently over

    alpha*u+u^2/2 < M/n^2 < u-u^2/2.

For any selected values in this open set of (M,d_0,...,d_s) limits, choose the remaining word v realizing the required M to within rounding. Pass to a subsequence on which I(v)/n^2 converges (it is bounded). Then vary the gadget inversion count independently. The limiting I coordinate fills an interval of positive length alpha^2/4, while all other limits remain fixed. Consequently P_k(1,...) as a polynomial in the I coordinate vanishes on an interval for each point of the open set of other coordinates. Every coefficient in I vanishes on that open set, hence is the zero polynomial. Weighted homogeneity makes the exponent of n uniquely determined by the other exponents, so P_k itself is zero, a contradiction.

We obtain exactly the possible algebraic form

    F=a I+b M+c J+ beta*n*d+gamma*d^2+delta*d+r(n),

with r of degree at most two and all coefficients real. For s=0 omit cJ. The three leading coefficients are integers without any real-coefficient restriction: on S5 the following zero-based word pairs have differences in (d,I,M,J) respectively

    02143 -> 03142 : (0,1,0,0)
    03214 -> 20143 : (0,0,1,0)
    03214 -> 12043 : (0,0,0,1).

The [Lean certificate](../sims/PolynomialMahonian67.lean) checks these identities. The remaining terms cancel in each pair, and all score differences are integers.

## 3. Exact orthogonality of the three cores

Generate a uniform permutation by independent uniform real ranks X_i. Write T=d-(n-1)/2, v=Var(d)=(n+1)/12, W=I-N/2, U=M-nd/2 and V=J-nd/2. Reverse-complement leaves d,I unchanged and negates U,V. Therefore E[U|d]=E[V|d]=0 and Cov(W,U)=Cov(W,V)=0. Complement sends W,T to their negatives, so Cov(W,T^2)=0. Reversal-complement or complement also gives symmetry of the centered Eulerian descent distribution, hence Cov(T,T^2)=0.

For inversion number, Cov(I,d_k)=1/4: its adjacent inversion term is the same indicator, and every other term disjoint from the pair is independent or cancels with the inversion involving the other adjacent endpoint. The latter sum is invariant under exchanging the two adjacent values. Thus Cov(W,T)=(n-1)/4.

The following stronger exact identity is useful independently:

    Cov(U,d_k)=0  for each k=1,...,n-1.

Proof. Expand U into terms
    T_(i,j)=d_i([X_j<X_(i+1)]-1/2), j<i,
    T_(i,j)=d_i([X_j<X_i]-1/2), j>i+1.
Their expectations are respectively -1/12 and +1/12, from the six orders of three iid ranks. In Cov(sum T_(i,j), d_k), a disjoint tuple contributes zero. If i is not k,k-1,k+1, the only overlapping singleton choices are j=k,k+1, on the same side of i; their sum is invariant under exchanging X_k,X_(k+1), hence the two covariances cancel. For i=k every earlier singleton contributes -1/24 and every later singleton +1/24, since d_i^2=d_i. Total (n-2k)/24. For i=k-1, the special singleton j=k+1 contributes +1/24, each earlier singleton +1/24, and other later singletons zero: conditional on the overlapping descent chain, its middle and top have mean ranks 1/2 and 3/4. Total (k-1)/24. For i=k+1, the special singleton j=k contributes -1/24, each later singleton -1/24 and other earlier singletons zero, by the same calculation with bottom and middle mean ranks 1/4 and 1/2. Total -(n-k-1)/24. The sum is zero, including endpoints with missing terms. The four-letter covariance cases are also kernel checked in Lean. In particular Cov(U,V)=0, since V=sum_k(k-n/2)d_k.

By classical Mahonianity, all three core variances equal
    sigma^2 = n(n-1)(2n+5)/72
(the sum of variances of the independent uniform inversion digits). Since E[M|d]=E[J|d]=nd/2, the residual variances are both

    Z=Var(U)=Var(V)=sigma^2-n^2*v/4
      = n(n^2+3n-10)/144.

All these orthogonality identities are exact, not asymptotic normal approximations.

## 4. Descent fourth moment, with a short derivation

For n>=4, the fourth cumulant of d is -(n+1)/120. To see it self-containedly, count arbitrary functions from n labelled sites into 1,...,m by sorting their outputs, breaking ties by site index. A permutation with d descents admits binom(m+n-1-d,n) such sorted sequences (strict increase at descents). Summing over permutations gives the Worpitzky identity and therefore

    A_n(z)/(1-z)^(n+1) = sum_(j>=0) (j+1)^n z^j,

where A_n(z)=sum_w z^des(w). Put z=e^t for t<0. The sum on the right is e^(-t) times the nth derivative of e^t/(1-e^t). Its Laurent expansion has singular part (-1)^(n+1)n! t^(-n-1), with the rest analytic at zero. Hence the centered descent moment generating function is

    E exp(t T) = (sinh(t/2)/(t/2))^(n+1) + O(t^(n+1)).

For n>=4 the Taylor coefficients through degree four agree. Taking log gives v=(n+1)/12 and fourth cumulant -(n+1)/120, from log(sinh(t/2)/(t/2))=t^2/24-t^4/2880+O(t^6). In particular

    Var(T^2)/v = 2v-1/10=(5n+2)/30.

## 5. The polynomial variance identity proves completeness

By equality of means, the centered score must be

    F-E F = a W+b U+c V+A(n) T+gamma*(T^2-v),
    A(n)= (beta+(b+c)/2+gamma)n+delta-gamma.

Write A(n)=u n+h. The exact covariances above give

    (1-a^2)*sigma^2-(b^2+c^2)*Z
       = v A(n)^2+gamma^2 Var(T^2)+2a A(n)*(n-1)/4.

Compare leading cubic coefficients in n, using that a,b,c are integers:

    4 a^2+b^2+c^2+12 u^2=4.

If a is nonzero, a=+1 or -1, b=c=u=0. The variance equation then has left side zero. Divide by v and multiply by n+1; evaluating the resulting polynomial identity at n=-1 makes all terms vanish except 6a h(n-1)=-12a h. Thus h=0, then gamma=0. It follows beta=delta=0, and equality of means gives F=I or N-I.

If a=0, let R=b^2+c^2. The variance identity divided by v is

    A(n)^2+gamma^2*(5n+2)/30
       = n^2/4+(1-R)*n(n^2+3n-10)/(12(n+1)).

Multiply by n+1 and evaluate at n=-1: the only nonzero possible term is 1-R, so R=1. Hence precisely one of b,c is +1 or -1, the other zero. The remaining polynomial identity has constant term h^2+gamma^2/15=0, so h=gamma=0; its quadratic term gives u=+1/2 or -1/2. Equality of means now yields exactly the four stated functions for the selected S.

These are sufficient: for MAK, reverse-complement gives nd-M and reversal gives N-M (each adjacent or nonadjacent outer pair contributes exactly once across reversal), so value complement gives N+M-nd. For maj, reverse-complement gives nd-J and value complement N-J, hence reversal N+J-nd. These operations are permutation bijections, and applying them to a positive vincular expression permutes the allowed pattern types and adjacency flags. Inversion and its complement are positive length-two expressions. The functions are distinct, since the unit differences above separate I,M,J and their signs, and each residual pair differs by a nonzero polynomial in n,d. This completes the all-order classification.

## Reproduction and limits

[Exact Python diagnostic](../sims/polynomial_mahonian67.py) checks every S4..S8 word (46,224 words), every fixed descent-set interval and unique extreme, the canonical minimizer, both MAK involution identities, all covariance identities, descent variance/fourth cumulant and the three coefficient unit witnesses. [Lean 4.36.0-rc2 Std](../sims/PolynomialMahonian67.lean) kernel PASS six declarations using propext only; these certify the three unit differences and local covariance cases. The interval, weighted-degree reduction and polynomial identity arguments above are analytic, not claimed end-to-end Lean formalized.

This resolves the full unlimited-degree polynomial closure of these classical kernels and supplies exact structural constraints for other MAK research. It does not assert that every signed pattern statistic belongs to this polynomial family, or resolve the arbitrary anchored narrow correction classification. Independent review and external priority not established.
