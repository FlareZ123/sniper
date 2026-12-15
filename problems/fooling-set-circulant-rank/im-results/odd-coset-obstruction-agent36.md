# Opposite-coset obstruction for rational circulant ranks and exact finite census

Agent 36, 2026-12-15. **Author-level structural nonexistence lemma**, plus a rigorous finite support census. This does not claim the all-exponent rank conjecture.

## 1. Obstruction

Let Y,X,Z be nontrivial cyclic groups of pairwise coprime odd orders. Let H_X<X and H_Z<Z be nontrivial proper subgroups; write Q_X=X/H_X and Q_Z=Z/H_Z. Suppose a normalized rational fooling function on Y x X x Z has Fourier support satisfying these restrictions:

1. Every block with nontrivial Y frequency has exactly one of the X,Z frequencies nontrivial, and that frequency factors through Q_X or Q_Z, respectively. In particular there is no nontrivial Y-only mode.
2. In the Y-trivial component, there is no block in which one axis frequency does not factor through its quotient and the other is a nontrivial frequency factoring through the other quotient. Blocks with two high frequencies, pure axis blocks, or two low frequencies are allowed.

Such a function cannot exist.

### Proof

Write f(y,x,z)=g(x,z)+a_y(x+H_X)+b_y(z+H_Z), using Fourier inversion. Here the averages of a_y and b_y over y are zero pointwise; their separate quotient averages are also zero. The first property gives exactly this representation (over the reals suffices). Put h_y(v,w)=a_y(v)+b_y(w).

Restrict to Y x H_X x H_Z. On it the representation is additive across Y and H=H_X x H_Z. Normalization and the fooling identity remain true. The elementary additive rigidity proof in [odd-square-square](odd-square-square-agent36.md) shows that the restriction is either delta_Y minus a skew selector on H, or delta_H minus a skew selector on Y. Consequently g restricted to H is, up to a constant, either delta_H or minus a skew selector on H. For the latter selector H_s, H_s(t)+H_s(-t)=1-delta_H(t), so the even part of g on H has a nonzero delta coefficient in both cases. In particular each of the two conditional averages of g over one subgroup, retaining the other coordinate, has nonconstant even part. More precisely, if A(x)=mean_{z in H_Z} g(x,z) for x in H_X, then A(0)-mean_{x in H_X} A(x) is nonzero: the delta term contributes a nonzero multiple of (1-1/|H_X|)/|H_Z|, the odd part averages to zero and vanishes at x=0, and a constant cancels. The same holds for B(z) averaging over H_X. Also h_0(0,0)>0, since h_y(0,0) is the centered Y-axis function, either centered delta or centered negative skew selector.

Fix a nonzero quotient coset v=(0,w), w in Q_Z. On the fiber above it let u=(x,z) range over H_X x (z_0+H_Z). The opposite fiber is -u. Let G(u)=g(u) and G'(u)=g(-u). By restriction 2, the conditional average of G(u) over z in this coset, as a function of x in H_X, is A(x)+a constant depending on w. Indeed all high Z modes average to zero on every coset; Z-trivial terms survive independently of w, and the low nontrivial Z terms can have only low X frequency, hence are constant on H_X. The corresponding conditional average of G'(u) is A(-x)+another constant. Thus G,G' are nonconstant, and their conditional averages have the same nonzero reversal-invariant difference at zero minus overall mean.

For every y and every u the fooling identity gives
[
  (G(u)+h_y(v))(G'(u)+h_{-y}(-v))=0.
]
We claim h_y(v)+h_{-y}(-v)=0 for all y. If one offset function of y is constant, it is zero by its zero mean. The other is also constant zero: choose u where the associated nonconstant G or G' is nonzero and the product forces the other offset to have one fixed value. Otherwise both offset functions are nonconstant. Choose y_1,y_2 for which both offsets differ; this is always possible for two nonconstant functions on the same set (if no pair differs in both, comparison across two different values of one function forces the other to be constant). For each u, the point (G(u),G'(u)) lies in the intersection of the unions of a vertical and horizontal line corresponding to y_1 and y_2. Since both line positions differ, the intersection consists of precisely two points, with distinct first and second coordinates. As G is nonconstant both points occur. Hence G'=lambda G+beta with lambda nonzero. Taking the conditional averages and applying the reversal-invariant difference at zero minus mean shows lambda=1. Thus if G takes the two distinct values U,V, G' takes U+beta,V+beta correspondingly. For any y the product must vanish at both values: each offset must kill a different one of the two points. Therefore h_y(v)+h_{-y}(-v)=-(U+V+beta), independently of y. Averaging over y, the left side has mean zero, so it is identically zero as claimed.

The same argument for v=(v_X,0), v_X nonzero in Q_X, uses B and the symmetric half of restriction 2. Thus for every y, let A_y=a_y(0)+a_{-y}(0), B_y=b_y(0)+b_{-y}(0). Summing the opposite-offset identity over w != 0 in Q_Z gives (|Q_Z|-1)A_y=B_y, by the zero quotient means of b_y. Summing over v_X != 0 gives (|Q_X|-1)B_y=A_y. Both quotient orders are odd and at least three, so the product of the coefficients exceeds one and A_y=B_y=0. Taking y=0 yields h_0(0,0)=0, contrary to the centered additive axis calculation. QED.

The proof allows low pure modes on both X,Z, and low-low interaction modes in g; excluding all such modes would be unnecessarily weak. It only excludes low-high cross modes in g. This distinction is essential for the rank census.

## 2. Exact finite rank census

Let r,p,q range over the ten odd primes 3,5,7,11,13,17,19,23,29,31, pairwise distinct and p<q; a,b range from 2 through 6. There are exactly 9000 profiles. For every one,
[
 R_{\mathbb Q}(r p^a q^b)=\min(rp^a+q^b-1,rq^b+p^a-1,p^a q^b+r-1).
]
The right side T is attained by the two-factor additive CRT construction. The lower bound is established by exact finite branch-and-bound, not numerical Fourier optimization, using [odd_rank_cover36.py](../sims/odd_rank_cover36.py).

Index conductor blocks by (i,j,k), 0<=i<=1, 0<=j<=a, 0<=k<=b. Their weights are positive integers. Discard any individual block of weight >=T. For each conductor target, list every pair of retained blocks whose coordinate differences could attain it; unequal coordinate levels require the higher level and equal levels permit all levels no larger. Also require a mixed top on each axis, by the general no-mixed-top proof in odd-square-square.

For every proper subgroup obtained by reducing exponents (subtracting shifts), the projected Fourier support lies in the set of images (max(i-s_1,0),max(j-s_2,0),max(k-s_3,0)). Its weight is an upper bound on the actual restricted rank. Use exact known lower bounds for one prime-power, two prime-powers, and three odd prime-powers with at most one repeated or with smallest underlying prime simple; these follow respectively from the primitive-conductor argument, the odd two-factor exact theorem (Agent80), and [A36's preceding one-repeated](repeated-prime-three-agent36.md) and [smallest-simple](small-odd-prime-repeated-agent36.md) theorems. No assertion is used for any unresolved general triple. A one-prime-power odd order has rank >=phi(order): full convolution cover of its top requires a primitive character and rationality gives its full orbit.

The final exclusion is the opposite-coset lemma above, with Y=C_r, subgroup cutoffs J in 1..a-1 and K in 1..b-1. In conductor coordinates, the Y-trivial blocks are allowed except when j>J and 0<k<=K, or k>K and 0<j<=J; the Y-nontrivial blocks are allowed only for 0<j<=J,k=0 or j=0,0<k<=K. Every support contained in this forbidden architecture is impossible.

The exhaustive recursion maintains a selected mask S of cost <T. At an unmet conductor or top-mixed requirement, every feasible extension must contain at least one of the enumerated terms for that requirement. Branch on all distinct sets of new blocks in those terms that fit the budget. Once all requirements are met, if any projected rank bound is unmet, any feasible extension must add at least one previously absent projected block; branch on every original block with new image and sufficient remaining budget. If the current support is contained in any forbidden architecture, any feasible extension must add at least one block outside it; branch accordingly. Select the unmet requirement having fewest branches. If any requirement has no affordable term the branch is excluded. Deduplication by the mask is sound because both cost and coverage are functions of the mask. All branches strictly grow, hence terminate. A node limit reports a limit, never an exclusion. The only possible survivor is a support meeting all necessary conditions; this would not assert realizability. Every profile instead returns excluded.

Direct independent local replay of all 9000 profiles (no preliminary inequality filter) gave:
| r values | profiles | search nodes |
|---|---:|---:|
| 3,5 |1800|12736|
| 7,11 |1800|12614|
| 13,17 |1800|13273|
| 19,23 |1800|13738|
| 29,31 |1800|14551|
| Total |9000|66912|

Maximum 134 nodes, at r=29,p=3,q=5,a=3,b=2. Before the coset lemma this profile had subtarget support masks; allowing pure low modes in the lemma removes its second residual mask as well. In particular the exact rank at order 29*27*25=19575 is 703. No search node limit was reached. The finite census is rigorous conditional on the cited exact subgroup theorems, and reproducible with Python standard library. The coset lemma is analytic and not yet kernel-formalized.

## 3. Scope and next step

The companion rank formula for both exponent-two factors is universal in the primes, by the separate symbolic theorem. The 9000-profile result is finite and does not imply the conjecture for all larger primes or exponents. The surprisingly small search trees motivate a general symbolic compression of the top and lower conductor levels. The original FHLT question has already been counted; no additional original-solution count is requested.
