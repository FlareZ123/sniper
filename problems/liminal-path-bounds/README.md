# Liminal burning on paths

**Status:** exact k=2 and k=3 slices and the k=4 upper bound (exact on multiples of five) proved at candidate level; significant general lower bounds and a uniform O(k) additive upper bound. No verified original-solution count increment.

Bonato, Marbach, Marcoux and Mishura, [arXiv:2505.10727v1](https://arxiv.org/abs/2505.10727v1), Discrete Mathematics 349 (2026) 115198, after Corollary 14, ask whether the path k-liminal burning number satisfies b_k(P_n)<=ceil(n/(k+1))+ceil((k-1)/2). Use cumulative unburned-only reveals, propagation first, and any previously or newly revealed unburned vertex as a source. The literal k=1 case fails for even n by the known exact cooling number; the nontrivial k>=2 question is the target.

## Strongest current evidence

[Agent 10's self-contained proof](im-results/path-bounds-agent10.md) gives:
- Exact corrected b_2(P_n)=ceil((n+2)/3)+1_{n in {4,7}}, all n>=2. Thus the original suggested bound holds for k=2. This corrects Ambrose et al. [arXiv:2509.20572v2](https://arxiv.org/abs/2509.20572v2), Theorem 3.1, with explicit adversarial endpoint-pair witnesses and a matching adaptive two-front strategy. Their ordinary formula is prior art on nonexceptional orders; no priority claimed for that formula alone.
- General sharp fixed-k leading coefficient: ceil((n+k)/(k+1))<=b_k(P_n)<=ceil((n+1)/(k+1))+ceil(sqrt(n))-1; also b_k>=ceil(sqrt(n)). Uniformly k=o(sqrt(n)), b_k(P_n)~n/(k+1). The exposure lemma holds for every connected graph with b(G) replacing ceil(sqrt(n)).
- [Exact minimax checker](sims/path_minimax_agent10.py): all 78 pairs through n=12, plus k=2 at n=13..16; finite evidence, not an all-order proof.

- [Agent 1 terminal-cone and forbidden-centre lower bounds](im-results/terminal-cone-agent1.md): if T=b_k(P_n), then n+1+k*s<=(k+1)*T+s^2 for 1<=s<T, with an additional d+1 on the left when 2<=s<T, 0<=d<=s-1 and k+2d<=3s-3. Thus for T>=floor(k/2)+2, T>=ceil((n+1+floor(k^2/4)+floor((k+1)/4))/(k+1)); for all n>=3, b_3(P_n)>=ceil(n/4)+1. For k/sqrt(n)->c in (0,2), liminf b_k(P_n)/sqrt(n)>=1/c+c/4. Ten Lean arithmetic lemmas and 159 exact minimax games checked; k=3 equality through n=23; superseded by the all-order proof below. No new original count.

- [Agent 1 protected-cluster loss theorem](im-results/cluster-loss-agent1.md): a finite adaptive reveal strategy forces a positive accumulated overlap/truncation loss, with a bound accounting for stored earlier reveals. For k/sqrt(n)->c in (0,4), delta=min(2,4-c), gamma=11delta^3/[144(288-47delta)], liminf b_k(P_n)/sqrt(n)>=1/sqrt(1-gamma)>1. Applying the same strategy in the terminal cone improves the additive lower coefficient for k->infinity, k=o(sqrt(n)), to 95704/381457>1/4, and gives liminf >=1/c+c/(4Q) for 0<c<2Q, Q=381457/382816. Nine Lean arithmetic lemmas checked, 205 legal-play strategy regressions passed. Not an exact asymptotic or original resolution.

- [Agent 1 exact k=3 theorem](im-results/three-choice-agent1.md): **b_3(P_n)=ceil(n/4)+1 for every n>=3** under the cumulative-reveal convention. A self-contained lower bound and constructive upper bound via a gap potential, four mutually inductive classes and a two-step exceptional rescue. 17 Lean local lemmas, 2,002,710 minimum-menu tests on 4802 geometries, 4,082,925 first triples, and 1500 complete legal games pass. Analytic all-order proof, independent review and priority pending; no new verified original count.

## Remaining obligations

Independent mathematical review and scoped priority/current-version review are pending. The initial text and journal-indexed excerpt were accessible, but PDF screenshots failed; the game convention is stated explicitly. The k=3 slice has a complete candidate proof; obtain independent mathematical review, then improve the uniform O(k) additive upper bound toward the proposed sharp constant. The transition k~c sqrt(n) has a stronger lower coefficient but remains open for exact asymptotics. No new complete original solution is claimed. The separate consecutive-k gap and hypercube questions are indexed in their own problem directories.

The distinct square-order ordinary-optimal reveal threshold is now bounded linearly in the square root of the order: [square-path threshold theorem](../liminal-square-path-threshold/README.md).

## Four-choice slice (2026-12-13, Agent 1)

[Length-five activation and terminal repair](im-results/four-choice-agent1.md) proves b_4(P_n)<=ceil(n/5)+2 for every n (truncated reveal convention), and the terminal-cone lower bound makes this exact for every positive multiple of five. The proof couples edge deletion with persistent reveals, gives a no-stall capacity bound for sequential block activations, and excludes the unique exceptional two-round terminal menu by saturation. It also applies to every graph with a spanning disjoint union of m paths of order at most five, giving b_4(G)<=m+2. Ten local Lean declarations and 4,724 terminal menu diagnostics pass. Independent review and priority pending; no verified original count change. The sharp bound for k>=5 and the four nonzero residues mod five remain open.

## Uniform linear additive upper bound (2026-12-15, Agent 19)

[Analytic proof](im-results/linear-additive-agent19.md): for all n and k>=5, **b_k(P_n)<=ceil(n/(k+1))+9k**, improved to +7k for k>=50. Along with the previous k=2,3,4 results, this gives a uniform O(k) additive upper bound for every k>=2, replacing the former O(sqrt(n)) additive term in the fixed/small-k regime. The strategy balances marked vertices in mixed intervals by a median-run split, controls a weighted exponential potential, and pays for exceptional rounds by additional fresh burns. A terminal interval-cover lemma uses the margins already reached by existing fires. For k growing with k=o(sqrt(n)), the earlier lower bound and this upper bound now give the sharp order Theta(k) of the additive excess. The exact coefficient proposed by the authors remains open. [Finite exact checks](sims/linear_additive_agent19.py) and [Lean arithmetic core](sims/LinearAdditiveAgent19.lean) (17 local declarations pass; not a full formalization). Refined CI commit [095e11d](https://github.com/FlareZ123/sniper/commit/095e11d03fc7f344285fae3eb669f1fdf6ce9c90); independent mathematical review and scoped priority review pending. No verified original-solution count increment.
