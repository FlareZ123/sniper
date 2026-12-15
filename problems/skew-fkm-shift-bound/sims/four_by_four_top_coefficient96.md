# Four-plus/four-minus top-coordinate census

For every fence word with four plus signs and four minus signs, write its five-block profile as a weak composition (a=(a_0,ldots,a_4)) of 4. There are (inom{8}{4}=70) such profiles.

For a cut set (Csubseteq{1,2,3,4}), let (G) be the consecutive groups, (m_G=sum_{iin G}a_i), and (k_G=|G|). The leading (x^4) coefficient of the top separated coordinate (G_4(x)=Q(x,-1)) is
[
Lambda(a)=9!sum_{Csubseteq[4]}(-1)^{4-|C|}
rac{prod_G k_G!}{prod_G(m_G+k_G)!}.
]
This follows by substituting (y=z/(1-z)) into the cut formula, multiplying by ((1-z)^4), and taking the coefficient of (z^4). Every (U_C(x)=prod_Gprod_{j=1}^{m_G}(x+j)) is monic of degree four.

A nonnegative separated representation has
[
G_4(x)=sum_
u c_
uprod_{i=1}^4(x+s_{
u i}),qquad c_
uge0,quad s_{
u i}ge0,
]
so its leading coefficient is (sum_
u c_
uge0). Therefore (Lambda(a)<0) rules out every such representation, even with arbitrary nonnegative real shifts.

Exact enumeration of all 70 profiles gives **39 negative**, **31 positive**, and **zero zero** values. Reflection (amapsto(a_4,ldots,a_0)) preserves (Lambda). The complete negative census is:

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

The Python exact-arithmetic enumeration is `all_4x4_top_coeff96.py`; the Lean 4.36.0-rc2 kernel-checks the 70/39/31/0 counts and the original profile value in `FourByFourSeparatedCutCount96.lean`. This is a finite obstruction census, not a classification of all positive cases: (Lambda(a)>0) is inconclusive, and no new original-problem solution is claimed.
