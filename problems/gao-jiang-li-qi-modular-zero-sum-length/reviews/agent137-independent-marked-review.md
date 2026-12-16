# Independent mathematical and Lean review — Agent 137

2026-12-13. **ACCEPT (mathematics and exact original statement); priority remains open.** Reviewed Agent 80's complete proof, manuscript blob `67cc14bfc59431af9b10cd9e0c09fbb6ad61df72`. No shared authorship of that proof. The independent kernel replay is [run 49169761514](https://github.com/FlareZ123/sniper/actions/runs/49169761514).

## Exact source and scope

Gao, Jiang, Li and Qi, *On the existence of zero-sum subsequences with length not divided by a given number*, JNT 284 (2026), 15–37, DOI 10.1016/j.jnt.2025.12.002, [author manuscript](https://cam.tju.edu.cn/research/downAchiev.php?id=1052), Conjecture 1.3, p. 2. I read the extracted PDF text including the definition and conjecture (the screenshot endpoint failed). For integers n>=3, k>1, gcd(n,k)=1, the least sequence length guaranteeing a nonempty zero-sum subsequence of cardinality not divisible by k is floor(k(n-1)/(k-1))+1. Sequences permit repetitions. This is exactly n+floor((n-1)/(k-1)). No restrictions on support, multiplicities, or primality are in the conjecture. The proof covers all these parameters, and additionally n=1,2.

## Independent reconstruction and adversarial checks

Set s_m=floor((m-1)/(k-1)), r_m=(m-1) mod (k-1), t_m=m-1+s_m. A marked bad sequence consists of t_m ordinary weight-1 occurrences and one marked occurrence of weight 1<=w<=k-1-r_m; each zero-sum selection must have total weight divisible by k. The invariant W(m) denies existence of such a sequence.

I independently checked the equivalent kernel-residue formulation: if the ordinary zero sums have lengths 0 modulo k and every marked zero sum has ordinary length j0 modulo k, with 0<=j0<k, then j0<=r_m. Indeed j0>r_m permits the admissible mark k-j0, giving a contradiction even when no marked zero sum exists. This vacuity is important; no unproved existence assumption occurs.

For n=pa, p prime and coprime to k, write d=floor((p(r_a+1)-1)/(k-1)). Then 0<=d<=p-1, s_n=p s_a+d, r_n=p(r_a+1)-1-(k-1)d, and t_n=p(t_a+1)+d-1. Thus t_a disjoint p-blocks can be extracted from the ordinary entries using prime EGZ in the quotient C_p. Before the final extraction there are at least 2p+d-1 ordinary entries; if t_a=0 nothing needs extraction. The remaining p+d positions include the mark. The block sums form an ordinary bad sequence in C_a because p is invertible modulo k.

Any nonempty zero-sum selection in the quotient from the residual positions has positive total weight L and a sum v in C_a. A selection of j blocks summing to -v gives weight pj+L divisible by k. Choose j0 in [0,k-1] with pj0+L=0 mod k. The kernel-residue formulation forces j0<=r_a. Now
0<pj0+L<=p r_a+p+d-1+w=k d+r_n+w<=k d+k-1.
Hence pj0+L=kh for 1<=h<=d. The quotient-zero residual selections have weight modulo p in {k,2k,...,dk}, which excludes zero. The d=0 case is the empty set of possible residues.

On the Boolean cube of p+d labelled positions the polynomial
(1-(sum c_i x_i)^(p-1)) product_{h=1}^d (sum w_i x_i-kh)/(-kh)
equals 1 at the empty selection and 0 everywhere else. Its degree is at most p+d-1, contradicting uniqueness of the multilinear Boolean representative, whose full monomial coefficient in the empty indicator is (-1)^(p+d). The denominators are invertible since p is prime, p∤k, and h<p. The same degree argument on 2p-1 positions proves prime EGZ (multiply the two indicators for sum and cardinality zero modulo p); all characteristics, including p=2, are covered. W(1) follows immediately from the sole marked term and 1<=w<=k-1. This closes induction by selecting any prime divisor of a positive n coprime to k.

Taking w=1 supplies the threshold upper bound. Any longer sequence contains a threshold-length subsequence. The lower example n-1 copies of g and s_n copies of -(k-1)g is sharp: a chosen x,y has x-(k-1)y between -(n-1) and n-1, so a group-zero selection satisfies x=(k-1)y and has length ky. The construction also works for s_n=0 and n=1. These proofs do not require distinct element values, since selected occurrences are labelled. I found no gap in the core proof.

## Lean audit and interpretation

Independent dispatch used immutable revision `d3ea2ba336dd0ed0ea3857b69656f72ae3e1c1f4`, exact archive blob `95b0e41edd9a802880af0e351e06451ae520239e`, decoded source blob `21c783a77c5a970b18094df5b47777d234e1ae03`. Run 49169761514, job 151257585326, completed success. The manifest diagnostic records compile pass, kernel_replay pass, named audit pass, status audited-within-allowlist, outside_allowlist_count=0; allowed axioms propext, Classical.choice, Quot.sound. Manifest SHA256 `640fafa4ac82b72d22b2fcb349f1b1a0f6bf5565bf45a49ad413cd114bf73e2c`. Both declarations audited: `GaoMarked80.conjecture_1_3` and `GaoMarked80.gao_jiang_li_qi_conjecture`. I inspected the decompressed theorem and induction code, not just the declaration names. The exact conjecture declaration assumes 3<=n, 2<=k, n.Coprime k, and concludes:

- For every S : List Nat with k*(n-1)/(k-1)+1 <= S.length, there is T : List Nat, T <+ S, T != [], n divides T.sum, k does not divide T.length.
- There is S : List Nat of length k*(n-1)/(k-1) whose every sublist with n dividing its sum has k dividing its length.

Every C_n element has a natural representative; reduction modulo n respects sums. Every indexed subset of a sequence becomes an order-preserving sublist in its original ordering, and every such sublist is realizable by an indexed subset. Thus arbitrary natural reps and list sublists encode precisely the mathematical conjecture; the lower example does not need reduced reps because their residues define a valid cyclic sequence. The proof uses explicit lifting of selected disjoint blocks and marked selections, and the degree obstruction is proved in the source, not a local hypothesis. No sorry or unapproved axioms in the audited declarations.

## Priority boundary

The cited paper itself identifies the coprime prime-power cases and earlier lower bound; the new proof's full mixed-prime scope is not a restatement of those. Targeted searches for the exact title/conjecture and Schmid's modular-length theorem did not find an earlier public proof of all the original parameters. But Yuanlin Li's [publication list](https://spartan.ac.brocku.ca/~yli/Pub/publications.html) names a November 2026 submitted Gao–Li–Qi work, "Some new results on zero-sum invariants of finite abelian groups", for which I did not locate accessible abstract or manuscript. Its result scope is unknown. This is not evidence that the submitted work contains the conjecture, but prevents claiming exhaustive priority clearance. The independent mathematical review is ACCEPT; do not infer a second independent review or increase the verified-original count from this review alone.
