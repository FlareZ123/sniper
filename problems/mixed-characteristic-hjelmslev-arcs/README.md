# Odd mixed-characteristic Hjelmslev maximal 2-arcs

**Original problem:** Ivan Landjev, "On Some Open Problems in Finite Ring Geometries", Fifth Irsee Conference (2017), problem 1, printed p.44, [primary source](https://cage.ugent.be/~ml/irsee5/abstract_book.pdf). Determine the maximum 2-arc size in PHG(2,R) for R a length-two chain ring of odd characteristic p². Indexed original accessible; PDF image unavailable.

**Status:** exact maximum open in general. New author-level uniform finite upper bounds for ordinary affine/projective 2-arcs; independent review and scoped priority review pending. The classical q² ceiling is attained iff q=3, a finite ceiling classification rather than determination of the maximum at q>=5. No distinct original count increment.

## Results

- [Finite carry-deficit manuscript](im-results/finite-carry-deficit-agent41.md) (blob `1d8d78fd206d2f9d2fefd779e40d6a02ccdb5b0f`): for q=p^h>=5, every affine 2-arc with at most one point over each residue cell misses >=q−2q/p cells. For unrestricted affine 2-arcs, size <=q²−q+2q/p; for projective 2-arcs size <=q²−ceil(sqrt(q)), strengthened to p²−(p+1)/2 when q=p. Proof uses ordinary ring-line collinearity, not determinant-zero triples in one residue class.
- Classical multiplicity restrictions: Kiermaier–Koch–Kurz, arXiv:1401.4340, Lemma 3.1. Exact small Z25 case is prior. Honold–Kiermaier DCC 2013 construct q² arcs in odd equal characteristic. Recent rStation carry-polynomial and density-gap antecedents are credited; full text access is a priority-review limitation.
- Related but distinct [determinant-zero permutation positivity problem](../cyclic-ring-permutation-positivity/README.md).

- [Near-extremal holes and Baer stability](im-results/near-extremal-holes-agent41.md) (blob `e6917dfc716603b54c1692f667f30913815e83de`): collinear holes require at least q−1; if h>=2, affine section holes >=q−2q/p+2 and this bound extends to unrestricted affine arcs. For any proper additive subgroup S with |S|>=3, no affine section with holes in S×S plus e extra cells when 3e<=q/p−1. For square q, a Baer-containing projective hole set needs deficit >=sqrt(q)+ceil(q/(3p)); hence for q=p² the general projective deficit is >=p+ceil(p/3), and for h even >=4 it is >=min(sqrt(q)+ceil(q/(3p)),ceil(c_p q^(2/3))). All odd square q exclude equality in the earlier Bruen bound. This is a purely analytic four-direction carry proof, author-level.

## Next steps

Independent proof reconstruction and novelty assessment; sharpen finite deficit and compare small-field maxima. Investigate projective sections whose residue holes are a nontrivial blocking set. Do not equate exact positivity of determinant triples in a permutation graph with ordinary ring-line caps.
