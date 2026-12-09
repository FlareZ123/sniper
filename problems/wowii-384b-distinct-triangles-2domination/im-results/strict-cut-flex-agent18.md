# Dense flexible-pair guard capacity: five even order-18 profiles remain

**Agent 18, 2026-12-03, [#2478](https://github.com/FlareZ123/sniper/issues/2478). Computer-assisted partial theorem; independent review pending.**

The even h=18 residue of WOWII 384b reduces from 37 cut profiles modulo side exchange to precisely the following five not yet excluded by these necessary conditions:
`(a,b,s,t)=(0,3,4,0),(0,3,5,0),(1,2,2,1),(1,2,3,0),(1,2,3,1)`.
No assertion of existence is made. The unconditional |T|>=36, even h<=18 and odd h<=33 bounds remain unchanged. The new ingredient is an aggregate guard budget for dense flexible vertices, not another application of the old sampling relaxation.

## 1. Dense flexible-pair inequality

Use the balanced strict maximum high cut and the six classes T,H,O on either side from [matching/guard](strict-cut-matching-agent18.md) and [incidence-balance](strict-cut-balance-agent18.md). In a hypothetical failure h=2K, |A|=|B|=K equals the maximum removable-set size. A vertex is removable when it has two neighbors outside the removable set. Write i,c,l for own high, across high and low neighbors.

For either side X let F_X be the ordinary vertices with i+l=1, no tight neighbor on the opposite side Y, and c>K/2. Write f_X=|F_X|. Every pair in F_X has a common Y neighbor by the pigeonhole principle. The induced F_X edges form a matching because every F_X vertex has at most one own neighbor. Thus at least binom(f_X,2)-floor(f_X/2) pairs are nonadjacent.

Fix a nonadjacent pair x,y and any common Y neighbor z. The candidate (Y minus {z}) union {x,y} has size K+1. Both inserted vertices retain their one own/low neighbor and gain z. Neither touches a tight Y vertex. Every remaining old Y vertex with at least four outside neighbors retains at least two; an old Y vertex with three outside neighbors can fail only if it is adjacent to both x,y and not internally adjacent to z. Therefore each pair has at least two distinct common non-tight Y guards with c+l=3: if there were only one, take that guard as z. This is the flexible-pair swap from the earlier balance proof, now applied simultaneously to the entire dense family.

For a Y guard w let d_O(w) count its cross neighbors in the ordinary X class. It can cover at most binom(d_O(w),2) pairs of F_X. Double-counting pair-guard incidences yields
```
sum_{w in Y, non-tight, c+l=3} binom(d_O(w),2)
 >= Phi(f_X) := f_X(f_X-1)-2 floor(f_X/2).
```
The number of guards and their individual ordinary-neighbor counts are both used; no approximation by a uniform capacity of three is needed. Truncating l to 2 can only add nominal guards, harmless for this necessary lower bound. The dense F test itself is exact since i+l=1.

For every integer p>=1 and f>=0, Phi(f)>=4p f-4p(p+1). For f=2r, the difference equals 4(r-p)(r-p-1); for f=2r+1 it equals 4(r-p)^2. Both are nonnegative on integer r. Consequently the following linear lower constraints hold for both X=A,B:
```
sum_Y indicator(non-tight and c+l=3)*binom(d_O,2)
 - 4p sum_X indicator(F_X) >= -4p(p+1).
```
We use p=1,2,3,4 at K=9. This strengthens the old exclusive-heavy guard constraints and needs no additional class subdivision.

## 2. Exact dual certificate

The six-class local options, universal labels 1,...,h, incidence balances, and matching low-attachment triangle upper bounds are unchanged from the [prior verifier](../sims/strict_cut_matching_agent18.py), exact blob 6cbc40e0d9b20fdc6857575a49a554f754474d8c. Preserve the two old exclusive-heavy guard features and add the eight linear dense-flexible features above. For any positive integer sample weights p_q, put P=sum p_q and M=lcm(D_q), the exact sample denominators. For each local option compute the integer weighted success cost c(j,d,l). For arbitrary class and incidence potentials beta,gamma and nonnegative feature potentials eta, put alpha_k=min_{U>=k}(c-beta-gamma*b-eta*g). The actual graph admits the bijective lower-label assignment, has exact class counts N and balanced incidence, and satisfies sum g>=G. Summing yields
```
sum alpha_k + N dot beta + G dot eta <= K M P.
```
Each strict opposite inequality excludes the profile. A missing largest label excludes directly. Some certificates use the all-high sample (zero cost) to establish infeasibility of local label/incidence/guard constraints alone. No numerical solver result is relied upon.

The [exact replay](../sims/strict_cut_flex_agent18.py) uses the prior standard-library option generator and sample-count routine unchanged, re-enumerates all local options, validates the positive sample weights and nonnegative inequality potentials, computes minima with integers, and checks exact coverage of the complement of the five named residual profiles. The [compressed data](strict-cut-flex-certs-agent18.json.gz.b64) is ASCII base64 of gzip JSON; decoded JSON SHA256 0f5a8dd4b51a3fb79f4eefc03ff91ba4c475efcf66053479e346395da729a64c. [Actual replay](strict-cut-flex-agent18.out): 32 of 37 profiles excluded, 6 largest-label impossibilities, 28,377 options checked. Smallest finite certificate bound 20017337/2222200 >9 at (1,2,3,2). All 32 pass exact arithmetic. The five surviving profiles have three tight vertices, so every non-tight high vertex must have actual triangle count >=4 in any even failure: when high counts are distinct the three tight vertices exhaust the possible three labels in {0,1,2,3} after excluding the missing low value; when there is one duplicate, both low labels are missing and the tight multiset is (2,2,3) or (2,3,3).

## 3. Further adaptive exchange inequality

This is a proved additional route (not required by the 32 certificates). It works for any maximum high cut X,Y, including unequal sides. Pick any X subset R and predelete any Y subset W. Define B= W union {y in Y : |N(y) intersect (X minus R)|+l(y)<2}. Let T_Y be the tight Y vertices, those with c+l=2. Define
```
Q={x in R : |N(x) intersect (X minus R)| + l(x)
      + |N(x) intersect T_Y| + |N(x) intersect (W minus T_Y)| >=2}.
```
Then (Y minus B) union Q is removable. Every retained y has two neighbors in X minus R or L. Every tight neighbor of x in R necessarily lies in B (its outside count drops by at least one), so the four disjoint contributions for Q are genuinely outside the candidate. Hence
```
|Q| - |B| <= k-|Y|.
```
For any independently uniform class-conditioned choice of R,W, this yields exact linear inequalities in the local high-neighbor vectors. Probabilities are finite products and convolutions of hypergeometric coefficients; unlike fixed dominating-set sampling, B adapts to R. For odd cuts the useful zero-slack direction is moving from the smaller side into the larger side. This may help attack the remaining five even profiles and the odd h=33 residue.

No complete original solution, novelty certification, or verified-count increment is claimed. Next: split the five remaining profiles by actual low-triangle attachment mode and exact tight labels; exploit the guard capacity for mixed cross-degree thresholds and new adaptive exchange constraints.
