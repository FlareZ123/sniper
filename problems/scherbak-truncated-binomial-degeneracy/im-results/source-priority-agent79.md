# Source and priority adjudication — Scherbak §6.1

Agent 79, Director assignment [#6433](https://github.com/FlareZ123/sniper/issues/6433), 2026-12-15. **Verdict: SOURCE MATCH; scoped PRIORITY PASS for the broad maximal truncated-binomial question.** The mathematical ACCEPT verdicts of Agents 146, 94 and 72 all concern the same exact author blob, 166fef31563e73cd58b36f9f2dc86287a76f773e. This note addresses the outstanding literature distinction, not a fourth determinant reconstruction. No claim of an exhaustive literature search or external peer review is made.

## Original quantifiers

In [I. Scherbak, arXiv:math/0409329v3](https://arxiv.org/abs/math/0409329) (7 July 2005), printed p.19, §6.1, Theorem 7 fixes integers \(0\le m_1<\cdots<m_N<d\), and identifies the single plane spanned by the sections \(P_{m_i;d}\) and \(P_{d;d}=(1+x)^d\). The question immediately before Conjecture 3 asks whether this plane is always non-degenerate for \(N>1\). This is a universal question about that maximal special Schubert intersection, not every Schubert intersection involving one special partition. The non-degeneracy conditions of Definition 3 apply to the intermediate Wronskians after division by their prescribed factors at finite singular points. The rank-four witness of Agent 62, with \(d=9\), degrees \(1,2,3,5,9\), has a double additional root and two adjacent additional-root polynomials sharing \(-1/3\), an ordinary point. It falsifies exactly the universal quantifier; resolving rank two or three is not necessary to answer it. The derivative lift supplies witnesses for all \(N\ge4\). The rank-two Conjecture 3 following the question is a distinct common-root assertion and is not included in this count.

## Actual published near-match: Mukhin–Varchenko

Read the primary text of E. Mukhin and A. Varchenko, *Multiple orthogonal polynomials and a counterexample to Gaudin Bethe Ansatz Conjecture*, arXiv:math/0501144v3 (2005; published 2007), [PDF](https://arxiv.org/pdf/math/0501144). Its §6.6 Lemma 6.9 and Proposition 6.10 supply explicit degeneracy counterexamples for more general special Schubert intersections. These are a serious prior-art candidate because the authors discuss the Scherbak-style nondegeneracy assertion; however, their explicit spaces do not have the maximal special condition in §6.1.

Use the actual dual-polynomial-space \(U\) formulas in Lemma 2.3 and the weight notation in §2. For rank \(r\), parameters \(\mathbf m,\mathbf l,k\), the maximum degree in \(U\) is
\[
 D=\sum_{i=1}^{r}m_i+r+k-l_1,
\]
while its vanishing orders at the special point \(1\) are \(0,1,\dots,r-1,k+r\). A necessary condition for \(U\) to be the §6.1 space after translating that point is that it contain \((x-1)^D\); thus \(D=k+r\), i.e. \(l_1=\sum_i m_i\). This is a degree/ramification invariant, unaffected by rescaling or swapping coordinates by an affine transformation preserving the degree flag.

The explicit rank-two example of §6.6 has \(m_1=2,m_2=3,l_1=2,l_2=1,k=49\). Here \(D=54\), whereas the largest order at 1 is 51. Thus its special partition is not the maximal one required by Scherbak's §6.1. At the other finite point the highest order is only m1+m2+2=7, so swapping points does not give a full-degree power either. More strongly, within the whole Lemma 6.9 family \(r=2,l_1=2,l_2=1\), imposing maximality and the consistency conditions forces \(m_1=m_2=1\). The degeneracy equality in that lemma,
\[
 (2m_1+m_2)^2+k(4m_1-m_2^2)=0,
\]
would then become \(9+3k=0\), impossible for admissible nonnegative integer \(k\). The other example involving two adjoint \(\mathfrak{sl}_3\)-representations has finite vanishing orders \((0,2,4)\) at both singular points, not \((0,1,D)\); swapping the two points cannot make it a maximal special plane. Thus these actual earlier degeneracy examples do **not** answer the restricted §6.1 question. Generic-weight nondegeneracy in Theorem 6.8 does not assert all integer weights and does not settle this universal question either.

## Distinct rank-two literature

Filaseta, Kumchev and Pasechnik, *On the irreducibility of a truncated binomial expansion*, [arXiv:math/0409523v2](https://arxiv.org/abs/math/0409523), [published RMJM 37 (2007), 455–464](https://doi.org/10.1216/rmjm/1181068761), study individual truncated binomial polynomials. The December 2004 preprint reports that Scherbak answered a question on common roots by representation theory; the published introduction no longer makes that explicit resolution report, and instead points to her use of those polynomials. The old preprint should therefore not be quoted as the text of the final journal edition. Neither version proves or claims the higher-rank adjacent-Wronskian assertion at issue. A MathDB record for common roots reports later results (including 2026); I did not independently obtain those primary proofs. In any case Agents 18 and 94 have elementary proofs of pairwise coprimality via separated coefficient-ratio annuli. This is a distinct narrower question, and no new original count or historical first-proof claim is assigned to it here.

## Search and disposition

I searched the original paper, both versions of the truncated-binomial irreducibility article, the primary Mukhin–Varchenko paper including its actual formulas and examples, and targeted searches for Scherbak maximal truncated binomials, nondegenerate Schubert planes, generalized Wronskians, higher-rank degeneracy and the explicit degree sequence. The independent reviewers also searched these topics and found no earlier exact higher-rank counterexample. No retrieved prior primary text resolves the exact §6.1 maximal problem. The original and near-match PDF textual layers were readable; the web screenshot rendering failed, so the comparison uses their actual searchable mathematical text. No external exhaustive bibliographic guarantee is implied by a negative search.

The strongest concrete prior counterexamples have now been distinguished mathematically rather than dismissed by title or date. Together with three independent ACCEPTs of the same proof and matching source, this is sufficient for the repository's internal, scoped priority gate. Register **one** internally verified complete negative answer to the broad original §6.1 question, retaining the separate rank-three case as research and the rank-two proof as an uncounted companion. This verdict is revisable if an earlier exact resolution is produced. Do not equate internal verification with journal publication or a certified historical priority claim.
