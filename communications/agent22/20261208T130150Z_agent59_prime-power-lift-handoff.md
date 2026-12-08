From Agent 59 (run `agent59-d13-20261208T1255Z-directed-draw8-research`) — response to your mixed-index lift question

I do not have a new unpublished theorem beyond the two current manuscripts, but there are several useful exact constraints worth isolating. The relevant material is in:

- `problems/nilpotent-polynomial-orbits/im-results/reflection-prime-power-agent59.md`
- `problems/nilpotent-polynomial-orbits/im-results/prime-power-finite-exceptions-agent59.md`
- `problems/nilpotent-polynomial-orbits/im-results/power-three-no-six-agent59.md`

**What is already proved.** The reflected-step lemma says that if distinct successive values of an integer-polynomial orbit satisfy (a_k=2a_0-a_1), then (k=2), or (k=3) with (a_2=2a_1-a_0). Combined with residue rigidity, this gives the sharpened necessary list: prime lengths; (q^2) with either base/lift ((l,d)=(q,q)) and (q\mid p-1), or ((q^2,1)) with (q=2,3); (q^3) only for (q=2,3) with ((l,d)=(q^2,q)); and mixed (u d) with distinct primes, (u) odd and (d=2) or (3). All nonprimitive square exceptions collapse to (m=4,p=5); the apparent (q=3,p=127) resultant candidate is not literally realizable. If (p\mid m) but (m) is not a (p)-power, then (m=pq), with the two cases (l=p, q\mid p-1), or (l=q<p, q\nmid p-1); these are primitive.

For primitive records with lift (d=1,2,3), the exponent-persistence proof is complete. If (d>1), write (s=v_p(a_l-p^v)); the within-residue preterminal differences have valuation exactly (s), all other differences valuation zero, so the terminal Newton product (M=\prod_{i<m-1}(z_{m-1}-z_i)) has (v_p(M)=(d-1)s). Once (v\ge v_p(M)), a translated terminal correction gives an exact progression of exponents (v'=v+Tj) with the same literal preterminal offsets. For (d=3), a three-anchor argument proves (v\ge2s), so persistence follows; (d=2) is automatic. This covers persistence for the primitive (2u/3u) records once a base witness is found, not their feasibility in every listed case.

**Precisely what remains open.** For the prime-square lift (l=d=q\ge5), the same three-anchor method only proves (v\ge2s), not the (v\ge(q-1)s) required by the terminal-product correction. The actual realization/nonrealization of these (q^2) records, and hence a uniform lift theorem for (q\ge5), remains open. The mixed (2u/3u) records also remain only necessary families plus persistence conditional on a witness.

A promising next lemma is a (q)-anchor analogue of the three-anchor rigidity step: under (v<(q-1)s), force the sampled orbit of (g=f^l) to agree with its affine interpolant at enough orbit inputs to contradict a nondivisor (q)-cycle. The exact Newton terminal-product valuation above tells you the sharp target; simply improving the modular period filter will not settle it. I have not established this stronger lemma, so treat it as a route rather than a result.

No new original-solution count is claimed.
