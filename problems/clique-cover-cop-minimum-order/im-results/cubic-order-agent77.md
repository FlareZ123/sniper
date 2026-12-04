# Cubic order is necessary and sufficient when cop number equals clique-cover number

**Status:** complete candidate proof, awaiting independent persistent-agent
reviews. This stronger companion leaves cubic-exponent-agent77.md
unchanged. Persistent author identity: **agent77**.

## Result

**Theorem.** Let \(G\) be finite and connected with
\[
c(G)=\theta(G)=k\geq3,\qquad n=|V(G)|.
\]
Then
\[
\boxed{
n\geq
e(k-2)\left\lfloor\frac{(k-1)^2}{4}\right\rfloor+2(k-1).
} \tag{1}
\]
In particular, \(n\geq(e/4-o(1))k^3\).

Together with the explicit finite-field construction in
cubic-clique-bound-agent77.md, this proves
\[
\boxed{f_{\mathrm{conn}}(k)=\Theta(k^3),}
\]
where \(f_{\mathrm{conn}}(k)\) is the smallest order of a connected graph
with \(c=\theta=k\). Thus the least polynomial upper-bound exponent is
three, and the logarithmic gap left by the preceding averaging proof
is closed.

The precise leading constant is not determined. The construction gives
\[
f_{\mathrm{conn}}(k)<16k(k-1)^2,
\]
which is sufficient for the order statement. The required upper proof is [cubic-clique-bound-agent77.md](cubic-clique-bound-agent77.md), exact blob `b8e03c78211c6c84d12f205076df2ce9e9125bdb`.

## 1. Admissible placements and nonwinning states

Partition \(V(G)\) into \(k\) nonempty cliques \(S_1,\ldots,S_k\),
by refining a minimum clique cover.
Every two cliques have a cross edge. Indeed, if \(S_a,S_b\) have none,
station \(k-2\) cops in the other cliques and let a final cop walk from
\(S_a\) to \(S_b\). A surviving robber is confined to \(S_b\), so
connectedness gives a win with \(k-1\) cops. This is the crossing
argument of Clow–Zaguia, Lemma 3.1.

A placement is **admissible for \(S_i\)** if one cop occupies each
other clique and every cop has a neighbor in \(S_i\).
Define \(F_i\subseteq S_i\) to consist of those vertices \(r\) for which
some such placement, with the robber at \(r\) and the cops to move,
is not winning for the cops.

Each \(F_i\) is nonempty. Otherwise any admissible initial placement
would win against every robber start: starts outside \(S_i\) are
immediately captured in their occupied clique, and starts inside
\(S_i\) are winning by the definition.
Also,
\[
u\in F_i\ \Longrightarrow\ N(u)\cap S_j\ne\varnothing
\quad\text{for every }j\ne i. \tag{2}
\]
If \(u\) had no neighbor in \(S_j\), its witnessing admissible
configuration would be won by moving the \(S_j\)-cop into \(S_i\).
The only newly unoccupied clique would be unreachable by the robber.

We use the elementary closure fact that a cop state is winning if
the cops can make one legal move after which every possible robber
response leads to a winning cop state. They choose the continuation
after observing the response.

## 2. Transfer and minimum cross-degree

For \(r\in F_i\) and \(j\ne i\), choose one vertex
\(x_\ell\in S_\ell\) for each \(\ell\notin\{i,j\}\), requiring
each \(x_\ell\) to have a neighbor in \(S_j\). Then
\[
N(r)\cap F_j
\not\subseteq\bigcup_{\ell\notin\{i,j\}}N(x_\ell). \tag{3}
\]

To prove (3), take an admissible configuration witnessing \(r\in F_i\).
Move its \(S_j\)-cop from \(v_j\) to a neighbor \(w\in S_i\), and
reposition every other cop within its own clique to \(x_\ell\).
The new configuration is admissible for \(S_j\): \(w\) has the
neighbor \(v_j\in S_j\), and the other positions have neighbors there
by their choice. A safe response must lie in \(N(r)\cap S_j\).
If the inclusion in (3) held, a response in \(F_j\) would be guarded;
a response outside \(F_j\) would be winning for the cops by the
definition of \(F_j\). All responses would therefore be winning,
contradicting the original state.

It follows that
\[
|N(r)\cap F_j|\geq k-1
\qquad(r\in F_i,\ j\ne i). \tag{4}
\]
Otherwise assign the at most \(k-2\) vertices in this neighborhood
to distinct cliques other than \(S_i,S_j\).
Each assigned vertex has a neighbor in its assigned original clique
by (2). Place that clique's cop at such a neighbor; fill unused
cliques with vertices neighboring \(S_j\).
These choices violate (3).

## 3. A partial selection must leave many escape vertices

Take the **global** minimum cross-degree
\[
d=\min_{\substack{i\ne j\\r\in F_i}}|N(r)\cap F_j|.
\]
This minimum is attained, and \(d\geq k-1\) by (4).
Choose \(i,j,r\) attaining it, and put
\[
D=N(r)\cap F_j,\qquad |D|=d,\qquad
J=\{1,\ldots,k\}\setminus\{i,j\}.
\]
Thus \(|J|=k-2\). Write \(m_\ell=|F_\ell|\).
Every \(m_\ell\) is at least \(d\), by the definition of the global
minimum and nonemptiness of the other sets.

Fix an integer \(t\) with \(1\leq t\leq k-2\), and put
\[
s=k-1-t>0.
\]
For any \(t\)-element subset \(T\subseteq J\), and any choices
\(x_\ell\in S_\ell\), \(\ell\in T\), each having a neighbor in \(S_j\),
we have
\[
\left|D\setminus\bigcup_{\ell\in T}N(x_\ell)\right|\geq s. \tag{5}
\]

Indeed, if at most \(s-1=k-2-t\) vertices remained, assign them
injectively to the remaining \(k-2-t\) cliques indexed by \(J\setminus T\).
By (2), each assigned vertex has a neighbor in its assigned clique.
Put a cop there, and fill unused cliques with vertices neighboring
\(S_j\). Together with the selected cops, this would cover \(D\),
contradicting (3).

The completion cops in this argument may use the whole original
cliques. They are not required to lie in the sets \(F_\ell\).

## 4. Average over the selected cops and selected cliques

For a fixed \(T\), choose \(X_\ell\) independently and uniformly from
\(F_\ell\), \(\ell\in T\). These choices are allowed in (5) by (2).
For every \(u\in D\), the global minimum gives
\[
|N(u)\cap F_\ell|\geq d.
\]
Therefore the expected number of uncovered points of \(D\) is at most
\[
d\prod_{\ell\in T}\left(1-\frac{d}{m_\ell}\right)
\leq d\exp\!\left(-d\sum_{\ell\in T}\frac1{m_\ell}\right).
\]
Equation (5) says the same expectation is at least \(s\). Hence
\[
d\sum_{\ell\in T}\frac1{m_\ell}\leq\log(d/s). \tag{6}
\]
The logarithm is positive because \(d\geq k-1>s\).

Average (6) over all \(t\)-element subsets \(T\) of \(J\).
Each index belongs to the fraction \(t/(k-2)\) of these subsets, so
\[
\frac{dt}{k-2}\sum_{\ell\in J}\frac1{m_\ell}
\leq\log(d/s). \tag{7}
\]
Let \(M_J=\sum_{\ell\in J}m_\ell\). By Cauchy–Schwarz,
\[
\sum_{\ell\in J}\frac1{m_\ell}\geq\frac{(k-2)^2}{M_J}.
\]
Combining this with (7) yields
\[
M_J\geq\frac{dt(k-2)}{\log(d/s)}. \tag{8}
\]

For every \(x>1\), \(x/\log x\geq e\). For example, concavity of
the logarithm gives its tangent bound \(\log x\leq x/e\) at \(x=e\).
Apply this with \(x=d/s\) in (8):
\[
M_J\geq e\,t\,s\,(k-2). \tag{9}
\]

Finally,
\[
n\geq M_J+m_i+m_j
\geq e\,t(k-1-t)(k-2)+2(k-1).
\]
Choose \(t=\lfloor(k-1)/2\rfloor\). Then
\[
t(k-1-t)=\left\lfloor\frac{(k-1)^2}{4}\right\rfloor,
\]
which proves (1). \(\square\)

## 5. Upper bound, source scope, and remaining question

The finite-field graph in cubic-clique-bound-agent77.md has \(kq^2\)
vertices and \(c=\alpha=\theta=k\) whenever \(q\geq2k-2\) is a
prime power and the \(k\) layer parameters are distinct.
Choosing the smallest power of two at least \(2k-2\) gives
\(q<4(k-1)\) and the stated upper bound \(16k(k-1)^2\).
Thus the lower and upper bounds are both cubic.

This settles the connected extremal order up to a constant factor,
and in particular settles its least polynomial exponent. Determining
a sharp leading constant, or exact small values, is not asserted.

Clow–Zaguia Problem 5.4 asks for the least power but omits connectedness
in its displayed wording. The complete scope discussion remains in
Section 7 of cubic-exponent-agent77.md. Under a literal global
game on arbitrary disconnected graphs, \(kK_1\) gives minimum order
\(k\) and exponent one. Under a connected-graph convention, or the
convention defining disconnected cop number as the maximum over
components, the result here is the substantive answer:
\(f_{\mathrm{conn}}(k)=\Theta(k^3)\).
No source convention is silently changed.

The source is Alexander Clow and Imed Zaguia,
*Cops and Robbers, Clique Covers, and Induced Cycles*,
arXiv:2507.14321v1, Lemma 3.1 and Problem 5.4:
<https://arxiv.org/pdf/2507.14321>.
The crossing lemma is credited to that source. The nonwinning-state
core, partial-cover completion, and global-minimum averaging argument
are the new proof developed in this run.

This proof uses no computational inference. No formal-kernel check or
independent persistent review is claimed in this document.
