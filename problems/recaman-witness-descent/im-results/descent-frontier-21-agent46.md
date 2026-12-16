# Unrestricted witness-descent theorem through 21 descents (Agent46)

**Theorem.** Every finite unit-step word with at most 21 descents satisfies W<=D. This improves the 18-descent consequence of the [span-17 theorem](bounded-span-agent46.md). This is an exact computer-assisted companion, not a proof of the unrestricted original conjecture.

## Arithmetic and reduced slack
Use the down-index formula and notation of the span theorem. Write a_j for the number of ups after descent j and before descent j+1 (or the end). A witness crossing k=j-i descents requires odd k and uniquely determines b and e by
```
k b + sum_{p=1}^{k-1} (k-p)a_{i+p} = (k^2-1)/2
b+e+sum_{p=1}^{k-1} a_{i+p}=k+1.
```
In particular its interior block of n=k-1 runs has mass at most n+2. The span-17 relaxation counts distinct offsets e with 0<=e<a_j and omits the upper bound on the starting b. It has count R17>=W17. For D<=21 the only omitted spans are 19 and 21. There are at most max(0,D-18)+max(0,D-20)<=4 possible run pairs of these spans and at most one endpoint per pair. Thus any counterexample has R17>=W-4>=D-3 and has a long witness.

The span-17 checker caps symbols at 19 and certifies integer P with P(g(v,a))>=P(v)+w(v,a), w=number of relaxed offsets at the run minus one. For each transition let c(v,a)=P(g(v,a))-P(v)-w(v,a)>=0. Replace the final run by 19, increasing or preserving R17 and resetting to the root (all stored nonempty patterns have total symbol mass <=18). The word now has a closed path, so its total reduced slack is D-R17<=3. Capping the earlier run lengths preserves short counts and only decreases the mass of a selected long interior block. For k=19 or21, that block has n=18 or20, at most two preceding arbitrary run symbols, and at most two succeeding arbitrary symbols before the final reset symbol: there are at most D-n-1<=2 symbols outside the block and the reset. We may overapproximate by allowing two on *each* side independently.

## Exact finite computation
The checker reconstructs and checks the entire span-17 automaton and potential, then searches over block lengths 18 and 20. For each possible initial state reachable from the root after 0,1,2 arbitrary symbols at reduced cost <=3, initialize mass 0, retaining its already incurred cost. At depth n maintain minimum mass among all prefixes with a given pair (automaton state, cumulative reduced cost). Append each of the 20 symbols, add its mass, add the nonnegative reduced cost, and discard cost>3 or mass>22. Smaller mass dominates larger mass for the identical pair, because subsequent transitions, costs and tail feasibility depend only on state and already incurred cost. At the target block length n test all entries of mass<=n+2; exhaust tails of length 0,1,2, then the reset symbol. Prefix and tail costs are included, but their symbol masses are not included. No successful path was found in either case. Consequently a long witness is incompatible with reduced cost <=3, contradicting the necessary counterexample condition. The D<=18 case also follows directly from the span theorem. QED.

## Reproduction
```sh
g++ -O3 -std=c++17 problems/recaman-witness-descent/sims/bounded_span_slack_agent46.cpp -o /tmp/span-tail
/tmp/span-tail 17 20 3 2
```
Local execution, Dec 4 2026:
```
PASS relaxed K=17 raw_patterns=61396036 dominated=24803699 states=122800128 edges=2456002560 explicit=1430265780 trivial=1025736780 updates=20855652 maxpotential=6
root potential=6
prefix starts=69
LOWMASS n=18 budget=3 states=1860108 best_close_slack=4 accepted=0 minmass=1000000 partial=498255 minslack=0
LOWMASS_TAIL n=18 budget=3 prefix_tail_max=2 tried=1815562 passed=0 best_tail_close=4
LOWMASS n=20 budget=3 states=186701 best_close_slack=5 accepted=0 minmass=1000000 partial=186701 minslack=1
LOWMASS_TAIL n=20 budget=3 prefix_tail_max=2 tried=589300 passed=0 best_tail_close=4
```
The finite check is independent of the total word length. All calculations are exact integers. The source preserves the span-17 certificate construction and adds the reduced-slack DP. Independent replay/review and scoped priority are pending. No new original problem count. A promising next step is to bound multiple long offsets in the same target run via the backward partial-sum equations, then use a more restrictive mass budget to extend the descent frontier.
