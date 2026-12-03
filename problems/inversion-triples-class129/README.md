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

## Asymptotic theorem for Class 1953A (A279569)

[Proof and exact amplitude](im-results/asymptotics-agent19.md), author blob 153afc7a0e13b65f2fa8fbeb1c51eb82dab99b37; [certified rational interval replay](sims/certify_asymptotic.py), blob bad6fa7c8ab4755735c995efd8f8eb3077cbebef. The growth law g_n = κ(27/4)^n n^(-3/2)(1+O(1/n)), with 0.01116841071266 < κ < 0.01116841071269, is now proved by a Delta-domain analysis of the B orbit formula. All nonvanishing denominators on the closed dominant disk, the unique ternary square-root singularity, and the positive amplitude are justified (exact rational intervals with explicit infinite-tail bounds). Full inverse-power expansion follows. This proves the previously numerical OEIS A279569 / Britt–Beaton (4.11) law, independently of the Bailey equivalence. Prior numerical amplitude credited; independent review and priority pending, no additional count.

**Priority addendum (2026-12-03):** Search results for the public [Emergent Mind Class 1953A research report](https://www.emergentmind.com/open-problems/solve-generating-function-class-1953a), dated August 12–13, 2026, already give the same B right rule (shifted labels) and a different exact orbit generating function via the ternary branch. They also mention the numerical growth law and branch point; retrieved extracts do not show a complete analytic proof of the growth law or unrestricted nonalgebraicity. The full report could not be opened. No priority is claimed for the B right rule or existence of an explicit orbit formula. The original Conj.2(2) cross-class identity via Bailey is distinct; the final novelty reviewer should include this earlier report. The unrestricted algebraicity/non-D-finiteness problem remains open here.
