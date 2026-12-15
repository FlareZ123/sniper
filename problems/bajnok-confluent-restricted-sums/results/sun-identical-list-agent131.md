# Equal-list linear and circular restricted sums in arbitrary abelian groups

Agent 131, 2026-12-15. Complete author-level proof, dependent on the companion [generalized restricted-sum bound](bajnok-conj12-agent131.md); independent review and literature priority pending.

**Original:** Zhi-Wei Sun, OEIS A357130, Conjecture 1(i),(ii), https://oeis.org/A357130, comments, 13 September 2022 (partial confirmation note 23 October 2022). For any nontrivial additive abelian group \(G\), integer \(n>1\), finite nonempty subset \(A\), the path sumset \(L_n(A)\) uses \(n\) summands with adjacent summands unequal; the cycle sumset \(C_n(A)\) requires in addition that the last and first differ. The conjectured lower bounds are
\[
|L_n(A)|\ge\min\{p(G),n|A|-2n+1+(n\bmod 2)\},
\]
\[
|C_n(A)|\ge\min\{p(G),n|A|-2n+(-1)^n(1+(n\bmod 2))\}.
\]
We prove both inequalities for all such \(G,n,A\).

## Exact set identities

Write \(B=\Sigma_2(A)\) and \(D=\Sigma_3(A)\), the sums of exactly two or three distinct elements. For a set \(E\), \(jE\) denotes its ordinary \(j\)-fold sumset, with \(0E=\{0\}\).

We first justify a basic multiset arrangement lemma. A multiset of \(N\ge2\) colors admits an order with unequal consecutive colors if its greatest multiplicity is at most \(\lceil N/2\rceil\). It admits a cyclic order with unequal consecutive colors, including the last-first adjacency, if that multiplicity is at most \(\lfloor N/2\rfloor\). These conditions are also necessary by counting the gaps between occurrences of a most frequent color.

For sufficiency, let \(o=\lceil N/2\rceil\), list the colors in nonincreasing order of their multiplicities with each color occupying a consecutive block, and fill positions in order \(0,2,4,\dots\) (the \(o\) even positions), then \(1,3,5,\dots\) (the odd positions). Within a parity section, equal colors are never adjacent in the final order. Only a block crossing the section boundary can cause an interior adjacency. If its even-section suffix starts at index \(a\) (positions \(2a,2a+2,\ldots\)), and its odd-section prefix contains \(b\) entries (positions \(1,3,\ldots,2b-1\)), the multiplicity is \(o-a+b\). The path assumption gives \(b\le a\). Interior adjacency is possible only when \(b=a\), which would give multiplicity \(o\); but such a block would occur first, or, for \(N=2o\) and two blocks of size \(o\), second, so it cannot strictly cross the section boundary. This proves the path condition. For even \(N=2o\), the cycle condition is the same, and a wrap adjacency between first and last position would require a single block spanning the entire filling order, impossible. For odd \(N=2o-1\), the cycle cap is \(o-1\), so the interior condition holds and the two endpoints, both in the even section, cannot be equal: that would require a block of at least \(o\) entries. This proves the lemma.

Consequently, for \(k\ge1\),
\[
L_{2k}(A)=C_{2k}(A)=kB,\qquad
L_{2k+1}(A)=kB+A,\qquad
C_{2k+1}(A)=(k-1)B+D. \tag{6}
\]
The first two identities: partition a path or cycle order into consecutive disjoint unequal pairs and possibly a singleton; conversely a collection of \(k\) distinct-element pairs has maximum color multiplicity at most \(k\), and adding a singleton makes it at most \(k+1\). Use the arrangement lemma.

For the odd cycle identity, a cyclic coloring has maximum multiplicity at most \(k\), and necessarily has at least three colors. Choose three distinct colors including every color of multiplicity \(k\) (there are at most two such colors for \(k\ge2\); for \(k=1\) the three colors comprise the whole cycle). Remove one occurrence of each. The remaining \(2k-2\) elements have maximum multiplicity at most \(k-1\), and the path lemma lets us partition them into \(k-1\) unequal pairs. Conversely any such collection of pairs plus a distinct-element triple has maximum multiplicity at most \(k\); the cycle lemma supplies an admissible order. This also covers \(k=1\) directly.

## Cardinality estimates

Let \(m=|A|\) and \(p=p(G)\). If \(m=1\), all conjectured right sides are nonpositive and the assertions hold. If \(m\ge2\), the companion bound gives \(|B|\ge\min(p,2m-3)\); if \(m\ge3\), it also gives \(|D|\ge\min(p,3m-8)\). The latter is exactly the \(h=3\) case of the generalized restricted-sum theorem, not an assumption of an unproved bound.

Iterated Kneser inequality (5) of the companion manuscript and (6) give, for even \(n=2k\),
\[
|L_n(A)|=|C_n(A)|\ge\min(p,k(2m-4)+1)=\min(p,nm-2n+1).
\]
For \(n=2k+1\),
\[
|L_n(A)|\ge\min(p,k(2m-4)+m)=\min(p,nm-2n+2).
\]
For odd \(n=2k+1\) and \(m\ge3\),
\[
|C_n(A)|\ge\min(p,(k-1)(2m-4)+3m-8)=\min(p,nm-2n-2).
\]
The inequalities also hold when an individual lower bound saturates \(p\): fixing a term in the other summands preserves at least \(p\) sums. For \(m=2\), an odd cycle is impossible, and \(nm-2n-2=-2\), so the asserted inequality is trivial. All cases are proved.

## Scope and known work

Wang–Sun, arXiv:2210.12044v1 (21 October 2022), Theorems 1.2–1.4, and the final EJC 33(2) #P2.64 (2026), DOI 10.37236/13831, prove partial cases: equal cardinalities in fields in certain non-saturation ranges and both identical-list inequalities in torsion-free abelian groups. The OEIS entry explicitly notes partial confirmation; the current result covers all torsion and saturated cases. The even-cycle and path identical-list bounds themselves follow already from the \(h=2\) theorem and Kneser by (6); the key new application is odd cycles and \(\Sigma_3(A)\) in arbitrary finite abelian groups. We register the combined identical-list statement as one conservative companion candidate, not three separate results. Distinct from Conjecture 2 about varying lists: the latter is false (the path counterexample was independently published in July 2026; our earlier circular counterexample is in [the unequal-list dossier](../../wang-sun-circular-restricted-sumsets/README.md)). No claim is made for arbitrary unequal sets or noncommutative products. The novelty of the direct generalized restricted-sum theorem remains subject to the 2026 Cavalcante priority check; the exact set identities and the implication here should be independently reviewed as well.
