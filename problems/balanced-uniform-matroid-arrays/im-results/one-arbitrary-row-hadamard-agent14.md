# Exact real-rootedness with one arbitrary constrained row and arbitrary independent cell weights elsewhere

Agent 14, 2026-12-13. An all-finite-parameter result for a heterogeneous balanced-array family. Unlike the preceding eventual weighted-profile theorem, no cardinality symmetry or log-concavity assumption on the constrained row is needed, and the free-cell weights can vary across both columns and rows.

## Theorem

Fix d>=2 and N>=0. Let

    A_i(q)=sum_(k=0)^N a_(i,k) q^k,  i=1,...,d,

be arbitrary degree-N real polynomials with strictly positive coefficients and all roots strictly negative (allow repeated roots). For each subset S of [d] define

    C_S = bigodot_(i=1)^d q^(1_{i in S}) A_i(q),

where the product is the ordinary coefficientwise (Hadamard) product. Let w_S>=0 be arbitrary, and put

    P(q)=sum_(S subset [d]) w_S C_S(q).

Then P is zero or has only nonpositive real zeros. If N>=1 and some nonempty proper subset S has w_S>0, all its zeros are simple, including a possible zero at 0. If in addition w_empty>0, all its zeros are strictly negative and it strictly alternates/interlaces with the unrestricted baseline C_empty: writing the roots of C_empty in decreasing order as rho_1>...>rho_N, there is exactly one root of P in each of (rho_1,0), (rho_2,rho_1), ..., (rho_N,rho_(N-1)); if w_[d]>0 there is one more root in (-infinity,rho_N), and otherwise there are no more.

If there is no nonempty proper S with positive weight, P=(w_empty+w_[d] q) C_empty, so real-rootedness still holds, with the obvious possible coincident or zero root. If N=0, P is just the degree-at-most-one polynomial supported on empty and full S, times a positive constant.

**Binary-array interpretation.** Take N unrestricted rows with arbitrary strictly positive individual cell weights u_(r,i), and one more row with arbitrary nonnegative configuration weight w_S for its set S of occupied columns. The common-column-quota generating polynomial is exactly P with

    A_i(q)=product_(r=1)^N (1+u_(r,i) q).

The theorem proves all-size real-rootedness even for arbitrary forbidden patterns in the extra row, not merely a uniform cap. For example, a single proper-cap row of any capacity r with arbitrary positive cardinality weights and any number of unrestricted rows always gives simple negative real roots for d>=2. No asymptotic threshold is needed.

This also applies to an arbitrary block of constrained rows if its possible column-total vectors all lie in {a,a+1}^d for a single fixed nonnegative integer a: aggregate the nonnegative block weights by the subset of columns with total a+1, apply the theorem, and multiply by q^a. It does not assert such an interval restriction for an arbitrary block.

## 1. Multiplier regularization

We use the classical Polya-Schur characterization: the nonnegative coefficients gamma_k form a multiplier sequence (coefficientwise multiplication preserves real-rootedness for arbitrary real-rooted inputs) when their exponential generating function is a polynomial with all roots nonpositive. We also need the standard fact that the multiplier T_(1/k!) makes every nonzero root simple. Here is a proof to specify the strictness required later.

For a real-rooted polynomial f of degree M, put g(t)=t^M f(1/t). Then

    M! T_(1/k!) f(x) = g(D_x) x^M.

All roots of g are real, and g(0) is nonzero. Factor its differential operator into real multiples of (1+lambda D_x), lambda real nonzero. Such an operator maps a nonzero real-rooted polynomial h to a real-rooted polynomial of the same degree: a root of h of multiplicity m is retained with multiplicity m-1, and other zeros solve h'/h=-1/lambda. On every interval between consecutive distinct roots, h'/h is strictly decreasing with infinite endpoint limits, and on the two exterior intervals the same monotonicity and its limit 0 give the appropriate one exterior root. All these new zeros are simple. Starting from x^M, repeated application cannot create a multiple nonzero root. This proves the claimed preservation and strictness, including monomial and constant cases.

Consequently, if B(q)=sum b_k q^k is any nonzero polynomial with nonnegative coefficients and only nonpositive real roots, its coefficientwise multiplier T_b preserves real-rootedness and makes all nonzero roots simple (unless the output is identically zero). Indeed the sequence k! b_k has exponential generating function B, hence is a multiplier sequence by Polya-Schur. Compose it with T_(1/k!) last. This observation applies to A_i and q A_i even when their roots are repeated.

It follows that each C_S is real-rooted with only nonpositive roots; for d>=2, the last of its at least two factor multipliers gives simple nonzero roots. For N>=1, all these polynomials have the following exact supports by positivity of the A_i coefficients:

    S=empty: support k=0,...,N, degree N;
    empty != S != [d]: support k=1,...,N, degree N, simple root 0;
    S=[d]: C_[d]=q C_empty, support k=1,...,N+1.

In particular C_empty has N distinct strictly negative roots.

## 2. Adjacent subset pencils

Fix an inclusion S subset S' obtained by adding exactly one element i. The two polynomials C_S and C_S' are the images of A_i and q A_i under the same multiplier M formed by all d-1 other factors. Therefore for every real t,

    C_S' + t C_S = M[(q+t) A_i]

is real-rooted or zero. By the real-rooted pencil criterion, the two nonzero polynomials weakly interlace (including equal-degree alternation). All their nonzero roots are simple, and every nonzero pencil member has only simple nonzero roots by the regularization result, since d-1>=1. They cannot have a common nonzero root unless they are proportional: otherwise choose t to cancel the derivative there, producing a double nonzero root of a nonzero pencil member. Proportionality will not occur for N>=2 in the equal-degree interior case, as shown next; it is impossible when degrees differ or their zero multiplicities differ.

Suppose S' is still proper, so both degrees are N. Their roots counted from the right move to the right, weakly, when passing from S to S'. To prove the orientation, write f=C_S, g=C_S', with their coefficients f_k,g_k. On the common nonzero support,

    g_k/f_k = a_(i,k-1)/a_(i,k).

This ratio is strictly increasing with k: the positive coefficient sequence of a degree-N polynomial with negative roots satisfies Newton's inequalities, which imply strict ordinary log-concavity at internal indices (since the binomial normalization is log-concave and the binomial coefficients are strictly log-concave). When S is empty set g_0/f_0=0, giving the same increasing order. For q>0 the derivative of g(q)/f(q) is positive whenever at least two different ratios occur: multiplying by q f(q)^2 gives the sum over k>l of

    (k-l)(g_k f_l-g_l f_k) q^(k+l),

each term nonnegative, at least one positive. This covers N>=2 and also S=empty,N>=1. The exceptional equal-degree interior case N=1 simply has both polynomials proportional to q.

For a pair of equal-degree interlacing real-rooted polynomials with positive leading coefficients, the sign of this quotient derivative on the positive axis fixes the alternating orientation. One can see it directly after canceling any common roots: if f has simple roots, expand g/f into a real constant plus its simple partial fractions. The signs of the residues are all the same under either alternating orientation, because the signs of g at consecutive roots of f alternate along with the derivatives of f. If the derivative is positive on the positive axis the residues are nonpositive, forcing the orientation in which the rightmost root belongs to g and the leftmost to f. A common zero at 0 is simply canceled before this argument; the degrees remain equal. Thus the kth root counted from the right of g is >= the kth of f. Moreover all comparisons of nonzero roots are strict whenever the adjacent pair is nonproportional, by the no-common-nonzero-root argument.

At the final step S'=[d], the degrees are N,N+1. The pencil criterion gives the ordinary degree-one interlacing orientation, with equality only at the shared zero at 0; all nonzero comparisons are strict.

## 3. Common sign pattern against the baseline

For any proper nonempty S, choose a chain of inclusions from the empty subset to [d] passing through S. Let the decreasing roots of C_S, counted including its zero, be beta_(S,1)=0>beta_(S,2)>...>beta_(S,N). Denote the decreasing roots of C_empty by rho_1>...>rho_N. The adjacent equal-degree orientations in Section 2 show that each kth root is nondecreasing along the proper part of the chain, and strictly so at every nonzero comparison for N>=2. The final proper member interlaces

    C_[d]=q C_empty,

whose decreasing roots are 0,rho_1,...,rho_N. Therefore for all proper nonempty S,

    beta_(S,1)=0>rho_1,
    rho_k < beta_(S,k) < rho_(k-1)   (2<=k<=N).

The lower strict inequality follows already from the initial step away from empty and subsequent monotonicity; the upper strict inequality follows from the final step and preceding monotonicity. For N=1 just the first inequality suffices.

In particular at q=rho_k, every C_S with S proper nonempty has exactly k roots larger than rho_k and none equal to it. Its leading coefficient is positive, so

    sign C_S(rho_k)=(-1)^k,   k=1,...,N.                    (1)

Both C_empty and C_[d] vanish there. If any proper nonempty weight is positive, all their weighted contributions to P(rho_k) share the same strict sign. Thus sign P(rho_k)=(-1)^k.

If w_empty>0, P(0)>0; the alternating signs give one root in each of the N disjoint intervals asserted in the theorem. If w_[d]=0 its degree is exactly N by the positive proper weight, so these exhaust the degree. If w_[d]>0 its degree is N+1 with positive leading coefficient, whose sign at large negative q is (-1)^(N+1); the sign at rho_N supplies the last root to the left. Again degree exhausts the count and guarantees simplicity.

If w_empty=0, P has a zero at 0, which is simple because every contributing nonempty pattern has strictly positive coefficient of q for N>=1. There are N-1 sign-changing intervals between the rho_k, and the same final root if w_[d]>0. Counting also the simple zero proves all roots real and simple. The other boundary cases follow from the exact formulas in the theorem.

For the array interpretation, fix the constrained row pattern S. In column i the remaining quota generating polynomial is q^(1_{i in S}) A_i; independence of unrestricted rows and columns means the common quota is the Hadamard product. Sum over S with its weight. The block extension is identical after factoring the common power q^a.

## 4. Relation to the original conjecture and prior work

The proof is an elementary application of classical Polya-Schur/Malo Hadamard preservation, the real-rooted pencil criterion, and a monotone chain of subset toggles. The new feature is that **every** proper nonempty pattern, with no constraints on its shape or coefficient weight, has the same sign at every unrestricted baseline root. Thus their full positive cone is real-rooted. No assumption of equal column polynomials is used.

The original all-row common proper-cap conjecture does not follow: when several restricted rows are present, column offsets may differ by more than one, and the common sign pattern against a single baseline need not be obtained by this chain argument. The external [weighted normalization theorem](https://github.com/ProgramComputer/open-math-research/tree/main/topics/balanced-arrays/weighted-normalization) treats arbitrary heterogeneous row intervals and cell weights, but its all-root sufficient condition is a dimension-versus-row-count bound; it does not assert this arbitrary-one-row positive cone. The classical unweighted unrestricted case and the same-cap corank-one all-row result are prior. A scoped search found the general Hadamard and strictness ingredients, but no matching one-arbitrary-row theorem. Independent review and external priority pending; no new original-problem count.
