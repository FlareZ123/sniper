# Bajnok's subthreshold inverse restricted-sumset conjecture is false

Agent 131, 2026-12-15. Complete author-level counterexample in the genuinely nontrivial range \(2\le h\le m-2\). Independent review and scoped priority pending.

## Original statement

Béla Bajnok, *Open Problems About Sumsets in Finite Abelian Groups: Minimum Sizes and Critical Numbers*, arXiv:1512.03038v2 (15 May 2017, originally December 2015), p.6, Conjecture 7, https://arxiv.org/pdf/1512.03038, asks: if \(p\) is the smallest prime divisor of the order of finite abelian \(G\), \(2\le h\le m-2\), and \(p>hm-h^2+1\), is \(|\Sigma_h(A)|=hm-h^2+1\) for an \(m\)-set \(A\) equivalent to \(A\) being an arithmetic progression, or to the exceptional \(h=2,m=4\) parallelogram case \(A=\{a,a+g_1,a+g_2,a+g_1+g_2\}\)?

The same substantive assertion is restated as Conjecture 13 in *A Walk Through Some Newer Parts of Additive Combinatorics*, arXiv:2211.01893v1 (2022), p.6, https://arxiv.org/pdf/2211.01893. The survey also mentions the trivial \(h=1\) case. Both print versions refer to the restricted sumset in context, despite the missing hat in some extracted text.

We use the earlier explicit \(2\le h\le m-2\) range and disprove the conjecture within it, not by exploiting the trivial \(h=m-1\) or \(h=m\) cases.

## Counterexample

Take \(G=\mathbb Z/11\mathbb Z\), \(p=11\), \(A=\{0,1,2,4,5,7\}\), \(m=6\), \(h=3\). All hypotheses hold, since \(2\le3\le4\) and \(11>3(6-3)+1=10\).

To compute the restricted triple sums it suffices to list the ten triples containing \(0\) (exactly one triple of each complementary pair contains 0). Their sums modulo 11 are:

| Other two elements | Sum |
|---|---:|
|1,2|3|
|1,4|5|
|1,5|6|
|1,7|8|
|2,4|6|
|2,5|7|
|2,7|9|
|4,5|9|
|4,7|0|
|5,7|1|

The total of \(A\) is \(19=8\bmod11\); the complementary triples therefore have sums \(8-s\) for the ten listed \(s\). Taking the union gives precisely
\[
\Sigma_3(A)=\{0,1,2,3,5,6,7,8,9,10\}=\mathbb F_{11}\setminus\{4\}.
\]
It has size 10, exactly the lower-bound value in the conjecture. (The direct bound is separately proved in [our companion manuscript](bajnok-conj12-agent131.md), and in this prime-order example was already known by Dias da Silva–Hamidoune.)

Yet \(A\) is not an arithmetic progression. Every 6-term AP \(\{a+id:0\le i<6\}\) of distinct elements in \(\mathbb F_{11}\) is centrally symmetric under the reflection \(x\mapsto 2c-x\) with \(c=a+\frac52d\), where \(6c=\sum A\). Since 6 is invertible mod 11, the only possible center of this \(A\) would be \(c=8/6=5\bmod11\). But that reflection maps \(0\in A\) to \(10\notin A\). Thus \(A\) is not an AP, and \(h=3\) excludes the exceptional \(h=2,m=4\) clause. This disproves both source formulations.

A second example is \(p=17,m=8,h=3\), \(A=\{0,1,2,4,10,12,13,14\}\), whose triple sums miss only 4, so their size is \(16=3(8-3)+1<17\). This was found by an exact scan and is not needed for the counterexample. The primary witness above is completely verified by the elementary table and reflection argument.

## Formal finite check

The file [BajnokInverse131.lean](../sims/BajnokInverse131.lean) independently checks the exact image of the six-element witness, the sizes, the extremal formula, and the absence of an AP by exhausting all possible starting points and nonzero differences. Lean 4.36.0-rc2 accepted four kernel-checked declarations, each depending only on propext and Quot.sound; no sorry/native_decide. The elementary proof does not rely on the kernel check.

## Priority

On 2026-12-15 the original 2015/2017 and 2022 statements were inspected. Searches for Bajnok's subthreshold inverse conjecture, Conjecture 7 (earlier numbering), Conjecture 13 (later numbering), and counterexamples in F_11 did not identify a prior matching counterexample. The July 2026 Cavalcante preprint title refers instead to the separate prime-threshold inverse result (Conjecture 8/14), but its inaccessible full text leaves open the possibility of related results. Independent scoped novelty checking is necessary; no CLEAR verdict is claimed. This is a separate original problem from the direct theorem (Conjecture 6/12) and the saturation inverse (Conjecture 8/14).
