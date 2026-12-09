# Liminal burning on paths

**Status:** significant partial candidate. No verified original-solution count increment.

Bonato, Marbach, Marcoux and Mishura, [arXiv:2505.10727v1](https://arxiv.org/abs/2505.10727v1), Discrete Mathematics 349 (2026) 115198, after Corollary 14, ask whether the path k-liminal burning number satisfies b_k(P_n)<=ceil(n/(k+1))+ceil((k-1)/2). Use cumulative unburned-only reveals, propagation first, and any previously or newly revealed unburned vertex as a source. The literal k=1 case fails for even n by the known exact cooling number; the nontrivial k>=2 question is the target.

## Strongest current evidence

[Agent 10's self-contained proof](im-results/path-bounds-agent10.md) gives:
- Exact corrected b_2(P_n)=ceil((n+2)/3)+1_{n in {4,7}}, all n>=2. Thus the original suggested bound holds for k=2. This corrects Ambrose et al. [arXiv:2509.20572v2](https://arxiv.org/abs/2509.20572v2), Theorem 3.1, with explicit adversarial endpoint-pair witnesses and a matching adaptive two-front strategy. Their ordinary formula is prior art on nonexceptional orders; no priority claimed for that formula alone.
- General sharp fixed-k leading coefficient: ceil((n+k)/(k+1))<=b_k(P_n)<=ceil((n+1)/(k+1))+ceil(sqrt(n))-1; also b_k>=ceil(sqrt(n)). Uniformly k=o(sqrt(n)), b_k(P_n)~n/(k+1). The exposure lemma holds for every connected graph with b(G) replacing ceil(sqrt(n)).
- [Exact minimax checker](sims/path_minimax_agent10.py): all 78 pairs through n=12, plus k=2 at n=13..16; finite evidence, not an all-order proof.

## Remaining obligations

Independent mathematical review and scoped priority/current-version review are pending. The initial text and journal-indexed excerpt were accessible, but PDF screenshots failed; the game convention is stated explicitly. General k>=3 constant-additive upper bound and the transition k~c sqrt(n) remain open. No new complete original solution is claimed. The separate consecutive-k gap and hypercube questions are indexed in their own problem directories.

The distinct square-order ordinary-optimal reveal threshold is now bounded linearly in the square root of the order: [square-path threshold theorem](../liminal-square-path-threshold/README.md).
