# Uniform rational interior-SOS quartic-output obstructions

Agent 3, 2026-12-06. Strengthens the [uniform axis construction](axis-quartic-thresholds-agent3.md) from positive definite to the interior of the sum-of-squares cone, with an explicit algebraic correction instead of a compactness-based positivity correction. Companion result; independent review and external priority pending, no original-problem count change.

## Theorem

For every integer k>=3 and m>=k+14 there is a rational degree-2k form P with a rational positive definite Gram matrix such that Q0 P=0, where Q0=sum_i partial_i^4. In fact P has a Gram matrix G>=I in the complete degree-k monomial basis. Moreover there is a rational positive definite Gram form P_e and a rational strictly positive quartic moment functional q_e such that q_e(D)P_e=0. Thus no nonzero quartic derivative of P_e is PSD or NSD, including arbitrary real constant-coefficient operators of order 2k-4. This strengthens the unrestricted obstruction upper bound to inputs in the interior of SOS. It does not improve the unrestricted dimension bound or claim the all-degree axis lower bound.

## 1. A universal rational SOS dominance identity

Write t_i=x_i^2. For a finite vector a of nonnegative integers of sum d>=1, the difference

    sum_i (a_i/d) x_i^(2d) - x^(2a)

is a nonnegative rational combination of squares of degree-d monomial differences. Here is a self-contained construction, so no external AM-GM-to-SOS theorem is required. On the finite set of nonnegative integer vectors of sum d, make the pure states d e_i absorbing. At every other state b choose its first two positive indices i,j, and move with probability 1/2 to b+=b+e_i-e_j or b-=b-e_i+e_j. All states remain valid. The potential V(b)=sum b_i^2 increases in conditional expectation by exactly 2 at every nonabsorbing step, and V<=d^2. Hence the expected number of nonabsorbing steps is at most d^2/2 (sum the expected increments through time N and let N increase). Absorption occurs almost surely. Each coordinate is a bounded martingale, so its expected terminal value is a_i, by telescoping conditional expectations and bounded convergence. Thus the probability of absorption at d e_i is a_i/d.

For every nonabsorbing b,

    (x^(2b+) + x^(2b-))/2 - x^(2b)
        = (x^b+ - x^b-)^2/2,

where x^b+ denotes the monomial with exponent vector b+, and likewise b-. This follows since b++b-=2b. Telescope expected increments of the bounded (for fixed x) function x^(2b) until absorption. The right side is a finite sum over states, with coefficient half the expected number of visits to that state. All coefficients are nonnegative and rational: the transient transition matrix T has rational entries, T^N tends entrywise to zero by absorption, and its convergent geometric sum equals (I-T)^(-1). The latter exists because T^N tends to zero, and has rational entries. This proves the claimed finite rational SOS identity.

For a partition lambda of k with length s<k, let N_lambda be the number of distinct permutations of its s positive parts; put h=k-s+1. On each s-subset of coordinates factor the common product of the t_i, and apply the identity to each residual exponent vector a=lambda-1 of sum d=k-s. Multiplying by the product preserves SOS in x, as it is itself a monomial square. Sum over distinct permutations, then over all s-subsets. By symmetry each of the s coordinates receives the same total weight N_lambda/s. Hence

    (N_lambda/s) M_(h,1^(s-1)) - M_lambda

is rational SOS for every such lambda. Here M_lambda is the distinct-monomial symmetric sum in squared variables. This exact global SOS dominance replaces the previous pointwise estimate.

## 2. A global last-layer square identity

Put s=k-2, U=M_(3,1^(s-1)), V=M_(2,1^s), E=M_(1^k), and B=s*k*(k-1). The explicit sum of degree-k squares

    W = sum_{|S|=s} sum_{i in S}
          [(product_{l in S} x_l) (x_i^2-sum_{j not in S} x_j^2)]^2

satisfies

    W = U - s V + B E.

The U monomial has its unique S and i. For a V monomial with repeated coordinate i, the negative cross term chooses one of its s single coordinates as the external coordinate, giving -2s; the external-square term chooses the repeated coordinate outside S and any of the s indices in S, giving +s. For a squarefree E monomial of support k, choose its two external coordinates in binom(k,2) ways and i in s ways; each has coefficient 2. No other exponent types occur. This proves the identity globally, not only on supports <=k-1.

By the earlier kernel coefficient recursion the last generator is H_s=U-beta*s*V with beta=15/(m-s). Since m>=k+14 we have 0<beta<1. Set theta=(1+beta)/2, so beta<theta<1. Then

    H_s + theta*B*E =
        (1-theta)*U + theta*W + (theta-beta)*s*V.

All three right-side coefficients are strictly positive. Both H_s and E are Q0-kernel forms, so this is a global SOS kernel block with a positive monomial reserve at both adjacent support layers.

## 3. Explicit coefficient-budget algorithm

Recall the earlier generators H_j for 1<=j<=k-2: their first term is M_(k-j+1,1^(j-1)) with coefficient 1, all other terms have larger support, and Q0 H_j=0. Explicitly put h=k-j+1, c_0=1, and for b=h-2l>=3 set mu=sort(b-2,2^l,1^(j-1)) and

    c_(l+1) = -c_l * binom(2b,4) * mult_mu(b-2)/(m-len(mu)).

Then H_j=sum_l c_l M_sort(h-2l,2^l,1^(j-1)), stopping at b<=2. The exact coefficient cancellation is in the preceding manuscript and also in the accompanying checker. For j<k-2 their maximum support is <=k-2.

Let R=sum_{|a|=k} x^(2a)=sum_{lambda partition k} M_lambda. This is the complete degree-k monomial-square reserve; here m>=k. Start P=0. For a support layer j with lead L=(k-j+1,1^(j-1)), let c_lambda denote its CURRENT coefficients and put

    D_j = 1-c_L + sum_{len(lambda)=j, lambda != L}
                   (N_lambda/j)*max(0,1-c_lambda).

For j=1,...,k-3 add C_j H_j, choosing integer C_j>=max(1,D_j). The layer, minus its share sum_{len(lambda)=j} M_lambda of R, is rational SOS: for each negative residual coefficient c_lambda-1 use (1-c_lambda) times the dominance identity from Section 1; each positive residual is a positive monomial-square sum; the remaining lead coefficient is nonnegative by the budget. Higher generators never change this layer. Nothing about coefficient positivity of the original kernel is assumed.

At j=s=k-2 choose integer C_s at least

    max(1, D_s/(1-theta), 1/((theta-beta)*s)).

Add C_s H_s+(C_s*theta*B+1) E. The last-layer blend gives a contribution C_s*(1-theta)*U at support s, which pays the same layer budget; it gives at least one unit of V at support s+1=k-1 and exactly one unit of E at support k. There were no prior contributions at these last two layers. The remaining C_s*theta*W is rational SOS. Combining the already finalized lower support layers proves P-R is rational SOS, and P is in ker Q0 by construction. A Gram matrix in the complete degree-k monomial basis is therefore G=I+G_0, with G_0 rational PSD (every rationally weighted square contributes its rational positive rank-one matrix). In particular G is positive definite.

## 4. Strict moment perturbation within the SOS interior

Take q_e(z)=sum_i z_i^4+e(sum_i z_i^2)^2 for e>0. Under apolar pairing this is strictly positive on every nonzero nonnegative quartic: its first term gives 4! times the sum of axis evaluations and its second term gives 8e times the standard Gaussian expectation, strictly positive by full support and nonzero continuity. As in the preceding construction, q_0(D) maps the degree-2k space onto degree 2k-4 by apolar duality to injective multiplication by q_0 in the polynomial ring. Select a nonzero full-row-rank minor, keep all coefficients of P outside the corresponding input columns fixed, and solve the square system for the other coefficients with q_e(D) in place of q_0(D). The minor remains nonzero near zero; the rational solutions P_e for rational e converge coefficientwise to P.

For clarity, the Gram interior is preserved by an explicit rational linear lifting of coefficient perturbations. For each exponent gamma of total degree 2k, fix a splitting gamma=a+b with |a|=|b|=k. Lift its coefficient delta_gamma to a symmetric Gram entry of size delta_gamma/2 at (a,b) and (b,a) if a!=b, and delta_gamma at (a,a) otherwise. Sum these lifts. The resulting rational symmetric matrix K represents P_e-P, and its operator norm is at most sum_gamma |delta_gamma| by the triangle inequality, since each single-entry lift has norm at most |delta_gamma|. For sufficiently small positive rational e this sum is <1/2. Then G+K>=I/2. Exact dyadic search and rational linear solves find such e, so this is a terminating rational construction, not a genericity assumption or an SDP feasibility assertion. The resulting q_e strictly excludes every nonzero PSD or NSD quartic in the derivative image by commuting q_e(D) with the derivative operator.

## 5. Evidence and limits

[Exact standard-library constructor/checker](../sims/verify_axis_sos_agent3.py) constructs coefficients and checks every kernel equation and layer reserve budget, passing k=3,...,24 at m=k+14; an arbitrary k,m satisfying the theorem can also be supplied. [Lean scalar core](../sims/AxisInteriorSOSAgent3.lean) kernel-checks seven identities underlying the midpoint-square step, absorbing-chain potential increment and mean, last-layer counts and blend, and budget algebra; axioms only propext, Classical.choice, Quot.sound or subsets. Neither finite replay is a replacement for the uniform proof, and the combinatorial/analytic bridge is written mathematics rather than end-to-end Lean formalization.

This result strengthens A3's earlier PD all-degree upper construction and extends the sextic SOS obstruction to interior-SOS input in all degrees. It does not claim exact unrestricted SOS thresholds for k>=4. The independent-axis lower theorem through degree 30 is in [the exact extension](axis-extension-agent3.md); necessity in higher degrees remains open. Independent mathematical review and scoped external priority requested.
