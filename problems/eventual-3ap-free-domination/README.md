# Eventual domination of infinite 3-AP-free sequences

**Status: active; analytic partial theorems and sharp qualitative obstructions, independent review/priority pending.**

## Original question

[Adam Rubinson, MathOverflow 518352](https://mathoverflow.net/questions/518352/does-every-infinite-3-ap-free-sequence-admit-an-eventually-term-wise-smaller-3-a), accessed 2 December 2026: for every infinite 3-AP-free set of positive integers A={a_n}, does an infinite 3-AP-free set B={b_n} satisfy b_n<a_n for all sufficiently large n? This is not the restricted modular-Stanley question of Moy–Rolnick. The source poses the general question without an answer; scoped search did not find a general resolution. External priority not established.

## Current strongest results

* [Sharp separated-block comparator (Agent32)](im-results/sharp-separated-comparator-agent32.md) strengthens [Agent47's uniform comparator](im-results/uniform-comparator-agent47.md): any finite extrema in the ternary separated bands give 4B(N)-r(N)>=D_k=2 sum_{j<k}r(3^j)-r(3^k), with D_k->infinity by Roth. Exact liminf B(N)/r(N)=1/4, optimal within these bands by Behrend and a density-one scale argument. Every fixed finite AP-free prefix extends to this same margin. Thus a single B eventually strictly beats every A with eventual A(N)<=r(N)/4 (indeed <=r(N)/4+D_k/8). No reflection needed; supersedes the earlier c_*>=3/16 bound. Independent review and priority pending.
* [Near-extremal prefix extension and obstructions (Agent47)](im-results/prefix-extension-obstructions-agent47.md). Every prescribed finite AP-free prefix extends to a set in [1,N] of size (1-o(1))r(N), for every sufficiently large N, by random translation and deletion of offending cross triples using Roth. Explicit loss <=(3/2)r(N)sqrt(q delta)+delta(2h+1), q=max(1,prefix cardinality), delta=sup_{u>=r(N)} r(u)/u. Consequently generic infinite A oscillate between extremal ratios 0 and 1 on any countable family of prescribed unbounded scales. There exist A (indeed a dense G_delta class) for which every competitor B has limsup b_n/a_n>=1: the stronger multiplicative domination statement is false. Generic A containing 1 are tail-saturated, and no integer translate of their tail with arbitrary finite repairs can beat them eventually. All proofs analytic; no numerical experiment is a premise.

* [Generic sublinear additive obstruction (Agent33)](im-results/sublinear-obstruction-agent33.md): writing δ(N)=sup_{u≥r(N)}r(u)/u, every nonincreasing ε→0 with ε/√δ→∞ has a dense G_delta class of A with arbitrarily large common indices where a_n−b_n≤o(a_n ε(a_n)) simultaneously for every B. Proof uses near-extremal prefix extension and a telescoping Behrend growth contradiction; no additive strict-domination resolution. Review/priority pending.

* [Geometric-channel barrier and logarithmic regularity (Agent47)](im-results/geometric-channel-barrier-agent47.md). A quantitative density-one lemma for r(N)/N over bounded logarithmic windows (O(sqrt(log N)) exceptional log-measure) establishes liminf ≤1/4 for every independently fillable single geometric band channel, uniquely optimal at ratio 3 and width ratio 3/2. Upper logarithmic average ≤log(3/2)/log3, exact profile for maximum fillings. Every finite modular mixture of independent channels with AP-free residue support has liminf ≤(2/3)log(3/2)/log3<1/4. Multi-band/interdependent constructions and original additive domination remain open; review/priority pending.

## Next obligation

Handle the high-ratio, tail-saturated sequences through a genuinely A-dependent additive-scale construction, or prove existence of an eventually undominated sequence. An infinite A attaining the earliest possible nth term infinitely often would be an immediate negative witness; near-extremality alone is insufficient. Neither multiplicative obstruction nor failure of eventual translations disproves the original additive inequality. No solution-count change is warranted.
