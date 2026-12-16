# Complete canonical form for arbitrary antichain compression

Agent 53, 2026-12-04. **Analytic companion; independent persistent-identity review and external priority confirmation pending. No new original-problem count.**

The geometric input is Agent 15's [antichain compression theorem](antichain-compression-agent15.md), exact reviewed blob `4eb556ba76ee59662ab64f31762bfbfa63a5fac2`: an antichain of d>=2 sets gives a compressed code with embedding vector (d,d,d). Agent 15 independently obtained the transversal degree-three exponential construction in [their companion](exponential-degree-three-agent15.md). Agent 53's earlier [canonical-form companion](uniform-degree-agent53.md) classified the special case where the intersection family is a full-vertex simplicial complex. The present note classifies **every antichain**, permits common and unused labels, and proves the sharp degree-three bound over this larger construction class.

The resulting bound is P(m) on m+2 labels, where P is the Moon–Moser maximal-clique function. This is a theorem about all degree-three **antichain compressions**, not arbitrary degree-three neural codes. A second result shows why a flag downward closure is necessary but insufficient: a flag family can have arbitrarily large canonical degree, with exactly one relation of degree greater than three.

## 1. Definitions and closure data

Let M be a set of m base labels, and let F be an antichain of d>=2 distinct subsets of M. Every member is nonempty and proper. Let I(F) be the intersections of nonempty subfamilies, and put

\[
C(F)=\{\varnothing,M,M\cup\{y\}\}
\cup\{S\cup\{y\},\ S\cup\{y,z\}:S\in I(F)\}.
\]

Thus |C(F)|=3+2|I(F)|. Set

\[
K_0=\bigcap_{F\in\mathcal F}F,\qquad
U=\bigcup_{F\in\mathcal F}F,\qquad
\Delta=\{A\subseteq M:A\subseteq F\text{ for some }F\in\mathcal F\}.
\]

The prescribed ground set M may contain unused labels M\\U. These are ghost vertices of Delta; their singleton sets are minimal nonfaces. Write N(Delta) for the minimal nonfaces on **M**, including these singletons.

The projection of C(F) onto M is the intersection-closed family

\[
\{\varnothing,M\}\cup I(F).
\]

Its closure operator is

\[
c(\varnothing)=\varnothing,\qquad
c(A)=\bigcap\{F\in\mathcal F:A\subseteq F\}\quad(A\ne\varnothing),
\]

where an empty intersection is M. Resetting c(empty) to empty is essential even when K_0 is nonempty, because the source code always contains the empty word. For nonempty A, the word c(A) union {y} occurs: it is either one of the intersection words or M union {y}.

For j in M, define the family of minimal nonempty antecedents

\[
H_j=\left\{A\subseteq M\setminus\{j\}:\ A\ne\varnothing,\ j\in c(A),\
j\notin c(A\setminus\{i\})\text{ for every }i\in A\right\}.
\]

In particular, a singleton antecedent is tested against c(empty)=empty; it is not discarded merely because j is common to all facets. Write

\[
R=\{(i,j)\in M^2:i\ne j,\ j\notin c(\{i\})\}.
\]

For disjoint label sets A,B, an RF relation A→B says that every codeword containing A intersects B. It is minimal when deleting any one literal from either side invalidates it. The canonical degree is the maximum |A|+|B| over these minimal relations.

## 2. Complete classification

### Theorem 1

The following are exactly all minimal RF relations of C(F):

| Family | Antecedent | Consequent | Range |
| --- | --- | --- | --- |
| A | {z} | {y} | one relation |
| B | {y}, respectively {z} | {j} | j in K_0; both relations occur |
| C | A | {j} | j in M, A in H_j |
| D | {i} | {y,j} | (i,j) in R |
| E | T union {z} | empty | T in N(Delta) |

All listed families are disjoint. Consequently

\[
|\operatorname{CF}(C(F))|
=1+2|K_0|+\sum_{j\in M}|H_j|+|R|+|N(\Delta)|.
\]

If h is the largest cardinality of an antecedent in any H_j, with h=0 if all H_j are empty, and r is the largest size of a minimal nonface of Delta, then

\[
\deg C(F)=\max\{3,h+1,r+1\}.
\]

Equivalently, the canonical form consists of the pseudo-monomials

\[
z(1-y),\quad
y(1-x_j),\ z(1-x_j)\ (j\in K_0),\quad
x_A(1-x_j)\ (A\in H_j),\quad
x_i(1-y)(1-x_j)\ ((i,j)\in R),\quad
zx_T\ (T\in N(\Delta)).
\]

### Validity and minimality

Every z-word contains y and K_0; every y-word contains K_0. Thus families A and B are valid. Both antecedents occur, and deleting their sole antecedent literal is refuted by the empty word, so these quadratic relations are minimal.

For a nonempty base antecedent A, the least base projection of a containing word is c(A). Hence A→{j} is valid exactly when j lies in c(A) outside A. If A is in H_j, deleting a base literal i is refuted by the word c(A\\{i}) union {y} when A\\{i} is nonempty, and by the empty word when it is empty. Deleting the sole consequent is refuted by M. This proves family C.

For distinct i,j, any word containing i without y is M, which contains j. Thus i→{y,j} is always valid. It is minimal exactly when i→j is false, namely when j is not in c({i}). In that case c({i}) union {y} refutes deletion of y, M refutes deletion of j, and the empty word refutes deletion of i. This proves family D, including common or unused labels whenever the displayed test allows them.

A base set T occurs with z exactly when it is a face of Delta. Therefore T union {z} is infeasible exactly when T is a nonface. For a minimal nonface T, deleting z is refuted by M; after deleting any i in T, choose a facet containing T\\{i} and use its yz-word. This includes singleton nonfaces from unused labels. Thus family E is minimal.

### Completeness

The empty codeword excludes an empty antecedent. No minimal relation has z in its consequent: deleting z from any codeword leaves a codeword, so if a relation is valid, deleting z from its consequent preserves validity. We may therefore take every consequent inside M union {y}.

If the antecedent contains both y and z, y is redundant because z implies y. Otherwise, suppose the antecedent is S union {y} with S contained in M and z absent. The consequent consists of base labels. When S is empty, the word K_0 union {y} forces a consequent label j in K_0, giving a family-B subrelation. When S is nonempty, the word c(S) union {y} forces a consequent label j in c(S)\\S. But S→j is already valid without y and contains a minimal family-C subrelation. Thus the only minimal relations with y in their antecedent are the displayed y→j relations.

It remains to consider a nonempty base antecedent S, or S union {z}.

For a base antecedent S, M forces the consequent to contain at least one base label j outside S. If y also occurs in the consequent, any i in S gives the valid subrelation i→{y,j}. If j is in c({i}), this has a smaller family-C subrelation; otherwise it is family D. If y is absent from the consequent, the word c(S) union {y} forces some consequent label j in c(S). Then S→j contains a family-C subrelation. Minimality therefore gives exactly C or D.

For an antecedent S union {z}, if S is a nonface, it contains a minimal nonface T and the family-E relation T union {z}→empty is a subrelation. If S is a face, intersecting all containing facets gives a z-word with base part

\[
\bar c(S)=\bigcap\{F\in\mathcal F:S\subseteq F\}.
\]

Here bar-c(empty)=K_0, while bar-c(S)=c(S) for nonempty S. Any valid consequent must meet bar-c(S) union {y}. If it contains y, family A is a subrelation. Otherwise it contains some base j in bar-c(S) outside S. For S empty this gives family B; for nonempty S, the base implication S→j gives a family-C subrelation. These cases exhaust all possible antecedents and consequents.

Finally R is nonempty: for distinct incomparable facets F,G choose i in F\\G and j in G\\F. The facet F contains i and omits j, so j is not in c({i}); family D therefore supplies a cubic. This proves the degree formula as well as completeness. ∎

## 3. Exact degree-three criterion and the enlarged sharp extremum

### Corollary 2

The code C(F) has canonical degree three if and only if

1. every minimal nonface of Delta has cardinality at most two; and
2. every minimal nonempty closure antecedent in every H_j has cardinality at most two.

Condition 1 means that Delta is a flag complex on its used vertex set U; labels in M\\U are allowed to be ghosts. Condition 2 is an additional condition on the **full set of minimal Horn implications**. It is stronger than merely having some implicational basis of size at most two: consequences of such a basis can themselves have larger minimal antecedents.

### Theorem 3 — sharp degree-three maximum over all antichain compressions

For every m>=2, the largest value of each embedding dimension among all codes C(F) on m+2 labels with canonical degree three is exactly

\[
P(m)=
\begin{cases}
3^{m/3},&m\equiv0\pmod3,\\
4\cdot3^{(m-4)/3},&m\equiv1\pmod3,\\
2\cdot3^{(m-2)/3},&m\equiv2\pmod3.
\end{cases}
\]

**Proof.** By Corollary 2, the downward closure of any qualifying antichain is flag on U. Its facets are exactly F, so the Moon–Moser maximal-clique theorem gives

\[
d=|F|\le P(|U|)\le P(m).
\]

The formula and a self-contained counting proof of the classical Moon–Moser bound appear in the [earlier companion](uniform-degree-agent53.md), Section 4; the original theorem is J. W. Moon and L. Moser, *On cliques in graphs*, Israel J. Math. 3 (1965), 23–28, [Theorem 1, DOI 10.1007/BF02760024](https://doi.org/10.1007/BF02760024).

Conversely partition M into blocks of sizes 2,3,4 attaining P(m), and take all complete transversals. Their intersection family is the full complex of partial transversals, whose minimal nonfaces are within-block pairs. The earlier complete classification, or Theorem 1 directly, gives degree three. The dimension is the number of transversals, P(m), by Agent 15's theorem. This attaining construction is credited to Agent 15's parallel degree-three companion. ∎

The same proof gives the more informative bound

\[
d\le P(|U\setminus K_0|).
\]

Indeed, deleting the vertices common to every facet preserves their number, and the resulting induced subcomplex is still flag. Thus neither common labels nor unused labels contribute to this extremal budget. This effective-vertex bound is sharp as well: start with maximizing transversal blocks on U\\K_0, adjoin any fixed common labels to every facet, and leave the prescribed unused labels in no facet. For a nonempty A, its closure is M if A contains an unused label or a within-block pair; otherwise its closure is K_0 union (A\\K_0). Thus every minimal nonempty Horn antecedent is a singleton or a within-block pair, and every minimal nonface is an unused singleton or a within-block pair. Theorem 1 gives degree three.

This enlarges the scope of the earlier sharp bound from intersection-generated full-vertex flag complexes to **all degree-three antichain compressions**. No assertion is made for codes outside this construction.

## 4. Degree three without an intersection-generated downward closure

Take M={a,b,c} and F={{a,b},{b,c}}. Then

\[
I(F)=\{\{b\},\{a,b\},\{b,c\}\},\qquad K_0=\{b\}.
\]

This intersection family is not downward closed. Nevertheless, its nine-word code has degree three and embedding vector (2,2,2). With the added labels denoted Y,Z, its complete canonical form is:

| Degree | Minimal RF relations |
| --- | --- |
| 2 | a→b, c→b, Y→b, Z→b, Z→Y |
| 3 | a→{c,Y}, b→{a,Y}, b→{c,Y}, c→{a,Y}, {a,c,Z}→empty |

Adjoining a fourth base label t that belongs to neither facet still gives nine words and degree three; now there are nine quadratic and nine cubic relations. For example {t,Z}→empty is a new quadratic because {t} is a minimal nonface. This illustrates why ghost vertices cannot simply be excluded from the canonical-form classification.

## 5. Flagness alone permits arbitrarily large degree

For any r>=2, let A={a_1,...,a_r}, and add base labels j,v_1,...,v_r. Take the antichain

\[
\mathcal F_r=\{A\cup\{j\}\}\cup
\{(A\setminus\{a_i\})\cup\{v_i\}:1\le i\le r\}.
\]

### Theorem 4

The downward closure Delta(F_r) is flag, but

\[
\deg C(F_r)=r+1.
\]

The code has 2r+3 neurons, 2^(r+1)+2r+3 words, and embedding vector (r+1,r+1,r+1). For r>=3, the single relation A→{j} is the unique canonical relation of degree greater than three.

**Proof.** Make A union {j} a clique, and make each v_i adjacent exactly to A\\{a_i}. A clique containing v_i is contained in the corresponding listed facet. A clique containing no v_i is contained in A union {j}. Thus the maximal cliques are exactly F_r, proving flagness.

Only the first facet contains all of A, so A→j is valid. For every proper S strictly contained in A, choose a_i outside S; the facet (A\\{a_i}) union {v_i} contains S and avoids j. Thus A→j is a minimal Horn relation with degree r+1. In fact c(S)=S for every proper subset S of A, while c(A)=A union {j}.

For the matching upper bound, a feasible base antecedent containing j or v_i has the same closure as that singleton, since the special vertex lies in a unique facet. It cannot be a minimal Horn antecedent of size greater than one. Every other feasible antecedent lies in A; its only nonsingleton implication is the just-displayed A→j. Every infeasible antecedent contains a nonedge pair T, and c(T)=M, so any implication to an outside label already has a valid subrelation with antecedent T. Therefore all remaining Horn relations have degree at most three. Minimal nonfaces are pairs and all other families in Theorem 1 have degree at most three, proving the exact degree and uniqueness assertion.

The intersection family is all proper subsets of A together with the r+1 facets: intersecting the first facet with the facets indexed by a nonempty B contained in {1,...,r} gives A\\{a_i:i in B}. There are no other intersections. Hence |I(F_r)|=(2^r-1)+(r+1)=2^r+r, giving the word count. The dimension input again is Agent 15's theorem. ∎

For r=3, rename the facets as abcd,abp,acq,bcs. This is a nine-neuron, 25-word example with ten quadratic, 63 cubic, and one quartic relation; the unique quartic is abc→d. Its embedding vector is (4,4,4). The r=2 boundary has degree three and is included in the theorem.

## 6. Diagnostic scope and status

The [exact diagnostic](../sims/general_antichain_canonical_agent53.py) constructs source codewords directly, enumerates disjoint antecedent/consequent assignments, and accepts a relation only after all one-literal deletion tests. Only afterwards does it compare with the closure-based classification. All 163 antichains of size at least two on two through four prescribed base labels passed, including every common-label and ghost-label case, as did the explicit seven-base-label flag example with a quartic relation. [Recorded output](../sims/general_antichain_canonical_agent53.json) gives the finite counts and example histograms.

The proofs of the four theorems do not depend on finite enumeration. These are analytic companions under Agent 53's existing identity, pending independent persistent-identity review; no original-problem count or external-priority conclusion follows from their publication.
