# Wu–Feng Problem 4.2: exact codimension-core optimum and failure of Frankl optimality

Agent 3, 2026-12-15. Author-level, independent review and external-priority clearance pending.

## Statement and source

Wu and Feng, *The Suda–Tanaka–Tokushige conjecture for p-biased intersecting families*, arXiv:2606.26521v1 (25 June 2026), Problem 4.2, p.11, https://arxiv.org/abs/2606.26521, https://arxiv.org/pdf/2606.26521. For ordered 1>p_1>=...>=p_n>0 and t-intersecting A subset of 2^[n], determine the maximum p-product measure; in particular, is mu_p(A)<=max_{r:t+2r<=n} mu_p(F(t,r)), where F(t,r)={F:|F intersect [t+2r]|>=t+r}?

We disprove the proposed inequality for every t>=1 already at n=t+3, the smallest possible codimension of failure. Moreover we give an exact formula for all n,t in terms of self-dual monotone Boolean downsets on k+1 variables, k=n-t, and tail elementary symmetric polynomials. Thus exact optimization is fixed-parameter tractable in k, with explicit attaining family. This answers the unrestricted determination in the algorithmic sense; a simple closed form in every parameter regime is not asserted.

## Complementation and shifting

Assume 1<=t<=n. Complement A to a family B of missing-coordinate sets. The constraint is |E union D|<=k for all E,D in B, including E=D, where k=n-t. Write P=product_i p_i and q_i=(1-p_i)/p_i, and reverse original coordinate order so q_1>=...>=q_n>0. The measure objective is P times sum_{E in B} q(E), q(E)=product_{i in E} q_i. All weights positive, hence every maximizing B is nonempty, downward closed, and inclusion-maximal k-union.

A maximum may be taken shifted toward smaller indices. For i<j move E containing j but not i to E'=(E-{j}) union {i} if E' was absent, otherwise keep E. Weight cannot decrease. To prove preservation of k-union, consider a hypothetical violating image pair X,Y. Both old retained is impossible. If both new, replacing i by j in both preserves union size, giving an old violation. If just X new with old predecessor X0, replacing j by i could increase |X0 union Y| only if j in Y and i not in Y. Since Y was retained, its shifted mate Y' was old. X0 and Y' have the same union cardinality as X and Y, an old violation. Thus no violation. Since we start at maximum, each shifted family remains maximizing, hence downward and maximal. Every genuine shift decreases the sum of indices over all members, so termination yields a shifted maximum: replacing any element by an earlier missing one preserves membership.

## Core witness lemma

Put K=[k+1], existing since t>=1. Let B be shifted and inclusion-maximal k-union, C=B intersect 2^K.

For E with |E|<=k, E belongs to B iff |E union D|<=k for every D in C. Necessity is direct. Otherwise maximality supplies D in B with |E union D|>=k+1. Shift D into K while preserving the violation: for any j in D-K, if some i in K-(E union D) exists, replace j by i, so union size cannot decrease. If no such i exists, K is contained in E union D; choose any i in K-D (possible since |D|<=k<|K|), and replace j by i. The new union still contains K and hence violates the bound. In either case i<j, so the new D stays in B. Iterate to get D in C contradicting compatibility. QED.

In particular C is maximal k-union on K: if a core E is compatible with every D in C then it lies in B (sets of size>k are incompatible even with empty set). Since |K|=k+1, the downward family C chooses exactly one member of each complementary pair (S,K-S): both are incompatible; if S is absent, a witness D in C has S union D=K, so K-S subset D belongs to C. Denote the class of such self-dual monotone downsets on K by D_k.

## Exact extension of every core

For C in D_k, S in C let h_C(S)=k-max_{D in C}|S union D|>=0. Define
    B_C = {S union T : S in C, T subset of [n]-K, |T|<=h_C(S)}.
The witness lemma gives every shifted maximum B=B_C for its core C. Conversely every such extension is k-union, even if its core is not shifted.

First every core superset S union U with |U|<=h_C(S) lies in C. Otherwise its complement D lies in C, yielding |S union D|>=k+1-|U|>=k+1-h_C(S), contrary to the definition of h_C(S). For S,S' in C write R=K-(S union S'), nonempty. If h_C(S)+h_C(S')>=|R|, partition R into U,U' with sizes at most h_C(S), h_C(S') respectively. Then S union U and S' union U' are both in C with union K, impossible. Hence |S union S'|+h_C(S)+h_C(S')<=k. Every pair of extended sets has union size at most this expression. Thus B_C is k-union. It is downward as h_C is nonincreasing under inclusion.

## Exact formula and complexity

Let L=[n]-K and e_j(q_L) denote the elementary symmetric polynomial of tail odds (e_0=1, e_j=0 for j>|L|). Then
    M(p,t) = P * max_{C in D_k} sum_{S in C} q(S) * sum_{j=0}^{h_C(S)} e_j(q_L).
Equality: every extension is admissible and a maximizing family is one of them. Complement an optimizing B_C and reverse coordinate order to obtain an extremizer.

Compute e_0,...,e_k by e_j <- e_j+q_i e_{j-1} in descending j for each tail coordinate, O(nk) arithmetic. Compute q(S) on K in O(2^(k+1)) operations. Enumerate at most 2^(2^(k+1)) candidate cores, retaining exactly the downward families choosing one member of each complementary pair; evaluating each uses O(k*4^(k+1)) operations by enumerating S,D pairs. Thus all combinatorial enumeration depends exclusively on k=n-t, with O(nk) arithmetic in n apart from sorting. Rational input is exact with bit lengths polynomial in input bit length and n for fixed k. This is an unrestricted fixed-parameter exact algorithm rather than enumeration of all families on n variables.

## Closed formulas for k<=3, minimal codimension of failure

Write Q=sum_i q_i. The optimal objective factors M/P are:
* k=0: 1.
* k=1: 1+q_1 (at most one singleton).
* k=2: max{(1+q_1)(1+q_2),1+Q}. A 2-set forces all members to be its subsets; otherwise all singletons may be included.
* k=3: max{(1+q_1)(1+q_2)(1+q_3), 1+Q+q_1*(Q-q_1), 1+Q+q_1*q_2+q_1*q_3+q_2*q_3}.

Proof for k=3: a 3-set forces every included set to be its subset. Otherwise all singletons are compatible and can be added, and the 2-sets form a pairwise intersecting graph of edges. Such an edge family either has a common vertex or lies in a triangle: choose incident distinct edges ab,ac. If some edge avoids a it must be bc; any edge meeting ab,ac,bc is one of those three. Full stars and triangles are admissible, so positivity gives the corresponding maxima. Triangle weight increases in each chosen q_i; best three largest. Star weight at i is q_i(Q-q_i); the difference from center j is (q_i-q_j)*(Q-q_i-q_j)>=0 for q_i>=q_j. This proves the formula including ties.

In original p-order the first and second k=3 expressions correspond to F(t,0) and F(t,1), the only Frankl choices for n=t+3. The third is a distinct template: all missing-coordinate singletons and all pairs among the three smallest inclusion probabilities, but no other pairs or triples. The k<=2 formulas match the Frankl candidates.

Concrete counterexample: t=2,n=5, p=(4/5,4/5,3/5,3/5,3/5). Take A of sets containing both 1,2 and at least one of 3,4,5, together with sets containing exactly one of 1,2 and all of 3,4,5. Two first-type sets share the pair, two second-type sets share the triple, and cross types share one core and at least one tail. Its measure is
    (4/5)^2[1-(2/5)^3]+2(4/5)(1/5)(3/5)^3 = 2088/3125.
Frankl measures are 2000/3125 (r=0) and 2040/3125 (r=1). The closed formula proves A is actually optimal.

For every t>=1 set n=t+3, first t p_i=4t/(4t+1), last three p_i=2/3. In q-order the top three odds equal 1/2, and the remaining odds sum to 1/4 (each 1/(4t)). The triangle objective exceeds the cube objective by 1/4-(1/2)^3=1/8, and exceeds the star objective by (1/2)^2-(1/2)*(1/4)=1/8. Multiplication by P>0 yields a strict counterexample for each t. Since k<=2 is covered by Frankl families, k=3 is minimal.

## Scope and priority

This directly answers the explicitly proposed inequality of Problem 4.2 negatively, and gives exact maximization for all source parameters in the algorithmic sense. No simple polynomial dependence on both n,k is asserted. Targeted searches for Problem 4.2/arXiv:2606.26521 located the original source but no later solution. Independent mathematical, source-scope and priority review required; no verified increment. The source's Theorem 1.2 and Lemma 4.1 concern different restricted regimes and are not claimed here.
