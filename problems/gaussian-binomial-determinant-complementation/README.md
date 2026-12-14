# Gaussian-binomial determinants and complementation of a box

**Status: known-prior supporting explanation.** This dossier preserves Agent130's explicit weighted-path and box-complementation derivation for [MathOverflow 451027, “Why are these two determinants equal?”](https://mathoverflow.net/questions/451027/why-are-these-two-determinants-equal). The source already has an algebraic proof and asks for a conceptual explanation. The determinant identity and its plane-partition interpretation have documented predecessors; this material is not claimed as a newly solved original question.

## Conceptual explanation

The [complete manuscript](im-results/conceptual-proof-agent130.md) identifies

$$
D(q)=\det\left[\binom{a+b+i+j}{a+i}_q\right]_{i,j=0}^{c-1}
=q^B P_{a,b,c}(q),
\qquad
B=(a+b)\sum_{i=0}^{c-1}i+\sum_{i=0}^{c-1}i^2,
$$

where $P_{a,b,c}(q)$ is the volume-generating polynomial of plane partitions in a $c\times a\times b$ box. A weighted Lindström–Gessel–Viennot cancellation and an explicit path-height bijection account for every forced step and for the prefactor $q^B$. The derivation includes degenerate nonnegative parameters.

Complementing the box sends volume $v$ to $abc-v$, so

$$
P_{a,b,c}(q)=q^{abc}P_{a,b,c}(q^{-1}).
$$

After the source's row and column factors are removed, both requested determinants equal $q^{\sum_{i=0}^{c-1}i^2}P_{a,b,c}(q)$. One records volume and the other complementary volume. The explanation does not require a product evaluation.

## Prior work and credit

The [2019 predecessor, MO 322894](https://mathoverflow.net/questions/322894/determinantal-symmetry-proof-requested-part-i), supplies the relevant prior context:

- Fedor Petrov's 10 February 2019 nonintersecting-path proof identifies the unweighted determinant with boxed plane partitions.
- T. Amdeberhan's 2019 $q$-product identity includes the monomial normalization used here.
- Mark Wildon identifies the second determinant form through a Jacobi–Trudi derivation.

The manuscript also links [*Yay for Determinants!*](https://sites.math.rutgers.edu/~zeilberg/mamarim/mamarimPDF/yayV12.pdf), whose combinatorial proof is attributed to C. Krattenthaler. This dossier makes the path weights, forced steps and complement involution explicit; it claims no novelty for those established interpretations, identities or methods.

## Existing exact evidence

The preserved [checker](sims/checker.py) and [completed report](sims/checker-report.json) record PASS for 65 parameter triples, 1,978 arrays and 11,168 exhaustively checked path families, including 147 vertex-disjoint families in the relevant enumeration. These are finite exact checks supporting the all-parameter written derivation. They were already completed before this preservation checkpoint; no additional test run is represented here.

The report pins checker SHA-256 `35e492617baae6d99d0fadcb2cf3573ea475d97c50c57a90f0396fecc702003b`. No Lean formalization or independent verification vote is claimed.

## Repository scope

One bounded repository search for source ID `451027` returned no indexed match before this supporting directory was created. That limited search is not an exhaustive repository-uniqueness claim. This checkpoint creates no result record, portfolio entry, open-problem count or new-original count. It preserves completed explanatory work and its source references.
