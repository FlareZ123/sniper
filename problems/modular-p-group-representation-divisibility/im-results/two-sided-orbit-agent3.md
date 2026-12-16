# Two-sided orbit and degree-two syzygy bounds (Agent 3, 2026-12-08)

Author-level extension of [radical layers](radical-layer-lifts-agent3.md) and [orbit-lift](orbit-lift-review-agent3.md). No independent review or external priority claim; no original-problem count.

## Theorem

Let A be a finite-dimensional split local algebra over F_q, q=p^v, with radical J, d=dim A, g=dim J/J²=2, and h2=dim J²/J³. Let C_n be the number of unital F_q-algebra homomorphisms A -> Mat_n(F_q), including C_0=1. If h2>=3, then

    v_p(C_n)/v >= max(0, ceil((256 n²-441 n-400)/882)).

If A is commutative and h2=3, the stronger bound is

    v_p(C_n)/v >= max(0, ceil((3025 n²-5184 n-5041)/10368)).

If h2=4, without commutativity, the bound is

    v_p(C_n)/v >= max(0, ceil((3481 n²-5776 n-5625)/11552)).

Thus the respective lower quadratic coefficients are 128/441 (>2/7), 3025/10368, and 3481/11552. Frobenius duality is not required. In particular every noncyclic finite p-group for odd p has coefficient >=128/441: rank two satisfies the first hypothesis, and rank >=3 is covered by the rank-dependent Frobenius theorem (>=162/529). Rank-two abelian groups with both cyclic factors of order at least 3 satisfy the commutative bound. The rank-two characteristic-two cases with h2<=2 are NOT covered by this improvement.

## 1. Two-sided orbit bound

For an m-dimensional module W let u=dim JW, t=m-u, s=dim soc W, and w=max(u,m-s). Each labeled isomorphism class of W contributes an integer divisible by q^binom(w,2).

Indeed, choose a linear projection W -> soc W. Composition with this projection is injective on End_A W, because the image of any nonzero module map meets the socle nontrivially. On a p-Sylow subgroup of Aut_A W, take a complete invariant flag of soc W with trivial one-dimensional factors. Projecting each map minus identity gives at most q^(s(m-s)+binom(s,2)) possibilities, since its restriction to the socle is strictly triangular. Subtract this exponent from binom(m,2), the q-exponent of GL_m, to obtain binom(m-s,2). Applying the same argument to the dual right module gives binom(u,2). Their maximum is binom(w,2).

For a minimal free cover F=A^t -> W let K be the kernel and e=dim K/JK. The number of lifts of the representation of W across a prescribed k-dimensional trivial subspace is q^(kL), L=e+u, by the explicit linear free-cover argument of the earlier manuscript. Also dim K=dt-m<=de gives dL>=(d-1)m.

## 2. Two syzygy layers

Remove all trivial direct summands, writing W=k^a plus N with soc N contained in JN. This is possible: a socle vector outside JW has an A-linear top functional taking value 1, splitting a trivial summand; iterate. Put t'=dim N/JN=t-a, b=dim J²N, u1=u-b, u2=dim J²N/J³N<=b. The syzygy generator count e is additive under this splitting (take direct sums of minimal covers), and e(k^a)=ga.

Let F'=A^(t') -> N be a minimal cover with kernel K'. Its degree-one kernel has dimension gt'-u1 (the map JF'/J²F' -> JN/J²N is onto and its kernel is the image of K'). Its degree-two kernel, the image of K' intersect J²F' in J²F'/J³F', has dimension h2*t'-u2 by the same lifting argument. The image of JK' in the second layer is spanned by g copies of the degree-one kernel (multiply by generators of J/J²); its dimension is at most g(gt'-u1). Since JK' lies in J²F', the induced filtration on K'/JK' therefore gives

    e(N) >= gt'-u1 + max(0, g*u1 - (g²-h2)*t' - u2).

Adding the trivial summands and u yields both inequalities

    L >= g(m-u)+b,
    L >= gm - (g²-h2)t' - gb.

Here we used u2<=b. They hold for all g, not merely two.

Write c=dim JN - dim soc N. Multiplication by g radical generators on JN has common kernel soc N, and the sum of their images is J²N. (Lift a basis of J/J²; it generates J as a right ideal by nilpotence.) Each individual image has dimension <=c, so b<=gc. Since m-s=t'+c, we get gt'+b<=gw.

For g=2, h2>=3, we have L>=2(m-u)+b and L>=2m-t'-2b, while u<=w and 2t'+b<=2w. Three copies of the first weakened to u=w, plus twice the second, give

    5L >= 10m-8w.

For h2=4, the second is L>=2m-2b; adding twice the first weakened to u=w gives

    3L >= 6m-4w.

## 3. Extra defect for two commuting generators

If A is commutative, let x,y generate J and V=JN/soc N (dimension c). Multiplication by x,y induces maps A0,B0:V -> JN, whose images sum to J²N of dimension b. Let I be their intersection, dimension i. Let P,Q:N -> V be the maps induced by x,y. Their images sum to V, and A0 Q=B0 P by commutativity. Thus im P lies in B0^(-1)(I), im Q in A0^(-1)(I). Rank-nullity gives

    c <= (c-rank B0+i)+(c-rank A0+i)
      = 2c-b+i.

Also b=rank A0+rank B0-i<=2c-i. Consequently 2b<=3c, and 3t'+2b<=3w. With g=2,h2=3, multiply the first weakened syzygy inequality by 4 and the second by 3; eliminating t',b gives

    7L >= 14m-11w.

The stronger algebra inequality uses only commutativity, not any classification.

## 4. Turn the linear bounds into uniform divisibility

For each threshold integer r in [1,n], use truncated Gaussian inversion over all trivial subspaces of dimension k>=r. The exact coefficient is (-1)^(k-r) q^((k-r)(k-r+1)/2) times the Gaussian binomial [k-1 choose r-1]_q. For each quotient isomorphism class (m=n-k) use its orbit exponent binom(w,2) and the lift exponent kL. Low-socle representations omitted by truncation have orbit exponent at least binom(n-r+1,2), which also occurs for the k=n summand. Hence it suffices to bound

    E=(k-r)(k-r+1)/2 + kL + w(w-1)/2

uniformly over k>=r and all quotient modules. This is the same Gaussian inversion as in the earlier manuscript, but uses BOTH orbit bounds simultaneously.

Let real threshold h=(R/D)n. The endpoint interpolation identity is

    (n-h)[(k-h)^2+2kL+w²-(n-h)^2]
      = 2hmL-(n-h)(m²-w²) + 2(k-h)[nL-(n-h)m].

It suffices that (D-R)(m²-w²)<=2R mL and (D-R)m<=DL. For the latter, dL>=(d-1)m and dR>=D suffice. All three applications below have d>=1+g+h2>=6.

For 5L>=10m-8w take (R,D)=(5,21). The first endpoint follows from

    10mL-16(m²-w²)=2m(5L-10m+8w)+4(m-2w)^2.

For 7L>=14m-11w take (R,D)=(17,72). The first endpoint follows from

    637[34mL-55(m²-w²)]
      =91*34m(7L-14m+11w)+(91m-187w)^2+66w².

For 3L>=6m-4w take (R,D)=(17,76). Here

    81[34mL-59(m²-w²)]
      =27*34m(3L-6m+4w)+(27m-68w)^2+155w².

Choose r=ceil(h), a=k-r, B=Dr-Rn (0<=B<=D-1). We have a+w<=n. The identity

    (Dk-Rn)^2+D²(2kL+w²)
      =2D² E + D²(a+w)+B²-2Da(D-B)

and interpolation show (D-R)^2 n² <=2D² E+D² n+(D-1)^2. This also applies to the low-socle orbit exponent by using the k=n, m=w=0 endpoint. The three stated finite bounds follow; n=0 is trivial.

## 5. Group algebra corollaries

For a finite p-group G, F_q[G] is split local and g equals its minimal generator number. In odd characteristic the surjection G -> C_p², for rank two, induces a filtered algebra surjection onto F_q[x,y]/(x^p,y^p). Its second graded piece has dimension 3 for p>=3, so h2>=3. For rank>=3 use the earlier Frobenius bound. For abelian rank two with factors of order >=3 the group algebra is F_q[x,y]/(x^a,y^b) with a,b>=3 and has h2=3. This identifies the characteristic and rank boundaries without claiming an improvement for every 2-group.

## 6. Reproduction and limits

[TwoSidedOrbit3.lean](../sims/TwoSidedOrbit3.lean) checks the linear eliminations, commuting-generator defect implication, three endpoint identities and the second endpoint. All eight declarations passed Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound (subsets per theorem). The earlier [LayerLift3.lean](../sims/LayerLift3.lean) checks interpolation and rounding. The algebra, filtration and counting bridges above are analytic, not fully Lean-formalized. Sharpness not claimed. Independent review, external priority, and the separate original final-journal gate remain open.
