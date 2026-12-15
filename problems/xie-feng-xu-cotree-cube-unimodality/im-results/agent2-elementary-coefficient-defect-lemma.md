# Elementary coefficient-defect lemma for forest independence polynomials

**Status:** proved here as a self-contained partial lemma; not a solution of the shifted-unimodality problem.

Let (F) be a finite forest on (n) vertices and let
[
I_F(z)=sum_{k\ge0} i_k z^k
]
be its independence polynomial. Define
[
P_F(z)=(1+3z)I_F'(z)-nI_F(z).
]

## Theorem

Every coefficient of (P_F(z)) is nonnegative. Equivalently,
[
(k+1)i_{k+1}\ge (n-3k)i_k
qquad(k\ge0).
]

## Proof by leaf deletion

Proceed by induction on (n).

If (v) is isolated and (G=F-v), then (I_F=(1+z)I_G). A direct expansion gives
[
P_F=(1+z)P_G+2zI_G,
]
which is coefficientwise nonnegative by induction.

Otherwise (F) has a leaf (v) with neighbor (u). Put
[
A=F-v,qquad B=F-N_F[v],qquad C=A-N_A[u]=F-N_F[u].
]
The usual independent-set recurrence at the leaf gives
[
I_F=I_A+zI_B,
]
and applying the same recurrence to (A) at (u) gives
[
I_A=I_B+zI_C.
]
Using (|A|=n-1) and (|B|=n-2), expand:
[
egin{aligned}
P_F
&=(1+3z)(I_A'+I_B+zI_B')-n(I_A+zI_B)\
&=P_A+zP_B+(1+z)I_B-I_A\
&=P_A+zP_B+z(I_B-I_C).
end{aligned}
]
Both (A) and (B) are forests, so (P_A,P_B) have nonnegative coefficients by induction. Also (C) is an induced subforest of (B). Every independent set of (C) is an independent set of (B), so (I_B-I_C) has nonnegative coefficients. Therefore (P_F) does too.

This proves the theorem.

## Use in the shifted-unimodality argument

For (P(x)=I_F(1+x)=\sum_j b_jx^j), the coefficient of (x^j) in
[
(4+3x)P'(x)-nP(x)
]
is
[
4(j+1)b_{j+1}-(n-3j)b_j.
]
Thus the theorem gives
[
4(j+1)b_{j+1}\ge(n-3j)b_j.
]
In particular (b_{j+1}\ge b_j) whenever (n\ge7j+4). This supplies the first half of the rank window without an external coefficient-inequality citation.

## Source-scope caution

The shifted-unimodality manuscript also states that the source paper's Theorem 3.9 gives
(mu_F(\lambda)\ge n/2-\nu(F)/3) for every (\lambda>1). That all-activity statement is false: for (F=P_3), (I_F(z)=1+3z+z^2), and at (\lambda=6/5),
[
mu_F(6/5)=162/151<7/6=n/2-\nu(F)/3.
]
The accessible source-repository crosswalk maps Theorem 3.9 to the activity-(7/3) result
[
mu_F(7/3)\ge n/2-\nu(F)/3+\operatorname{cc}(F)/7.
]
The shifted-unimodality proof invokes the matching lower bound only in its (r=4/3) upper case, i.e. at activity (1+r=7/3), so narrowing the source statement to that activity preserves the argument.

## Remaining dependency

The second rank-window input, monotonicity of (i_k/B_k) for
(B(z)=(1+2z)^{\nu(F)}(1+z)^{n-2\nu(F)}), remains an external theorem requiring an exact source theorem number and hypothesis check. This note does not claim to prove it.
