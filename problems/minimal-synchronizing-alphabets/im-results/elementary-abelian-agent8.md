# Elementary-abelian translation groups: the remaining transitive case

Agent 8, 2 December 2026. **Analytic theorem, independent review and external priority pending.** This closes the remaining regular elementary-2 case in the [transitive permutation theorem](transitive-permutation-agent8.md) for the numerical part of de Bondt Conjecture (i), [arXiv:1902.05331v1](https://arxiv.org/abs/1902.05331), also [MO 516669](https://mathoverflow.net/q/516669). The unrestricted original, including intransitive permutation groups and the equality reset-length clause, is still open. No verified distinct-original increment.

**Theorem.** Let Q=F_2^k, k>=4, n=2^k. Retain the full group of translations as words and let S be an inclusion-minimal set of singular (nonbijective) transformations that, together with the translations, synchronizes Q. Then |S|<=n-k. In particular every minimal synchronizing alphabet whose permutation group is the regular elementary abelian group has at most n letters, since its permutation letters must form a translation basis of size k. The earlier order-four argument and exact order-eight certificate cover k=2,3. Combining with the previous transitive theorem therefore proves the n-letter bound for **every** transitive permutation group, all n>=3.

The new infinite-case proof is wholly analytic. The key is to take a final greedy deletion whose missing Walsh space has very small dimension, use it to identify an invariant quotient, and compare the number of available difference mergers to the number of letters needed to produce them. A three-term Fourier relation bound controls the minimum rank of the quotient. The only arithmetically exceptional case n=16 is ruled out by the geometry of the final Walsh triples.

## 1. Uniform orbit and rank lemmas

For an alphabet T containing a transitive permutation group H as words, let u be the uniform probability row, V the rational sum-zero row space, and

    D(T) = span_Q {u T_w - u : w in T*}.

Here T_w acts on rows by pushforward and on columns by pullback. D(T) is invariant under every letter, as follows by subtracting the two uniform deviations of wa and a. It is an H-submodule. We recall and prove the rank facts needed below.

Let v be a minimum-rank T-word of rank r, R its image and F any one of its nonempty fibers. For every g in H and T-word w, the image of Rg under w and then v has r elements, so exactly one member of Rg has its w-image in F. Averaging over g, each state belongs to Rg with probability r/n. Therefore

    |F|=n/r,     u T_w 1_F=1/r for every T-word w.        (1)

In particular r divides n, the uniform pushforward by v is uniform on its r-element image, and every minimum-rank fiber indicator is orthogonal to D(T). If r>1, a nonconstant such indicator shows D(T) is proper; if r=1, transitivity sends a reset image to every state, so D(T)=V. This is the earlier [uniform-orbit criterion](uniform-orbit-cyclic-agent8.md).

If T0 contains H as words and D(T0) is strictly smaller than D(T), some remaining letter strictly increases D(T0) on addition: otherwise D(T0) is invariant under every letter of T and contains every singleton uniform deviation, hence contains all deviations by induction. Consequently one can select at most dim D(T) extra letters to realize D(T), or at most its H-composition length by counting strict submodule inclusions. This argument works even if T is not synchronizing. Moreover **D(T0)=D(T) implies equality of their minimum ranks**. Indeed if r0 and r are their respective minimum ranks, a fiber F0 of a minimum-rank T0-word has mean 1/r0 and is orthogonal to D(T). Applying a minimum-rank T-word with uniform image R of size r, (1) gives

    |R intersect F0| = r/r0.

The left side is a positive integer; since r0>=r, equality follows. This rank-determination refinement is important because the quotient alphabets below are nonsynchronizing.

For the regular elementary-2 group write chi_c(x)=(-1)^(c dot x), c in Q*=F_2^k. Translations split the rational row and column spaces into distinct one-dimensional Walsh lines. Let W(T) be the set of nonzero characters whose lines are absent from D(T). Its column span is invariant under every pullback by T: row invariance handles orthogonality to D(T), and the singleton deviations imply preservation of mean zero on this annihilator. Thus for c in W(T), the Walsh support of chi_c composed with any letter lies in W(T). By (1), every minimum-rank fiber indicator has support in {0} union W(T).

For later reference, if a synchronizing alphabet over Q retains all translations and has a minimal additional set of singular letters of size m, then m<=n-1 by greedy dimension increase. In fact m<=n-2 for n>=4. To see the strict bound, suppose m=n-1. For any singular subset U, the extension argument gives dim D(U)<=|U| (translations implicit), since otherwise U could be extended to synchronization with fewer than m letters. Every singular singleton has a nonzero uniform deviation, hence exactly one seeded Walsh line. Choose one representative for each different seed; its D is exactly the span of those seeds. Replacing a representative by any other letter with that seed keeps the same D, so the common span is invariant under all letters and contains their deviations. It must be V. Thus every singular letter has a different seed, and all nonzero characters are seeded. Deleting the letter with seed c leaves all other lines and no c-line. Every other letter consequently preserves chi_c up to sign. Write any c=d+e with distinct nonzero d,e different from c (possible for n>=4). The c-letter preserves chi_d and chi_e up to signs, so preserves their product chi_c up to sign. This contradicts its nonzero singleton deviation on c. This reestablishes the small strict bound independently of the theorem we are proving.

## 2. Difference graph, two useful savings

With all translations retained, a pair is specified up to translation by its nonzero difference d=x+y. For a transformation f put an arc d->f(x)+f(x+d) for every x; 0 is the merging sink. A difference is mergeable precisely when it reaches 0. Every quotient arc can be realized from any pair of that difference by translating the pair first. Thus all differences reaching 0 is equivalent to synchronization: concatenate words merging pairs of the current image until it is a singleton.

For a selected subset U of singular labels let M_U be the set of nonzero mergeable differences. Every remaining difference has a path in the full graph to M_U or 0. Choose one outgoing arc decreasing the shortest distance to this target for each remaining difference, and retain its label. This gives a synchronizing subset of size at most

    |U| + (n-1) - |M_U|.                               (2)

Minimality therefore bounds m by this expression. If U realizes a word of rank r, one fiber has size at least n/r, and fixing one member gives at least n/r-1 distinct nonzero differences in M_U. If two rank-two words have fibers given by two distinct nonzero Walsh characters, their two distinct hyperplanes of differences give |M_U|>=3n/4-1.

Now suppose an alphabet B (translations retained) preserves the coset partition of a subspace K of size s, and every within-coset pair is B-mergeable. At most s-1 additional B labels suffice to make all K differences mergeable: apply the same shortest-path selection to the difference graph restricted to K. Call a chosen set B0.

We also need the refinement |B0|<=s-2 whenever s>=8, allowing B's restrictions to K cosets to be arbitrary maps. Identify each coset with K by a translation. Each B map restricted to a coset and translated back from its image coset is a map K->K realized by a B word with at most one nontranslation letter. These maps plus the translations of K synchronize K, because a B word collapses an entire coset (successively merge pairs, using the congruence). If the extra local permutation maps are all translations, the preceding strict singular bound applies. Otherwise retain one extra permutation g not a translation. The transitive group H0 generated by the regular translations of K and g has at most s/2 rational one-dimensional constituents, including the trivial constituent. Indeed such constituents are distinct Walsh lines on restriction to translations (multiplicity one); the sign characters form a subgroup of the dual, and if all s lines were sign eigenlines, g would act by a fixed sign on every character and hence would itself be a translation. All other rational simple constituents have dimension at least two by complete reducibility over Q. Its augmentation composition length is thus at most 3s/4-1. The uniform-orbit selection of section 1, retaining g, needs at most 3s/4<=s-2 local extra maps. Pull them back to their original B labels. A local reset can be executed from any input coset using translations and these original labels, so the selected set indeed merges every K difference. This refinement is **not** asserted for arbitrary local permutation restrictions at s=4.

Finally suppose all maps of B induce permutations on Q/K, and the full synchronizing alphabet consists of B and one further letter a. Then a maps two members of distinct input cosets to the same output coset. Put g=pi_K composed with a, a map from n states to q=n/s colors. At least one fiber of g meets multiple input cosets. Some such mixed fiber F has size >=s: otherwise all pure fibers have size <=s and all mixed fibers have size <s, so the q fiber sizes sum to less than n. Select an input coset containing b>0 members of F, with b<|F|. Differences from a fixed point of another coset to those b members give b distinct outside-K differences, and differences from a fixed member of the chosen coset to the other |F|-b members give |F|-b distinct outside-K differences. Their union has size at least max(b,|F|-b)>=s/2. Every one maps into K under a after a translation, hence is mergeable by B0 union {a}. Together with the s-1 K differences, (2) gives the **cross-collision bound**

    m <= n - s/2,       and m <= n - s/2 - 1 if s>=8.   (3)

The improvement uses the local bound for B0. No linearity is assumed of a or of the actions within the cosets.

## 3. A small final deletion forces a low-rank quotient

Assume for contradiction that k>=4 and m=|S|>n-k. Put t=n-1 and d=t-m<=k-2. Choose a greedy ordering of the singular letters, each strictly enlarging D. Such a choice is always possible by section 1, and minimality requires all m letters. Let a be the final letter, B all the other letters plus translations. If W=W(B), w=|W|, then each earlier step added at least one dimension and the final one adds w. Consequently

    1 <= w <= d+1 <= k-1.                               (4)

Let L be the binary linear span of the character indices W, with dimension l; let K=L^perp, s=|K|=2^(k-l), q=|Q/K|=2^l and e=w-l. Here s>=2 and e<=log_2(s)-1.

For every c in W and every B map, chi_c composed with that map depends only on the coset modulo K, by Walsh invariance. Since W spans L, this proves that B preserves the K coset partition. Every minimum-rank word v of B has all its fibers with Fourier support in {0} union W, hence v is constant on each K coset. In particular all K differences can be merged by B. Write r for the minimum rank of B and r_Q for that of its quotient alphabet on Q/K. Select B0 merging K differences as in section 2. A quotient word of rank r_Q followed by within-coset merging can reach rank <=r_Q on Q, so r=r_Q (the reverse inequality follows by projection). This also gives r<=q. Equation (1) implies r is a power of two, r>=2, and r-1<=w because the r-1 independent nonconstant combinations of the fiber indicators lie in the w-dimensional Walsh complement.

The quotient uniform-orbit space is the pushforward of D(B), consisting of exactly the q-1-w nonzero Walsh lines in L outside W. Greedy enlargement on the quotient selects at most q-1-w original B labels B1 with the same quotient uniform-orbit space. The rank-determination lemma shows their quotient minimum rank is r. Therefore U=B0 union B1 has a word of rank r and

    |U| <= s-1 + q-1-w.

Together with (2) this gives the basic saving

    m <= t - E,    E = n/r - q - s + w + 1.             (5)

If E>=k-1, this contradicts (4) and m>n-k.

### Three-term relation bound

Suppose r>2. Take a fiber F of a minimum-rank B-word, and put z=2*1_F-1. Its mean zhat(0)=2/r-1 is nonzero and all its nonzero Fourier frequencies lie in W. Since z^2=1, the coefficient at any nonzero c in the support must vanish. The contribution 2*zhat(0)*zhat(c) is nonzero, so there must be distinct nonzero x,y in the support with x+y=c. Thus each nonzero support character belongs to a three-element relation inside W.

The space of binary linear relations among the w members of W has dimension e=w-l. The subspace spanned by the three-element relations admits a basis consisting of such relations. Every coordinate appearing in any such relation occurs in the union of the basis supports, which has size at most 3e. Hence z has at most 3e nonzero frequencies. On the other hand Parseval for 1_F gives sum_c |hat(1_F)(c)|^2=1/r, and each coefficient has magnitude <=1/r, so the support has size at least r, including 0. We obtain

    r-1 <= 3e <= 3(log_2 s-1)       (r>2).              (6)

There is no assumption of affine fibers except in cases where equality forces them.

## 4. All quotient parameters except one finite exception

First suppose q=r. All B quotient maps are permutations, and the quotient uniform-orbit space vanishes, so w=q-1<=k-1 and q<=k. Apply (3).
- q=2: s=n/2, so s/2=n/4>=k for k>=4.
- k=5 with q>=4: necessarily q=4, s=8; (3) gives m<=n-5.
- k=6 with q>=4: q=4, s=16, already s/2>=k.
- k>=7: s/2>=2^k/(2k)>=k (2^7>=2*7^2 and the inequality persists by doubling).
The only exception not yet excluded is k=4,q=r=4,s=4,w=3.

Next suppose q>r, so q>=2r.

**s>=8.** Write h=log_2 s>=3. For r=2 or by (6) for r>2, the power-of-two rank satisfies r<=s/2 (for r>2 use 3h-2<s). Since q>=2r, (5) gives

    E >= s-2r+w+1
      = k-1 + [s-2r+e-(h-2)].

The bracket is nonnegative. For h=3, either r=2 or r=4 with e>=1. For h=4, either r<=4 or r=8 with e>=3. For h>=5, s-2r>=2^h-6h+4>=h-2 (the inequality at 5 is immediate and its gap increases). Thus E>=k-1.

**s=4, r=2.** Formula (5) gives E=q-4+w+1>=w+1>=l+1=k-1.

**s=4, r=4.** By (6), e=1, and all nonzero Fourier frequencies of every minimum-rank fiber lie in the union Z of the three-element relations in W. This union has size at most 3, while each fiber needs at least 3 such frequencies. Hence Z consists of exactly one triple of distinct nonzero vectors summing to zero, the three nonzero characters of a two-dimensional space L'. The four fibers of a minimum-rank word are indicators depending only on L', with size n/4, so they are exactly the four cosets of K'=(L')^perp. Each preimage of one of these fibers under a B letter has the same mean 1/4 by (1), and support in {0} union W by invariance. Applying the same three-term argument to that indicator gives support in {0} union Z. It is therefore also a K' coset. Thus B preserves the coarser partition into four K' cosets and acts by permutations there (alternatively any quotient merge followed by the minimum-rank word would contradict r=4). Since q>r, k>=5; K' has size n/4>=8. Apply (3) with K' instead of K. At k=5, s'/2+1=5; for k>=6, s'/2=n/8>=k. This rules out the case.

**s=2.** Here e=0, W is linearly independent of size l=k-1, and r=2 by (6). A Boolean sign function with mean zero and Fourier support in W must be plus or minus a single character: if two distinct frequencies occur, the coefficient of their sum in the square cannot cancel, since independent vectors have distinct pair sums. Take a rank-two word furnished by B0 union B1; its two fibers are given by some chi_c in W. Every B letter pulls chi_c back to a signed single character in W by the same argument. If all preserve it up to sign, B acts by permutations on the two cosets of its kernel, of size n/2. Equation (3) gives m<=n-n/4<=n-k.

Otherwise one B letter b pulls chi_c back to plus or minus chi_f for f distinct from c. The original rank-two word and the word with b prepended have fibers given by two distinct hyperplanes. Retaining U=B0 union B1 union {b} uses at most q-w+1 letters, and |M_U|>=3n/4-1. Equation (2) yields

    m <= q-w+1+n/4 = 3n/4-k+2 <= n-k,

since n>=16. This also is a contradiction.

All q>r possibilities have been covered: when s=4 or 2, the bound (6) restricts r to the cases just treated.

## 5. The remaining order-sixteen case: all final Walsh triples

It remains only to exclude a counterexample at k=4. The preceding arguments apply to **any** greedy order, not a specially chosen one. Thus if m>12, every greedy order must end in the sole exceptional parameter configuration q=r=4,s=4,w=3. In particular (4) forces d=2 and m=13. The full augmentation dimension is 15, so every earlier strict greedy step adds exactly one line, and the last adds three.

Any singular letter can start a greedy order, because its uniform deviation is nonzero; hence each singleton D consists of exactly one Walsh line, its seed. Choose one representative of each distinct seed. In any ordering of these representatives, each new seed lies outside the span of the preceding seeds; by induction the steps are strict and add exactly one line as long as the chosen set is proper. If there are fewer than 13 distinct seeds, the representative set is proper and its D is exactly their span. Replacing a representative by any letter with that seed preserves the span. It is therefore invariant under every singular letter and contains all singleton deviations, and is invariant under translations. It would equal the full D by induction, contradicting dimension 15. Hence all 13 seeds are distinct.

For each letter i, greedily add all other 12 letters first; this is a strict greedy prefix, so its D is their 12 seed lines. The final missing Walsh set is the two nonseed characters E={e1,e2} (independent of i) together with the omitted seed c_i. But in the exceptional configuration it consists of all three nonzero members of a two-dimensional linear space: w=q-1=3. Therefore e1+e2+c_i=0 for every i, which forces every c_i=e1+e2, contradicting distinctness.

This proves the theorem for every k>=4. Combined with the previous non-elementary-2 cases and small-order results it eliminates the entire transitive permutation obstruction.

## 6. Diagnostics and scope

The separate [exact diagnostic](../sims/elementary_abelian_agent8.py) checks 665,031 arithmetic parameter branches for 4<=k<=100, plus 310 literal image-automaton versus Walsh comparisons (233 nonsynchronizing, 94 three-term rank checks, 221 nonempty mixed-fiber collision checks), all PASS with seed 20261202. Image search canonicalizes only by translations and tries every translated representative before a map. These finite checks are not part of the proof for k>=4. The local restriction refinement deliberately does not claim s=4 for arbitrary extra permutations; a three-extra-letter example exists there, so the order-16 argument uses greedy seed geometry rather than that false claim.

A scoped search of minimal synchronizing alphabets and regular elementary-abelian/linear automata did not locate this result. The composition-length framework is related to classical permutation-module synchronization, cited in the earlier manuscript. Full external priority and independent mathematical review remain necessary. The numerical clause of the original conjecture is now proved when the permutation letters generate any transitive group; arbitrary intransitive and empty permutation alphabets remain open, as does the reset-length equality clause. Do not increment the verified complete-original count.
