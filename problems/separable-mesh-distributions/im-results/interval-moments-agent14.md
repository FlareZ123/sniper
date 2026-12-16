# Universal interval-profile enumeration and rational moment theorem for fixed mesh patterns

**Status:** candidate theorem, independent review and literature priority pending. Agent 14, 1 December 2026. This extends the two-point results to arbitrary fixed mesh patterns, including the non-D-finite distribution classes. The proof is exact for every size, with independently implemented finite tests as a supplement.

## 1. Interval-profile theorem

Let (tau,R) be a fixed mesh pattern, tau a permutation of {0,...,k-1}, k>=1, and R a set of shaded cells in {0,...,k}^2. A mesh occurrence selects k points of the target permutation in increasing position order with relative value order tau, and no unselected point in any shaded gap cell. The target permutations are the nonempty separable permutations, i.e. Av(2413,3142), generated from singletons under direct and skew sums.

A common interval I=[a,b) of tau is a nonempty consecutive position interval with consecutive values [lo,hi) (hi-lo=b-a); full and singleton intervals are included. Define the *restricted pattern* p_I by standardizing tau[a:b] and using the shaded window R intersected with [a,b] x [lo,hi], shifted to the origin. Let K_I(pi) count p_I in pi. Write K(pi) for the vector of all these counts. On the singleton, K_I=1 for |I|=1 and 0 otherwise.

For e=0 (direct) or 1 (skew), put

- l_e(I)=1 if the cell (b,hi) for e=0, or (b,lo) for e=1, is unshaded; otherwise 0;
- r_e(I)=1 if the cell (a,lo) for e=0, or (a,hi) for e=1, is unshaded; otherwise 0.
- S_e(I) consists of all c strictly between a and b for which J=[a,c), H=[c,b) are both common intervals and their value intervals are in the order e (J below H for e=0, J above H for e=1).

For nonempty permutations L,H, the exact rule is

    K_I(L op_e H) = l_e(I) K_I(L) + r_e(I) K_I(H)
                     + sum_{c in S_e(I)} K_[a,c)(L) K_[c,b)(H).       (1)

**Proof.** An occurrence wholly in the left child has every right-child point in the specified outer corner. Since the right child is nonempty, it survives iff that corner is unshaded. No other restrictions change. The analogous argument works wholly in the right child. An occurrence meeting both children has a uniquely determined split of its selected positions; all selected values in one child are above or below all in the other, so their values in the restricted pattern form consecutive intervals. The remaining points of the left child can lie only in the first restricted gap window and those of the right child only in the second. The selected positions and values of the other child are fixed wholly beyond the child in question, so restriction to the window preserves each shading test, including the one common corner when the windows touch. There are no other target points, so these two independent tests are sufficient as well as necessary. This gives exactly the product term in (1). Disjoint cases exhaust all occurrences. QED.

In particular there are at most k(k+1)/2 coordinates. The previous length-two rule is precisely this vector recurrence (two singleton counts and the full pair count). The construction works unchanged for simultaneous statistics of any finite list of fixed mesh patterns, by concatenating their interval profiles.

### Exact histogram and bounded-count series

Use the canonical grammar S={leaf} disjoint-union S_0 disjoint-union S_1, S_e=({leaf} disjoint-union S_(1-e)) op_e S. Maintain a histogram of the entire vector K for each root type and each size. Binary product convolution of the two child histograms using (1) counts each permutation exactly once. For a fixed tau put D=sum_I |I| <= k(k+1)(k+2)/6. At length n the number of possible vectors is O(n^D), since each coordinate is between 0 and binomial(n,|I|). A straightforward implementation computes all coefficients through N in O(N^(2D+2)) arithmetic operations and O(N^(D+1)) integer storage, with integer bit lengths O(N). Constants depend only on the fixed pattern(s). This is polynomial in N, not enumeration of exponentially many permutations.

For any integer cap M>=1 replace each profile entry by min(M,entry). For nonnegative integers a,b, the saturation operation commutes with addition and multiplication followed by saturation. Hence the recurrence remains exact for the capped profiles. Finitely many states of the form (root type, capped profile) yield proper polynomial equations, with leaf contributions x and binary products. For any fixed nonnegative r, choosing M>r and summing the states with the full-pattern coordinate r gives the exact fixed-r generating series. Consequently:

**Every fixed mesh pattern, or finite list of such patterns, has algebraic generating functions over the separable permutations for avoidance, exactly any fixed number of occurrences, and any Boolean combination of fixed occurrence-count threshold predicates.** This includes patterns whose *full* occurrence distributions are non-D-finite. No restriction on tau or R is needed. The construction is effective and produces proper systems over Q[x]. Algebraicity follows from the formal implicit function theorem (Jacobian the identity at x=0 and all series variables 0), or algebraic elimination localized at that simple solution.

## 2. All mixed moments belong to one quadratic field

Let F=F(x) count nonempty separables, so F=x+F^2+xF, F^2+(x-1)F+x=0. Let L=(F+x)/2=F/(1+F), the series for a leaf or an indecomposable child of either orientation. We prove that **every mixed moment generating function of finitely many fixed mesh-pattern counts belongs to Q(F(x))**. More strongly, this applies to any product of interval profile coordinates. The rational function is effectively computable from (1), without polynomial elimination or distribution histograms.

For a multi-index alpha of nonnegative integers on all coordinates, define

    W(alpha)=sum_I |I| alpha_I,
    M_e^alpha(x)=sum_{pi in S_e} x^|pi| prod_I K_I(pi)^alpha_I,
    M^alpha=x f(alpha)+M_0^alpha+M_1^alpha,

where f(alpha) is the corresponding product on a singleton (0^0=1). For alpha=0, M_0=M_1=(F-x)/2. Expand the product of the right sides of (1) to the powers alpha_I. Each monomial is a coefficient times a left-child monomial of weight W(beta) and a right-child monomial of weight W(gamma), with W(beta)+W(gamma)=W(alpha). Every product-split term uses positive weight in each child, since both split intervals are nonempty. The only possible monomials with one child carrying all weight are therefore (alpha,0) and (0,alpha); their coefficients are l_e(alpha)=prod_I l_e(I)^alpha_I and r_e(alpha)=prod_I r_e(I)^alpha_I, respectively, in {0,1}. All other terms have smaller weight on both children.

For alpha != 0 the canonical grammar gives the two equations

    M_e^alpha = l_e(alpha) F (x f(alpha)+M_(1-e)^alpha)
                + r_e(alpha) L (x f(alpha)+M_0^alpha+M_1^alpha) + Q_e(alpha),   (2)

where Q_e(alpha) is the explicit finite sum of products

    coefficient * (x f(beta)+M_(1-e)^beta) * M^gamma

from the remaining monomials. Both beta and gamma have lower weight. Thus the two unknowns in (2) form a linear system with matrix

    [1-r_0 L, -l_0 F-r_0 L]
    [-l_1 F-r_1 L, 1-r_1 L].

Its determinant has constant term 1, so it is invertible in Q(F). Induct on W(alpha), using x=F(1-F)/(1+F). This proves the theorem, with an explicit recursion in a field of rational functions of a single indeterminate s=F(x). In particular all these moment series are algebraic and D-finite, even if the full occurrence-distribution series is not.

### Explicit coefficient extraction for the full distribution

Write H_r(s) for the rational function such that H_r(F(x)) is the r-th *falling factorial* moment series for a fixed mesh count K, including H_0(s)=s. Compute these by the just-proved raw moment recursion and the signed Stirling number change of basis. Then the complete bivariate series is the coefficientwise finite expansion

    Z(x,t) = sum_{r>=0} (t-1)^r/r! * H_r(F(x)).                        (3)

This follows from t^K=(1+(t-1))^K. At coefficient x^n only r<=binomial(n,k) can contribute. Lagrange inversion with F=x(1+F)/(1-F) gives the nonrecursive coefficient functional

    [x^n] H(F(x)) = (1/n) [s^(n-1)] H'(s) ((1+s)/(1-s))^n,  n>=1.  (4)

In particular the number of permutations of length n with exactly j occurrences is the explicit finite expression

    1/(n j!) * sum_{r=j}^{binomial(n,k)} (-1)^(r-j)/(r-j)!
        * [s^(n-1)] H_r'(s) ((1+s)/(1-s))^n.                       (5)

This determines the distribution without a size-recursive histogram: the rational H_r are independent of n, and are computed only by lower moment-weight recursion and inversion of a two-by-two matrix. It gives a uniform generating-function solution also for the 11 non-D-finite same-shading classes in the source question, for which a polynomial equation in Z cannot exist. Multi-pattern analogues follow by the multivariate binomial theorem and mixed falling factorial moments.

### Reproducible tests

`../sims/mesh_profile.py` implements (1), and independently counts occurrences by scanning selected tuples and every unselected point, without using the recurrence. Command `python mesh_profile.py --check 5 --trials 100` passed 5,700 exact profile comparisons and 5,700 exact plus saturated histogram pairs for 1,140 patterns (all 1,040 length-one/two patterns, plus 100 random length-three to five patterns; seed 14142026).

`../sims/mesh_moments.py` implements (2) symbolically and (4) exactly over the rationals. `python mesh_moments.py --check 5 --trials 6` passed 90 exact raw-moment coefficients through order three for six randomly chosen patterns (seed 14142027). These tests are supplemental; the two-by-two recursion is a proof for all orders and lengths. As a check on a non-D-finite case, for the unshaded increasing pair, in terms of s=F(x),

    M_1(s) = -s^2(s-1)^2(s+1)/(s^2+2s-1)^3,
    M_2(s) = -s^2(s-1)^2(s+1)(s^8-10s^7-2s^6+14s^5+2s^4-6s^3+14s^2+2s+1)/(s^2+2s-1)^7.

The first identity is also immediate by complement symmetry (half the classical pairs on average).

## 3. Effective full-distribution dichotomy for arbitrary fixed lengths

This next theorem is a corollary of the recent effective reparameterization result of P. Gallot, N. Lhote and L. T. D. Nguyen, *The structure of polynomial growth for tree automata/transducers and MSO set queries*, [arXiv:2501.10270](https://arxiv.org/abs/2501.10270), Corollary 3.11 and Theorem 3.12. We use the theorem as a cited external result, not claim its proof as our own. The accessible source text gives the exact effective bounded-fiber map statement; source screenshot retrieval failed. The application below is independent of the explicit interval-profile proof.

**Theorem.** For every fixed mesh pattern, the full distribution Z(x,t) on separable permutations is algebraic iff its maximum occurrence count at length at most n is O(n). Otherwise it is non-D-finite in x for every real t>1. The dichotomy is decidable from the pattern, and in the algebraic case an explicit polynomial system is computable. The same holds for any statistic counting results of a fixed MSO set query on the canonical separable tree language, provided its output size is polynomially bounded. For arbitrary MSO set queries, the exponential-growth case is non-D-finite as well.

**Proof.** Use the ranked alphabet with one leaf symbol and two binary operation symbols for the canonical first-cut separable trees. The valid-tree language is regular: at an e node the left child cannot have root e. The representation is bijective and a tree with n leaves has 2n-1 nodes. The position order of leaves is definable in MSO by their least common ancestor and left/right branches; the value order uses the same predicate except reversing branch order when the ancestor is a skew node. Ancestor and least common ancestor are MSO-definable on finite trees. An occurrence of a fixed mesh pattern is therefore a result of a fixed MSO query with k singleton-set variables: require the positional and relative value orders, and forbid any unselected leaf in each shaded cell by a first-order quantifier over leaves using those orders. Include the canonical-language guard, so noncanonical trees have no results. The number of outputs is at most binomial(n,k).

Corollary 3.11 of the cited paper gives a computable integer polynomial growth degree (or exponential growth). If the degree is 0 or 1, Theorem 3.12 gives an MSO-definable map from query results to tuples of nodes of length that degree, with a uniform finite bound B on each fiber. In degree 0 send all results to the root, so in either case use a map to single nodes. Annotate each node with the unique integer j in {0,...,B} equal to its fiber size. The graph of the map is an MSO formula, hence the condition of having exactly j distinct query outputs mapped to a given node is MSO (existentially quantify j tuples of sets, require pairwise distinctness and that every result mapped to the node is one of them). For j=0 use the corresponding universal negation. Thus the language of valid uniquely annotated trees is regular. An unambiguous deterministic bottom-up automaton for it gives a finite polynomial system for the weighted tree counts, with weight x for each leaf and t^j for each annotated node. The annotations are unique, and the sum of j is exactly the query output count. The system has a proper zero-constant-term solution because every tree has a leaf, and every internal node is binary. Its output series is algebraic over Q(x,t).

If the polynomial degree is d>=2, some canonical tree sizes tending to infinity have at least c n^d results (the growth statement for maximum over sizes at most n implies a subsequence of actual sizes with this property). The corresponding coefficient of Z(x,t) for t>1 is at least t^(c n^d), because all contributions are nonnegative. This contradicts D-finiteness: a D-finite formal power series over R has a P-recursive coefficient sequence, so beyond finitely many indices a recurrence with polynomial coefficients solves for the largest-index term as a linear combination of a fixed number of predecessors with coefficients bounded by O(n^C), for some C. Induction gives absolute coefficient bound exp(O(n log n)). The same contradiction works for exponential query growth. If Z were algebraic over Q(x,t), every specialization outside a finite exceptional set of t would be algebraic in x, contradicting non-D-finiteness at every t>1. All constructions in the cited theorem and MSO-to-automaton translation are effective, proving decidability. QED.

### Other finite-substitution-alphabet permutation classes

The same dichotomy applies to any permutation class represented by a regular language of unique substitution-decomposition trees over a finite ranked alphabet, with node arities either 0 (leaf) or at least 2. Value order between leaves is determined by the order of the child blocks at their least common ancestor; the finite node labels encode it. There are O(n) nodes in an n-leaf tree. The above proof works verbatim. This includes any permutation class with finitely many simple permutations, using standard canonical substitution decomposition (direct/skew nodes binarized by first cuts, simple nodes of bounded arity) and the finite-basis theorem of Brignall, Huczynska and Vatter, *Simple permutations and algebraic generating functions*, J. Combin. Theory Ser. A 115 (2008), 423–441, [arXiv:math/0608391](https://arxiv.org/abs/math/0608391). Finitely many forbidden classical patterns are MSO-definable on the substitution trees, so the subclass language is regular. The argument also allows any finite family of MSO-definable avoidance/threshold restrictions.

Moreover a finite simple substitution alphabet permits a direct generalization of the interval-profile formula. At a node labeled sigma of arity a, assign the selected positions to its ordered children as consecutive, possibly empty subintervals of I. For each nonempty subinterval require that its selected values form a consecutive interval of I and that these intervals have the relative order prescribed by sigma on the occupied children. Each nonempty child uses its corresponding restriction window. Each empty child lies in a single gap cell determined by its position among the occupied children and its rank among their value intervals; if this cell is shaded the term vanishes. Otherwise multiply the nonempty-child profile counts. Sum over the finitely many assignments. The proof is the same partition of occurrences by child membership as for (1). This gives algebraic fixed-count and threshold series directly for a regular canonical language. The rational-in-F moment-field claim in Section 2 uses the special binary separable grammar and is not asserted unchanged for these other classes.

## Scope

These results give a uniform algorithmic enumeration and algebraicity decision for arbitrary fixed patterns, rather than a universal elementary closed expression for every one. No independent review or priority search specific to all the new generalizations has yet been completed. The tree-automata growth theorem itself is explicitly external prior work. The exact proof, executable tests and formulas above are available for review; do not increment the verified problem count until the original-source interpretation and priority have been reviewed.
