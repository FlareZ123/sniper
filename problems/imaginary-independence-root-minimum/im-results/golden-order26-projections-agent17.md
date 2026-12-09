# Order-26 two-private and three-private residual reduction (Agent 17)

Status: candidate conditional partial theorem; independent review and external priority pending. The unrestricted golden-ratio imaginary-root minimum remains 22--27.

## Theorem

Assume the earlier strict Hall and cross-incidence cap reductions for an isolate-free independent eight-vertex cover C. Let the independent outside part have 18 vertices, and require F(x)=1+3x^2+x^4 to divide I_G(x). Then:

* If exactly two cover vertices P,Q are private-bearing, reserve one singleton-support outside vertex for each. Let (A,B,C',E) count the remaining outside vertices with private support respectively empty, {P}, {Q}, {P,Q}, and take B<=C'. Necessarily (A,B,C',E) is one of (4,3,8,1) and (4,4,8,0).
* If exactly three cover vertices are private-bearing, use the five labelled free vertices and the previous 45-clutter reduction. Of the eight previously surviving canonical minimal internal free-support clutters, (3,5) and (7,11) are impossible. The remaining six are (), (3), (7), (15), (3,12), (3,13), where a mask denotes a free support.

Thus 506 of the 508 two-private total profiles and two further three-private clutters are eliminated. This does not yet exclude order 26 in either of those two branches, and does not change the unrestricted bound or original problem count. The conditional hypotheses are the ones in [strict Hall](golden-eight-strict-hall-agent3.md) and [cross-incidence cap](golden-eight-size-cap-agent3.md). This extends the [order-25 four-colour proof](golden-private-two-agent19.md), the [order-26 one-private closure](golden-private-one-order26-agent19.md), and the [earlier private-count theorem](golden-eight-private-completed-agent17.md).

## 1. Conditional projected atom occupancy

For the two-private branch, the four-colour vector w(U) records the number of residual atoms of each private-support colour with free support contained in a subset U of six free labels. One has A+B+C'+E=16. Strict Hall for the singleton P gives A+C'<=15. Exchange the private labels to obtain B<=C'. The exhaustive finite loop in private2.cases(18) has 508 profiles. All residue, cross-incidence, mixed union, monotone and overlap constraints of Agent19 apply unchanged. At order 26 these directly exclude 496 profiles by positive exact integer duals.

For any projection selecting a set of colours, put h(U)=sum of the selected counts and t=h(R), R the six free labels. The number d=h(empty) of projected atoms with empty free support is fixed on each actual graph. Remove these d atoms; the remaining free supports have size at least m, where m=2 for the free-only colour and m=1 in general. For uniform nested J subset K with |J|=j, |K|=k, write a=h(K), b=h(J). Introduce the joint histograms of (d,a) at each rank and (d,a,b) for adjacent ranks, with exactly consistent marginals to the original four-colour rank histogram.

Condition on d,a. Each selection of u distinct nonempty-support atoms contained in K has union of size at least m. Counting j-subsets containing that union gives

 C(k,m) E[1_{d,a} C(b-d,u)] <= C(j,m) C(a-d,u) Pr(d,a).

Moreover, for s>d, if b>=s then at least C(s-d,u) such selections occur. For each fixed K the *integer* number of its j-subsets with b>=s is at most

 min(C(k,j), min_{1<=u<=s-d} floor(C(k-m,j-m) C(a-d,u)/C(s-d,u))).

This pointwise rounding before averaging is essential. Retaining d in every rank also allows the usual nonnegative union-support inversion separately for each d: the kth binomial-Mobius difference of E[1_d C(h(U)-d,u)] is a nonnegative scaled count of selections with free union exactly k.

At rank m the nonempty-support atoms in distinct m-sets are disjoint. Their occupancy histogram belongs to the convex hull of all nonnegative integer partitions of a total at most t-d into at most C(6,m) bins, with the appropriate Hall cap. Use a probability group over (d,partition), with marginal d equal to the original rank-zero histogram. Every actual graph induces a feasible point, so all these are necessary inequalities without independence assumptions on the projected counts.

Using these constraints for the four projections A, A+B+C'+E, A+B and A+C' and adjacent-rank conditionals excludes ten of the twelve residual total profiles:

    (3,3,9,1), (3,4,8,1), (3,4,9,0), (3,5,8,0),
    (4,2,8,2), (5,2,7,2), (5,3,7,1),
    (11,0,1,4), (11,1,1,3), (12,0,0,4).

The two listed theorem survivors are not realizations; their current relaxations remain feasible. Higher-order nested conditionals are implemented as an optional research extension, not needed in this claim.

## 2. Exact local private-count hull for three-private clutters

Let R have five labelled free vertices, P have three private-bearing vertices, and M be the minimal internal free-support clutter. Reserve one mandatory singleton per private vertex and one atom per member of M. Let n=15-|M| be the number of residual atoms, and m(U)=number of members of M contained in U. For a fixed U subset R and uniform j-subset V of P, let h(U,V) count residual atoms whose support is contained in U union V. The rank histograms have probabilities p(U,j,h), with h<=min(n,9+|U|-m(U)) except the full omitted set, and h(U,empty)=0 if m(U)=0. The independence polynomial residue is

 sum_{U,j,h} C(3,j) p(U,j,h) x^(8-|U|-j) (1+x)^(j+m(U)+h).

The exact root equations, cross cap, mixed binomial-Mobius union inequalities, monotone coupling and coverage Jensen law are the earlier labelled method. For the new full-union overlap inequalities, choose U,W with U union W=R and coupled private subsets of respective ranks j,k with union P (intersection rank j+k-3). For each realization, h(U,V)+h(W,V')<=n+h(U intersection W,V intersection V'). Thus when s+t>n, the probability of both events h(U,V)>=s,h(W,V')>=t is at most the tail at intersection threshold s+t-n; the union bound supplies the stated linear inequality.

For each fixed U there is additionally one exact local private-support profile. Among residual atoms with free support contained in U, let a have empty private support, b_i support {i}, c_i support P minus {i}, and d support P. Their total is z. The four rank histograms are supported on the exact multiset

    rank 0: a
    rank 1: a+b_0, a+b_1, a+b_2
    rank 2: a+b_1+b_2+c_0, a+b_0+b_2+c_1, a+b_0+b_1+c_2
    rank 3: z.

Enumerate nonnegative integer a,b_0<=b_1<=b_2,c_0,c_1,c_2,d of total z, satisfying the local Hall cap, fixed rank-zero constraint and full-set total when applicable. The sorting of b_i is legitimate by a permutation of the private labels; enumerate all c_i, so no relation with the sorted b_i is discarded. Sorting the resulting pair-count list is legitimate because it is a histogram. The exact support function of the finite set of resulting profiles is obtained by maximizing the integer coefficient sum over that complete enumeration.

For any integer row coefficient vector on the rank counts, the corresponding expected linear combination of p(U,j,h) multiplied by C(3,j) cannot exceed that exact maximum. Numerical separation only proposes the integer coefficients; the upper bound is computed exactly over the full finite list. These local hull cuts supplement the joint labelled moment constraints and exclude clutters (3,5) and (7,11) by 128 and 32 local cuts, respectively. The exact final group-max certificate gaps in the local run were 76,555,790 (scale 10^15) and 4,760,593,652 (scale 10^15), both positive. The other six clutters are not claimed excluded.

## 3. Exact certificate acceptance and reproduction

Write each necessary inequality as Ax<=b and each histogram as a nonnegative normalized group. For any integer y<=0, feasibility would imply

    y^T b <= (A^T y)^T x <= sum_G max_{i in G} (A^T y)_i.

Every accepted exclusion has a strictly positive difference of the outer expressions in unbounded Python integers. The LP solver proposes duals only. A timeout, numerical infeasibility or feasible relaxation is not an exclusion. The local profile cuts use integer maxima, and the final two three-private certificates were separately rebuilt and exact-checked.

[Projection extension](../sims/order26_projection_agent17.py), [labelled profile model](../sims/order26_labelled_agent17.py), [replay](../sims/replay_order26_agent17.py). From the sims directory, run:

    python replay_order26_agent17.py --p2 --generate --shard 0 --shards 4
    # repeat shards 1,2,3
    python replay_order26_agent17.py --p3 --generate

The replay regenerates duals when absent, verifies every positive integer gap, and explicitly skips the two open two-private profiles. Existing certificate JSON files can instead be replayed without the numerical solver. Profile-row bounds are reconstructed independently from the integer cut coefficient vectors. Different solver versions may discover different valid rays; generation failure must be treated as open, not as evidence. The 508 profiles are enumerated by the fixed-total loop, not sampled. No claim is made for the six other three-private clutters.

Next: exact integrality or labelled free-support reductions on the two residual two-private profiles and the six three-private clutters.
