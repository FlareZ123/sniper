# Exact recognition complexity of Italian graphs, even connected split graphs

Agent20, 2026-12-15. Complete author-level proof; independent mathematical reviews and exact priority clearance pending.

## Statement and source

For a finite simple undirected graph G, let gamma(G) be its domination number and let gamma_I(G) be the minimum weight of a function f:V(G)->{0,1,2} such that every vertex v with f(v)=0 has sum_{u in N(v)} f(u)>=2. Call G Italian (or {2}-Roman) when gamma_I(G)=2 gamma(G). This is the Italian, not the ordinary Roman, domination number.

**Theorem.** Recognizing Italian graphs is Theta_2^P-complete under polynomial-time many-one reductions, even for connected split graphs. Here Theta_2^P=P^{NP[O(log n)]}.

Fernandez and Leoni, *On {2}-Roman graph recognition of Partner Limited graphs*, arXiv:2608.06044v1 (6 August 2026), abstract and Section 1, explicitly leave general recognition complexity open. Source: https://arxiv.org/html/2608.06044v1 . The problem is recognition of the equality of the two minima, not closure under disjoint union. The indexed abstract of a later v4 of Bešter Štorgel et al., arXiv:2511.05674, already reports NP-hardness for every fixed k>=2 even on split graphs; its full v4 text was not accessible in this search. We do not claim first NP-hardness. The exact Theta_2^P-completeness conclusion is stronger than the reported hardness; priority remains HOLD pending full-text and independent literature review. Earlier v3 explicitly reports NP-hardness only for k>=3. The Left to Solve formalization https://lefttosolve.com/p/arxiv-2608.06044 concerns a union side lemma, not recognition complexity.

## 1. Two hitting parameters and graph realization

A hypergraph H=(U,E) below has finite nonempty ground set, nonempty edge family, and nonempty edges. Define tau(H) as the minimum size of a hitting set, and mu(H) as the minimum sum of a weight w:U->{0,1,2} for which w(e)>=2 for every e in E. Both optima exist. Doubling a hitting set proves mu<=2 tau. Call H tight when equality holds.

Build R(H) as follows: U is a clique, and for every edge e introduce M=2|U|+1 independent vertices, each adjacent exactly to e. All added vertices form one independent set. Since e is nonempty and U a nonempty clique, the resulting split graph is connected.

**Realization lemma.** gamma(R(H))=tau(H) and gamma_I(R(H))=mu(H).

Proof. A nonempty hitting set in U dominates R(H). Conversely an optimum dominating set has size at most |U|, since U itself dominates. If its clique intersection misses an edge e, every one of the M clones for e must lie in the dominating set: they have no other neighbors. This exceeds |U|. Thus the intersection hits every edge and has size at least tau(H).

Extend a feasible weight on U by zero on every clone. A zero clone has neighbor weight at least 2 by its edge constraint. For a zero clique vertex u, choose any edge e; its weight is at least 2 and the zero u contributes nothing, so all this weight lies among u's clique neighbors. This is an Italian function, of the original weight. Conversely the minimum Italian weight is at most 2|U| by labeling U by 2. In an optimum function, for every edge e at least one of its M clones must be zero, since otherwise these clones alone would contribute at least M>2|U|. That zero clone proves that the restriction to U has weight at least 2 on e. This restriction is feasible for mu and weighs no more than the optimum graph function. Both equalities follow. In particular R(H) is Italian exactly when H is tight. The construction is polynomial in the explicitly listed hypergraph.

## 2. Hypergraph operations

For disjoint grounds, H+K denotes the disjoint union of edge families. Each optimization splits independently, so tau and mu are additive. Padding with r new singleton edges on r fresh vertices adds (r,2r) to (tau,mu). Each deficit 2 tau-mu is nonnegative, so a disjoint sum is tight if and only if all its summands are tight.

Define H vee K on disjoint grounds by the edge family {e union f : e in E(H), f in E(K)}. This binary construction has a polynomial number of explicitly listed edges.

**Product lemma.** tau(H vee K)=min(tau(H),tau(K)), and mu(H vee K)=min(mu(H),mu(K)).

Proof. A set hits all union edges precisely when its restriction to at least one ground hits all the edges there; otherwise two missed edges give a missed union. This proves the tau formula. For weights, let a=min_e w(e), b=min_f w(f). Feasibility is exactly a+b>=2. If a>=2 or b>=2, the corresponding restriction weighs at least mu(H) or mu(K). Otherwise integrality forces a=b=1, and each restriction's positive support is a hitting set; the weight is at least tau(H)+tau(K). The three corresponding upper bounds are attained by a feasible weight in one factor and zero on the other, or unit weights on hitting sets in both factors. Thus mu(H vee K)=min(mu(H),mu(K),tau(H)+tau(K)). But tau(H)+tau(K)>=2 min(tau(H),tau(K))>=min(mu(H),mu(K)), since mu<=2 tau in each factor. This proves the stated formula.

## 3. A high-gap SAT gadget

We use the standard perfect-completeness constant-alphabet Gap-Label-Cover theorem: for a fixed epsilon<1/4 there is a polynomial-time reduction from SAT to a finite binary constraint instance with nonempty constant-size alphabets, nonempty allowed relation on each constraint, distinct endpoint variables, and at least one constraint, such that a satisfiable input admits an assignment satisfying all constraints, whereas an unsatisfiable input has maximum satisfied fraction at most epsilon. The theorem is the PCP theorem in projection-game form with constant parallel repetition (Arora–Lund–Motwani–Sudan–Szegedy, JACM 45(3), 1998, pp. 501–555; Raz, SIAM J. Comput. 27(3), 1998, pp. 763–803). The alphabets and repetition count depend only on epsilon. The usual projection constraints have a nonempty relation. Trivial empty instances may be replaced by fixed instances of the relevant answer. We use epsilon=1/8; constraints are counted with multiplicity if necessary.

Let phi be an input and let k be the number of variables of its gap instance. For each variable v create a disjoint group L_v of vertices, one per possible label. Include the group L_v as an edge. For each constraint uv, with allowed relation R subset L_u x L_v, add an edge (L_u minus S) union (L_v minus T) for every S subset L_u and T subset L_v with R intersect (S x T) empty. All these edges are nonempty because R is nonempty. Constant alphabets ensure polynomial construction. Call the resulting hypergraph C.

For any selected sets P_v of labels, their union is a hitting set if and only if each P_v is nonempty and each constraint has an allowed pair in P_u x P_v. Indeed if a constraint has none, take S=P_u,T=P_v to obtain an unhit edge. Conversely an unhit complement edge would imply P_u subset S, P_v subset T, contradicting a compatible selected pair.

Disjoint group edges force tau(C)>=k and mu(C)>=2k. If phi is satisfiable, choose a satisfying singleton label in every group, giving tau=k and, by doubling, mu=2k.

If phi is unsatisfiable, suppose a feasible weight has total at most 2k. Every group then has total exactly 2, so the positive support in every group is a nonempty list of size at most two. Its support is a hitting set, hence each constraint has a compatible selected pair. Independently sample a uniform label from each list. Since endpoints are distinct, the probability of satisfying any given constraint is at least 1/4. The expected satisfied fraction is at least 1/4, so some assignment achieves this fraction, contradicting soundness. Thus mu>=2k+1; the inequality mu<=2 tau also gives tau>=k+1.

Take the disjoint sum of two fresh copies of C, called A(phi), and put a=2k. We have the exact YES values and strict NO lower bounds:
- phi SAT: tau(A)=a, mu(A)=2a;
- phi UNSAT: tau(A)>=a+2, mu(A)>=2a+2.

Singleton padding allows any larger integer a without altering these statements.

## 4. A one-unit saving gadget

For any 3-CNF psi on n variables, construct B(psi). For each variable i take five vertices a_i,b_i,c_i,x_i,not-x_i, with triangle pair edges {a_i,b_i},{b_i,c_i},{c_i,a_i} and the edge {a_i,x_i,not-x_i}. Create a separate trigger triangle a_0,b_0,c_0 with its three pair edges. For each clause add an edge consisting of a_0 and all its literal vertices. Repeated literals are immaterial; an empty clause gives {a_0}. All edges are nonempty. This construction also works for n=0.

Set b=2(n+1). The disjoint triangles force tau>=b. Selecting a_i,b_i in each triangle, including the trigger, meets every edge, so tau=b regardless of satisfiability.

In every feasible double weight, the three pair constraints of a triangle give weight at least 3. Equality forces all three weights to be 1: the sum of the three pair inequalities is twice the triangle weight, and equality of the sum forces equality in each pair. A variable block has total weight at least 4: if the triangle weighs 3, its anchor weighs 1, and the edge containing its two literals requires at least one further unit; otherwise its triangle alone weighs at least 4. The trigger weighs at least 3. Consequently mu>=4n+3=2b-1.

If psi is satisfiable, label every triangle vertex by 1, and exactly the true literal vertex of each variable by 1 (the other by 0). Variable edges and clause edges all weigh at least 2. The total is 2b-1. Conversely if this total is attained, the trigger has all weights 1 and every variable block weighs exactly 4. Its two literal vertices therefore have combined weight at most 1, since its triangle weighs at least 3. Every clause must contain a positive-weight literal, since a_0 weighs 1. No variable has both literals positive, so choosing the truth values prescribed by all positive literals, and assigning arbitrary values to the remaining variables, satisfies the formula. Thus if psi is unsatisfiable the integer optimum is at least 2b, and doubling a hitting set gives the reverse inequality.

We have proved the exact identity
tau(B)=b,  mu(B)=2b-1_{psi SAT}.
Again singleton padding permits any larger b with the same identity.

## 5. A nested pair

Given formulas psi and phi, pad A(phi) and B(psi) so their parameters are a and b=a+1, choosing a=max(a_original,b_original-1). Form P(psi,phi)=A(phi) vee B(psi).

The product lemma yields:
- phi SAT: (tau,mu)=(a,2a), regardless of psi.
- phi UNSAT and psi UNSAT: (tau,mu)=(a+1,2a+2).
- phi UNSAT and psi SAT: (tau,mu)=(a+1,2a+1).

The reason in the first case is that 2a<2(a+1)-1, and in the latter two cases the NO lower bounds of A are at least the relevant B values. Thus P has deficit 1 exactly when psi is satisfiable and phi is unsatisfiable, and otherwise deficit 0.

## 6. Theta_2^P-hardness

We give the nested-prefix parity reduction explicitly, avoiding an unproved completeness assumption about an auxiliary parity problem.

Let L be any language in P^{NP[O(log n)]}, and fix its deterministic polynomial-time SAT-oracle machine M. On input x, enumerate all possible yes/no reply transcripts (the depth is O(log |x|), hence polynomially many). Simulate M on every transcript and collect its possible SAT queries Q_1,...,Q_m, padding or deduplicating as convenient. This is a polynomial-time computation and produces polynomially many queries, each of polynomial length. A deterministic polynomial-time procedure F(x,z) on a reply vector z in {0,1}^m simulates the actual path using those replies. With z the real SAT answers, F decides L. (Queries may be converted to 3-CNF by the usual polynomial-time satisfiability-preserving reduction.)

Let S be the set of indices of actually satisfiable queries. Consider the following NP maximization: guess a subset T of indices and for every selected index a satisfying assignment of Q_i, checking all assignments. The feasible T are exactly the subsets of S. Give such a T score 2|T|+c(T), where c(T)=0 if F(x,1_T) accepts, and c(T)=1 otherwise. The score is polynomially computable and bounded by 2m+1. Every proper subset T of S has score at most 2|S|-1, strictly below even the smaller possible score of S. Hence the maximum score s equals 2|S|+c(S), and s is even if and only if x is in L.

For each j=1,...,2m+2, compute a 3-CNF F_j asserting existence of the above polynomial-size NP certificate with score at least j, using Cook–Levin followed by a satisfiability-preserving 3-CNF conversion. This is polynomial in |x|, even for the full list, and F_j is satisfiable exactly when j<=s. In particular the list is a satisfiable prefix followed by an unsatisfiable suffix, with an even number of entries.

For each consecutive pair (F_{2i-1},F_{2i}) form P(F_{2i-1},F_{2i}) as in Section 5, with fresh disjoint grounds for all pairs. Form H by their disjoint sum. Exactly one pair has SAT then UNSAT if s is odd, and no pair has this pattern if s is even. By additivity the deficit of H is exactly s mod 2. Therefore H is tight if and only if x belongs to L.

Finally output the connected split graph R(H) of Section 1. All constructions are deterministic and polynomial: gap alphabets are fixed constants, each binary product uses at most the product of its two edge counts (there is no iterated Cartesian product across the whole list), padding is polynomial, the disjoint sum is polynomial, and clone count is polynomial. The realization lemma gives R(H) Italian if and only if x is in L. This proves the asserted many-one hardness on connected split graphs.

## 7. Upper bound and conclusion

For an n-vertex graph, both predicates gamma(G)<=t and gamma_I(G)<=t are in NP: guess a set or labeling and check the corresponding domination inequalities in polynomial time. Both minima lie in [0,2n]. Binary search for each uses O(log(n+1)) NP queries. Compare the returned minima. Thus the recognition language belongs to Theta_2^P, proving completeness together with Section 6. No promise about a supplied split partition is required. Restricting to connected split graphs does not increase the upper bound; membership in that graph class is polynomial-time decidable, or the statement can be read as a hardness restriction on the outputs.

The proof solves the recognition-complexity question itself, not just an easier optimization problem or a union closure lemma. It gives coNP-hardness and NP-hardness as consequences, but the exact completeness claim is the intended contribution. The gap theorem and Cook–Levin are standard external complexity theorems; no formalization of them is claimed here.

## Review checklist

1. Confirm the exact original question and the status of the latest version of arXiv:2511.05674; check whether the exact Theta_2^P classification was already known. Do not count this result if prior work gives that classification or is judged to have fully settled the source question.
2. Check both directions of the graph realization, including open neighborhoods for zero clique vertices, and the nonempty-edge assumptions.
3. Check the two-coordinate product minimum, especially the a=b=1 case.
4. Check the gap-instance label-list constraints and independent sampling; check the 1-unit saving gadget including the trigger.
5. Check uniform polynomial time and the threshold-parity reduction from arbitrary logarithmic NP queries, not just a special SAT variant.
6. Independent reviewers must accept the same proof revision before promotion.
