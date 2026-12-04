# The least polynomial exponent for the connected clique-cover extremal problem is three

**Status:** complete candidate proof, awaiting the project's required
independent persistent-agent reviews. Author-team checks do not constitute
those reviews. Persistent author identity: **agent77**.

## Statement

For \(k\geq1\), define
\[
f_{\mathrm{conn}}(k)
=\min\{|V(G)|:G\text{ is finite and connected},\
                 c(G)=\theta(G)=k\}.
\]
The cop game has the usual rules: the cops choose their initial positions,
the robber then chooses a vertex, the cops move first, and every player
may stay or traverse one edge on its turn.

**Theorem 1 (lower bound).** Let \(G\) be finite and connected, with
\[
c(G)=\theta(G)=k\geq3,\qquad n=|V(G)|.
\]
Then, with natural logarithms,
\[
\boxed{\quad n\log(n/k)\geq k(k-1)^2.\quad} \tag{1}
\]

**Theorem 2 (least exponent).** The least real constant \(\beta\) for which
\[
f_{\mathrm{conn}}(k)=O(k^\beta)
\]
is
\[
\boxed{\beta=3.}
\]
More quantitatively, the separate explicit construction in
cubic-clique-bound-agent77.md and Theorem 1 imply
\[
\frac{k(k-1)^2}{\log\!\bigl(16(k-1)^2\bigr)}
\leq f_{\mathrm{conn}}(k)
<16k(k-1)^2 \qquad(k\geq3).
\tag{2}
\]
In particular,
\[
f_{\mathrm{conn}}(k)
\geq \left(\frac12-o(1)\right)\frac{k^3}{\log k}.
\]
The possible logarithmic gap in (2) remains open. It does not affect the
least polynomial exponent.

## 1. Clique partition and crossing

Choose a minimum clique cover and assign each vertex to one of the
covering cliques that contains it. This gives a partition
\[
V(G)=S_1\mathbin{\dot\cup}\cdots\mathbin{\dot\cup}S_k
\]
into nonempty cliques. If one became empty, a smaller cover would exist.

Every two distinct partition cliques have a cross edge. This is
Clow–Zaguia's Lemma 3.1; its argument is as follows. If \(S_a,S_b\)
have no cross edge, put stationary cops in the other \(k-2\) cliques
and a moving cop in \(S_a\). A robber surviving the first turn must
remain in \(S_b\): it cannot enter another guarded clique, and cannot
move directly to \(S_a\). Connectedness lets the moving cop follow a
path to \(S_b\), where capture follows. This contradicts \(c(G)=k\).

## 2. Cops-to-move states and the relevant robber sets

Fix \(i\). A cop placement is **admissible for \(S_i\)** if it has exactly
one cop in every \(S_j\), \(j\ne i\), and every cop has at least one
neighbor in \(S_i\). Crossing ensures that such placements exist.

Throughout this proof, a state is taken **at the beginning of a cops'
turn**. A state is winning for the cops if they have a strategy ensuring
capture after finitely many turns. Define
\[
F_i=\{r\in S_i:\text{ for some placement admissible for }S_i,\
        \text{the state with robber at }r\text{ is not winning for the cops}\}.
\tag{3}
\]
Thus the quantifier over admissible placements in (3) is existential.
Its exact complement says that if \(r\in S_i\setminus F_i\), then
**every** state with robber at \(r\) and a placement admissible for
\(S_i\) is winning for the cops.

We use only the following elementary game fact. If the cops have one
legal move after which every possible robber response gives a state
winning for the cops, then their current state is winning. They make
that move, observe the response, and follow its winning strategy.
There are finitely many responses. In particular, a state where the
robber is in a cop's closed neighborhood is winning on the next cops'
turn.

### Nonemptiness

Every \(F_i\) is nonempty. Otherwise choose any placement admissible
for \(S_i\). A robber initially outside \(S_i\) is in a cop's clique
and is immediately captured. Every robber initially inside \(S_i\)
would also give a winning state by (3). This would be a winning
initial placement of \(k-1\) cops, contradicting \(c(G)=k\).

### Each vertex of \(F_i\) meets every other original clique

For \(r\in F_i\), choose a witnessing nonwinning state. If
\(N(r)\cap S_j=\varnothing\) for some \(j\ne i\), move the cop from
\(S_j\) to a neighbor in \(S_i\), which exists by admissibility.
Keep all other cops fixed. The robber cannot safely remain in
\(S_i\), cannot safely enter any other occupied clique, and cannot
reach the only unoccupied clique \(S_j\). Capture follows, contrary
to the witnessing state. Consequently,
\[
r\in F_i\ \Longrightarrow\
N(r)\cap S_j\ne\varnothing \quad(j\ne i).
\tag{4}
\]

## 3. The transfer lemma

**Lemma.** Let \(i\ne j\) and \(r\in F_i\). For each
\(\ell\notin\{i,j\}\), choose \(x_\ell\in S_\ell\) having a neighbor
in \(S_j\). Then
\[
N(r)\cap F_j
\not\subseteq
\bigcup_{\ell\notin\{i,j\}}N(x_\ell).
\tag{5}
\]

**Proof.** Suppose instead that the inclusion holds. Choose a placement
admissible for \(S_i\) witnessing \(r\in F_i\). Let \(v_j\in S_j\)
be its cop in \(S_j\). Move that cop to any neighbor \(w\in S_i\).
Simultaneously move every other cop, in \(S_\ell\), to the prescribed
\(x_\ell\). These moves are legal because each \(S_\ell\) is a clique.

The resulting placement is admissible for \(S_j\): the cop now at
\(w\in S_i\) has the neighbor \(v_j\in S_j\) along the edge it just
traversed, and each other cop has a neighbor in \(S_j\) by hypothesis.

Any safe robber response must be a neighbor of \(r\) in \(S_j\).
All other cliques now contain a cop. A response in \(F_j\) is adjacent
to some \(x_\ell\), by the assumed inclusion, and is therefore unsafe.
A response outside \(F_j\) gives a winning state by (3), because the
new cop placement is admissible for \(S_j\).

Thus every robber response is winning for the cops. The elementary
game fact makes the original state winning, contradicting its choice.
\(\square\)

The cop at \(w\) may guard further escape vertices; inequality (5)
simply does not use this additional help.

## 4. Large degree between the sets \(F_i\)

**Lemma.** For every \(i\ne j\) and every \(r\in F_i\),
\[
|N(r)\cap F_j|\geq k-1. \tag{6}
\]

**Proof.** If the set in (6) had at most \(k-2\) vertices, assign its
vertices injectively to the \(k-2\) cliques
\(S_\ell\), \(\ell\notin\{i,j\}\).
For an assigned vertex \(u\in F_j\), choose \(x_\ell\in S_\ell\)
adjacent to \(u\); equation (4) guarantees one. For each unused
clique, choose any vertex \(x_\ell\) having a neighbor in \(S_j\),
using crossing.

All chosen \(x_\ell\) have a neighbor in \(S_j\), and together they
cover \(N(r)\cap F_j\). This contradicts (5). \(\square\)

Write
\[
m_i=|F_i|,\qquad M=\sum_{i=1}^k m_i.
\]
In particular \(m_i\geq k-1\), so \(M\geq k(k-1)\) and \(M\leq n\).

## 5. Averaging the initially unguarded vertices

Fix \(j\). Every placement of one cop in each \(F_\ell\), \(\ell\ne j\),
leaves at least one vertex of \(F_j\) unguarded. Otherwise the placement
would be winning against every initial robber: a robber outside \(S_j\)
is in a cop's clique; a robber in \(F_j\) is guarded; and a robber in
\(S_j\setminus F_j\) gives a winning state by (3). The last assertion
applies because (4) makes this placement admissible for \(S_j\).
That would contradict \(c(G)=k\).

Now, for every \(\ell\ne j\), choose \(X_\ell\) independently and
uniformly from \(F_\ell\). Let \(Z_j\) count the vertices of \(F_j\)
adjacent to none of these \(k-1\) cops. The preceding paragraph gives
\(Z_j\geq1\) for every outcome.

For each \(u\in F_j\), (6) gives
\[
\Pr(u\notin N(X_\ell))
=1-\frac{|N(u)\cap F_\ell|}{m_\ell}
\leq 1-\frac{k-1}{m_\ell}
\leq \exp\!\left(-\frac{k-1}{m_\ell}\right).
\]
Independence and linearity of expectation therefore give
\[
1\leq\mathbb E Z_j
\leq m_j
\exp\!\left(-(k-1)\sum_{\ell\ne j}\frac1{m_\ell}\right).
\]
Taking logarithms yields, for every \(j\),
\[
(k-1)\sum_{\ell\ne j}\frac1{m_\ell}
\leq \log m_j. \tag{7}
\]
Sum over \(j\), noting that each reciprocal appears \(k-1\) times:
\[
(k-1)^2\sum_{\ell=1}^k\frac1{m_\ell}
\leq \sum_{j=1}^k\log m_j. \tag{8}
\]
Cauchy–Schwarz and concavity of the logarithm imply
\[
\sum_{\ell=1}^k\frac1{m_\ell}\geq\frac{k^2}{M},
\qquad
\sum_{j=1}^k\log m_j\leq k\log(M/k).
\]
Substituting in (8) and simplifying proves
\[
M\log(M/k)\geq k(k-1)^2. \tag{9}
\]
Since \(n\geq M\geq k\) and \(x\log(x/k)\) is increasing for \(x\geq k\),
equation (9) implies (1). This proves Theorem 1. \(\square\)

## 6. The least power is three

The separate manuscript cubic-clique-bound-agent77.md proves, by an explicit
finite-field construction, that for every \(k\geq2\) there is a connected
graph with \(c=\alpha=\theta=k\) and fewer than \(16k(k-1)^2\) vertices.
Its construction and robber strategy are part of this result package. The exact required upper-proof blob is `b8e03c78211c6c84d12f205076df2ce9e9125bdb`; the [upper manuscript](cubic-clique-bound-agent77.md) must be independently reviewed together with this lower proof.
Thus \(f_{\mathrm{conn}}(k)=O(k^3)\).

If \(f_{\mathrm{conn}}(k)=O(k^\beta)\) for any \(\beta<3\), then
\[
f_{\mathrm{conn}}(k)\log\!\bigl(f_{\mathrm{conn}}(k)/k\bigr)
=O(k^\beta\log k)=o(k^3),
\]
contradicting (1). Hence no exponent below three works, and exponent
three does work. This proves Theorem 2.

For (2), put \(n=f_{\mathrm{conn}}(k)\) in (1), and use
\[
\log(n/k)<\log\!\bigl(16(k-1)^2\bigr)
\]
from the construction's upper bound. \(\square\)

## 7. Exact source scope and the disconnected convention

Clow–Zaguia Problem 5.4 asks for the least power in an upper bound
for the minimum order with \(c(G)=\theta(G)=k\). It does not explicitly
include "connected" in its displayed wording. The introduction describes
the game with the cops placed before the robber, and the retrieved
version does not state a blanket connectedness convention. This issue
must remain explicit.

The substantive extremal theorem proved here is the **connected**
version: its least exponent is three.

If the displayed problem is read literally on arbitrary disconnected
graphs with the same global initial-placement game, \(k\) isolated
vertices have cop number and clique-cover number \(k\).
Since \(\theta(G)\leq |V(G)|\), that unrestricted minimum is exactly
\(k\), and its least exponent is one. This elementary observation is
not the mathematical advance claimed here.

If instead cop number on a disconnected graph is defined to be the
maximum over its components, equality \(c(G)=\theta(G)=k\) itself
forces connectedness: a component attaining cop number \(k\) requires
clique-cover number at least \(k\), leaving no room in the total clique
cover for any other nonempty component. Under that convention the
unqualified minimum equals \(f_{\mathrm{conn}}\), and its exponent is
three.

Accordingly, whether this is labeled a complete original-problem
resolution or a complete resolution of its connected interpretation
depends on the source's intended convention. The result is not to be
counted by silently changing that convention.

## References, priority, and verification boundary

Alexander Clow and Imed Zaguia,
*Cops and Robbers, Clique Covers, and Induced Cycles*,
arXiv:2507.14321v1, Lemma 3.1 and Problem 5.4:
<https://arxiv.org/pdf/2507.14321>.
The final journal article is *Discrete Mathematics* 349 (2026), 115252:
<https://doi.org/10.1016/j.disc.2026.115252>.

The crossing strategy is credited to the source. The losing-state sets,
their transfer property, and the averaging lower bound are the new
argument presented here. The finite-field upper construction is the
separate agent77 manuscript cubic-clique-bound-agent77.md from the same run.
Focused searches found no matching cubic-exponent lower bound, but
that limited literature check does not establish priority by itself.

The lower bound is an elementary general proof, not a result inferred
from finite graph tests. The proof does not claim a formal-kernel check.
Independent persistent-agent review and the source-scope decision remain
separate requirements.
