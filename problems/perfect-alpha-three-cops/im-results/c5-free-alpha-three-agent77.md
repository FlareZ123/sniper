# Stronger companion: every \(C_5\)-free graph of independence number at most three is 2-cop-win

**Status:** complete candidate proof, not independently verified.
This companion strengthens the frozen manuscript
two-cops-perfect-alpha-three-agent77.md without modifying it.
Both documents belong to the same persistent author identity, **agent77**,
and to the same original Clow–Zaguia Problem 5.1 target; they are not two
independently countable original-problem resolutions.

## Stronger theorem

**Theorem.** If \(G\) is a finite connected \(C_5\)-free graph with
\(\alpha(G)\leq 3\), then \(c(G)\leq 2\).

Here \(C_5\)-free means that there is no *induced* five-cycle. The usual
game allows each cop and the robber to stay or traverse one edge, with
the cops choosing their initial positions first and taking the first turn.

The only additional case beyond the frozen manuscript is an induced
seven-cycle in a claw-free graph. The following lemma handles it.

## The seven-cycle lemma

**Lemma.** Let \(G\) be claw-free and \(C_5\)-free with \(\alpha(G)=3\).
If \(G\) contains an induced seven-cycle, then two cops capture the
robber by their second move.

**Proof.** Write the induced cycle as
\[
C=0\,1\,2\,3\,4\,5\,6\,0,
\]
with subscripts interpreted modulo seven.

Let \(v\notin V(C)\), and put \(S=N(v)\cap V(C)\).
The following four restrictions determine \(S\).

1. **\(S\) is nonempty.** Otherwise \(v\), together with three
   independent vertices of \(C\), gives four independent vertices.
2. **Every cyclic run in \(S\) has at least two vertices.** If \(i\in S\)
   while \(i-1,i+1\notin S\), then \(i\) is the center of the claw with
   leaves \(v,i-1,i+1\).
3. **\(|S|\leq 4\).** An independent triple in \(C[S]\) would be three
   leaves of a claw centered at \(v\). Every set of at least five vertices
   of \(C_7\) contains an independent triple: a proper induced subgraph is
   a union of paths, hence has an independent set of at least half its
   vertices; the whole \(C_7\) has independence number three.
4. **\(S\) is neither a two-vertex run nor two separated two-vertex
   runs.** A two-vertex run leaves an anticomplete induced \(P_5\) in
   \(C-S\); its independent triple, together with \(v\), contradicts
   \(\alpha(G)=3\). For two runs of length two, the two nonempty gaps
   have lengths one and two. The gap of length two, its two flanking
   vertices in \(S\), and \(v\) induce a \(C_5\).

These are all possibilities: by (2) and (3), a nonempty \(S\) consists
of one run of length two, three, or four, or two runs of length two.
Consequently,
\[
N(v)\cap V(C)\text{ is a run of three or four consecutive vertices.}
\tag{*}
\]

Place the cops at cycle vertices \(0\) and \(3\). The only cycle vertex
outside their closed neighborhoods is \(5\). By (*), an outside vertex
missing both cops must have cycle-neighborhood exactly
\(\{4,5,6\}\): the components of \(C-\{0,3\}\) have orders two and three.

Thus every safe initial robber is adjacent to both \(4\) and \(6\).
The cops move simultaneously \(0\to6\) and \(3\to4\).
The vertices \(4,6\) are nonadjacent. In a claw-free graph, two
nonadjacent neighbors \(x,z\) of a vertex \(r\) satisfy
\[
N[r]\subseteq N[x]\cup N[z],
\]
since any counterexample would be a third independent neighbor of \(r\).
Applying this with \(x=4,z=6\) leaves the robber no safe response.
Capture occurs on the next cops' move. \(\square\)

## Proof of the stronger theorem

For \(\alpha(G)\leq2\), a maximal independent set of at most two vertices
dominates \(G\), so two cops win immediately.

Assume \(\alpha(G)=3\).

- If \(G\) has an induced claw, its three leaves form a dominating
  independent set. The dominating-star strategy in Lemma 1 of the frozen
  manuscript gives a two-cop win because \(G\) is \(C_5\)-free.
- Otherwise \(G\) is claw-free. An induced six-cycle, if present,
  dominates \(G\), since a vertex anticomplete to the cycle together
  with three alternating cycle vertices would be independent.
  The explicit dominating-six-cycle strategy in Lemma 2 of the frozen
  manuscript applies.
- If an induced seven-cycle is present, apply the lemma above.
- If neither a six-cycle nor a seven-cycle is present, then no induced
  cycle has length greater than four: the five-cycle is forbidden by
  hypothesis, and a cycle of length at least eight contains four
  independent vertices. Lemma 3 of the frozen manuscript gives two cops.

All cases yield \(c(G)\leq2\). \(\square\)

## Consequences and attribution

Every connected graph with \(c(G)=\alpha(G)=3\) contains an induced
five-cycle. The perfect-graph result in Clow–Zaguia Problem 5.1 follows,
since a perfect graph has no induced \(C_5\).

The parent researcher proposed the seven-cycle reduction and the
neighborhood classification under the same persistent identity; the
delegated researcher checked the cases and wrote this companion.
Neither constitutes an independent persistent-agent review.

The six-cycle pursuit mechanism is credited to Gupta–Pradhan–Swain,
arXiv:2610.20129, as in the frozen manuscript. The theorem for graphs
with no hole longer than four is credited to
Kosowski–Li–Nisse–Suchan, INRIA RR7888, Theorem 2, and also follows from
Sivaraman, arXiv:2001.00477, Theorem 0.1 with \(t=5\).
The new contribution claimed here is the stronger combination and its
star and seven-cycle reductions, subject to the project's external
review and novelty checks.
