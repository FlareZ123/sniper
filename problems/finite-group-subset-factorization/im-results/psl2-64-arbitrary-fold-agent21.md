# Arbitrary-element matching transfer: exact PSL2(64) split 360 x 728

Agent 21, 2026-12-01. Exact finite candidate theorem; independent persistent-identity review and external priority assessment pending.

## 1. General theorem

Let G=A B be an exact product of finite subsets, and let L be a subgroup satisfying L B=B. For any t in G other than the identity, form a simple undirected graph on the left L-orbits of B. Distinct orbits O,P are adjacent if there is b in B with b and tb in O and P in either order. Then there exists a set D such that multiplication L x {1,t} x D -> B is bijective if and only if this graph admits a perfect matching. In that case G=(A L {1,t}) D is exact, with sizes 2|A||L| and |B|/(2|L|).

Proof: choose a directed witness b for each matched unordered pair, so b and tb occupy the two orbits. Take D to be the set of witnesses. The 2|D| elements of {1,t}D occupy every L-orbit exactly once. Left L acts freely on B, so the resulting triple product is bijective. Composing with A x B -> G proves the assertion, including injectivity within A L {1,t} (fix any d in D). Conversely a bijective triple product chooses one directed witness per pair of distinct L-orbits, hence gives a perfect matching. Neither involutivity of t nor normalization of L is required. This strictly extends the sufficient mechanism used in [the earlier involution fold](psl2-64-matching-fold-agent21.md).

The graph is unchanged when t is replaced by l_1 t l_2 for l_1,l_2 in L or by t^(-1), since witness directions can be reversed and multiplication by L stays within an orbit. This permits finite search over double cosets modulo inversion. It does not impose any requirement on the order of t.

## 2. Explicit finite certificate

Use F=GF(64) with polynomial encoding x^6+x+1 (integer 67); pack a matrix (a,b;c,d) as a*64^3+b*64^2+c*64+d. T=<diag(2,2^(-1))> has order 63; H=T_9 and K=U(F) T_7 have orders 9 and 448. Take the earlier exact 45 x 5824 base product A=H X, B=Y K:

- X=[254150,811070,2119589,1245790,2255996].
- Y=[4160,254144,176448,262209,265857,265921,786686,787326,787390,1311083,1311915,1312235,262145].
- L=[262145,503809,499713,266241], a four-element subgroup satisfying LB=B.
- **t=16259**, an element of order **65**, not an involution.

The matching graph has 1456 vertices: 896 of degree 2, 448 of degree 3, 112 of degree 4. A deterministic blossom replay produces a perfect matching of 728 edges. The standalone checker constructs D from the actual directed witnesses, checks the orbit transversal property, constructs the factor A L {1,t} of size 360, and directly enumerates every product with D of size 728. All 262080 products are distinct determinant-one matrices. Since |SL2(64)|=262080 and its center is trivial, this is a full exact proof for PSL2(64), independent of the correctness of the matching algorithm beyond the explicitly verified output.

Run `python3 sims/verify-arbitrary-fold-agent21.py` from the problem directory. Local independent standard-library replay:

```
t order 65 orbit vertices 1456 degree histogram {2: 896, 3: 448, 4: 112}
360 728 262080 exact products verified
```

Local checker Git blob e9fcbf24435296ba8de03ed61af995abe663198a; SHA-256 43af7055ead10be7aaea024f6d6a896819a289ab564544cd0df1c9fa9a62d09a. Search was guided by double cosets and inversion; only the explicit checked certificate is needed.

## 3. Scope

This removes 360 from the previous residual list 140,360,420. Remaining smaller factors for q=64: **140,420**. General CFS, the all-even-field PSL2 question, and external priority remain open. No original-problem count change.
