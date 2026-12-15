# Exact configuration mixture master and weighted-cut pricing

Agent 138, issue #5426, 2026-12-15. Author-level companion to A149 individual transport, A64 quotient, and A19 weighted-cut pricing. No new original count.

A complete literal configuration chooses one valid group or matching option for every positive outside source. Let l(c) denote its load vector on the common quotient transport graph. A nonnegative integer mixture of complete configurations with weights summing to K covers every source exactly K times; its load is the corresponding weighted sum. Thus exact maxflow F of demand H proves L_r<=U_r+(H-F)/K. No per-source fractional data structure is needed for this subfamily.

For a successor-closed source-side cut R, its overload is
\[
a_R(c)=\sum_{v\in R}l_v(c)-\operatorname{cap}(R).
\]
The mixture's exact deficiency is the maximum of these affine functions over all cuts. Maintain a small set of configuration columns and previously returned cuts; the restricted LP minimizes the maximum of their scores. Its floating solution only proposes integer mixture weights. Every proposed mixture is re-solved by exact integer flow, independently verifying every source/sink capacity, nonnegative residuals, vertex balance and mincut equality. A restricted numerical objective is not an unrestricted lower bound unless supported by exact complete pricing.

## Warm repair

When the source capacities change, truncate every existing source flow exceeding its new capacity. The resulting deficits at internal vertices are nonnegative. Process the original forward DAG in topological order (groups, singleton shifts increasing, image shifts decreasing), cancelling positive outgoing flow to absorb each deficit and propagating that cancelled amount to the next vertex. Feasible flow before truncation ensures enough positive outgoing flow at each vertex; induction gives conservation at all vertices after repair. The total deficit reaching the sink equals the reduction in value. Then ordinary residual maximization gives the new exact flow. This is acyclic warm repair specialized to changes in whole-configuration mixtures.

## Complete weighted pricing

For nonnegative integer cut weights q_R, sum W<=8, set p_v=sum_R q_R 1_{v in R}. The minimum over all complete configurations of the weighted stored-cut score separates per E:
\[
\sum_E\min\{p_{g(E)},\,\min_{A\dot\cup B=C(E)}(p_{1+A}+p_{2+B})\}
-\sum_Rq_R\operatorname{cap}(R).
\]
Every stored cut is a legitimate successor-closed cut of the expanded network. Its group indicator is the one actually returned by the flow; this is precisely the finite master score, even if a zero-load group could also have been placed on the source side. A positive exact price would imply positive unrestricted optimal deficiency by the quotient minimax. Negative price only supplies a valid column, not a proof of tightness.

For canonical complement C of size 2k, assign each k-set A the coefficient 2^{b p_{1+A}} and each second-lane k-set B coefficient 2^{b p_{2+B}}, omitting costs >=W. Choose b so 2^b>binomial(2k,k). Zeta-product-Mobius gives the sum of these monomials over ordered complementary splits. At degree 2k, each radix digit counts actual splits of that total cost, with no carry. Low W digits suffice because the group option costs at most W. Unsigned 128-bit arithmetic is exact on these digits (bW<=128; at rank nine b=14). Find the least nonzero digit below the group cost, and then find a literal split attaining it. Exhaustive literal small-rank comparison independently verifies the pricing; chosen splits and their total weighted price are checked before adding the column. This is a practical restricted whole-configuration master, not the full per-source Pareto master of A19.

## Local results

[Exact C++ master](../sims/ensemble_layer_agent138.cpp) and [LP proposal driver](../sims/master_agent138.py). Compile with g++ -O3 -march=native -fopenmp -std=c++17. At rank five, K=64, start with two group-only columns (a zero-round layered seed and the built-in group-only configuration). The first exact priced column has minimum score -394 against the initial cut. The master eventually verifies weights (4,34,26), H=F=93,186, hence the known optimum L_5=2,366. Every pricing minimum is also checked by literal enumeration at ranks <=5.

At rank nine, a pure round-sixteen column exactly replays H=762,800,640, F=cut=760,630,784 at K=256 (loss 8,476). An equal mixture of four snapshots is worse (loss 15,284.75). Two exact weighted-cut prices were negative (-4,957,976 and -5,015,676 at weight sum 8); they generate legal columns but no positive witness. The first large damped mixtures are also worse than the incumbent. The stronger layered/maximal-cut trajectory is preferred for the current numerical upper bound. Restricted-master convergence and unrestricted tightness are not claimed. Independent review requested.
