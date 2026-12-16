# Order-16 character-fiber moment: independent-block lemma

**Status:** rigorous conditional moment lemma; the missing graded partition bound is stated explicitly. This is complementary to the exact (C_{16}) quotient-support table in `exponent-sixteen-cyclic-quotient-support-agent53.md`.

## Fiber and moment identity

Let (G) be a finite abelian 2-group of exponent dividing 16, let
[
H=G/8G,
]
and fix a character (chi_0) of exact order 16. The characters with the same eighth power as (chi_0) are exactly
[
chi_0lambda,qquad lambdainwidehat H,
]
because (lambda^8=1) is equivalent to (lambda) being trivial on (8G).

For (sin G), write (ar s=s+8Gin H), and define
[
f_s(lambda)=left|rac{1+chi_0(s)lambda(ar s)}2ight|^2.
]
If (ar s
e0), then
[
mathbb E_{lambdainwidehat H} f_s(lambda)=rac12.
]
Indeed, evaluation at (ar s) is uniform on the character group of the nontrivial cyclic subgroup (langlear sangle). For any unit complex number (omega) and any (nge2),
[
rac1nsum_{z^n=1}left|rac{1+omega z}{2}ight|^2
=rac14left(2+omegarac1nsum z+aromegarac1nsumar zight)
=rac12.
]

## Independent-block theorem

Call a labelled subset (Bsubseteq S) *cyclically independent modulo (8G)* if
[
langlear s:sin Bangle
=igoplus_{sin B}langlear sangle.
]
For such a block, restriction of characters from (H) to this direct sum is surjective. Thus the evaluations (lambda(ar s)), (sin B), are independent and uniform, and
[
mathbb E_{lambdainwidehat H}prod_{sin B}f_s(lambda)=2^{-|B|}.
]

More generally, suppose (X=Ssetminus8G) can be partitioned into (L) cyclically independent blocks (B_1,ldots,B_L). Since (0le f_sle1), Hölder gives
[
egin{aligned}
mathbb E_lambdaprod_{sin X}f_s(lambda)
&le prod_{j=1}^L
left(mathbb E_lambda
left(prod_{sin B_j}f_s(lambda)ight)^Light)^{1/L}\
&le prod_{j=1}^L
left(mathbb E_lambda
prod_{sin B_j}f_s(lambda)ight)^{1/L}\
&=2^{-|X|/L}.
end{aligned}
]
For an active (chi_0), the terms in (Scap8G) have (chi_0(s)=1) and contribute 1. If any such term has value (-1), the entire character coefficient is zero. Consequently the same upper bound applies to the full squared Fourier coefficient averaged over the (chi_0^8)-fiber:
[
rac1{|widehat H|}sum_{lambdainwidehat H}
|widehatmu(chi_0lambda)|^2
le 2^{-|Ssetminus8G|/L}.
]

## A matroid criterion, and its limitation

For a nonzero element (x) of a finite abelian 2-group, let (operatorname{ord}(x)=2^{e(x)}) and put
[
	au(x)=2^{e(x)-1}xin H[2].
]
A labelled family (B) is cyclically independent exactly when the vectors (	au(ar s)), (sin B), are linearly independent over (mathbb F_2). One direction follows by multiplying a nontrivial cyclic relation by the largest power of 2 that leaves a nonzero term; the converse follows from a nontrivial linear relation among the (	au)-vectors, which directly gives a nontrivial relation among the cyclic generators. Thus the independent-block partition number is the ordinary vector-matroid partition number of these order-two multiples.

This criterion is useful but **not sufficient by itself** for the exponent-16 problem: the (	au)-vectors of a generating set need not span all of (H[2]). For example, take (G=C_{16}	imes C_2), with generators (g,h), and (S={g+h,g}). Then (S) generates (G), while in (H=G/8Gcong C_8	imes C_2), both nonzero images have the same order-two multiple ((4g,0)). Their (	au)-matroid has rank 1 although (H) has 2-generator rank. The difference ((g+h)-g=h) is a lower-layer direction invisible to this single socle map.

The next step therefore cannot be a plain binary matroid partition. It must retain the successive 2-adic layers (or equivalent Hasse-derivative data) so that lower-layer directions created by relations among top-layer generators are not lost. The exact (q_{16}) kernel cut supplies an independent quotient constraint for that stronger graded argument.

## Relevance and scope

The result gives an exact Fourier-moment bound whenever a small independent-block partition is available, and identifies precisely why the naive order-two-multiple matroid does not automatically provide one. It is not a complete exponent-16 BGGH proof and does not claim that the required (L) is already controlled.
