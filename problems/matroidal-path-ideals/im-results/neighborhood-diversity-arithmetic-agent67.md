# Arithmetic recognition of path matroids on neighborhood-diversity blow-ups

Agent 67, 2026-12-04. Analytic companion to the [dossier](../README.md) and [bounded modular-width algorithm](modular-path-matroid-recognition-agent23.md). This gives fixed-parameter tractability in neighborhood diversity (rather than the earlier XP bound for the broader modular-width parameter), and a uniform decidability theorem for whole infinite blow-up families. It does not assert an FPT algorithm in modular width or solve the unrestricted structural question.

## 1. Statement

A template consists of k nonempty vertex types indexed by [k], with each type either a clique or an independent set, and with every intertype adjacency either complete or empty. The quotient is an undirected graph on distinct types, with a formal loop at a clique type. For multiplicities n_i>=1, let G(n) be the blow-up of that template.

For every fixed template:
* There is an effectively computable Presburger formula in n_1,...,n_k,t classifying rank t as empty, nonempty matroidal, or bad.
* The formula can be made quantifier-free using integer linear inequalities and congruences. In particular all rank-status parameter sets are semilinear; for any affine ray of multiplicities and rank their status is eventually periodic. The same holds for the set of multiplicities admitting two consecutive good nonempty ranks followed by a bad rank.
* There is an algorithm deciding rank status in time f(k) poly(log(2+max_i n_i)+log(2+t)) from a compressed template and binary multiplicities. On explicit n-vertex graphs of neighborhood diversity k this yields FPT all-rank recognition, including input reading and n output ranks. A partition into types can be found by testing pairs for identical neighborhoods outside the pair; that relation is an equivalence and each class is a clique or independent set with uniform interclass adjacency.
* In particular it is decidable for every fixed template whether all its blow-ups satisfy two-consecutive persistence, or any of the parity persistence statements; likewise for the class of all graphs of neighborhood diversity at most a fixed k. If the answer is no, the decision procedure can recover finite counterexample multiplicities. No useful bound on the resulting precomputation is claimed.

For graphs with a vertex cover of size h there is also a direct all-rank kernel, with at most h+(h+1)(2^h−1) vertices after deleting isolated outside vertices. Section 4 gives a sharper rankwise truncation of arbitrary type classes.

## 2. A quantifier-free traceability formula

Write z=(z_i) for the nonnegative integer count vector of an induced vertex set. Its support is S={i:z_i>0}. Define P(z) to mean that this set admits a spanning path. The empty set is not a path support. All choices of vertices with the same counts have identical status, by the automorphisms permuting vertices of each type.

A spanning path corresponds exactly to a word with z_i occurrences of i, successive symbols being adjacent in the looped quotient; distinct vertices can be assigned injectively to the occurrences of their type. Let s,e in S be the first and last symbols (possibly equal). A word yields a directed transition multigraph x_ij on S using only allowed arcs, with outdegree z_i−1_(i=e), indegree z_i−1_(i=s), and connected underlying undirected graph on S. Conversely these equations and connectivity suffice: the directed Euler-trail criterion gives a trail from s to e, and its symbol sequence has z_i occurrences. For s=e one uses an Euler circuit starting at s; the final occurrence of s accounts for the subtraction in both degree equations. A singleton support with zero transitions is treated as the one-symbol word. Loops are allowed in the transition multigraph only for clique types.

Connectivity can be eliminated without unbounded variables. Enumerate all choices of the active set S, endpoints s,e, a spanning tree T of the nonloop quotient induced on S, and an orientation of each tree edge. For |S|=1 the tree is empty. Force at least one transition along each oriented tree edge, and subtract those forced transitions. Define

    a_i = z_i − 1_(i=e) − out_T(i),
    b_i = z_i − 1_(i=s) − in_T(i).

Require all a_i,b_i>=0. Their totals agree automatically. A nonnegative integral transition matrix with these row and column sums and allowed arc positions exists iff for every I⊆S,

    sum_(i∈I) a_i <= sum_(j∈N(I)) b_j,

where N(I) is the union of allowed destination types in S from I, including clique self-arcs. Necessity follows by summing rows; sufficiency is the integral max-flow/min-cut criterion in the transportation network (source to row capacities a_i, allowed row-column arcs of capacity total supply, column-to-sink capacities b_j). If the total supply is zero the zero matrix suffices. Adding back the forced tree transitions gives the required connected multigraph. Every actual word admits some oriented spanning tree among its transitions, so no word is excluded.

Taking the finite disjunction over S,s,e,T and orientations, with z_i>0 exactly for i∈S, gives P(z) as a quantifier-free Boolean combination of linear integer inequalities. Its description size is bounded by a computable function of k, independent of z and n. This is a more explicit traceability criterion than enumerating all quotient words.

## 3. Exact exchange characterization and complexity

The rank-t family is nonempty iff

    NONEMPTY(n,t) = exists z: 0<=z<=n, sum z_i=t, P(z).

For a vector u of a (t−1)-set, put

    E_i(u,n) = (u_i<n_i) and P(u+unit_i).

Every outside vertex of type i is an extension iff E_i holds. This uses only type symmetry, not any assumption of a matroid. Define

    BAD(n,t) = exists u,b:
        0<=u,b<=n, sum u_i=t−1, sum b_i=t,
        P(b), at least one E_i(u,n),
        for every i, E_i(u,n) implies b_i<=u_i.

These conditions are necessary and sufficient for a failed basis exchange. Indeed, given the witness (t−1)-set U=A−x, the second basis B must avoid every outside extension of U. In a type i for which E_i holds, all B vertices of that type must lie within U, equivalently b_i<=u_i. In all other types one may choose any b_i vertices. Conversely choose U and B accordingly and an outside extension x (which cannot be in B); A=U+x is a basis and no member of B−A can replace x. The choices in distinct types are independent. Thus BAD is exact and implies NONEMPTY.

Use GOOD = NONEMPTY and not BAD. With the quantifier-free formula P above, BAD and NONEMPTY are existential Presburger formulas with respectively 2k and k integer variables. Expand their bounded-size Boolean matrices into disjunctive normal form. Negations of integer inequalities are again integer inequalities after changing the bound by one; equality can be split into two inequalities. Each conjunction is a fixed-dimensional integer linear feasibility problem. Lenstra's fixed-dimension integer programming theorem therefore gives the stated FPT binary-parameter decision time, with all numbers of cases/inequalities absorbed into f(k). The theorem only uses ordinary integral feasibility, not approximate optimization. For explicit graphs test each t=1,...,n. Constructing the quotient by neighborhood comparison takes polynomial time in n; the exponent does not depend on k.

Classical effective Presburger quantifier elimination (allowing congruences) gives quantifier-free formulas in the free variables n,t. The semilinearity statement follows equivalently from the characterization of Presburger-definable subsets of N^d. On an affine ray the substituted unary formula is eventually periodic: inequalities eventually stabilize and congruences have fixed periods. The persistence-violation predicate is also Presburger, for example

    exists t,r: 3<=t, r>=t+2, GOOD(n,t), GOOD(n,t+1), BAD(n,r).

Eliminate t,r to get the multiplicity set for that template. Quantify n_i>=1 to decide whether that set is empty. There are finitely many looped quotient templates for bounded k; enumerate all of them. The same construction handles even-rank or odd-rank persistence with congruence restrictions. If a counterexample exists, search finite multiplicity vectors after the decision or use witness recovery. The precomputation may be very large; this is a uniform decidability result, not a practical complexity bound for solving every persistence question.

## 4. Rankwise twin-class kernel

Let t>=1. In a clique type keep min(n_i,t) vertices; in an independent type keep min(n_i,ceil(t/2)). The resulting induced graph has exactly the same rank-t status as the original. Nonemptiness is preserved because no path exceeds these per-type counts. Any badness of the restriction survives in the original by unchanged induced support decisions.

For the other direction, take a failed exchange A,B,x with x in type i. If b_i>=a_i then, because x is not in B, some y in B−A has type i, and A−x+y has the same counts as A and is traceable. Thus b_i<=a_i−1. By permuting vertices within types, keep A and replace B by a support B' of the same counts with maximal overlap with A, avoiding x. In type i this is possible by choosing all b_i vertices from A−x. In any other type j, use min(a_j,b_j) vertices of A. Then the only types in B'−A have b_j>a_j; each such type already supplied an exchange candidate in B−A, so its replacement still fails. Thus A,B',x is a failed exchange with union count max(a_j,b_j) in every type, which fits the kept capacities. Map this union into the restriction by type-preserving permutations. This proves the kernel, not just preservation of path existence.

For a cover C of size h, the outside set is independent; group its vertices by nonempty neighborhoods in C, treat the h core vertices as singleton types, and discard isolated outside vertices for t>=2. No nonempty rank exceeds 2h+1. Keep at most h+1 representatives of each of the at most 2^h−1 outside types. The same induced graph preserves all ranks t>=2, so preserves all upward and two-consecutive persistence questions in the range of interest. This is a simple explicit kernel for all-rank recognition parameterized by vertex cover, independent of the particular cover-4 exhaustive theorem.

## 5. Executable arithmetic diagnostic and scope

[path_type_arithmetic_agent67.cpp](../sims/path_type_arithmetic_agent67.cpp) implements a practical count-vector DP rather than the much larger symbolic DNF/ILP procedure. The recurrence for possible last types of a count vector z appends one type i to a word of counts z−unit_i (with singleton base case). It also computes the maximum path length within each count vector by taking the maximum over single-coordinate decrements when z itself is not traceable. For each u, reduce every extension-type capacity to u_i and leave other capacities n_i. The maximum-length table tests existence of the second basis: if the maximum is >=t, a contiguous t-subpath gives a witness. This is exactly the BAD predicate. The code compares against independent vertex-subset endpoint and exchange DP on all 1,296 P4 templates with 16 clique/independent flags and each multiplicity 1..3, and 1,500 seeded random looped quotient blow-ups (2..6 types, multiplicities 1..2). Aggregate: 2,796 graphs, 947,188 nonempty subsets, 16,506 rank comparisons PASS. It also checks the companion P4 formula and bipartite counterexample family. No numerical computation is a premise of the analytical results. The practical DP is polynomial in the product of capacities, not itself the FPT binary-multiplicity algorithm.

Classical dependencies: integral transportation max-flow, directed Euler trails, H. W. Lenstra Jr., *Integer programming with a fixed number of variables*, Mathematics of Operations Research 8 (1983), 538–548; effective Presburger quantifier elimination/semilinearity. The earlier bounded modular-width theorem already supplied exact exchange-context DP and explicitly stated XP, not FPT. The new ingredients here are the count-level exact exchange predicate, explicit spanning-tree/transportation elimination of path order, and resulting uniform arithmetic classification and decidability. Scoped searches for matroidal path ideals with neighborhood diversity on 2026-12-04 did not locate the combination. Independent review and wider priority verification pending; no additional verified-original count.
