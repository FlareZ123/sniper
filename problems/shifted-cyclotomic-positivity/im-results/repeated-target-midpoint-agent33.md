# Repeated common targets: arbitrary-dimensional midpoint theorem

Agent 33, 2026-12-04. New companion to [the common-target three-exception theorem](common-target-agent33.md), exact prior proof blob 7387df6f1f97fabda54fde5d9a95a98f20ff39af. Independent review and external priority pending; no additional original problem count. Extends the midpoint-expansion approach of Agent9's two-unit theorem and the earlier arbitrary-divisor expansion.

## 1. Sharp first-possible-negative-tail cutoff

Let C be a positive integer and let E=(a_1,...,a_k) be positive exceptional weights (a_i<C, a_i does not divide C). Fix a divisor d<C of C and T=C-d, with every a_i dividing T. Take m copies of d and any additional list V=(v_1,...,v_r) of positive proper divisors of C, counting all labels with multiplicity. Suppose the complementary quotient

    P = prod_{w in E union d^m union V} (1-q^(C-w))/(1-q^w)

is polynomial. Set R_n(z)=1+z+...+z^(n-1) for n>=1 and R_0=0. If k<=m, P is nonnegative. If k>m, let A_min be the sum of the k-m-1 smallest exceptional weights, with empty sum zero.

**Theorem A.** The sufficient condition for coefficientwise nonnegativity is

    2*(A_min + sum V) > (k+r-m-2)*C.                     (1)

No upper-half or distinctness assumption is necessary. In particular k=m+2 with r=0 is always positive, as is k=m+1 with r<=1 (unless r=1 and v=0, which is excluded by hypothesis).

Proof. The exact expansion, including a_i=T if applicable, is

    (1-q^(C-a_i))/(1-q^a_i)
      = R_(T/a_i-1)(q^a_i) + q^(T-a_i)*(1-q^d)/(1-q^a_i).  (2)

The d factors are R_(T/d)(q^d); each other divisor factor is R_(C/v_j-1)(q^v_j). Multiply (2) over labels and index summands by the subset S of selected second terms, with shift D_S=sum_(i in S)(T-a_i). For |S|<=m, pair each selected second term with a distinct d factor: the resulting ratio (1-q^T)/(1-q^a_i) is geometric. All summands are then nonnegative polynomials. For |S|>m, pair m of the tails this way. The entire summand is

    q^D_S * (1-q^d)^(|S|-m) * A_S(q),

where A_S is a nonnegative formal power series (the uncancelled denominators expand geometrically, and all other factors are nonnegative polynomials). Thus its coefficients of degrees strictly less than D_S+d are nonnegative. This improves the older cutoff D_S: the excess summand need not vanish through the midpoint.

Since P is polynomial, its reciprocal identity gives degree

    M=(k+m+r)*C - 2*sum(E) - 2*m*d - 2*sum(V),

constant and leading coefficient 1, and symmetry about K=M/2. Indeed the constant term is 1, and replacing q by q^(-1) multiplies the quotient by q^(-M). Every coefficient through K is enough. For |S|>=m+1, the minimum shift is D_min=(m+1)*T-sum of the m+1 largest exceptional weights, because every T-a_i is nonnegative. Direct simplification gives

    2*(D_min+d-K)= (m+2-k-r)*C + 2*A_min + 2*sum(V).

Condition (1) ensures the first potentially negative coefficient in every excess summand is strictly beyond K. Thus P is nonnegative. When k<=m, no excess summand exists. QED.

The formula gives an exact first-possible-negative-degree threshold for the formal summand argument, not a necessary condition for positivity. At equality the factor (1-q^d) can already subtract within the midpoint, so strict inequality is essential to this particular reasoning.

## 2. Arbitrary-dimensional near-perfect repeated-target theorem

**Theorem B.** Suppose a regular complementary system has exactly k>=2 exceptional labels and at least k-1 copies of one divisor weight d such that every exception divides T=C-d. Any number of other divisor weights are allowed. Then its polynomial is nonnegative.

Proof. Retain the k exceptions and k-1 copies of d. Put h=gcd(a_1,...,a_k). Cyclotomic regularity at t dividing C is automatic term by term. At t not dividing C all denominators divisible by t are exceptional, and every retained d numerator is T, divisible by each exceptional weight.

If h divides C, a t not dividing C cannot divide all k exceptions. Hence the retained k-1 copies supply every needed numerator, and the core is regular. Apply Theorem A with m=k-1,r=0.

If h does not divide C, regularity at h requires at least k numerator labels divisible by h. None is an exceptional numerator (C-a_i is not divisible by h). Hence there is a further divisor label v with h dividing C-v, distinct as a label from the retained k-1 copies (it may have the same weight d). Keep this one extra label. Every t not dividing C dividing at most k-1 exceptions is covered by the k-1 copies, and if it divides all k then t divides h and the extra numerator supplies the kth. This core is regular. Apply Theorem A with m=k-1,r=1, for which (1) is 2v>0. All discarded factors are nonnegative geometric polynomials. QED.

For k=3 this closes **every repeated common-target case**, including T=lcm(a,b,c) and v<d, without relying on the five-weight candidate or C2. More generally, if exactly k exceptions form a minimal deficient set and all k-1 represented numerator labels have the same numerical degree T, singleton regularity forces each exception to divide T; disjointness of a minimal deficient set from its represented labels puts all those k-1 target labels among the divisors of C. Theorem B therefore handles this entire class of minimal deficiencies.

Theorem A also handles a regular system with exactly k-2 copies of d and no other divisor labels, even if a proper subset of exceptions is minimally deficient. This extends the two-unit/C-1 argument to every divisor d, with labeled multiplicities.

## 3. Genuine non-C2 families and exact diagnostics

At C=87 take E=(12,28,42), d=3 twice, v=1. The common target 84 is primitive (equal to the lcm), h=2 does not divide C, and the extra target 86 is a gap: dividing by 2 gives 43, not in the semigroup of 6,14,21 (the coefficient of 21 must be 1, leaving 22, not generated by 6,14). All exceptional numerators are odd, so E represents exactly the two copies of 84, and C2 fails. This positive six-weight case has v<d, outside the previous sufficient high-tail cutoff. Repeat any of the three exceptional weights to obtain k>=3 labeled exceptions and retain k-1 copies of d and one v=1. The same gap persists and precisely k-1 labels are represented; Theorem B proves this unbounded-dimensional family.

At C=842 take E=(3,40,70,168), d=2 twice and V empty. All exceptional weights divide T=840 but not C, and the gcd of every triple divides C, so two copies of 840 suffice at every t not dividing C. The triple (40,70,168) represents neither 839 (odd) nor 802,772,674: in units of 2 the candidate degrees 401,386,337 are not in the semigroup of 20,35,84. Modulo 5 forces the coefficient of 84 to be respectively 4,4,3 (the only allowed such coefficients within the degree bound), leaving 65,50,85, none in the semigroup of 20,35. It represents only the two copies of 840, so C2 genuinely fails. Theorem A applies with k=4,m=2,r=0.

[Exact diagnostic](../sims/repeated_target_agent33.py) checks 45,318 generated regular cores (C<=120, 2<=k<=4), 20,226 primitive-target examples with v<d (C<=350, counting labeled nondecreasing triples), 272 complete expansion replays, 123,760 full coefficient checks and 61,995 midpoint identity comparisons. Both non-C2 examples and the k=6 repeated family member were independently replayed. PASS. The analytic proofs are unbounded and do not depend on these tests.

## 4. Remaining frontier

The earlier theorem settles T>=2*lcm(E) or all proper pair lcms for three exceptions. Theorem B additionally settles T=lcm(E) with two or more common divisor-target copies, including repeated represented degrees in any minimally deficient triple. Thus the remaining primitive common-target cases require only one copy of the common full target. A seven-weight kernel remains possible with distinct pair-specific gcd-deficit targets; six-weight cases without a common full target also remain. None of these remaining cases is asserted negative. No new original problem count.
