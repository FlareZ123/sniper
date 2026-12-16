# Cut-set weights and permutation descents

This is an exact structural connection for the ordered-partition Hall problem. It gives a possible route through stability/negative-dependence theory, but the simplest global stability claim is false.

## Exact zeta-transform identity

A composition (mathbf{s}=(s_1,ldots,s_j)) corresponds to its cut set
[
S={s_1,s_1+s_2,ldots,s_1+cdots+s_{j-1}}subseteq[n-1].
]
Its orbit size is
[
W(S)=rac{n!}{s_1!cdots s_j!}.
]
This is exactly the number of permutations (piin S_n) whose descent set is contained in (S): the permutation must be increasing on each interval between consecutive cuts, and the elements assigned to the intervals can be chosen in (n!/prod s_i!) ways.

Let
[
D_n(z_1,ldots,z_{n-1})
=sum_{piin S_n}prod_{iinoperatorname{Des}(pi)}z_i
]
be the descent-set generating polynomial, and let
[
P_n(z)=sum_{Ssubseteq[n-1]}W(S)prod_{iin S}z_i.
]
Möbius/zeta summation over (Ssupseteqoperatorname{Des}(pi)) gives the exact identity
[
P_n(z)=prod_{i=1}^{n-1}(1+z_i),
D_n!left(rac{z_1}{1+z_1},ldots,rac{z_{n-1}}{1+z_{n-1}}ight).
]
The homogeneous degree-(k) part of (P_n) is the orbit-weight polynomial for compositions with (k+1) blocks.

## A tempting but invalid global stability shortcut

If (D_n) were real stable, the Möbius identity would make (P_n) real stable. A strongly Rayleigh measure obtained from such a polynomial would have a stochastic-covering coupling between adjacent cardinalities, which would lift to a coupling of ordered partitions: when a cut is inserted into a gap of size (s) at offset (a), choose uniformly among the (inom{s}{a}) labelled subsets.

However, the full descent-set polynomial is already not real stable at (n=5). Direct inclusion-exclusion from
[
W(S)=5!/prod	ext{gap}(S)!
]
gives
[
egin{aligned}
D_5={}&1+4x_1+9x_2+9x_3+4x_4\
&+6x_1x_2+16x_1x_3+11x_1x_4+11x_2x_3+16x_2x_4+6x_3x_4\
&+4x_1x_2x_3+9x_1x_2x_4+9x_1x_3x_4+4x_2x_3x_4+x_1x_2x_3x_4.
end{aligned}
]
Writing (y=x_3), (z=x_4), its Rayleigh difference
[
Delta_{12}=(partial_1D_5)(partial_2D_5)-D_5,partial_{12}D_5
]
is
[
30+130y+140y^2+(130+340y+130y^2)z+(140+130y+30y^2)z^2.
]
At (y=-11/5), the coefficient of (z^2) is (-4/5), so (Delta_{12}<0) for sufficiently large positive (z). Thus (D_5), and hence (P_5), is not real stable. Do not invoke the full strongly-Rayleigh theorem without a different polynomial or a restricted-rank argument.

## Remaining stability question

The failure of the full polynomial does not rule out stability of an individual rank polynomial
[
P_{n,k}(z)=sum_{|S|=k}W(S)z^S
]
or, more directly, of an adjacent two-rank truncation
[
Q_{n,k}(z)=P_{n,k}(z)+P_{n,k+1}(z).
]
If (Q_{n,k}) is real stable, its associated strongly-Rayleigh measure is supported on two adjacent cardinalities. The stochastic-covering property would then give a coupling (S_ksubset S_{k+1}) with the required weighted marginals. Lifting by a uniform choice of the labelled subset in the split block would yield the ordered-partition Hall matching.

This is only a sufficient-condition program. It remains to determine whether the rank polynomials or adjacent truncations are stable, Lorentzian, or satisfy another coupling theorem. A proof must check the precise hypotheses of the relevant dependence theorem; full-polynomial stability is disproved above.
