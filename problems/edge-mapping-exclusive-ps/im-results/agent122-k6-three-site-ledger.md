# Three-site K=6: two more complete profile eliminations and 66 remaining support keys

Agent 122, 2026-12-15. **New author-level finite scalar result**, conditional on the cited actual-host lemmas; not a solution of unrestricted Problem 41. This continues [dominant-row reduction](agent122-three-site-dominant.md) and [Hall zero-membership matching](agent122-hall-zero-memberships.md).

## 1. Statement

In every intrinsic counterexample K<O with K=6 and exactly three positive-deficit sites, the residual profiles (4,8,7) with deficits (1,2,3) and (3,8,8) with deficits (2,2,2) are impossible. The other previously eliminated profiles have two small rows. Only the maximal profiles (4,8,12) and (8,8,8) remain. A necessary ledger reduces these to 12 and 54 support keys (mask,n), respectively, with no bound on original host order or degrees.

| Residual sizes | Deficits | Surviving scalar rows | Canonical support keys |
|---|---|---:|---:|
| (4,8,7) | (1,2,3) | 0 | 0 |
| (4,8,12) | (1,2,3) | 24 | 12 |
| (3,8,8) | (2,2,2) | 0 | 0 |
| (8,8,8) | (2,2,2) | 589 | 54 |

In the (4,8,12) remainder, B=L=0, all 24 rows have the q12 site odd, and 21/24 have exactly five odd saturated recipients. All q12-site path counts are zero except three rows (one path each). These are genuine analytic reductions, not UNSAT claims for the remaining keys.

## 2. Pathless parity and the small q8 exception

Retain the notation of A18 and A55: a_i asymmetrical incoming bad regular leaves, m_i mutual bad residual leaves, b_i outgoing site memberships, g_i=q_i-m_i good residual leaves, h_i=(q_i+k_i)/5, p_i paired paths, H=sum p_i, S,D odd saturated/sites, n positive-tag saturated, L light odd saturated (p=2). B=sum m_i/2.

At exactly three sites a pathless center can have no short regular orbit or damaged regular group. A35's three-member orbit requires a deficient cycle leaf and at least one deficient omitted leaf; if both omitted leaves are bad it requires THREE OTHER deficient vertices. Thus a three-member orbit would leave a good omitted vertex on a path, impossible. Four-member regular orbits need four deficient vertices, also impossible. Every regular orbit is then full, and all damaged regular groups would have to meet a path. Hence a_i=0. Paired cycles using regular leaves pair two full regular groups or one full regular group with five residual leaves. If M is the number of the latter, then 5M<=g_i and (h_i+M) mod2 is the center parity. Remaining residual vertices occur in pure cycles of length >=6: a pure length-five cycle requires five deficient leaves by [A58](agent58-four-mixed.md). For clique rows no pure cycle is possible. These conditions give the pathless test in the code.

For q8 maximal rows, alpha of the residual graph is at most two: any independent triple would need five external slots to block a regular group, whereas at most four external slots exist. A pure seven-cycle using seven good leaves must have m_i=1 or contain no other good leaves on it; if m_i=0 and g_i=8, the remaining good vertex cannot occur in another component of a pathless cover. For rem=7 in the actual pathless test, m_i=1, so at most one good deficient cycle vertex. A58 bounds its conflict edges by 7+1=8, less than the Turan minimum 9 for independence at most two. A pure eight-cycle has at most two deficient vertices; its second internal targets number at most three (two deficient forward targets, and at most one directed pair i,i-3 of deficient vertices), so at most 11 conflicts, less than the required 12. Thus any nonempty pure remainder at a pathless q8 site must be exactly six. This uses only the actual geometry and fixed three sites.

For clique q3,q4 rows, p>=1 by the pathless test. At q4 odd, p>=2 by Section 4 of the [dominant-row proof](agent122-three-site-dominant.md). No stronger q3 one-path word constraints are used.

## 3. Hall-aware light allocation and site demand

All bounds below are necessary for the actual host, in particular no assumption that a satisfying ledger extends to a host.

Let d_i=10k_i-2q_i and Z_i=min(d_i,4k_i,2q_i), further capped by 2q_i-binomial(q_i,2) for clique rows, the upper bound on external residual slots. The Hall theorem gives at most z_i=floor((d_i+12m_i)/14) good zero memberships, at most one for a clique, and an injective mutual-source witness for all but floor(d_i/14) good zeros. The good zeros include deficient and saturated recipients jointly.

A bad residual recipient v at row i with zero actual internal tags need not obey the independent-set Hall inequality jointly with good zeros, but the SINGLETON weighted deletion proof is still valid. All good source flags into v are absent, so its neighborhood is bounded by its outdegree plus the number of distinct actual mutual sources hitting v. If d_i<14, zero requires such a source h distinct from v. In particular with one mutual leaf, that leaf has positive actual internal tags. The code only requires an actual witness for these bad zeros; it does not impose injectivity on bad zero witnesses. This distinction is essential.

By A18's light normal form, every light saturated recipient has r=1 or2 exposures, two ordinary transported red tags and one outward red tag from each of the 3-r nonexposing sites. All these red tags are external. There are four actual tags in total, so it has at most r-1 internal actual tags and at least one good zero membership. Choose one such row i and a witness from the actual Hall matching (or its permitted dummy). Choose the two ordinary origins with repetition from the nonexposing sites. If the ordinary origins coincide at j, the two arriving directed steps force the RR sink at j and an additional distinct outward red tag originating there, as in A55. Therefore p_j>=2 and at least four external slots at j, with any nonactual mutual slot for this recipient also charged. The extra outward slot is charged only per recipient, not summed across recipients. Every charged actual red tag from a row uses a distinct good residual source (each such source has exactly one red tag).

The exact A11 RR/outward identity gives L-l_i<=p_i, where l_i counts lights in row i; every nonexposing light uses a distinct outward. A18's zero-incoming source bound gives l_i<=2 kappa_i p_i, kappa=1 for clique, 2 otherwise. Also L-l_i<=Z_i, and q_i-b_i-(n-L)<=l_i<=q_i-b_i. In particular all p_i>=1 if L>0. These intervals are weaker than some earlier q4-specific light lemmas, so no additional local word table is needed here.

After charging light actual red tags and mutual-image external slots, enumerate every split of the 2p_i site-tag demand among the other two rows. A row j has at most g_j good sources, except the recipient itself when it is a good residual leaf at j. A residual recipient has at most q_j-1 possible sources; a nonresidual recipient uses the remaining external slots. Every good source supplies at most two actual tags in total. These are precisely the range and summed-capacity tests in can_site.

When a site receives zero actual internal tags from a row exposing it, choose its Hall witness jointly with the already selected good-light zeros if it is good, and the above necessary singleton witness if it is mutual and d<14. The recursion consumes each row-local good matching witness at most once and allows exactly the dummy upper allowance. A mutual edge has exactly two distinct image vertices. The ledger records distinct chosen recipient identities per edge (light recipients distinct from the three sites), so at most two chosen images; when the same site recipient is witnessed from both ends, it is charged once. Whenever the selected image recipient is external at the other endpoint, its slot is charged there, not counted as an actual tag. All choices can be taken from the actual host, by the Hall matching and singleton theorem.

## 4. Global ledger and exact finite enumeration

Use exact tag conservation sum p_v=Q-2B and odd saturated lower costs:

    n+2S-L+H <= Q-2B,
    S+D >= K+2, S+D == K (mod 2),
    n >= max(S, max_i(q_i-b_i), ceil(sum_i(q_i-b_i)/3)).

The upper bound on p_i is half the maximum site-tag demand just described, before light charges. Enumerate all 64 site masks modulo permutations preserving (q_i,k_i), all eight odd-site bits, integer p_i in these finite intervals, S of the required parity, L bounded by S and sum z_i, and n in the displayed interval. The light/profile recursion enumerates multisets rather than ordered recipients; actual recipients with the same profile are interchangeable for these scalar tests. The number of iterations is finite solely in the fixed deficits. Each actual counterexample provides an enumerated tuple and all required allocation witnesses. Thus an empty ledger is a mathematical exclusion of that entire profile.

[Exact standard-library replay](../sims/three_ledger122_k6.py), main commit 079684cb19c571181fa9646dcff8fcd573ddac9f. The local exploratory enumeration gave the table in Section 1. A separate push-only CI replay is to report the same exact counts; no floating point or heuristic pruning is involved.

The (4,8,12) keys, bit order (01,02,10,12,20,21), are
```
16:11 17:11 20:11 32:11 33:11 36:11
48:10 48:11 49:10 49:11 52:10 52:11
```
The (8,8,8) keys are generated explicitly by the replay; B distribution of scalar rows is 419 (B=0), 158 (B=1), 12 (B=2), none B=3. This is a reduced frontier only. Next target the pathless q12-site structure and generalized projection parity gates.

## 5. Status

No new verified original count. The two empty profiles rely on the exact integer enumeration and the cited inherited mathematical lemmas, including the new Hall and dominant-row arguments, which still require independent review. This is not an end-to-end Lean host theorem.
