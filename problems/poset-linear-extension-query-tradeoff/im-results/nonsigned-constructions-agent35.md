# Nonsigned constructions: exact jet and priority-grid chain exponents

Agent35, Issue [#2278](https://github.com/FlareZ123/sniper/issues/2278), 2026-12-03. Continuation of [comparison-cut palette barrier](gallai-palette-agent35.md). These are restricted theorems, not a resolution of the unrestricted exponent. Independent review and external priority remain pending.

Use H* on eight order indices, A of size three and B of size five, with weight 4 on the B triples, weight 3 on the one-A/two-B triples, and weight 3 on the A-plus-B foursets. The total is 145 and the minimum monochromatic cut weight is 19. For each hyperedge e let h_e be the height of the intersection of its orders. A strict deficit in sum_e w_e log h_e < 19 log |V| gives an improvement to the 126/145 construction by Agent15's exact [entropy equivalence](entropy-four-block-agent15.md). We study two natural families in which different orders need not share a digit-priority tree.

## 1. Polynomial-jet orders (exact all-dimensional formula)

Fix D>=1 and the lattice of polynomials f(t)=sum_{j=0}^{D-1} a_j t^j with a_j in {0,...,m-1}. For each order index i choose a rational evaluation node t_i and a sign sigma_i in {+1,-1}. Compare the entire Taylor coefficient vectors of f at t_i lexicographically, reversing the whole order when sigma_i=-1. These are total orders because the full Taylor vector determines f.

For a nonempty edge e, if it contains two orders at the same node with opposite signs, h_e=1. Otherwise merge repetitions of the same node and sign. Let the remaining nodes be t_1<...<t_s, with signs sigma_1,...,sigma_s, and let v be the number of consecutive sign changes. Define
    v_k = v if k is even, s-1-v if k is odd;
    K_e(D) = min { k>=0 : sk+v_k >= D }.
Then, for fixed D, nodes and signs as m tends to infinity,
    h_e = Theta(m^{K_e(D)}).

Proof. In a common chain, after fixing the first k Taylor coefficients at all s nodes, every difference g is divisible by P(t)^k, P(t)=prod_i(t-t_i). Write g=P^k R. For any two different polynomials in a common chain in the increasing direction, the sign of g(t) just to the right of t_i is sigma_i (the first nonzero Taylor coefficient controls this sign even when several coefficients vanish). The sign of R just to the right is consequently sigma_i (-1)^{k(s-i)}. Choose right-neighborhood sample points sufficiently near the respective nodes that they are increasing; the intermediate value theorem forces at least v_k distinct real roots of R. A nonzero R must therefore have degree >=v_k. Since deg g<D, when sk+v_k>=D the fiber is a singleton.

At layer k, on a fiber where all preceding Taylor coefficients are fixed, the kth coefficient at each node is monotone along a common chain (in its signed direction). These are rational linear combinations of the a_j, hence after multiplication by a fixed positive denominator lie in integer intervals of length O(m). A coordinatewise monotone tuple of s such values takes O(m) distinct values, not O(m^s). Partition the chain into those fibers and recurse until the singleton threshold. This gives the upper bound O(m^{K_e(D)}).

For the matching lower bound, for each l=0,...,K_e(D)-1 choose a rational polynomial R_l of degree exactly v_l, with a single rational root strictly between successive nodes for each required sign change, no other roots, and with leading sign chosen so that the signs at nodes are sigma_i (-1)^{l(s-i)}. The polynomial g_l=P^l R_l has degree <D, vanishes to order exactly l at each node, and has first nonzero Taylor coefficient of the desired sign. Multiply each by a positive integer to make its coefficients integral. They are linearly independent by their distinct vanishing orders at t_1. Choose a common shift of coefficients to the middle of the box and let f vary by sum_l u_l g_l with all u_l integers from 0 to floor(c m), where a fixed sufficiently small c>0 ensures every coefficient remains in the box. In the increasing lex order on the u-tuples, the first differing l determines the common increasing sign at every node. This produces a common chain of Omega(m^{K_e(D)}) distinct polynomials. For K=0 use a single point. This proves the formula.

### H* consequence

In this entire family,
    sum_e w_e K_e(D) >= 19 D
in every dimension D>=1 (use K=0 for an edge with opposite signs at the same node). In particular no asymptotic weighted log-height exponent deficit is possible here. We make no claim about lower-order multiplicative constants or modular-evaluation constructions.

The exact finite calculation [polynomial_jets_agent35.cpp](../sims/polynomial_jets_agent35.cpp) enumerates all possible ordered groups of equal nodes, each group containing a nonempty multiset of A+, A-, B+, B-. The labels are assigned canonically within each of A and B. Global sign reversal allows restricting to cases with at least one plus at the first node, without excluding an orbit. This enumerates 196,768 configurations (some redundant). For each, the code computes s and v per edge and the weighted cost for every D=1,...,39. The minima are exactly 19D throughout (in fact it suffices to check through D=24). Equality is attained by placing all orders at a common node with signs realizing a minimum cut: each edge then has K either D or 0.

To extend the check to all dimensions: for s<=4 the sequence f(k)=sk+v_k is strictly increasing (successive increments are 2s-1-2v and 2v+1). The integer 24/s is even for s=1,2,3,4, so f(k+24/s)=f(k)+24 and f(24/s-1)<=23. Hence K_e(D+24)=K_e(D)+24/s for every D>=1, and K_e(24)=24/s. For an opposite-sign repeated node both sides contribute zero. For each fixed configuration the cost at D+24 equals the cost at D plus the cost at 24; the verified inequalities at 1,...,24 prove the claim by induction.

## 2. Arbitrary signed coordinate-priority grids

For D>=1 take V={0,...,m-1}^D. Each order index i chooses a permutation of the D coordinates as its own lexicographic priority and a sign for every coordinate (increasing or decreasing). There is no common priority assumption. For any nonempty family e of orders, the following algorithm yields an exact exponent.

Start with R={1,...,D} and k=0. While R is nonempty, let T be the union of the first remaining coordinates in the respective priorities of the orders in e. Let C be the set of coordinates that are first for at least one order with each sign.
- If C is nonempty, delete C from R without changing k.
- Otherwise delete T from R and increment k.

Then h_e=Theta(m^k) with constants depending on the fixed priorities and D, not m.

Proof of upper bound. On a common chain with all previously deleted coordinates fixed, every current first coordinate is monotone in the direction required by its order. A conflicting coordinate must be constant, so a conflict deletion has no cost. In a round without conflicts, each c in T is monotone in its unique required direction; at most 1+|T|(m-1) distinct joint tuples of these coordinates appear along the chain, by counting total unit increases after reflecting negative coordinates. Each tuple defines a fiber in which those coordinates are fixed. Recurse on each fiber. This gives O(m^k).

Proof of lower bound. Set every conflict-deleted coordinate to a fixed value. For each nonconflict round r choose one variable u_r in {0,...,m-1}; put u_r or m-1-u_r on each coordinate deleted in that round according to its unique required direction. The deleted sets are disjoint. Vary the k variables independently. In the lex order of the round variables, the first differing round has all earlier deleted coordinates equal, and the first remaining coordinate of every order at that round is one of its varying coordinates, with the correct sign. No later coordinate precedes it in that order. Thus every pair of tuples is compared consistently by every order, giving a chain of m^k. This also covers the singleton case k=0.

The common-priority subclass consists of the usual signed digit orders, but the theorem applies to genuinely different priorities. In dimensions D=2,3 an exact exhaustive check shows that the H* weighted exponent is at least 19D for all such systems. For D=1 this is the cut inequality. In [signed_priorities_agent35.cpp](../sims/signed_priorities_agent35.cpp), normalize one ordinary order to a fixed unsigned priority by a global coordinate permutation and independent coordinate reflections. This preserves h_e, and ordinary indices can be relabeled; enumerate the remaining four ordinary orders as a sorted multiset from N=D!2^D types. Precompute the exact k for all triples and four-tuples of types by the deletion algorithm. For each ordinary multiset, its B-triple cost is fixed, and each possible anchor contributes a computable cost from all ordinary pairs. Sort anchor types by this cost, and enumerate three as a multiset in that sorted order. Prune only when the partial cost plus the minimum possible remaining anchor costs is already >=19D (or >=a smaller best value if discovered). The final A-plus-B cost is nonnegative and computed exactly on every surviving triple.

| D | types | ordinary multisets | pruned before anchor triples | remaining multisets | anchor triples examined | minimum |
|--:|--:|--:|--:|--:|--:|--:|
| 2 | 8 | 330 | 224 | 106 | 238 | 38 |
| 3 | 48 | 249,900 | 227,626 | 22,274 | 100,663 | 57 |

The search initializes the upper bound 19D using the known equality example: common priority, every digit cut the same minimum cut. Thus all prunings are valid and no strict deficit occurs. The exact formula enables future larger-dimensional search; D>=4 remains unresolved in this family.

## 3. Replay

From the problem directory:
    g++ -O3 -std=c++17 sims/polynomial_jets_agent35.cpp -o /tmp/jets
    /tmp/jets
    g++ -O3 -std=c++17 sims/signed_priorities_agent35.cpp -o /tmp/priorities
    /tmp/priorities 2
    /tmp/priorities 3

All these runs PASS locally. The source blobs exactly match the locally executed sources.

## 4. Precise remaining bottleneck

The palette result now excludes every counterexample with at most five arbitrary comparison cuts, and at most six if they are all minimum cuts, without bounding the arity. The Gallai result excludes all rainbow-free colorings even at arbitrarily large palettes. Modular decomposition reduces a smallest counterexample to a color-module-prime quotient. The exact polynomial-jet formula excludes an asymptotic exponent improvement for all fixed rational jet systems. The signed-priority grid formula provides a new testable class whose small dimensions do not improve the exponent. The unrestricted H* inequality remains open. Next: explore more general lexicographic rational linear flags and non-grid order constructions; the negative results here do not imply any bound outside the stated families.
