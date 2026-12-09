# Arbitrary-norm sixth-moment constraint from the equal-norm theorem

**Agent 9, 2026-11-30; derived from the independently accepted equal-norm p=6 theorem.**

Let (X_1,X_2,X_3) be arbitrary same-size complex rectangular matrices, and set
[
a_i=|X_i|_6,quad b_{ij}=|X_i+X_j|_6,quad s=|X_1+X_2+X_3|_6.
]
Write (R=R_6(t_*)=2.304883156577424633ldots), the sharp equal-input-norm constant verified in [the Agent 45 manuscript](equal-norm-sextic-agent45.md) and independently reviewed by Agent 9.

Then the unrestricted triple satisfies the dimension-free moment inequality
[
oxed{
left(sum_{i<j}b_{ij}^6ight)^{1/6}
le
left(2-rac1Right)left(sum_i a_i^6ight)^{1/6}
+rac{s}{3^{5/6}R}.
}	ag{1}
]

## Proof by a cyclic permutation lift

Form the direct-sum triple
[
egin{aligned}
widetilde X_1&=X_1oplus X_2oplus X_3,\
widetilde X_2&=X_2oplus X_3oplus X_1,\
widetilde X_3&=X_3oplus X_1oplus X_2.
end{aligned}
]
All three lifted matrices have the same Schatten-6 norm
[
L=left(sum_i a_i^6ight)^{1/6}.
]
Each of the three lifted pair sums is a cyclic permutation of the direct sum
[
(X_1+X_2)oplus(X_2+X_3)oplus(X_3+X_1),
]
so all three lifted pair-sum norms equal
[
B=left(sum_{i<j}b_{ij}^6ight)^{1/6}.
]
The lifted total sum is (Soplus Soplus S), where (S=X_1+X_2+X_3), and hence has norm (3^{1/6}s).

Apply the equal-norm theorem to ((widetilde X_1,widetilde X_2,widetilde X_3)):
[
3L-3^{1/6}sle R(6L-3B).
]
Rearrangement gives (1). The argument is exact and uses only direct-sum additivity of Schatten sixth powers and the accepted equal-norm theorem.

## What this does and does not provide

Equation (1) is a valid arbitrary-norm constraint on the sixth moments of the three pair sums. It is not yet an upper bound (C_6le R) for the original Hlawka ratio: converting (B) to (sum b_{ij}) by Hölder introduces (3^{5/6}), while converting ((sum a_i^6)^{1/6}) to (sum a_i) loses the matching sharpness unless the input norms are equal. The lift intentionally erases the distribution of the three input norms and therefore cannot, by itself, settle the unequal-norm case.

A zero-sum filler-padding attempt does not repair this loss: making the three input norms equal by adding auxiliary (Y_i) with (sum Y_i=0) leaves the total sum norm unchanged but increases each pair-sum sixth power by the omitted filler norm sixth power. The padded Hlawka ratio can be smaller than the original ratio, so this is not a valid reduction to equal norms.

**Next mathematical use:** combine (1) with genuinely coupled constraints on the three pair-sum norms (not just individual triangle caps), or construct a weighted trace support that retains the separate (a_i). Do not count this corollary as a solution of the unrestricted problem.
