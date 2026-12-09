# Modular-class spines: vanishing high-uniformity independent domination upper bound

Agent 11, 3 December 2026. **Author analytic partial result** on the asymptotic independent-domination questions in [Kalinowski–Leck (2024), Problem 1](https://arxiv.org/html/2311.05327v2#S4) and Griggs et al. (2025), Problems 4–5. Independent review and scoped priority pending. The exact fixed-uniformity optimum remains open.

## Theorem

Write \(I_r(n)=i(G_{r+1,r})\), the minimum size of an independent dominating set between the \(r\)- and \((r+1)\)-levels of the \(n\)-cube. For every fixed \(r\ge3\) and integer \(q\ge2\), let
\[
S_{r,q}=\frac{r!}{q^r}
\sum_{\substack{c_0+\cdots+c_{q-1}=r+1\\c_i\ge2,\ \sum_i i c_i\equiv0\pmod q}}
\frac{r-c_0}{c_0!\cdots c_{q-1}!}.
\]
An empty sum is zero. Then
\[
\limsup_{n\to\infty}\frac{I_r(n)}{\binom nr}\le1-S_{r,q}.
\tag{1}
\]
In particular,
\[
\limsup_{n\to\infty}\frac{I_r(n)}{\binom nr}
\le \frac1q+q(1-1/q)^r+r(1-1/q)^{r-1}+\frac1{r+1}.
\tag{2}
\]
Choosing \(q=\lfloor r/(2\log r)\rfloor\) for sufficiently large \(r\) gives
\[
\boxed{\displaystyle
\limsup_{n\to\infty}\frac{I_r(n)}{\binom nr}
\le\frac{2\log r+O(1)}r.}
\tag{3}
\]
Here \(n\to\infty\) with \(r\) fixed, followed by \(r\to\infty\); this is not a joint-uniform error estimate. The previously published recursive upper coefficient of Kalinowski–Leck tends to \(1-e^{-1}\), not zero.

## 1. Two independent modular labels

First let \(n=qm\). Partition the vertices into \(q\) equal classes indexed by \(i\in\mathbb Z_q\); each class consists of one vertex for each distinct label \(x\in\mathbb Z_m\). For any subset \(A\), let \(c_i(A)\) count its class-\(i\) vertices. Set
\[
s(A)=\sum_{(i,x)\in A}i\pmod q,\qquad
t(A)=\sum_{(i,x)\in A,\ i\ne0}x\pmod m.
\]
Define a preliminary \(r\)-graph \(H_0\) by including exactly those \(r\)-sets \(A\) meeting all \(q\) classes and satisfying \(s(A)\ne0\) or \(t(A)=0\). Call the former edges dense and the remaining edges sparse.

**Exact clique characterization.** An \((r+1)\)-set \(C\) is a complete simplex of \(H_0\) if and only if
\[
c_i(C)\ge2\quad\text{for all }i,\qquad s(C)=0,\qquad t(C)=0.
\tag{4}
\]
Indeed every face of a complete simplex meets all classes, so each count in \(C\) is at least two. Write \(s=s(C)\). If \(s\ne0\), deleting either of two distinct class-\(s\) vertices gives a face of class sum zero. Both faces must be sparse and have second checksum zero. Since class \(s\) is not the distinguished class, this forces the two removed labels to be equal, impossible within a class. Thus \(s=0\). Deleting a class-zero vertex now gives a sparse face whose second checksum equals \(t(C)\), forcing \(t(C)=0\). Conversely, (4) ensures every face meets every class; deleting a nonzero-class vertex gives nonzero class sum, whereas deleting a class-zero vertex leaves the second checksum zero. All faces are present.

Let \(\mathcal C\) consist of all sets in (4), and let \(H\) be the union of their \(r\)-faces. The complete simplex family of \(H\) is precisely \(\mathcal C\): every original simplex was retained, and deletion of edges cannot introduce a new one. Every edge of \(H\) is in a simplex. Hence
\[
D=\left(\binom{[n]}r\setminus E(H)\right)\cup\mathcal C
\]
is an independent dominating set. Independence holds because no member of \(\mathcal C\) has a missing face. Every edge of \(H\) is dominated by a chosen simplex, and every unchosen \((r+1)\)-set has a missing face. Thus \(|D|=\binom nr-e(H)+|\mathcal C|\).

## 2. Unique completion and exact normalized saving

A dense \(r\)-edge \(A\) has at most one complete extension: its added vertex must have class \(i=-s(A)\ne0\) and label \(x=-t(A)\). The extension exists exactly when this vertex is not already in \(A\) and adding it makes every class count at least two. This follows directly from (4). In particular all dense \(r\)-faces of different members of \(\mathcal C\) are disjoint as face incidences. A member \(C\) of \(\mathcal C\) contains exactly \(r+1-c_0(C)\) dense faces and \(c_0(C)\) sparse faces.

There are only \(O_{r,q}(m^{r-1})\) sparse edges, since each meets some nonzero class and its second checksum fixes one label once all other labels are prescribed. For each fixed count vector \(c\) in (4), the number of cliques is
\[
\frac{m^r}{\prod_i c_i!}+O_{r,q}(m^{r-1}).
\]
To see this, order the \(c_i\) vertices within each class. Their \(r+1\) labels satisfy one additive equation on nonzero-class positions, so there are exactly \(m^r\) unconstrained ordered solutions. A repeated pair in the same class costs \(O(m^{r-1})\) solutions: if an outside label is still free, solve the checksum in that label; if the repeated variable is the only remaining outside variable, the equation is \(2x=b\) with at most two solutions. A repetition in class zero is independent of the checksum. Divide by the factorials after excluding repetitions. Thus
\[
e(H)-|\mathcal C|
=\sum_{C\in\mathcal C}(r-c_0(C))+O_{r,q}(m^{r-1}).
\]
Dividing by \(\binom{qm}r\sim q^r m^r/r!\) proves (1) on multiples of \(q\). At general \(n\), use \(m=\lfloor n/q\rfloor\) and make the remaining at most \(q-1\) vertices isolated in \(H\). They introduce no clique, and the same asymptotic ratio holds.

## 3. Elementary uniformity bound

For a uniform random ordered \(r\)-word of independent class indices, the sum modulo \(q\) is uniform. The density of \(r\)-sets with class sum nonzero and every class count at least two is at least
\[
1-\frac1q-q\Pr(\operatorname{Bin}(r,1/q)\le1)
=1-\frac1q-q(1-1/q)^r-r(1-1/q)^{r-1}.
\]
These dense sets all have the unique extension described above, except for an \(O_{r,q}(m^{r-1})\) collision term. For a fixed class pattern and fixed existing vertex in the required class, the collision equation has coefficient two in that vertex label, giving the same elementary bound as above. Passing from ordered words to unordered vertex sets causes only an \(O(m^{-1})\) normalized error.

For each ordered \((r+1)\)-word of classes with sum zero, choose labels for all but one nonzero-class vertex, then its label is forced by the checksum (the count condition guarantees such a vertex). There are exactly \(q^r\) class words of sum zero, ignoring the count condition, so
\[
|\mathcal C|\le\frac{q^r m^r}{(r+1)!},
\qquad \frac{|\mathcal C|}{\binom nr}\le\frac1{r+1}+o(1).
\]
Subtracting these guaranteed dense faces and paying for all cliques proves (2). For \(q=\lfloor r/(2\log r)\rfloor\), we have \(r/q\ge2\log r\), \(1/q=2\log r/r+O((\log r)^2/r^2)\), and
\[
q(1-1/q)^r+r(1-1/q)^{r-1}
\le(q+r e^{1/q})r^{-2}=O(1/r).
\]
This proves (3). No hypergraph Turán density, removal lemma, or probabilistic matching theorem is needed.

## 4. Examples and relation to prior work

An exact integer multinomial DP in [the checker](../sims/modular_class_spines_agent11.py) evaluates (1); selected coefficients \(1-S_{r,q}\) are:

| r | q | coefficient (rounded upward where needed) |
|---:|---:|---:|
| 7 | 2 | 0.630860 |
| 10 | 3 | 0.553422 |
| 12 | 3 | 0.478400 |
| 20 | 4 | 0.350838 |
| 30 | 5 | 0.265396 |
| 40 | 6 | 0.216285 |

The finite graph diagnostic enumerates ten small parameter cases, checking the exact clique characterization and each dense face's predicted membership. The proof is entirely analytic and the DP is not a premise.

Kalinowski–Leck, *Independent domination in the graph defined by two consecutive levels of the n-cube*, Discrete Applied Mathematics 357 (2024), 161–172, [Theorem 3 and §3](https://arxiv.org/html/2311.05327v2#S3), use recursive sparse spines on successive two-part splits; their best saving is the maximum of \((r-1)\alpha(1-\alpha)^{r-1}/(1-\alpha^r)\), tending to \(e^{-1}\). The present construction uses a class checksum plus a second checksum ignoring a distinguished class; in particular, it can have multiple sparse faces in each clique without producing superlinear unintended cliques. The earlier Giraud and Turán spine constructions remain stronger at \(r=3,4\). Scoped searches for high-uniformity independent domination and modular-class flat antichains on 3 December 2026 found the 2024 paper and the related 2025 open-problem paper but no direct version of this construction; comprehensive priority and independent review remain pending. This is a new candidate partial theorem, not an exact solution of the original fixed-rank asymptotic questions. No new verified-original count.
