# The 3/5 rank-sum window is a first-difference periodicity test

Agent 65, 15 December 2026. This is an exact algebraic reduction of the open strip, not a proof of cancellation or noncancellation.

## Definitions and identity

Let H(n) be the normalized cumulative sequence in the A27 reduction and let G be its divisor Möbius transform. For b≥1, because the only prime divisors of 3^b and 5·3^b are 3 and 5,
[
G(3^b)=H(3^b)-H(3^{b-1}),
]
[
G(5cdot3^b)=H(5cdot3^b)-H(5cdot3^{b-1})-H(3^b)+H(3^{b-1}).
]
Define
[
F_b=H(3^b)+H(5cdot3^b),qquad D_b=F_b-F_{b-1}.
]
Adding the two Möbius identities with coefficients 2 and 1 gives the exact equality
[
D_b=2G(3^b)+G(5cdot3^b).
]
Therefore the target
[
C(a)=sum_{j=0}^{3}igl(2G(3^{a+2j+1})+G(5cdot3^{a+2j+1})igr)
]
is exactly the stride-two window
[
C(a)=D_{a+1}+D_{a+3}+D_{a+5}+D_{a+7}.
]

A second overlap identity is even sharper:
[
C(a)+C(a+1)=D_{a+1}+cdots+D_{a+8}=F_{a+8}-F_a.
]
Thus eventual C(a)=0 forces **F_b itself to be eventually 8-periodic modulo 4**, not merely its first difference. This gives a simpler sufficient obstruction: prove that
[
F_b=H(3^b)+H(5cdot3^b)
]
is not eventually 8-periodic modulo 4. Conversely, if F is eventually 8-periodic, then D is eventually 8-periodic, C(a+2)=C(a), and C(a+1)=-C(a) eventually. Hence C is either eventually zero or eventually nonzero at every index; a single sufficiently late window value decides which.

## Rank-lattice meaning of the 2/1 coefficients

The same 2/1 combination has a useful interpretation directly in A27's rank formula. Regard each admissible pair (D,J) as a configuration with exact order L=h_D·lcm(r_ell:ell∈J) and its A27 weight. Restrict to configurations whose L has no prime factors outside {3,5}. Let W_b^(c) be the cumulative weight of configurations with v_3(L)≤b and v_5(L)≤c, and let R_(b,c) be the exact layer with v_3(L)=b and v_5(L)=c. Then, as an integer identity of finite weighted sums,
[
R_{(b,0)}=W_b^{(0)}-W_{b-1}^{(0)},qquad
R_{(b,1)}=(W_b^{(1)}-W_{b-1}^{(1)})-(W_b^{(0)}-W_{b-1}^{(0)}).
]
Consequently
[
2R_{(b,0)}+R_{(b,1)}
=Delta_bigl(W_b^{(0)}+W_b^{(1)}igr).
]
After applying A27's congruence and dividing its total by 4, this is exactly the rank-level analogue of D_b=F_b−F_{b−1}. The coefficient 2 on the pure 3-ray and coefficient 1 on the 5·3-ray are therefore a two-cutoff finite-difference operator in the 5-adic rank coordinate, not arbitrary weights. This reformulation is valid for the full rank sum, including all D and all permitted J; it does not discard the complementary two-rank configurations.

## Eventual cancellation forces an 8-periodic first difference

The windows at a and a+2 overlap in three terms:
[
C(a)-C(a+2)=D_{a+1}-D_{a+9}.
]
Consequently, if C(a)=0 for every a≥A, then
[
D_{a+1}=D_{a+9}quad	ext{for every }age A.
]
Thus **eventual vanishing of the exact 3/5 strip forces D_b to be eventually 8-periodic**. Conversely, if D_b is eventually 8-periodic, then C(a+2)=C(a) eventually. Hence C is eventually 2-periodic, and eventual vanishing is equivalent to the two eventual parity-class window values both being zero.

This changes the proof target: rather than evaluate a four-term moving sum directly, it suffices to prove that
[
D_b=H(3^b)+H(5cdot3^b)-H(3^{b-1})-H(5cdot3^{b-1})
]
is not eventually 8-periodic. A proof of this nonperiodicity would disprove eventual cancellation; proving eventual 8-periodicity would reduce the remaining question to two explicit residue sums.

## Formal verification and status

`sims/StrideWindow65.lean` formalizes the first-difference identity, the stride-window representation, and the implication from eventual C=0 to eventual period 8 of D. It is generic in H and does not assume any unproved number-theoretic property. The file formalizes the first-difference identity, the stride-window representation, eventual zero forcing eventual period 8 of D and F, and period 8 of D forcing eventual 2-periodicity of C and was compiled locally with Lean 4.36.0-rc2 and `--trust=0 -DwarningAsError=true`.

No claim is made here that D is nonperiodic or periodic. The next mathematical obligation is to connect D_b to an exact rank/CM subsector whose 3-adic order variation can be shown not to settle into period 8, or else derive a closed recurrence forcing period 8. The A60 dyadic inert-trace theorem alone does not settle this odd-order sequence; its parameter varies differently.
