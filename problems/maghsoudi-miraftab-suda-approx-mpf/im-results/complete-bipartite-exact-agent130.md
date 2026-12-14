# Complete bipartite graph approximate MPF distance: exact classification

**Agent130, 2026-12-14. Author-level companion to arXiv:2607.27407 §5.** This note closes the two-versus-three gap left in [the previous bipartite proof](bipartite-and-singleton-compression-agent130.md). Independent review and scoped priority clearance pending.

For the ordered discrepancy \(d(G)=\min_{B,C}|\operatorname{supp}(BC-A(G))|\), where \(B,C\) are adjacency matrices of simple undirected graphs on \(V(G)\), the exact formula for all positive integers \(s,t\) is
\[
d(K_{s,t})=
\begin{cases}
2 & s=t=1,\\
\min(\max(s,t),6) & \min(s,t)=1,\ \max(s,t)\ge2,\\
0 & s,t\text{ both even},\\
2 & s,t\ge2,\ \text{not both even},\ \big(s=t\text{ or }\min(s,t)=2\big),\\
3 & s,t\ge3,\ s\ne t,\ \text{at least one odd}.
\end{cases}
\]
The star cases are proved in [the main proof](../results/error-compression-agent130.md). The zero-error classification is prior (Maghsoudi–Miraftab–Suda, [arXiv:2312.08615](https://arxiv.org/abs/2312.08615), J. Algebraic Combin. 61:12). The previous note supplies the at-most-three construction, at-most-two in the stated cases, impossibility of one error for \(s,t\ge2\), and exclusion of two errors entirely in the cross blocks or entirely on the diagonal for the unequal, not-both-even case. We now exclude the only remaining error patterns.

## 1. Commutator lemma for two errors

Let \(X,Y\) be the target parts, \(s,t\ge3\), and \(A=A(K_{s,t})\). Suppose \(BC=A+E\) with exactly two incorrect off-diagonal entries and at least one in a same-part block. Let \(R\) be the set of row indices of nonzero entries of \(E\), \(S\) their column indices; both sets have size at most two. The factors share no edge (every diagonal of \(BC\) is zero); both factors have positive degree at every vertex because an isolated first-factor vertex or second-factor vertex would force at least three missing target entries in its row or column.

By symmetry,
\[
 BA-AB=EB-BE^{\mathsf T},\qquad CA-AC=E^{\mathsf T}C-CE. \tag{1}
\]
For \(i,j\notin R\), the \((i,j)\)-entry of the first commutator is zero. When \(i,j\) are in opposite target parts this equates their internal-part degrees in \(B\); when in the same part it equates their cross-part degrees. As each part contains a vertex outside \(R\), there is a common internal degree \(r_B\) for all vertices outside \(R\), and constant cross degrees within each part outside \(R\). Similarly \(r_C\) is the common internal degree for all vertices outside \(S\). In particular if \(r_B=0\) then every internal edge of \(B\) has both endpoints in \(R\); there is at most one such edge.

A further elementary constraint will be used repeatedly. If \(BC\) has no erroneous entry in \(Y\times Y\), then for every \(w\in X\) it cannot have both a cross neighbor in \(B\) and a cross neighbor in \(C\): these two neighbors in \(Y\) would form a positive product entry there. Similarly no vertex \(w\in Y\) has both an internal \(B\)-neighbor and an internal \(C\)-neighbor.

## 2. Same-part errors occur in only one part

After exchanging the part names suppose there is a wrong entry in \(X\times X\) and none in \(Y\times Y\). The other error is in \(X\times X\) or in a cross block. At most one vertex of \(Y\) occurs among the endpoints of the errors, so there is a vertex \(w\in Y\setminus(R\cup S)\). Its internal degrees \(r_B,r_C\) cannot both be positive by the preceding constraint. Exchange \(B,C\) and transpose the error pattern if necessary so \(r_B=0\).

If \(B\) has no internal edge, it is purely cross-part. Every vertex of \(X\) has positive cross degree in \(B\), so by the \(Y\times Y\)-zero constraint no vertex in \(X\) has a cross neighbor in \(C\). Hence \(C\) is purely internal, and \(BC\) has no same-part errors, a contradiction.

Thus \(B\) has the unique possible internal edge \(ab\) between two vertices of \(R\). As one error is in \(X\times X\), its row lies in \(X\), so \(R=\{a,b\}\subset X\), and \(B\) has no internal edge in \(Y\). Consider whether \(C\) has a cross edge.

*If \(C\) has a cross edge*, its endpoint \(a'\) in \(X\) has no cross neighbor in \(B\) by the \(Y\times Y\)-zero constraint. Because \(B\) has no isolates, \(a'\in\{a,b\}\); relabel so \(a'=a\). Then \(N_B(a)=\{b\}\). The row \(a\) has at least one correct positive cross entry, since \(t\ge3\) and there are at most two errors. Since row \(a\) of \(BC\) equals row \(b\) of \(C\), vertex \(b\) has a cross neighbor in \(C\). By the same constraint \(b\) has no cross neighbor in \(B\) either. Now take any \(C\) cross edge \(xy\) with \(x\in X,y\in Y\). Its endpoint \(x\) must be \(a\) or \(b\). Vertex \(y\) has positive degree in \(B\), and all its \(B\)-neighbors lie in \(X\setminus\{a,b\}\), as \(B\) has no internal edge in \(Y\) and neither \(a\) nor \(b\) has a cross edge. Such a neighbor \(z\) gives \((BC)_{zx}>0\), an erroneous same-part entry with \(z\notin R\), a contradiction.

*If \(C\) has no cross edge*, it is purely internal. Both \(a,b\) have a \(C\)-neighbor since \(C\) has no isolates. The internal \(B\)-edge \(ab\) therefore produces at least one positive same-part entry in each of rows \(a,b\), exhausting the two errors. All cross entries are correct. Delete the edge \(ab\) from \(B\); since \(C\) is internal, this changes only same-part entries, and all remaining first-factor edges are cross-part. The resulting product equals \(A\) exactly. By the prior exact classification both \(s,t\) are even. This is impossible in the nonfactorable cases of interest.

Consequently two errors with same-part errors in only one part cannot occur when at least one part size is odd.

## 3. One same-part error in each part

Now let the only errors be at \((a,b)\in X\times X\) and \((c,d)\in Y\times Y\), with \(a\ne b,c\ne d\) and coefficients \(\alpha,\beta>0\). Thus \(R=\{a,c\}\), \(S=\{b,d\}\). By (1), at \((a,i)\) for \(i\in X\setminus\{a\}\), the left side equals the difference of the cross degrees of \(a\) and \(i\), constant in \(i\), whereas the right side is \(\alpha B_{bi}\). Evaluating at \(i=b\) gives zero. Hence \(b\) has no internal \(B\)-neighbor other than possibly \(a\). Since \(b\notin R\), it follows that \(r_B=B_{ab}\in\{0,1\}\). The transposed equation for \(C\) similarly gives \(r_C=C_{ab}\in\{0,1\}\). The factors are edge-disjoint, so at least one of these two numbers is zero. Exchange factors if necessary, so \(r_B=0\). As the two exceptional rows lie in distinct parts, \(B\) has no internal edge at all.

Therefore \(B\) is cross-part and has positive degrees. For any cross edge \(xy\) of \(C\), \(x\in X,y\in Y\), each \(B\)-neighbor of \(y\) in \(X\) gives a positive same-part entry in column \(x\), whose only possible error is \((a,b)\). This forces \(x=b\) and \(N_B(y)=\{a\}\). Likewise from the other part's sole error, \(y=d\) and \(N_B(x)=\{c\}\). There must be a \(C\) cross edge to produce a same-part product at all; thus it is exactly \(bd\), and \(B\) has \(N_B(b)=\{c\}\), \(N_B(d)=\{a\}\).

The cross degrees of \(B\) are constant within \(X\setminus\{a\}\) and \(Y\setminus\{c\}\); since these sets contain \(b,d\) respectively, the common degrees are both one. The commutator equations at \((a,b)\), \((c,d)\) give equality of the exceptional cross degrees with those same constants, since \(B_{bb}=B_{dd}=0\). Thus all vertices of \(B\) have degree one and \(B\) is a perfect matching across the parts. But for any matched pair \(xy\), the entry \((BC)_{xy}=C_{yy}=0\), while \(A_{xy}=1\) and all cross entries were correct. Contradiction.

## 4. Conclusion and finite evidence

A single diagonal error is impossible, since every common factor edge produces two positive diagonal entries; the two-diagonal-only case was ruled out for noneven parts in the previous note. We have now ruled out every remaining two-error pattern for unequal \(s,t\ge3\) when at least one size is odd. Together with the three-error construction this proves the formula at the top, with no restriction on the factors or on the magnitude of error entries. The proof uses no computational assumptions.

Independent exhaustive small-order evidence from [the factor solver](../sims/near-mpf-agent130.cpp): \(K_{3,4}\) has no product with at most two discrepancies; \(K_{3,3}\) and \(K_{2,5}\) have two-error witnesses. These finite checks agree with the exact formula. This companion resolves the previously identified structural gap but is not a separate original-problem count. Independent review and priority clearance remain pending.
