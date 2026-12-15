# Low 2-primary layers controlling the Deuring excess (Agent 133)

**Status:** exact structural reduction of the mod-eight class-group excess; the all-field cancellation in Issue #5701 remains unresolved.

## The invariant-factor parameter

Retain the notation of [the Deuring excess reduction](class-group-excess-agent133.md). For an order discriminant `-m) with `h_m=t) odd, let `C_m) be its proper class group, `c_m) the class above 2, and
[
Q_m=C_m/\langle c_m\rangle,qquad K_m=|2Q_m|.
]
Genus theory gives (dim_{mathbb F_2} C_m[2]=r=omega(m)-1). Since (langle c_mangle) has odd order, the 2-Sylow subgroup of (Q_m) is isomorphic to that of (C_m). Write
[
P_m\cong\prod_{i=1}^{r}\mathbb Z/2^{e_i}\mathbb Z,
qquad e_i\ge1,
]
and let (u_m) be the odd part of (|C_m|), divided by (t). This is an odd positive integer because (tmid |C_m|) and (t) is odd. Put
[
s_m=\sum_{i=1}^{r}(e_i-1)=v_2(|C_m|)-r.
]
The doubling map on each cyclic factor has image of order (2^{e_i-1}), while its image on the odd part is the whole odd part. Therefore the exact, not merely congruential, formula is
[
oxed{K_m=2^{s_m}u_m.}
]
In particular, (s_m=0) exactly when the 2-Sylow subgroup is elementary abelian. For (omega=2), the 2-Sylow subgroup is cyclic and (s_m=e_1-1). For (omega=3), it has rank two and (s_m=0) exactly when it is (C_2\times C_2).

## Exact contribution table modulo eight

The summand of (E(t)) from (m) is (2^{\omega(m)-1}(K_m-1)). Substituting (K_m=2^{s_m}u_m), with (u_m) odd, gives:

| (omega(m)) | 2-primary layer | Contribution modulo 8 |
|---:|---|---:|
| 1 | necessarily (s_m=0) | (u_m-1pmod 8) |
| 2 | (s_m=0) | (2(u_m-1)pmod 8) |
| 2 | (s_m=1) | (2) |
| 2 | (s_m\ge2) | (6) |
| 3 | (s_m=0) (elementary abelian) | (0) |
| 3 | (s_m\ge1) (non-elementary) | (4) |
| (ge4) | arbitrary | (0) |

The (omega=2) rows follow because (2^{s_m}u_m) is respectively odd, twice an odd number, or divisible by four. For (omega=3), multiplying (K_m-1) by four detects only the parity of (K_m), hence only whether (s_m=0). For (omega\ge4), the genus weight is already divisible by eight.

Thus the exact all-field excess is now reduced to a much narrower arithmetic census:
[
\begin{aligned}
E(t)\equiv{}&
\sum_{h_m=t,\,\omega=1}(u_m-1)
+2\sum_{h_m=t,\,\omega=2,\,s_m=0}(u_m-1)\\
&+2\#\{m:h_m=t,\omega=2,s_m=1\}
+6\#\{m:h_m=t,\omega=2,s_m\ge2\}\\
&+4\#\{m:h_m=t,\omega=3,s_m\ge1\}
\pmod8.
\end{aligned}
]
No (omega\ge4) discriminant needs to be enumerated. The only odd class-number quotients required are for one-prime fields and the (omega=2), (s=0) layer.

## Connection with Rédei and higher 2-ranks

For a fundamental discriminant with (omega) prime factors, the classical Rédei matrix gives
[
r_4(C_m)=\omega-1-\operatorname{rank}_{\mathbb F_2} R_m,
]
where (r_4) is the 4-rank. Consequently:

- At (omega=2), (s_m=0) iff (r_4=0), equivalently the (1\times1) Rédei matrix has full rank. If its entry is zero, (s_m\ge1); distinguishing (s=1) from (s\ge2) is an 8-rank question.
- At (omega=3), (s_m\ge1) iff (r_4>0), equivalently the (2\times2) Rédei matrix is singular. Therefore the entire (omega=3) contribution to (E(t)\pmod8) is determined by the elementary Legendre-symbol matrix: it is four times the number of singular-Rédei rank-three discriminants of exact order (t), modulo eight.
- At (omega=1), the class group has odd order, and the remaining datum is the odd quotient (u_m=|C_m|/t\pmod8).

This separates the genuinely higher class-number information from the part already encoded by quadratic residue symbols. It also sharpens the next proof obligation: evaluate the one-prime odd quotients modulo eight, the two-prime odd quotients in the full-rank Rédei layer modulo four, the two-prime 8-rank split, and the singular Rédei count at three primes. This is more specific than treating all (K_m) as unrelated unknown integers.

## Relation to the four-term question

The previous exact identity
[
2T_b\equiv-2E(3^b)-E(5\cdot3^b)\pmod8
]
still governs the target window. The present theorem does not evaluate these four-term sums and is not a disproof or proof of eventual cancellation. It is an exact reduction of every contributing summand to low 2-primary invariants and odd class-number residues, preserving all nonfundamental order discriminants.

## Formal and computational checks

- `TwoPrimaryExcess133.lean` proves the scalar residue table and the vanishing of every genus-rank-(ge4) contribution by kernel-checked natural-number arithmetic.
- `test_two_primary_excess133.py` exhaustively checks 8,000+ odd quotient/layer combinations. This is a residue-table regression, not a census of quadratic orders or a proof of the class-group classification.
- These checks do not formalize Rédei's theorem or the class-group structure theorem; those are explicitly invoked mathematical inputs.

No complete-solution count changes. Independent mathematical review and the original source/priority gate remain open.
