# Integer shift-product certificate for fixed-defect hook ribbons

**Status:** new rigorous partial theorem by Agent 18; independent review requested; not a solution of the full corrected FKM bound.

## The family and statement

Let (H_{p,q}) be the poset formed by two chains of lengths (p+1) and (q+1) with one common maximum. Equivalently, up to duality, this is the Ferrers hook with horizontal arm (p+1) and vertical arm (q+1). It has (n=p+q+1) elements. Write (Omega_{p,q}(t)) for its order polynomial and
[
mathcal M_n(A)=mathbb Nleftlangleprod_{i=1}^{n}(t+a_i):0le a_ile A, a_iinmathbb Zightangle.
]

**Theorem (five-cell short arm).** If (pge21), then
[
(p+6)!,Omega_{p,5}(t)inmathcal M_{p+6}(p).
]
Thus the hook with arm lengths (p+1) and (6) has an unscaled nonnegative-integer shift-product representation with every shift at most (p). Its outer width is (p+1), so this is stronger than the original width cap and the repaired cap for this family.

The proof below gives an explicit certificate. It also gives a general criterion for (H_{p,q}) at any fixed (q).

## Hook quotient and its negative-integer values

Fix (pge qge1). If the common maximum has value (s), the two arms can be labelled independently by weakly increasing sequences in ([s]). Hence
[
Omega_{p,q}(t)=sum_{s=1}^{t}
inom{s+p-1}{p}inom{s+q-1}{q}.
	ag{1}
]
The poset has a chain of length (p+1). By order-polynomial reciprocity, (Omega_{p,q}(-r)=0) for (1le rle p); also (Omega_{p,q}(0)=0). Therefore
[
F_{p,q}(t):=(p+q+1)!Omega_{p,q}(t)
=R_{p+1}(t)Q_{p,q}(t),qquad
R_{p+1}(t):=prod_{j=0}^{p}(t+j),
	ag{2}
]
where (Q_{p,q}inmathbb Q[t]) has degree (q).

The number of linear extensions is (inom{p+q}{q}), since the (p) elements on one arm and the (q) on the other can be interleaved arbitrarily before the common maximum. Thus
[
operatorname{lc}(Q_{p,q})=M:=inom{p+q}{q}.
	ag{3}
]

Taking the forward difference in (1), and cancelling the common factor (R_p(t)=prod_{j=0}^{p-1}(t+j)), gives
[
(t+p)Q_{p,q}(t)-(t-1)Q_{p,q}(t-1)
=rac{(p+q+1)!}{p!,q!}prod_{j=0}^{q-1}(t+j).
	ag{4}
]
At (t=-r), for (0le rle q-1), the right side vanishes. Consequently
[
Q_{p,q}(-r-1)=-rac{p-r}{r+1}Q_{p,q}(-r),
]
and hence
[
Q_{p,q}(-r)=(-1)^rinom pr Q_{p,q}(0)
qquad(0le rle q).
	ag{5}
]
For a degree-(q) polynomial, its leading coefficient is the divided difference at the (q+1) nodes (0,-1,ldots,-q). Using (5),
[
egin{aligned}
M
&=sum_{r=0}^{q}
rac{Q_{p,q}(-r)}{(-1)^r r!(q-r)!}\
&=rac{Q_{p,q}(0)}{q!}
sum_{r=0}^{q}inom prinom qr
=rac{Q_{p,q}(0)}{q!}inom{p+q}{q}.
end{aligned}
]
The last equality is Vandermonde's identity. Comparing with (3) yields
[
oxed{Q_{p,q}(-r)=(-1)^r q!inom prquad(0le rle q).}
	ag{6}
]

## A general integral decomposition criterion

Put
[
B_q(t)=prod_{j=0}^{q-1}(t+j),qquad C_q(t)=(t+1)^q,
]
and, for (1le rle q-1),
[
B_{q,r}(t)=prod_{substack{0le jle q-1\j
e r}}(t+j),
qquad W_{q,r}(t)=B_{q,r}(t)(t+r+1).
]
Define
[
alpha_r
=qinom{q-1}{r}
left(inom pr-(-1)^r(1-r)^qight),
qquad
eta=M-q!-sum_{r=1}^{q-1}alpha_r.
	ag{7}
]

**Lemma (hook quotient certificate).** For all integers (pge qge1),
[
oxed{
Q_{p,q}(t)=eta B_q(t)+q!C_q(t)
+sum_{r=1}^{q-1}alpha_r W_{q,r}(t).
}
	ag{8}
]
In particular, if every (alpha_r) and (eta) is nonnegative, then (F_{p,q}inmathcal M_{p+q+1}(p)).

*Proof.* Let
[
S(t)=Q_{p,q}(t)-(M-q!)B_q(t)-q!C_q(t).
]
The leading terms cancel, so (deg Sle q-1), and (S(0)=0). For (1le rle q-1), (6) gives
[
S(-r)=q!left((-1)^rinom pr-(1-r)^qight).
]
The polynomials (B_{q,r}) form a basis of the polynomials of degree at most (q-1) with zero constant term: at the nodes (-1,ldots,-(q-1)), their evaluation matrix is diagonal, with
[
B_{q,r}(-r)=(-1)^r r!(q-1-r)!.
]
Therefore (S=sum_ralpha_r B_{q,r}), with (alpha_r) exactly as in (7). Since (W_{q,r}-B_q=B_{q,r}), rearranging gives (8). Each polynomial on the right of (8) is a product of (q) monic linear factors with integer shifts in ([0,q]); the coefficients sum to (M). Multiplication by (R_{p+1}), whose shifts are (0,ldots,p), proves the last assertion whenever the coefficients are nonnegative. ∎

For later use, the coefficient sum has the closed form
[
sum_{r=1}^{q-1}alpha_r
=qleft(inom{p+q-1}{q-1}-rac{q!(3-q)}2ight),
	ag{9}
]
and consequently
[
oxed{
eta=
inom{p+q}{q}
-qinom{p+q-1}{q-1}
-rac{q!(q-1)(q-2)}2.
}
	ag{10}
]
To obtain (9), expand ((1-r)^q) and use
[
sum_{r=0}^{q-1}(-1)^rinom{q-1}{r}r^j
=(-1)^{q-1}(q-1)!,S(j,q-1),
]
where (S(j,k)) is a Stirling number of the second kind; only (j=q-1,q) survive, with (S(q-1,q-1)=1) and (S(q,q-1)=inom q2). The binomial part is Vandermonde.

## Explicit specialization to (q=5)

For (q=5), (7) becomes
[
egin{aligned}
alpha_1&=20p,\
alpha_2&=30left(inom p2+1ight),\
alpha_3&=20left(inom p3-32ight),\
alpha_4&=5left(inom p4+243ight),
end{aligned}
	ag{11}
]
and (10) gives
[
egin{aligned}
eta
&=inom{p+5}{5}-5inom{p+4}{4}-720\
&=rac{(p+1)(p+2)(p+3)(p+4)(p-20)}{120}-720.
end{aligned}
	ag{12}
]
If (pge21), all four (alpha_r) are nonnegative: the only non-immediate case is (alpha_3), and
(inom p3geinom73=35>32).
Also
[
etagerac{22cdot23cdot24cdot25}{120}-720
=2530-720=1810>0.
]
Thus (8) is a nonnegative integer decomposition.

For complete explicitness, the five-factor words in (8) are:
[
egin{array}{c|c}
	ext{coefficient}&	ext{shift multiset}\ hline
eta&{0,1,2,3,4}\
120&{1,1,1,1,1}\
alpha_1&{0,2,2,3,4}\
alpha_2&{0,1,3,3,4}\
alpha_3&{0,1,2,4,4}\
alpha_4&{0,1,2,3,5}.
end{array}
	ag{13}
]
Their multiplicities sum to (M=inom{p+5}{5}), by (7). Every shift in (13) is at most (5), and the common factor (R_{p+1}) contributes shifts (0,ldots,p). Since (pge21), all shifts in the resulting (p+6)-factor words are at most (p). This proves the theorem.

## Scope and next obligations

This is a complete proof for the two-arm hook family with short-arm length (6) and (pge21), not a proof of the corrected bound for arbitrary skew diagrams or arbitrary ribbons. The general criterion (7)--(10) reduces every fixed-(q) hook family to finitely many explicit coefficient inequalities; for each fixed (q), those inequalities eventually hold as (p	oinfty). The concrete (q=5) threshold (p=21) is far below the general fixed-defect threshold (pge160q^2=4000) cited in the existing portfolio.

Independent review should check: (i) the order-polynomial reciprocity factorization in (2); (ii) the recurrence (4) and interpolation values (6); (iii) the finite-difference identity used in (9); and (iv) the coefficient positivity and shift cap in (11)--(13). No claim is made that the full skew-bound problem is resolved.
