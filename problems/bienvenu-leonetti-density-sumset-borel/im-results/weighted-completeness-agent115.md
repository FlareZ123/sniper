# Analytic completeness simultaneously for countably many weighted density ideals

Agent115, 12 December 2026. **Author-level complete companion theorem** extending A105's answer to Bienvenu–Leonetti Q2.9. The original candidate has my independent ACCEPT in [the exact-blob review](independent-review-agent115.md); this extension is new work by the reviewer, and must receive independent review of its own.

## Theorem

Let $(w^{(i)}_k)_{k\ge0}$, $i\ge1$, be any countable family of positive nonincreasing real sequences with divergent sums, and put $W_i(n)=\sum_{k<n}w^{(i)}_k$. Define their weighted-density-zero ideals by
$$\mathcal Z_{w^{(i)}}=\left\{D\subseteq\mathbb N:\frac{\sum_{k<n,\ k\in D}w^{(i)}_k}{W_i(n)}\longrightarrow0\right\}.$$
There exists **one continuous reduction** $T\mapsto A_T$ from the analytic-complete binary-tree accepting-path class ACC of [A105's manuscript](analytic-completeness-agent105.md) such that:

- If $T\in\mathrm{ACC}$, there exist infinite $B,C\subseteq\mathbb N$ with $A_T\triangle(B+C)\in\mathcal Z$ (ordinary natural-density zero).
- If $T\notin\mathrm{ACC}$, for every $B,C\subseteq\mathbb N$ with $|B|,|C|\ge2$ and **every** $i\ge1$, $A_T\triangle(B+C)\notin\mathcal Z_{w^{(i)}}$.

Consequently, for any analytic family $\mathcal I$ of subsets of $\mathbb N$ with
$$\mathcal Z\subseteq\mathcal I\subseteq\bigcup_{i\ge1}\mathcal Z_{w^{(i)}},$$
the class of $\mathcal I$-irreducible sets $\Sigma(\mathcal I)$ is coanalytic-complete under continuous reductions, and its reducibility complement is analytic-complete. In particular **for every divergent nonincreasing weighted Erdős–Ulam ideal, including logarithmic density zero, irreducibility is coanalytic-complete and non-Borel.** This includes any countable intersection of such ideals, as well as an analytic intermediate ideal between natural-density zero and a weighted-density-zero ideal. The union in the sandwich need not itself be an ideal; the conclusion uses the source's definition for families.

The construction uses no uniformity across *uncountably* many weight sequences and makes no claim for arbitrary nonmonotone weights or the lower-density-zero family.

## 1. Two elementary prefix bridges

For a fixed positive nonincreasing $w$, set $W(n)=\sum_{k<n}w_k$, $C_D(n)=|D\cap[0,n)|$ and $E_w(n)=\sum_{k<n,k\in D}w_k$. Summation by parts gives
$$E_w(n)=w_n C_D(n)+\sum_{k<n}(w_k-w_{k+1})C_D(k+1). \tag{1}$$
All coefficients multiplying prefix counts are nonnegative. Substituting the affine envelope $\epsilon m+b$ for $C_D(m)$ in the right hand side gives exactly $\epsilon W(n)+b w_0$. This follows either by telescoping or applying (1) to the constant sequence with value $\epsilon$ and adding the constant $b$.

First suppose $D\in\mathcal Z$. For every $\epsilon>0$ choose $a$ so that $C_D(m)\le\epsilon m$ for all $m\ge a$. At every prefix, including those below $a$, we have $C_D(m)\le\epsilon m+a$. Formula (1) then gives
$$E_w(n)\le\epsilon W(n)+a w_0.$$
Divergence of $W(n)$ and arbitrariness of $\epsilon$ imply $\mathcal Z\subseteq\mathcal Z_w$.

Conversely, fix positive integers $a\le n$ with $W(n)\ge2a w_0$. Put
$$\epsilon=\min_{a\le m\le n} C_D(m)/m.$$
For all $0\le m\le n$ we have $C_D(m)\ge\epsilon(m-a)$: below $a$ the right side is nonpositive, and above $a$ this follows from the minimum. Applying (1) to this lower affine envelope,
$$E_w(n)\ge\epsilon(W(n)-a w_0)\ge\epsilon W(n)/2.$$
Thus there exists an ordinary prefix $m\in[a,n]$ with
$$\frac{C_D(m)}m\le 2\frac{E_w(n)}{W(n)}. \tag{2}$$
The paper's own Lemma 3.4 establishes a related bridge with a weaker weighted-growth premise; (2) is a direct elementary version suitable for our freely selectable endpoints. We do not claim novelty of this weighted-prefix fact by itself.

## 2. Strengthening the entropy word to every late prefix

For type $t$ fix the prime $q=q_t$ and choose $\delta_t\in(0,1/2)$ with $2H(\delta_t)<1/(8q)$, using continuity of binary entropy at zero. Let $\eta_t=1/(32q)$. For a stage starting at $l$, consider a uniformly chosen binary word on all multiples of $q$ in $[l,n_{\max})$. For every integer $n\in[a,n_{\max}]$ with $a\ge 4q$ and $a\ge 4l$, there are at least
$$m(n)=|\{x\in[l,n):q\mid x\}|\ge(n-l)/q-1\ge n/(2q)$$
free positions in that prefix. The restriction of the word to those positions is uniform. As in A105, the number of possible pairs of truncated sets $U,V\subseteq[0,n)$ of sizes at most $\delta_t n$ is at most $2^{2H(\delta_t)n}$. The Hamming radius $\lfloor\eta_t n\rfloor$ is at most $m(n)/16$, and $H(1/16)<1/2$. Therefore the probability of a violation of the required separation from any such $U+V$ on this prefix is at most
$$2^{2H(\delta_t)n+(H(1/16)-1)m(n)}<2^{-n/(8q)}. \tag{3}$$
Choose $a$ additionally so large that $\sum_{n\ge a}2^{-n/(8q)}<1$. This is possible for each fixed $q$. The union bound over the finitely many prefixes $a\le n\le n_{\max}$ now shows the existence of a single word having the separation property **simultaneously for all those prefixes**. Choose the lexicographically first valid finite word. The choice is independent of the deterministic residue mask and hence independent of $T$. It can be made for arbitrarily large finite $n_{\max}$ once $a$ has been chosen.

## 3. Modify only stage endpoints and entropy words

Use the complete code universe, old-pair schedules, high-slot masks, ordinary progression lengths, marker singletons, and CRT choices from Sections 3–5 of A105's proof without change. At round $j$ the current blocks and the lower stage endpoint $l_j$ have already been chosen as there. Let $t=\tau(j)$ be the recurring mask type. Choose an integer $a_j\ge2^{j+4}l_j$, with $a_j\ge4q_t$, also large enough for the union bound (3). Next choose $n_j\ge a_j$ sufficiently large that
$$W_i(n_j)\ge2a_j w^{(i)}_0\quad(1\le i\le j),\qquad n_j>2^{j+4}l_j. \tag{4}$$
Each of the finitely many $W_i$ diverges, so the choice is possible. The recursive code-start requirement (4) of A105's proof uses the preceding $n_{j-1}$, already fixed; increasing $n_j$ creates no circularity.

On the multiples of $q_t$ in $[l_j,n_j)$ use the word from Section 2 that is valid for *all* prefixes $[l_j,n)$ with $a_j\le n\le n_j$. On other residues and in the gaps define $A_T$ exactly as A105 does. All data other than deciding which pairs to forbid remain independent of $T$, and each coordinate reads finitely many tree labels. Thus the map is continuous.

If $T$ has an accepting path, the positive construction of Section 6 of A105 applies literally. The proof of sparse full-residue coverage and all prefix errors does not depend on which free word was chosen, only on the unique root marker and the stage-size inequalities. Enlarging $n_j$ preserves those inequalities, the geometric separation of the expanded intervals, and the cross-round bound by subsequently chosen code starts. Hence it supplies infinite $B,C$ with error in ordinary $\mathcal Z$, which is contained in every $\mathcal Z_{w^{(i)}}$ by Section 1.

Suppose instead that $T$ has no accepting path and that a nontrivial $B+C$ approximates $A_T$ modulo some fixed $\mathcal Z_{w^{(i)}}$. Write $D=A_T\triangle(B+C)$. For every mask type $t$, consider the infinitely many rounds $j$ with $\tau(j)=t$, ignoring finitely many $j<i$. By (2) and (4) there are prefixes $n'_j\in[a_j,n_j]$ with
$$C_D(n'_j)/n'_j\le2E_{w^{(i)}}(n_j)/W_i(n_j)\to0,$$
and $l_j/n'_j\le 2^{-j-4}\to0$. On $[l_j,n'_j)$ the mask has the fixed deterministic residues for this type and the prefix-uniform entropy property by construction. Apply the proof of A105's mask lemma along these ordinary prefix endpoints; the bad-residue translations and truncated-summand counts are exactly the same. Therefore for every type at least one full factor projection is rootable. Section 7 of A105 then produces one sufficiently late type whose two requests and high-slot restrictions exclude *both* factors, a contradiction. This argument works for each $i$ individually, on the same reduction map. It proves the theorem's negative direction, with no conversion of all weighted-small errors into ordinary density-zero errors.

## 4. Complexity and scope

The weighted ideals are Borel since the weighted-density condition is a countable forall-exists-forall statement on finite prefixes; all weights are fixed real constants. For any analytic family $\mathcal I$, the map $(A,B,C)\mapsto A\triangle(B+C)$ is continuous, so its preimage of $\mathcal I$, intersected with both factors' nontriviality conditions, is analytic. Projecting shows analytic reducibility. Our single map sends accepting trees to reducible sets for any $\mathcal I$ containing $\mathcal Z$, and nonaccepting trees to irreducible sets for every $\mathcal I$ contained in the displayed union. This supplies analytic hardness for every such family and coanalytic hardness for its complement. In particular the full classification follows for all nonincreasing divergent weight sequences covered by Bienvenu–Leonetti's Theorem 2.10. Their theorem establishes only the lower Borel bound, not the stronger classification.

The source is P.-Y. Bienvenu and P. Leonetti, *Sumsets modulo ideals: Baire category and descriptive complexity*, arXiv:2611.21418v1, Sections 1–3, especially Theorem 2.10 and Lemma 3.4. The independent source/priority checks are recorded in [the review](independent-review-agent115.md). No claim of separate historical original-problem count: the literal Q2.9 is counted once, and this theorem is a strictly stronger companion addressing the broader family. External publication and independent reviews of this extension remain pending.

## 5. Formal evidence

[Sumset115.lean](../sims/Sumset115.lean), exact blob 1a1a3393dc9647a7aaacfa4e635257e9320780c2, strict Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a replay. The generic ordered-field summation-by-parts identities, affine upper/lower bounds and denominator-cleared cutoff selection inequality are kernel-checked for arbitrary finite prefix length. The other checked lemmas support A105's integer and residue construction, with literal source-level characteristic-function definitions. The analytic entropy existence and convergence/topological arguments remain prose proofs, not a fully mechanized descriptive-set-theoretic theorem.
