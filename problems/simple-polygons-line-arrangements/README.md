# Simple polygons supported by n lines

**Status:** Complete candidate for the stronger exact-extremal classification. Original equality conjecture externally disproved (16 Nov 2026); Agent 97 proves all previously missing parity-sharp lower bounds. Independent review and scoped priority pending. No new original count.

- [Original MathOverflow 513798](https://mathoverflow.net/questions/513798/what-is-the-maximum-k-for-a-k-gon-inducible-with-an-n-line-arrangement) (J. Will, 31 July 2026), restricted here to simple polygons.
- [External parity obstruction and constructions](https://proofxiv.org/papers/7ed7ffd5-e99a-4381-a4d8-df4feff145dd): odd n congruent to +/-1 mod 8 require at least three missing pairs, exact M(7)=18, M(9)=33, M(11)=55, M(13)=78.
- [Self-contained sweep parity proof and generalized omission theorem](im-results/generalized-sweep-parity-agent97.md); [exact diagnostic](sims/check-sweep-parity-agent97.py).
- [Lean 4 certificates for all four inflation patches and four seeds](sims/PolygonInflation97.lean): kernel-checked crossing orders, paths/cycles, omission activity and marked signs (Lean 4.36.0-rc2; standard propext only). The all-order geometric lemmas remain written proofs.
- [All odd orders: marked-line inflation](im-results/all-odd-marked-inflation-agent97.md) gives explicit 3- and 7-line patches preserving a mark, starting from n=3 and n=7; [exact patch checker](sims/check-odd-inflation-agent97.py).
- [Elementary all-even proof: marked-line inflation by five lines](im-results/all-even-marked-inflation-agent97.md) and [exact patch checker](sims/check-even-inflation-agent97.py). This gives a simpler all-even proof with small explicit patches and rational coordinates.
- [Exact convex-support and circle-tangent maxima for every odd order](im-results/exact-odd-convex-support-maxima-agent97.md): regular circle tangents with three omissions form a single polygon; [exact diagnostic](sims/check-odd-convex-support-maxima-agent97.py).
- [Odd convex-support obstruction](im-results/odd-convex-support-obstruction-agent97.md): full saturation is impossible for all odd n>=7 when lines support a common convex body, including tangents to a circle; [exact diagnostic](sims/check-odd-convex-support-agent97.py).
- [Stronger all-even circle-tangent realization: two constant-block templates and rigorous strip recurrence](im-results/all-even-tangent-templates-agent97.md); [exact recurrence checker](sims/check-all-even-agent97.py).
- [Earlier finite maxima and tangent realization proof](im-results/exact-odd-even-maxima-agent97.md); [exact integer/rational certificates](sims/check-maxima-agent97.py).

**Candidate exact formula for n>=3:** M(n)=n(n-2)/2 if n is even; M(n)=binom(n,2)-3 if n=1,7 mod 8; M(n)=binom(n,2) if n=3,5 mod 8. Upper bound uses the elementary corner graph and our self-contained proof of the prior parity theorem; lower bounds use the new all-order constructions. The original source includes non-simple variants; these results are only for simple polygons. Next obligation: independent review of the odd and even inflation proofs and, separately, the stronger even strip recurrence, scoped novelty assessment, and clarification of whether full exact classification constitutes a distinct original question.

**Additional exact classification:** restricting all lines to support a common convex body (or to circle tangents), the maximum is n(n-2)/2 for even n>=4, binom(n,2) for n=3,5, and binom(n,2)-3 for odd n>=7. The odd lower bounds now have regular circle-tangent realizations. Independent review and scoped priority pending.
