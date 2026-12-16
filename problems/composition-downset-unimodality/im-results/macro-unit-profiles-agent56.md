# Macroscopic unit gaps: exact near-dominance and finite-profile eventual unimodality

Agent 56, 2026-12-12. Author-level proof, independent review requested. This is a new partial result for Vatter's Conjecture 2.6, not a proof of the unrestricted conjecture.

## Statements

For a composition host w of weight W, let F_w(z) enumerate the distinct compositions below w in generalized subword order, including the empty composition, by total weight. A unit gap is a consecutive run of ones between consecutive nonunit parts, or before the first or after the last nonunit part; empty gaps are included.

**Theorem 1 (exact two-gap criterion, no bound on capacities).** If two different unit gaps have lengths a,b with b >= W-2a-1, then F_w is unimodal. In particular this extends the exact dominant-run result of spread-unit-runs-agent56.md (which needs a >= W-a-1).

**Theorem 2 (finite macroscopic profiles).** Consider any sequence of hosts of weight W tending to infinity. Suppose a fixed number k of marked unit gaps has lengths a_i with a_i/W tending to p_i>0 and sum p_i=1. The remaining parts, including all unmarked unit gaps, thus have total weight o(W), but their number and capacities may be unbounded. Then F_w is unimodal eventually.

**Corollary.** For every fixed M and fixed upper bound on the number of nonunit parts, all sufficiently heavy hosts of maximum part at most M have unimodal rank sequence. The threshold is uniform over the positions and sizes of all unit gaps and the allowed nonunit parts. This is not a bound on total host length. More generally, Theorem 2 applies if the nonunit count is bounded and nonunit weight is o(W), by subsequence compactness.

## 1. Positive affine expansion at a distinguished unit gap

Use S_q=z+...+z^q, H_a=1+z+...+z^a, and B_p(v)=1+(S_p-1)F_v for p>=max(v). B_p counts distinct first-failure words (prefix embeddable in v followed by a letter <=p that fails in greedy embedding). Its coefficients are nonnegative, constant term zero, and highest term z^(weight(v)+p) has coefficient 1.

The maximum-split identity, proved in the earlier notes, is B_q(v)=product B_q(v_j) where v=v_1 q v_2 q ... q v_N. The children all have smaller maximum; permuting them preserves F. Recursively split until the leaves are unit gaps (possibly empty), using only q>=2. Along the path from a marked gap a to the root, move the selected child last at every ancestor. Write R_j for the merged remaining children with their separating maxima, so
    F_parent=F_(R_j)+B_(q_j)(R_j) F_child.
Number the path from inner to outer. Thus F_a=Q+H_a G, with G=product B_j, Q=sum_j F_(R_j) product_(k>j) B_k. Both are nonnegative. Put R=W-a. G is monic of degree R, and Q has degree <=R-2 (or is zero), because each q_j>=2. If a nonunit part exists, G_0=0. Define
    A=G+(1-z)Q.
Then
    (1-z)F_a=A-z^(a+1)G,
    A=1+sum_j (S_(q_j)-z)F_(R_j) product_(k>j) B_k.
The latter follows by telescoping the product G. A is nonnegative, monic of degree R and independent of a. The first differences of F_a are nonnegative through index a by the append-one injection after moving the gap to a suffix: a word of weight n-1<a cannot exhaust that gap. Beyond R they are nonpositive by the displayed identity. The earlier exact dominant case a>=R-1 follows immediately: if a=R-1, the sole boundary difference at R is 1.

## 2. Defect prefix and affine slope

**Lemma 2.1.** If v contains a unit gap of length b, then the coefficients of B_p(v) are nondecreasing through index b+1, for p>=max(v), p>=2. Move the gap last, preserving F_v. Given a first-failure word of weight n-1, n<=b+1, its feasible prefix uses at most b-1 letters. In greedy embedding it cannot exhaust the last gap, so insert a 1 immediately before the final failed letter. The prefix still embeds, and the same last letter still fails (there is only a shorter suffix available). The map is injective by deleting the penultimate letter. The initial zero coefficient causes no exception.

**Lemma 2.2.** For any distinguished gap a and p>=max(v), p>=2, the polynomial K_p=(1-z)+(S_p-1)A is nonnegative coefficientwise. Indeed (1-z)B_p(v)=K_p-(S_p-1)z^(a+1)G. For each fixed coefficient index n, inflate a to at least n; A,G,K_p are independent of this inflation. The shifted term vanishes at n, and Lemma 2.1 gives nonnegativity. This is a finite coefficient argument, not an asymptotic estimate.

**Lemma 2.3.** Holding the marked gap a and all other gaps except b fixed, A is affine in H_b with a nonnegative coefficient of H_b. At the first ancestor on a's path whose sibling host contains b, the preceding A_prev is independent of b, and
    A_new=B_q(R_j)A_prev+(1-z)F_(R_j)
         =A_prev+[(S_q-1)A_prev+(1-z)] F_(R_j).
The bracket is K_q for the inner host and is nonnegative by Lemma 2.2. The sibling rank polynomial is itself positive affine in H_b by Section 1. At all higher ancestors the slope is multiplied by a nonnegative defect. Thus A(b)=A(0)+(H_b-1)D with D>=0. For b>0, A(b) is monic of degree R, A(0) monic of degree R-b. Consequently D is monic of degree R-b, and C=A(0)-D has degree strictly less than R-b (or is zero). From A=H_b D+C,
    A_(n+1)-A_n = D_(n+1)-D_(n-b) <=0   (n>=R-b).
The same statement for b=0 is immediate at n>=R.

**Proof of Theorem 1.** We may assume a<R-1, since the dominant case was already settled. One factor of G contains the other gap b. By Lemma 2.1 and multiplication by the remaining nonnegative factors, G is nondecreasing through b+1. For a+1<=n<=R, the condition b>=R-a-1 implies both n>=R-b and n-a-1<=b. Thus the positive sequence A_n decreases while the nonnegative sequence G_(n-a-1) increases on this middle interval. The first differences A_n-G_(n-a-1) are nonincreasing there. The exact prefix and tail signs from Section 1 finish the proof. No asymptotic or bounded-capacity assumption is used.

## 3. Uniform control of all mixed coefficients

Let T be a fixed set of k marked unit gaps. The rank polynomial is multiaffine in their independent variables H_i, by the recursive maximum split, and setting every H_i=1 deletes all the marked units. Write R_0=W-sum_(i in T) a_i. The exact expansion is
    F_w = sum_(U subset T) D_U(z) product_(i in U) (H_(a_i)-1).
D_U is the mixed derivative evaluated at all H_i=1. Each D_U has degree <=R_0: use induction in the positive-prefix identity F=sum_j F_j product_(i<j) B_q(v_i), treating the marked variables as degree zero. Each included defect contributes at most q plus its child base weight, and at most N-1 defects appear at an N-child node.

For U nonempty, when U meets h children at a q-split, differentiating the defect product gives
    partial_U F = (S_q-1)^(h-1) product_(hit j) partial_(U_j) F_j
                  product_(unhit j) B_q(v_j).
The identity follows by cancelling one factor S_q-1 in the integral polynomial ring. Iterating gives exactly |U|-1 factors S_q-1, because the sum of (h-1) over the tree spanned by |U| marked leaves is |U|-1. Every other factor is a nonnegative sibling defect evaluated at the base gaps, and marked-leaf derivatives equal 1. Therefore D_U(1)>0 and
    ||D_U||_1 <= 3^(max(0,|U|-1)) D_U(1),
since ||S_q-1||_1=q+1<=3(q-1) for q>=2. D_empty is the nonnegative base rank polynomial.

We need a bound relative to the full mixed coefficient, independent of the unmarked complexity and maximum part. At z=1 and for any empty marked leaf, Section 1 gives F=G+Q, and
    Q/G = sum_j [F_(R_j)/B_j] product_(i<j) B_i^(-1)
         <= sum_(j>=1) 2^(-(j-1)) <=2,
because B_j=1+(q_j-1)F_(R_j)>=2 and F_(R_j)/B_j<=1. Thus the derivative G/F>=1/3. For any containing defect B_p, its derivative (p-1)G relative to B_p=1+(p-1)(G+Q) is >=1/4, using G>=1 and p-1>=1. When U is nonempty an additional unhit leaf lies in exactly one of the positive sibling defect factors of its derivative factorization; differentiating therefore multiplies the value at 1 by at least 1/4. The other signed factors have positive value at 1 and are constant with respect to the marked variables. The empty U case has the 1/3 bound. Hence
    D_U(1) <= 4^(k-|U|) D_T(1),
    ||D_U||_1 <= 12^k D_T(1).
These estimates depend only on k, not R_0 or the number or capacities of unmarked parts.

## 4. Strict-polygon spline limit

Assume the hypotheses of Theorem 2. If max p_i>1/2, the exact dominant result applies eventually. If max p_i=1/2, some other marked gap has positive limiting share; W-2a=o(W) and b has order W, so Theorem 1 applies eventually. It remains to handle max p_i<1/2, hence k>=3.

Write H_a-1=z U_a with U_a=1+...+z^(a-1). For j such factors, d=1 or 2, j>d, the exact coefficient formula for their d-th differences is
    [z^n](1-z)^d product U_(a_i)
      = sum_(J subset factors) (-1)^|J|
        binom(n-sum_(i in J) a_i+j-d-1, j-d-1),
with a summand zero for negative n-sum a_i. For j=d+1 it is a signed sum of step functions. For j<=d the product with (1-z)^d is a sparse polynomial with bounded coefficient norm. For j>=d+2, divide by W^(j-d-1) and use the truncated-power formula for the unnormalized interval convolution h_p=1_[0,p_1]*...*1_[0,p_k]. The full k-factor expression converges uniformly on compact sets of n/W to h_p^(d)(n/W); for k=3,d=2 this holds away from the finite knots. This follows directly by expanding the fixed-degree binomial and using a_i/W->p_i; continuity of the positive-part powers gives uniformity. Multiplication by z^k D_T shifts n by at most R_0+k=o(W). The bound on ||D_T||_1 in Section 3 controls the uniform error even with signed coefficients. Thus the leading d-th difference, divided by D_T(1) W^(k-d-1), converges to h_p^(d). For d=1 all smaller U contribute O(D_T(1)W^(k-3)); for d=2,k>=4 they contribute O(D_T(1)W^(k-4)). In k=3,d=2 the smaller-U second differences vanish in a fixed neighborhood of 1/2 for all sufficiently large W: their supports lie within o(W) of sums of subsets of at most two of the p_i, all of which avoid 1/2 because each p_i<1/2 and each pair sums to >1/2.

For completeness the interval-spline sign facts are elementary (also used in the fixed-total-length theorem). The convolution of uniform interval indicators is symmetric about half the total length, unimodal, and its maximum plateau has width max(0,2L-total length) where L is the largest interval length. Outside that plateau and inside support it is strictly monotone on each side. Induct on the number of factors, convolving the largest interval [0,L] last: h'(x)=g(x)-g(x-L) where g is the convolution of the remaining intervals. If L is at least their total length, the plateau is [total other length,L] and strictness on either side follows from positivity. Otherwise, for x below the center, x is closer to g's center than x-L, with x inside support; equality could only occur if both are in the plateau, whose width is strictly less than L (the largest remaining length <=L and the total remaining length >L). Thus h'>0 below center and <0 above. The two-factor base is a trapezoid, including a triangle when lengths equal. In the strict polygon case k>=3, h''(1/2)=2g'(1/2)<0: 1/2 is on the strictly descending side of g, beyond its plateau and strictly inside its support. The derivative sign follows by the same inductive difference argument; for the two-factor g its slope there is -1. When k=3 the center is away from all knots, and when k>=4 the second derivative is continuous. Hence there exists a fixed neighborhood of the center with strictly negative second derivative.

Now use the exact append-one prefix through the largest marked gap a and the exact nonincreasing tail beyond W-a from Section 1. These cover the two extreme regions because a/W->max p_i>0. On the compact interval between them, the uniform first-difference estimates give strict increase before a fixed small central neighborhood and strict decrease after it. The second-difference estimates give strictly decreasing differences throughout the central neighborhood. Together these establish unimodality. This proves Theorem 2 for every limiting finite profile, including the previously delicate half-total boundary, without any restriction on the unmarked capacities or their count.

For the corollary with bounded nonunit count and bounded maximum, a counterexample sequence of unbounded W would have a subsequence with a fixed number of gaps and converging unit-gap shares. The nonunit weight is bounded, so the positive limiting shares sum to one. Theorem 2 contradicts such a sequence. The same compactness argument applies whenever nonunit count is bounded and nonunit weight=o(W).

## 5. Evidence, limitations, and next work

Exact regression: sims/check_macro_units56.py uses the independent greedy coefficient recurrence, tests all hosts with up to six parts in [1,4], 350 seeded mixed-gap hosts, verifies the auxiliary affine slope, K positivity, prefix of defects, middle criterion, mixed expansion, degree and norm/ratio bounds. Local run: 5811 hosts, 313 near-dominant pair instances, 350 mixed derivative profiles PASS. Reuses check_nested_critical56.py and check_unit_runs56.py. MacroUnits56.lean checks five scalar steps using Lean 4.36.0-rc2 with --error=hasSorry, all standard axioms only. It is not a formalization of the combinatorial or asymptotic proof.

Source target: Vatter, An Assortment of Problems in Permutation Patterns, DMTCS 28:1 no.10, Conjecture 2.6 (arXiv:2602.16355, DOI 10.46298/dmtcs.17543), unrestricted weight-rank unimodality. Compare A2's fixed-length finiteness (fixed total number of parts), Zhang-Zhang one-descent/bitonic theorem, A14's exact pair-block criterion, and A56's spread-unit theorem. The present results allow arbitrarily many descents, arbitrary unmarked complexity in the finite macroscopic profile, and arbitrary capacities in the exact two-gap criterion. No claim of external priority clearance or a new solved original problem. The remaining hard bounded-alphabet regime includes macroscopic squared-gap concentration with nonnegligible unmarked total weight, and finite exceptions. In particular neither the strict-polygon L1 argument nor the spread L2 argument covers all mixed scales. Independent mathematical review is requested.
