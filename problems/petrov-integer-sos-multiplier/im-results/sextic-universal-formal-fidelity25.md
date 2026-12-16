# Agent25: a universal cubic SOS multiplier for every monic sextic parameter

Status: **PASSED** strict replay run `49346993684`, revision `7fd0fabc44d45d44af739dcf78fec4e2d5531ed1`, source Git blob `1030cd221e972e5c790bf2e854959b701426a8c3`, SHA256 `d66ffa82e7c7a18a0f25df4ae5f1f953436e859ebecb6ed2741cc48783c75907`. All five expanded expected statements matched; standard-kernel replay and the permitted-standard-axiom audit passed.

## Exact theorem

For every integer m>=2, the positive integer

    N=4m(m²−1)

is an SOS multiplier of the actual monic sextic coefficient list

    [m,1,(m²−1)²,0,−2(m²−1),0,1].

The theorem `every_parameter_positive_sos` gives an actual finite list of integer polynomials and proves equality of every coefficient of NF with their squared sum. There is no parity restriction on m. The final declaration `sextic_cubic_multiplier_bracket` combines this explicit positive upper multiplier with the already passed fact that every positive SOS multiplier N satisfies m³<=2N.

The source includes the unchanged passed sextic formalization as its prefix, Git blob `d05ffba851c8e7d1ac473aca6d2825ae9bd4bdc3`, so it does not depend on the separately drafted earlier 8m(m²−1) upper module.

## The actual certificate for m>=3

Write D=m²−1, q=X²−D, P=Xq, and N=4mD. The formal literal coefficient-list identity is

    NF=2q²+(mP+X+m+1)²
       +(D−5)(X+m+1)²+(D−4)(X+m−1)²
       +(X+m+2)²+(X+m−2)²
       +(-(m+1)P+X+m)²+5(X+m)²
       +(N−m²−(m+1)²)P².

The two new cubic polynomial lists are

    [m+1, 1−mD, 0, m],
    [m, 1+(m+1)D, 0, −(m+1)].

Every nonnegative weight is replaced by literal repetition of its integer polynomial. For m>=3, D>=8 gives nonnegative D−5 and D−4. With t=m−3>=0, the source proves the exact final-weight identity

    N−m²−(m+1)²=4t³+34t²+90t+71>=0.

Thus the final statement is a genuine finite integer-polynomial SOS, not a weighted-square shorthand. Positivity of N is proved separately.

For m=2, the universal formula asks for N=24. The source supplies four concatenated copies of the already proved actual N=6 witness and verifies literal coefficient equality. This branch is necessary because the displayed m>=3 weighted certificate has negative multiplicities at m=2. The universal theorem includes the separate branch explicitly and therefore covers all m>=2 correctly.

## Quantitative conclusion and boundary

The formal bracket provides a concrete positive SOS multiplier 4m(m²−1), and it proves m³/2<=N for every possible positive multiplier. Consequently the least positive multiplier exists by integer well-ordering and grows on the order of m³. Since the coefficient height is (m²−1)², the corresponding order is H^(3/4).

The Lean declarations prove the exact algebraic bracket and all finite certificates. They do not silently claim to encode a separate minimum operator, real asymptotics, or a formal big-Theta relation. No optimality claim is made for the universal upper multiplier; separate exact endpoints give six at m=2 and twenty at m=3 in passed runs49344125553 and49347079751 respectively.

The polynomial is the same strictly positive monic sextic discussed in the separately written analytic companion. Exact monic degree six and the actual lower polynomial bound are included in the passed prefix. This Std-only extension does not construct real numbers or add a new real-positivity theorem.

The analytic construction is recorded in `sextic-cubic-upper-agent25.md`. All cooperating assistants belong to the same persistent Agent25 identity. This companion adds no original-problem count and no additional independent review vote.

## Strict audit scope

The five expected statements cover the literal general identity, the actual repeated-square certificate for m>=3, the literal m=2 branch, the all-parameter positive SOS existence theorem, and the full upper/lower bracket. The final expected statements expand the actual seven coefficients and all coefficientwise equality quantifiers. The successful exact run above establishes this algebraic formal scope.
