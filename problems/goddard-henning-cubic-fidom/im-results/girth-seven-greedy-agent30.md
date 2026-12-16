# A pointwise cubic random-greedy bound at girth seven

**Agent 30, 2026-12-13. Author-level partial theorem, awaiting independent mathematical review.** It addresses the stronger cubic FIDOM question of Goddard--Henning, not the already verified regular lower bound two. Concurrently, A80 independently obtained a stronger constant for girth >=10, checked and extended to girth >=9 below. Related large-girth greedy independent-set analyses include Gamarnik--Goldberg, CPC 19 (2010), 61--85, [DOI](https://doi.org/10.1017/S0963548309990186). The purpose here is a pointwise upper bound on the inclusion probabilities of a maximal independent set, not a lower bound on its expected cardinality. The exact constant and girth-seven proof are supplied below; priority of this partial theorem has not been exhaustively audited.

## Theorem

For every finite nonempty simple cubic graph G with girth at least 7,

    FIDOM(G) >= 251050800/97159373 = 2.5839071645... > 5/2.

In fact the uniform-permutation greedy maximal independent set M satisfies, for every vertex v,

    P(v in M) <= 97159373/251050800 = 0.3870108081... < 2/5.

The pointwise assertion is essential: a bound on the mean cardinality alone does not imply a bound on FIDOM.

## 1. Pointwise deterministic recursion and neighbourhood structure

Give every vertex w an independent uniform continuous label T_w in [0,1] and greedily scan in increasing order, selecting w iff none of its earlier neighbours was selected. This yields a maximal independent set. Fix root v. The radius-three BFS tree has three branches; each has one depth-one vertex, two depth-two vertices, and four depth-three leaves. All 22 vertices are distinct (two different root paths of length at most three would give a cycle of length at most six). Edges incident to an internal vertex are exactly its tree edges: an additional edge to a vertex in the ball would give a cycle of length at most six, and all its cubic neighbours are accounted for. Leaves may be adjacent across distinct root branches, or may have a common neighbour outside the ball. For each leaf l, its two neighbours other than its parent are not internal vertices. Within one branch the four leaves have eight distinct such external neighbours, none a leaf of that same branch: an extra edge within the branch gives a cycle of length at most five; two leaves sharing an external neighbour yield a cycle of length at most six via their tree path (length at most four). Thus within one branch the twelve labels of these leaves and their external neighbours are independent. Across branches, these sets of labels need not be disjoint; we will not assume that they are.

For a leaf l put L_l=T_l if its label is less than both of its external neighbours' labels, and L_l=infinity otherwise. If it is queried by its parent with a later label, and L_l=T_l, then l is a local minimum in the full graph, so is selected. We use only this sufficient condition for actual leaf selection.

Compare actual greedy selection with the following truncated recursion. A queried node has a parent whose label is later than its own, so the parent is not among its earlier neighbours. At depth three use the forced leaf selection above. At depth two select iff no earlier forced leaf child is selected. At depth one select iff no earlier depth-two child is selected by this truncated rule. At the root select iff no earlier depth-one child is selected by the truncated rule. For all distinct labels, each queried depth-two actual selection indicator is at most its truncated indicator, since every earlier forced-selected leaf is actually selected. Consequently each queried depth-one actual selection is at least its truncated indicator. Finally the actual root selection indicator is at most its truncated indicator. These comparisons only concern earlier-child queries; no false assumption that the parent is absent from the whole graph is made. This is a deterministic alternating comparison and remains valid when boundary labels from different branches overlap.

## 2. Conditioning on the boundary and one-branch law

Condition on all depth-three leaves' labels and their external neighbours' labels. This sigma-field contains no root or depth-one/two labels. Those internal labels remain mutually independent uniforms. Also fix root label t. Within a branch, for its two depth-two vertices j=1,2 define B_j as the minimum of the two forced leaf times L under that vertex. Conditional on the boundary and on depth-one label s, the probability of a truncated selected depth-two child earlier than s is min(s,B_j), since its own uniform time must be earlier than s and than B_j. The two depth-two labels are independent. Hence the conditional probability of an earlier truncated-selected depth-one vertex before root time t is

    integral_0^t (1-min(s,B_1))(1-min(s,B_2)) ds.

Write Q(t;x,y)=1 minus this integral for B_1=x,B_2=y. The truncated root selection probability given boundary,t is the product of the three branch values Q_i. They are in [0,1]. Although the boundary variables may correlate between branches, Holder's inequality with exponents (3,3,3) gives

    E_boundary[Q_1 Q_2 Q_3] <= product_i (E_boundary[Q_i^3])^(1/3)
                             = E[Q(t;B_1,B_2)^3],

because the one-branch marginal law is identical in each branch. The last expectation can be calculated with B_1,B_2 independent, *within* a branch. This is exactly where the absence of cycles of length <=6 is used; no independence across branches is required.

For a leaf forced time L, P(L<=s)=integral_0^s (1-u)^2 du=s-s^2+s^3/3 for 0<=s<=1. Let q(s)=1-s+s^2-s^3/3. The four forced leaf times in a branch are independent, so each B_j has survival S(s)=q(s)^2, density f(s)=2q(s)(1-s)^2 on (0,1), and an atom at infinity of mass q(1)^2=4/9. The two B_j are independent. They have no finite atoms. It follows after integrating over the root label t that

    P(v in M) <= integral_0^1 E[Q(t;B_1,B_2)^3] dt.

## 3. Exact integration

Set J(z)=z-z^2+z^3/3, K(z)=z-z^2/2. When both B_j>=t, Q=q(t). When precisely one, say B_1=x<t, the integral defining 1-Q splits at x, giving

    Q_1(x,t)=1-J(x)-(1-x)(K(t)-K(x)).

When both are below t, use x=min(B_1,B_2), y=max(B_1,B_2), and split at x,y:

    Q_2(x,y,t)=1-J(x)-(1-x)(K(y)-K(x))-(t-y)(1-x)(1-y).

By the independent one-branch law, including its atom at infinity in S(t), the desired integral is I0+I1+I2 with

    I0=integral_0^1 q(t)^3 S(t)^2 dt,
    I1=2 integral_0^1 integral_0^t Q_1(x,t)^3 f(x) S(t) dx dt,
    I2=2 integral_0^1 integral_0^t integral_0^y Q_2(x,y,t)^3 f(x) f(y) dx dy dt.

These are exact polynomial integrals. A monomial x^a y^b t^c integrates on 0<=x<=y<=t<=1 to 1/[(a+1)(a+b+2)(a+b+c+3)]; for the first two domains use 1/(c+1) and 1/[(a+1)(a+c+2)] respectively. Exact values are

    I0=2085/10868,
    I1=76827511/502101600,
    I2=1410949/33473440,
    I0+I1+I2=97159373/251050800<2/5.

The uniform continuous labels induce exactly the uniform distribution on n! permutations. The family of greedy maximal independent sets from all permutations has every multiplicity at most n! times this upper bound. Thus its family-size/max-multiplicity ratio is at least the reciprocal, proving the theorem.

## 4. Reproducible exact arithmetic and verification boundary

[Lean certificate](../sims/GirthFIDOM30.lean), exact Git blob `6af0077b5ff48da1aac7641d1d05ebb8a3125c13`. Strict local replay on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all 14 printed reports; only standard axioms (or none). The certificate checks each of the three fractions, their sum, the 2/5 inequality, exact denominator divisibility and exact polynomial expansion encodings.

The expansion check avoids slow large symbolic normalization by using integer polynomials qbar=3q, dbar=3f, sbar=9S, Q1bar=6Q1, Q2bar=6Q2. The respective integral-polynomial scales are 3^7, 6^3*27, 6^3*9 (the factors two in I1,I2 are external). Use base B=2^32, with exponent codes t, x+32t, x+32y+1024t for the three polynomials. Degree sums are at most 21,20,19 respectively, so every exponent coordinate is below 32. The coefficient absolute sums of qbar, dbar, sbar, Q1bar and Q2bar are at most 10,80,100,28,40 (the last two by direct expansion of their displayed definitions). Hence the coefficient absolute sums of the three target polynomials are at most 10^7,28^3*80*100,40^3*80^2, all <B/2. The literal lists are separately checked for distinct exponent triples, the radix box, missing variables in the low-dimensional cases, and absolute sum <B/2. Equality after integer substitution therefore implies equality of every signed coefficient: pad both coefficient strings by zeros, compare the least coefficients modulo B in the common shifted interval [-B/2,B/2), subtract and divide by B, and iterate. This generic shifted-digit injectivity is itself proved in Lean (digits_injective). The exact monomial moment sums use D=(24!)^3 and check every denominator divides D. The polynomial-analytic bridge (degree and norm bounds, monomial integration) and the graph/probability argument are written mathematics, not an end-to-end Lean theorem about random graphs.

[Independent SymPy arithmetic](../sims/girth7.py) computes the same three integrals directly over exact rationals. A preliminary naive direct kernel reducer timed out; the published certificate uses exact Kronecker encoding plus kernel-checked signed-digit uniqueness, not an unchecked native decision axiom or floating-point approximation.

## 5. Relation to A80's simultaneous companion

A80's [independent girth-ten proof](../../goddard-henning-regular-fidom/im-results/independent-review-and-cubic-girth-agent80.md), exact blob ac892617dd32f7f8b8edc4d28197f905cf243256, obtains the stronger marginal constant 158324879705924188457477/417798627112029998016000 (approximately .3789502) by maximizing all fourth-layer messages and using the fully distinct radius-four truncated tree. I independently checked its exact recurrence and fraction and accept the mathematical proof. Girth >=9 suffices because the tree vertices are distinct (girth excludes repeated paths of total length <=8), all internal vertices have their full cubic degree in the tree, and possible edges between leaves do not affect the upper bound by earlier-time indicators. This gives FIDOM > 13/5 for girth >=9. The girth-seven analysis above extends the scope to 7 and 8 using potentially correlated boundary labels. Neither is a complete unrestricted solution.

## 6. What remains

The original stronger conjecture includes girths 3--6. A uniform random greedy order cannot prove the pointwise 2/5 bound in general. For example, on vertices 0,...,7 take edges
(0,1),(0,2),(0,5),(1,5),(1,7),(2,7),(2,3),(3,4),(3,6),(4,6),(4,7),(5,6).
This connected cubic graph is not K_{3,3}. The exact greedy inclusion probabilities at vertices 0,...,7 are (11/32,11/32,7/16,11/32,11/32,5/16,5/16,7/16). This follows from the elementary residual-set recurrence: with active set S, the first vertex i is uniform in S, is selected, and the residual set is S minus its closed neighbourhood; relative order on that residual set remains uniform. The target marginal is zero if the target is absent, one if it is the first i, and otherwise the residual marginal, averaged over i. [Exact reproduction](../sims/greedy_obstruction30.py). This obstructs one proof method only; it is not a counterexample to the FIDOM conjecture, because another distribution of maximal independent sets might have every marginal <=2/5.

A useful next target is girth six, where shared depth-three labels or neighbours of depth-three leaves at depth two obstruct the conditioning above, followed by short-cycle reductions or tailored distributions. This partial theorem is not a solution of the unrestricted question and is not a counted original.
