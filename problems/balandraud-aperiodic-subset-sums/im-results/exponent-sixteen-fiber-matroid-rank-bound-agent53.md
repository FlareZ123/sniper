# Layer-rank cap for the order-16 fiber matroid

**Status:** rigorous structural bound for the independent-block parameter; it does not by itself close the exponent-16 case. It sharpens the limitation identified in `exponent-sixteen-fiber-moment-independent-block-agent53.md`.

## Rank cap from aperiodicity

Let (S) be a minimal BGGH counterexample in (G), (|S|=m), (|G|=M), and
[
F(k)=leftlfloorrac{(k+1)^2}{4}ightfloor+1.
]
For (rge0), define the safe cap
[
C_r=max{kge0:F(k)le M/2^r,quad 2^rF(k)<F(m)},
]
with (C_r=-1) if the set is empty. It is nonincreasing in (r).

If (Kle G) and (G/K) has 2-rank
[
r=dim_{mathbb F_2}(G/K)/2(G/K),
]
then
[
|Scap K|le C_r.
]
Indeed, (Sigma(Scap K)) is aperiodic (a period would persist after adding (Sigma(Ssetminus K))), so minimality gives (F(|Scap K|)le|Sigma(Scap K)|). The image of (S) generates (G/K), hence its subset sums project onto every element of the elementary quotient ((G/K)/2(G/K)), giving at least (2^r) distinct (K)-cosets. Therefore
[
2^rF(|Scap K|)le|Sigma(S)|<F(m),
]
and (Sigma(Scap K)subseteq K) also gives (F(|Scap K|)le|K|le M/2^r).

## Applying the cap to (G/8G)

Write the invariant-factor ranks as
[
Gcong C_{16}^{a}	imes C_8^{b-a}	imes C_4^{c-b}	imes C_2^{d-c},
qquad ale ble cle d.
]
Put (H=G/8G). Then
[
Hcong C_8^b	imes C_4^{c-b}	imes C_2^{d-c}.
]
For (xin Hsetminus{0}) of order (2^e), (ein{1,2,3}), let
[
	au(x)=2^{e-1}xin H[2].
]
Let (X) be the labelled multiset of images (ar s
e0) for (sin Ssetminus8G). For a subspace (Wle H[2]), set
[
j=dim W,quad j_2=dim(Wcap(2Hcap H[2])),quad
j_3=dim(Wcap4H).
]
The three relevant layer dimensions are (d,c,b), respectively.

Count elements of (X) whose (	au)-vector lies in (W), by their exact order in (H):

1. **Order 2.** Such an (x) satisfies (x=	au(x)in W). The quotient (H/W) has 2-rank at least (d-j), so the rank cap bounds their number by (C_{d-j}).

2. **Order 4.** Such an (x) satisfies (2xin Wcap(2Hcap H[2])). The subgroup (K_2={yin H:2yin Wcap(2Hcap H[2])}) has quotient
   [
   H/K_2cong 2H/(Wcap(2Hcap H[2])).
   ]
   Its 2-rank is
   [
   c-dimig((Wcap(2Hcap H[2])+4H)/4Hig)ge c-j_2.
   ]
   The rank cap gives (C_{c-j_2}).

3. **Order 8.** Such an (x) satisfies (4xin Wcap4H). The subgroup (K_3={yin H:4yin Wcap4H}) has elementary quotient
   [
   H/K_3cong4H/(Wcap4H),
   ]
   of rank (b-j_3). The rank cap gives (C_{b-j_3}).

Taking preimages of these subgroups under (G	o H) does not change quotient 2-rank. Hence
[
n(W):=|{sin Ssetminus8G:	au(ar s)in W}|
le C_{d-j}+C_{c-j_2}+C_{b-j_3}.
]
Since (j_2,j_3le j) and (C_r) is nonincreasing,
[
n(W)le C_{d-j}+C_{(c-j)_+}+C_{(b-j)_+},
]
where (C_r=C_0) for negative indices. Also (|Scap8G|le C_d), since (G/8G) has 2-rank (d), so (|X|ge m-C_d).

## Consequence for the block partition

The direct-sum independence criterion in the preceding moment note identifies cyclically independent blocks with independent sets of the vector matroid represented by (	au(X)subseteq H[2]). Edmonds' matroid partition theorem therefore gives the exact block number
[
L(X)=max_{Wle operatorname{span}	au(X),,W
e0}
leftlceilrac{n(W)}{dim W}ightceil.
]
In particular, the explicit rank-only upper bound
[
L(X)le
max_{1le jle d}
leftlceil
rac{min{|X|, C_{d-j}+C_{(c-j)_+}+C_{(b-j)_+}}}{j}
ightceil
]
is valid. Substituting this (L) into the independent-block moment inequality yields a fully explicit, though potentially weak, upper bound for every fixed (chi_0^8)-fiber.

This is a genuine cap on the naive matroid obstruction, but it does not remove it: the order-two-multiple matroid can still have low rank, and the resulting (L) may be too large for the desired Fourier estimate. A stronger graded independence notion must retain the lower-layer directions that (	au) forgets.
