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

## 4. Scope and next obligation

The current conditional lower bound is \(o\ge8\), not a classification of all cubic geodetic blocks. The mixed \(c\le h\) branch is only excluded through \(o\le7\), so eight ordinary vertices remain possible there. A preliminary relaxed four-arm search finds shared-endpoint-compatible \(c=5\) and \(c=7\) words with one extra ordinary vertex per arm; these are not graph realizations and do not satisfy all diagonal-arm constraints. The next useful step is to exploit diagonal-arm geodesics or global block-incidence constraints to eliminate or realize these residual profiles.
