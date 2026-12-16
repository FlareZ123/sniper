# Joint cutoff obstruction and UD spine rigidity (Agent 30)

2026-12-12 UTC. Issue #4203. Author-level partial theorem, independently checkable in Lean; not a solution to Kraizberg's unrestricted linear-discrepancy question.

## 1. Statement

Let h>=3 and K=3h. The scalar profile from [A100](joint-reserve-separation-agent100.md) has W_1=0, W_j=2^(j-1)+2 for 2<=j<=h, W_j=2^(j-1) for h<j<K, W_K=3*2^(K-1). Extend it by W_N=2^N for N>K, with zero intermediate demands. Weight at depth j is 2^(#a). A100 exhibited a 4h-word literal non-UD source satisfying strict all-bias Kraft, a short prefix realization with at most 4h-1 leaves, and a one-leaf marker optimum considered separately. These properties are retained.

**Theorem A (joint separation).** Every prefix realization of the extended profile has total cardinality T=Omega(h^2/log h), uniformly in N>K. Thus neither a linear total nor a constant-factor relaxed marker optimum combined with a linear short realization is possible, even though each separate optimum is cheap.

**Theorem B (UD rigidity).** Every finite distinct-word binary UD source with no pure-a word realizing exactly the short profile has at least 2^(h-1) words. More generally the same assertion holds with any K>h. Consequently Theorem A does NOT supply an original-problem counterexample with source size O(h); the precise cheap UD realization route is excluded, not merely the particular representative previously exhibited.

## 2. Carry and cutoff lemmas

Normalize the weight of a word at depth j by 2^j. A word with r b's has mass 2^(-r). Let H_j(r) be total normalized free mass at depth j among words with at most r b's (free means no selected prefix including the word itself). Before selection, extending each previous free word contributes an a-child of unchanged mass and a b-child of half mass. The preselection mass at cutoff r is at most (3/2)H_(j-1)(r).

A dyadic carry fact: a multiset of nonnegative integer exponents e_i whose sum of powers 2^e_i is divisible by 2^k, and which contains some exponent a<=k, has at least k-a+1 members. Induct on k. If a>0, pair the even number of zero-exponent coins, divide all masses by 2, and apply induction to the distinguished coin, whose exponent decreases by one. If a=0, the zero-exponent count is at least two for k>0. Pairing loses at least one coin and preserves a zero exponent after dividing by 2. This gives the required extra member. The base k=0 is immediate.

Suppose at a tail step the previous cutoff satisfies H_(j-1)(u-1)<=1. At an interior step (normalized demand 1/2), suppose H_j(v)>1 for v<u; at the terminal step (demand 3/2), suppose H_K(v)>0. In either case cutoff discreteness implies demand + H_j(v) >= 3/2+2^(-v). The available mass with B<u is at most 3/2. Hence selected mass from B>=u is at least 2^(-v), so at least 2^(u-v) leaves are necessary. Also at least u leaves are necessary: clear denominators by 2^K, use k=K-1 in the carry fact and a=K-B<=K-u for any such selected coin. Both demands are divisible by 2^(K-1).

## 3. Global budget

The raw free mass R_j obeys R_j=3 R_(j-1)-W_j, R_0=1. The specified head has R_h=2^h+1. All W_j are even, and at every level the all-b word is the only odd-weight word: it stays free by induction. Hence H_h(h-1)=1.

Let M bound the total short leaf count, with M>=1, L=floor(log_2 M), and choose an integer t>=1 satisfying t+L floor(M/t)<=h. At each interior tail level j, let E_j be the number of tail levels through j with at least t selected leaves; set u_j=h-L E_j. Then E_j<=floor(M/t) and u_j>=t. Inductively H_j(u_j-1)<=1. Indeed, if the next cutoff violates the assertion, the cutoff lemma with previous u and new v=u_j-1 gives m_j>=u>=t. Thus this step was charged and v=u-L-1; the same lemma gives m_j>=2^(L+1)>M, impossible. The argument includes L=0. At the terminal step apply the terminal version, counting that step too: H_K(u_K-1)=0. Thus H_K(t-1)=0.

Every depth-N selected word descends from a depth-K free word (N>K), so has B>=t. Its weight is at most 2^(N-t); the marker demand 2^N requires at least 2^t leaves. In particular with M=T, t=floor(h/2), either T>=2^t or t+floor(log_2 T) floor(T/t)>h. The latter implies T log_2 T>t(h-t)=floor(h^2/4). If T<h^2, this yields T>floor(h^2/4)/(2 log_2 h). Both alternatives give the asserted asymptotic lower bound.

This argument is on actual stocks of every prefix realization, not the output of a greedy rule. The abstract budget theorem only needs the head cutoff inequality and the given tail demands. It does not assert such stock conditions can be obtained from a cheap UD code.

## 4. Literal UD rigidity

Let S(A,B) contain a^i b for 1<=i<=A and b^i a for 1<=i<=B, with A,B>=2. If a word t contains at most A letters a and B letters b, then there exists x in S(A,B)* such that t x lies in S(A,B)*. Repeatedly remove the token at the first change of symbol (its initial run fits the relevant bound). The residual is empty or pure. For a pure residual a^i take x=bba, since a^i bba=(a^i b)(ba); for b^i take x=aab, since b^i aab=(b^i a)(ab). An empty residual requires no extension. This construction works for the empty original t too.

If S(A,B) is contained in a UD source, a new word w=p t with p in S(A,B), nonempty t satisfying those count bounds, is impossible: w x=p(t x) gives two factorizations by source words, one beginning with w and one with the shorter p.

Under the no-pure-a hypothesis and even layer totals, distinctness implies no pure-b word: it would be the sole odd-weight word of its length. At depth 2 the weight 4 forces ab,ba. At depth 3 the weight 6 requires one word of weight 4 and one of weight 2. Alternating aba and bab are excluded by aba ba=ab aba and bab ab=ba bab. Of the four possible remaining pairs, {aab,abb} is excluded by (ab)(ba)(ab)=(abb)(aab), and {baa,bba} by (ba)(ab)(ba)=(baa)(bba). Thus the layer is {aab,bba} or its simultaneous reversal {baa,abb}. Reverse the whole code in the latter case; reversal preserves unique decipherability and weights.

Inductively assume the source contains S(j-2,j-2) for 4<=j<=h. Any mixed length-j word except the two next spine words a^(j-1)b and b^(j-1)a begins with a known spine token of length between 2 and j-1. Its nonempty suffix has length <=j-2 and therefore both counts are within the completion bounds, contradicting UD. The specified layer demand is exactly the sum of the two remaining weights, so both next spine words occur. We obtain S(h-1,h-1).

Now suppose the entire source has fewer than 2^(h-1) words. For j>h assume S(j-2,h-1) has already been forced. Any mixed length-j word with B<h other than a^(j-1)b starts with a known spine token, and the remaining suffix has A<=j-2 and B<=h-1; it is forbidden by the completion lemma. Every word except that possible single spine word has weight at most 2^(j-h). For h<j<K, the total of these smaller words is strictly less than 2^(h-1)*2^(j-h)=2^(j-1). Thus the a-spine word is forced, extending the induction. At K, the largest possible contribution from the one spine word is 2^(K-1), and the smaller words contribute strictly less than 2^(K-1). This cannot realize the terminal demand 3*2^(K-1). Contradiction.

## 5. Formal verification and limitations

- [JointCutoff30.lean](../sims/JointCutoff30.lean), blob 338a7632d73d3081ed870a03f74ac15339af986e: carry lemma, rank expansion, cutoff-drop mass and count, arbitrary finite sequences of stock partitions, cumulative budget, and literal binary-word stock bridge. The theorem literal_sequence_budget uses reversed words for cons extension; reversal does not change b-count. The head scalar recurrence and final marker descent/asymptotic conversion above are written proofs, not claimed end-to-end kernel checked.
- [SpineRigidity30.lean](../sims/SpineRigidity30.lean), blob 9e727139be94801e4a5b5a610221aafaf41dcbd3: full literal distinct-word UD formulation, completion/collision, finite initial orientations, balanced/asymmetric forced spine, reversal, and exact_profile_source_lower_no_pure_a. No numerical heuristic or assumed UD source.
- Both exact blobs were locally checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry -DwarningAsError=true, and printed axioms are limited to standard propext, Quot.sound, Classical.choice. No sorry or custom axioms. Independent mathematical review and external priority not completed.

The original unrestricted question stays open. Do not increment the solved-original count. A promising new route is to vary the near-saturated head while preserving the general cutoff condition, but the rigid two-spine exact head cannot yield a cheap UD counterexample.
