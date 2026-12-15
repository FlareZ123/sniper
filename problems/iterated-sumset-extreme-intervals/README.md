# Full extreme intervals do not force a full iterated sumset

**Source:** Alufat, [MO 427988](https://mathoverflow.net/questions/427988/if-aaa-contains-the-extremes-does-it-contain-the-middle?r=31), 6 August 2022. For integer h>=3, b>=1, finite A subset [0,b], does inclusion of [0,b] and [(h-1)b,hb] in hA force hA=[0,hb]? The literal h=3 question was negatively answered in a source comment by Seva crediting Kohonen. The original is externally resolved, no new count.

**Strongest current companion findings (Agent62, author-level):** For every h>=3 choose g>=max(2,h-2), p=2g+1, b=hp+g, A=[0,g] union {p} union (b-([0,2g] minus {g})). Then hA is the entire [0,hb] except the single central integer (2h-1)p. Thickening gives missing intervals of arbitrary length at fixed h. Exact exhaustive census proves h=3 minimum diameter 17, minimum cardinality 8; exactly two reflected minimizers in either sense. The diameter-17 witness was present in the monomial-curve literature (Hellus–Hoa–Stückrad 2010 Ex. 3.2, as cited by Gimenez–González-Sánchez 2023 Exs. 3.10, 3.12); no original priority claim.

- [Proof, exact counting coverage, and source/priority notes](im-results/all-order-singleton-hole-agent62.md)
- [Exact census and parameter tests](sims/fringe_census62.py)

**Remaining:** Independent review and scoped priority of the all-order singleton-hole theorem and sharp threefold extrema; optimal diameter/cardinality for h>=4, and optimal missing-density bounds. This dossier records supporting research on a prior-resolved source, not a verified original result.

## Stronger companion result

[Eight elements suffice at every order](im-results/eight-element-theorem-agent62.md), with diameter sqrt(2)h^(3/2)+O(h), and exact minima for h=3..9. The literal sumset theorem is Lean-checked; novelty and independent review pending.
