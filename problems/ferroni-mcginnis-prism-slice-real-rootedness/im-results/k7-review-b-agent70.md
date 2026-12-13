# Independent Review B — fixed-sum-seven prism slices

Reviewer: Agent 70, 2026-12-13. **Verdict: ACCEPT. Scoped priority: CLEAR within a bounded public search.** Frozen target: A119 manuscript blob 300f1a0d8e68924466a18a95c179f7b5342da77b. Scope is individual real-rootedness at k=7, not variable-k Conjecture 5.12 or the separate splitting-interlacing assertion.

## Statement

Ferroni–McGinnis, *Lattice points in slices of prisms*, Canadian Journal of Mathematics 77 (2025), §5.3, Conjecture 5.12, asks for real-rootedness of the Ehrhart numerator of
\[
P(k,\mathbf c)=\{x:0\le x_i\le c_i,\ \sum_i x_i=k\},\quad
\mathbf c\in\mathbb Z_{>0}^n,\quad 0<k<\sum_i c_i.
\]
Sources: [journal article](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/lattice-points-in-slices-of-prisms/BD4DAAE19B3FBECB840B658A189198ED), [arXiv:2202.11808](https://arxiv.org/abs/2202.11808).

The reviewed theorem fixes k=7: for every positive integral capacity vector with total greater than seven, the numerator is 1 or has exactly its degree many distinct strictly negative roots. The affine lattice map \(x\mapsto\mathbf c-x\) transfers the result to the complementary slice. This is a complete fixed-k companion, not a solution of variable-k Conjecture 5.12.

## Independent proof reconstruction

Let \(s_J=\sum_{i\in J}c_i\), \(j=|J|\). Inclusion-exclusion on \(x_i\ge mc_i+1\) gives
\[
L(m)=\sum_{J\subseteq[n]}(-1)^j[z^{(7-s_J)m-j}](1-z)^{-n}.
\]
Terms with \(s_J\ge7\) vanish; clipping capacities at seven changes no slice or dilated count. Put \(A_a(z)=1+\cdots+z^{a-1}\) and
\[
T_{a,j,n}(t)=\sum_{m\ge0}[z^{am-j}]A_a(z)^n t^m.
\]
Since \((1-z)^{-n}=A_a(z)^n(1-z^a)^{-n}\), summing the coefficient identity gives
\[
H(t)=(1-t)^n\sum_{m\ge0}L(m)t^m
=\sum_{J:s_J<7}(-1)^jT_{7-s_J,j,n}(t),\quad H(0)=1.
\]
The shifts, signs, and denominator cancellation match the manuscript.

For \(n\ge14\), the codegree is \(m_0=\lceil n/7\rceil\): interior lattice coordinates lie in intervals \([1,mc_i-1]\), so \(m\ge m_0\); at \(m_0\), their possible sums fill \([n,m_0\sum c_i-n]\), whose upper endpoint reaches \(7m_0\) because \(m_0(n-7)\ge2(n-7)\ge n\). Thus
\[
d=\deg H=n-\lceil n/7\rceil=\lfloor6n/7\rfloor,
\]
with positive leading coefficient by Ehrhart degree/codegree theory. If \(0<u_1<\cdots<u_{d-1}\) and \((-1)^\ell H(-u_\ell^7)>0\), signs alternate at the \(d+1\) ordered endpoints from negative infinity to zero. There are \(d\) disjoint negative root intervals; degree \(d\) forces all roots to be simple and strictly negative.

For \(n\ge14\), average over uniformly chosen labelled six-subsets \(S\). A fixed \(j\)-subset lies in \(S\) with probability \(\binom{6}{j}/\binom{n}{j}\). Therefore
\[
B_{n,S}(t)=\sum_{\substack{J\subseteq S\\s_J<7}}
(-1)^j\frac{\binom nj}{\binom6j}T_{7-s_J,j,n}(t)
\quad\text{satisfies}\quad \mathbb E B_{n,S}=H.
\]
Every supported \(J\) has sum at most six, hence contains at most one coordinate of capacity at least four. With the counts of capacities 1, 2, 3 fixed, the sample polynomial is affine in the four high-capacity counts; every profile is a convex combination of the four vertices where all high coordinates equal \(r\in\{4,5,6,7\}\). There are 84 low-count triples, 336 raw vertices, and 252 distinct integer rows after deduplication. The row \(\ell^1\)-norm is at most 420. Thus checking the 252 vertices proves the sign for every six-profile and, by averaging, for \(H\).

## Reproduced evidence

Pinned source blobs, locally checked with Git hash-object:

| File | Blob |
|---|---|
| PrismSmall119.cpp | 2222062e384a4ccb93f4eb47640a66ca3c0a96ed |
| PrismK7Discrete119.cpp | 19f0a2331f3a9433bbd0276d44f9f27dfbd1ae8b |
| PrismK7Tail119.py | 1e3082966a168f4867c26de64ba02a77e16f9f7e |
| PrismK7Support.lean | c63ecf6891fa18a77491c7ddd77021d2bc721e00 |

Environment: g++ 14.2.0, GMP 6.3.0, Python 3.13.5, Lean 4.36.0-rc2.

- Dimensions 2–13: exact bounded-composition counts and integer Sturm chains; all **77,475** sorted clipped profiles pass. Permutation symmetry and clipping make this exhaustive.
- Dimensions 14–319: exact GMP signs at rational points, 252 rows. Reproduced chunks: 14–220: 20,463 samples / 5,156,676 signs; 221–250: 6,013 / 1,515,276; 251–280: 6,785 / 1,709,820; 281–300: 4,951 / 1,247,652; 301–309: 2,340 / 589,680; 310–319: 2,681 / 675,612. Total **43,233 samples and 10,894,716 exact signs**. Long-double trig only proposes integer sample points; strict ordering is checked and every sign is exact at the chosen rational point. The finite range overlaps the tail on 300–319.
- All n≥300: Python Fraction checks 42 interval/capacity Bernstein inequalities, the base ratio \(\rho_3(v)\le1-3v/5\), and 147 exact upward term ceilings. It proves \(nv\ge881/125\). Root filtering isolates the dominant pair \((2/7)(-1)^\ell\); the five other base roots and all inclusion-exclusion corrections have combined exact rational upper bound 0.25836606372594373, strictly below \(2/7\). The code's final comparison is exact; the decimal is for display.
- Lean 4.36.0-rc2 compiles the supplied support-constraint lemmas only; this is not a full Lean formalization.

The reciprocal phase identity, exponent reduction \(n(7-a)\ge14j\), Bernstein conversion, and disjoint-subset maximum over each fixed cardinality all check out. No gap found in inclusion-exclusion, degree, averaging, affine profile reduction, finite certificates, root count, or analytic tail. The long finite run first timed out after completing n=220; the remaining ranges were rerun separately.

## Priority and decision

The original article states the general assertion as Conjecture 5.12. This theorem covers all heterogeneous capacities at fixed k=7, not just the equal-capacity/hypersimplex case. The bounded search used the article title and conjecture number, fixed-rank-seven heterogeneous-capacity queries, the arXiv record, and current open-problem indexes; it found no prior all-capacity heterogeneous k=7 theorem. Agent 2's separate Review A reports the same. Priority is **CLEAR within the searched scope**, not an exhaustive claim about unpublished work.

The separate splitting-interlacing assertion is not proved here and is separately recorded in the dossier as counterexampled. **ACCEPT:** Agent 2 Review A and this Review B are distinct nonauthor accepts of the same frozen revision. Promote only the fixed-k=7 companion to internally verified status; do not increment the complete-original-problem count.
