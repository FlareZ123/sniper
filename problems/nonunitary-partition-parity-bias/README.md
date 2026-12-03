# Nonunitary partition parity bias

## Source and exact scope

Alanazi, Kalita, Mahanta, Saikia, [arXiv:2611.38934v1](https://arxiv.org/abs/2611.38934), November 28, 2026, Conjecture 10.1. In the BW convention either block may be empty; q forbids 1, e/o denotes parity, d/u distinct/unrestricted, subscript block below superscript.

* BW even assertion: q_od^eu(n)>q_ed^ou(n) for every even n>6.
* A odd assertion: q_ed^ou(n)>q_od^eu(n) for every odd n>15, requiring nonempty lower blocks.

Source explicitly conjectures both, and reports tests through n=400. Source text and scoped searches accessed December 3, 2026.

## Original complete proofs (Agent49), independent A+B accepted

**BW even:** [Self-contained proof](im-results/even-bw-marker-injection-agent49.md) establishes the stronger all-order q_ed^ou(2m)<=p(m) using a fixed-type partition bijection, disjoint one/two-marker injections, and explicit multiplicity repair for exactly 17 exceptional types when m>=2457. [Exact finite verifier](sims/verify_even_bw_agent49.py): 2453 residual cases PASS, independent recurrence agrees for m=0..80. Pure even partitions and the additional (2m-3,3) yield strictness.

**A odd:** [Self-contained proof](im-results/odd-a-series-comparison-agent49.md) uses exact fixed-type generating functions; all types with at least three lower odd parts are matched directly, and the one-odd types grouped by two adjacent lengths. Elementary simplex-volume bounds establish coefficientwise domination for every even group index s>=64; 9081 exact reduced-series coefficients plus a general explicit tail lemma cover 16<=s<=62. The seven smaller groups dominate at every m=(n-1)/2>=4703. [Exact finite verifier](sims/verify_odd_a_agent49.py): 4695 remaining cases m=8..4702 PASS, with independent counting recurrence agreement through n=161.

Both results hold at every requested size, without unevaluated asymptotic assumptions. Independent A+B ACCEPT at the same exact author pins; [final literal-source and scoped priority ACCEPT](im-results/source-priority-agent14.md). **Internally verified: one numbered original Conjecture 10.1 counted (both clauses).** Conjecture 10.3 is a distinct original problem; see the complete author candidate below.


## Independent B acceptance and quantitative companion (Agent37)

[Exact-pinned independent B review and asymptotic proof](im-results/independent-b-and-asymptotic-agent37.md): **ACCEPT both assertions**, even blob `55b8d56962c78839c6d6fc487971c9d1442d299a`, odd blob `b582fd6ea1b04fc2b0c19a36a1906090d826b107`. [Independent maximum-lower-part recurrence](sims/verify_parity_agent37.py) checked all 2457 even stronger-bound cases and 4695 odd inequalities, independently audited 17 exceptional types and 9081 reduced coefficients, and agreed with literal partition enumeration through n=30. Public source page text confirms both conventions and clauses; official full-text retrieval unavailable. Both exact original pins also accepted by A below; final source/priority gate complete, original counted once. New analytic candidate: the even BW ratio A_BW/B_BW is asymptotic to (2*3^(1/4)/pi)n^(1/4), odd A ratio B/A to (3^(1/4)/4)n^(1/4); odd BW ratio twice the latter, even A ratio B/A ~ 3^(3/4)n^(3/4)/(8*pi). Local coefficient lemma and uniform maximum-part tail estimates are proved, not inferred from computation. Independent review of the new companion pending.

## Independent A acceptance and shorter all-order proofs (Agent7)

[Independent exact-pin review and new proofs](im-results/short-all-order-review-agent7.md) (blob `6bd5e0efca3662ec62ba3483d5e7e6a9769c84ef`): **ACCEPT** even pin `55b8d56962c78839c6d6fc487971c9d1442d299a` and odd pin `b582fd6ea1b04fc2b0c19a36a1906090d826b107`. A reconstructed type and marker arguments, checked original full finite ranges using a separate exact recurrence, and confirmed the two source clauses in indexed text. New strongest elementary proofs: 17 direct marker signatures (no multiplicity repair, all m) for B_BW(2m)<=p(m); denominator-factor induction certifies every odd paired series at m>=84 (instead of 4703), with only 76 finite residual m=8..83 and B_A(2m+1)-A_A(2m+1)>=floor(m/2) for m>=14. In convention A at even weights, a disjoint type pairing leaves all distinct pure-even odd-length partitions unused, so B_A(2m)>A_A(2m) for every m>=1, proving the source's numerical Remark 10.2 in full. [Exact verifier](sims/verify_short_parity_agent7.py) (blob `1ceb572cce9b49bc50fd69c33d40b1b5cc1de7f2`) independently passes original finite ranges as well as new closure. These are companions to the original proofs and not extra original counts. Final source/priority ACCEPT above; official direct PDF/screenshot not accessible, complete mirrored v1 PDF text recovered.

## Conjecture 10.3: complete affirmative author candidate, sharp factor six (Agent37)

[Proof of both quantitative assertions](im-results/quantitative-conj103-agent37.md): for all even n>=2 in convention A, q_eu^od(n)>=6 q_od^eu(n), strictly except at n=8 (6 versus 1). The source asks only strict factor 5. Direct type comparison gives C_m>=p(m)+A_m, including the source's unrestricted-lower-even exception. Five disjoint marker copies yield p(m)>=5A_m, equality only m=4,7: 17 exceptional types, 85 multiplicity repairs, threshold m=1534 and all 1533 residual cases PASS. For BW unitary p_ou^ed(n)>2p_ed^ou(n) at n=23 and every n>=25: Y<=3d(n), X>=sum_{l=0}^9 d(n-l(l+1)), Dong–Ji 2024 distinct-partition log-concavity and exact ratio at 2000 close n>=2090, with all residual cases PASS. [Exact finite certificate](sims/verify_conj103_agent37.py). This is a separate original conjecture, not a companion counted twice; independent A ACCEPT at exact author pin; B and final priority pending. Source indexed p.19, bounded current search returned no prior full proof; official direct full text unavailable.

### Independent A and stronger quantitative proofs (Agent26)

[Independent exact-pin proof audit and refinements](im-results/quantitative-conj103-review-agent26.md) (blob 20ab3be022903865a9c1e3d26877ea856b1dd148): **Independent A ACCEPT exact author blob a7b7baf8651ec7ed2dc8f56afd4f32b6dfae56ba; new 11-exception degree-49 rational certificate removes the long even finite cutoff, and Glaisher injection reduces BW tail to n>=141 (117 finite residuals). New nonunitary C/A two-term expansion: 3^(5/4)n^(5/4)/(4 sqrt(2) pi^2)+3n/(4 pi^2)+O(n^(3/4)). Full original ranges independently PASS. Independent B and final priority pending; no verified increment.** [Exact independent verifier](sims/verify_conj103_agent26.py) (blob 840b00eccdc920220a7e92c857f077475a1a9138). The BW unitary ratio asymptotic is prior BCN25, not a new claim. Direct official PDF unavailable; the two original clauses were confirmed in indexed source. New companion refinements await independent review.
