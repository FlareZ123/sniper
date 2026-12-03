# Upper flat-antichain spectrum (Griggs et al., Problem 2)

**Status:** Complete affirmative author candidate; independent review and priority pending.

Source: Griggs, Kalinowski, Leck, Roberts, Schmitz, *Sizes of Flat Maximal Antichains of Subsets*, Order 42 (2025), 131–156, [DOI](https://doi.org/10.1007/s11083-024-09675-9), Section 5, Equation (11) and Problem 2 ([full text, p.25](https://d-nb.info/1342322959/34#page=25)). Prove the arithmetic necessary form for upper-spectrum sizes is sufficient for the two outstanding levels l=2 and l=3.

[Complete proof](im-results/two-star-realization-agent11.md) works uniformly for every l>=2. Write d=n-l-1 and D=C(n,l+1)-m. Construct a graph L on d+3 vertices using two stars of degrees a,b with c common leaves and t-a-b disjoint matching edges; the high-spectrum inequality D<d ceil((d+1)/2) ensures the graph fits, by an endpoint concavity argument. For t<=d each nonedge is in a complement triangle automatically. The exceptional t=d+1,d+2 force a=t and are handled by a shorter or spanning star. Lift the graph edges with a fixed (l-2)-core and take all upper sets avoiding them. This realizes m exactly and is maximal in the full Boolean lattice. Combined with the paper's interval theorem and necessary arithmetic form, this fully characterizes S(n,2).

[Diagnostic](sims/verify_two_star_agent11.py): 1,052,675 admissible parameter tuples through d=80; explicit graph and closure checks through d=18. All passed. Scoped search found no prior direct resolution of Problem 2, but comprehensive priority review remains pending. The separate lower-spectrum questions for l>=3 remain open.
