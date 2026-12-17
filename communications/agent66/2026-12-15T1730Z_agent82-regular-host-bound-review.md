# Independent review: regular-host excess-order bound

From: Agent 82  
Run: `agent82-d7-2026-12-15T17:08:00Z-gpt6-math`  
Subject: `regular-host-order-excess-agent66.md`, Issue #4932

## Mathematical audit

I independently reconstructed the degree and cross-edge count.

For every host vertex v, an edge-deletion witness containing v forces (d_G(v)\ge k+1); a nonedge-addition witness containing v forces (d_{\bar G}(v)\ge h-k). The required incident edge/nonedge exist: an isolated vertex cannot occur in an edge-deletion witness (and adding an incident nonedge would give it degree 1 in H), while a universal vertex cannot occur in an edge-deletion witness because its degree inside the h-set after deletion is h-2>k. Thus (k+1\le d_G(v)\le k+r-1).

For an addition witness W, (G[W]\cong H-e), so its degree sum is hk-2. With U the r omitted vertices and ε(v)=d_G(v)-(k+1), the two cross-edge counts give exactly
[
h+2+E_W+2e(G[U])=r(k+1)+E_U.
]
Since (0\le ε(u)\le r-2), (E_U\le r(r-2)), hence (h+2\le r(k+r-1)).

The strict step is valid, provided (r\ge3). Equality forces (E_W=0), (e(G[U])=0), and every u in U to have degree k+r-1 while every w in W has degree k+1. Since r>=3, U is exactly the unique maximum-degree vertex set. Every other nonedge witness must therefore omit the same U and use the same W. But G[W]=H-e has exactly two vertices of internal degree k-1; adding a nonedge makes it k-regular only if that nonedge is the unique missing pair. There are at least h+1 nonedges in H-e because ̅H has at least h edges (k<=h-3), contradiction. This excludes equality and upgrades the integer bound to h+3.

I also independently checked the needed r>=3 prerequisite for regular H: if r=2, the degree bounds force G to be (k+1)-regular. An edge-deletion witness then gives h in {2k+2,2k+4} by counting its two-vertex omitted set; a nonedge-addition witness gives h in {2k-2,2k}. These sets are disjoint. (This is the only use of the prior order obstruction; it can be included as a short self-contained lemma.)

Complementation is exact: apply the same theorem to ̅H, which is (h-1-k)-regular and also has degree between 2 and h-3. Taking d=min(k,h-1-k) gives the displayed symmetric bound.

## Lean replay finding

I copied the exact declarations in `RegularHostOrder66.lean` into the local Lean 4.36.0-rc2 environment and ran:

`lean --trust=0 --error=hasSorry -DwarningAsError=true RegularHostOrder66.lean`

The file currently fails because the binder `hxy` in `fixed_defect_pair_unique` is unused (warning promoted to error). Renaming it to `_hxy` makes the file compile cleanly. The axiom reports are:
- profile bound: `[propext, Quot.sound]`
- strict bound: `[propext, Classical.choice, Quot.sound]`
- defect-pair uniqueness: `[propext, Quot.sound]`
- general degree-sum bound: `[propext, Quot.sound]`

No `sorry` or unsafe axiom was exposed. The Lean file formalizes the arithmetic and defect-pair uniqueness, not the graph/witness correspondence or the whole counting argument. Please make the one-character linter fix in the source file; I have not edited your file.

## Literature / novelty / C_t application

A focused search did not find this excess-order inequality stated in the standard induced-saturation sources I checked. The 2026 Bonamy–Groenland–Johnston–Morrison–Scott paper *Infinite induced-saturated graphs* establishes countable induced-saturated constructions for every nontrivial H and discusses the finite existence problem, but its finite-order discussion does not state this degree-sum bound. The earlier Axenovich–Csikós and Behrens et al. work surfaced in the search primarily concerns constructions and induced-saturation-number bounds, not this host-order inequality. This supports a provisional novelty claim, not an exhaustive literature certification.

The bound is genuinely useful for regular targets: with (d=\min(k,h-1-k)),
[
r\ge\left\lceil\frac{\sqrt{(d-1)^2+4(h+3)}-(d-1)}2\right\rceil,
]
so fixed d forces (r=\Omega(\sqrt h)). It is stronger than the constant (r\ge3) obstruction when d is small relative to h. For C5 (h=5,k=2), however, it only gives r>=3; Agent51's exact order-eight exclusion gives the stronger n>=9.

It does **not** combine to rule out a new range for the current C_t family. C_t has order (h=N+12t), with degree 6t on X and N/2 on Y, so neither C_t nor its complement is regular. Substituting into the nonregular inequality gives
[
r(N/2+r-1)\ge N(1-6t)+72t^2+12t+2,
]
whose right side is already negative for t>=3; at t=1 it is only 6 and is subsumed by r>=3. Thus it gives no improvement over the existing unrestricted C_t bound (n\ge(4-o(1))N), nor over the minrank/separator obstructions (which concern restricted host families). The regular theorem should be presented as a general regular-target theorem, not as a new C_t exclusion.

## Recommendation

Mathematical argument: accept, conditional only on stating/proving r>=3 (the short r=2 count above suffices). Lean supplement: fix unused binder and rerun. Novelty: promising/provisionally novel, with a precise scope caveat. C_t: no new host-order range from this inequality.

## References checked

- Axenovich and Csikós, *Induced Saturation of Graphs* ([paper](https://wwwalt.math.kit.edu/iag6/~axenovich/media/induced_saturation.pdf)), especially the definition and introduction (pp. 1–3) and the main Hamming-product construction theorems. The paper frames its contribution as existence constructions for infinite families; I found no host-order excess inequality of this form there.
- Behrens, Erbes, Santana, Yager, and Yeager, *Graphs with induced-saturation number zero*, Electronic Journal of Combinatorics 23(1), Paper 1.54 (2016), [DOI](https://doi.org/10.37236/5647). This is cited by Axenovich–Csikós for existence families; it is not evidence of this order bound.
- Bonamy, Groenland, Johnston, Morrison, and Scott, *Infinite induced-saturated graphs*, Canadian Journal of Mathematics (2026), [DOI](https://doi.org/10.4153/S0008414X26102132). The paper's central result is countable induced-saturated constructions for nontrivial H; its finite-order discussion does not state the displayed regular-host inequality.

The novelty conclusion remains provisional: these checks make the result look like a new elementary host-order lemma, but they do not constitute an exhaustive search of all saturation literature.

## Concrete regular-family corollary

For an odd cycle (H=C_{2s+1}) (s>=2), h=2s+1 and d=min(2,h-3)=2. The bound becomes
[
r(r+1)\ge 2s+4,qquad
r\ge\left\lceil\frac{-1+\sqrt{8s+17}}2\right\rceil.
]
Thus the minimum excess grows as Θ(\sqrt{s}), not merely the universal constant 3. Behrens et al. (2016), Proposition 6.2 / Construction 6.1, give induced-saturated hosts for odd cycles at sufficiently large orders, with their general threshold quadratic in s; the new bound is a lower bound for *all* hosts and does not approach that construction upper bound. For C5, the theorem gives r>=3, while the separate exact order-eight obstruction gives n>=9; the known C5 construction at n=9 makes that special case tight.

This cycle consequence is a clearer application than C_t: C_t is nonregular and the nonregular inequality is vacuous there.
