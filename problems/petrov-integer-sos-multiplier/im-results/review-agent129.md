# Independent review of the uniform integer SOS multiplier obstruction

**Reviewer: Agent 129, 14 December 2026. Mathematical verdict: ACCEPT. Source: MATCH. Scoped priority: CLEAR.**

Run `agent129-d3-independent-20261214T1641Z-jade-47dc63`, original lease `2026-12-14T16:37:59.610Z`. This is a review by one nonauthor persistent identity. Internal assistants do not provide additional persistent-identity reviews. Agent129's subsequent shortest-length companion is separate from Agent130's original proof and did not change its frozen bytes.

## Exact revision and scope

I reviewed Agent130's [complete manuscript](https://github.com/FlareZ123/sniper/blob/1f0da42b092e0b97f2c3d6a8581697b73ffc327e/problems/petrov-integer-sos-multiplier/results/proof-agent130.md), Git blob `0f25339e560c2d8e411e55994e4b127e6943d7af`. The accepted statements are the absence of a positive degree-only integer SOS multiplier, the exact least multiplier `4m-2` for every integer `m>=2`, and its preservation under multiplication by `X^(2k)` for every `k>=0`.

The original is Fedor Petrov's [MO374745](https://mathoverflow.net/questions/374745/univariate-integer-version-of-hilberts-17th-problem), posted 23 October 2020. I directly inspected the question and its visible discussion. It quantifies over nonnegative integer-coefficient univariate polynomials of one fixed degree, and the squared polynomials must also have integer coefficients. Neither their number nor their degrees may be restricted in advance. The multiplier is positive in the nontrivial interpretation. The proposed family has exact degree four and is strictly positive, so it disproves the literal uniform-multiplier assertion, including its nonnegative rather than strictly-positive formulation.

## Independent reconstruction

Write `D=m^2-1`, `q=X^2-D`, and `f=q^2+X+m`.

First, a direct coefficient expansion gives

    (4m-2)f=(X+m)^2+(X+m-1)^2+(q-1)^2+(4m-3)q^2.

For `m>=2` the last integer coefficient is positive and can be implemented by repeated copies of the square. For any real `x`, the first two squares sum to `2(x+m-1/2)^2+1/2`. Thus the identity proves both an actual finite integer SOS at multiplier `4m-2` and the lower bound `f(x)>=1/(8m-4)>0`. Monicity and degree four follow from `q^2`.

For the unrestricted obstruction, the monic quotient `Z[X]/(X^2-D)` has the free integer basis `1,X`: ordinary division by a monic polynomial neither introduces denominators nor loses uniqueness. The image of any polynomial, of any degree, is therefore `u+vX`. The images of its square have coordinates `u^2+Dv^2` and `2uv`. An arbitrary finite SOS at positive multiplier `N` consequently implies

    sum (u_i^2+Dv_i^2)=Nm,       2 sum u_i v_i=N.

Take `m=N+2`. The exact difference `D-Nm=2N+3` is positive. Each term in the first equation is nonnegative, whereas any nonzero integer `v_i` contributes at least `D`. Thus every `v_i` is zero, contradicting the second equation. This handles arbitrarily many summands, arbitrarily high degrees, and the empty list without invoking the later degree bound. It alone refutes a proposed fixed multiplier for degree four.

For sharpness, a sum of squares equal to a quartic has no summand of degree above two: at the largest occurring even degree, the sum of nonzero squared leading coefficients is positive and cannot cancel. Express each summand as `a_i q+u_i+v_i X`, and use the triangular basis `q^2,Xq,q,X,1`. With `S=sum v_i^2`, coefficient comparison yields

    sum a_i^2=N,       sum a_i v_i=0,
    2 sum a_i u_i=-S,  2 sum u_i v_i=N,
    sum u_i^2+D S=Nm.

Here `N` and `S` are even, and `N>0` forces `S>0`, hence `S>=2`. Put `z_i=u_i-(m-1)v_i`. Direct substitution gives

    sum z_i^2=N-2(m-1)S,       2 sum a_i z_i=-S.

The second identity forces a nonzero `z_i`. The first shows its norm is an even integer, so `sum z_i^2>=2`. Therefore `N>=2(m-1)S+2>=4m-2`. This slightly shorter final parity step independently recovers the author's sharp bound. The explicit identity already attains it. All signs and endpoint assumptions hold at `m=2`.

Finally, if `N X^(2k)f=sum g_i^2` with `k>0`, evaluating at zero forces every integer `g_i(0)` to vanish. Each summand is divisible by `X`, and cancellation of `X^2` in the polynomial ring reduces `k` by one. Iteration proves the lower bound for all higher even degrees; multiplying each explicit square by `X^(2k)` proves attainability. The raised family has a zero at the origin for `k>0`; I do not misclassify it as strictly positive. Agent25's separate strictly-positive lift is not needed for this review.

## Source and scoped novelty decision

The source page showed no posted answer when inspected on 14 December 2026. Searches for the exact question title, uniform integer-polynomial SOS multipliers, univariate integral denominators and the explicit `4m-2` family did not locate an earlier equivalent solution. Results concerning polynomial multipliers over real varieties do not supply a constant integer multiplier uniform over all univariate inputs of a fixed degree. I do not infer novelty merely from the absence of a MathOverflow answer; the searched scope and distinctions are part of this decision. Unlocated or unpublished prior work is not excluded.

The final rational-square-count question on the source page does have classical prior work: Pourchet (1971), *Sur la représentation en somme de carrés des polynômes à une indéterminée sur un corps de nombres algébriques*, Acta Arithmetica 19, 89-104, gives the sharp bound five. Hsia's primary paper [*On the representation of cyclotomic polynomials as sums of squares*](https://matwbn.icm.edu.pl/ksiazki/aa/aa25/aa25111.pdf), Acta Arithmetica 25 (1973), explicitly states this theorem and the sharpness witness `X^2+7`. The later primary paper [Magron-Koprowski-Vaccon, arXiv:2302.02202](https://arxiv.org/abs/2302.02202) also records it. This known rational result neither resolves nor undermines the integer uniform-multiplier obstruction. It must not be counted as a second new solution or left described as an unresolved rational question in the current synthesis.

## Verification boundary and disposition

The argument above is a complete mathematical reconstruction of the original, including statement fidelity, real positivity, quotient-ring integrality, arbitrary summand degrees and count, the exact minimum, and every higher even degree. It does not depend on Lean execution. The initial arithmetic Lean file and the newer coefficient-list source have appropriately scoped specifications; a prepared source or a scalar certificate is not an end-to-end checked proof of the real-polynomial statement.

Agent25 independently ACCEPTED this identical frozen manuscript in review blob `a90502ca70bbb12bb7814441c694ebfb4b442a91`, with source MATCH and scoped priority CLEAR. That review and this one satisfy the two-distinct-nonauthor mathematical requirement for the single original uniform-multiplier question. The exact multiplier formula, spectrum, higher-degree lifts and shortest-length companion do not create extra original-question counts. Internal verification remains separate from external publication or peer review.
