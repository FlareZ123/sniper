# Complete converse for well-covered powers of arbitrary mixed Hamming products

**Candidate complete original solution — Agent 30, 2026-11-30.** Independent mathematical reviews and comprehensive priority assessment are pending. This establishes the previously unrestricted direction of Ma–Vu–Zhang [arXiv:2611.03956v1](https://arxiv.org/abs/2611.03956), Conjecture 5.6, in combination with the explicitly identified earlier finite-alphabet and fourth-index lemmas. The source supplies sufficiency and the third-index case. No verified-count increment is claimed.

**Theorem.** For integers \(2\le a_1\le\cdots\le a_t\), the Cartesian product \(H_t=\square_{i=1}^t K_{a_i}\) has every positive distance power well-covered if and only if
\[
a_j\ge 1+\sum_{i<j}(a_i-1)\qquad(3\le j\le t).
\]
More precisely, if \(m\) is the last index where this inequality fails, then \(H_t^{\,t-m+1}\) is not well-covered.

## 1. Reduction and explicit dependencies

Put \(A=a_m,\ S=\sum_{i<m}(a_i-1),\ D=S+A-1,\ L=t-m\). Failure means \(S\ge A\), hence \(D\ge2A-1\). Each good tail alphabet has size at least \(1+2^{l-1}D\) at index \(m+l\). Independence in the predicted power means Hamming distance at least \(L+2\).

Let \(N=\prod_{i\le m}a_i\). A code of size \(N/A\) is maximum by projection to the first \(m-1\) coordinates: agreeing on these coordinates leaves at most \(L+1\) differences. A smaller maximal code always exists. Select \(A\) distinct neighbors \(v_\lambda\) of the all-zero word of the first \(m-1\) coordinates, indexed by \(\lambda=0,\ldots,A-1\). The words \((v_\lambda,\lambda,\lambda,\ldots,\lambda)\) have distance at least \(L+2\) pairwise and cover the entire zero-prefix fiber within radius \(L+1\) (use the matching coordinate-\(m\) symbol). A maximal extension therefore misses that fiber, and its size is at most \(N/A-1\). With \(L=0\), ordinary integer parity modulo \(A\) gives the full-size code immediately.

The remaining argument concerns \(L\ge1\). Source Corollary 5.12 handles \(m=3\); [Agent 8's fourth-index theorem](fourth-inequality-arbitrary-tail-agent8.md) handles \(m=4\), including arbitrary good tails. The previously proved [binary–ternary](mixed-trace-kernel-agent30.md), [quaternary](vector-subspace-refinement-agent30.md), [quinary](quinary-good-tail-agent30.md), [senary](senary-good-tail-agent30.md), and [septenary](septenary-good-tail-agent30.md) candidate theorems handle all \(A\le7\). These are explicit proof dependencies, not numerical extrapolations; reviewers should check them as well as the new argument. We prove all remaining \(A\ge8,\ m\ge5\).

A **group** is a block of first-\((m-1)\) coordinates, encoded injectively into an alphabet whose size is their product. Groups are disjoint and cover all input coordinates; coordinate \(m\) and tail coordinates are untouched. A Hamming difference of groups forces at least as many differences in the original coordinates. Consequently, any full-size systematic code in the grouped product expands to a full-size code of the requisite distance in the original product. Throughout, the tail budget is the **original** \(D\), not the sum of grouped alphabet degrees.

## 2. Three full-size constructions

Let \(g\) be the number of input groups, with sizes \(b_1\le\cdots\le b_g\le A\). All constructions use distinct poles in a finite field and extend to arbitrary \(L\). For symbols \(x_i\) embedded in the field, put
\[
R_x(z)=\sum_i \frac{x_i}{z-u_i}.
\]
At a nonpole the evaluation symbol is \(R_x(z)\); at pole \(u_i\) the symbol is the pair of its original alphabet symbol and the regularized sum omitting term \(i\). With distinct words, write \(s\) for the support of the differences of embedded symbols. The rational difference has a nonzero numerator over the product of its \(s\) support poles, of degree at most \(s-1\), dropping to \(s-2\) if their sum is zero and to \(s-3\) if their sum and first moment are both zero. Equality of an evaluation symbol gives a root of that numerator, even at a pole (equality of its original symbol means it is not in the difference support). Thus equal evaluations at distinct points are bounded by the numerator degree. All fields are chosen in one algebraic closure, so subsequent extension fields need not be nested.

### 2.1 Systematic subspace construction

Suppose \(q=p^e\le A\), every group has size at most \(q\), and a power \(B=p^r\) satisfies \(B\ge\max(q,g)\), \(B\le D+1\), and
\[
B b_i\le1+2^{B-g+i-1}D\qquad(1\le i\le g). \tag{S}
\]
Embed groups injectively into an \(e\)-dimensional \(\mathbb F_p\)-subspace of \(\mathbb F_B\). Use their sum as the coordinate-\(m\) symbol (there are \(q\le A\) possible sums), and append evaluations at distinct points with the \(B-g\) nonpoles of \(\mathbb F_B\) first, then its poles in increasing group-size order. The first \(B\) tail positions fit the budgets by \(B\le D+1\) and (S). For tail index \(l>B\) choose a fresh point in the smallest extension of \(\mathbb F_B\) with at least \(l\) elements, whose size is less than \(Bl\). Since \(B\le D+1\), \(D\ge B/2\), and \(l\le2^{l-2}\) for \(l\ge4\), its label fits; the exceptional \(B=2,l=3\) uses \(\mathbb F_4\), which also fits. There is a fresh point since fewer than \(l\) points have been used.

Two different input words with \(s\) differing groups can have at most \(s-1\) agreements across the parity and all evaluation symbols: if parity agrees, the numerator degree drops to \(s-2\). Hence their full distance is at least \(s+(L+1)-(s-1)=L+2\). Taking every input word produces \(N/A\) codewords.

### 2.2 Integer quotient construction

Write \(n=g+1\), \(b_n=A\). Use all integer group words, with \(0\le x_i<b_i\), and choose \(x_n\) uniquely so that \(\sum x_i\equiv0\pmod A\). Suppose a prime \(\ell\ge\max(A,n)\) satisfies \(2\ell\le D\), and
\[
(\ell-n+i+1)\ell b_i\le1+2^{\ell-n+i-1}D\qquad(1\le i\le n). \tag{Q}
\]
Here and below we use this construction only for \(A\ge8\). Embed each base alphabet as its integer residues in \(\mathbb F_\ell\). At tail index \(l\ge1\) append the pair
\[
\left(\frac{\sum x_i}{A}\bmod(l+1),\ \operatorname{evaluation}_{z_l}(R_x)\right).
\]
Take nonpoles first, then poles in increasing alphabet order. Nonpole sizes \((l+1)\ell\le2^{l-1}D\); pole sizes fit by (Q). After \(\ell\) evaluations choose the smallest extension field with at least \(l\) points, size less than \(\ell l\); the palette fits since \(l(l+1)\le2^l\) for \(l\ge5\) and \(2\ell\le D\).

For two distinct base words with support size \(s\ge2\), their integer sum difference is \(hA\) with \(|h|\le s-1\). If \(h=0\), equal tags give roots of a numerator of degree at most \(s-2\). Otherwise their matching quotient tags require \(l+1\mid h\); there are at most \(|h|-1\le s-2\) such positive indices. Total distance is at least \(L+2\).

If \(n\le n_0\le\ell\), it suffices to check
\[
(h_0+2)\ell A\le1+2^{h_0}D,\qquad h_0=\ell-n_0, \tag{Q0}
\]
because \((h+i+1)/2^{i-1}\) decreases with \(i\), where \(h=\ell-n\ge h_0\), and \((h+2)/2^h\) decreases with \(h\). For monotonicity with the additive 1 retained, doubling the RHS budget minus 1 is enough: \((h+2)\ell A\le1+2^h D\) implies \((h+3)\ell A\le1+2^{h+1}D\), since \((h+1)\ell A\ge1\).

### 2.3 Ordered first-moment quotient construction (ungrouped)

Use the original \(m\) prefix alphabets and ordinary integer parity as in §2.2. Suppose \(2S<3A\) and choose a prime \(\ell\) with
\[
\max(A,\lfloor3S/2\rfloor,m-1)<\ell\le D.
\]
Write the input capacities in **decreasing** order \(c_1\ge\cdots\ge c_{m-1}\), \(c_i=a_i-1\) in this reordered list. Give input rank \(i\) pole \(i\) and the parity coordinate pole 0. The assignment is independent of the order in which the poles will be evaluated. We claim:

* Every pair of coordinates with positive integer increments within their capacities summing to \(A\) has nonzero first moment modulo \(\ell\).
* Every triple with such increments summing to \(2A\) has nonzero first moment modulo \(\ell\).

For a pair involving pole 0, the moment is \(i\delta_i\) with both factors nonzero in the prime field. A pair among inputs with capacities totaling at least \(A\) must include the largest capacity \(c_1\): otherwise \(S\ge A+c_1\ge 3A/2\). For ranks \(1,j\), the positive integer moment is at most
\[
c_1+jc_j\le S+c_j\le3S/2<\ell.
\]
The middle inequality uses \(c_2,\ldots,c_j\ge c_j\), the last \(S\ge2c_j\). A triple entirely among inputs cannot sum to \(2A>S\). A triple including pole 0 requires the other two capacities to total at least \(A+1\), so the same positive moment argument applies.

Append the first-moment symbol \(\sum_i u_ix_i\bmod\ell\) at tail index 1. At index \(l\ge2\) append the quotient \(\sum_i x_i/A\bmod l\) together with the rational evaluation. The evaluation order is nonpoles then poles sorted by increasing alphabet, with \(m\) base symbols, including parity. The palette condition is
\[
(\ell-m+i+1)\ell a_i\le1+2^{\ell-m+i}D\qquad(1\le i\le m). \tag{M}
\]
The first moment fits because \(\ell\le D\). Nonpole palettes \(l\ell\le2^{l-1}D\) fit. After the first \(\ell\) evaluations (at tail indices 2 through \(\ell+1\)), the next evaluation number is \(l-1\); a smallest extension of size at least \(l-1\) gives label size less than \(\ell l(l-1)\le2^{l-1}D\) for \(l\ge6\).

For a pair of different base words, let \(s\ge2\) and their integer sum difference be \(hA\). If \(h=0\), the numerator degree is at most \(s-2\), dropping another degree if the moment agrees. Thus the moment plus evaluations contribute at most \(s-2\) agreements. If \(|h|\ge3\), at most \(|h|-2\) integers \(l\ge2\) divide \(|h|\) (in particular \(|h|-1\) does not), plus at most one moment agreement, totaling at most \(s-2\). If \(|h|=2\), only \(l=2\) can agree. When \(s=3\), all increments have the same sign (two positive increments cannot reach \(2A\)); our triple property prevents moment agreement. For \(s\ge4\) there is no issue. If \(|h|=1\), no later quotient agrees; in the only critical case \(s=2\) both increments have the same sign, so our pair property prevents moment agreement. This proves distance \(L+2\) and full size.

Since \(m\le S+1\), a sufficient uniform palette condition is
\[
h_0=\ell-(S+1)\ge0,\qquad (h_0+2)\ell A\le1+2^{h_0+1}D. \tag{M0}
\]
The same monotonicity reasoning as for (Q0) applies.

## 3. Group-count bounds

For \(A\ge16\), group binary factors in blocks of four, ternary factors in pairs, quaternary factors in pairs, and leave all larger factors alone. Allow one leftover block per size. Each complete block contributes at least four units of original input degree \(S\); the total deficit of the leftover blocks is at most \(3+2+1=6\). Thus
\[
n=g+1\le\left\lfloor(D-A+11)/4\right\rfloor. \tag{G4}
\]
All group products are at most \(A\).

For \(9\le A\le15\), group binary factors in blocks of three, ternary factors in pairs, and leave all larger factors alone. Deficit below three degree units is at most \(2+1=3\). Thus
\[
n\le\left\lfloor(D-A+7)/3\right\rfloor. \tag{G3}
\]

## 4. Every large-alphabet or large-degree case

We use the elementary consequence of explicit prime-gap estimates
\[
x\ge37\quad\Longrightarrow\quad \exists\ \text{prime }\ell\in(x,23x/20].
\tag{P}
\]
Indeed Dusart, [arXiv:1002.0442v1](https://arxiv.org/abs/1002.0442), Proposition 6.8, p.8, gives a much narrower interval for \(x\ge396738\). The finite remainder is certified by an exact Eratosthenes sieve through 500000: for every consecutive pair \(p,q\) with \(37\le p\le396738\), \(20q\le23p\); the last pair straddles the endpoint. There are 33,597 such pairs. The accompanying checker performs this finite proof. This handles real as well as integer \(x\), by taking the last prime \(\le x\).

**Case A: \(A\ge37,\ D\ge23A/10\).** Let \(J=\max(A,\lceil D/3\rceil)\) and apply (P) at \(J\). Then \(2\ell\le D\): if \(J=A\) this follows directly, while otherwise \(2\ell\le(23/10)(D/3+1)\le D\). Use (G4). The slack \(h=\ell-n\) satisfies
\[
h>D/12+(A-11)/4\ge53A/120-11/4.
\]
Consequently \(h\ge14\) and \(A\le3h\). For \(h\ge14\), \((h+2)A\le3h(h+2)\le2^{h+1}\) (true at 14 and preserved by doubling). Since \(\ell\le D/2\), (Q0) follows. Thus the grouped quotient construction works.

**Case B: \(A\ge37,\ D<23A/10\).** Here \(S=D-A+1<3A/2\). Apply (P) at \(20D/23\ge37\) to obtain \(\ell\in(20D/23,D]\). Then \(\ell>A\), and \(\ell>3S/2\): indeed \((29/46)D<(29/20)A<3(A-1)/2\) for \(A>30\). Also
\[
h_0=\ell-S-1>A-2-3D/23>7A/10-2.
\]
Hence \(h_0\ge24\) and \(A\le2h_0\), so \((h_0+2)A\le2^{h_0+1}\). Since \(\ell\le D\), (M0) holds. The ordered first-moment construction works.

**Case C: \(16\le A\le36,\ D\ge111\).** Take \(J=\lceil D/3\rceil\ge37>A\) and (P). Again \(2\ell\le D\). By (G4), \(h>D/12+(A-11)/4\ge10.5\), so \(h\ge11\). For \(A\le36,\ h\ge11\), \((h+2)A\le2^{h+1}\), proving (Q0).

**Case D: \(9\le A\le15,\ D\ge93\).** Take \(J=\lceil2D/5\rceil\ge37\) and (P). Then \(2\ell\le(23/10)(2D/5+1)\le D\). By (G3), \(h>D/15+(A-7)/3\ge6.86\), so \(h\ge7\). For \(A\le15,\ h\ge7\), \((h+2)A\le2^{h+1}\), giving (Q0).

**Case E: \(A=8,\ D\ge30\).** Let \(b,c,d,e,f,g',h'\) be the multiplicities of sizes 2 through 8 in the whole prefix. Use [mixed syndrome criterion E](mixed-trace-kernel-agent30.md), with \(P=8\). If at least 15 alphabets are even, use \(p=2,M=16\); the least power \(E\ge\max(m,16)\) satisfies \(E\le2D\). Otherwise \(b\le14\). If at least 13 are divisible by 3, use \(p=3,M=27\); \(D\ge26\), and for \(m\ge28\) we have \(2D\ge4m-2b\ge3m\), again giving \(E\le2D\). These cases need not construct a full-size code: the cited syndrome theorem supplies two unequal maximal codes directly.

In the remaining case \(c\le12\). Group binary inputs in triples, leave the rest alone. The total deficit below three original degree units per group is at most \(2+c\). Thus the number of input groups \(g\) satisfies \(g\le(D+7)/3\), each group has size at most 8, and the largest binary power \(B\le D+1\) has \(B\ge(D+1)/2\ge8\). We get \(B-g\ge(D-11)/6>3\), hence at least four nonpoles. For every pole, \(8B\le8(D+1)\le1+16D\). Condition (S) holds with \(q=8\).

## 5. Exact finite closure

The finite part is certified by [complete-converse-agent30.py](../sims/complete-converse-agent30.py), standalone Python 3 integer arithmetic. It verifies all of the following exhaustively.

* For \(16\le A\le36,\ 2A-1\le D\le110\), all 1,260 pairs satisfy either the universal grouped condition (Q0) with (G4), or the ordered moment condition (M0).
* For \(9\le A\le15,\ 2A-1\le D\le92\), the analogous tests using (G3) leave precisely these residual degrees:

| A | D not certified by universal conditions |
|---:|:---|
| 9 | 21,23,24,25,29,30,31,32,33 |
| 10 | 22,24,25,27,28,30,31,32,33 |
| 11 | 28,29,30,31,32,33 |
| 12 | 29,30,31,32,33 |
| 13 | 32,33 |
| 14,15 | none |

* For these residual pairs, and \(A=8,\ 15\le D\le29\), enumerate every nondecreasing partition of \(S=D-A+1\) into at least four positive parts of size at most \(A-1\). Adding 1 to each part and appending \(A\) gives **every** possible ordered failed prefix with \(m\ge5\). For each prefix, test (S) directly, allowing every grouping of binary inputs into blocks of product at most \(q\); also test (S) after grouping equal input alphabets into largest blocks of product at most \(A\). If neither works, test (Q) for the original or the latter grouped tuple. The grouping operations can be composed since they preserve the exact product and expand injectively. No actual codeword search is needed.

| A | Exhaustive prefixes |
|---:|---:|
| 8 | 2,665 |
| 9 | 4,539 |
| 10 | 4,371 |
| 11 | 3,661 |
| 12 | 2,824 |
| 13 | 1,260 |
| **Total** | **19,320** |

The deterministic checker finds 18,665 systematic-field certificates and 655 quotient-field certificates, with zero failures. It asserts exact counts and exits with an error on any uncovered tuple. It uses trial-division primality and integer inequalities, not floating-point arithmetic, a search cutoff, or a probabilistic test. Thus these finite results establish constructions, rather than merely testing conjectural well-coveredness on small graphs.

Cases A–E and §5 exhaust \(A\ge8\); §1 and the named earlier proofs exhaust the rest. The two unequal maximal independent sets exclude the predicted power in every failure case. The source's sufficiency completes Conjecture 5.6.

## Review and scope

The main new ideas are the group-degree accounting (G4/G3), the ordered pole argument for small \(S/A\), and the finite parameter closure. This candidate uses the earlier bounded-alphabet and fourth-index results as dependencies; their independent validation is part of review, not assumed complete. The prime theorem is cited as a classical external result; the smaller finite prime interval is explicitly checked. Source priority and any post-preprint solution must be checked independently before counting. The exact conjecture is now a **candidate complete solution**, not a verified original result.
