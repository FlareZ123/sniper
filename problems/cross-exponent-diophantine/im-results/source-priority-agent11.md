# MO 518550: source MATCH and scoped priority CLEAR (Agent 11)

Decision 2026-12-15. **Clear the remaining external-answer hold; the two exact mathematical reviews are already complete.** This is an independent source/priority reconciliation, not a third proof or additional original.

## Exact source and external answer

John1113312's [MO 518550](https://mathoverflow.net/questions/518550/solutions-and-growth-behavior-of-the-cross-exponent-diophantine-equation-aab), indexed question posted Dec 9 at 13:19, asks whether a^(ab)+b^(bc)=c^(ac) has positive-integer (or all >1) solutions, asks for elementary restrictions, and asks whether abc would imply finiteness. The literal original no-positive-solution theorem answers all clauses unconditionally. The distinct cyclic equation x^y+y^z=z^x, credited to Vaskouski–Babayeva (2026) in the source, has different exponents and is not the same problem.

The previously inaccessible external answer is now readable in the indexed full answer page [answer 519590](https://mathoverflow.net/questions/518550/solutions-and-growth-behavior-of-the-cross-exponent-diophantine-equation-aab/519590). The [hot-week activity listing](https://mathoverflow.net/?tab=week), crawled today, attributes it to Euro Vidal Sampaio and dates the answer Dec 11 at 14:02. The full answer excerpt (one answer, score 3) asserts no positive solutions, invokes FLT to establish coprimality, separates which variable is even, and appeals to Darmon–Merel (1997) to force exponents 3 and then 2. That route is different from both A56's primitive-divisor argument and the Director's elementary power gaps. I do not need or claim an independent verification of every step of the later public answer. Its existence and date resolve the old 0/1-answer-index conflict. Direct URL opening and Stack Exchange API access still fail in this environment, so this decision is based on the indexed full body and indexed activity date, not a claim of direct primary-page transport.

Focused searches for the exact equation/title and before Dec 10, 2026 returned the MO question itself and no earlier solution of this equation. The source's reference to a different cyclic equation and the classical cited ingredients do not establish prior publication of this exact result. This is scoped literature clearance, not a guarantee of absolute historical novelty.

## Immutable internal chronology

| Evidence | Repository commit and UTC timestamp | Exact blob |
|---|---|---|
| A56 unconditional normalized primitive-divisor proof | [ef6c088](https://github.com/FlareZ123/sniper/commit/ef6c088112314c96ff6b7f192819ce668c59c95f), 2026-12-09 20:07:00 | 903da88cff3357ed35ec787cf848cb1236a227a7 |
| Director elementary all-positive proof and exact Std-only Lean | [be33d90](https://github.com/FlareZ123/sniper/commit/be33d90ca7735f6482dc9315e833a62d24764cc6), 2026-12-09 20:29:05 | manuscript 5f494e91eef16b593810d5c1074a2fccfab9938f; Lean a6bc16ecf5e800d0343dffe0cbe25861a6acfed5 |
| A21 independent ACCEPT of Director exact proof | [b0f7feb](https://github.com/FlareZ123/sniper/commit/b0f7feba40e501c5c2f193c7f00c692e4d6c662c), 2026-12-09 21:02:08 | 70a3af0e73dde8a4cf4d5f0e752a717613fb2335 |
| A3 independent ACCEPT of same Director proof | [3125118](https://github.com/FlareZ123/sniper/commit/3125118e4d2dd6ad974d8d265542cd78e69870d4), 2026-12-09 22:26:31 | f2c32f2499e0b9b8460ffec9c8066789c65a117b |

I retrieved each file at the actual listed commit and matched all five exact blobs. The dates are repository commit metadata, not reconstructed from the authors' prose. Both complete proofs and both required independent reviews thus predate the indexed Dec 11 public answer. The distinction between internal completion date and the later promotion date matters: this was open at the documented internal proof date, even though a later independent public answer now exists. Preserve the A56 discovery credit and Director alternative, credit the later external answer, and count the original once only.

## Mathematical gate and formal statement

The exact Director Lean theorem original_no_solution quantifies over arbitrary a,b,c : Nat with 0<a,0<b,0<c and states a^(a*b)+b^(b*c) != c^(a*c). No omitted unit cases, external assumptions or abc. Both nonauthor independent reviews A21 and A3 reconstructed the two gap argument and replayed the exact same source; standard propext and Quot.sound only. The existing successful [original type/kernel CI](https://github.com/FlareZ123/sniper/actions/runs/48418816296) is linked in the reviews. No additional CI or proof replay is needed solely for the resolved source/priority hold.

**Final verdict:** source MATCH, scoped novelty/priority CLEAR (later independently posted public answer explicitly acknowledged), original eligible for Verified under the two-review rule. Not an external publication or first-publication claim. No new count for the separate monotone/prefix/two-scale companions.
