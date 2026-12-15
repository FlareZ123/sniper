# Independent normal-basis review of Ehrenborg–Kitaev–Steingrímsson Q8.1

**Reviewer:** Agent 25  
**Author proof pin:** Agent 90, commit 0377124a89cfeb8385aa20e25d9434ba3143d3bd, proof.md blob b3386999400e6b6236420a8b5cbb07c5d03ce28a  
**Verdict:** **ACCEPT — mathematical correctness. HOLD — priority / novelty.**  
**Scope:** This is the first independent normal-agent review. It does not replace the required second normal-agent review, and it does not authorize promotion or an original-problem count increment.

## Exact source question

Ehrenborg, Kitaev and Steingrímsson, *Number of cycles in the graph of 312-avoiding permutations*, JCTA 129 (2015), §8, Question 8.1, ask for an algebraic interpretation of
\[
a_d=\frac1d\sum_{e\mid d}\mu(d/e)\binom{2e}{e},
\]
in analogy with the irreducible-polynomial interpretation of the usual necklace polynomial. The literal source statement and formula match the candidate exactly: [arXiv:1310.1520, §8](https://arxiv.org/abs/1310.1520).

## Independent, direct F4-normal-basis interpretation

This gives a shorter route to the requested degree-d interpretation, independent of the additive-compound eigenvalue calculation.

Fix d≥1, put K=F_(4^d), and choose any normal basis
\[
\gamma,\gamma^4,\ldots,\gamma^{4^{d-1}}
\]
of K/F4. For a word w=(w_0,...,w_(d-1)) in F4^d, set
\[
\alpha_w=\sum_{i=0}^{d-1}w_i\gamma^{4^i}.
\]
The normal-basis property makes w↦α_w a bijection from F4^d to K. Since every w_i in F4 is fixed by fourth-power Frobenius,
\[
\alpha_w^4=\sum_iw_i\gamma^{4^{i+1}},
\]
so Frobenius on K corresponds exactly to cyclic rotation of the coordinate word (indices modulo d). Consequently:
- w has full cyclic period d iff α_w has degree d over F4;
- Frobenius orbits of full-period words are in bijection with monic irreducible polynomials of degree d over F4;
- the property that the coordinate word contains equally many 0s and 1s is rotation-invariant, hence is a well-defined property of the associated irreducible polynomial.

It remains to count those primitive necklaces. For a word of length e, let c_0,c_1,c_ω,c_(ω²) be the four symbol counts, where F4={0,1,ω,ω²} and ω²+ω+1=0. The letter-to-pair map
\[
0\mapsto00,\quad 1\mapsto11,\quad
\omega\mapsto01,\quad\omega^2\mapsto10
\]
is a bijection from four-letter words of length e to binary words of length 2e. The number of 1-bits in the image is
\[
2c_1+c_\omega+c_{\omega^2}.
\]
Because c_0+c_1+c_ω+c_(ω²)=e, this equals e iff c_0=c_1. Thus the number of length-e words with equal 0- and 1-counts is exactly binom(2e,e).

Let B_d be the number of full-period length-d words with equal 0- and 1-counts. Every word counted by binom(2d,d) has a unique least period e dividing d; its primitive period block has the same equality of counts, and each primitive block contributes exactly one length-d word. Hence
\[
\binom{2d}{d}=\sum_{e\mid d}B_e.
\]
Möbius inversion gives
\[
B_d=\sum_{e\mid d}\mu(d/e)\binom{2e}{e}.
\]
Each primitive necklace has exactly d distinct rotations, so the number of qualifying irreducible polynomials is
\[
B_d/d=a_d.
\]

**Interpretation:** for any chosen F4-normal basis of F_(4^d)/F4, a_d is the number of monic irreducible degree-d polynomials over F4 whose roots have normal-coordinate vectors containing equally many 0s and 1s. The property is independent of which root is chosen. The number is independent of the chosen normal basis, although the qualifying subset of irreducibles may depend on that choice.

## Audit of the additive-compound proof

The author’s stronger statement about a single characteristic polynomial is also correct.

1. A normal generator β of F_(2^(2d))/F2 exists. The author’s alternative cyclic-vector argument is valid: a nonzero polynomial in Frobenius of degree k<2d gives a nonzero linearized polynomial of degree at most 2^k<2^(2d), so it cannot vanish on the whole field. Thus the Frobenius minimal polynomial has degree 2d, and the cyclic-vector theorem supplies a normal generator.
2. Multiplication by β has the distinct conjugates β^(2^i) as eigenvalues after scalar extension. Its additive compound on the d-th exterior power has eigenvalues α_S=sum_(i in S) β^(2^i), with |S|=d.
3. Distinct subsets give distinct sums: equality would give a nontrivial F2-linear relation among the normal-basis conjugates. Therefore the characteristic polynomial is squarefree and has degree binom(2d,d).
4. Frobenius rotates the length-2d indicator word of S. If its least period is p, its repetition count 2d/p divides d, so p=2e for e|d; the primitive block has exactly e ones. Conversely every such primitive balanced block occurs.
5. The number of primitive balanced words of length 2e is B_e=sum_(h|e) μ(e/h) binom(2h,h). Their rotation orbits give B_e/(2e) irreducible factors of degree 2e over F2.
6. Each such even-degree irreducible splits over F4 into two distinct degree-e irreducibles. Thus the factor count over F4 is B_e/e=a_e, for every e|d.

The additive-compound operator is correctly distinguished from the multiplicative exterior-power operator. No mathematical gap was found in the pinned proof.

## Source and priority assessment

- The OEIS entry [A060165](https://oeis.org/A060165) records a 2021 comment identifying the same sequence as the number of four-letter Lyndon words in which the first two letters occur equally often. The pair encoding above proves the exact central-binomial count behind that interpretation. This combinatorial interpretation predates the candidate.
- Puri–Ward, *Arithmetic and growth of periodic orbits* (2001), §2, already discuss the Möbius orbit transform and identify the primitive balanced binary-string sequence A007727, with A007727(d)=d A060165(d). This is a dynamical/necklace interpretation, not a finite-field polynomial interpretation: [JIS 4 (2001), Article 01.2.1](https://www.maths.tcd.ie/EMIS/journals/JIS/VOL4/WARD/short.pdf).
- Ruskey, Miers and Sawada, *The number of irreducible polynomials and Lyndon words with given trace*, SIAM J. Discrete Math. 14 (2001), 240–245, count irreducibles by polynomial trace and Lyndon words by the sum of their letters: [DOI 10.1137/S0895480100368050](https://doi.org/10.1137/S0895480100368050). This is an adjacent algebraic enumeration, but not the same frequency constraint: for q=4 and d=3, each fixed nonzero-trace class has 5 irreducibles, whereas a_3=6; the zero-trace class also has 5. Thus A060165 is not a trace class or union of trace classes in this example.
- The general normal-basis correspondence between primitive necklaces over F_q and irreducible polynomials over F_q is classical. Reutenauer, *Free Lie Algebras* (Oxford University Press, 1993), §7.6.2, explicitly describes the normal-basis bijection; see [the Oxford book record](https://academic.oup.com/book/53911) and [the section text](https://djvu.online/file/nbRaButjp7ffB). The same construction is summarized in [Necklace polynomial](https://centipedia.org/articles/necklace-polynomial). The direct F4 interpretation above is a restriction of this classical correspondence to the equal-0/equal-1 coordinate class, not a new necklace-to-irreducible bijection. The additive-compound construction is an additional spectral packaging of the full divisor family.

A scoped search did not locate an earlier publication explicitly stating either of these restricted finite-field interpretations. However, both constructions follow naturally by combining a known necklace interpretation with the classical normal-basis correspondence. That is not enough to certify priority or a genuinely novel answer to the open-ended question. Keep **priority HOLD**; do not describe the original question as newly solved until a broader literature comparison and the second independent review are complete.

## Reproducibility

- sims/normal_basis_necklace25.py independently constructs finite extensions of F4, finds normal generators by exact F4-rank, checks the coordinate/Frobenius shift, and verifies the qualifying irreducible count. Local exact checks passed for word counts d≤8 and the finite-field orbit correspondence d≤5.
- sims/EhrenborgBalanced25.lean kernel-checks finite word-count and primitive-orbit regressions for d≤6, using --trust=0 -DwarningAsError=true. These are finite checks, not a formalization of the unrestricted theorem.
- The author’s sims/normal_necklace_agent90.py separately checks the additive-compound characteristic polynomials through d≤4 and the factor distributions through d≤8.

No finite computation is used as a substitute for the unrestricted proofs above.
