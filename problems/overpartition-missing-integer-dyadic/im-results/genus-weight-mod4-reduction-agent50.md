# Exact genus-weight reduction of the inert 3/5 strip

Status: **proved reduction; the target cancellation remains open**.

This note rewrites the unresolved quantity
[
C(a)=sum_{j=0}^{3}left(2G(3^{a+2j+1})+G(5cdot3^{a+2j+1})ight)pmod4
]
as a count of discriminants with at most three distinct prime factors. It is a reformulation of the established genus-weight identity, not a proof that (C(a)) vanishes or is nonzero infinitely often.

## Definitions

For odd (t>1), let
[
N_r(t)=#{m: h_m=t, omega(m)=r},
]
where (mequiv7pmod8), (h_m) is the order of the prime ideal above (2) in the proper class group of discriminant (-m), and (omega(m)) is the number of distinct prime factors of (m). Let (G(t)) be the exact-order Möbius transform of (H(t)=(S_{t+2}-2)/4), in the notation of the A27/A142 reductions.

## Genus-weight identity

For every odd (t>1),
[
2G(t)=sum_{h_m=t}2^{omega(m)-1}.
	ag{1}
]
A direct norm-row derivation is available. For fixed odd (u), put (N=2^{t+2}-u^2equiv7pmod8). Norm rows are exactly (N=m v^2), with (v^2mid N). For a prime power (p^eVert N), sum (2^{omega(m)}) over the possible exponent (j=v_p(v)), (0le jlelfloor e/2floor):
- if (e=2s+1), (p) remains in (m) for all (s+1) choices, contributing (2(s+1)=e+1);
- if (e=2s), it remains for (s) choices and disappears for one, contributing (2s+1=e+1).

Multiplication over (p) gives
[
sum_{v^2mid N}2^{omega(N/v^2)}=d(N).
]
Summing over odd (u) recovers the cumulative genus-weight identity from the divisor sum (S_{t+2}); Möbius inversion removes the unique (h_m=1) base term and yields (1).

## Modulo-four consequence

Write (N_r=N_r(t)). Since (1) gives
[
G(t)=rac{N_1}{2}+N_2+2N_3+4N_4+8N_5+cdots,
]
and the exact 3/5 sector-parity theorem gives (N_1(t)equiv0pmod2) for every odd (t>1), this is an integer identity and
[
oxed{G(t)equiv rac{N_1(t)}2+N_2(t)+2N_3(t)pmod4.}
	ag{2}
]
For squarefree (t), the two sectors with (e_3e_5=-1) each have odd prime-power count and the other two have even count, so their total is even. For nonsquarefree (t), all four sector counts are even. This verifies the required parity of (N_1(t)).

Let (n_j=a+2j+1). Applying (2) to the eight orders in the strip gives the exact reduction
[
oxed{egin{aligned}
C(a)equivsum_{j=0}^{3}igg(&N_1(3^{n_j})+2N_2(3^{n_j})\
&+rac{N_1(5cdot3^{n_j})}{2}
+N_2(5cdot3^{n_j})
+2N_3(5cdot3^{n_j})igg)pmod4.
end{aligned}}
	ag{3}
]
The pure-ray (2N_3) term vanishes after multiplication by (2), and all (omegage4) terms vanish modulo (4).

## What this does and does not resolve

Equation (3) removes the odd quotient sizes (K_m), individual Liouville signs, and higher-support fields from the *final* expression. The exact unresolved data are:
- (N_1(3^n)pmod4) and (N_2(3^n)pmod2);
- (N_1(5cdot3^n)pmod8), (N_2(5cdot3^n)pmod4), and (N_3(5cdot3^n)pmod2).

The A49 prime-boundary and A139 composite reductions are alternative ways to compute these low-(omega) counts. No eventual cancellation or unbounded noncancellation follows from (3) alone. In particular, this note does not promote finite residue data to an infinite result.

## Next mathematical step

Find an exact count or pairing for the five low-support residues in (3), preferably directly from the norm rows (u^2+m v^2=2^{t+2}), or prove an infinite family where their displayed combination is (2pmod4). Avoid repeating finite tables.
