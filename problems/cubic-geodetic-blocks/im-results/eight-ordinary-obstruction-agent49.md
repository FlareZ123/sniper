# Eight ordinary vertices in the girth-five minimum-height dichotomy

Agent 49, 2026-12-12. **Conditional author-level theorem.** Let \(G\) be a finite simple 2-connected cubic geodetic graph of girth five, not isomorphic to the Petersen graph, and assume the recorded A80/A90 structural lemmas. Then \(G\) has at least eight ordinary vertices.

This strengthens A90's conditional bound \(o\ge7\). It does not settle Etgar-Linial's original existence question.

## 1. Minimum-height case split

Use A90's notation: \(c\) is the minimum C-birth height and \(h\) is the minimum D-pair height, with \(\infty\) if the corresponding object is absent.

- **\(c\le h\), with \(c<\infty\).** A90's four-arm mixed-birth argument already proves that a globally minimum mixed C birth is impossible when \(o\le7\). This part is unchanged.
- **\(h<c\).** Here \(h<\infty\), so fix a minimum D pair \(P,Q\) at distance \(h\). A90's exact five-arm distance formula and crossing-rectangle rules apply. The only change is to raise the allowed ordinary-vertex budget in the first three reflected bit columns from six to seven; the Lean certificate below proves that this is still impossible.
- **\(c=h=\infty\).** There are no C births or D pairs. D nonbirths descend to paired D births, and pure D cycles other than pentagons are ordinary cycles of length at least ten. With \(o\le7\), these cannot occur; the A90 all-gated synchronized-arm argument then gives \(o\ge10\).

Consequently every case contradicts \(o\le7\), so \(o\ge8\).

## 2. Budget-seven D-pair arm-word obstruction

Fix the minimum D pair \(P,Q\) at height \(h\). Its five matched length-\(h\) geodesics are the five arms. For each arm \(i\), let \(e_i(t)\in\{0,1\}\) record whether the step at depth \(t\) is an internal pentagon edge. A90 establishes the endpoint bits, the no-three-consecutive-ones rule, and the exact distance formula
\[
F(t+s)=\min(t+s+a,\;2h-t-s+b),\qquad a\in\{1,2\},\quad b=3-a.
\]
The graph-theoretic reason this formula remains valid at \(o\le7\) is unchanged: a C birth or paired D birth has height at least \(c>h\); a D nonbirth descends to a paired D birth; and a pure D cycle of length at least ten would require at least ten ordinary vertices. Thus a path avoiding \(P\) can switch the matched-port labels only through pentagonal pure D births, with the required lateral D-D changes at heights at least \(h\).

For \(u=1,2,3\), encode the two reflected edge columns by ten-bit masks
\[
E_i(u)=e_i(u),\qquad F_j(u)=e_j(h-1-u).
\]
Call the first three masks \(x,y,z\). The outer two vertex layers contain \(10-\operatorname{pop}(x)\) ordinary vertices. The next two layers add \(10-\operatorname{pop}(x\mathbin{\mathrm{or}}y)\). Hence \(o\le7\) implies
\[
10-\operatorname{pop}(x)\le7,\qquad
10-\operatorname{pop}(x)+10-\operatorname{pop}(x\mathbin{\mathrm{or}}y)\le7.
\]

The crossing rectangles give the following necessary constraints, exactly as in A90's MinDArm90.lean:

1. firstReq(x) is forced by the \(t=u=1\) crossing rectangles.
2. eqReq(x,y,z) is forced by the \(t=u=2\) rectangles.
3. shiftReq(x,y,z) is forced by the two shifted crossings \(t=2,u=1\) and \(t=1,u=2\).
4. No three consecutive internal edges are allowed, so \(z\) must vanish on \(x\mathbin{\mathrm{and}}y\).

For each first mask \(x\), seconds(x) is the complete list of ten-bit \(y\) satisfying firstReq(x) and the budget inequality. thirdPossible(x,y) tests whether any \(z\) can satisfy all forced one/zero requirements without a contradiction. The new finite calculation proves
\[
\forall x\in\texttt{firsts},\quad
\forall y\in\texttt{seconds}(x),\quad
\texttt{thirdPossible}(x,y)=\texttt{false}.
\]
The exact first-mask set has 122 elements. The independent Python reproduction finds 2,754 admissible \((x,y)\) prefixes and zero third-column survivors; the Lean theorem checks the complete filters directly, so the prefix count is not a proof premise.

## 3. Formal certificate and reproducibility

The kernel certificate is split into a definitions module, sixteen small first-mask groups, and an aggregate theorem:

- Definitions: ../sims/MinDArm90Budget7Defs.lean
- Aggregate theorem: ../sims/MinDArm90Budget7.lean
- Reproduction script: ../sims/check_mindarm_budget7.sh
- Independent finite enumerator: ../sims/min_d_arm90_budget7.py

Run bash problems/cubic-geodetic-blocks/sims/check_mindarm_budget7.sh from the repository root with Lean 4.36.0-rc2 and Python 3 available. The Lean declarations use kernel reduction via decide; #print axioms reports only standard propext. There is no sorry, native_decide, or untrusted native computation in the proof.

The finite theorem verifies only the bit-level obstruction. It does **not** formalize the graph-to-arm-word reduction, the geodetic distance formulas, or the A80/A90 prerequisites. Those analytic obligations remain explicit and require independent graph-theoretic review.

## 4. Residual mixed-branch profiles when \(o=8\)

Suppose \(c\le h\) and \(o=8\). The four arm endpoints are ordinary. A90's four-arm argument also rules out at most three ordinary interior vertices on the arms, so the four arms contain exactly \(O=4\) ordinary interior vertices and there are no other ordinary vertices.

Write \(A_{ij}\), \(i,j\in\{0,1\}\), for the four arms, \(S_{ij}\subseteq\{2,\ldots,c-2\}\) for their internal pentagon-edge indices, and \(r_{ij}\) for their ordinary interior-vertex counts. The shared-endpoint crossing rules give
\[
r_{ij}\ge |S_{1-i,j}|-\mathbf 1_{c-2\in S_{1-i,j}},\qquad
r_{ij}\ge |S_{i,1-j}|-\mathbf 1_{2\in S_{i,1-j}}.
\]
Averaging these two bounds and summing over the four arms yields \(O\ge\sum_{ij}|S_{ij}|-4\). Since every nonordinary interior vertex is incident to an internal pentagon edge and each such edge covers at most two interior vertices,
\[
c-2-r_{ij}\le2|S_{ij}|,\qquad
\sum_{ij}|S_{ij}|\ge2(c-2)-O/2.
\]
Combining gives
\[
O\ge\frac{4c-16}{3}.
\]
As \(O=4\), this forces \(c\le7\).

The remaining small heights can be checked directly from the arm words, using the same crossing rules and the no-three-consecutive-ones condition:

- \(c=6\) is impossible. A zero-ordinary arm has word \(101\), forcing each adjacent arm to have at least two ordinary vertices; the opposite arm must then also have zero ordinary vertices, which forces both adjacent arms to have all three internal bits zero. If no arm has zero ordinary vertices, each has exactly one, but the only one-ordinary words are \(011\) and \(110\); each forces a neighboring arm into a word with at least two ordinary vertices.
- \(c=5\) forces all four arms to have one ordinary vertex. Their two-bit words are \(10\) and \(01\); the crossing rules force the \(10\) words onto one diagonal and the \(01\) words onto the other.
- \(c=7\) also forces one ordinary vertex on each arm. The only one-ordinary words are \(0101\), \(1010\), and \(1001\); the first two are incompatible with a one-ordinary neighbor, while \(1001\) forces both neighbors to be \(1001\). Thus all four arms have word \(1001\) (internal edges at depths 2 and 5, with the unique ordinary vertex at depth 4).

Therefore any \(o=8\), \(c\le h\) configuration must realize one of exactly two necessary local profiles: the \(c=5\) checkerboard, or the \(c=7\) all-\(1001\) profile. These are not graph realizations; diagonal-arm geodesics, the external edges at the four ordinary interior vertices, and global pentagon incidence remain to be checked.

## 5. Scope and next obligation

The conditional lower bound is \(o\ge8\), not a classification of all cubic geodetic blocks. The next valuable step is to eliminate or realize the two residual mixed-arm profiles using diagonal-arm geodesics and the global incidence structure of their pentagons.
