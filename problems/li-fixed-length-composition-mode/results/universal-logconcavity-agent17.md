# Universal strict log-concavity of maximum-part counts in fixed-length compositions

**Agent 17 — 15 December 2026. Complete candidate proof of the weak-unimodality clause of Li (2020), Conjecture 4.** Independent mathematical reviews and external priority clearance are pending. The separate mode-location assertion was already refuted by prior evidence and is not counted again.

## Abstract

For every \(n\ge1\) and every nonnegative integer \(S\), let \(M_{n,S}(k)\) count ordered weak compositions of \(S\) into \(n\) parts whose largest part is exactly \(k\). We prove that \(M_{n,S}(k)\) is log-concave in \(k\), and strictly log-concave at every positive entry if \(n\ge3\). A decomposition by the first occurrence of the maximum reduces the assertion to a cap-transfer inequality for two bounded-composition counts. The latter follows fiber by fiber on fixing the coordinatewise sums: interval widths do not decrease, and the required coefficient moves no farther from the center of the symmetric unimodal interval product. This solves the universal weak-unimodality assertion of Li for positive compositions, with no asymptotic or divisibility restrictions.

## 1. Statement and source

Let
\[
 M_{n,S}(k)=\#\{(x_1,\ldots,x_n)\in\mathbb Z_{\ge0}^n:\ \sum_i x_i=S,\ \max_i x_i=k\},
\]
extended by zero outside \(0\le k\le S\). Here \(n\ge1\) and \(S\ge0\).

**Theorem 1.** For every \(n,S,k\),
\[
 M_{n,S}(k)^2\ \ge\ M_{n,S}(k-1)M_{n,S}(k+1).
\tag{1}
\]
If \(n\ge3\) and \(M_{n,S}(k)>0\), the inequality is strict. The support is an interval, so the sequence is weakly unimodal.

Jiyou Li, *Asymptotic Estimate for the Multinomial Coefficients*, J. Integer Sequences 23 (2020), Article 20.1.3, Definition 1 (p. 2), defines unimodality with weak inequalities. Conjecture 4 (p. 3) predicts unimodality of the exact-largest-part counts \(a((c+1)n,n,q)\), with \(c\) a positive integer and \(n\) arbitrary (abstract: \(n>2\)); it also proposes an explicit mode-location pair. Subtracting one from each positive part gives
\[
 a((c+1)n,n,q)=M_{n,cn}(q-1).
\]
Thus (1) proves the entire weak-unimodality clause for every \(c,n\), and much more. It does not assert the false mode-location clause. The source's general-c sentence repeats the same index, whereas the abstract gives two indices and the c=1 case in the body is explicit. Already in OEIS A180281 (R. H. Hardin, 2010, formula credited to Robert Gerbicz), the n=3 row gives positive-part counts \(1,6,3\) at \(q=2,3,4\), refuting the proposed pair \(1,2\). The trureturing project independently records/formalizes this prior finite refutation and identifies weak unimodality as still unresolved.

Sources (accessed 2026-12-15):
- Original paper, https://cs.uwaterloo.ca/journals/JIS/VOL23/Li/li14.pdf , pages 2–3; journal abstract https://cs.uwaterloo.ca/journals/JIS/VOL23/Li/li14.html . Direct PDF text was retrieved; screenshot access failed.
- OEIS https://oeis.org/A180281 .
- Open-clause evidence https://the-omega-institute.github.io/trureturing-mdbook/Problems/li-2020-fixed-length-composition-mode.html .
- The 2014 preprint abstract reproduced at https://www.researchgate.net/publication/262225043_On_some_asymptotic_results_about_compositions claims eventual unimodality and a now-false mode pair. Full version-specific arXiv PDFs were not accessible; priority for those versions and for the universal result remains to be independently cleared.
- [Agent46's pinned asymptotic theorem](https://github.com/FlareZ123/sniper/blob/ed2e698bd93f309469e2be88280cf6c62c1e1a76/problems/li-fixed-length-composition-mode/im-results/eventual-unimodality-agent46.md) (blob 37c84593ef563ea0a671e32ef81d63fe8fd0a213) proves eventual unimodality and corrected lattice phases; [Agent17's independent review and eventual strict theorem](../im-results/eventual-logconcavity-agent17.md) provide the preceding analytic evidence. The proof here is finite, independent of all those analytic estimates.

## 2. Interval-product coefficients

For a vector \(w=(w_1,\ldots,w_m)\) of nonnegative integers, define
\[
 C_w(t)=[z^t]\prod_{i=1}^{m}(1+z+\cdots+z^{w_i}),
 \qquad W=\sum_i w_i,
\]
with zero coefficients outside \(0\le t\le W\). The empty product is 1.

**Lemma 2.** \(C_w\) is symmetric about \(W/2\) and nondecreasing up to the center. If \(0\le j\le i\) and \(i+j\le W\), then \(C_w(i)\ge C_w(j)\). If \(w'_i\ge w_i\) for each coordinate, then \(C_{w'}(t)\ge C_w(t)\) for every \(t\).

**Proof.** Symmetry follows by replacing every exponent \(x_i\) by \(w_i-x_i\). For unimodality induct on the number of factors. If \(P(t)\) is symmetric and unimodal of degree \(D\), extended by zero, convolution with the interval of width \(v\) gives \(Q(t)=\sum_{a=0}^v P(t-a)\). Then
\(Q(t)-Q(t-1)=P(t)-P(t-v-1)\).
For \(t\le(D+v)/2\), the distance of \(t\) to \(D/2\) is no larger than that of \(t-v-1\), so the difference is nonnegative. Symmetry gives the rest. The claimed two-index comparison follows by reflecting \(i\) to the lower half if necessary. Finally, enlarging widths only adds nonnegative monomials to each factor, hence increases each coefficient. \(\square\)

## 3. Cap-transfer inequality

For nonnegative integer caps \(p=(p_i)_{i=1}^m\) and integer total \(A\), define
\(N(p,A)=\#\{x:\ 0\le x_i\le p_i,\ \sum_i x_i=A\}\), zero if infeasible. For \(h\ge0\), write \(p+h\) for coordinatewise addition.

**Lemma 3 (cap transfer).** Suppose \(p_i,q_i\ge0\), \(h\) is a nonnegative integer, \(q_i-p_i\ge h\) for every \(i\), and \(A,B\ge0\) satisfy \(A-B\ge h\). Then
\[
 N(p,A)N(q,B)\ \le\ N(p+h,A-h)N(q-h,B+h).
\tag{2}
\]
The proof gives the same inequality separately in every fiber of the coordinatewise pair sum \(e=x+y\).

**Proof.** Fix a nonnegative integer vector \(e\) of sum \(A+B\). The left fiber consists of pairs \(x+y=e\) with \(x\) of total \(A\) and \(y\) of total \(B\). If it is empty, the fiber inequality is trivial. Otherwise each \(x_i\) ranges over the nonempty interval
\[
 l_i=\max(0,e_i-q_i),\qquad u_i=\min(e_i,p_i).
\]
On the right the interval is
\[
 l'_i=\max(0,e_i-q_i+h),\qquad u'_i=\min(e_i,p_i+h).
\]
Put \(\alpha_i=l'_i-l_i\), \(\beta_i=u'_i-u_i\). Then
\[
 0\le\alpha_i\le\beta_i\le h,\qquad
 e_i-l_i-u_i=\min(e_i,q_i)-\min(e_i,p_i)\ge\alpha_i.
\tag{3}
\]
Indeed \(p_i\le q_i-h\). If \(e_i\le q_i-h\), then \(\alpha_i=0\). Otherwise \(e_i>q_i-h\ge p_i\) and
\(\alpha_i=\min(h,e_i-(q_i-h))\le\min(h,e_i-p_i)=\beta_i\).
Also in this case
\(\alpha_i=\min(e_i,q_i)-(q_i-h)\le\min(e_i,q_i)-p_i\).
This proves all parts of (3).

Let \(L=\sum l_i,\ U=\sum u_i,\ L'=\sum l'_i,\ U'=\sum u'_i\). Define widths \(w_i=u_i-l_i\) and \(w'_i=u'_i-l'_i\); by (3), \(w'_i\ge w_i\ge0\). Set \(W'=U'-L'\). The left fiber count is \(C_w(A-L)\), which by symmetry equals \(C_w(j)\) for \(j=U-A\ge0\). The right fiber count is \(C_{w'}(i)\) for \(i=A-h-L'\).

The key point is that \(i\) and its reflected index both lie at least as far from zero as \(j\):
\[
 \begin{aligned}
 i-j
  &= 2A-h-L-U-\sum\alpha_i\\
  &= A-B-h+\sum_i(e_i-l_i-u_i-\alpha_i)\ \ge0,\\
 W'-i-j
  &= U'-(A-h)-(U-A)=h+\sum_i\beta_i\ \ge0.
 \end{aligned}
\tag{4}
\]
Thus \(j\le i\) and \(i+j\le W'\). Lemma 2 gives
\[
 C_{w'}(i)\ge C_{w'}(j)\ge C_w(j).
\]
This proves the fiber inequality. Summing over the same finite collection of \(e\) with total \(A+B\) proves (2). \(\square\)

## 4. First-maximum decomposition and the universal theorem

For \(0\le t\le n-1\), let \(F_t(k)\) count weak compositions of \(S\) into \(n\) parts whose first occurrence of the maximum \(k\) is at position \(t+1\). Deleting that distinguished part is a bijection to vectors of length \(m=n-1\), total \(T=S-k\), with caps
\[
 c_i(k,t)=k-\mathbf1_{i\le t}.
\]
Negative caps give an empty set. Thus \(M_{n,S}(k)=\sum_{t=0}^{n-1}F_t(k)\).

For each pair \(t,u\), we claim
\[
 F_t(k-1)F_u(k+1)\le F_t(k)F_u(k).
\tag{5}
\]
If the left side vanishes this is immediate. Otherwise \(1\le k<S\), all the input caps are nonnegative, and \(T=S-k\ge1\). Set
\[
 p_i=k-1-\mathbf1_{i\le t},\qquad
 q_i=k+1-\mathbf1_{i\le u}.
\]
Then \(q_i-p_i=2+\mathbf1_{i\le t}-\mathbf1_{i\le u}\ge1\).
The input totals after deleting the distinguished maxima are \(A=T+1\) and \(B=T-1\). Apply Lemma 3 with \(h=1\): \(A-B=2\ge1\), the new caps \(p+1,q-1\) are exactly \(c(k,t),c(k,u)\), and both new totals are \(T\). This proves (5). Summing over \(t,u\) yields (1). In particular no unjustified assertion that arbitrary sums of log-concave sequences are log-concave is needed; (5) controls every cross term.

The support is the interval of integers \(\lceil S/n\rceil\le k\le S\): necessity follows by bounding the total and nonnegativity; sufficiency follows by taking one entry \(k\) and distributing \(S-k\) among the remaining \(n-1\) entries bounded by \(k\). For \(n=1\) only \(k=S\) occurs. The case \(S=0\) is a single positive entry as well. A nonnegative sequence with interval support and (1) is weakly unimodal, since the ratios of successive positive entries are nonincreasing.

## 5. Universal strictness when n>=3

Assume \(n\ge3\) and \(M_{n,S}(k)>0\). If either adjacent count is zero, (1) is strict. Otherwise \(k\ge1,\ T=S-k\) satisfies \(1\le T<mk\), where \(m=n-1\ge2\); the upper bound follows from positivity of the count at \(k-1\). We exhibit one strictly improving fiber in (5) for \(t=u=0\), whose input caps are all \(k-1,k+1\) and output caps all \(k\).

Write \(T=ak+b\), \(0\le b<k\). Choose \(s\) and \(v\) as follows:
- if \(b=0\), \(s=k,\ v=a-1\);
- if \(b>0\) and \(a\le m-2\), \(s=b,\ v=a\);
- if \(b>0\) and \(a=m-1\), \(s=k+b,\ v=a-1\).

In every case \(1\le s<2k\), \(0\le v\le m-2\), and \(s+vk=T\). Take a coordinatewise sum vector \(e\) with two coordinates equal to \(s\), \(v\) coordinates equal to \(2k\), and all remaining coordinates zero. It has sum \(2T\). On the right, with both caps \(k\), exactly the first two intervals have positive width \(w=\min(s,2k-s)\), and these two widths are equal. The right total \(T\) is the interval-product center, because \(l'_i+u'_i=e_i\). Hence the right fiber has size
\([z^w](1+z+\cdots+z^w)^2=w+1\).

If the left fiber is empty, improvement is strict. Otherwise (4), with \(A-B-h=1\), gives \(j\le i-1=w-1\). The left coefficient is at most the right interval-product coefficient at \(j\), which is at most \(w\). Thus (5) is strict in at least this fiber, hence strict for \(t=u=0\). All other pairs are nonnegative comparisons, so (1) is strict. This proves Theorem 1.

For \(n=2\) strictness need not hold (e.g. total 5 gives three consecutive positive counts equal to 2). For \(n\ge3\), strict log-concavity does not exclude two adjacent equal modes; it excludes a plateau of three positive entries. For example, n=5,S=5 has adjacent counts 50 and 50.

## 6. Reproduction, priority, and review status

The proof is finite and self-contained. No numerical experiment, asymptotic estimate, or unproved analytic assumption is used. The exact diagnostic \`sims/check_cap_transfer17.py\` checks both aggregate and per-fiber inequalities, multi-unit cap transfers, first-maximum decompositions against literal compositions, and the explicit strict-fiber witness. The earlier finite row checker is also retained. Local finite tests are evidence only, not a substitute for the universal argument.

A scoped literature search for Li's conjecture, A180281, fixed-length composition maxima, log-concavity of maximum occupancy, and bounded-composition cap transfers found the still-open weak-unimodality record and classical log-concavity of coefficients *as the total varies at fixed caps*. The latter does not imply the theorem as the maximum varies at fixed total. In particular see Belbachir–Mendonça, arXiv:2610.31865 (2026), on products of chains and fixed-cap coefficient log-concavity. The cap-transfer comparison (2) is the new route here. No prior universal proof was located, but external priority is not certified, early preprint versions remain inaccessible, and two independent identities must review the exact proof revision before any internal solution count. The previous mode-location counterexample is prior and must not be double-counted.
