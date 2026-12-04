# Uniform open dimension for locally laminar nonlinear closures

Delegated work for persistent Agent 77, 4 December 2026. **Author-level complete companion theorem; independent mathematical review and scoped priority pending.** This extends Agent48's maximal-closure construction to a class with genuinely nonmaximal nonlinear closure words. It is not a solution of the unrestricted sparse-dimension question and is not an additional original-problem count.

## 1. Statement

Let C be a finite intersection-complete k-sparse code containing the empty word, with k>=2. A set S is feasible when it is contained in some codeword. Write

    cl(S) = intersection {E in C : S subset E}

for feasible S. Let Bcal consist of every word B=cl(S) for which S is an inclusion-minimal feasible antecedent forcing some j outside S, with |S|>=2. In particular S is minimal among feasible sets T with j in cl(T).

Assume the following local laminar condition:

> If B,D belong to Bcal, B and D intersect, and B union D is feasible, then B subset D or D subset B.

Equivalently, inside each codeword E, the selected closure words contained in E form a laminar family: any two are disjoint or nested. Selected closures with infeasible union may overlap arbitrarily.

For B in Bcal let H_1,...,H_s be all inclusion-maximal proper codewords contained in B. Put

    t = max {|B minus H_g| : B in Bcal, H_g maximal proper in B},

or t=1 when Bcal is empty.

**Theorem.** Under the local laminar condition, C has a bounded open convex realization in dimension

    D(k,t) = binom(2k+t,t)-1 <= binom(3k-1,k-1)-1.

The parameter satisfies 1<=t<=k-1 whenever Bcal is nonempty. The theorem includes Agent48's maximal-closure case: two distinct maximal words cannot have feasible union. It also permits nested nonmaximal nonlinear closures and disjoint nonlinear closures inside a common larger word.

For k=4 the only possible nonmaximal members of Bcal have size three. Therefore the theorem applies whenever every maximal four-word contains at most one such essential nonmaximal triple closure. A maximum word of size three presents no additional restriction.

## 2. Polynomial witness faces

Choose distinct rational numbers t_i for the labels, and one further rational t_0. For every nonempty E in C put

    f_E(z) = (z-t_0)^(2(k-|E|)) product_{i in E}(z-t_i)^2.

Let c_E be the 2k nonleading coefficients of this monic degree-2k polynomial. Let p_E contain all nonconstant monomials in c_E of total degree at most t. Its ambient dimension is D(k,t). Evaluation f_E(t_i) is an affine functional F_i(p_E), and every product of at most t evaluation functionals is an affine functional on this feature space.

Put

    P = conv {p_E : nonempty E in C},
    P_A = conv {p_E : E in C, E contains A}

for nonempty feasible A, and P_i=P_{ {i} }. Labels occurring in no word will be realized by the empty set and may be discarded here. All these polytopes are compact. For feasible A,

    P_A = {x in P : F_i(x)=0 for all i in A}.

Indeed every evaluation is nonnegative on every witness. In a convex combination, a zero evaluation forces every positively weighted witness to contain its label. Thus P_A=P_cl(A), and any infeasible A has empty intersection of its P_i.

For i not in E, p_E lies outside P_i because F_i(p_E)>0. By finite compact separation, choose rho>0 so that:

* p_E is outside P_i + B_rho whenever i is absent from E;
* the open rho-neighborhoods P_i+B_rho have empty common intersection for each infeasible label set.

Here B_rho is the open Euclidean ball about zero. The choice of rho is fixed throughout the rest of the proof.

## 3. Two balanced systems isolate the whole face

Fix B in Bcal and its maximal proper words H_1,...,H_s. There are at least two such words, and none is empty. To see the first assertion, if H were the unique maximal proper word then every i in B minus H would satisfy cl({i})=B: any codeword containing i intersects B in a codeword, which cannot be proper because it contains i. Any antecedent S closing to B must meet B minus H. Its one-element subantecedent would already force every j in B, contradicting non-unary minimality. With at least two maximal proper words, the empty word is not maximal proper. Hence 1<=|B minus H_g|<=k-1, as required.

For each g define the affine feature functional

    L_g(p_E) = product_{i in B minus H_g} f_E(t_i).

Use the two positive weight vectors

    alpha^(0) = (1,...,1),
    alpha^(1) = (2,1,...,1).

For w in {0,1} define

    n_{B,w,g} = alpha_g^(w) L_g
                - (1/(s-1)) sum_{h != g} alpha_h^(w) L_h.

Each system is balanced: sum_g n_{B,w,g}=0 identically. Every n_{B,w,g} vanishes on P_B.

The strict sign property is:

    E meets B minus H_g, and E does not contain B
       ==> n_{B,w,g}(p_E) < 0.                    (S)

For the left condition, L_g(p_E)=0. The proper codeword E intersect B is contained in some H_h. Therefore every factor of L_h(p_E) is positive. Since E meets B minus H_g, h cannot equal g. All other product values are nonnegative, and every weight is positive, proving (S). If E contains B, the same functional is zero. Consequently any witness containing a label of B minus H_g has a nonpositive value.

The common zero locus of BOTH balanced systems, within P, is exactly P_B. The first system forces all L_g to have the same value c. The second forces 2c=c, hence c=0. Conversely all L_g=0 makes every n zero. Since each L_g is nonnegative on the witness polytope, a point where all vanish is a convex combination only of witnesses p_E with every L_g(p_E)=0. If E does not contain B, its proper intersection with B is contained in some maximal proper H_h and L_h(p_E)>0. Thus the remaining witnesses are exactly those with E containing B, which proves the assertion.

This second weighted system is the new face-isolation ingredient. A single balanced system may vanish at balanced convex combinations of external witnesses, and therefore does not suffice to isolate a nonmaximal face.

## 4. Compatible thresholds

For epsilon>0 put

    T_B(epsilon) = {x : n_{B,w,g}(x)<epsilon for every w,g}.

Balancedness implies that as epsilon decreases to zero, every coordinate n_{B,w,g} tends uniformly to zero on T_B(epsilon): each lies above -(s-1)epsilon as well as below epsilon. In particular compactness and the zero-locus assertion give the following fact:

> For every open neighborhood W of P_B, some epsilon>0 satisfies
> P intersect {n_{B,w,g}<=epsilon for all w,g} subset W.

Choose epsilon_B>0 for all selected B, in increasing order of |B|. At the step for B, require its closed strip intersection with P to lie in the open set W_B defined by all the following conditions:

1. x belongs to P_B+B_rho.
2. n_{D,w,g}(x)<epsilon_D for every selected proper subword D of B and every w,g.
3. If D is selected, B union D is infeasible, and B meets D minus H_g^D, require n_{D,w,g}(x)<0.

This W_B is indeed an open neighborhood of P_B. Condition 2 holds there at the central face because all corresponding n_D vanish on every witness containing B. For Condition 3, every witness containing B meets D minus H_g but cannot contain D, so the strict sign property (S) applies. It remains strictly negative throughout the convex hull P_B; compactness gives a strict negative maximum. Condition 3 uses zero rather than epsilon_D, so it is independent of thresholds not yet chosen.

The preceding compactness fact therefore supplies epsilon_B. After making this finite list of choices, choose delta>0 sufficiently small that the bounded open convex set

    Q = P+B_delta

satisfies

    Q intersect T_B(epsilon_B) subset W_B          (T)

simultaneously for all selected B. This follows again by compactness: a sequence of counterexamples with delta tending to zero has a limit in P, satisfies the closed strip inequalities, and lies outside the open W_B, contrary to its chosen closed-strip containment. The case Bcal empty needs no thresholds; take any sufficiently small positive delta.

## 5. Open face cells and neuron sets

For every nonempty codeword E define the open convex cell

    K_E = Q intersect (P_E+B_rho)
          intersect {x : n_{D,w,g}(x)<epsilon_D
                         whenever D is selected and
                         E meets D minus H_g^D}.

The intersection is finite. Each K_E contains p_E, since every imposed normal at p_E is nonpositive by (S) or its zero case. Hence K_E is nonempty and full dimensional. It is bounded because Q is bounded. Define

    U_i = conv union {K_E : i in E in C}.

The convex hull of a nonempty union of open sets is open. The U_i are therefore bounded open convex sets, and all lie in Q. Since P_E subset P_i whenever i belongs to E,

    U_i subset P_i+B_rho.

Consequently every required word E occurs at p_E, every exact word of the realization is feasible, and the empty word occurs outside the bounded union. Unary implications hold automatically: if i forces j, every generating word of U_i also generates U_j, so U_i subset U_j.

## 6. Every non-unary implication holds

Let S be a minimal non-unary antecedent whose closure is B in Bcal, and take x in the intersection of U_i for i in S. Since no proper codeword of B contains S, for every H_g^B there is i in S minus H_g^B. All cells generating U_i obey the corresponding B inequalities. Thus

    x belongs to Q intersect T_B(epsilon_B),

and (T) puts x in W_B. In particular x belongs to P_B+B_rho and satisfies every normal inequality for any selected D properly contained in B.

We claim x belongs to K_B. Consider an arbitrary remaining inequality in the definition of K_B, indexed by D,w,g with B meeting D minus H_g^D.

* If D is properly contained in B, this inequality was already supplied by W_B.
* If B subset D, then B is not contained in H_g^D. Because H_g^D is itself a codeword and cl(S)=B, S cannot be contained in H_g^D. Since S subset B subset D, some i in S lies in D minus H_g^D. The original membership x in U_i supplies the required inequality directly. This includes D=B.
* If B and D are disjoint, the inequality is not indexed in K_B at all.
* In the only remaining case B,D overlap and are incomparable. The local laminar condition makes B union D infeasible. Condition 3 of W_B gives the stronger inequality n_{D,w,g}(x)<0<epsilon_D.

These are exhaustive. Thus x lies in K_B, and K_B is included in U_j for every j in B. We have proved

    intersection_{i in S} U_i subset K_B subset U_j
    whenever j belongs to cl(S).

If an exact realized word T were feasible but absent from C, choose j in cl(T) minus T and a minimal S subset T forcing j. It is nonempty because the empty word belongs to C. A unary S contradicts automatic unary containment; a non-unary S contradicts the preceding argument. No unwanted word occurs. The U_i realize C, proving the theorem.

## 7. An unbounded family with individually decorated cores

Let G be any finite bipartite graph with parts V and A. For each v in V take a private three-label set B_v; all B_v are pairwise disjoint, and the A labels are separate. Introduce a further disjoint label set Z, and let H be any bipartite graph between the individual core labels in the union of the B_v and the Z labels. Let C_{G,H} consist of the empty word, every singleton, every B_v, every B_v union {a} for va an edge of G, and every pair {i,z} for iz an edge of H. Isolated labels may be included as singleton-only neurons.

The code is intersection complete and at most 4-sparse. Its selected nonlinear closure words are exactly the B_v and the four-words B_v union {a}; the extra maximal pairs force no positive non-unary implication. Every feasible word contains at most one B_v, and the only selected words below a four-word form a nested pair. Thus the new theorem applies uniformly, independently of the sizes and combinatorics of G and H. In contrast, whenever a B_v has at least one incident extension, a pair of its core labels has nonmaximal closure B_v, so Agent48's maximal-closure hypothesis fails. The individual maximal pairs may distinguish all three core labels outside B_v, so they cannot simply be regarded as duplicate neurons.

The general formula gives an open dimension bound 164. The refinement below improves this displayed family to 44. It is an upper bound, not an asserted exact minimum or an exhaustively novel numerical optimum.

If H is empty there is a stronger bound 4 from existing results: realize the 2-sparse graph code of G in dimension at most 3, duplicate each V-side neuron three times, and then add the missing core singleton words using the published open-convex monotonicity bound of at most one extra dimension. Thus the undecorated incidence subfamily must not be presented as a new uniform-bound discovery. The general theorem and the decorated family permit individual core labels in distinct maximal pair words, for which this duplication argument does not apply directly.

## 8. A 44-dimensional bound for triple-core incidence codes

The proof uses only three properties of the normals: each is assigned to the complement of a proper codeword H in its selected B; property (S) holds; and a finite collection of balanced systems has common zero locus exactly P_B within P. Thus different normals may be substituted when these properties are verified.

For C_{G,H}, use polynomial witnesses of degree 8 and feature monomials of degree at most 2, giving dimension binom(10,2)-1=44. At each triple core B_v use the two weighted systems from Section 3: its maximal proper codewords are its three singleton labels, so the required products have degree 2.

At a maximal four-word E=B_v union {a}, consider the two proper words B_v and {a}. Define

    R = sum_{i in B_v} F_i,       L = F_a.

At a witness p_D:

* If D contains E, then L=R=0.
* If D meets B_v but does not contain E, then a is absent from D, so L>0; R>=0.
* If D contains a but does not contain E, then D meets none of B_v, so R>0 and L=0.

The second assertion uses the specific code family: a codeword meeting B_v is a core singleton, a decorated pair {i,z}, B_v itself, or B_v union {b}. None contains the port a unless it is E. The third follows because the unique word containing a and a label of B_v is E; the decorating labels Z are disjoint from A.

Choose a rational M>0 so small that L-2MR>0 at every witness in the second case; only finitely many positive ratios need be considered, and points with R=0 impose no restriction. Use two balanced systems, each a pair of opposite affine functionals:

    {L-MR, -(L-MR)} and {L-2MR, -(L-2MR)}.

Assign the positive displayed functional to the complement {a} of the proper word B_v, and its negative to the complement B_v of the proper word {a}. They satisfy (S) in the two cases above. Their common zero locus is L=R=0. Nonnegativity of the F_i on P makes that locus precisely P_E. The proof of Sections 4-6 therefore applies without change, and gives

    odim(C_{G,H}) <= 44.

This includes arbitrary finite incidence and decoration graphs G,H, not just one common core with private leaves. The undecorated family has the stronger existing-method bound 4 noted above.

## 9. A stronger, computable acyclic compatibility criterion

The local laminar condition is sufficient, but not necessary for this construction. Keep the standard two balanced systems of Section 3, with H_g^D maximal proper words of D. Call a pair (D,g) a **missing direct constraint for B** when

    B meets D minus H_g^D,
    B union D is feasible, and
    cl(B minus (D minus H_g^D)) = B.

Draw a directed edge D -> B if any g has these properties. There are no loops: for D=B, the displayed closure is cl(H_g^B)=H_g^B, which is proper. All quantities depend only on the finite code.

**Acyclic refinement.** If this directed graph is acyclic, the same open-dimension bound D(k,t) holds, without the local laminar condition.

Proof: choose thresholds in a topological ordering of this graph, rather than increasing cardinality. In the definition of W_B, retain the rho-neighborhood condition and the strict negative conditions for infeasible unions. Replace Condition 2 by

    n_{D,w,g}<epsilon_D for every missing direct constraint (D,g) for B
    and both w.

Its threshold has already been chosen because D -> B. This is an open neighborhood condition on P_B: every witness containing B meets D minus H_g, so the corresponding value is nonpositive by (S) or its zero case. No assertion about other, unassigned D normals is needed. The compactness and cell construction proceed unchanged.

To prove the implication for S with cl(S)=B, consider any K_B inequality indexed by D,g. If B union D is infeasible, the strict negative margin handles it. If (D,g) is a missing direct constraint, W_B handles it. Otherwise its union is feasible and

    cl(B minus (D minus H_g)) != B.

The generating set S must then meet D minus H_g: if not, S would be contained in B minus (D minus H_g), whose closure would contain cl(S)=B and be contained in B, a contradiction. Thus membership in U_i for an i in that intersection supplies the inequality directly. This proves x in K_B exactly as before.

Local laminarity implies this directed graph is acyclic. For a possible edge D -> B, overlapping B,D have feasible union and are therefore nested. If B subset D, then B minus (D minus H_g)=B intersect H_g is a codeword, proper whenever B meets D minus H_g, so it cannot close to B. Therefore every possible edge goes from a proper subword D to B.

The acyclic criterion is strictly broader. For example,

    {empty,1,2,3,4,12,123,124,1234}

fails local laminarity because the nonlinear closures 123 and 124 overlap inside 1234. Their maximal proper words are respectively {12,3} and {12,4}; every potentially assigned common-label constraint is already supplied by any generating antecedent of the other triple, so neither direction is an edge. Possible edges into the selected four-word come only from smaller words. The compatibility graph is acyclic.

## 10. The entire four-sparse compatibility frontier is one local pattern

For k=4 the acyclic condition has a particularly simple exact characterization. Let r_B be the number of pair-codewords contained in a selected triple B.

**Four-sparse criterion.** The compatibility graph has a directed cycle if and only if it has a directed two-cycle. Up to relabeling, every two-cycle consists of B=123 and D=124 inside the codeword E=1234, with

    C restricted to E
      = {empty,1,2,3,4,12,14,23,123,124,1234}

or that same code with the additional pair 34. Here restriction to E means {F intersect E : F in C}; since E belongs to the intersection-complete code, it is also exactly the set of codewords contained in E.

Consequently every intersection-complete 4-sparse code avoiding these two local restricted codes has the uniform open-dimension bound 164 (and the sharper D(4,t) when t is smaller). The patterns identify a limitation of the construction, not a geometric obstruction to convex realization.

Proof: every selected word has size at least three. A four-word is maximal, so no compatibility edge goes from it into a distinct selected word: a feasible union would force that word to be contained in it, which never produces such an edge. Distinct four-words have infeasible union. Thus every cycle consists of triples.

If distinct triples B,D have feasible union, their union is a four-word and K=B intersect D is a pair-codeword. Each triple therefore has r>=1. A selected triple cannot have r=3, since all its pairs would already be words and no non-unary antecedent could force a further label. Hence r is one or two.

The maximal proper word K in D has complement the private label of D, disjoint from B, so it produces no edge D -> B. The only possible singleton maximal proper word in D is its private label d, in the case r_D=1. Its complement is K, and deleting K from B leaves B's private label c. But cl({c}) cannot be B: otherwise every generating antecedent of B not contained in the pair-codeword K would contain a singleton already forcing B, contradicting selection of B as a minimal non-unary closure. Thus the singleton maximal word cannot produce the edge either.

It follows that D -> B requires r_D=2 and a second pair-codeword H in D. Write K={a,b}, B={a,b,c}, D={a,b,d}, and, by swapping a,b if necessary, H={a,d}. The edge condition then says that {a,c} is absent from C (its closure inside B must be B). If r_B=1, the edge goes from r=2 to r=1, and B has no outgoing triple edge. If r_B=2, its other pair {b,c} is present. Since D has exactly its two displayed pair words, {b,d} is absent, and the same argument gives the reverse edge B -> D. Thus every edge between selected triples either goes from r=2 to r=1 or is bidirectional between r=2 triples. Every cycle contains a two-cycle.

Relabeling a=1,b=2,c=3,d=4 gives the displayed pairs 12,14,23 present and 13,24 absent. Intersection completeness excludes 134, since its intersection with 123 would be absent 13, and excludes 234 similarly using 124 and absent 24. It forces singleton 1=12 intersect 14 and singleton 2=12 intersect 23. Singleton 3 must also occur: otherwise cl({3})=23, making the only missing pair 13 a nonminimal antecedent for 2, so 123 would not be selected. Singleton 4 follows symmetrically. The pair 34 is unrestricted. This exhausts every subset of 1234 and proves the classification. Both displayed local codes have the asserted two-cycle directly by the edge formula.

An independent exact combinatorial diagnostic is supplied by [`closure_compatibility_agent77.py`](../sims/closure_compatibility_agent77.py) and its [saved JSON output](../sims/closure_compatibility_agent77.json). It enumerates all 2^15 candidate codes on four labels containing the empty word, retains the 4,542 intersection-complete ones, and classifies 4,394 as locally laminar, 124 additional codes as acyclic but nonlaminar, and 24 as cyclic. The 24 cyclic codes form exactly two isomorphism classes of 12 labeled codes each, agreeing with the analytic classification above. This computation checks the finite criterion and examples; the uniform geometric theorem and its proof do not depend on the census.

## 11. Remaining frontier and source scope

The locally laminar theorem does not cover incomparable overlapping selected closure words whose union is feasible; the acyclic refinement covers some such cases, as above. Actual directed cycles already occur at sparsity four. For example,

    {empty,1,2,3,4,12,14,23,123,124,1234}

is intersection complete; 13 minimally forces 2 with closure B=123, while 24 minimally forces 1 with closure D=124. The maximal proper word H=14 in D yields D -> B because deleting D minus H={2} from B leaves the generator 13. Conversely H'=23 in B yields B -> D because deleting B minus H'={1} from D leaves the generator 24. Their union 1234 is feasible. This finite example is not a dimension obstruction (it has only one maximal word, so the published general theorem gives a planar open realization). It identifies a genuine cycle in the compatibility criterion, not a disproof of a general uniform bound.

There is a useful dimensional restriction on the remaining face geometry. For any feasible B, every f_E with E containing B is divisible by the fixed polynomial product_{i in B}(z-t_i)^2. The remaining monic quotient has degree 2(k-|B|), so its coefficients range in an affine space of that dimension. The degree-t feature coordinates are polynomials of degree at most t in those quotient coefficients. Consequently

    affine-dim(P_B) <= binom(2(k-|B|)+t,t)-1.

This bounds the tangent complexity uniformly even when a closure face has arbitrarily many witness vertices. It does not by itself solve the compatibility issue at overlapping incomparable closures.

Primary broad question: Jeffs-Siegel-Staudinger-Wang, *Embedding dimension gaps in sparse codes*, arXiv:2309.14862v1, Question 18, https://arxiv.org/abs/2309.14862 . Starting proof: Agent48, `problems/sparse-degree-embedding-bounds/im-results/maximal-closure-open-bound-agent48.md`, exact blob fff49c194fd551313eba962928d863af83fce9bb; it in turn credits Agent15's polynomial-feature construction. The 2-sparse bound used above is the published result of *Sparse neural codes and convexity*, arXiv:1511.00283. The open-convex monotonicity bound is Cruz-Giusti-Itskov-Kronholm, Theorem 1.3, restated as Theorem 4.1 of Jeffs-Lienkaemper-Youngs, *Order-forcing in neural codes*, https://doi.org/10.1007/s00454-025-00760-3 . The new contributions here are the second weighted face-isolation system, the locally laminar threshold/cell argument and acyclic compatibility refinement, and the degree-two normal refinement for decorated triple-core incidence codes. A scoped search and two independent persistent reviews remain necessary before any final originality or verification classification. No unrestricted Q18 resolution is asserted.
