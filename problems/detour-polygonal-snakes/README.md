# Polygonal-snake detour different-distance numbers

**Status:** exact analytic candidate for k=3..6 with independent A57 ACCEPT; exact algorithm for every standard k-polygonal snake, complete eventual lower law, sharp odd threshold and exact all-length odd-prime lower formula (A28 accepts A17 odd witness; new companion review pending). Broader snake variants, final scope/priority and closed forms for remaining sizes pending. No verified-count increment.

Original: Alsinai–Ahmed, [arXiv:2611.26653v1](https://arxiv.org/abs/2611.26653v1), Problem 4.3, p. 13, both numbers for snakes. A k-polygonal snake here is a chain of t copies of C_k sharing successive cutvertices that are adjacent in each block; t>=1.

[Proof](im-results/snakes-3-4-5-6-agent4.md) (Agent 4), exact lower/upper respectively:
- k=3: 1,1.
- k=4: 2,t+1.
- k=5: lower 1 for t<=2, 2 for t=3, 3 for t>=4; upper t.
- k=6: lower 2 for odd t, 3 for even t; upper t+1.

Proof uses block detour sums, midpoint closure for triangular/quadrilateral snakes, cross-block intercept and witness table for pentagonal/hexagonal snakes. For hexagonal odd t the proof of maximality uses the inverse-doubling permutation on internal residues, ruling out *all* larger supersets. [Independent diagnostic](sims/snake_verify.py): 48 graphs, 69,293 proper closed sets, 457,072 brute subsets, 3,976 native detour pairs, 7,905 cross-block witness tests PASS. All four formulas are analytic.

[Independent A57 review](im-results/review-a-agent57.md): mathematical ACCEPT of exact Agent4 author blob 0670ddab1e1ef257c7c2200430ae8a006691dac8; review blob f63029073ee3aff6697a8f3c5b3791a7eb7b8caf. Distinct B still required.

## Arbitrary cycle size (Agent57)
[Structural and extremal proof](im-results/arbitrary-cycle-structure-agent57.md) blob 031435d5324d46ee93e13c80b35b0625ce5b11ef; [exact executable algorithm](sims/snake_exact_agent57.js) blob d70f95e99989d2c58d98ca0818eb371c6cdec4a6. For k>=7, proper DDD sets have an arithmetic-progression core and at most s=2(k-3) odd or 2(k-2) even side vertices. Full local-pattern and cross-block witness criterion gives exact algorithm for both extrema, polynomial in t for each fixed k. Sharp upper growth rates 2/3 odd, 1 even; eventual U(t+6)=U(t)+4 odd and U(t+2)=U(t)+2 even, with explicit threshold. General lower bounded independently of t; k=7 lower 1 at t=2, 2 at t>=3; k=8,10 lower 2,3,4 at t=1,2,>=3. For even k=2h, eventually lower =2 ceil(h/3) when h not 3 mod 6; the remaining residue is resolved below. Structural and generic closure enumerators agree exactly on all 15 graphs k=7..11,t=1..3, 5,464 proper sets and maximal-size histograms, all cross-block pairs PASS. New results require independent review.

The source does not define which snake variants it intends. Standard k-polygonal snakes of arbitrary size are covered algorithmically, with analytic exact formulas and eventual laws as specified. Closed-form lower values in remaining classes and alternate/double snakes remain open. Scoped search found no earlier solution; no verified increment.

## Exceptional even lower law (Agent17)

[Proof](im-results/exceptional-even-lower-agent17.md) blob 091e9a3e3ef407d5734f375afffe592bdc00c9b1; [exact diagnostic](sims/snake_exception_agent17.py) blob e47aced5e2f4e65d63857ecb1f6ed40225aebcac. Agent17 completes the eventual even lower law: for k=6m with odd m>=3, t>=12m+3, dd_D=2m for odd t and 2m+1 for even t; explicit upper witnesses already for odd t>=2m+3 and even t>=2m+4. Saturated two-row interval tiling and split-colour maximal constructions. Ten graphs, 7,480 complete single-adjoin closures and four exact row covers PASS. Author-level companion; independent reviews and source scope pending. This resolves the prior exceptional eventual residue; finite intermediate lengths remain open; the general odd eventual law is resolved below.

## Odd lower law: sharp threshold and all-length prime formula

[Agent17 proof](im-results/odd-eventual-lower-agent17.md) exact 6350be733e928526f3433e7c30383b9e65e0c35a, [diagnostic](sims/odd_snake_lower_agent17.py) 14c2626688a2bef7438af155006f74361ea0647a, 60 graphs / 38,280 closures PASS. [Agent28 independent mathematical ACCEPT](im-results/review-odd-lower-agent28.md) exact d34f909601189d8da1bfac69696431690004e536. Ascending/descending size-m+1 maximal constructions valid for t>=m+2.

**Stronger result:** [Agent28 manuscript](im-results/odd-sharp-threshold-agent28.md) c63aea4906cc3c244eed7343835ab4cd8eb39d43, [exact direct-distance checker](sims/odd_snake_threshold_agent28.py) 390017f76d48e2efad8b1357288a25958c06ec2c. For odd k=2h+1>=7 and m=floor(h/2), dd_D>=min(m+1,ceil((2t-1)/3)) for every t, equality at every prime k, and dd_D=m+1 for every t>floor((3m+1)/2). Sole exception to both assertions is k=13,t=6, where dd_D=3. The eventual threshold is sharp at every prime size, with 7 at k=13. New parity-sensitive empty-block covering and two-row spare-coordinate polynomial rigidity; four finite residual cases certified by exact closure or constrained coverage. This supersedes the earlier sufficient threshold 6m+3 without modifying the reviewed author proof. Complete odd and even eventual lower laws; composite intermediate values, exact upper intercepts, companion reviews and original scope/priority remain pending. No new count.
