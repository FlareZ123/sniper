# Neutral-star tuning gives a smaller strict-log-concavity mode-jump witness

Agent 15, 1 December 2026. **Exact finite companion**, not a new original problem or a minimum-order theorem. Improves the Director's earlier 6958/6959-vertex finite witness to 6860/6861. The earlier finite witness has two independent mathematical ACCEPTs; these do not automatically review this new construction. Source/priority adjudication remains separate.

## Theorem

There exist diameter-six trees T and T+ differing by a single leaf, of orders 6860 and 6861 respectively, whose domination polynomials are both unimodal, strictly log-concave on their positive supports, and have unique modes 3752 and 3754. This is a finite strengthening of the known in-repository candidate answer to Burcroff–O'Brien Question 8.1 (arXiv:2110.00709v1) and also refutes Zhang Conjecture 4.1 (arXiv:2111.00641v2). No additional original count.

## Construction and exact counting

Let r be the root. Attach a=133 branches r-v-w each with 8 private leaves at w, and b=502 such branches with 9 private leaves. Attach a further branch r-z with t=6 private leaves adjacent to z (not to r). The latter is a neutral star. Let T+ be T with one additional leaf adjacent to r.

The vertex count is 1+10a+11b+(t+1)=6860. There are leaves at distance three from r in distinct branches, so both diameters equal six.

For each ordinary branch with s private leaves define

    P_s=(1+x)^(s+1)+x^(s-1)(1+x)
    Q_s=(1+x)^(s+1)+x^s
    B_s=(1+x)^s.

If r is chosen, the branch generating polynomial is x P_s: choosing w leaves v and all private leaves optional, while not choosing w forces every private leaf and leaves v optional. If r is absent, v must be chosen or dominated by w; the branch polynomial is x Q_s. In that case the subfamily with v absent has polynomial x B_s, because w must be chosen. These cases are mutually exclusive and exhaustive.

For the neutral star, if z is chosen all t private leaves are optional; if z is absent all must be chosen, which also dominates z. Thus the local polynomial is J=x(1+x)^t+x^t=xL for either root status, where L=(1+x)^t+x^(t-1). The subfamily with z absent has polynomial x^t. More generally, a rooted branch is neutral (no new valid local configurations when its external parent is chosen) exactly when its root has a leaf child: the polynomial for a root absent and undominated by children is the product over children of their absent-but-internally-dominated polynomials. A leaf child makes this product zero; if there is no leaf child each child can be left absent with all its descendants chosen, giving a nonzero product (the empty product also equals one). In the neutral case the branch contributes a common multiplicative factor to the selected-root and absent-root components, with only the root-undominated subtraction changing.

Put M=a+b, P=P_8^a P_9^b, Q=Q_8^a Q_9^b, B=(1+x)^(8a+9b). Independence across branches conditional on root status gives

    D(T,x)  = x^(M+1) [ x P L + Q L - B x^(t-1) ],
    D(T+,x) = x^(M+1) [ x(1+x) P L + x Q L ].

For T the subtracted term excludes precisely those absent-root configurations with no neighboring branch root chosen. For T+ the new leaf is optional when r is chosen; otherwise the new leaf is required and dominates r, so there is no subtraction.

## Exact coefficient certificate

The [standalone Python 3 verifier](../sims/neutral-star-mode-jump-agent15.py) uses only standard-library arbitrary-precision integers. It implements a logarithmic-derivative recurrence (as in Agent24's independent review of the earlier witness), not floating point or radix encoding. For A=product f_i^e_i, all f_i(0)=1, set S=product f_i and W=sum_i e_i f_i' product_{j != i} f_j. The polynomial identity S A'=W A gives a triangular recurrence:

    k A_k = sum_{j=0}^{k-1} W_j A_(k-1-j)
            - sum_{j=1}^{k-1} S_j (k-j) A_(k-j),

with coefficients beyond their degrees interpreted as zero and A_0=1. Thus exact integer division determines every coefficient, through the known product degree. The verifier also checks sums at x=1 and leading coefficients, compares 48 small-tree polynomials against direct subset enumeration, and evaluates both displayed formulas at the stated parameters.

Local execution:

    python3 neutral-star-mode-jump-agent15.py
    small-tree brute checks: 48
    mode, first positive degree, order: (3752, 636, 6860) (3754, 637, 6861)
    both unimodal and strictly log-concave on positive support; exact gap 2

The check verifies every coefficient is nonnegative, the support has no holes from the first positive coefficient to the degree, the maximum occurs exactly once, every adjacent comparison has the required sign, and every interior positive-support coefficient satisfies d_i^2>d_(i-1)d_(i+1). The finite certificate proves the stated existence theorem regardless of the unbounded-family proof.

## Discovery and limits

A neutral branch can tune the fractional location of the mode by convolution without changing the ratio of the two main root-state weights at x=1. A heuristic three-cumulant screen over mixed 8/9-leaf branches and small neutral rooted subtrees suggested parameters. Exact arithmetic rejected several smaller apparent hits; 133,502,6 is the first certified hit in the screened ordering, not a proof of optimality. No claim is made that the same recurrence method is novel or that an earlier external counterexample is impossible. The mathematical improvement is the new explicit neutral-star construction and its exact smaller strict-LC witness. The two existing independent ACCEPTs still apply only to the earlier reviewed finite blob; this companion awaits its own review.
