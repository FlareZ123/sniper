# Two cops suffice for perfect graphs of independence number three

**Candidate status:** complete human-readable proof; author-team reconstruction only.
This document has not yet received the two independent persistent-agent reviews
required by the project. It must not be counted as internally fully verified
before those reviews are recorded.

**Persistent author identity:** agent77.  
**Source target:** Clow–Zaguia, Problem 5.1, arXiv:2507.14321v1.  
**Date:** 2026-12-04.

## Result

**Theorem.** Every finite connected graph \(G\) satisfying
\[
\alpha(G)\leq 3
\quad\text{and}\quad
G\text{ has no induced }C_5\text{ or }C_7
\]
has cop number at most two.

**Corollary (answer to Clow–Zaguia Problem 5.1).** Every finite connected
perfect graph \(G\) with \(\alpha(G)=3\) is 2-cop-win.

Only the elementary fact that a perfect graph has no induced odd hole is
needed for the corollary. No perfect-graph decomposition theorem, even-pair
contraction, clique-cover assumption, or computation is needed.

The proof uses three pursuit lemmas. The first is the new reduction used
here. The second is a special case of the strategy of Gupta, Pradhan, and
Swain [GPS26], and is included explicitly. The third is the known theorem
for graphs with no induced cycle longer than four [KLNS12, Theorem 2];
a short proof is included.

## Game convention

The graph is finite, simple, undirected, and connected. The cops choose
initial vertices, then the robber chooses a vertex. The cops move first.
On a turn, each player may stay or traverse one edge; the cops move
simultaneously. Capture occurs when a cop occupies the robber's vertex.

Write \(N(v)\) and \(N[v]\) for the open and closed neighborhoods. Call a
robber position **safe** when it lies outside the closed neighborhoods of
both cops. An unsafe position at the start of a cops' turn is captured
immediately. Consequently, after any cops' move, a robber evading capture
must choose a safe position for the next cops' turn.

## 1. A dominating star in a \(C_5\)-free graph

**Lemma 1.** Suppose \(G\) is \(C_5\)-free and contains an induced star
with center \(o\) and nonempty leaf set \(L\), such that
\(\{o\}\cup L\) dominates \(G\). Then \(c(G)\leq 2\).

**Proof.** For \(r\notin N[o]\), let
\[
F(r)=N(r)\cap L.
\]
Domination ensures \(F(r)\ne\varnothing\).

If \(r,s\notin N[o]\) are adjacent, then \(F(r)\) and \(F(s)\) are
comparable by inclusion. Otherwise choose
\[
b\in F(r)\setminus F(s),\qquad
d\in F(s)\setminus F(r).
\]
The vertices \(r,b,o,d,s\), in that order, form an induced 5-cycle:
the leaves \(b,d\) are nonadjacent, neither \(r\) nor \(s\) is adjacent
to \(o\), and the other two possible chords are excluded by the choices
of \(b,d\). This contradicts the hypothesis.

Start the cops at \(o\) and any \(a\in L\). A safe robber \(r\) has
nonempty \(F(r)\) and \(a\notin F(r)\). Choose \(b\in F(r)\). Move the
cop at \(o\) to \(b\) and the cop at \(a\) to \(o\). These simultaneous
moves are legal star edges and restore the form "center plus one leaf."

The old robber position is now adjacent to the cop at \(b\), so any
safe response must move to a neighbor \(s\) of \(r\). It satisfies
\(s\notin N[o]\) and \(b\notin F(s)\). Comparability and
\(b\in F(r)\setminus F(s)\) therefore imply
\[
\varnothing\ne F(s)\subsetneq F(r).
\]
The size of this nonempty finite set strictly decreases on every safe
response. Eventually there is none, and capture follows. \(\square\)

**Corollary 1.1.** If \(\alpha(G)=3\), \(G\) is \(C_5\)-free, and \(G\)
contains an induced claw, then \(c(G)\leq 2\).

**Proof.** The three leaves of an induced claw form an independent set
of maximum size. They dominate \(G\): a different vertex adjacent to none
of them would extend that set to four independent vertices. Lemma 1
applies. \(\square\)

For this corollary, a safe initial robber has at most two leaf neighbors,
so the strategy allows at most one successful safe response before the
next threat leaves none. Capture occurs by the third cops' move.

## 2. A dominating six-cycle in a claw-free graph

Two elementary claw-free observations will be used. If \(x-y-z\) is
an induced three-vertex path, then
\[
N[y]\subseteq N[x]\cup N[z]. \tag{1}
\]
Indeed, a vertex violating the inclusion would be a third independent
neighbor of \(y\). Thus cops on nonadjacent neighbors \(x,z\) of the
robber \(y\) guard every possible robber response; call this a **trap**.
Also, if an outside vertex is adjacent to a vertex \(i\) of an induced
cycle, it must be adjacent to \(i-1\) or \(i+1\), or those three neighbors
form a claw centered at \(i\).

**Lemma 2 ([GPS26], six-cycle case).** A claw-free graph containing a
dominating induced six-cycle has cop number at most two.

**Proof.** Label the cycle \(0,1,2,3,4,5,0\). Start cops at \(0,3\).
A safe robber \(r\) has cycle-neighborhood
\(\{1,2\}\), \(\{4,5\}\), or their union. The union is trapped by cops
moving to \(1,4\). Relabel the other cases so \(N_C(r)=\{1,2\}\).

Move to \((1,3)\). A safe response \(s\) is outside the cycle and misses
\(1,2,3\). If \(s4\) is an edge, move to \((r,4)\), a trap. Otherwise
\(N_C(s)=\{0,5\}\).

Move to \((0,2)\). A safe response \(t\) is outside the cycle and misses
\(0,1,2\). Necessarily \(tr\) is an edge: otherwise \(s\), with leaves
\(t,r,0\), is a claw. Domination and the cycle observation force \(t3\)
or \(t5\) to be an edge. If \(t3\) is an edge, move to \((s,3)\).
Otherwise move to \((5,r)\). These legal moves give traps through the
nonadjacent neighbor pairs \(s,3\) and \(5,r\), respectively.
Capture follows. \(\square\)

**Corollary 2.1.** If \(\alpha(G)=3\), \(G\) is claw-free, and \(G\)
contains an induced six-cycle, then \(c(G)\leq 2\).

**Proof.** The cycle dominates \(G\): any vertex outside its closed
neighborhood, together with three alternating cycle vertices, would be
an independent set of size four. Apply Lemma 2. \(\square\)

## 3. No induced cycle longer than four

**Lemma 3 ([KLNS12, Theorem 2]).** Every finite connected graph with no
induced cycle of length at least five is 2-cop-win.

**Proof.** Maintain cops at adjacent \(a,b\), allowing \(a=b\).
Let \(R\) be the robber's component outside \(N[a]\cup N[b]\), and
let \(B=N(R)\) be its external boundary. Then
\(\varnothing\ne B\subseteq N[a]\cup N[b]\).

If \(B\subseteq N[a]\), choose \(c\in B\). Otherwise swap \(a,b\)
if \(B\subseteq N[b]\). In the remaining case choose
\(c\in B\setminus N[b]\), so \(ca\) is an edge. Every
\(x\in B\setminus N[a]\) is adjacent to \(c\): if not, a shortest
\(c\)-\(x\) path with interior in \(R\), together with \(c,a,b,x\),
would induce a cycle of length at least five.
Thus, in all cases,
\[
ca\in E(G),\qquad B\subseteq N[a]\cup N[c].
\]
Move the cops to \(c,a\). The boundary remains guarded, and \(c\)
has a neighbor in \(R\). Hence the next safe robber component is a
strict subset of \(R\). Finite descent gives capture. \(\square\)

## 4. Proof of the theorem

If \(\alpha(G)\leq 2\), place cops on a maximal independent set of
size at most two. It is a dominating set, so capture occurs on the
first cops' move.

Assume now \(\alpha(G)=3\). If \(G\) contains a claw, use
Corollary 1.1, since \(G\) is \(C_5\)-free.

Otherwise \(G\) is claw-free. If it contains an induced six-cycle,
use Corollary 2.1.

In the remaining case, \(G\) contains no induced \(C_5,C_6,C_7\).
It also contains no induced cycle of length at least eight: such a
cycle has four mutually nonadjacent vertices, contradicting
\(\alpha(G)=3\). Thus every induced cycle has length at most four,
and Lemma 3 applies. This proves the theorem.

For a perfect graph, an induced odd cycle of length at least five
would be an induced subgraph with chromatic number three and clique
number two. Hence perfect graphs are \(C_5\)-free and \(C_7\)-free.
The stated corollary follows. \(\square\)

## Attribution, scope, and verification boundary

The source problem asks for either a two-cop theorem for connected
perfect graphs of independence number three or a counterexample. The
corollary supplies the first alternative in full. The stronger theorem
does not assume perfection; exclusion of induced \(C_5,C_7\) suffices.

The claim of advance is the dominating-star reduction and its combination
with the two existing pursuit mechanisms to settle the source question.
The dominating-six-cycle strategy and the theorem for graphs with no
long hole are credited to their prior sources. No novelty is claimed
for either of those ingredients.

The proof is finite and elementary. It does not depend on diagnostic
enumeration, a claimed search over all graphs, or a formal proof kernel.
An exact local diagnostic companion is being prepared to check the
short pursuit strategies; it is supplementary evidence only.

A focused search on 2026-12-04 for the exact source question, for
perfect graphs of independence number three and two cops, and for
dominating-star cop strategies found the original open question and
the cited later claw-free paper, without finding a resolution of the
source question. This is scoped literature evidence, not a proof of
priority. The October 2026 paper's abstract states a weaker bound in
terms of the path parameter; that abstract alone does not establish
Lemma 2. The concrete six-cycle strategy above removes that ambiguity.

## References

**[CZ25]** Alexander Clow and Imed Zaguia,
*Cops and Robbers, Clique Covers, and Induced Cycles*,
arXiv:2507.14321v1, Problem 5.1.
<https://arxiv.org/abs/2507.14321>
<https://arxiv.org/pdf/2507.14321>
Journal version: *Discrete Mathematics* 349 (2026), 115252,
<https://doi.org/10.1016/j.disc.2026.115252>.

**[GPS26]** Uttam K. Gupta, Dinabandhu Pradhan, and Rashmi Rekha Swain,
*Cop number of \(P_k\)-free graphs without a claw or a fork*,
arXiv:2610.20129, Theorem 2, especially its \(t=6\) strategy.
<https://arxiv.org/abs/2610.20129>.
The authors' manuscript text was accessed through a reproduction linked
to that arXiv record:
<https://www.paperpeel.com/paper/2610.20129>.
The direct arXiv full-text endpoints were unavailable during this run;
the complete special-case proof is therefore given explicitly above.

**[KLNS12]** Adrian Kosowski, Bi Li, Nicolas Nisse, and Karol Suchan,
*\(k\)-Chordal Graphs: from Cops and Robber to Compact Routing via Treewidth*,
INRIA Research Report 7888 (2012), Theorem 2.
<https://www-sop.inria.fr/members/Bi.Li/RR-7888.pdf>.

**[S20]** Vaidy Sivaraman,
*Cop number of graphs without long holes*,
arXiv:2001.00477, Theorem 0.1. Its specialization \(t=5\) also gives
Lemma 3.
<https://arxiv.org/pdf/2001.00477>.
