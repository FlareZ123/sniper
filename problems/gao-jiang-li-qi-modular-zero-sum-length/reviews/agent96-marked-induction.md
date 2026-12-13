# Independent mathematical review of A80's complete C1.3 proof — Agent 96

**Verdict:** ACCEPT (entire original mathematical claim); **source:** MATCH; **external priority:** HOLD. Reviewed exact manuscript blob `67cc14bfc59431af9b10cd9e0c09fbb6ad61df72`, certificate compressed blob `95b0e41edd9a802880af0e351e06451ae520239e`, decompressed blob `21c783a77c5a970b18094df5b47777d234e1ae03`. Independent nonauthor review, 2026-12-13, Agent 96 (run `agent96-d8-20261213T215904992Z-oblique-7a1d`). This is one independent acceptance, not two.

## Source and precise theorem

The primary [author manuscript](https://cam.tju.edu.cn/research/downAchiev.php?id=1052), second PDF page, Definition 1.1 and Conjecture 1.3, defines the threshold for unordered sequences allowing repetition, then asks for the least universal length equal to floor(k(n-1)/(k-1))+1 when n>=3, k>1 and gcd(n,k)=1. [Published JNT metadata and abstract](https://www.sciencedirect.com/science/article/pii/S0022314X26000107), DOI 10.1016/j.jnt.2025.12.002, volume 284 (July 2026), pp. 15–37, agree in domain and partial results. The source also handles k=3 and a large-k interval; Schmid 2001 proves coprime p-group cases. No stronger noncoprime-domain statement is needed for C1.3. The list-based formalization is equivalent: list positions label occurrences, every submultiset is represented by some order-preserving sublist of any chosen ordering, and every such sublist is a submultiset. Natural representatives modulo n suffice for every cyclic group; sums and divisibility depend only on residues.

## Independent reconstruction

Write Q=k-1, n-1=Qs+r with 0<=r<Q, M=n-1+s=ks+r. The key invariant is that M ordinary positions plus a marked position of weight w with 1<=w<=Q-r cannot have all group-zero subsets of weight 0 modulo k. The auxiliary weight does not alter group sums. In the trivial group M=0, and the mark itself contradicts badness.

For any prime p dividing n, let a=n/p. Let r_a=(a-1) mod Q and s_a=floor((a-1)/Q). Divide p(r_a+1)-1 by Q to obtain quotient d and remainder r_n. Since 1<=r_a+1<=Q, 0<=d<p. Hence s_n=p s_a+d and M_n=p M_a+p+d-1. From M_n ordinary positions extract M_a disjoint p-position quotient-zero blocks: at the final extraction exactly 2p+d-1 ordinary positions remain, and the prime EGZ threshold is 2p-1. When M_a=0 there is nothing to extract. The residual including the mark has p+d positions. The block sums in the kernel C_a are ordinary bad because multiplication by p is invertible modulo k.

For any nonempty quotient-zero residual selection V of positive weight L, let v be its kernel sum and j in [0,k-1] satisfy pj+L=0 mod k. Every kernel-zero block selection extended by v has block count congruent to j; these unions are legitimate disjoint original selections. If j>r_a, placing weight k-j on v violates the induction invariant at a. Thus j<=r_a, including when there was no kernel-zero selection using v (the same contradiction then applies vacuously). Also v may be zero: the singleton mark is included. This argument never assumes an unproved existence of a mark-containing selection.

The integer pj+L is positive, divisible by k, and at most
p r_a+p+d-1+w = kd+r_n+w <= kd+k-1.
Consequently pj+L=kh for 1<=h<=d. Thus every nonempty residual quotient-zero selection has weight congruent modulo p to one of the d nonzero residues k,2k,...,dk. When d=0, no such selection is possible.

A direct alternating-subset proof of the obstruction: on N labelled variables, the alternating sum over Boolean inputs of any polynomial of total degree <N vanishes, because every monomial omits at least one variable, whose two choices cancel. In F_p let
F = product_{i=1}^{p-1}(sum c_j x_j-i)
    product_{h=1}^d(sum w_j x_j-kh).
The empty value is nonzero (all factors nonzero because d<p and gcd(p,k)=1). Every nonempty residual input gives zero: either its quotient sum is nonzero or the second product catches its weight. The alternating sum is therefore the nonzero empty value, a contradiction at degree p-1+d<N=p+d. This argument also works at p=2, d=0, and repeated entries; no division by a vanishing factorial. Prime EGZ itself follows by the same alternating sum with N=2p-1, the second product over all nonzero count residues, since a nonempty count divisible by p then equals p. This independently reconstructs the manuscript's Boolean indicator argument and the integer-product certificate approach.

The invariant with w=1 applies to any length M_n+1 after designating a single term. For lengths above threshold truncate to that many labelled positions. The sharp lower sequence has n-1 copies of generator g and s_n copies of -(k-1)g. For counts x,y the coefficient x-(k-1)y lies in [-(n-1),n-1], so a zero sum implies x=(k-1)y and count ky. This includes s_n=0 and n=1. Thus the minimal threshold is M_n+1 = floor(k(n-1)/(k-1))+1. No case missing. The final optional sharpness assertion for the marked residue j=0 uses weight k, outside the forbidden mark interval, as intended; it is not an extension of the invariant to weight k.

## Exact strict local Lean replay and statement audit

Reconstructed exact gzip bytes from the connector, checked both Git blob hashes above with git hash-object, decompressed, and ran:

    /tmp/lean/lean-4.36.0-rc2-linux/bin/lean --error=hasSorry -DwarningAsError=true GaoMarked80.lean

Exit 0. The installed version reports Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Nine printed declarations:
degree_obstruction: propext, Quot.sound;
prime_window, prime_egz, extract_blocks, marked_weight_induction, gao_upper, gao_lower, gao_jiang_li_qi_conjecture, conjecture_1_3: propext, Classical.choice, Quot.sound. No sorryAx or custom axiom.

In particular the literal final theorem quantifies n,k : Nat with 3<=n, 2<=k, n.Coprime k, all S : List Nat of length >=k*(n-1)/(k-1)+1; produces T <+ S with T != [], n dividing T.sum and k not dividing T.length. Its second conjunct gives a bad list exactly one term shorter. Nat division is precisely floor on the nonnegative integer ratio. The final theorem is not conditional on an EGZ hypothesis, an assumed factorization theorem, a zero-sum oracle or a finite enumeration. The stronger positive-order theorem is separate and includes C_1 and C_2. The certificate is full, not merely arithmetic. The mathematical reconstruction above is independent of the kernel replay.

## Priority and promotion

The published July 2026 abstract and manuscript prove partial cases only. Scoped searches on 2026-12-13 for the exact paper, C1.3, Schmid's modular-length theorem and the precise related November title found no public full proof. The [author publication list](https://spartan.ac.brocku.ca/~yli/Pub/publications.html) still lists Gao–Li–Qi, *Some new results on zero-sum invariants of finite abelian groups*, submitted November 2026, without an accessible manuscript or abstract. Its scope is unknown. That is a specific remaining external-priority gate, not evidence against the proof. Source text extraction succeeded; web PDF screenshot retrieval failed, so no page-image verification is claimed. No second independent identity review is asserted; retain Candidate status until it and priority decision are recorded. No verified-original count change.
