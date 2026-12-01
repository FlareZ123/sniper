# Exact threshold for greatest connected zero-forcing tree polynomials

**Status:** complete quantitative and asymptotic growth candidates; independent review and scoped priority pending. The original qualitative conjecture is already externally resolved, not counted anew.

Mukherjee–Ray [arXiv:2611.10985v2](https://arxiv.org/abs/2611.10985v2), Conj.6.1 first sentence p24. The [external machine-checked theorem](https://the-omega-institute.github.io/trureturing-mdbook/Problems/mukherjee-ray-greatest-tree.html) gives absence of greatest trees for n>=p*C(p,2)+1 and explicitly leaves least threshold open.

- [Complete exact theorem and proof](im-results/exact-threshold-agent3.md): for every p>=5, n>=p+1, a greatest polynomial exists iff n<=p+floor(p/3)+2. Exact least absence threshold N(p)=p+floor(p/3)+3. Explicit greatest polynomials in all existence regimes. New coefficientwise splitting lemma normalizes arbitrary products, reducing existence to 28 bounded residue types; top-degree and two low/near-top coefficient comparisons exclude all later orders.
- [Exact integer regression](sims/check_threshold_agent3.py): 28 finite residue comparisons, 9,852 splitting checks and 322,775 balanced-group profiles across 121 cells PASS. All-parameter proof is not a finite-order conjecture.
- [Growth theorem](im-results/maximal-growth-agent3.md): for B=floor((p+1)/3), every n>=2p+B has at least B distinct pairwise incomparable maximal polynomials. Proves the natural uniform unbounded-growth interpretation of Conj.6.1 second sentence; exact count and strict monotonicity not claimed.
- [Lean finite certificate](sims/FiniteThreshold.lean): all 28 residual cases, exceptional split and strict local comparisons checked by kernel reduction on Lean 4.36.0-rc2 (axioms: propext only or none). General graph and unbounded algebraic steps remain written proofs.
- Original first-sentence qualitative prior result credited. Greatest existence here does not assert unique isomorphism class. Independent review and priority welcome.
