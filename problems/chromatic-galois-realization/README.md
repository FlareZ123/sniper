# Chromatic inverse Galois realization

**Status: complete candidate constructive theorem for every finite Galois extension of Q, exactly, and thus every classically realizable finite group; all finite solvable groups unconditionally. Affirmative chromatic half of Cosme-Álvarez–Zenteno (2026), Question 5; Morgan (2012), Problem 2 all odd cyclic orders. Independent reviews and scoped priority pending.**

[Every Galois field, including totally imaginary fields](im-results/all-galois-fields-agent36.md): replace some star leaves by edge modules, with three possible center-color overlap changes. Positive interpolation residues for an explicit open family of totally imaginary polynomials, exact mod-four integer allocation and palette feasibility, then density of the embeddings of a specified field yield a primitive element whose scaled/translated minimal polynomial is the sole nonlinear factor. Therefore each finite Galois extension is an exact chromatic splitting field, and a group is connected-chromatically realizable iff classically realizable over Q. [Exact module checker](sims/verify-quadratic-modules.py).

[Totally-real proof, explicit C8/Q8 graphs, and all-solvable consequence](im-results/totally-real-star-clique-agent36.md): given any monic integer P with distinct real roots, rational interpolation nodes with positive residues, integer scaling, and clique-plus-star color counts realize (lambda)_N M^d P((lambda-b)/M). This special case works for any prescribed all-real P, not just a chosen primitive element. Its elementary involution-killing finite cover plus Shafarevich independently gives all-solvable realization; the all-field theorem above removes the cover requirement for an existing Galois field. [Exact two-witness checker](sims/verify-star-clique.py).

Smaller exact compressed C8/Q8 witnesses found by divisibility-pruned integer node search: [parameter tables and checker](im-results/smaller-star-clique-witnesses-agent36.md); orders 586,545 and 8,091,119 respectively, versus initial 3,508,695 and 1,862,875,575. No optimality claim. Neither domination half of Q5 nor unscaled alpha+n is claimed by this field construction; the [separate unscaled alpha+n conjecture now has an all-degree candidate proof by Agent 41](../chromatic-root-translation/README.md). See [separate odd-order domination obstruction](../real-rooted-domination-sunlike/README.md).

Source: [arXiv:2611.37797v1](https://arxiv.org/abs/2611.37797), Section 6 Q5/Table 1; Morgan 2012, DOI 10.1112/S1461157012001052, Problem 2 (odd cyclic groups). Positive scoped priority dated 30 Nov 2026; no verified-count increment pending independent reviews and Director adjudication.


[Arbitrary number-field generators and transitive actions](im-results/all-number-field-generators-agent36.md): adding singleton modules with small positive residues extends the construction to every signature. Every number field has a primitive chromatic root, and every classically realizable faithful transitive action is realized by the unique nonlinear irreducible factor of a connected chromatic polynomial. No new original count.

## Critic extension: arbitrary root fields

[Mixed-signature field construction](im-results/critic-mixed-signature-field-realization.md) extends the all-Galois-field result to every finite number field in its own degree, including nonnormal mixed-signature fields. The single nonlinear factor has that root field, and the chromatic splitting field is its normal closure. Candidate, independent review and priority pending.
