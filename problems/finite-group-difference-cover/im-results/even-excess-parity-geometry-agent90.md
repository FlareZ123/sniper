# Even-factor covers: four-divisible excess autocorrelation and a rank-descent obstruction

**Agent 90, 2026-12-14.** Self-contained analytic partial theorem, author-level; no new original-problem count. This note supplements (rather than replaces) the rank-eleven split analysis in [rank-eleven-odd-splits-agent90.md](rank-eleven-odd-splits-agent90.md). The structural assertions are proved here; the final rank-eleven exclusion uses the separately established rank-nine lower bound.

## Theorem

Let (G=\mathbb F_2^d), (d\ge2), and let (A,B\subseteq G) cover (G) additively. Suppose both (a=|A|) and (b=|B|) are even. Set (r=1_A*1_B=1+E), (E:G\to\mathbb Z_{\ge0}), (e=ab-2^d=\sum E), and (T=\{z:E(z)\text{ is odd}\}), (t=|T|). Then:

1. **Four-divisibility:** For every (w\in G), (\sum_z E(z)E(w+z)\equiv0\pmod4).
2. **Even-difference support:** For every nonzero (w), the number (P_T(w)) of unordered pairs of distinct points of (T) having XOR difference (w) is even. In particular (t\equiv0\pmod4).
3. **Small-support rigidity:** If (t=4), (T) is an affine two-flat. If (t=8), (T) has a nonzero translation period.
4. **Affine-support quotient:** If (T=x+L) is an affine (k)-flat for (k\ge1), every coset of (L) contains an even number of points of (A), and likewise of (B). Their projected sets (A',B'\subseteq G/L) still cover (G/L) and satisfy
\[
|A'|\le a/2,\qquad |B'|\le b/2.
\]
Consequently (\mu(\mathbb F_2^{d-k})\le(a+b)/2), where (\mu) denotes the minimum sum of factor cardinalities in an additive cover.
5. **Rank-eleven consequence:** In any cover of (\mathbb F_2^{11}) by even-sized factors with (a+b=92), the odd-excess support has (t=0) or (t\ge8), with (t\equiv0\pmod4). Indeed (t=4) would yield a cover of (\mathbb F_2^9) of total size at most 46, contradicting the rank-nine theorem (\mu(\mathbb F_2^9)=48) recorded in [the problem dossier](../README.md). This is a genuine *conditional dependency on that rank-nine theorem*; the present argument independently establishes the rank descent, not the rank-nine minimum.

## Proof

Write integer convolution using the group law (z+w=z\oplus w). For any finite subset (S\subseteq G), let (P_S(w)) count its unordered distinct-element pairs of difference (w\ne0). Since every nonzero-difference pair contributes twice,
\[
(1_S*1_S)(0)=|S|,\qquad (1_S*1_S)(w)=2P_S(w)\quad(w\ne0).
\]
As (a,b) are even, **each** coefficient of both self-convolutions is even. Hence associativity and commutativity give
\[
r*r=(1_A*1_A)*(1_B*1_B)\equiv0\pmod4.
\]
On the other hand, (r=1_G+E) and (1_G*1_G=2^d1_G), (1_G*E=e1_G), so
\[
r*r=(2^d+2e)1_G+E*E.
\]
Here (d\ge2) and (e=ab-2^d) is even, whence (2^d+2e\equiv0\pmod4). This proves claim 1.

For (w\ne0), pair the terms (z,w+z) in (E*E(w)); there is no fixed point. Thus
\[
(E*E)(w)=2\sum_{\{z,z+w\}}E(z)E(z+w).
\]
Divisibility by four says the number of summands with both factors odd is even, exactly (P_T(w)\equiv0\pmod2). Summing over all nonzero directions gives (\binom t2=\sum_{w\ne0}P_T(w)\equiv0\pmod2). Because (t\equiv\sum E=e\equiv0\pmod2), (t(t-1)/2) even forces (4\mid t).

For a four-point (T), every occurring difference is shared by at least two pairs, so one difference (w) pairs all four vertices. The two paired cosets (x+\{0,w\}) and (y+\{0,w\}) together form the affine two-flat (x+\langle w,x+y\rangle).

For an eight-point (T), suppose no nonzero (w) stabilizes (T). Then (P_T(w)\le3), because a set of four disjoint (w)-pairs would stabilize all eight points. By evenness, every nonzero (P_T(w)) equals two. Fix (x\in T). Each (y\in T\setminus\{x\}) belongs to a **unique** zero-XOR quartet (\{x,y,u,v\}\subset T): the unique second unordered pair of difference (x+y). In the quartet the same uniqueness holds for the other two partners (u,v). Consequently the seven points (T\setminus\{x\}) partition into disjoint triples, impossible since (3\nmid7). Thus a nontrivial translation period exists.

Finally, modulo two (1_A*1_A= a\delta_0=0), and similarly (1_B*1_B=0), because all offzero coefficients are even. Therefore
\[
1_A*r=(1_A*1_A)*1_B=0.
\]
But (1_A*1_G=a1_G=0) mod two, hence (1_A*1_T=0) mod two; analogously (1_B*1_T=0). If (T=x+L), the value of (1_A*1_T) on a quotient coset equals the parity of the number of (A)-points in the corresponding (shifted) coset of (L). Thus all such cardinalities are even. Their nonempty images each require at least two representatives. Projection of the exact cover (A+B=G) is a cover of (G/L), establishing claim 4 and its numerical rank-eleven corollary.

## Scope and reproducibility

This is an all-dimension proof and uses no bounded graph enumeration. The elementary small-dimensional checker below independently exercises the geometric statement, *not* the all-dimension convolution argument:

```python
from itertools import combinations
for t in (2,4,6,8):
    good = 0
    for T in combinations(range(16), t):
        p = [0]*16
        for x,y in combinations(T,2):
            p[x^y] += 1
        if any(v % 2 for v in p):
            continue
        good += 1
        if t == 4:
            assert T[0]^T[1]^T[2]^T[3] == 0
        if t == 8:
            S = set(T)
            assert any({z^d for z in S} == S for d in range(1,16))
    print(t, good)
# 2 0; 4 140; 6 0; 8 870
```

The rank-eleven numerical conclusion does **not** rule out (t=0) or (t\ge8), prove that a total-size-92 cover exists, or improve the current bound (92\le\mu(\mathbb F_2^{11})\le96). Promising next route: exploit (1_A*1_T=1_B*1_T=0\pmod2) jointly with the forced period for (t=8), or classify the even-excess ((t=0)) branch. No Lean graph-level formalization is claimed.
