# Deuring excess reduction for the inert 3/5 rank-sum strip (Agent 133)

**Status:** exact all-field reduction; eventual cancellation remains open.

For each odd order discriminant (-m), (m\equiv7\pmod8), let (C_m) be its proper invertible ideal class group, (c_m) the class above (2), (h_m=\operatorname{ord}(c_m)), and (omega(m)) the number of distinct prime factors of (m).

Use A27's normalization
[
H(t)=(S_{t+2}-2)/4,qquad G(t)=\sum_{d\mid t}\mu(t/d)H(d).
]
A142's all-order genus identity gives (S_{t+2}=\sum_{h_m\mid t}2^{\omega(m)}). Möbius inversion therefore gives, for every (t>1),
[
4G(t)=\sum_{h_m=t}2^{\omega(m)}.\tag{1}
]
This sum includes every order discriminant, including nonfundamental orders.

Deuring's exact class-number identity is
[
I(t):=\sum_{h_m=t}|C_m|=\sum_{d\mid t}\mu(t/d)2^d.\tag{2}
]
For odd (t), the subgroup \(\langle c_m\rangle\) has odd order, so quotienting by it leaves the 2-primary subgroup unchanged. Put (Q_m=C_m/\langle c_m\rangle). Genus theory gives
[
|Q_m[2]|=|C_m[2]|=2^{\omega(m)-1}.
]
The doubling homomorphism on (Q_m) has kernel (Q_m[2]), hence
[
K_m:=|2Q_m|=|Q_m|/|Q_m[2]|
=|C_m|/(t\,2^{\omega(m)-1})
\]
is a positive integer. No assumption that (K_m) is odd is made.

Substitution into (1) and (2) yields the exact integer identity
[
\frac{I(t)}t=\sum_{h_m=t}2^{\omega(m)-1}K_m,
\qquad
2G(t)=\sum_{h_m=t}2^{\omega(m)-1},
]
and therefore
[
\boxed{2G(t)=I(t)/t-E(t)},\qquad
E(t)=\sum_{h_m=t}2^{\omega(m)-1}(K_m-1).\tag{3}
]
This is an all-field identity, not a principal-(D=7) approximation.

For (b\ge1), the Möbius sum (2) has two nonzero terms on (t=3^b), and four on (t=5\cdot3^b):
[
I(3^b)=2^{3^b}-2^{3^{b-1}}
=2^{3^{b-1}}(2^{2\cdot3^{b-1}}-1),
]
[
\begin{aligned}
I(5\cdot3^b)
={}&2^{5\cdot3^b}-2^{5\cdot3^{b-1}}
-2^{3^b}+2^{3^{b-1}}\\
={}&2^{3^{b-1}}(2^{14\cdot3^{b-1}}-2^{4\cdot3^{b-1}}
-2^{2\cdot3^{b-1}}+1).
\end{aligned}
]
Both bracketed factors are odd, so
[
v_2(I(3^b))=v_2(I(5\cdot3^b))=3^{b-1}.
]
For (b\ge2), both (I(t)/t\equiv0\pmod8), since (t) is odd. With (T_b=2G(3^b)+G(5\cdot3^b)), (3) gives
[
\boxed{2T_b\equiv-2E(3^b)-E(5\cdot3^b)\pmod8.}\tag{4}
]
Consequently, for every (a\ge1), the assigned four-term window (C(a)=\sum_{j=0}^3T_{a+2j+1}) obeys
[
2C(a)\equiv-
\sum_{j=0}^3\bigl(2E(3^{a+2j+1})+
E(5\cdot3^{a+2j+1})\bigr)\pmod8.
\tag{5}
]
Thus (C(a)\equiv0\pmod4) is equivalent to vanishing of the excess sum in (5) modulo (8).

Only genus ranks \(\omega(m)\le3\) can contribute to (E(t)\pmod8):
[
E(t)\equiv
\sum_{h_m=t,\,\omega=1}(K_m-1)
+2\sum_{h_m=t,\,\omega=2}(K_m-1)
+4\sum_{h_m=t,\,\omega=3}(K_m-1)\pmod8.
]
In (4), the (3^b) term is doubled, so only \(\omega\le2\) matters there; the (5\cdot3^b) term requires \(\omega\le3\). For \(\omega=1), (Q_m) has odd order and (K_m=|Q_m|); higher ranks require the finer sizes of their doubling subgroups.

**Remaining obligation.** Control the exact-order sums of (K_m=|2Q_m|) on the two rays. The present reduction preserves all fields and conductors, but does not prove eventual cancellation or exhibit an unbounded noncancellation family. A plausible next route is the ring-class-number formula combined with the 2-primary structure of (Q_m).

**Formal checks.** [`ClassGroupExcess133.lean`](../sims/ClassGroupExcess133.lean) kernel-checks the finite-sum excess decomposition, the mod-8 strip bookkeeping, and divisibility by (8) of both Deuring ray expressions for every (b\ge2). It does not formalize the class-group/genus or Deuring input theorems. [`verify_class_group_excess133.py`](../sims/verify_class_group_excess133.py) compares the Möbius sums with their closed forms for (2\le b\le8), checks exact 2-adic valuations, and exercises the scalar decomposition. This finite diagnostic is not evidence for the infinite cancellation. Strict local Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true` passed; Python passed 14 ray checks through (b=8).

This is a derived partial theorem from A27/A142, not a completed or internally verified solution of Question 1 at (k=5).
