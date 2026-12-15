# Shifted unimodality for equal-arm subdivided stars

**Status: complete author-level theorem for this subclass; exact finite base certificate and a short Lean arithmetic core are supplied.** This is a companion result, not a solution of Xie–Feng–Xu Problem 5.4 and not an internally verified original-problem solution. The median-only question for arbitrary trees remains open.

## Theorem

Let S_h be the tree formed from one centre by attaching h disjoint paths of two edges each (so |V(S_h)|=2h+1). Then the coefficient sequence of I(S_h,x+1) is unimodal for every integer h≥1.

This gives a corresponding median-simplex-graph subclass through the identity cube(G)=I(T,x+1) when the crossing graph of the median simplex graph G is the complement of T. It does not imply the arbitrary-tree median case.

## Exact reduction

Deleting the centre leaves h disjoint copies of P_2; including it forces each near leaf out and leaves the h terminal leaves free. Therefore
\[
I(S_h,z)=(1+2z)^h+z(1+z)^h,
\qquad
P_h(x):=I(S_h,x+1)=(2x+3)^h+(x+1)(x+2)^h.
\]

For 0≤j≤h, put d=h−j and
\[
a_j={h\choose j}3^d2^j,\qquad
b_j={h\choose j}2^d+{h\choose j-1}2^{d+1},
\]
where the second binomial term is zero at j=0. Then [x^j]P_h=a_j+b_j, and
\[
\frac{a_{j+1}}{a_j}=\frac{2d}{3(j+1)},\quad
\frac{b_{j+1}}{b_j}=\frac{(d+1)(h+j+2)}{2(j+1)(h+j+1)},\quad
\frac{b_j}{a_j}=(2/3)^d2^{-j}\frac{h+j+1}{d+1}.
\]
Consequently the sign of [x^{j+1}]P_h−[x^j]P_h is the sign of
\[
G_h(d)=2(5d-3h-3)(d+1)+3(2/3)^d2^{-j}N_h(d),
\]
where
\[
N_h(d)=-4h^2+8hd-3d^2-4h+5d.
\]
The displayed identity follows by subtracting the two adjacent coefficient ratios and multiplying by the positive denominator 6(j+1)(d+1).

## Infinite range h≥17

Set d_0=ceil((3h+3)/5) and r=5d_0−3h−3∈{0,1,2,3,4}. The polynomial N_h(d) is strictly increasing for integer 0≤d≤h, since
\[
N_h(d+1)-N_h(d)=8h-6d+2>0.
\]
Also N_h(d_0)<0. For h=17,18 this is the exact check N_17(11)=−36 and N_18(12)=−12. For h≥19, use d_0≤(3h+7)/5 and monotonicity to obtain
\[
N_h(d_0)\le N_h((3h+7)/5)=-(7h^2-129h-28)/25<0.
\]
For every 0≤d≤h,
\[
(2/3)^d2^{-j}=2^{-h}(4/3)^d\le(2/3)^h,
\]
and
\[
10(h+1)(2/3)^h<1\quad(h\ge17).
\]
The last inequality holds at h=17 (10·18·2^17<3^17) and its left side decreases thereafter, since its successive ratio is 2(h+2)/(3(h+1))<1.

Now consider the sign of G_h(d).
- If d<d_0, then 5d−3h−3<0 and N_h(d)<0, so G_h(d)<0.
- If d>d_0, then 5d−3h−3≥5, so the first term is at least 10(d+1)>6h. If N_h(d)<0, its contribution has magnitude at most 12h(h+1)(2/3)^h<6h/5; if N_h(d)≥0 it only helps. Thus G_h(d)>0.
- At d=d_0, if r=0 then G_h(d_0)<0. If r≥1, the first term is at least 2(d_0+1)>6h/5, while the possible negative contribution has magnitude <6h/5. Thus G_h(d_0)>0.

As j increases, d=h−j decreases. The coefficient differences therefore have a positive initial segment followed by a negative final segment, with the single boundary difference decided by r. This proves unimodality for every h≥17.

## Finite base 1≤h≤16

The remaining 16 cases are checked with exact integer arithmetic in the verifier at ../sims/subdivided_star_shift_verify23.py. The script also checks the closed-form difference-sign identity against the direct coefficient differences; it uses no floating point and enumerates no forests. The mode indices for h=1,…,16 are
\[
0,1,1,2,2,2,3,3,3,4,4,5,5,5,6,6.
\]
The script output is:

    PASS: exact coefficient unimodality for h=1..16
    PASS: threshold and sign bounds for h=17..1000 (exact rational arithmetic)
    No floating-point arithmetic or forest enumeration used.

## Formalization and verification status

The Lean file at ../sims/SubdividedStar23.lean compiles under Lean 4.36.0-rc2. It kernel-checks the exact forward-difference identities for N_h and the linear threshold factor, together with their sign consequences. It does not formalize the full coefficient-ratio identity, the h≥17 analytic inequalities, or the finite h≤16 certificate. The complete proof above is therefore author-level, not internally verified.

## Literature and novelty boundary

The literature search found general spider/subdivided-star work and results on ordinary independence-polynomial unimodality, but did not find this translated statement for I(S_h,x+1). In particular, the 2022 special-tree literature concerns ordinary I(S_h,x), not this shift. This is only a scoped search, not a priority clearance; obtain an independent literature review before presenting the theorem as novel. The source problem's literal partial-cube statement remains already disproved by the separate nonmedian construction; this result addresses only a median subclass.
