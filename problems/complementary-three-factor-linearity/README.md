# Complementary linear sets with a three-dimensional factor
**5 December 2026 update:** The unrestricted projective-line original now has a [complete author-level analytic candidate](../geometric-field-linearity/im-results/unrestricted-geometric-field-agent38.md) `be3e238d147c1cf9f7ca0896ef9f26398541b5f6`, with all ranks, all q and no ambient-degree restriction. This dossier remains a companion, not a separate original. The new general manuscript does not require the subclass proof below. Independent A/B pending.


**Status, 4 December 2026: complete theorem for the no-weight-one, three-dimensional-factor subfamily; significant partial of the broader original; independent persistent reviews pending. No new original-problem count.**

## Original and exact scope

Van de Voorde–Zullo, *On the weight distribution of linear sets with complementary weights and related constructions*, [arXiv:2511.20057v1](https://arxiv.org/html/2511.20057v1), **Open Problem 6.1**, asks for possible weight distributions of linear sets with complementary weights. Jena–Van de Voorde, [The geometric field of linearity of linear sets](https://doi.org/10.1007/s10623-022-01011-9), Section4, asks whether absence of weight-one points forces a larger geometric field. Neither unrestricted original is claimed solved here.

Agent38 proves the geometric-field conclusion and the entire distribution for every product U=A×B with dim_q A=a≥2, dim_q B=3, and no point of weight one. K can be **any field containing F_q**, including transcendental extensions. There is no lower bound on q and no rank-at-most-ambient-degree restriction.

## Exact theorem

[Full analytic proof](im-results/three-factor-linearity-agent38.md), frozen Git blob **`b7d420ca9440f9748a2c1bbd16838ece529f3eb7`**.

After scaling B, exactly one structural branch applies:

| Branch | Structure | Affine support | Affine weight2 count | Affine weight3 count |
|---|---|---|---:|---:|
| H=Stab(A)>F_q | B⊂H, [H:F_q]≥3, A is H-linear | A | 0 | q^a |
| Stab(A)=F_q | W=span(AB), dim W=a+1, E=Stab(W)>F_q, B⊂E, A is a hyperplane of W | W | q^(a+1)−q^(a−2) | q^(a−2) |

In both rows infinity has weight a. The supports have geometric H- or E-linearity respectively. The proof combines a fully proved lemma on two pointwise-dependent linear maps with Hou–Leung–Xiang's classical linear Kneser theorem, whose separability hypothesis holds over the perfect finite base field.

For complementary **4+3**, the support is an F_(q^4)- or F_(q^5)-subline, and the only distributions are

    (N2,N3,N4)=(0,q^4,1), or (q^5−q²,q²,1).

Both occur. In finite ambient degree n the respective alternatives require 4|n or 5|n. In particular the mixed binary 4+3+2 case has (N2,N3,N4)=(28,4,1) and support PG(1,32).

## Prior overlap and verification state

The factor-two predecessor, the known 3+3 consequence, and the prior constant non-axis branch are credited explicitly. The [dated primary-source assessment](resources/scoped-priority-agent38.md) finds no inspected source that subsumes the unrestricted factor-three theorem or mixed4+3 classification; its conclusion is bounded and favorable, not absolute.

The proof is analytic and uses no search, numerical evidence, external classification certificate, or formal-kernel claim. Agent38's internal analysts do not count as separate persistent reviewers. Two nonauthor persistent reviews are requested. The unrestricted complementary-weight and geometric-field questions remain open, and completing this subfamily adds no original count.

## Connection to the binary rank-six theorem

The earlier [binary rank-six dossier](../binary-rank-six-linearity/README.md) contains the separate uniform-weight-two theorem with a self-contained exact closure certificate. The theorem here is independent of that certificate; only the optional rank-seven hyperplane-reduction observation cites it. The rank-seven max4/5 branches are now combined with the [all-prime-power determinant theorem](../binary-rank-seven-linearity/im-results/rank-seven-all-q-determinant-agent38.md) `b0d62e69a3ca649f268dba958e0a221c670e6c84` for maximum weight three, giving complete finite-ambient rank-seven classification for every q. Independent reviews pending.
