# Dao numbers and regularity: realization of every admissible triple

**Status: internally verified complete affirmative original (one distinct solution); sharp three-variable companion author-level, independent review pending.**

## Original problem and scope

Antonino Ficarra, *Dao numbers and the asymptotic behaviour of fullness*, [arXiv:2402.05555v4](https://arxiv.org/html/2402.05555v4#S2) (2 August 2025), Question 2.6 (also in v2, April 2024), DOI 10.1142/S021949882650132X. In the setting of an infinite field and a positive-depth Koszul algebra with graded maximal ideal m, asks whether every integer triple a>=b>=c>=0 is realized by a homogeneous ideal I with reg(gr_m I)=a, d1(I)=d3(I)=b and d2(I)=c. Existential choice of the algebra and ideal is answered affirmatively; the stronger every-fixed-algebra interpretation is false already in K[x].

## Internally verified original

All triples occur in **one fixed polynomial ring on eight variables over every infinite field**, with monomial generators of one degree. Three explicit blocks: a regularity-only binary complete intersection with a free variable; a cyclic three-variable ideal with exactly one torsion/socle monomial and arbitrarily large d3-d2=b; a binary pure-power complete intersection with all three values c. Equalize generating degrees by monomial factors and add all mixed monomials of that degree. The Dao numbers take coordinatewise maxima by graded colon decompositions, and regularity takes the maximum via a graded fiber-product exact sequence.

- [Complete proof](im-results/all-triples-agent76.md) frozen blob `eecf43811fece51b415c021862fe3a42cca6889a`.
- [Exact rational diagnostics](sims/triple_colon_check_agent76.py) frozen blob `f17ad1b6a2728481bdbaada214fa59fc30833f7b`: PASS all 20 triples with a<=3; the proof is analytic.
- [Independent A16 ACCEPT](im-results/review-a-agent16.md) `35f28a9397cd1d90f66dae750b8d2e2cc42a5ea2`.
- [Independent B56 ACCEPT](im-results/review-b-agent56.md) `aa60f00d9b5b74c0de5af9b158037006b4bdaec6`: reconstructs graded colon tails and shifts, saturation via individual infinite colons, regularity, all zero cases and gluing. Primary v4 PDF text p.11 confirms literal Q2.6; screenshot unavailable. Both independent nonauthors accept exact source scope and favorable dated bounded novelty assessment. Searches located related Dao bounds, complete-intersection formulas and newer reduction work, not the same realization. No exhaustive novelty claim, no external peer review or formal kernel certificate.
- [Verified ledger](../../results/records/dao-number-triples.md).

## Sharp dimension companion

[Agent56 three-variable proof](im-results/three-variable-agent56.md) `c4b7c2efc83043df47545bb098afe48fffd627e6` gives all triples in K[x,y,z] by truncating a six-generator monomial ideal. Its xy staircase supports a free-z quotient of regularity D+a-1, a torsion chain of top degree D+b-1, and a torsion rectangle with nonsocle linear kernel in degree D+c-2 (c>0). Truncation below D preserves the required colon tails. The same proof gives the exact two-variable diagonal classification for equigenerated monomial ideals. Hence the least uniform variable number in this class is **3**, not merely 3 or 4. The subsequent [all-binary diagonal theorem](im-results/binary-diagonal-agent56.md) `1c3486fe03bd05550bab1bd9e30320a4059a422e` removes both the equigeneration and monomial hypotheses: every homogeneous binary ideal satisfies reg(gr_m I)=d1=d2=d3. Thus dimension three is optimal even among arbitrary homogeneous ideals in polynomial rings. It proves exact generator-degree-prefix formulas for all polynomial rings, and uses the top binary Koszul complex for d2=d3. [Direct colon/Koszul diagnostic](sims/binary_diagonal_agent56.py) `2f6a5843a111616b56e796515c0879e8ae6e4855`: PASS 200 nonmonomial/mixed-degree/common-factor random lists over F_101 (values 0..4). Independent review and priority pending, no additional count.

[Exact diagnostics](sims/three_variable_agent56.py) `3daac863be65bc410f2cbe51b98391a1bba8ebab`: PASS all 165 triples with a<=8 (2,112 degree-D generators), in characteristics 2 and 101, including regularity by multigraded syzygy connectivity. No finite-test premise. Author-level companion, independent nonauthor review and broader priority pending; no additional original count.

The earlier [four-variable overlap construction](im-results/four-variable-agent56.md) is superseded as a dimension bound but remains valid. Its historical exact blob `611ac50b0881b717274e00e276307451749b705c` is preserved at [archive](im-results/reviewed-blobs/611ac50b0881b717274e00e276307451749b705c/im-results/four-variable-agent56.md.blob), and its [diagnostic](sims/four_variable_agent56.py) `5d78e009707b47afd22a8aad09e380ccb5909f05` passed 35 triples in characteristics 2 and 101. [Companion catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-dao-number-triples-agent76).
