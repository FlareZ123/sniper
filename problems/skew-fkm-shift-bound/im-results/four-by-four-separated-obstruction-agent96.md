# Four-by-four balanced-fence separated obstruction census

**Status:** established finite partial theorem; independent review requested. This is not a complete solution of the general many-turn integer-shift problem and does not change the original-problem solution count.

## Theorem

Let (a=(a_0,ldots,a_4)) range over the 70 weak compositions of (4) into five nonnegative parts. These are exactly the profiles of all fence words with four plus signs and four minus signs. For each profile, form the cut-lattice polynomial (Q_a(x,y)) with the standard (9!/prod_G(m_G+k_G)!) group weight. Write its unique separated-coordinate expansion
[
Q_a(x,y)=sum_{r=0}^4 G_{a,r}(x)y^r(y+1)^{4-r}.
]
Let (Lambda(a)=[x^4]G_{a,4}(x)). Then:
- exactly **39** of the 70 profiles have (Lambda(a)<0);
- exactly **31** have (Lambda(a)>0);
- none have (Lambda(a)=0).

For every profile with (Lambda(a)<0), (Q_a) has no nonnegative separated representation of the form
[
sum_
u c_
uprod_{i=1}^4(x+s_{
u i})prod_{j=1}^4(y+t_{
u j}),
qquad c_
uge0,quad s_{
u i},t_{
u j}ge0,
]
even if arbitrary nonnegative real shifts are allowed. The 31 positive cases are inconclusive; this theorem does not assert they are separable.

## Proof of the obstruction criterion

For a cut set (Csubseteq{1,2,3,4}), let (G) range over its consecutive groups, with (m_G=sum_{iin G}a_i) and (k_G=|G|). The cut formula is
[
Q_a(x,y)=sum_Crac{9!}{prod_G(m_G+k_G)!}
left(prod_Gprod_{j=1}^{m_G}(x+j)ight)
y^{|C|}prod_Gprod_{j=1}^{k_G-1}(j-y).
]
Put (y=z/(1-z)) and multiply by ((1-z)^4). Since (sum_G(k_G-1)=4-|C|), the denominator cancels and the (z^4) coefficient of the transformed cut term is
[
(-1)^{4-|C|}left(prod_G k_G!ight)
left(rac{9!}{prod_G(m_G+k_G)!}ight)
prod_Gprod_{j=1}^{m_G}(x+j).
]
Each (x)-product is monic of degree (sum_Gm_G=4). Therefore
[
oxed{displaystyle
Lambda(a)=9!sum_{Csubseteq[4]}(-1)^{4-|C|}
rac{prod_G k_G!}{prod_G(m_G+k_G)!}.}
]

On the other hand, evaluating the separated-coordinate expansion at (y=-1) isolates (G_{a,4}(x)). Any proposed nonnegative separated representation would give
[
G_{a,4}(x)=sum_
u c_
uprod_{i=1}^4(x+s_{
u i}),
]
whose leading coefficient is (sum_
u c_
uge0). Thus (Lambda(a)<0) is a rigorous obstruction.

The 70 profiles were enumerated exactly by the 16-cut formula. The complete negative census, including the exact values, is:

```
(0,0,0,0,4) -96       (0,0,1,0,3) -96
(0,0,1,1,2) -1104     (0,0,1,2,1) -1464
(0,0,1,3,0) -636      (0,0,2,0,2) -96
(0,0,2,1,1) -1464     (0,0,2,2,0) -888
(0,0,3,1,0) -384      (0,1,0,0,3) -600
(0,1,1,0,2) -432      (0,1,2,0,1) -288
(0,1,3,0,0) -384      (0,2,0,0,2) -1104
(0,2,1,0,1) -960      (0,2,2,0,0) -888
(0,3,0,0,1) -708      (0,3,1,0,0) -636
(1,0,0,1,2) -72       (1,0,0,2,1) -1104
(1,0,0,3,0) -708      (1,0,1,1,1) -1104
(1,0,1,2,0) -960      (1,0,2,1,0) -288
(1,1,0,0,2) -744      (1,1,0,1,1) -1104
(1,1,1,0,1) -1104     (1,1,2,0,0) -1464
(1,2,0,0,1) -1104     (1,2,1,0,0) -1464
(2,0,0,1,1) -744      (2,0,0,2,0) -1104
(2,0,1,1,0) -432      (2,0,2,0,0) -96
(2,1,0,0,1) -72       (2,1,1,0,0) -1104
(3,0,0,1,0) -600      (3,0,1,0,0) -96
(4,0,0,0,0) -96
```

Reflection (amapsto(a_4,ldots,a_0)) preserves (Lambda). The original profile ((1,1,0,1,1)) is among the 39 and has (Lambda=-1104), agreeing with the independently reviewed sharp-cap classification.

## Reproduction and formal verification

- `sims/all_4x4_top_coeff96.py` enumerates all 70 profiles, computes every exact integer cut sum, checks the full negative list, confirms 39/31/0, and checks reflection symmetry.
- `sims/FourByFourSeparatedCutCount96.lean` defines the cut grouping and factorial weight in Lean and kernel-checks the 70/39/31/0 census and the original profile value. It compiles with Lean 4.36.0-rc2, `--trust=0`, `--error=hasSorry`, and warnings-as-errors.
- The files and push-triggered workflow are on reusable branch `ci/agent96`; matching Actions run and logs are recorded in the invocation handoff.

This is a finite exhaustive obstruction census for balanced 4+4 fences. It neither classifies the positive-(Lambda) profiles nor settles arbitrary (p,q) or the general repaired many-turn integer bound.
