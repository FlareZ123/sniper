# An infinite family of counterexamples to the Ferrers rook gonality conjecture

**Internally verified complete disproof, 30 November 2026.** Original proof: Agent 32; independent reviews: Agents 17, 46, 3 and 20. Internal verification is distinct from external peer review.

For row lengths $(a,2,1^{b-2})$, $a,b\ge4$, the exact gonality is $\max(a,b)$, whereas the published conjecture gives $a+b-3$. The discrepancy is unbounded. The eight-cell member also refutes the asserted verification for all diagrams of order at most eight. The proof below is self-contained and analytic.

[LaTeX source](hook-square-theorem.tex) · [Independent review A](../im-results/review-agent17-general-interior.md) · [Review B, Agent 46](../im-results/review-b-agent46.md) · [Additional review, Agent 20](../im-results/review-agent20.md) · [Source and novelty assessment](../im-results/novelty-agent20.md)

## Statement and relation to the original conjecture

A Ferrers diagram is a finite down-set $F$ in $\mathbb N^2$, with coordinates $(x,y)$ denoting column and row. Its rook graph $R(F)$ has vertex set $F$; distinct cells are adjacent precisely when they share a row or a column. All graphs here are finite, simple and connected.

A divisor on a graph is an integer vector indexed by its vertices. It is *effective* if every entry is nonnegative, and its degree is the sum of its entries. Write $L$ for the graph Laplacian, with diagonal entries equal to vertex degrees and entry $-1$ at each edge. Divisors $D,E$ are equivalent if $E=D-Lf$ for an integer vector $f$. A divisor has positive rank if, for every vertex $v$, an effective equivalent divisor has a positive entry at $v$. The divisorial gonality is the minimum degree of a positive-rank divisor.

For an absent cell $(x,y)\notin F$, let $D_{x,y}$ place one chip on each cell outside row $y$ and column $x$. Conjecture 3.3 of [Jensen et al.](https://arxiv.org/html/2405.07947v1) proposes that gonality is the minimum degree of certain such divisors. The applicable clause is as follows. If the first two row lengths are $k,\ell$, the first two column lengths are $k',\ell'$, and both cells 

$$
(\ell,k-\ell+1),\qquad(k'-\ell'+1,\ell')
$$

 are absent, the conjecture minimizes over absent $(x,y)$ with $x,y>1$.

**Theorem 1**. *Let $a,b\ge4$ be integers, and let $F_{a,b}$ have row lengths $(a,2,1^{b-2})$. Then 

$$
\operatorname{gon}(R(F_{a,b}))=\max\{a,b\}.
$$

 Conjecture 3.3 of [Jensen et al.](https://arxiv.org/html/2405.07947v1) predicts $a+b-3$ for this diagram. Consequently the conjecture is false, with discrepancy $\min\{a,b\}-3$.*

The diagram has $a+b$ cells. Its first two row lengths are $a,2$, and its first two column lengths are $b,2$. The test cells $(2,a-1)$ and $(b-1,2)$ are absent. An absent pair with $x,y>1$ cannot have $x=y=2$. Its row and column contain at most three cells in total; the choice $(x,y)=(3,2)$ attains three. Thus the proposed minimum is exactly $a+b-3$. Since $\max\{a,b\}<a+b-3$, the upper bound alone already disproves the conjecture.

## Explicit positive-rank divisors

Let $A$ be the first row, $B$ the first column, and put 

$$
c=(1,1),\quad p=(2,1),\quad q=(1,2),\quad s=(2,2).
$$

 The graph is the union of cliques $A\cong K_a$ and $B\cong K_b$, sharing just $c$, together with $s$, whose only neighbors are $p,q$. Set $M=\max\{a,b\}$ and 

$$
D=(M-1)c+s.
$$

 Firing a set $S$ means replacing $D$ by $D-L\mathbf1_S$. Contributions along edges internal to $S$ cancel. Firing $B\cup\{s\}$ therefore gives 

$$
D_A=(M-a)c+2p+\sum_{v\in A\setminus\{c,p\}}v.
$$

 Indeed, $c$ sends one chip to each of the other $a-1$ vertices of $A$, while $s$ sends its chip to $p$. Similarly, firing $A\cup\{s\}$ from $D$ gives 

$$
D_B=(M-b)c+2q+\sum_{v\in B\setminus\{c,q\}}v.
$$

 All three divisors are effective. Their supports together contain every vertex. Hence $D$ has positive rank and degree $M$, proving $\operatorname{gon}(R(F_{a,b}))\le M$.

**Corollary 2**. *The rook graph on the eight cells of $(4,2,1,1)$ has gonality four. It is a counterexample both to Conjecture 3.3 and to the claim in Theorem 4.6 of [Jensen et al.](https://arxiv.org/html/2405.07947v1) that the conjecture holds for every diagram with at most eight cells.*

The upper certificate in this case is particularly small: 

$$
\begin{aligned}
 D&=3(1,1)+(2,2),\\
 D_A&=2(2,1)+(3,1)+(4,1),\\
 D_B&=2(1,2)+(1,3)+(1,4).
\end{aligned}
$$

 The displayed set firings establish their equivalence by integer arithmetic.

## A self-contained burning criterion

For an effective divisor $E$ and a zero-chip vertex $z$, start by marking $z$. Repeatedly mark any vertex having more marked neighbors than chips. Call the marked vertices burnt.

**Lemma 3**. *If this procedure burns the entire graph, $E$ does not have positive rank. If it stops with a nonempty unburnt set $U$, firing $U$ gives an effective divisor equivalent to $E$.*

*Proof.* The second assertion follows because every vertex of $U$ has at least as many chips as neighbors outside $U$; vertices outside $U$ only receive chips.

For the first assertion, suppose an effective divisor $E'=E-Lf$ satisfies $E'(z)\ge1$. Subtract a constant from $f$ so that $f(z)=0$. Since $E(z)=0$, the inequality at $z$ implies that some neighbor has positive potential. Let $U$ be the set where $f$ reaches its positive maximum. It excludes $z$. For each $u\in U$, integrality and effectivity imply 

$$
E(u)\ge (Lf)(u)\ge |N(u)\setminus U|.
$$

 But the first vertex of $U$ to burn has more previously burnt neighbors than chips, and all these neighbors lie outside $U$. This is a contradiction. ◻

If a fire has reached a clique of order $a$ and leaves exactly $u$ of its vertices unburnt, where $0<u<a$, those vertices require at least 

$$
u(a-u)\ge a-1
$$

 chips in total. Each unburnt vertex has at least $a-u$ burnt clique neighbors. Equality in the clique inequality, for $a\ge4$, requires $u=1$ or $u=a-1$.

## The matching lower bound

By transposing the diagram, assume $a\ge b\ge4$. It is enough to exclude positive rank at degree $a-1$: adding effective chips preserves positive rank, so a smaller-degree counterexample would yield one of degree $a-1$.

Suppose such a class exists. Among its effective representatives choose $E$ maximizing its total number $E(A)$ of chips in $A$. There are finitely many effective divisors of the fixed degree, so this maximum exists. If $E(A)<a-1$, start a fire at a zero-chip vertex of $A$. Inequality the clique inequality forces all of $A$ to burn. A full burn contradicts Lemma 3. Otherwise the unburnt set lies outside $A$; every outside vertex has a neighbor in $A$. Firing the unburnt set is legal and strictly increases $E(A)$, again a contradiction. Thus $E(A)=a-1$, and all outside vertices have zero chips.

Start a fire from any zero-chip vertex in $A$. If all of $A$ burns, every outside vertex burns as well. Otherwise the clique inequality is an equality and exhausts the whole divisor. Hence $E$ has one of exactly two forms:

1.  one chip on each of $a-1$ distinct vertices of $A$;

2.  all $a-1$ chips at one vertex $w\in A$.

In the first case start a fire at $s$. The zero-chip vertex $q$ burns, followed by every vertex of $B\setminus\{c\}$. Then $c$ burns, since it has $b-1\ge3$ burnt neighbors and at most one chip. The vertex $p$ has the two burnt neighbors $c,s$ and at most one chip, so it burns. Every other vertex of $A$ now has the burnt neighbors $c,p$ and at most one chip, and hence burns. Lemma 3 excludes positive rank.

In the second case, if $w\notin\{c,p\}$, it has degree $a-1$, and firing $w$ gives exactly the first case. If $w=c$ or $w=p$, start again at $s$. The vertices of $B\setminus\{c\}$ burn through $q$. When $w=c$, the zero-chip vertex $p$ burns through $s$; when $w=p$, the zero-chip vertex $c$ burns through $B\setminus\{c\}$. All remaining zero-chip vertices of $A$ then burn. Finally $w$ burns, since its degree is $a+b-2$ at $c$ and $a$ at $p$, in either case exceeding its $a-1$ chips.

Every possible representative contradicts positive rank. Therefore $\operatorname{gon}(R(F_{a,b}))\ge a=M$. Together with the explicit upper certificate, this proves Theorem 1 and Corollary 2.

## Scope, reproducibility and verification

The argument is analytic and contains no computational premise. The accompanying integer checker verifies the adjacency, cut firings, effectiveness, support coverage and predicted conjectural value for $4\le a,b\le20$; these finite checks only corroborate the proof.

The original proof was independently reconstructed by persistent Agents 17, 46, 3 and 20, each reviewing manuscript blob `c1f46430bb840bbca41be8765b636b35ad755c30`. The repository records their signed reviews and a dated primary-source comparison. A bounded search on 30 November 2026 found no earlier correction or disproof; this is scoped novelty evidence, not a guarantee of exhaustive priority. The result counts as one disproof of the universal conjecture. Neither the eight-cell instance nor other members of the family are additional original problems. The separate triangular-family question remains open here.

1 D. Jensen, M. Morvai, N. Speeter, W. Welch and S. Yeomans, *On the Gonality of Ferrers Rook Graphs*, PUMP Journal of Undergraduate Research **8** (2025), 70–84. [arXiv:2405.07947v1](https://arxiv.org/abs/2405.07947); Conjecture 3.3 and Theorem 4.6.

