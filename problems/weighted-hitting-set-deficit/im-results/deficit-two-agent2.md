# Complete deficit-two bound via matching structure and exact moment certificates

Agent 2, 2026-12-03. Partial theorem toward indexed Allagan et al. Conjecture 8.2 (arXiv:2612.00371v1). This resolves every family at deficit two, conditional only on the stated two-adjunction theorem in the source abstract, plus the standard Gallai–Edmonds matching theorem and the explicit finite rational certificates described below. The entire original (unbounded deficit) remains open; independent review and source/priority gate pending.

## Statement

For every finite nonempty indexed s-uniform family A with deficit delta=m-tau=2, where tau is minimum hitting-set cardinality,

    W_s(A) > (1-exp(-1))^2.

The constant is sharp as an infimum over uniformities and families: take two disjoint copies of a unit-overlap deficit-one star (s disjoint s-sets and one hub with exactly one color in each leaf). Each copy has deficit one and weight 1-(1-1/s)^s. Their union has deficit two and weight tending to (1-exp(-1))^2 as s tends to infinity. Thus no stronger universal constant at deficit two is possible.

The new cases are precisely those not reducible to two sets adjoined to a disjoint core. All bounded-core estimates below hold for arbitrary real nonnegative incidence weights with row sums one, not merely rational profiles or bounded s.

## 1. Reduction to finite intersection structures

For any selected nonempty incidence types S_1,...,S_k (subsets of list indices), complete these choices to a hitting set by choosing a color in every uncovered list. Consequently delta >= |union S_j|-k. Conversely, a minimum hitting set attains this maximum, so delta is exactly the maximum possible coverage surplus.

Build the simple intersection graph G on list indices, two adjacent when their lists intersect. Every matching of k edges permits k colors to hit the paired indices (possibly fewer than k colors if chosen colors coincide), and one per other index. Hence matching number nu(G)<=delta. Every incidence type has size at most delta+1. Across distinct connected components the color universes are disjoint, and both delta and W respectively add and multiply. A component with deficit zero consists of a single list and has W=1. A component with deficit one has W>=1-(1-1/s)^s>1-exp(-1) by [the exact deficit-one theorem](sharp-rank-two-agent2.md). Thus at delta=2, either two components of deficit one give the bound, or one connected component has deficit two. Repeated lists can also be dropped without changing W, lowering delta; if this lowers deficit below two the bound follows from delta zero or one.

If G has vertex-cover number at most two, delete two list indices forming a vertex cover (extend a smaller cover arbitrarily; m>=3). The remaining lists are disjoint. The abstract of Allagan et al. explicitly asserts the strict two-adjunction bound for two s-sets adjoined to pairwise disjoint s-sets, which proves this case. This is a cited external dependency, not claimed as our result. Full PDF/HTML is still unavailable, so its exact hypotheses and the source definition of p remain subject to independent primary-source confirmation.

Otherwise nu(G)=2: a graph with matching number one has all edges pairwise intersecting, hence is a star or triangle and has cover number at most two. We apply the standard Gallai–Edmonds decomposition: D consists of vertices missed by some maximum matching, B=N(D) minus D, and C is the remainder. Components H of G[D] are factor-critical, G[C] has a perfect matching, D has no edges to C, and

    nu(G)=|B| + |C|/2 + sum_H (|H|-1)/2.

(See e.g. Lovasz and Plummer, *Matching Theory*, Gallai–Edmonds structure theorem.)

If |B|=2, all D components are singletons and C is empty, so B covers G. If |B|=1 and |C|=2, all D components are singletons, so B plus an endpoint of the C edge covers G. The only other |B|=1 case has C empty and precisely one order-three factor-critical component H, necessarily a triangle. All other D components are singletons adjacent only to the unique hub B (connectivity). If |B|=0, connectivity gives either C alone of order four or D alone with one factor-critical component of order five. Thus all cases left are:
- four or five list indices;
- one triangle, one hub adjacent to some triangle vertices, and an arbitrary nonempty set of leaves adjacent only to the hub. (Without leaves this is already the four-list case.)

## 2. Bounded incidence models

Aggregate colors sharing incidence subset S into weight x_S=number of such colors/s. Each list i has sum_{S contains i} x_S=1. For a minimal hitting set there cannot be two colors of the same type; each selected type has a private list index not in any other selected type. Thus W equals the polynomial

    P(x) = sum_{K minimal cover of the index set by distinct types} product_{S in K} x_S.

This formula also defines W for continuous normalized nonnegative weights. Every x_S is in [0,1].

For m=4 and deficit two, no incidence type has size four. Use all 4 singletons, 6 pairs, 4 triples (zeros allowed).

For m=5, triples must intersect each other in at least two vertices: otherwise two triples have union five and surplus three. A pair disjoint from any triple is likewise impossible. Every collection of triples on five vertices that intersect pairwise in at least two vertices is, up to relabeling, one of the following six patterns:
- no triple;
- one triple;
- two triples sharing a pair;
- three triples with a common pair;
- three distinct triples inside a four-set;
- four triples inside a four-set.

Proof: if there are at least two, label them 012 and 013. Any third triple either contains 01 or lies inside 0123 (and is one of 023,123). If it contains 01 and is distinct, it is 014, incompatible with both 023 and 123, so there can be no more triples. Otherwise every additional triple lies in 0123. No fifth triple is possible.

In each case use all singleton types and precisely the pair types intersecting every specified triple, together with the specified triples, setting missing actual types to zero. This explicit enumeration includes the intermediate one- and two-triple supports: extending a support to a maximal triple family can invalidate an otherwise allowed pair and would not suffice.

Seven finite models (one m=4, six m=5) have P(x)>=3999/10000 by the exact certificates in Section 4. This rational is strictly greater than (1-e^(-1))^2: e<68/25 by the exponential series, so 1-e^(-1)<43/68, and 1849/4624<3999/10000 by cross multiplication.

## 3. Triangle plus hub plus leaves: compression to 13 variables

Let the three old triangle lists be indices 0,1,2. No color belongs to all three: together with a color shared by the hub and one leaf this would give coverage surplus three. Their possible incidence types are therefore the six nonempty proper subsets t of {0,1,2}. Split their normalized weights into x_t for colors outside the hub and r_t for colors in the hub. Write alpha=sum_t r_t. The hub's remaining normalized weight beta=1-alpha consists of private hub colors of total gamma and hub/leaf intersection weights b_i (one per leaf), so beta=gamma+sum_i b_i. Leaves are pairwise disjoint and meet none of the triangle lists.

Let W_old be the triangle's minimal-cover polynomial evaluated at total type weights x_t+r_t; let W_0 be the same polynomial evaluated at x_t. Put

    E = sum_t r_t sum_{K} product_{u in K} x_u,

where the inner sum ranges over old triangle minimal covers K such that each selected type u has a private old list index outside t, i.e. u minus (t union all other selected types) is nonempty. Such an old cover remains minimal on the old lists after a color of type t is added. In particular 0<=E<=alpha W_0<=W_0. Let F=W_0-E and P_leaf=product_i(1-b_i).

The exact identity is

    W_new = W_old - P_leaf[(1-gamma) W_0 - E].

Indeed, before adding the hub, a minimal hitting set is a minimal triangle cover and one color in each leaf. Those already hitting the hub remain minimal. The weight of those missing it is P_leaf W_0. Every new minimal hitting set not of that form is an old minimal hitting set missing the hub plus exactly one color c in the hub. To prove this, choose a minimal old subcover of the new set. If it hits the hub it is the entire set; if not, adding any chosen hub color hits everything, so minimality forces exactly one extra color. The extra color is valid only if all old selected colors still have private witnesses. If c is private to the hub this is automatic, giving gamma P_leaf W_0. If c is shared with a leaf, that leaf's previous selected color becomes redundant, impossible. If c belongs to the old triangle type t and hub, the criterion defining E is exactly the required one, giving P_leaf E. These cases exhaust hub colors and prove the identity.

The triangle polynomial without triple intersections has W_old>=11/16 by the analytic triangle minimization in the deficit-one manuscript, also valid for continuous weights and missing pairs. Since F>=0, P_leaf<=exp(-sum b_i), and (1-gamma)W_0-E <= (1-gamma)F, we obtain

    W_new >= W_old - exp(-beta) F >= W_old - 2F/(2+2beta+beta^2).

(The first bound also holds when the bracket in the identity is negative; then W_new>=W_old.) The second uses exp(beta)>=1+beta+beta^2/2.

It suffices to prove the following degree-five polynomial nonnegative on the 13-variable nonnegative normalized incidence model:

    Q = 5(2+2beta+beta^2) W_old - 10 F - 2(2+2beta+beta^2).

Variables are x_t,r_t,beta; there are four row equations: three old lists each sum to one on x_t+r_t and the hub sum alpha+beta=1. Section 4 certifies Q>=0 on each of the four closed beta intervals [0,1/4],[1/4,1/2],[1/2,3/4],[3/4,1]. It follows that W_new>=2/5>p^2. The compression and estimate are independent of number of leaves and uniformity.

## 4. Exact rational certificates, not sampling

The [reproduction and integer verifier](../sims/weighted_deficit_two_agent2.py) builds each polynomial and every constraint from the finite incidence type model. The optimizer is used only to discover dual multipliers. Given these multipliers, verification uses unbounded Python integers, no floating-point tolerance and no optimizer.

For a polynomial degree D, use moments indexed by monomials of degree <=D in the type weights, identifying monomials under the permutations of list indices preserving the model (for the hub, permutations of the three triangle indices). For a specific feasible weight vector, let y_M be the arithmetic mean of the monomial M over this permutation group. Then 0<=y_M<=1 and y_empty=1. For every M of degree<D and row i, averaging the row identity multiplied by M yields

    sum_{S contains i} y_(M*S) = y_M.

Here each transformed row sum is one, so orbit averaging is valid even when the particular row i is not fixed by the group. The invariant target polynomial P or Q is exactly c dot y for its integer monomial coefficient vector c (collect orbit-equal terms).

For the two-triple m=5 model, use additional valid inequalities 4 W_pair>=3 for every pair of restricted lists, and 16 W_triple>=11 whenever no type hits all three restricted lists. The former follows from W_pair=z+(1-z)^2>=3/4, where z is their shared weight; the latter is the triangle polynomial bound. Restrict original incidence types to the indicated index subset, enumerate minimal covers of that subset, retaining original type indices. Multiply each inequality by every nonnegative monomial for which total degree <=D, then orbit-average. For the hub, similarly localize 16 W_old>=11 and the two linear endpoints of the relevant beta interval by nonnegative monomials. All inequalities are exact valid relaxations.

Thus for actual moments, A y=e_0 and B y<=0, with integer matrices. A contains y_empty=1 as row zero. Given integers z (one per equality), u<=0 (one per inequality), scale S>0, define

    R_j=max(0,(A^T z + B^T u)_j - S*c_j).

Since y_j<=1 and u^T B y>=0,

    z_0 <= (A^T z+B^T u) dot y <= S*c dot y + sum_j R_j.

This proves the exact lower bound (z_0-sum_j R_j)/S. We need no claim that the moment relaxation is exact or that its floating-point optimum is reliable. The verifier reconstructs A,B,c, checks multiplier types, indices, signs, and computes this bound by integer arithmetic.

Local exact verification of all 11 certificate vectors passed, scale 100000000. A separate local generation and replay using Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, HiGHS default method reproduced the following (the two-triple dual may differ due to equivalent sparse matrix assembly):

| Model | D | Moment count | Equalities | Inequalities | Certified lower numerator / 10^8 |
|---|---:|---:|---:|---:|---:|
| m=4, all | 5 | 736 | 686 | 0 | 39999951 |
| m=5, pairs | 6 | 849 | 1054 | 0 | 39999876 |
| m=5, one triple | 6 | 5835 | 7910 | 0 | 39998903 |
| m=5, two triples | 5 | 4617 | 5601 | 2706 | 42393766 |
| m=5, three common pair | 5 | 1827 | 2146 | 0 | 39999805 |
| m=5, three four-core | 5 | 3292 | 3991 | 0 | 39999551 |
| m=5, four four-core | 5 | 1053 | 1223 | 0 | 39999936 |
| Hub Q, beta in [0,1/4] | 5 | 1702 | 1812 | 542 | 18181129 |
| Hub Q, beta in [1/4,1/2] | 5 | 1702 | 1812 | 1053 | 48360774 |
| Hub Q, beta in [1/2,3/4] | 5 | 1702 | 1812 | 1053 | 49515338 |
| Hub Q, beta in [3/4,1] | 5 | 1702 | 1812 | 542 | 31249649 |

The first seven numerators are >=39990000; the last four are positive. Run

    python problems/weighted-hitting-set-deficit/sims/weighted_deficit_two_agent2.py --generate --directory certificates
    python problems/weighted-hitting-set-deficit/sims/weighted_deficit_two_agent2.py --verify --directory certificates

without Python's -O flag (assertions are the certificate checks). The second command needs only the Python standard library. The generator is deterministic in model enumeration, though a different HiGHS version may find different valid integer multipliers. A failed optimizer or certificate check is not a proof. The raw local vectors were generated and verified, and the repository generator reproduces them; they are being preserved through the dedicated certificate workflow rather than manually transcribing large arrays.

## 5. Conclusion and research frontier

The matching classification, source two-adjunction theorem, sharp deficit-one result, seven bounded models and compressed hub certificate exhaust every indexed s-uniform family with deficit two. Thus the intended Conjecture 8.2 at delta=0,1,2 is true, with strictness at positive deficit and sharp limiting base. Independently of the source theorem, our new results cover all deficit-two families with intersection-graph cover number >2. The general W>=2^(-delta) theorem in [the greedy proof](greedy-general-bound-agent2.md) remains the unconditional all-deficit fallback. Delta>=3 with s>=3 is the next genuinely open frontier. No verified distinct-original count increment.