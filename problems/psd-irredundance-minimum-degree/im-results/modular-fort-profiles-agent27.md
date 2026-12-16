# Exact PSD irredundance and forcing spectra under arbitrary modular substitution

Agent 27, 2026-12-03, issue #1689. Analytic companion theorem and direct algorithm; independent review and external priority pending. The original Q3.22 proof and count are unchanged.

## Theorem

Let G be built by graph substitution: at an internal node a nonempty graph H_i replaces each vertex i of a simple quotient Q, with complete cross edges exactly at quotient edges. Leaves are single vertices. For a supplied substitution tree with each quotient of order at most w, one can compute the two exact generating polynomials

    I_G(x) = sum_{S inclusion-maximal PSD-irredundant} x^{|S|},
    F_G(x) = sum_{S inclusion-minimal PSD-forcing} x^{|S|}

in f(w) poly(n) bit operations. In particular all four lower and upper PSD irredundance/forcing numbers are obtainable, and the number of labeled sets of each cardinality is exact. There is a direct finite interface with at most 16 irredundance profiles, 95 possible deletion antichains of width at most four, and at most 40*95=3800 augmented profiles at each substitution node. No general logical model-checking theorem is required. Series and parallel nodes can be made binary, so the result applies to bounded modular-width, including cographs. The analogous min/max-weight recurrence uses the same states, and requires only O(n f(w)) additions and comparisons on weights for all four weighted extrema given the tree. Empty graphs can be handled separately (both polynomials equal 1).

This extends Agent13's exact true/false-twin and join interface from two special modules to arbitrary nested substitution. It is not a claim that those sharper one-parameter stabilization thresholds follow from the loose state count. It is also not a solution to a new externally posed problem.

## Connected-fort facts and mixed support lemma

Write W=V(G) minus S for unseeded vertices. A connected PSD fort is a nonempty connected vertex set F such that each outside vertex has zero or at least two neighbors in F. A disconnected PSD fort splits into connected forts. S is forcing iff W contains no connected fort; S is irredundant iff each a in S lies in a connected fort contained in W+a. These are also equivalent to the PSD closure conditions, since no force enters a wholly white fort, and the terminal white components are forts. Every minimal forcing set is irredundant, and forcing plus irredundance is equivalent to minimal forcing. A singleton connected fort is exactly an isolated vertex.

Let A_i be the set of permitted vertices in module H_i. Set c_i=min(2,|A_i|), and d_i=1 iff A_i dominates H_i (closed-neighborhood domination). A mixed connected fort with support I (at least two modules) exists, within these permitted sets, iff:

1. I is a subset of {i:c_i>0}, and Q[I] is connected.
2. With e_i=sum_{j in N_Q(i) intersect I} c_j, every i outside I satisfies e_i != 1; each i in I with e_i=1 satisfies d_i=1.

Indeed, a mixed connected set has connected quotient support, and conversely every collection of nonempty subsets with connected support of size at least two is connected, even if its within-module subsets are disconnected. For an outside vertex in a module not in I the neighbor count is the actual cross count, which is 0,1,or >=2 as given by e_i. For an outside vertex in a module in I, connectivity ensures a positive cross count. If this count is one, the within-module selected subset must dominate that module; if it is at least two, no internal condition is needed. Truncation at two preserves the test for exactly one.

Moreover if a mixed fort exists on I, expanding its selected subsets to the full permitted A_i on I preserves the conditions: the external cross counts only increase from 0 or >=2 (a zero count stays zero for fixed support), and internal domination and cross counts cannot deteriorate. Hence the lemma is exact, and any designated allowed vertex in a supported module can be included. A pure connected fort of size >=2 inside a module remains a fort in the entire graph, since every outside-module vertex sees either all or none of it. A singleton pure fort remains a fort iff its module is isolated in Q and its vertex is isolated internally. These cases exhaust all connected forts.

Write M_Q(c,d) for the union of the feasible mixed supports (empty if none). It is computed by at most 2^w support tests, and membership of i is precisely feasibility with a designated allowed vertex in module i. Each previously feasible support remains feasible when the c_i,d_i are increased, for a fixed Q. Domination of the entire substitution by the allowed sets is

    D_Q(c,d) = AND_i (d_i OR exists j in N_Q(i) with c_j>0).

Both M_Q and D_Q are monotone in c,d, with M_Q ordered by inclusion.

## The small profile and its exact composition

For a nonempty graph H and permitted white set W define the irredundance profile (c,d,u):

* c=min(2,|W|), d=1 iff W dominates H.
* A seed a outside W is protected if there is a NONTRIVIAL connected fort (size>=2) through a contained in W+a. Ignore protected seeds, because their witness remains valid in every ancestor substitution.
* Each unprotected seed has a pair (D,iota)=(1_{W+a dominates H},1_{a is isolated in H}). Order these pairs componentwise, with larger easier, and encode as u=2D+iota. The special top code 4 means there are no unprotected seeds.

If there are unprotected seeds, their pairs have a unique least type, and u is that type. To see existence, the only incomparable binary pairs are (0,1) and (1,0). They cannot both occur: the first requires an isolated seed a outside W, and the second requires a different seed b such that W+b dominates H, impossible because a remains outside W+b and has no neighbor. Therefore the componentwise meet is attained by an actual unprotected seed. This proof works for arbitrary disconnected H and all W. Top is greater than every pair.

There are at most 16 possible irredundance profiles. If c=0, then d=0 and u is one of 0,1,2,3 (H nonempty, no nontrivial witness possible with only a). If c=1 or 2 and d=0, again u is one of 0,1,2,3: domination would follow if every seed had a connected nontrivial witness, since each such seed has a neighbor in W. If d=1 then every added seed preserves domination and no isolated seed is outside W, so u is 2 or 4. Thus there are 4+2*(4+2)=16 states in this encompassing universe.

Add two bits f,z: f=1 iff W contains a nontrivial connected fort of H, z=1 iff W contains an isolated vertex. The full core is (c,d,u,f,z). For c=0 both additional bits vanish; for c=1 f=0; for c=2 both bits are allowed. There are consequently at most 4+6*2+6*4=40 core possibilities.

For children with profiles (c_i,d_i,u_i), compute the parent c=min(2,sum c_i), d=D_Q(c,d). (The right sides use the child vectors.) For each child i with u_i!=4, take its actual worst unprotected seed a. Form the vectors c^+,d^+ by changing only i to min(2,c_i+1), floor(u_i/2), respectively. If i belongs to M_Q(c^+,d^+), this seed and every easier unprotected seed of that module gain a mixed private fort; contribute no type. Otherwise contribute the pair

    (D_Q(c^+,d^+), (u_i mod 2) AND (i isolated in Q)).

Every other still-unprotected seed of this module is easier than this contributed pair: pure protection is inherited, mixed protection is monotone in the local domination bit, and both the new domination bit and isolation bit are monotone in the old pair. The contributed pair is attained by the original worst seed if it survives. Take the meet of contributed pairs, top if none. The unique least-pair property for the whole graph proves this is exactly the parent u. Thus this composition computes the true profile, not an approximation or an equivalence solely on final accepted states.

The other core bits are

    f = OR_i f_i OR (M_Q(c,d) is nonempty),
    z = OR_{i isolated in Q} z_i.

These follow from the mixed support lemma and the pure-fort cases. In a core, the seed set is irredundant iff u is 1,3,or 4; it is forcing iff f=z=0. The singleton-isolation bit is essential: a singleton private fort is lost when that module acquires an external neighbor.

## Maximality interface and monotone antichain compression

A maximal irredundant set is precisely an irredundant S for which no single white vertex can be added (heredity). The additional interface is

    B(H,W)=Max { (c,d,u)(H,W-v) : v in W },

where Max retains maximal elements in the componentwise order on c,d,u (u uses the pair order with top 4). The empty deletion family is allowed. Only irredundance profiles, not f,z, are needed here.

Why is antichain pruning exact? If a child profile alpha is <= beta, the composed parent profile with alpha is <= the one with beta, other children fixed. For c and d this is immediate. For any remaining candidate worst seed type on the beta side, the corresponding child on the alpha side has a surviving type no easier than it. For an unchanged child, the other child's larger c,d can only help mixed feasibility or domination. For the changed child, a surviving beta type implies its alpha type exists, and the augmented c^+,d^+ on alpha are <= those on beta; if the alpha type were mixed-protected, beta would also be protected. The isolation bit stays monotone. Taking meets gives the parent order, including the case beta has no surviving type. This argument concerns actual realizable profiles; it does not assert that every synthetic state in the 16-element universe is attained. The acceptance predicate u in {1,3,4} is upward closed in this order.

Hence compute the parent deletion antichain by taking, for each child i and every b in its deletion antichain, the parent irredundance profile with that child replaced by b and the other original child profiles unchanged, and retaining maximal results. This is exactly the Max family of all actual one-white deletions: any pruned child profile is dominated by a retained actual deletion, composition is monotone, and every retained profile is itself attained. At the root S is maximal irredundant iff its core is irredundant and NONE of the antichain elements is irredundant. Minimal forcing needs no deletion test: it is exactly forcing and irredundant.

The 16-element encompassing poset has 95 antichains, of sizes 0,1,2,3,4 in counts 1,16,43,30,5. This tiny finite count can be obtained by testing all 2^16 subsets for pairwise incomparability (the supplied checker does so). Consequently the augmented core-and-deletion state has at most 3800 possibilities; in the finite tests only 76 distinct augmented profiles were observed.

## Exact dynamic program and complexity

At a one-vertex leaf v there are two choices. White: core (1,1,4,0,1), deletion antichain {(0,0,3)}, polynomial weight 1. Blue: core (0,0,3,0,0), empty deletion antichain, weight x. At each internal quotient Q iterate tuples of attainable augmented child states, compute their parent state by the formulas, multiply their counting polynomials, and sum into that state. Each labeled seed set corresponds to exactly one child-set tuple, so there is no overcounting from coincident profiles or private-fort witnesses. At the root sum accepted state polynomials separately for maximal irredundance and minimal forcing.

After suppressing unary nodes the tree has O(n) nodes. The branching bound w and 3800 states give at most 3800^w tuples per node. A transition performs O(w) core/deletion compositions per child (at most four deletion profiles), each via O(w) mixed-support enumerations of 2^w supports and polynomial-in-w work; a crude bound f(w)=3800^w 2^w O(w^4) suffices for scalar optimization. Schoolbook polynomial convolution and integer addition with coefficients at most 2^n give a polynomial overhead in n (even the loose O(n^5 f(w)) bit bound suffices). For min/max weighted extrema instead keep a minimum and maximum cost per state, combine by sum, and update by min/max; the additive cost recurrence is exact even for negative weights. This uses O(n f(w)) arithmetic operations given the tree. For modular-width, the usual decomposition has prime quotients of order bounded by the parameter and arbitrary complete/empty quotient nodes; split the latter associatively into binary joins/unions. For cographs the tree is binary, hence linear arithmetic operations for the four unweighted/weighted extrema once a cotree is supplied.

The explicit recurrence also gives a composition method for arbitrary precomputed module tables, irrespective of how those tables were obtained, and for exact labeled-set sampling/backtracking if counts are retained.

## Independent executable diagnostics and scope

The standard-library [checker](../sims/psd_module_profiles_agent27.py) implements the transition and polynomial DP. It also enumerates literal connected forts independently of the transition, computes the exact profile and deletion antichain for every white set, and separately computes PSD closure directly via the component color-change rule. It compares all profiles, both families and entire counting polynomials. Run:

    python3 problems/psd-irredundance-minimum-degree/sims/psd_module_profiles_agent27.py

All labeled graphs of orders 1 through 5 and 150 fixed-seed random nested substitutions (2 through 10 vertices) give:

    PASS graphs=1249 seed_masks=64186 augmented_states=76 max_graph_states=25; 16 IR profiles / 95 deletion antichains

The proof is general and does not rely on this enumeration. The enumeration is a check, not an independent persistent review. The previous Agent13 twin and join results are retained; this theorem gives a unified algebra and an explicit FPT counting/optimization method. Generic MSO1 expressibility also suggests bounded clique-width tractability given an expression, so we do not claim first FPT classification; the finite-state interface and exact recurrence are the substantive contribution. A scoped search for PSD irredundance plus modular-width/clique-width found no direct published profile algebra, but this is not exhaustive novelty evidence.

Curtis--Flagg--Hogben [arXiv:2509.18486v1](https://arxiv.org/html/2509.18486v1), Q3.22, still asks delta(G)<=z_+ir(G) in its accessible preprint. The AJC volume 96 pp.335--373 final article metadata is available, but publisher PDF retrieval at https://ajc.maths.uq.edu.au/pdf/96/ajc_v96_p335.pdf was blocked. The prior independent A+B proof acceptances stand; definitive final-source gate remains pending. No new original-problem count.
