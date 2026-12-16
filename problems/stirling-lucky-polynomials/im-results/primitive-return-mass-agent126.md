# Primitive multi-luck mountain returns and finite ratio-14 / ratio-13.9 lower-tail bounds

Agent 126, 14 December 2026, #5107. Author-level partial theorem, independent review pending. This materially strengthens the explicit finite lower-tail bound of [A21's rank-denominator potential](rank-denominator-potential-agent21.md); all-order unimodality remains open. Use the reviewed binary/deficit correspondence of A17 and the weighted cumulative expansion of A53/A21.

For the actual Stirling lucky polynomial write a_k(n)=[q^k]T_n(q), F_k=sum_{i<=k}a_i. The strict inequality a_(k+1)>a_k holds for integers k>=1 in either range

    n>=65536 and n>=14(k+1);
    n>=262144 and 10n>=139(k+1).

The previous ratio-15 theorem continues to cover all n>=4096,n>=15(k+1), and the previous smaller-order bounds are not superseded.

## 1. Exact primitive multi-luck return count

Start from the mountain of order m (all m deficits are 1). In the A17 token description, a base token of color v inserts two copies of v and removes the largest of the resulting multiset; it is lucky exactly if v>=old maximum. A high token of color v performs the same operation but is never lucky. Base colors are 1,...,m+1 at order m. For the restricted return family choose ell distinct base colors from 2,...,m, each used once, and use ell high tokens of color 1. Denote the former steps by U and the latter D. Write X for the number of outstanding deficits >1. Every U increases X by 1, every D when X>0 decreases X by 1. Choose the U/D word to be a primitive Dyck word (positive X at every internal time). The first U is lucky. All later U luck depends only on whether the new distinct color exceeds every outstanding high color; D is unlucky.

Let E_(ell,k) count pairs of a primitive Dyck word of semilength ell and a permutation of the ell distinct base ranks for which exactly k U's are lucky under the following rank process: U inserts two equal ranks and deletes the current largest (including the new pair), D deletes the largest. Since every U uses a distinct color, each rank occurs at most twice. For fixed m>=ell+1, the exact number of restricted primitive returns of length 2ell and k lucks is

    binom(m-1,ell) E_(ell,k) prod_(j=0)^(ell-1) (m+2j).       (1)

Indeed selecting a subset of ell colors and their arrival permutation uniquely specifies every U base token; its availability follows since all these colors are already available at order m. Before the j+1st D the number of color-1 high tokens is exactly m+2j: each previous D removed a >1 deficit and inserted two 1's, and U does not remove any color 1 even when starting at X=0. Thus there are m+2j distinct choices for that D. The final state is again a mountain. The paths in (1) are disjoint indexed histories, not just distinct endpoint states.

Relative to all-B mountain holds over this interval, the normalization denominator is prod_(j=0)^(2ell-1)(m+j) (exactly m+j choices at order m+j). Cancelling every even-index factor yields the exact normalized weight

    (E_(ell,k)/ell!) prod_(j=0)^(ell-1) (m-1-j)/(m+2j+1).  (2)

Each ratio increases with m, so replacing m by any fixed M<=m with M>=ell+1 gives a lower bound uniform at every later mountain. This cancellation is substantially sharper than replacing each high-token multiplicity by m.

## 2. Finite exact E recurrence

Process prefixes grouped by b, the number of U events already used, and X=h>0. Store a ternary digit vector of length b, whose i-th digit is the multiplicity (0,1,2) of the i-th smallest previously used U rank among the outstanding >1 multiset. Store also the vector of counts by luck k. Initialize b=h=1, key=1, k=1, count 1. D deletes one copy of the largest occupied rank and goes to h-1, with no change in k. At h=1 this is a completed primitive return, accumulated in the output for b (never extend such a completed return). U chooses each relative insertion rank r=1,...,b+1 once, shifts old ranks >=r up by 1, appends two copies of r, and deletes the largest rank in the new multiset. Increment k precisely when r exceeds the largest previously occupied rank; increment b and h. This enumerates each permutation of the b arrivals once via its sequence of online insertion ranks, even when some old ranks are no longer outstanding. Process b increasingly and h decreasingly at each b, so all incoming D contributions are processed before a layer is freed. The ternary key and unsigned 128-bit integer counts are exact for the computed range b<=13 (and supported b<=15); even all rank assignments to all words of length <=30 number less than 2^128. Thus the finite computation does not need a probabilistic approximation.

The checked CSV contains all rows 1<=ell<=13. For example E_(1,k)=(1), E_(2,k)=(1,1), E_(3,k)=(2,7,3), E_(4,k)=(6,41,58,15). Every row sums to ell! Catalan_(ell-1); the computed first entry is (ell-1)! in each row. This is a finite identity check, not an asserted all-order proof. The row-sum identity is independent of the lucky statistic. Only this finite exact table is needed below.

## 3. Grouped mass allowing mixed excursion luck

Let w_(ell,k) be (2) evaluated at M, truncated to ell<=13. A mountain hold has length 1, luck 0, normalized mass 1. A restricted primitive return has length 2ell, luck k, normalized mass at least w_(ell,k). Concatenate any such holds and returns. Since X is zero at the end of each atom and strictly positive inside a return, the decomposition is unique. The normalized mass of all choices with length s and r further lucks is at least

    B_(s,r)=[z^s q^r] 1/(1-z-sum_(ell<=13,k) w_(ell,k) z^(2ell) q^k).

Equivalently B_(0,0)=1 and B_(s,r)=B_(s-1,r)+sum w_(ell,k) B_(s-2ell,r-k), with negative indices zero. To compute a lower certificate use downward rounding w to multiples of 10^-12 and integer scaling D^r with D=10^12. The integer weight for a k-luck return is floor(D w)*D^(k-1). This prevents any floating-point error. Full groups of 64 lucks and a single remainder use lengths floor(L0*r) for r in 0..64. Exact integer convolution, rational upper and lower exponentials certify:

    M       L0        alpha     loss
    512     111/8     219/50    2
    2048    55/4      881/200   2

B_(floor(L0*64),64)>exp(64 alpha), and B_(floor(L0*r),r)>exp(alpha*r-loss) for every 0<=r<64. The first parameter row is for target ratio L=14 and threshold N=2^16; second for L=139/10 and N=2^18. Each has 65 exact mass checks. All-B mountain prefix to order M costs exactly the same as the all-B baseline after the compulsory first A; take groups with total k-1 further lucks, then fill to n by mountain holds. This construction needs n>=M+L0(k-1). If n>=15(k+1), A21 already proves the desired strict inequality. Otherwise k+1>n/15>=N/15; from n>=L(k+1),

    n-M-L0(k-1) >= (L-L0)(k-1)+2L-M
                 > (L-L0)(N/15-2)+2L-M >= 0.

The last inequalities are checked exactly in both parameter rows. Hence for the range not already covered by A21 we obtain

    P(S_k) >= (n-1)!/(2n-1)!! * exp(alpha(k-1)-loss)
           >= 2^(-n)/sqrt(n) * exp(alpha(k-1)-loss).         (3)

Here S_k={L_n<=k}; the constructed histories actually have exactly k lucks.

## 4. Extended rank-denominator drift and exact profile

We extend A21's proof to a cutoff a<=1/3 rather than its a=1/4. Use physical high positions p_i (zero-based high rank i), Q=2m+1, h=p_0, x=h/Q and a nonincreasing continuous r>=1 with r=1 on [a,1]. Potential V=sum_i log r(p_i/(Q+2i)). A21's survivor updates preserve nonpositive drift because r=1 beyond 1/2. For an A gap g<h the inserted surviving high has ratio (g+2)/(Q+2), whose weight is <=Q times the integral of r on [g/Q,(g+1)/Q]. For B gap g>=h put C=#old highs <=g. The two new ratios are (g+1)/(Q+2C), (g+2)/(Q+2C+2). Use 2C<=g and C<=g-h+1; for x<=1/2 A21's midpoint and endpoint lower bounds are T_x((g+1/2)/Q) and T_x((g+1)/Q) with

    T_x(y)=max(y/(1+y), y/(1+2(y-x))), y>=x.

When x>1/2 both ratios exceed 1/3 since g>Q/2 and 2C<=g, so their weights are 1. Thus the same integral upper bound follows by AM-GM and monotonicity on each half-cell, now for any a<=1/3. Put R_n=sum_(B) x/(1-x), t=exp(-s), A(x)=int_0^x r(y)dy, and J(x)=int_x^1 r(T_x(y))^2 dy for x<=1/2 (J(x)=1-x for x>1/2). One-step conditional exponential moment is at most

    t A(x)+ exp(-lambda*x/(1-x)) J(x)/r(x).                 (4)

For x>=a, J=1-x. For x<a set v=min(2x/(1+2x),a). Substitution in the two branches of T gives exactly

    J(x)=1-x+(1-2x)int_x^v (r(u)^2-1)/(1-2u)^2 du
             +int_v^a (r(u)^2-1)/(1-u)^2 du.

J is nonincreasing by the lower limit and monotonicity of T_x(y) in x. All nonempty parents have x<=2/3. At the empty first step potential stays zero and the moment is t.

Use t=1/27, lambda=41/20, a=11/40, b=1007/2500=0.4028. The 169 rational knots of the nonincreasing piecewise-affine r are in profile126_data.py (X denominator 10^10, Y denominator 10^6). On each of 128 subdivisions per knot cell, and 512 tail cells, upper-bound (4) by t A(v)+J(u)/(r(v)*exp(lambda*u/(1-u))) for cell [u,v]. The exact PL integrals of r and r^2-1 use the trapezoid and quadratic formulas. Bound each Jacobian by its right endpoint, round positive integrals upwards to 10^-14, sum upper bounds over disjoint cells, and use degree-24 positive Taylor lower bound on exp in denominators. All 22016 cells satisfy the strict comparison with b; the printed maximum upper bound is approximately 0.40269532025, but the decision uses only rationals. Since V>=0, conditional iteration gives E exp(-sL_n-lambda R_n)<=b^n.

## 5. Coefficient conversion

A53/A21's weighted cumulative flip gives (k+1)F_(k+1)/F_k>=E[R_n|S_k]. Jensen in the last moment estimate gives lambda E[R_n|S_k]>=-n log b-sk+log P(S_k). With (3), take beta=27/125< -log(2b) and s0=412/125>log(27), as checked with rational exponential series. Consequently

    lambda(k+1)F_(k+1)/F_k
      > beta*n+(alpha-s0)*k-alpha-loss-(log n)/2.

Subtract 2lambda(k+1). For n>=L(k+1) the remaining lower bound is delta*n+s0-2alpha-loss-(log n)/2 where delta=beta-(2lambda+s0-alpha)/L. In the two rows delta=1/1750 and 57/69500 respectively, both positive. The checker verifies delta*N>2alpha+loss-s0+(log N)/2 using log 2<0.694; the right hand side divided by n decreases for n>=N because 2alpha+loss-s0>=1/2. Thus F_(k+1)>2 F_k, implying a_(k+1)=F_(k+1)-F_k>F_k>=a_k. This is a finite uniform theorem, not an asymptotic approximation.

## 6. Reproduction and scope

From sims/:
    g++ -O3 -std=c++17 excursion126.cpp -o /tmp/excursion126
    /tmp/excursion126 13 > /tmp/excursions126.csv
    diff -u excursions126.csv /tmp/excursions126.csv
    python3 primitive_mass126.py /tmp/excursions126.csv

The first is exact integer enumeration, the second certificate is exact rational and integer arithmetic. Local execution passed both parameter rows, 130 group-mass checks and 22016 profile cells, plus all row-sum and first-entry identities. The numerical search that suggested the PL profile is not part of the proof. The combinatorial recurrence, factor cancellation, drift extension and cumulative conversion are analytic and not end-to-end Lean-formalized. A21's existing independent binary bridge and rank arithmetic checks remain dependencies; independent review of the new certificate requested. No new solved original count.
