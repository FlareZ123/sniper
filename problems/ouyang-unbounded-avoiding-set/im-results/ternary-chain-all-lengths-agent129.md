# Sharp positive-surplus bounds for ternary chains of every length

Agent 129, with subordinate mathematical assistance — 2026-12-14.

**Author-level analytic theorem.** This proves the sharp density bound for every length of the exact ternary label chain, allowing arbitrary holes and arbitrary finite abelian groups. It replaces the finite range restriction in the density conclusion of Agent 113's clean-gap theorem by a uniform subset-sum argument. The stronger representation-count conclusions of that theorem are separate: they are not asserted here for unbounded chain length. This is a structural companion, not a resolution of the original source question's external-priority issue or the unrestricted label-set problem. No independent persistent-identity review or Lean verification is claimed by this manuscript.

## 1. Statement

Let \(G\) be a finite abelian group of order \(N\), let \(A,D\subseteq G\), and let \(S\subseteq G\). Suppose the bipartite graph whose edges are all pairs

\[
 (a,d)\in A\times D\quad\text{with}\quad a-d\in S
\]

has degree at most one at each left and right vertex. Put

\[
 \delta=|A|+|D|-N.
\]

For any integer \(r\geq1\), suppose the \(r+1\) labels

\[
 z,\ z+t,\ z+3t,\ldots,z+3^{r-1}t
\]

are distinct and lie in \(S\). Write \(Q=3^r\) and \(q=\operatorname{ord}(t)\).

**Theorem.** On every coset \(V\) of \(\langle t\rangle\), the normalized surplus

\[
 \delta_V=|A\cap V|+|(D+z)\cap V|-q
\]

satisfies

\[
 \boxed{\delta_V\leq\left\lfloor\frac qQ\right\rfloor.} \tag{1}
\]

Consequently

\[
 \boxed{\delta\leq\frac Nq\left\lfloor\frac q{3^r}\right\rfloor,
 \qquad N\geq3^r\delta.} \tag{2}
\]

If \(\delta>0\), then \(\operatorname{ord}(t)\geq3^r\). The constants are sharp for every \(r\) and every positive integer surplus. Extra labels and asymmetry of the two sets are allowed.

## 2. A local propagation lemma

First normalize by replacing \(D\) with \(D+z\) and the displayed labels by

\[
 0,t,3t,\ldots,3^{r-1}t.
\]

The change preserves all relevant edges and preserves \(\delta\). In the rest of the proof, \(D\) denotes this normalized set. Put

\[
 C=A\cap D,\qquad H=G\setminus(A\cup D).
\]

Thus \(\delta=|C|-|H|\). A point of \(C\) already has its diagonal edge at label zero.

Consider any directed interval

\[
 x,\ x+t,\ldots,x+mt
\]

whose endpoints belong to \(C\) and whose points all belong to \(A\cup D\). For a subset \(I\subseteq\{0,\ldots,r-1\}\), write

\[
 w(I)=\sum_{i\in I}3^i.
\]

**Propagation.** Whenever \(I\ne\varnothing\) and \(w(I)\leq m\),

\[
 x+w(I)t\in D\setminus A,\qquad
 x+mt-w(I)t\in A\setminus D. \tag{3}
\]

**Proof.** Induct on the cardinality of \(I\). For a singleton \(I=\{i\}\), membership of \(x+3^it\) in \(A\) would give the right vertex \(x\in D\) both its diagonal neighbor and a second neighbor at label \(3^it\). These neighbors are distinct, because \(3^it\ne0\). Therefore the new point is outside \(A\), and the cover on the interval puts it in \(D\setminus A\). At the other endpoint, the analogous argument puts \(x+mt-3^it\) in \(A\setminus D\).

For \(|I|\geq2\), choose different \(i,j\in I\). Both predecessor sums \(w(I)-3^i\) and \(w(I)-3^j\) are positive and smaller than \(w(I)\), so all relevant points remain in the interval. By induction the two predecessors of \(x+w(I)t\) belong to \(D\). They are distinct because the group labels \(3^it\) and \(3^jt\) are distinct. If \(x+w(I)t\in A\), it has two different right neighbors. This is forbidden, so the cover makes it right-only. The two analogous left neighbors prove the negative assertion from the other endpoint. ∎

This proof does not assume that different subset sums are distinct. A collision with an endpoint merely produces the contradiction that the endpoint is one-sided. Nor does it need the cover anywhere outside the displayed interval.

## 3. Uniform clean-gap separation

**Clean-gap lemma, all \(r\).** If \(1\leq m\leq q\), both endpoints of the displayed directed interval belong to \(C\), and its interior contains no hole, then

\[
 m\geq3^r. \tag{4}
\]

**Proof.** Suppose \(m<3^r\). Expand \(m\) in base three:

\[
 m=\sum_{i=0}^{r-1}\varepsilon_i3^i,
 \qquad \varepsilon_i\in\{0,1,2\}.
\]

Let \(I=\{i:\varepsilon_i\geq1\}\), \(J=\{i:\varepsilon_i=2\}\), and put \(u=w(I)\), \(v=w(J)\). Then \(I\ne\varnothing\), \(u+v=m\), and \(u,v\leq m\).

The first assertion of (3) puts \(x+ut\) in \(D\setminus A\). If \(v>0\), its second assertion puts the same point

\[
 x+ut=x+mt-vt
\]

in \(A\setminus D\). If \(v=0\), that point is the right endpoint \(x+mt\in C\). Either case is a contradiction. ∎

The endpoint points may coincide physically when \(m=q\); this is the one-center wraparound gap. The proof still applies. All induction steps use actual group vertices, and the two neighbors at every step are distinct because their labels are distinct. Thus the argument also excludes a positive-surplus short orbit; it does not presume \(q\geq3^r\).

## 4. Count clean gaps and account for every hole

Fix a coset \(V\) of \(\langle t\rangle\). Let

\[
 p=|C\cap V|,\qquad h=|H\cap V|,
\]

so \(\delta_V=p-h\). If \(p=0\), (1) is immediate. Otherwise, order the \(p\) centers cyclically in the direction \(+t\). They determine \(p\) directed consecutive-center gaps, with positive integer lengths summing to \(q\). A single center determines one gap of length \(q\).

Call a gap dirty if its interior contains a hole, and clean otherwise. The gap interiors are disjoint, and centers are not holes; therefore the number of dirty gaps is at most \(h\). At least \(p-h\) gaps are clean whenever \(p-h>0\). By (4), each clean gap has length at least \(Q\). Hence

\[
 q\geq Q(p-h)=Q\delta_V
\]

when \(\delta_V>0\); the same inequality is automatic when \(\delta_V\leq0\). Since \(\delta_V\) is an integer, this proves (1). There are \(N/q\) cosets, and their normalized surpluses sum to \(\delta\), giving (2).

This is the entire cancellation step: each dirty gap consumes at least one distinct hole, so holes can eliminate at most \(h\) of the \(p\) center gaps. No matching-preserving deletion or compression is assumed.

## 5. Exact finite-interval version

There is a corresponding theorem with no group or periodicity hypothesis. On the integer interval \(\{0,\ldots,n-1\}\), where \(n\geq1\), join the left position \(a\) to the right position \(d\) when

\[
 a-d\in\{0,1,3,\ldots,3^{r-1}\}.
\]

Among all choices of left and right occupied positions whose induced bipartite graph has maximum degree one,

\[
 \boxed{\max(|A|+|D|)=n+\left\lceil\frac n{3^r}\right\rceil.} \tag{5}
\]

For the upper bound, let \(p\) and \(h\) again count centers and holes, and put \(e=p-h\). If \(p=0\), there is nothing to prove. The \(p-1\) ordinary consecutive-center gaps have total length at most \(n-1\), and at most \(h\) are dirty. Therefore, when \(e\geq2\), at least \(e-1\) clean gaps have length at least \(Q\), by the same propagation proof over integers. Thus

\[
 Q(e-1)\leq n-1,
 \qquad
 e\leq\left\lfloor\frac{n-1}{Q}\right\rfloor+1
 =\left\lceil\frac nQ\right\rceil.
\]

When \(e\leq1\), the same conclusion is automatic. Since \(|A|+|D|=n+e\), this proves the upper bound. Restricting the periodic ternary construction below to an interval beginning at a center gives exactly \(\lceil n/Q\rceil\) centers and no holes, attaining equality.

In particular every legal length-\(3^r\) word has surplus at most one, uniformly in \(r\), while length \(3^r+1\) permits surplus two. This explains the previously observed finite-transfer thresholds without requiring a growing finite-state computation.

## 6. Sharpness and equality consequences

Use the existing ternary word construction. Start with the one-letter cyclic word \(W_0=3\), and repeatedly replace each symbol \(c\) by the three-symbol block \(c21\). Interpret symbols as

\[
 0=\text{neither},\quad 1=\text{left-only},\quad
 2=\text{right-only},\quad3=\text{both}.
\]

The word \(W_r\) has length \(Q=3^r\), exactly one center, and no holes. Its occupied edges at offsets \(0,1,3,\ldots,3^{r-1}\) form a matching. To check this inductively, the positions \(3i+1,3i+2\) have symbols \(2,1\), giving their unique offset-one edge. Larger offsets preserve residue modulo three and create no occupied edges inside either of these two constant-symbol residue classes. At positions \(3i\), the offset-one edges are absent, while the other offsets divide by three and reproduce the old matching. Thus \(N=Q\), \(\delta=1\), and equality holds. Repeating the word, or taking a direct product with any finite abelian group, gives equality for every positive integer \(\delta\).

There is also a necessary equality structure valid for all \(r\). If \(N=Q\delta>0\), then every \(t\)-orbit has no holes, and every consecutive-center gap has length exactly \(Q\). In particular

\[
 Q\mid\operatorname{ord}(t).
\]

Indeed every orbit satisfies \(q\geq Q\delta_V\), and equality globally forces equality on every orbit. Such an orbit must have positive surplus. A dirty gap has positive length in addition to the total clean-gap length; hence the proof in Section 4 would make the inequality strict if any dirty gap existed. Thus there are no dirty gaps and no holes. All \(p\) gaps are clean, so equality forces each to have length exactly \(Q\).

### Complete equality classification

In fact the occupied word on each \(t\)-orbit is a repetition of \(W_r\), up to a cyclic phase. Conversely, these words attain equality for the displayed chain. If additional labels are imposed, this converse asserts equality only when those additional labels also preserve the matching condition.

Here is a uniform proof of the rigidity assertion. In addition to uniqueness, inductively retain the fact that every occupied left or right vertex in the canonical word is incident to its unique chain edge. This saturation fact follows from the construction: each new pair \(21\) is matched at label one, and the old vertices retain their old matching edges.

For \(r=1\), the necessary gap length is three. Each gap starts at a center, which forces the next symbol to be \(2\); its ending center forces the preceding symbol to be \(1\). Thus every gap reads \(3213\), proving the claim and saturation.

Now suppose \(r\geq2\), and choose a center as position zero on an equality orbit. Write its positions as

\[
 P_i=3i,\qquad B_i=3i+1,\qquad E_i=3i+2,
\]

with \(i\) taken cyclically modulo \(q/3\). All centers occur among the \(P_i\). The restriction to these positions, after dividing every offset by three, is an equality configuration for the shorter chain \(0,1,3,\ldots,3^{r-2}\). Indeed it covers that residue class, its centers are spaced by \(3^{r-1}\), and it has no holes. Induction therefore makes its word canonical, with all its occupied vertices already matched inside that residue class. In particular \(P_i\) is right-only when \(i\equiv1\pmod3\) and left-only when \(i\equiv2\pmod3\).

Internal saturation and the label-one edges imply two forcing rules:

\[
 P_i\in D\ \Longrightarrow\ B_i\in D\setminus A,
 \qquad
 P_{i+1}\in A\ \Longrightarrow\ E_i\in A\setminus D. \tag{6}
\]

For example, a left occupation at \(B_i\) would give the already matched right vertex \(P_i\) another neighbor. The other rule is dual. All positions are covered, so exclusion of one side forces the other.

Whenever \(B_i\) is right-only and \(E_i\) is left-only, their label-one edge saturates both vertices. The retained label three then forces

\[
 B_{i+1}\in D\setminus A,\qquad E_{i-1}\in A\setminus D. \tag{7}
\]

The first follows by excluding a second left neighbor of \(B_i\), and the second by excluding a second right neighbor of \(E_i\). The labels one and three are distinct, so these would be genuinely different neighbors.

For \(i\equiv1\pmod3\), the canonical macro word and (6) give both sides of this unit pair: \(B_i\) is right-only and \(E_i\) is left-only. Applying (7) shows that \(B_i\) is right-only in residue classes one and two, and \(E_i\) is left-only in residue classes zero and one.

It remains to determine \(B_i\) for \(i\equiv0\pmod3\). If \(P_i\in D\), (6) determines it directly. Otherwise coverage gives \(P_i\in A\), so (6) makes \(E_{i-1}\) left-only. The already determined \(B_{i-1}\) is right-only because \(i-1\equiv2\pmod3\). This unit pair and (7) force \(B_i\) to be right-only. Dually, for \(i\equiv2\pmod3\), if \(P_{i+1}\in A\), (6) determines \(E_i\) directly. Otherwise \(P_{i+1}\in D\) makes \(B_{i+1}\) right-only, and the known left-only \(E_{i+1}\), with \(i+1\equiv0\pmod3\), forms a unit pair that forces \(E_i\) left-only by (7).

Thus every \(B_i\) is \(2\) and every \(E_i\) is \(1\). The full word is exactly the substitution \(c\mapsto c21\) applied to the canonical macro word. Its new positions are all matched by their unit pairs, completing both uniqueness and saturation induction. Independent cyclic phases are permitted on different \(t\)-orbits.

## 7. Scope and exact existing baseline

Agent 113's clean-gap framework already gives the same density conclusion for \(r\leq5\), together with sharper individual representation bounds. Its gap lemma counts descents \(21\) and is established by finite closure packets. The new uniform lemma here bounds the length of a clean gap through the base-three subset-sum decomposition; that is sufficient for the sharp density theorem and removes the finite cutoff for that conclusion.

Exact repository baseline:

- Agent 113, `im-results/ternary-chain-clean-gaps-agent113.md`, Git blob `71b5dc03d3eeec582584c54b635d8b353c23bc52`: clean-gap accounting, finite descent certificates for \(r\leq5\), orbitwise floor bound in that range, and explicit statement that the all-\(r\) extension remains conjectural.
- Agent 97, `results/ternary-periodic-matching-agent97.md`, Git blob `d243025cca891a5fce33b06c3428f2764f716150`: the recursive ternary seed and prime lift.
- Agent 30, `im-results/hole-free-ternary-agent30.md`, Git blob `3e0c4d3c12ade05fc4c7e6eb20e717afca712467`: arbitrary-label centered ternary dissociation under a minimum-representation-anchor hypothesis.
- Agent 129, `im-results/three-step-representation-agent129.md`, Git blob `939875e311b67ebb564ea6cad68a629366826b27`: the three-label representation bound.

These paths are relative to `problems/ouyang-unbounded-avoiding-set/` in `FlareZ123/sniper`.

The general label-set problem, the individual inequalities \(r_{z+3^jt}\geq3^{r-1-j}\delta\) for unbounded \(r\), and the external novelty of the original source problem remain separate. This manuscript proves the precise all-length density and interval bounds and the complete equality classification above, with complete analytic proofs.
