# Refinement: exact criterion for a non-coordinate K4

There is a sharper statement behind the earlier correction.

For a nontrivial abelian group \(A\), the zero-sum Latin-square graph has a non-coordinate \(K_4\) **if and only if** \(A\) has a nonzero involution. Consequently, its largest non-coordinate clique has size three when \(A\) is 2-torsion-free, and size four when \(A\) has 2-torsion.

The forward implication follows from the common-neighbor dichotomy. Choose adjacent \(u,v\) in an \(x\)-line, with \(u.y\ne v.y\) and \(u.z\ne v.z\). In a non-coordinate \(K_4\), the other two vertices \(w,t\) must both be off this line: an off-line common neighbor cannot be adjacent to a third vertex on the \(x\)-line. The two off-line vertices must realize opposite patterns:
\[
w.y=u.y,\quad w.z=v.z,\qquad
t.y=v.y,\quad t.z=u.z,
\]
up to swapping \(w,t\). If they realized the same pattern, equality of two coordinates would force \(w=t\).

Since \(w,t\) are adjacent and their \(y,z\) coordinates differ, they must satisfy \(w.x=t.x\). Adding the four zero-sum equations for \(u,v,w,t\), and using \(u.x=v.x\) and \(w.x=t.x\), gives
\[
2u.x=2w.x.
\]
But \(w\) is off the \(x\)-line, so \(u.x-w.x\ne0\). Thus \(u.x-w.x\) is a nonzero element annihilated by 2.

Conversely, if \(0\ne t\in A\) and \(2t=0\), then
\[
(0,0,0),\ (0,t,t),\ (t,0,t),\ (t,t,0)
\]
is a non-coordinate \(K_4\). A non-coordinate triangle exists for every nontrivial \(A\), e.g.
\[
(0,0,0),\ (0,t,-t),\ (t,0,-t)
\]
for any \(t\ne0\).

Thus the claim “non-coordinate cliques have size at most three” is valid for odd-order finite abelian groups, but fails for every even-order finite abelian group. The universal bound four is sharp.
