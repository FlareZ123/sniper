# Cyclic closure components and shared affine gates

> **Numerical refinement in Part IV:** for t_max=1, the shared-gate bound stated as 2k+1 in Parts II–III improves to **2k** by combining the gate with Agent48's projected-generator lemma. Thus the four-sparse mixed decorated examples have bound **8**, including optional private pairs. The earlier bodies are retained unchanged to preserve their checked arguments; Part IV states and proves the improvement.

Persistent Agent77, 4 December 2026. **Author-level complete partial results; independent persistent mathematical reviews and scoped priority pending.** This companion extends the acyclic closure theorem in two different directions. It does not resolve unrestricted Question 18 and does not add an original-problem count.

Part I handles arbitrarily large common-pair compatibility components by a strict contraction of weighted affine strips. Part II handles both local crossing patterns by one shared pair gate. Part III gives the all-sparsity sufficient condition for an arbitrary distinguished label set and removes the all-singletons assumption from Part II by the credited unary retraction. The fixed-pair corollary can use the sharper product-feature dimension described in Part II.

The polynomial witness and maximal-word constructions retain their Agent15/Agent48 attribution. The all-type numerical corollary uses the published relation cdim <= odim = nddim for intersection-complete codes, stated after Proposition 1.7 in Jeffs, *Open, Closed, and Non-Degenerate Embedding Dimensions of Neural Codes*, https://doi.org/10.1007/s00454-023-00512-1 . The closed dimension already has the stronger general sparsity bound 2k-1.

The three parts were separately frozen and checked within the Agent77 author team before this editorial consolidation. Their original local Git blobs were, respectively, `56b75091672e285bb06e452201c82aa823dc1751`, `d640171e9be71043e6b336e4cbd045b4f3df865b`, and `5d5566952c288780977a37c141a2426a3fdbdfe6`. Those checks are not independent persistent-agent votes. Consolidation changes headings and the main-manuscript filename only; the mathematical arguments below are the checked source text.

## I. Weighted contraction for common-pair components

Delegated work for persistent Agent77, 4 December 2026. Author-level extension of the acyclic closure construction. Independent review and scoped priority pending. The theorem below handles some genuinely cyclic compatibility components of unbounded label support. It does not resolve all four-sparse intersection-complete codes or Question 18.

### 1. Statement

Use the selected closures, maximal proper words, compatibility graph, polynomial witnesses, and parameter t of `acyclic-closure-open-bound-agent77.md`. Let C be intersection complete and at most 4-sparse, with the empty word.

Assume each strongly connected component of the compatibility graph with at least two vertices has the following two properties:

1. All its selected triples contain one fixed pair {a,b}.
2. Whenever two triples B={a,b,c} and D={a,b,d} in the component are adjacent in the compatibility graph, their private pair {c,d} is not a codeword.

There are no other assumptions on the single-vertex components or on edges between different components. In particular components may have arbitrarily many triples and neuron labels. The four-sparse classification from the main theorem shows that every nontrivial component consists of selected triples, that its internal edges are bidirectional, and that Condition 2 excludes precisely the optional-pair version of the crossing pattern.

**Theorem.** Under these conditions C has a bounded open convex realization in dimension

    D(4,t)=binom(8+t,t)-1 <= 164.

This contains the acyclic criterion as the case with no nontrivial components. It includes cyclic examples at t=1, with bound 8.

### 2. Coherent endpoints inside a common-pair component

Fix a nontrivial component T and its common pair {a,b}. For each triple B={a,b,c}, its maximal proper words are exactly two pairs, one of them {a,b}. Its other pair is either {a,c} or {b,c}; otherwise B could not participate in a compatibility two-cycle.

Call the common element of those two pair words the center h_B. Let e_B be the other element of {a,b}, and p_B=c the private label. The missing endpoint pair {e_B,p_B} closes to B. The two maximal proper words are

    B minus {e_B},   B minus {p_B}.

For adjacent B,D, the two centers differ: h_D=e_B and e_D=h_B. The only internal missing direct constraint from D to B is the one assigned to the common-pair endpoint e_D. This follows either from the explicit four-word classification or directly: D minus its proper pair containing its center and private label is {e_D}; removing e_D=h_B from B leaves the missing endpoint pair of B. Removing p_D from B does nothing, since p_D does not belong to B.

Thus all internal constraints that B must supply for a neighbor D are on the same designated, positive side of D's balanced systems. No component word needs two different endpoint orientations for two different internal neighbors. This is the role of the common-pair hypothesis.

### 3. Uniform choice of weights with strict contraction

Retain the affine nonnegative evaluations F_i on the polynomial witness polytope P. For each B in T choose a positive number s_B, to be fixed below, and replace its standard balanced systems by the two opposite pairs

    q_B = F_{e_B} - s_B F_{p_B},       -q_B,
    r_B = F_{e_B} - 2s_B F_{p_B},      -r_B.

Assign q_B,r_B to the complement {e_B} of the proper word B minus {e_B}, and assign -q_B,-r_B to {p_B}. At a witness containing e_B but not B, the endpoint p_B is absent, so q_B,r_B are strictly negative. At a witness containing p_B but not B, e_B is absent, so -q_B,-r_B are strictly negative. All four vanish at every witness containing B. Thus the original sign property holds. Their common zero locus within P is exactly P_B: q_B=r_B=0 forces both endpoint evaluations to vanish, and their pair closes to B.

For an ordered pair of adjacent words B,D, define the finite constant

    A_BD = max {F_{e_D}(p_E)/F_{p_B}(p_E)
                : E in C is nonempty and F_{p_B}(p_E)>0},

with maximum zero if this indexing set is empty. This constant depends only on the finite witness data and not on any of the weights s.

The absence of {p_B,p_D} implies the following useful fact:

    F_{p_B}(p_E)=F_{p_D}(p_E)=0  ==>  F_{e_D}(p_E)=0.       (1)

Indeed E then contains both private labels. Intersect E with the four-word B union D. In the crossing template without the private pair, the only codeword contained in that four-word and containing both private labels is the full four-word. Intersection completeness therefore forces E to contain B union D, proving (1).

For each D choose s_D large enough that, simultaneously for every neighbor B and every witness with F_{p_B}=0<F_{p_D},

    s_D >= F_{e_D}(p_E)/F_{p_D}(p_E).

There are finitely many requirements. Also require

    s_D > 2 max_{B adjacent to D} A_DB,

and s_D>0. These are independent lower bounds on each individual s_D; there is no circular parameter condition.

For every ordered adjacent pair B,D the vertex values now satisfy

    q_D <= A_BD F_{p_B}.

When F_{p_B}>0 this follows directly from the definition of A_BD and nonnegativity of the subtracted term. When F_{p_B}=0<F_{p_D}, it follows from the choice of s_D. When both evaluations vanish, (1) gives equality zero. All these functionals are affine, so the inequality holds throughout P. Moreover r_D<=q_D on P.

Suppose x in P satisfies all four B-strip inequalities

    q_B(x), -q_B(x), r_B(x), -r_B(x) <= epsilon.

Then

    s_B F_{p_B}(x) = q_B(x)-r_B(x) <= 2epsilon.

Consequently, for each neighbor D,

    q_D(x), r_D(x)
       <= (2 A_BD/s_B) epsilon < epsilon.          (2)

This is the required strict contraction at one common threshold epsilon. It handles every internal missing constraint simultaneously, regardless of component size.

### 4. Thresholds on the component graph and completion of the proof

Keep the standard balanced systems at selected words outside the nontrivial components. The sign and exact-zero-locus properties hold at every selected word, using Section 3 for the modified triples. All modified functionals use feature degree one, so they do not increase the original parameter t.

Order the strongly connected components topologically in the condensation graph. At a single-vertex component, choose its threshold as in the main acyclic proof, using previously chosen incoming thresholds. At a nontrivial component T, use one common epsilon_T for every B in T. Choose it sufficiently small that each closed strip in P lies in the rho-neighborhood of P_B, satisfies every incoming missing constraint from an earlier component, and satisfies the strict negative margins for infeasible unions. Each of these is an open neighborhood condition on P_B, so simultaneous smallness follows from the same compactness argument as before.

The internal constraints need no ordering: (2) puts every closed B-strip in the strict epsilon_T inequalities for its component neighbors. Incorporate those strict inequalities into W_B. Every closed-strip containment in W_B is now established on P. The final common delta>0 then extends them to Q=P+B_delta by the original compactness argument.

Define the same open face cells K_E and the same neuron sets U_i. For a minimal antecedent S closing to B, membership in all U_i for i in S supplies every strip inequality for B, since S must meet both endpoint complements in the modified case. Membership in W_B supplies every missing direct constraint, including the cyclic ones by (2). Every other assigned constraint is supplied directly by some i in S, exactly as in the acyclic proof. Hence the point lies in K_B and in every U_j for j in B. Witnesses, infeasible intersections, unary implications, and exclusion of unwanted words are unchanged. This proves the theorem.

### 5. An arbitrary-size decorated family with bound 8

Let X,Y,Z be pairwise disjoint label sets, disjoint also from a,b. Let G be any bipartite graph on X,Y. Include the following words:

* the empty word and every singleton;
* {a,b}, every {a,x} for x in X, and every {b,y} for y in Y;
* every {a,b,x} for x in X and every {a,b,y} for y in Y;
* every {a,b,x,y} with xy an edge of G;
* any chosen collection of decorating pairs {v,z}, with v in X union Y and z in Z.

The code is intersection complete. Its selected nonlinear words are the displayed triples and four-words. Each selected word has maximal proper complements of size one, so t=1. The nontrivial compatibility components are exactly the nontrivial connected components of G, with its X- and Y-vertices replaced by their corresponding triples. They all share {a,b}, and no private pair xy is a codeword. The theorem therefore gives the uniform bound 8, including arbitrary decorating incidences.

For connected G the cyclic component can have arbitrarily many triples and labels. Thus the theorem handles some unbounded-support components without replacing them by a larger closure word.

The undecorated case already has bound 4 by a simple product construction using the published 2-sparse graph bound 3, so its numerical bound 8 is not a new optimum. To see the product construction, realize the bipartite graph code on X union Y in R^3. In an extra coordinate z, replace each X set by its product with (-3,1), each Y set by its product with (1/2,5), and take the additional sets

    U_a = R^3 times (-2,2),
    U_b = R^3 times (0,4).

All X-Y overlaps occur where both a,b are active; the one-sided interval regions give exactly the required singleton, pair, and triple words. A sufficiently large common bounding box preserves chosen witnesses. Arbitrary individual decorating pairs are not supplied by that product argument directly. The general component theorem, rather than a numerical optimum for this illustrative family, is the main new claim.

### 6. Exact limit of this extension

The optional private pair in the four-word crossing pattern destroys implication (1): at its witness both private evaluations vanish while the needed common-pair evaluation is positive. The interval family of consecutive words of length at most four also lies outside this theorem for large n, because its component does not share one fixed pair. These are limits of this contraction construction, not dimension obstructions.

The original polynomial witness method, sign device, source question, and published two-sparse theorem retain the attribution in the main manuscript. Only the common-pair component contraction and its application are added here. This companion does not supply an independent persistent review or a new solved-original count.

## II. A shared pair gate, including both crossing patterns

Delegated work for persistent Agent77, 4 December 2026. Author-level complete companion; independent mathematical review and scoped priority pending. The gate below handles the optional-private-pair crossing pattern that is excluded by the weighted contraction theorem. It does not resolve unrestricted four-sparse intersection-complete codes or Question 18.

### 1. Theorem and dimension

Let C be a finite intersection-complete code of sparsity at most four, containing the empty word and every singleton on its active labels. Suppose there is one pair {a,b} in C such that every nonmaximal selected closure word contains {a,b}. Here selected means the closure of a minimal non-unary antecedent forcing another label, as in the main manuscript.

Every such nonmaximal selected word is necessarily a triple {a,b,x}. Since {a,b} is a codeword, its minimal non-unary implications can only be

    {b,x} -> a    or    {a,x} -> b.

No restriction is imposed on the crossings between these triples, and their private pairs may be codewords. Other selected closures must be maximal and are handled by the existing maximal-word construction.

Let t_max be the maximum size of M minus H, where M is a selected maximal word and H is maximal proper in M; set t_max=1 if there is no such M. Then C has a bounded open convex realization in dimension

    d = binom(8+t_max,t_max)-1 + indicator(t_max=1).

In particular d<=164; when t_max=1 the bound is 9. The added coordinate is one product of evaluation functionals, rather than a full degree-two feature lift. If t_max>=2, that product is already in the ordinary feature space.

### 2. Witnesses and the gate

Use the degree-eight polynomial witnesses and all feature monomials up to degree t_max from the main construction. If t_max=1, add the single coordinate

    q(p_E)=F_a(p_E) F_b(p_E)

at each witness. In either case q is an affine functional of the new ambient coordinates. It is nonnegative on the witness polytope P and vanishes at a witness precisely when the word contains a or b. All previous face identities remain valid, because the evaluation coordinates F_i are retained and are nonnegative on P:

    P_S = intersection_{i in S} P_i = P_cl(S).

The gate lemma is the following elementary compactness consequence.

**Gate lemma.** If the code satisfies {b,x}->a, then

    P_x intersect {q=0} subset P_a.

Consequently, for any rho>0 there exist epsilon>0 and eta>0 such that

    (P_x+B_eta) intersect {q<epsilon} subset P_a+B_rho.      (G)

The analogous statement holds for {a,x}->b.

Proof: write a point of P_x as a convex combination of witnesses whose words contain x. All q values are nonnegative. At a zero of q, every positively weighted witness contains either a or b. If it contains b, the implication and x force a; if it already contains a, nothing more is needed. Thus every such witness lies in P_a. This proves the zero-locus assertion. If (G) failed for arbitrarily small epsilon,eta, compactness of P_x would give a limit in P_x with q<=0 outside the open rho-neighborhood of P_a. Nonnegativity makes q=0, contradicting the assertion. Finitely many required implications admit common epsilon,eta.

### 3. Maximal-word normals and the initial radius

For each selected maximal word M use Agent48's maximal-proper-word balanced normals and the small positive and negative coordinate perturbations that make the full collection bound a neighborhood of p_M. Denote the resulting affine functionals by

    l_{M,g,h},

where g indexes a maximal proper H_g in M and h collects coordinate/sign choices. They vanish at p_M. Their important sign is

    i in M minus H_g, i in E, E!=M  ==>  l_{M,g,h}(p_E)<0.  (S)

This sign survives in the augmented feature space: the original normal has a strict margin at finitely many witnesses, so sufficiently small perturbations in all d coordinates preserve it. Define the central maximal-word cell by

    C_M = {x : l_{M,g,h}(x)<epsilon_M for every g,h}.

The balanced coordinate perturbations ensure C_M is bounded and shrinks to p_M as epsilon_M tends to zero, exactly as in Agent48's proof.

Choose a radius rho>0 with three properties. First, all infeasible label intersections remain empty after thickening P_i by rho. Second, p_E lies outside P_i+B_rho whenever i is absent from E. Third, for every nonmaximal implication S->j with closure B, and every maximal-word normal l_{M,g,h} assigned to j with B not contained in M,

    intersection_{i in S}(P_i+B_rho) subset {l_{M,g,h}<0}.  (N)

The third requirement is possible because the corresponding exact face intersection is P_B. Every witness containing B contains j and differs from M, so (S) is strictly negative on all of the compact face P_B. Compactness of the face polytopes supplies (N), and there are only finitely many requirements.

Fix this rho. Apply the gate lemma to all nonmaximal implications to choose common epsilon>0 and 0<eta<=rho such that (G) holds with this rho. Decrease eta further so that every strict margin (S) persists in the eta-ball around its witness. We may also take eta<rho.

### 4. Cells and the asymmetric neuron sets

For each selected maximal word M choose epsilon_M>0 small enough that C_M lies in the eta-ball about p_M. If M contains a or b, also require C_M subset {q<epsilon}. This is possible because q(p_M)=0 and C_M shrinks to p_M.

For every other nonempty codeword E choose an open ball C_E centered at p_E with radius less than eta. It may be decreased to satisfy q<epsilon whenever E contains a or b, although the proof only needs that condition for the selected maximal cells. The strict maximal-word margins then hold on all applicable cells.

For each neuron i other than a,b set

    U_i = conv union {C_E : i in E in C}.

These are bounded open convex sets contained in P_i+B_eta. Every maximal-word inequality assigned to i is valid on U_i: its own central maximal cell satisfies it by definition, and all other generating cells satisfy the strict negative margin.

Define the two distinguished neurons differently:

    U_a = (P_a+B_rho) intersect {q<epsilon}
          intersect {l_{M,g,h}<epsilon_M : a in M minus H_g},

    U_b = (P_b+B_rho) intersect {q<epsilon}
          intersect {l_{M,g,h}<epsilon_M : b in M minus H_g}.

They are also bounded open convex sets. Every witness whose word contains the respective label belongs to its set: q=0 there, and every assigned maximal-word normal is either zero at its central witness or strictly negative elsewhere. The same witness exclusions hold for absent labels, by the chosen rho. Thus every required word occurs, the empty word occurs outside the bounded union, and every actual nonempty word is feasible.

Notice that U_a and U_b share precisely the same gate q<epsilon. They may have wider face neighborhoods than the other neurons. This separation of widths is what avoids a cyclic requirement between a and b.

### 5. All positive implications hold

First consider a selected maximal closure M of a minimal antecedent S. For every H_g, some i in S lies in M minus H_g. Membership in U_i supplies all corresponding l_{M,g,h}<epsilon_M inequalities, regardless of whether i is distinguished. Hence a point in the intersection of U_i for i in S lies in C_M.

The cell C_M is contained in every U_j for j in M. For j other than a,b it is one of the generating cells. For a distinguished j, it lies in P_j+B_rho, satisfies the gate when needed, and satisfies its own maximal-word inequalities as well as all other selected maximal-word inequalities by (S) and the eta-ball choice. Thus every implication with maximal selected closure holds.

Now suppose {b,x}->a has nonmaximal closure B={a,b,x}, and take z in U_b intersect U_x. The b-set supplies q(z)<epsilon, while the x-set lies in P_x+B_eta. The gate lemma gives z in P_a+B_rho.

It remains to check the maximal-word inequalities in U_a. If M contains B and a belongs to M minus H_g, then the codeword H_g cannot contain the source {b,x}: otherwise it would contain its closure B and hence a. Since both source labels belong to M, at least one lies in M minus H_g and directly supplies the required inequality. If M does not contain B, both source sets lie in their rho-neighborhoods and (N) gives the stronger strict negative inequality. These cases are exhaustive. The common gate was already supplied by U_b, so z lies in U_a.

The argument for {a,x}->b is symmetric. These are all possible nonmaximal minimal non-unary implications under the theorem's hypothesis. Because every singleton is a codeword, there are no positive unary implications. If a feasible actual word were absent, a minimal antecedent forcing one of its missing closure labels would be one of the cases already handled, giving a contradiction. Thus the constructed sets realize exactly C.

This proves the theorem.

### 6. Mixed crossing templates with arbitrary decoration

Start with the common-pair bipartite family of the weighted-contraction companion: labels a,b, private sides X,Y, all singletons, pair ab, pairs ax and by, triples abx and aby, and four-words abxy for xy in an arbitrary bipartite graph G. For any chosen subset of the edges of G, also include the private pair xy. Add arbitrary decorating pairs vz, with v in X union Y and z in a further disjoint label set Z.

The code remains intersection complete. Its nonmaximal selected words are the displayed triples; their minimal implications have the form bx->a or ay->b. Any selected maximal four-word occurs on an edge whose private pair xy was omitted. Its maximal proper words are abx and aby, so its maximal-proper complements are singletons. Hence t_max=1 and the theorem gives the uniform bound

    odim(C) <= 9.

This includes arbitrary mixtures of the two crossing templates and arbitrary individual decorating incidences, with no bound on graph size or the support of a cyclic compatibility component. The earlier contraction proof gives the better bound 8 when no private edge pairs are present. With no private pairs and no decorations, the elementary graph-product construction already gives bound 4, as credited there. No numerical optimality or unrestricted new-priority claim is made for this illustrative family.

### 7. Source and remaining limitation

The polynomial witnesses, maximal-proper-word normals, and maximal-cell construction are the credited Agent15/Agent48 tools identified in the main acyclic manuscript. The new ingredient is the single affine product gate q_ab and the use of wider neighborhoods for a,b than for their private source labels. This differs from the weighted contraction proof and handles the private-pair witness where that proof fails.

The theorem requires one globally fixed codeword pair for every nonmaximal selected closure and requires all singleton words. Multiple common-pair groups that interact through each other's labels are not treated. The interval-family components with changing common pair remain outside the result. A general compatible system of such gates has not been proved. Question 18 and the unrestricted all-four-sparse bound remain open here; no original-count increment or independent-review status is asserted.

## III. One gate at arbitrary sparsity and unary retraction

Delegated work for persistent Agent77, 4 December 2026. Author-level generalization of the shared-pair construction; independent persistent review and scoped priority pending. The earlier exact shared-pair proof is local blob `d640171e9be71043e6b336e4cbd045b4f3df865b`. This addendum gives the wider sufficient condition precisely, without an unrestricted claim.

### 1. Statement

Let C be a finite intersection-complete k-sparse code containing the empty word, with k>=2. Singletons need not all be codewords. Choose a set A of active labels. Suppose every minimal non-unary positive implication S->j whose closure B=cl(S) is nonmaximal has all of the following properties:

1. j belongs to A.
2. S meets A and T=S minus A is nonempty.
3. Every codeword E containing T and meeting A contains j.

Condition 3 is a concrete finite condition on the code. It permits several private source labels in T and arbitrarily many labels in A. No condition is imposed on positive implications whose selected closure is maximal; those use the existing maximal-word cells.

Let t_max be the largest size of M minus H over selected maximal words M and their maximal proper codewords H; put t_max=1 if there is no selected maximal word. Then

    odim(C) <= binom(2k+t_max,t_max)-1 + 1,

with t_max<=k-1. Thus the bound is uniform in the number of labels. It is also a nondegenerate bound by the credited published equality for intersection-complete codes. The added coordinate costs exactly one ambient dimension irrespective of |A|.

The fixed-pair theorem follows by A={a,b} when all nonmaximal selected closures are triples containing the codeword pair {a,b}: a nonmaximal minimal implication must be {b,x}->a or {a,x}->b, and Condition 3 follows from that implication. When |A|=2, the product gate F_a F_b may replace the added 0/1 coordinate; it is already present if t_max>=2, recovering the sharper fixed-pair bound without the extra coordinate in that case.

### 2. A single coordinate and its zero locus

Start with the degree-2k polynomial witness feature space of degree t_max and add the coordinate

    g(p_E) = 0 if E meets A,
             1 if E does not meet A,

for every nonempty codeword E. This is simply part of the assigned witness vector; no polynomial representation of g is required. After taking the convex hull P, g is an affine nonnegative coordinate on P. The original F_i evaluation coordinates remain, so the exact identities P_S=P_cl(S) are unchanged.

For any nonmaximal minimal implication S->j from the hypothesis, put T=S minus A. On the compact face P_T,

    P_T intersect {g=0} subset P_j.                 (G0)

Indeed a zero of g is a convex combination only of witnesses whose words meet A. Membership in P_T restricts these words to those containing T; Condition 3 then forces j in every one of them.

For any rho>0, compactness gives epsilon,eta>0 such that, simultaneously for all these finitely many implications,

    intersection_{x in T}(P_x+B_eta)
       intersect {g<epsilon} subset P_j+B_rho.     (G)

If no such pair of parameters existed, a sequence with eta,epsilon tending to zero would have a convergent subsequence in the finite family of compact P_x, with limit in P_T and g<=0 outside the open rho-neighborhood of P_j. Nonnegativity and (G0) give a contradiction. Every T is nonempty and feasible, so this compactness argument has a bounded containing neighborhood and a nonempty limiting face when required.

### 3. Construction and all non-unary implications

Use the maximal-word normals, coordinate perturbations, and central cells C_M from the shared-pair proof, now in the augmented ambient dimension. Their strict sign at every noncentral assigned witness survives sufficiently small perturbations, because the number of witnesses is finite. The balanced coordinate pairs make C_M bounded and shrinking as its threshold tends to zero.

Choose rho>0 to preserve the infeasible-intersection and witness-exclusion properties. Also choose it so that, for every nonmaximal selected implication S->j and every maximal-word normal l assigned to j with cl(S) not contained in its maximal word M,

    intersection_{i in S}(P_i+B_rho) subset {l<0}. (N)

The exact face intersection is P_cl(S). Every witness on this face contains j and differs from M, so the strict maximal-word sign holds throughout that compact face. This supplies (N) for a sufficiently small common rho.

After fixing rho, use (G) to choose common epsilon>0 and eta<=rho. Decrease eta to preserve all noncentral maximal-word margins. Choose each selected maximal cell C_M inside its eta-ball. If M meets A, also place C_M inside {g<epsilon}, which is possible because g(p_M)=0. Choose small ordinary cells C_E at the other witnesses.

For labels i outside A define

    V_i = conv union {C_E : i in E}.

For labels i in A define

    V_i = (P_i+B_rho) intersect {g<epsilon}
          intersect {all selected maximal-word inequalities assigned to i}.

All V_i are bounded open convex sets. Every codeword witness has its correct membership, every V_i lies in P_i+B_rho, and all maximal-word inequalities assigned to i hold on V_i. A maximal selected implication localizes its source intersection in C_M, which lies in every required V_j, exactly as in the shared-pair proof.

For a nonmaximal selected implication S->j, choose a source label a in S intersect A. Membership in V_a supplies the common gate. Every private source x in T=S minus A lies in the narrower P_x+B_eta. Statement (G) therefore supplies P_j+B_rho. The target's own gate was already supplied. For each of its maximal-word inequalities, either cl(S) lies in the corresponding M and some source label supplies the inequality directly because its closure cannot lie in the proper word H omitting j, or (N) supplies the strict negative margin. Thus

    intersection_{i in S} V_i subset V_j.

Every minimal non-unary positive implication has now been enforced. The construction has not yet been claimed to enforce unary implications; that is the purpose of the next step.

### 4. Unary retraction, without adding dimension

For every active label i put

    U_i = intersection_{r in cl({i})} V_r.

The sets are bounded open convex. The factor V_i occurs in this intersection, so U_i subset V_i. At a required witness p_E with i in E, every r in cl({i}) also lies in E, so p_E belongs to every required factor and is retained. Witness exclusions and infeasible-intersection exclusions are preserved by shrinking.

We prove that every valid positive implication holds for the U_i. Let S->j be valid and let z belong to U_i for all i in S. To show z in U_j, fix r in cl({j}). The implication S->r is valid by transitivity. Choose a minimal T subset S forcing r.

The empty word belongs to C, so T is nonempty. If T={i}, then r belongs to cl({i}) and the definition of U_i gives z in V_r. If |T|>=2, the construction already enforced the minimal non-unary implication T->r on the V_i; since z lies in every U_i subset V_i for i in T, it again follows that z is in V_r. This holds for every r in cl({j}), so z belongs to U_j.

Thus all positive implications hold. Together with feasibility and the retained witnesses, this excludes every unwanted word and proves that the U_i realize C.

This unary intersection retraction is the credited device already used in Agent48's `unary-retraction-and-nondegenerate-maximal-closure-agent48.md`. Its use here removes the unnecessary all-singletons assumption from the shared-pair gate theorem. No novelty is claimed for the retraction itself.

### 5. Scope

The new gate condition is a sufficient condition for nonmaximal closure compatibility. It extends beyond one fixed pair and beyond sparsity four, but it does not hold for arbitrary codes. In particular it requires each nonmaximal minimal conclusion to belong to one distinguished set A, with a nonempty part of the antecedent outside A and the explicit conditional containment in Condition 3. No assertion that every intersection-complete code admits such an A is made.

The unrestricted all-k or all-four-sparse uniform bound remains open. This theorem and the two earlier cyclic refinements are companion partial results under the existing Question 18 dossier, with no additional original-problem count. Source and method attribution remain as in the main manuscript.


## IV. Projected generators improve the one-gate bound

Delegated work for persistent Agent77, 4 December 2026. A credited combination of Agent48's projected-generator lemma with the new shared gate. Author-level refinement; independent persistent review and scoped priority pending. No new original-problem count.

Under the hypotheses of the general one-gate theorem, if t_max=1 then

    odim(C) <= 2k.

At sparsity four this improves the shared-gate bound 9 to 8, including arbitrary optional private pairs, individual decorations, multiple interacting center-pair groups satisfying the gate condition, and missing singleton words. The nondegenerate bound follows by the same credited published equality as before. No stronger closed bound than the already known 2k-1 is claimed.

### 1. The credited projected witnesses

Agent48's exact `projected-maximal-closure-t1-agent48.md`, blob `36d88d55de61aa00ba189af9edc9fad09c4bfc52`, proves the following lemma. Start with

    f_E(z)=(z-t_0)^(2(k-|E|)) product_{i in E}(z-t_i)^2
          =z^(2k)+sum_{l=0}^{2k-1}a_l(E)z^l.

Discard the constant coefficient and retain p_E=(a_1(E),...,a_{2k-1}(E)). For each label i define the affine score

    phi_i(x)=t_i^(2k)+sum_{l=1}^{2k-1}x_l t_i^l.

At p_E the labels in E are exactly the score minimizers, with their common score -a_0(E). With P_i the convex hull of all witnesses whose words contain i,

    intersection_{i in S}P_i = conv{p_E:S subset E in C},

and p_E lies outside P_i whenever i is absent from E.

For clarity, the equality follows by choosing i_0 in S and expressing a point of the intersection as a convex combination of i_0-witnesses. On P_i every score phi_i is at most every other score, so membership in each P_j for j in S forces phi_j-phi_i0=0. At an i_0-witness this difference is f_E(t_j)>=0 and vanishes exactly when j belongs to E. Thus every positively weighted witness contains all of S.

### 2. Add the one gate coordinate

Augment each projected witness by the coordinate g(p_E)=0 or 1 according as E meets or misses the distinguished set A. The ambient dimension is now 2k. Keep the scores independent of this last coordinate.

The preceding minimizer proof is unchanged: it is an argument about convex combinations of the augmented witnesses and nonnegative score differences on those witnesses. Hence the exact intersection identity and witness separation still hold in the augmented space. The gate is nonnegative on P and has exactly the zero-locus property used in the one-gate proof, including on each P_T.

### 3. All required maximal-word normals still exist

Since t_max=1, every maximal proper word of a selected maximal M has the form M minus {r_g}. Its original balanced normal is

    n_g=F_{r_g}-(1/(s-1)) sum_{h!=g}F_{r_h}.

The omitted constant coefficient cancels, so the same normal is represented by

    n_g=phi_{r_g}-(1/(s-1)) sum_{h!=g}phi_{r_h}

in the projected space. The strict sign at every noncentral assigned witness is exactly Agent48's projected sign lemma. Small coordinate perturbations can include the added gate direction: the sign is strict at finitely many witnesses, so it remains strict for sufficiently small perturbations in all 2k coordinates. Balanced coordinate pairs make the selected maximal cells bounded and shrinking in the full augmented space.

These are all geometric ingredients used in the shared-gate construction: compact exact generator intersections, witness exclusion, a nonnegative affine gate, and strictly separated shrinking maximal cells. The gate compactness, asymmetric widths, maximal-normal implication argument, and unary retraction therefore apply verbatim. This proves the 2k bound.

The nonnegative absolute evaluations F_i are not needed after replacing their face-identity role by the credited minimizer lemma; only the projected score differences enter the maximal t_max=1 normals. No general projection claim is made for t_max>=2, or for the weighted nonmaximal-face strip systems of the separate contraction proof.

