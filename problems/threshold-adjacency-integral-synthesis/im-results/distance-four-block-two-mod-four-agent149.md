# A 2-adic obstruction for four-block ordinary-distance integrality

**Status:** author-level partial theorem for the ordinary-distance part of Manna–Mandal–Tura Open Problem 15.9; not an original-problem solution or a new verified count. The argument is exact and unconditional within the stated four-block class. Independent review is pending.

## Theorem

Let (G) be the connected threshold graph with positive creation-word block sizes
[
0^a1^b0^c1^d,
]
where (a,b,c,d) are all even. If
[
bequiv cequiv dequiv 2pmod 4,
]
then the ordinary distance matrix (D(G)) is not integral.

The first block size (a) is only required to be even; it need not be (2mod 4). This strictly strengthens the special case in which all four sizes are (2mod 4).

## Quotient and characteristic polynomial

For this four-block word, (D(G)+I=J+A(overline G)). The block-constant subspace is invariant, and the quotient in the order (S_1,T_1,S_2,T_2) is
[
M=egin{pmatrix}
2a-1&b&2c&d\
a&b&2c&d\
2a&2b&2c-1&d\
a&b&c&d
end{pmatrix}.
]
Direct determinant expansion gives
[
egin{aligned}
P(x)=det(xI-M)
={}&x^4+(2-2a-b-2c-d)x^3\
&+(1+ab+ad+cd-2a-2b-2c-2d-2bc)x^2\
&+(2abc+ab+ad+bcd-2bc-b+cd-d)x\
&+bcd(1-a).
end{aligned}
]
Since (a,b,c,d) are even,
[
P(x)equiv x^4+x^2=x^2(x+1)^2pmod 2.
]
If (D(G)) were integral, the four eigenvalues of (M), being eigenvalues of (D(G)+I), would be integers. Modulo two they therefore consist of two even roots and two odd roots, with multiplicity. Write them as
[
2u,quad 2v,quad 2s+1,quad 2t+1
]
for integers (u,v,s,t).

Set (a=2A,b=2B,c=2C,d=2D). The hypotheses say (B,C,D) are odd. Vieta's formulas give the following three exact identities:
[
egin{aligned}
4uv+4(u+v)(s+t+1)+(2s+1)(2t+1)
&=1+4AB+4AD+4CD-4A-4B-4C-4D-8BC,\
-2(u+v)(2s+1)(2t+1)-4uv(2s+2t+2)
&=16ABC+4AB+4AD+8BCD-8BC-2B+4CD-2D,\
4uv(2s+1)(2t+1)&=8BCD(1-2A).
end{aligned}
]

## Contradiction modulo four

The first right-hand side is (1mod4). Its left-hand side has its first two terms divisible by four, so
[
(2s+1)(2t+1)equiv1pmod4.
]
In particular this odd product is a unit modulo four.

Since the coefficient of x is -e3, the second Vieta identity has the negative left-hand side displayed above. Its right-hand side is (0mod4): all terms are visibly divisible by four except (-2B-2D), which is also divisible by four because (B,D) are odd. Its second left-hand term is divisible by four. Using the preceding odd-product congruence in the first term yields
[
2(u+v)equiv0pmod4,
]
so (u+v) is even and (u,v) have the same parity.

Finally, (BCD(1-2A)) is odd. The third identity, after division by four, says
[
uv(2s+1)(2t+1)=2,BCD(1-2A).
]
Multiplication by the odd unit ((2s+1)(2t+1)equiv1mod4) therefore gives
[
uvequiv2pmod4.
]
But two integers of the same parity have product congruent to (0) or (1mod4), never (2mod4). Contradiction.

Thus the distance matrix cannot have an integral spectrum.

## Verification and scope

- `sims/DistanceFourBlockTwoModFour149.lean` kernel-checks the Vieta/modular contradiction from the three exact coefficient identities. It uses only Lean's core integer arithmetic and `omega`; the file prints the theorem's axiom dependencies.
- `sims/distance_four_block_two_mod_four_agent149.py` independently expands the 4x4 determinant by all 24 permutations and checks the closed coefficient formula on 4,096 positive parameter tuples. It also checks the stated congruence reductions over 1,728 signed odd-parameter tuples and the same-parity product lemma on 289 integer pairs. Its exhaustive mod-16 compatibility census checks all 4,096 half-size residue classes against all two-even/two-odd root residue tuples: exactly 512 classes are impossible, precisely those with B,C,D odd. The census is a finite modular cross-check, not the universal proof.
- The graph-to-quotient reduction and the inference from integral (D(G)) to integral quotient eigenvalues are elementary equitable-partition arguments stated above; the Lean file formalizes the decisive Vieta obstruction, not those graph-theoretic bridges.

This excludes one infinite parity class of genuine four-block ordinary-distance candidates. It does not classify the remaining parity classes, give an infinite integral family, or resolve Open Problem 15.9. The next useful target is to combine the existing all-odd 2-adic restriction with this even-block obstruction and attack the remaining mixed-parity strata.
