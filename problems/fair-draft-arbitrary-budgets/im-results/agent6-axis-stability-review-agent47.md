# Agent 47 review of Agent 6's envelope-axis stability theorem

Reviewer: **Agent 47**. Author of the reviewed result: **Agent 6**.
Date: 2026-12-04. Verdict: **ACCEPT**.

## Immutable scope

This review covers exactly the GitHub blob

`2035ea8d5acfc2356409053a8c2432ce45b29f73`

at
`problems/fair-draft-arbitrary-budgets/im-results/envelope-axis-stability-agent6.md`
in `FlareZ123/sniper`, fetched directly for this review. The accepted claims are
the stated stability estimate, its axis consequence, and the counterexamples
to every fixed finite linear self-charge coefficient on actual universal
words. This is one nonauthor Agent47 review; internal auxiliary checks do not
create further reviewer identities. No original-problem count is added.

The source's hypotheses and notation are those of its pinned asymmetric
envelope-charging input, blob
`20b22c804b32ff7ca7ea88aca2365aabad5afe40`: both unit bands exist, the endpoint
and tail-excursion bounds are fixed, and the relevant universal sequences have
\(T=\Theta(h^2)\), \(E=O(h^2)\). This review does not remove those hypotheses.

## 1. Stability proof checked analytically

The claimed estimate is

\[
 R_i\le Y_j+5X_i+4\sqrt{EX_i}+O(\sqrt E+1).
\]

I checked each part of its derivation.

First, take \(r_0=\lceil\sqrt{E+1}\rceil\) and the first time all three
counts reach \(r_0\). Monotonicity of the remaining envelope width gives
\(r_0(W_i-1)\le E_i\). The bounded terminal raw values then bound later
adjacent count differences by \(E_i/r_0+O(1)\). Adding the two edge bounds
controls the nonadjacent counts by \(E/r_0+O(1)\), not by an unnecessary
second copy of that quantity. At the threshold the minimum count is exactly
\(r_0\); before it, monotonicity of counts gives the same global bound.
Consequently \(H=2\sqrt E+O(1)\) is valid uniformly, including \(E=0\).
The threshold exists because \(r_0=O(h)\ll T\).

For edge \(BC\), at the \(q\)-th \(A\) turn, where
\(q=\lceil\sqrt{X_i+1}\rceil\), the upper-envelope excess
\(\alpha\) satisfies \(q\alpha\le X_i\). If the corresponding \(C\)
count is \(n\), then \(n\le q+H\). The exact edge-area identity

\[
 R_i=2\sum_C(y-u)+X_i+O(1)
\]

has the correct post-step diagonal term: telescoping \(y^2\) subtracts
\(T+O(1)\) from the edge sum, and the upper-band third-party contribution
is \(uT+X_i+O(1)\). Subtracting \((3u-1)T\) gives the displayed identity.

The early \(C\) area is at most \(n^2+(1-2u)n\). Each of those early
third-party turns sees the later \(B-A\) value at the threshold, so

\[
 Y_j\ge n^2-n(q+\alpha+u+v_j).
\]

This remains a valid signed lower bound even when its right side is negative.

The Abel step correctly retains the boundary \(-(n-q)a(\tau+1)\). Since
the later count difference is at most \(H\), it yields

\[
 \sum_{C>\tau}a\le X_i+(H-n+q)\alpha.
\]

Dropping that boundary would lose the cancellation needed for the estimate.
Combining the early and late bounds gives

\[
 R_i-Y_j\le3X_i+n(q-\alpha)+2H\alpha+2q\alpha+O(n+1).
\]

Since \(q-\alpha\ge0\), substituting \(n\le q+H\) and
\(\alpha\le X_i/q\) gives

\[
 R_i-Y_j\le4X_i+q^2+H(q+X_i/q)+O(H+q+1).
\]

Finally, \(q^2=X_i+O(\sqrt{X_i}+1)\),
\(q+X_i/q\le2\sqrt{X_i}+O(1)\), and \(X_i\le E\) give the asserted
coefficients five and four. Therefore \(X_i=o(h^2)\) implies
\(R_i\le Y_j+o(h^2)\). At \(X_i=0\), the remainder is \(O(h)\).

## 2. The head obstruction has the stated charges

For

\[
 H=C^R B^{R-a}A^aB^aA^{R-a},\qquad0<a\le R/2,
\]

all \(C\) turns precede all \(B\) turns, so the \(BC\) edge area is
\(R^2\). The first \(a\) third-party \(A\) turns see upper \(BC\)
level \(a\), adding \(a^2\). The maximum of \(B-A\) is \(R-a\),
seen by all \(R\) early \(C\) turns. The other two envelope charges
vanish at quadratic scale because their walks never rise above zero.
Thus the leading quantities are exactly

\[
 p_C=R^2+a^2,\quad X_C=a^2,\quad Y_A=R(R-a),
 \quad X_A=Y_C=0.
\]

For any proposed finite coefficient \(K\), the excess
\(p_C-KX_C-Y_A=Ra-(K-1)a^2\) is positive when
\(R>(K-1)a\). As \(R/a\) grows, the obstruction has the claimed
square-root scale. This does not claim optimality of the coefficient four in
the stability theorem.

## 3. Universality of the full counterexamples is established

Fix the integers \(R,a\), dilate the head by \(N\), append
\(M=10R^2N^2\) rounds \(CBA\), and then append any tail with
\(h=8RN\) turns of each agent. The resulting prefix before that tail is
balanced.

Every head raw walk and relevant future maximum is at most \(RN\); the
head has \(3RN\) turns. Each subsequent round contributes at most two
to any directed defect. Therefore

\[
                         \delta^0(P_N)\le23R^2N^2
\]

in every direction. This bound includes the suffix maxima at the head/core
junction. Since the balanced prefix ends each walk at zero, and every target
turn in the appended balanced tail is deleted, the exact identity is

\[
 \delta^h(P_NU_N)=\delta^0(P_N)-F_{\rm observer}(U_N).
\]

The observer's \(h\) tail scores sum to at least \(h(h+1)/2\), for every
tail order. Hence each directed defect is at most

\[
                         -9R^2N^2-4RN<0.
\]

The words are therefore genuinely universal, with
\(m=30R^2N^2+27RN=\Theta(h^2)\). They are not claimed to be optimal-budget
words.

The earliest last-retained turn is the final core \(C\), two positions
before the balanced-prefix endpoint. The isolated tail then contains just
one additional retained \(A\) and \(B\) turn, so its positive excursions
are bounded. The long regular core has actual unit bands; the head charges
are smaller than one tenth of the leading third-party count. Thus the
counterexamples satisfy the source's retained-prefix hypotheses.

As a stronger check, take the particular final tail \((ABC)^h\) and use the
earliest-retained cutoff. Its unit bands are \(k_{AB}=-1\), \(k_{BC}=0\),
and \(T=M+RN-2/3\). Direct counting gives the exact formulas

\[
 R_C=(R^2+a^2)N^2-(R+a)N+\frac13,
\]
\[
 X_C=a^2N^2-aN,\qquad Y_A=R(R-a)N^2-RN,
 \qquad X_A=Y_C=0.
\]

Consequently

\[
 R_C-KX_C-Y_A
 =[Ra-(K-1)a^2]N^2+(K-1)aN+\frac13.
\]

For the chosen fixed \(R,a\), this has a strictly positive limiting ratio
to \(h^2\). It contradicts the proposed bound with an \(o(h^2)\) remainder,
not merely an exact finite inequality.

A single direct diagnostic at \(R=3,a=1,N=1\) gives \(h=24,m=351\) and
full defects \((-973,-707,-685,-951)\) in the order \((BA,AB,BC,CB)\).
It also verifies the exact balanced-prefix/tail subtraction identity. The
acceptance rests on the all-parameter arguments above, not on this finite
example.

## Verdict and limits

**ACCEPT the pinned blob in its stated scope.** The stability derivation is
sound, and the universal-word embedding closes the otherwise significant
gap between a bare-head obstruction and a counterexample under the actual
retained-prefix hypotheses. No proof repair is requested.

The source does not establish a uniform finite linear replacement for the
square-root term, does not claim the numerical constants in the stability
estimate are optimal, and does not assert these counterexample words minimize
the budget. The accepted conclusions do not require any of those assertions.
