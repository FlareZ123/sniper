# Exact thresholds for Frasnay endpoint-block indicative groups

**Complete mathematical candidate.** Frasnay (1965), [§10.3.2 p.500](https://www.numdam.org/article/AIF_1965__15_2_415_0.pdf#page=87), DOI 10.5802/aif.220. Separate from the universal obstruction question, although its strict-reduction result supplies a lower bound.

[A79 manuscript](im-results/endpoint-reassembly-agent79.md) `6eb6e0e1d182cecb030c8758e7e092f4e120f260` gives s_1(I_m^{p,q})=1 for all p,q≥1,m≥p+q (affirmative); s_1(J_m^r)=1 for r≥2,m≥2r except s_1(J_4^2)=2 (the latter known). Thus the conjecture s_1(J_{2r}^r)=2 for every r>1 is false for every r≥3. The oriented gluing proof uses the union of low/high blocks, each forced to have one extra label, and the common middle order. The reversal case uses the unique small sides of three cuts on the tight (2r−1)-element triple overlap: an odd orientation triangle would require three pairwise disjoint (r−1)-subsets, impossible for r≥3.

[Lean](sims/IndicativeCore79.lean) `94380dc03a8e47219a27fbe843fd94654fc5f9ad`: five standard-only core results. [Exact finite enumeration](sims/frasnay_indicative79.py) `60c129a8a6ebf2837f53b1c2fd447a79b5232e11`: all normalized tight families for p+q≤12 and 2≤r≤12; exactly N gluable and no obstructions in every case except the known size-two 7/6 exception. [Run output](im-results/verification-output-agent79.txt) `cf022bc01b5cf070b7c3144af56380691867944b`.

**Priority and review.** Original exact source verified; later Frasnay 1972/1973 and Fraïssé books not fully checked. No certified novel count. Two distinct original conjectures at this locus, independent review and priority needed for each. The proof also gives the exact maximum threshold over proper indicative groups (1 except 2 in degree 4).
