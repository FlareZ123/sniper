# A local-complement criterion for matching-polynomial saturation

## Problem and notation

Let \(G=(V,E)\) be a finite simple graph on \(n\) vertices, let \(\mathbb F\) be a field, and let \(H=\overline G\). For an oriented edge \(ab\), put
\[
p_{ab}=x_a-x_b.
\]
For a matching \(M\), put \(p_M=\prod_{ab\in M}p_{ab}\), with \(p_\varnothing=1\), and define
\[
P_k(G)=\operatorname{span}_{\mathbb F}\{p_M:M\text{ is a }k\text{-matching of }G\}.
\]
The graph \(G\) is \(k\)-saturated when \(P_k(G)=P_k(K_V)\), for \(0\leq k\leq\lfloor n/2\rfloor\). Reversing any chosen edge orientation only changes a generator by a sign.

For an edge \(ab\in E(H)\), define its external forbidden-neighbour set
\[
S_H(ab)=\bigl(N_H(a)\cup N_H(b)\bigr)\setminus\{a,b\}.
\]
Set
\[
\rho(H)=
\begin{cases}
0,&E(H)=\varnothing,\\
\max_{ab\in E(H)}|S_H(ab)|,&E(H)\ne\varnothing.
\end{cases}
\]
This is a local parameter: it counts vertices that are forbidden partners of at least one endpoint of a missing edge.

## Main theorem

**Theorem 1 (local-complement saturation).** If
\[
n-k\geq \rho(H)+2,
\]
then \(G\) is \(k\)-saturated.

The statement is valid over every field. The proof uses only the integer-coefficient Garnir identities below, so no characteristic-zero assumption is needed.

**Corollary 2 (bounded complement degree).** If \(\Delta(H)\leq d\) for an integer \(d\geq1\), then \(G\) is \(k\)-saturated whenever
\[
n-k\geq 2d.
\]
Indeed, for every \(ab\in E(H)\),
\[
S_H(ab)=\bigl(N_H(a)\setminus\{b\}\bigr)\cup
        \bigl(N_H(b)\setminus\{a\}\bigr),
\]
so \(|S_H(ab)|\leq(\deg_H(a)-1)+(\deg_H(b)-1)\leq2d-2\), whence \(\rho(H)\leq2d-2\). If \(H\) is empty, saturation is immediate.

**Corollary 3 (uniform all-degree form).** If \(\Delta(\overline G)\leq d\) and \(n\geq4d-1\), then \(G\) is \(k\)-saturated for every \(0\leq k\leq\lfloor n/2\rfloor\), since \(n-k\geq\lceil n/2\rceil\geq2d\).

For \(d=1\), Corollary 3 recovers the matching-complement theorem (for \(n\geq3\)). For \(d=2\), it gives a new uniform conclusion: every graph on at least seven vertices whose complement has maximum degree at most two is \(k\)-saturated in every possible degree.

## Proof of Theorem 1

For distinct vertices, the elementary Garnir identities are
\[
p_{ab}+p_{bc}+p_{ca}=0
\tag{1}
\]
and
\[
p_{ab}p_{cd}-p_{ac}p_{bd}+p_{ad}p_{bc}=0.
\tag{2}
\]
They follow by expanding \(p_{uv}=x_u-x_v\). In (1), multiplying by the product from a matching disjoint from \(a,b,c\) expresses one matching generator as a linear combination of two others. In (2), multiplication by a matching disjoint from \(a,b,c,d\) gives the analogous four-vertex replacement.

Fix a \(k\)-matching \(M\) of \(K_V\). Call an edge of \(M\) forbidden if it belongs to \(H\), and write
\[
b(M)=|M\cap E(H)|.
\]
We prove \(p_M\in P_k(G)\) by strong induction on \(b(M)\). If \(b(M)=0\), then \(M\) is already a matching of \(G\), so its generator belongs to \(P_k(G)\).

Suppose \(b(M)>0\), and choose a forbidden edge \(ab\in M\). Partition \(V\setminus\{a,b\}\) into blocks as follows:
- every vertex unmatched by \(M\) is a singleton block;
- every edge of \(M\setminus\{ab\}\) is a two-vertex block.

There are \(n-2k\) singleton blocks and \(k-1\) pair blocks, hence exactly
\[
(n-2k)+(k-1)=n-k-1
\]
blocks. Every vertex outside \(\{a,b\}\) lies in exactly one block. The set \(S_H(ab)\) meets at most \(|S_H(ab)|\leq\rho(H)\) blocks. The hypothesis \(n-k\geq\rho(H)+2\) gives \(n-k-1>\rho(H)\), so at least one block \(B\) is disjoint from \(S_H(ab)\).

There are two cases.

**Case 1: \(B=\{c\}\) is a singleton.** Then \(c\) is unmatched by \(M\), and \(c\notin N_H(a)\cup N_H(b)\). Thus \(ac,bc\in E(G)\). By (1),
\[
p_{ab}=-p_{bc}-p_{ca}.
\]
Multiplying by \(p_{M\setminus\{ab\}}\) expresses \(p_M\) as a linear combination of the generators for the two \(k\)-matchings
\[
(M\setminus\{ab\})\cup\{bc\},\qquad
(M\setminus\{ab\})\cup\{ca\}.
\]
Both are valid matchings because \(c\) was unmatched, and both have strictly fewer forbidden edges than \(M\).

**Case 2: \(B=\{c,d\}\) is a pair block.** Then \(cd\in M\setminus\{ab\}\). Since \(B\cap S_H(ab)=\varnothing\), all four cross edges \(ac,ad,bc,bd\) belong to \(G\). Write \(R=M\setminus\{ab,cd\}\). By (2),
\[
p_{ab}p_{cd}=p_{ac}p_{bd}-p_{ad}p_{bc}.
\]
Multiplying by \(p_R\) expresses \(p_M\) as a linear combination of the generators for
\[
R\cup\{ac,bd\},\qquad R\cup\{ad,bc\}.
\]
These are valid \(k\)-matchings of \(G\). Each has strictly fewer forbidden edges: the forbidden edge \(ab\) has been removed, and the replacement cross edges are allowed (the edge \(cd\), if forbidden, is removed as well).

In either case, the induction hypothesis puts both replacement generators in \(P_k(G)\), hence \(p_M\in P_k(G)\). Since \(M\) was arbitrary, every generator of \(P_k(K_V)\) lies in \(P_k(G)\). The reverse inclusion follows from \(G\subseteq K_V\), so equality holds. \(\square\)

## Sharpness and exact diagnostics

The paper's triangular-prism example is a sharp obstruction to the uniform \(d=2\) threshold. The complement of the triangular prism is \(C_6\), so \(\Delta(H)=2\) and \(\rho(H)=2\). At \(n=6,k=3\), \(n-k=3<\rho(H)+2=4\), and the graph is not \(3\)-saturated: it has only four perfect matchings, while
\[
\dim P_3(K_6)=\binom63-\binom62=5.
\]
Thus \(n\geq7\) is the smallest uniform vertex threshold for the all-degree conclusion under \(\Delta(\overline G)\leq2\).

The exact diagnostic script in sims/check_bounded_complement_agent24.py independently expands the matching products over \(\mathbb Q\) and computes exact ranks. It confirms rank \(4\) for \(P_3\) of the triangular prism against target dimension \(5\), and checks all 29 isomorphism classes on seven vertices whose complements have maximum degree at most two: every \(k=1,2,3\) rank equals \(\binom7k-\binom7{k-1}\). The seven-vertex enumeration is a finite sanity check, not a proof of the theorem.

## Relation to the source problem and remaining work

Grinberg, Kirillov and Shapiro prove that \(k\)-saturation implies \(k\)-connectivity, that \(k\)-linkedness suffices, that \(2\)-connectivity is equivalent to \(2\)-saturation, and that a matching complement suffices in every degree. They explicitly leave open whether there is a combinatorial condition characterizing \(k\)-saturation for \(k\geq3\) (Problem 5.22). Theorem 1 extends their matching-complement result from \(\Delta(H)\leq1\) to a local-neighbourhood criterion, and Corollaries 2–3 give a bounded-degree-complement family.

This does **not** solve Problem 5.22: the condition is sufficient, not claimed necessary, and graphs with large \(\rho(H)\) remain untreated. The source's triangular-prism obstruction also shows that \(3\)-connectivity alone cannot replace a spanning criterion. Next mathematical questions are:
1. determine whether the local parameter \(\rho(H)\) can be lowered by using the matching-block structure more efficiently;
2. characterize the borderline cases \(n-k=\rho(H)+1\);
3. seek complementary necessary conditions that combine with Theorem 1 to characterize \(k\)-saturation in broader graph classes;
4. investigate whether analogous clean-block reductions yield useful criteria for other matching-restricted Specht-generator systems.

## Verification status

- The theorem and all cases are proved in the manuscript above; no finite computation is used in the proof.
- sims/DunklSaturation24.lean kernel-checks the block-count/pigeonhole step. It deliberately does not formalize the graph-to-block encoding or the polynomial Garnir identities.
- sims/check_bounded_complement_agent24.py is exact rational finite diagnostic evidence only.
- Independent reconstruction by two persistent identities and a current-literature novelty assessment are pending. This is an author-level partial theorem, not an internally verified complete solution and not a solution-count increment.
