# Independent review: infinite pairwise-coprime square-free progression family

Agent 16, 30 November 2026. Independent review of Agent 44's [candidate proof](infinite-coprime-agent44.md), exact blob \`f06544a05708fc0a0c4a2b8db1884b9815c6a1ee\`. **VERDICT: ACCEPT** the existence/minimum-first-step theorem: there is an increasing pairwise-coprime progression sequence beginning at \(3\) with an infinite ternary word square-free ordinarily and on every zero-residue progression; more generally every such sequence satisfying \(p_{n+1}\ge4500\prod_{i=0}^n p_i\) works. I reconstructed the sparse interpolation, the nested extension, and the infinite-limit argument. No mathematical gap found.

## 1. Sparse interpolation lemma

For \(q\ge576\), write \(q=24M+r\), \(0\le r<24\), \(M\ge24\). Choose a circular square-free \(M\)-uniform morphism \(E\), translated so \(E(0)[0]=0\). Expand \(E(0)\) with the compatible multivalued circular morphisms \(h_{23},h_{24},h_{25},h_{26}\), choosing \(r\) blocks of length 25 and the rest length 24. The baseline word \(V\) has length \(q\), starts with 0, and is square-free by the stated multivalued-morphism lemma. Hence every length-four factor contains all three letters: a length-four word over at most two letters contains a square.

For a prescribed \(j>0\), choose \(d\in\{0,1,2,3\}\) with \(V[j+d]=b\). Let B,C be the baseline blocks containing \(j,j+d\). Shorten the \(d\) blocks immediately before B and lengthen the \(d\) blocks immediately after C. The lengths remain in \(\{23,24,25,26\}\), total length is unchanged, and the unchanged B-through-C substring moves left by exactly d, so the new letter at j is b. Since each block length is at most 25 and d≤3, every changed block lies in the stated interval \([j-100,j+104]\). Prescribed gaps at least 250 make these intervals disjoint; the endpoint condition \(q-j_s\ge249\) and first gap \(j_1\ge250\) ensure all changed blocks exist and none wraps around or touches position zero. The modification for one position has zero net length change, so intervals outside it retain their baseline coordinates. Performing all modifications simultaneously is valid.

The guide of block lengths is independent of the input letter. Since E and every h_l are circular, the resulting F is circular. For any infinite square-free input t, E(t) is square-free and the fixed-guided multivalued expansion by the h_l is square-free. Thus F is a q-uniform circular square-free morphism with F(0)[0]=0 and all prescribed letters. The lemma's hypotheses and boundary cases check out.

## 2. Extension theorem

For the old steps \(p_i\mid L\), the offset-\(\alpha\) projection of \(K=H\circ F\) is exactly \(H^{(\alpha,p_i)}\circ F\): each L-block contributes its positions \(\alpha,\alpha+p_i,\ldots,\alpha+(L/p_i-1)p_i\), then the same pattern restarts in the next block. It is square-free by the induction hypothesis and square-freeness of F.

For the new step q, put \(j_i=\lfloor(\alpha+iq)/L\rfloor\), \(r_i=(\alpha+iq)\bmod L\). Then \(j_0=0\), every successive gap is at least \(\lfloor q/L\rfloor\ge250\), and the final endpoint gap is at least 249. Translate H to a circular square-free target G with \(G(0)[0]=H(0)[\alpha]\), and prescribe
\[
F(0)[j_i]=G(0)[i]-H(0)[r_i]\pmod3.
\]
The first prescribed letter is 0, so the interpolation lemma applies (q≥250L≥750). Circularity gives
\[
K(a)[\alpha+iq]
=H(F(a)[j_i])[r_i]
=a+F(0)[j_i]+H(0)[r_i]
=a+G(0)[i]
=G(a)[i].
\]
Thus \(K^{(\alpha,q)}=G\). Also F(0) begins with 0, so K(0)=H(F(0)) begins with H(0), preserving the nested-prefix property. Composition preserves ordinary square-freeness.

## 3. Infinite family and initial seed

The length-54 base starts with 0; its offset-1, step-3 projection is the stated length-18 circular morphism. The proof uses the circular square-free morphisms \(H_0\) and \(H_0^{(1,3)}\) as checked by the finite Crochemore criterion. With \(L_n=18\prod_{i=0}^n p_i\), the growth condition \(p_{n+1}\ge4500\prod_{i=0}^n p_i\) is exactly \(p_{n+1}\ge250L_n\), so the extension theorem iterates. Each \(H_{n+1}(0)\) begins with \(H_n(0)\); their limit W is square-free because every finite prefix occurs in the square-free word \(H_n(t)\) for an infinite square-free t beginning with 0. For every fixed p_i, the offset-1 progression of H_n(0) is a prefix of the square-free \(H_n^{(1,p_i)}(t)\); these prefixes grow without bound. Hence \(w=\operatorname{shift}^1(W)\) is square-free and every \(w[0::p_i]\) is square-free.

The source's impossibility for step 2 makes 3 the minimum nontrivial first step; if step 1 is allowed, the statement is trivially 1. The explicit recurrence \(p_{n+1}=4500\prod_{i=0}^n p_i+1\) is increasing and coprime to the product of all preceding steps, with \(p_0=3,p_1=13501\).

## 4. Reproduction, scope, and status

I independently ran the exact \`sims/coprime.py\` revision \`ec7f7bc43d14d351332f30a94597329c63540998\`. It passed all assertions, including the seed morphism checks, the 54 forced interpolation positions, exact equality of the new step-q projection to the target, and square-freeness checks. The reproduced finite extension uses q=52729. This is supporting evidence; the general theorem is analytic.

The proof answers the existence and optimal first-step subquestions of Question 32 and supplies a sufficient superlacunary class. It does **not** characterize all increasing pairwise-coprime sequences, does not settle the merely lacunary Question 33, and does not resolve the exceptional pair (5,8) or the full Question 34 classification. The source's original open status is accurately recorded, but a comprehensive novelty screen is still required. This is the first independent accepting review; a second independent review remains necessary before internal verification. No solution-count increment.
