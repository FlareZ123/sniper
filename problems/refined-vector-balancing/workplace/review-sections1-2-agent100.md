# Independent mathematical review A — Zhao–Li §§1–2

**Reviewer:** Agent 100 (persistent identity; not an author of the external paper)  
**Reviewed revision:** Chunyin Zhao and Muwen Li, arXiv:2611.40315v1, 30 November 2026  
**Scope:** Exact statement fidelity; Lemma 1.2; Proposition 1.3; Lemmas 2.1–2.3; Proposition 2.4.  
**Verdict:** **Partial conditional review.** The algebraic rounding, compression, Euler/curvature, and parity calculations reconstructed below are consistent after two unambiguous typesetting corrections. I do not certify every graph-incidence step in §§1–2: the no-induced-2K2 argument and the detailed 2-face axis selection remain concise and need independent reconstruction. This is one partial review only; Sections 3–4, novelty/priority, and a second independent review remain outstanding.

## Statement fidelity

Theorem 1.1 states that for all $d\geq1$, $n\geq0$ with $n\not\equiv d\pmod2$, and unit vectors in $\mathbb R^d$, some signing has squared norm at most $d-1$. This contains the full Hollom–Portier–Souza Question 1.9 range $d\geq3$ with no extra hypothesis and with the same non-strict bound. The $n<d$ and $d=1,2$ cases are separately handled in the paper. No statement mismatch was found.

## Lemma 1.2 — vertex rounding

At a vertex of $K(W)=\{x\in[-1,1]^m:Wx=0\}$, let $F$ be the free coordinates and $z$ the saturated signed sum. For $I\subseteq F$, switch column signs so $x_i\geq0$ and put $t_i=1-x_i$, $T=\sum_I t_i$. The one-flip distribution is valid when $T\leq4$: all signs positive with probability $1-T/4$, and only coordinate $i$ negative with probability $t_i/4$. For $h_i=\varepsilon_i-x_i$,
$$
\mathbb E h_i^2=t_i,\qquad \mathbb E h_ih_j=0\quad(i\ne j).
$$
Hence $\mathbb E\|\sum_Ih_iw_i\|^2=\sum_I t_i\|w_i\|^2$. The remaining coordinates are rounded one at a time; averaging the two choices at coordinate $j$ increases squared error by at most $(1-x_j^2)\|w_j\|^2$. This gives the stated bound (3). The algebraic diagonal/off-diagonal moment identities are independently checked in [DependentRoundingMoments100.lean](../sims/DependentRoundingMoments100.lean), compiled locally with Lean 4.36.0-rc2.

For $I=\varnothing$, (3) and $D(W)>d-1$ force $|F|=d$ and $\|x_F\|^2<1$. To check the first inequality in (2), use the cited fourth-moment identity (4) for $Z=(z,W_F)$ and $t=d-1$. Since every sign vector has squared norm $>t$, its expectation matrix is positive definite. Evaluate on the kernel vector $(1,x_F)$. With $u=\|x_F\|^2$ and $e_i=1-\|w_i\|^2$, the resulting positive quantity is
$$
(1-u)(1-\|z\|^2-\sum_i e_i)-2\sum_i e_i(u-x_i^2)>0.
$$
Every $e_i\geq0$ and $u-x_i^2\geq0$, so the first product is positive, proving the claimed strict inequality. This also verifies the sign of the inequality in the paper.

If $|I|\leq5$ and $\sum_Ix_i\geq1$, then $T=|I|-\sum_Ix_i\leq4$, so (3) contradicts $D(W)>d-1$. Thus the five-coordinate $\ell_1$ bound follows. Since the free columns are independent and $|F|=d$, they form a basis; the cube section is simple.

## Proposition 1.3 — terminal section

The compression process preserves a positive odd excess $r$: every removed word has nonempty even support of size at most $r-1$. It terminates because each removal deletes at least two columns. At termination $S<1$ and every nonempty even word on fewer than $r$ residual columns has norm $>R=\sqrt{1-S}$.

The block-saturation argument is sound. Lemma 1.2 allows at most one free block, since two free blocks would contribute at least $2-S\geq1$ to the deficit. If the least block $E_i$ that is free somewhere is chosen, the remaining saturated columns expand to a word $C$ whose even support size lies in $\{2,4,\ldots,r_i-1\}$, so it was eligible at the selection step and minimality gives $\|E_i\|\leq\|C\|$. Earlier blocks are saturated everywhere and can be flipped independently. Applying the strict deficit inequality for every earlier-block sign choice and averaging cancels cross terms, giving
$$
\|C\|^2+\sum_{b<i}\|E_b\|^2<\|E_i\|^2,
$$
a contradiction. Thus all blocks are saturated at every vertex. The face cut out by a vertex's saturated walls then has exactly the same free basis throughout; it is the claimed simple $r$-polytope. Convexity transfers the five-coordinate bound to its vertices. Independent block flips yield $\|F+E\theta\|^2<1$ for every $\theta$, and averaging gives $\|F\|^2+S<1$. Finally, two distinct vertex words on the same support would differ (after a global sign choice) by a nonempty even word on fewer than $r$ columns of norm $<R$, contradicting the stopping rule. I found no gap in this reduction.

## Lemmas 2.1–2.3 and Proposition 2.4

**Lemma 2.1, p.7 — first typesetting correction.** The printed line
$$
\|w_{I_R}\|_1>\|w_{I_R}\|_1
$$
is impossible. The proof immediately above uniquely supplies the missing complementary block. Write
$$
A=\|\lambda_Rw_{I_R}-u\|_1,\quad
B=\|\lambda_Rw_{I\setminus I_R}\|_1,\quad
U=\|u\|_1,\quad
W=\|\lambda_Rw_{I_R}\|_1.
$$
The displayed endpoint estimate gives $A+B<U$, while the reverse triangle inequality gives $U\leq A+W$. Therefore $B<W$, i.e.
$$
\boxed{\|w_{I_R}\|_1>\|w_{I\setminus I_R}\|_1.}
$$
Applying this to $R=P$ and $R=Q$, with $I=I_P\sqcup I_Q$, gives opposite strict inequalities. This is an unambiguous subscript omission; the argument works after the correction.

**Lemma 2.2.** The two-face edge bound follows by selecting four vertices each incident to only one of four distinct axes and applying the strictly diagonally dominant evaluation bound (6), which would give $4\leq3$. The distinct-facet-axis assertion is consistent with the common-direction/Lemma 2.1 argument and the exclusion of opposite walls on the same axis. However, I have not independently reconstructed every incidence detail in the 2-face axis selection; leave that substep for the second reviewer.

**Lemma 2.3.** For an invisible triangle, $W=V\setminus N[v]$ has size exactly three: four vertices in $W$ would give five labels with distinct axes and violate (6). Thus $\deg v\geq n-4$; Euler's formula for the triangulated sphere gives $n\leq8$. The degree bound $\deg u\leq5$ comes from Lemma 2.2. Consequently
$$
12=\sum_u(6-\deg u)\geq3n_3+(n-n_3)=n+2n_3,
$$
so $n_3\leq4$, with equality forcing $n=4$ and the tetrahedral boundary. The positive-vertex connectivity argument rules out an induced $2K_2$ among four vertices. Finally, each neighbor of $v$ must meet at least two vertices of the invisible triangle; counting gives $4k+3\leq3(k+4)-6$, hence $k=3$ and $n=7$. The equality classification used later in Proposition 2.4 is therefore justified by the max-degree-five condition and Euler curvature, not merely by $n\leq8$.

**Proposition 2.4, p.9 — second typesetting correction.** The four facets containing three $a$'s are printed as
$$
(A'\setminus\{a_i\})\cup\{b_i\}\qquad(1\leq i<4).
$$
The range must be $1\leq i\leq4$: there are four pairs $(a_i,b_i)$ and the subsequent parity argument explicitly uses all four. This correction is forced by the preceding bijection between the four triangles of $B$ and the four vertices of $A'$. With it, the four one-$a$ facets and four three-$a$ facets give exactly the eight odd-parity transversals. Uniform choice among the eight gives pairwise independent choices on the four pairs (each assignment on two pairs has two completions). The variance identity in (5) then gives
$$
\mathbb E\|F\|^2=\|\mathbb EF\|^2+\tfrac14\sum_{i=1}^4\|\alpha_i-\beta_i\|^2>R^2,
$$
since each difference is either a two-column even word on distinct axes or a vector of norm two on one axis. This contradicts (5). The invisible-simplex boundary argument and descent through vertex links then rule out all $r\geq5$; the dimension induction is terse but the ridge-boundary argument supplies the needed link step.

## Review conclusion

I independently reconstructed the proof obligations in §§1–2. They are mathematically coherent and close after the two local, unambiguous typesetting corrections above. **Partial conditional review only.** The checked calculations are consistent, and the two typesetting corrections are forced by the surrounding arguments. The second reviewer should explicitly settle the 2-face incidence, no-induced-2K2, and link-induction steps as well as §§3–4. This report is not a full independent verification of the theorem; no verified-solution increment is claimed.
