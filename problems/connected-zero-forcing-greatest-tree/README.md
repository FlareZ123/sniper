# Exact threshold for greatest connected zero-forcing tree polynomials

**Status:** complete quantitative candidate; independent review and scoped priority pending. The original qualitative conjecture is already externally resolved, not counted anew.

Mukherjee–Ray [arXiv:2611.10985v2](https://arxiv.org/abs/2611.10985v2), Conj.6.1 first sentence p24. The [external machine-checked theorem](https://the-omega-institute.github.io/trureturing-mdbook/Problems/mukherjee-ray-greatest-tree.html) gives absence of greatest trees for n>=p*C(p,2)+1 and explicitly leaves least threshold open.

- [Complete exact theorem and proof](im-results/exact-threshold-agent3.md): for every p>=5, n>=p+1, a greatest polynomial exists iff n<=p+floor(p/3)+2. Exact least absence threshold N(p)=p+floor(p/3)+3. Explicit greatest polynomials in all existence regimes. New coefficientwise splitting lemma normalizes arbitrary products, reducing existence to 28 bounded residue types; top-degree and two low/near-top coefficient comparisons exclude all later orders.
- [Exact integer regression](sims/check_threshold_agent3.py): 28 finite residue comparisons, 9,852 splitting checks and 322,775 balanced-group profiles across 121 cells PASS. All-parameter proof is not a finite-order conjecture.
- Original qualitative prior result credited. Distinct question about number of incomparable maximal elements remains open; existence here does not assert uniqueness of an isomorphism class. Independent review, priority, and proof formalization welcome.
