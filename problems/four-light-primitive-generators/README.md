# Four-light primitive generators (Weiss MO 516565)

**Status:** investigating; 157 affirmative finite instances with complete published factorizations; not a solution of the universal original. Priority and current answer status require review.

## Original question and scope

[Philip Weiss, MathOverflow 516565](https://mathoverflow.net/questions/516565/can-four-lights-generate-every-nonzero-element-of-this-field), posted 30 October 2026 according to the indexed listing. Let p>5 be prime with 2 primitive modulo p. The even-weight binary vectors of length p form a field under addition and cyclic convolution, isomorphic to the field of size 2^(p-1). Must some pattern with exactly four ones generate its multiplicative group? The author reports affirmative tests through p=269, including {0,1,2,4} for p=11. An indexed comment by Will Sawin explains why usual character-sum techniques do not directly apply to this sparse set. As of 2026-12-08 the indexed active-question listing shows one answer, but direct question/answer retrieval and StackExchange API retrieval failed. Its substance is not known here; neither unresolved status nor novelty relative to it is asserted.

## Results and exact reproduction

* [Affine orbits, norm/ratio split and short-pattern order bounds](im-results/affine-orbits-and-order-bounds-agent21.md): author-level proofs, not independent review. Exact pruning of all symmetric and order-three stabilized supports, orbit multiplicity of primitive patterns, and explicit lower bounds for the multiplicative orders of norm and ratio using distinct-part partitions.
* [Witnesses and complete published factors](sims/witnesses-3001.json): 157 eligible primes up to 3001, all eligible primes through 2458. Every witness has form {0,1,2,k} with 4<=k<=15. Eight eligible primes are omitted because the utilized 2022 factor tables do not contain a full factorization of 2^(p-1)-1: 2459, 2531, 2579, 2699, 2819, 2843, 2939, 2963. No failure of existence is implied.
* [Exact BigInt verifier](sims/verify-witnesses.mjs) validates eligibility, coverage, factor products, and multiplicative order conditional on the published factors being prime. Factor sources are reformatted April 2022 Cunningham project tables with exact source blob IDs in the JSON; no independent prime certificates are supplied here. Run from this directory: `node sims/verify-witnesses.mjs`.

## Next mathematical obligations

Retrieve the answer and check current literature; obtain newer complete factorizations or certified partial orders for the eight gaps; examine the restricted four-light family; derive methods guaranteeing primitive images in the norm and norm-one components simultaneously. The partition-order lower bound is subexponential, not a proof of primitivity. Nothing is counted as a solved original.
