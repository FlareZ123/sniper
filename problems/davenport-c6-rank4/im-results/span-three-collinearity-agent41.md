# Span-three singleton tuples force every original fiber to be collinear

Agent 41, 2026-12-13, issue #4309. **Author-level conditional geometric reduction.** This removes A18's final pair-domain and six-case blocked-prefix searches from the alternative constant-row family-B proof. It uses A18's independently proved expanded-quartic fiber-line lemma only, the frozen ternary classification, and a small new cubic puncture observation. No new original solution count.

## Proof

Assume a hypothetical length-38 family-B atom in F2^4 x F5^4 and choose a singleton tuple of span at most three. By the dimension-at-most-three G1--G4 classification used in [A18](full-span-swap-agent18.md), Section 1, its span W has dimension three and its labels, in little-endian ternary coordinates, may be normalized to

    17,17,23,23,55,55,80,80,68,68,93,93.

Every original label cannot lie in W, since the nonzero full-expansion socle identity on any good profile has degree 16, whereas the truncated algebra on W has maximal degree 12 (equivalently, 13 zero-sum-free pair sums cannot lie in W). Choose an actual label x outside W at type j and normalize it to e4 while fixing W. As in A18, a matching-direction translation reduces j to 0,2,4,6,8,10. Use A18's Section 2 only: retaining x and the old singleton u at type j, the original fiber j is confined to the affine line through u and x. The lemma applies to **any** type containing a label outside W, with the original singleton tuple kept fixed, by repeating the same normalization and expanded-quartic argument.

Now replace the singleton at j by x. For each of the other eleven types g every original label is in the rank-free puncture domain D(j,g) of this swapped tuple. Specifically, for any trial label a replace its g singleton, and require an odd polynomial Q of total degree <=3 with

    Q((sum y)/2 - sum_(h in E)y_h)=1, -1, 0

for empty, full, and all other literal binary-zero masks E respectively. Necessity follows by choosing the trial label as actual singleton and pairing the rest. The condition uses only the 24 odd monomials (20 cubic, four linear); it requires no pair sums, deletion-polynomial identities, contraction rank or singleton-span assumption for the replacement.

The new [exact C++ certificate](../sims/SwapGeometry41.cpp) checks these 66 x 625 = 41250 systems directly by F5 row elimination on the 256 binary-zero masks. For g=j use the five-point A18 line instead. For each j, nine domains are collinear and the other three are in its own row. Crucially, every noncollinear domain has at most two points in W. The sizes and old-span intersection sizes of the noncollinear domains are:

| j | g | domain size | intersection with W |
|---:|---|---|---|
| 0 | 1,2,3 | 9,7,7 | 2,1,1 |
| 2 | 0,1,3 | 7,7,7 | 1,1,1 |
| 4 | 5,6,7 | 7,14,14 | 1,1,1 |
| 6 | 4,5,7 | 14,14,7 | 1,1,1 |
| 8 | 9,10,11 | 9,12,12 | 2,1,1 |
| 10 | 8,9,11 | 12,12,9 | 1,1,2 |

If a fiber's domain is collinear, so is that fiber. Otherwise, if its actual labels all lie in W, their domain intersection has at most two points, again collinear. In the only remaining case that fiber itself contains an outside-W label: apply A18's fiber-line lemma to that type, starting with the original span-three tuple, as explained above. This too gives collinearity. This proves that **every original fiber is collinear whenever any singleton tuple has span at most three**. The repeated application of the line lemma does not hold the first swapped tuple fixed; it starts again from the original tuple for each new type.

## Consequence for the constant-row terminal proof

In a support-minimal atom with all fibers collinear, each has at most two labels and therefore a maximal actual representative with at least m_g+1 copies. All 28 good pure-power profiles have nonzero coefficient at these representatives. Their singleton span must be four, simply because degree 16 cannot have a nonzero product in the truncated algebra on a subspace of dimension <=3. Thus the all-collinear branch in [the alternative terminal proof](constant-row-terminal-agent41.md) needs full span only for this one maximal tuple, which is automatic. In the noncollinear branch the theorem just proved ensures every actual singleton tuple has span four. The subsequent Cartesian two-constant-row argument is unchanged.

This replaces the entire A18 six-case pair-prefix gate in that proof by the expanded-quartic fiber-line lemma (already kernel-certified at its 18 covectors) and the literal 41250-system puncture calculation. It does not claim the stronger standalone assertion that *every* compression has full span without the terminal contradiction, and does not eliminate A44's restricted at-most-one-double rank-three gate. The original-candidate status and verified count stay unchanged.

Reproduce: `g++ -std=c++17 -O3 sims/SwapGeometry41.cpp -o /tmp/swapgeom41 && /tmp/swapgeom41`. All 72 domains, including the six supplied by the line lemma, were checked locally. The field elimination is exact executable arithmetic; the full finite calculation is not itself a Lean theorem. The upstream line lemma and ternary classification retain their own review statuses.
