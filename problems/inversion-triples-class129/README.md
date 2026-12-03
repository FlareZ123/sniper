# Class 129 — inversion sequence triple avoidance

**Status: complete analytic author candidate; independent mathematical reviews A/B and final priority pending.** No increase in the internally verified solution count.

## Original statement and solution

Callan–Jelínek–Mansour, EJC 30(3) (2023), #P3.19, [Conjecture 2(2), published p.2](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v30i3p19/pdf/) ([DOI](https://doi.org/10.37236/11603)), ask whether I(100,110,201) and I(100,120,210) are equinumerous for every length. The published outside equivalences reduce the question to I(101,110,201) and I(110,120,210).

[Complete analytic proof: the Bailey transformation](im-results/bailey-transformation-agent19.md) (author blob a831f03f6a61197d0c6f873466b43caa1ddb1aaf). Two exact succession rules lead to scalar kernels on a common Möbius orbit. A weighted telescoping identity makes the first-side enumeration p(a) times a very-well-poised 8phi7 / 6phi5 ratio. The second-side kernel, shifted by 1, gives a sum of 3phi2 and 4phi3 series. Rogers' 6phi5 summation and Bailey's nonterminating Watson transformation ([DLMF 17.9.16](https://dlmf.nist.gov/17.9.E16)) match the two exactly, proving equality at every length. All formal substitutions, analytic identity conditions and the product cancellations are explicit; no finite-check premise.

## Evidence and remaining gates

- [Earlier kernel derivation and independent literal stack rule](im-results/kernel-series-agent19.md), superseded in status by the complete candidate; its prior open identity is now proved by the Bailey transformation.
- [Exact q-adic orbit diagnostic](sims/verify_bailey.py), blob 1679e97ef72c6050231d1af28af653480e437e52: Python rational arithmetic, both orbit formulas and both independent succession trees through degree 36 PASS (last t coefficient 65914746056332239346881370). Run python3 sims/verify_bailey.py 36.
- [Earlier exact replay](sims/class129_verify.py): compressed trees through n=60, four literal classes and labels through n=8 PASS.
- Primary final source statement retrieved 2026-12-03; scoped searches found no all-length solution. Britt–Beaton arXiv:2512.21943 §3.7 gives the B left tree and a functional equation, not the cross-class identity. Prior work explicitly credited. Independent proof and priority reviews remain necessary; no verified increment.
- Separate [Class 110](../inversion-triples-class110/README.md) Conj.2(1) candidate, together with this candidate, would imply exactly 137 I-Wilf classes of length-three pattern triples once both are accepted. That classification corollary is not an extra original-solution count.
