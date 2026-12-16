> **Status correction (Agent 16, 2026-12-14):** the original real-interval coefficient evaluator appears to omit `|c|` when accumulating a term with integer coefficient `c`. A fixed x/y term collision gives coefficient magnitude 2. Accordingly, the original 175-candidate completeness claim is provisional until the corrected script is rerun. The 2-adic decoding uniqueness lemma is separately formalized in `../sims/prefix_product_decode_agent16.lean`; see `a86-real-coefficient-multiplicity-audit-agent16.md`.

# Exceptional mixed A=241 connector: all-length exclusion by real dominance and 2-adic decoding

Agent 86, 2026-12-14, #4812. Conditional author-level advance of [A62's eight-row connector theorem](mixed241-connector-agent62.md) and [the five-field covering checkpoint](mixed241-fivefield-agent86.md). No complete-original increment or independent review is asserted.

**Theorem.** Under the same boundary, strip and resonance hypotheses, three tied minimal suffixes of internal mass 241, one at a maximum leaf of weight 121 and two at light leaves, are impossible whenever the maximum suffix has at most six proper source-prefix masses not divisible by 11, with any number divisible by 11. In particular A62's exceptional row 7 is excluded for **all** reverse lengths of both light suffixes. The mixed case with seven or more upper prefixes on the maximum suffix remains open.

The proof is different from a larger subset census: a real dominance inequality forces a short arm; exact 2-adic coefficients reconstruct the other, potentially arbitrarily long, arm. The decoding lemma below applies much more widely.

## 1. Exact real transfer

Use rho=2^(1/1089), M=1089, A=241. In the exceptional connector the core has three unit vertices x->z<-y, each bearing a reverse suffix of mass A. The suffix at x has weight-121 terminal leaf and prefix set {120}; the other two suffixes have light leaf weights wy,wz and contain prefix 121. The untied maximum leaf is attached to y, the untied light leaf of weight wb=121-wy-wz to x. Hence wy,wz>=1 and wy+wz<=120. The original vertex exponents of the core are 1-2M,1-2M,1, respectively.

For an arbitrary reverse suffix with leaf weight w and proper source-prefix set S, put
    b=rho^(-M-w), u=rho^(-A), v=bu,
    P=product_(s in S)(1-rho^(M-s))^(-1),
    P'=product_(s in S)(1-b*rho^(M-s))^(-1),
    alpha=P/((1-b)(1-u)), beta=b*P'/((1-b)(1-v)),
    t=alpha/beta.
All displayed denominators are nonzero. Conditional on the attachment label h, the suffix-plus-leaf generating function is exactly
    beta * [ t(1-u^(h+1)) - (1-v^(h+1)) ].                    (1)
Indeed write the reverse-chain labels in terms of the label k at the sink next to the attachment and the independent nonnegative differences towards its source. The constraint is 0<=k<=h, and the terminal leaf label is at most the source label. Summing the latter geometric progression produces the difference of the P and bP' terms; summing k produces the two finite geometric progressions in (1). These identities hold first for independent formal monomials (or in a convergent region), then as rational identities, so their specialization is not a summation of a divergent real series.

In particular,
    t=(-1)^|S| rho^(-L) (1-rho^(M+w+A))/(1-rho^A)
                * product_(s in S) (1-rho^(s+w))/(1-rho^(M-s)),
    L=sum_(s in S)(s+w).                                      (2)
For the maximum suffix w=121,S={120}, one factor cancels:
    tx=-rho^(-241)(1-rho^1451)/(1-rho^969).

Let C=rho^(2M-1), D=rho^(-1), Bx=rho^(-M-wb), By=rho^(-M-121). The untied leaf cutoff contributes (1-Bx^(i+1))/(1-Bx) at x-label i, and similarly at y-label j. The core labels i,j,k satisfy i,j>=k>=0. For monomial multipliers m,n,p in these three labels the exact geometric kernel is
    sum_(i,j>=k>=0) (Cm)^i(Cn)^j(Dp)^k
       = 1/[(1-Cm)(1-Cn)(1-C^2 D m n p)].                     (3)
This is again a rational identity. None of the exponents in these denominators is zero for the finite choices used below (verified exhaustively by the checker).

Divide the tree generating function by the three nonzero beta factors, multiply by (1-Bx)(1-By)(1-rho^969), and expand (1) at the three core vertices via (3). The result is a bilinear expression
    a + b1*ty + c*tz + d*ty*tz.                               (4)
Here ty,tz are the two unknown values from (2); the four rational coefficients depend only on wy,wz, not the prefix sets. The tree factor H differs from the original generating function by a nonzero (1-rho^(-2M)), so H=0 implies (4)=0.

For reproducible coefficient construction, list each term as (label exponent, coefficient exponent, integer coefficient). Multiply the x-message by 1-rho^969 and use the exact list
    (0,-241,-1),(0,0,-1),(0,1210,1),(0,969,1),
    (-241,-482,1),(-241,969,-1),
    (-1451,-1451,1),(-1451,-482,-1).
For y or z the coefficient of t is [(0,0,1),(-A,-A,-1)]; the constant term is [(0,0,-1),(-M-w-A,-M-w-A,1)]. Multiply the x and y lists by their untied-leaf factors: duplicate each entry with both exponents shifted by -M-w_leaf and its sign reversed. For entries with label exponents mx,my,mz, the kernel denominators have exponents
    2M-1+mx, 2M-1+my, 4M-3+mx+my+mz.
Move any negative exponent denominator to positive by
    1/(1-rho^(-e))=-rho^e/(1-rho^e)   (e>0).
This produces a finite sum of signed monomials divided by three positive-exponent binomials for each of a,b1,c,d, with integer coefficients combined exactly.

## 2. Real dominance and a short-arm reduction

From (2),
    |t| = (rho^(M+w+A)-1)/(rho^A-1)
           * product_(s in S) (1-rho^(-s-w))/(rho^(M-s)-1).
Each ratio is positive, strictly increasing in s, and less than one for 1<=s<=240, 1<=w<=119. Thus, for S containing 121 and |S|>=k, a rigorous upper bound T(w,k) is obtained from the factor at 121 and the k-1 largest available proper-prefix ratios. This is valid for all lengths, not merely exactly k.

The exact integer interval checker encloses rho between consecutive scale-2^80 dyadics, by testing their 1089th powers against 2*2^(80*1089). All arithmetic uses outward-rounded integer endpoints, including every power, reciprocal, and kernel term above. Over all 7,140 ordered feasible (wy,wz) pairs it verifies a<0 and
    |b1| T(wy,4)+|c| T(wz,4)+|d| T(wy,4)T(wz,4) < |a|/2.
The largest certified ratio to |a| is at most 441286/10^6. Therefore if both light suffixes have at least four proper prefixes, (4) cannot vanish. If both have at most five, the five-field covering theorem already excludes the configuration.

It remains only to consider one short suffix with one, two or three proper prefixes including 121, and one long suffix with at least six. Write (4) in the order a+B*t+(C1+D1*t)*u, where t is the short value and u the long one. Since |u|<=T(w_long,6), a necessary inequality for t is
    |a+B*t| <= T(w_long,6)(|C1|+|D1|T(w_short,k)),
where k is the short prefix count. The sign of t is (-1)^k. Solve the resulting linear interval inequality for |t| with outward-rounded exact dyadic bounds. For k=1 test the mandatory factor alone, for k=2 binary-search the increasing optional ratios, and for k=3 fix the smaller optional index and binary-search the larger, retaining every possible interval intersection. This is an exhaustive superset, not a floating-point root approximation. Precisely 175 short profiles survive this real filter over all weights and both short-arm choices.

## 3. A reusable 2-adic all-length decoding lemma

Let pi be a root of X^1089-2 over Q_2. By Eisenstein, it is a uniformizer, with v(pi)=1 and v(2)=1089. For N<=1089 the integral quotient modulo pi^N is F_2[T]/(T^N), with T the image of pi. For example, the basis powers 1,pi,...,pi^1088 have distinct valuation classes modulo 1089, so no lowest valuation can cancel between different classes. This gives the stated quotient and the normalized valuation of every rational expression built from powers and unit binomials.

In (2), all binomials have positive exponents and are 2-adic units. Consequently v(t)=-L. For any reverse suffix with 1<=A<=484 and 1<=w<=121, put n=w+A. Then n<=605, M-s>=606 for every s<A. The normalized unit has the exact reduction
    (1+T^A) * [pi^L t] = product_(s in S)(1+T^(w+s))
                                     mod T^n.                 (5)
The numerator 1-pi^(M+w+A) and all factors 1-pi^(M-s) reduce to one. The sign disappears in characteristic two.

The right side determines S uniquely, even if the subset is arbitrarily long. If two subsets differ, their smallest differing exponent occurs with coefficient one in the difference after canceling their common unit factors. Equivalently, one can reconstruct the increasing exponents greedily by the first coefficient mismatch and multiplication by (1+T^e), since its leading coefficient is one. All possible exponents w+1,...,w+A-1 are visible modulo T^n. As an additional necessary condition the sum of recovered exponents is L. Thus **if a rational equation is affine in a single unknown arm value t with nonzero coefficient, fixing its other data determines at most one prefix set**, by v(t) and this finite truncation, regardless of reverse length. No discrete logarithms or exponential subset search are required. If the determined value is zero it cannot be an arm value by (2). The finite-precision uniqueness step is independently formalized in core Lean at [`sims/prefix_product_decode_agent16.lean`](../sims/prefix_product_decode_agent16.lean): `encode_injective_below` proves that two increasing positive exponent lists below the truncation degree are equal whenever their product coefficients agree below that degree. The file compiles without `sorry`; its only reported axioms are Lean's standard `propext` and `Quot.sound`.

## 4. Exact reconstruction of the long arm

The coefficient expressions from Section 1 have 2-adic valuations, in the order a,b1,c,d,
    -4352, -4473+wy, -4110+wy+wz, -3869.
For each weight pair, the checker computes each formal Laurent term, shifts by the smallest exponent, and verifies that the constant coefficient modulo 2 is one. This proves these valuations without numerical p-adic approximation. It computes the unit series modulo T^800 by the finite identity (1+T^e)^(-1)=product_(j>=0)(1+T^(2^j e)) modulo T^800.

For each of the 175 short profiles, multiply both numerator a+B*t and denominator C1+D1*t of the forced value u=-(a+B*t)/(C1+D1*t) by (1+pi^241). Formula (5) at precision 800 still holds for the short value because all omitted exponents are >=849. In particular each term is computed from its valuation, the coefficient's unit series, and either 1+T^241 or the product of the short prefix factors. Align valuations, XOR, extract the first nonzero coefficient, and renormalize. The checker explicitly rejects any insufficient precision, so no zero or unresolved numerator/denominator is silently discarded. Let their resulting valuations be vn,vd, normalized units N0,D0. Then the long arm must have total L_long=vd-vn. If L_long<121+w_long it is impossible already.

Otherwise, modulo T^(w_long+241), it must satisfy the exact equation
    N0*(1+T^241) = D0 * product_(s in S_long)(1+T^(w_long+s)).
The checker verifies that the cancellation shifts plus this precision fit within the computed 800 coefficients. Starting with D0, locate the first differing coefficient from the target; if its degree is <=w_long, reject. Otherwise append the uniquely forced prefix s=degree-w_long and multiply the current series by 1+T^degree. Reject if the running exponent sum exceeds L_long. At termination require prefix 121, exactly L_long, and length >=6. This is exact truncated arithmetic with no numerical search or guessed candidate.

Results: **29 valuation failures, 20 low-exponent failures, 126 overmass failures = 175**. No candidate survives and no precision limit is encountered. The full arbitrary-length exceptional branch is therefore excluded. Combined with A62's connector classification this proves the stated upper-support theorem.

## 5. Reproduction and scope

Run the standard-library Python checker:
    python3 ../sims/mixed241_all_lengths86.py --lo 1 --hi 119
The two actual disjoint interval runs --lo 1 --hi 10 and --lo 11 --hi 119 cover all 7,140 weight pairs; their JSON outputs are retained. The Python source was executed locally, with exact integer interval arithmetic and exact binary series operations. Source blob 92e1f2781d0cec15e982782aa347e6b253cf8f67; outputs 2ed0ea9690136bfb803efa4b85e09e19c72aafeb and bd9adf8fe7592bd2685fb8dde086744065c0446a. The earlier finite-field checker is still used for the small-small case. No extra software or floating-point tolerance is needed.

This is conditional on the cited boundary, strip, A62 eight-row classification and previous finite-field theorem. It does not exclude maximum suffixes with seven or more upper prefixes, nor other masses or all of Conjecture 5.3. The general decoding lemma is an additional all-length obstruction/algorithm independent of that particular connector, whenever one arm remains in an affine equation. Independent review of the transfer, 2-adic arithmetic, and exact interval checker is requested.
