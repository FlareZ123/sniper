# Full two-dimensional Deuring-excess strip and vertical recurrence

**Status: rigorous partial reduction; eventual cancellation remains open.** This combines Agent 133's all-order Deuring excess identity with Agent 136's full two-parameter necessary strip. It does not evaluate the residual class-group sums.

## 1. Deuring divisibility on the full grid

For odd exact order (t>1), write
[
2G(t)=I(t)/t-E(t),quad I(t)=sum_{dmid t}mu(t/d)2^d,quad
E(t)=sum_{h_m=t}2^{omega(m)-1}(K_m-1),
]
where the sum includes all odd order discriminants, including nonfundamental orders. These are the established identities in [Agent 133's reduction](class-group-excess-agent133.md).

For (bge2,cge0),
[
I(3^b)=2^{3^b}-2^{3^{b-1}},
]
and, for (cge1),
[
I(3^b5^c)=2^{3^b5^c}-2^{3^{b-1}5^c}
-2^{3^b5^{c-1}}+2^{3^{b-1}5^{c-1}}.
]
Factoring powers of two gives
[
v_2(I(3^b5^c))=
egin{cases}3^{b-1},&c=0,\3^{b-1}5^{c-1},&cge1.end{cases}
]
For (cge1), factor out (2^u), (u=3^{b-1}5^{c-1}); the remaining factor is (2^{14u}-2^{4u}-2^{2u}+1), which is odd. For (c=0), factor (2^{3^{b-1}}(2^{2cdot3^{b-1}}-1)). Hence (8mid I(t)) throughout this grid. Since (t) is odd and the exact-order class-number identity gives (tmid I(t)), we obtain
[
I(3^b5^c)/(3^b5^c)equiv0pmod8.
]
This extends the earlier pure-(3) and single-(5)-factor divisibility to every fifth-power exponent.

## 2. Full-grid excess identity

The existing necessary strip is
[
C(a,c)=sum_{j=0}^3left(
2sum_{ell=0}^{c}G(3^{a+2j+1}5^ell)
+G(3^{a+2j+1}5^{c+1})ight).
]
For (age1), every exponent (b=a+2j+1ge2). Substituting (2G(t)=I(t)/t-E(t)), and using the divisibility above, yields
[
oxed{2C(a,c)equiv-
sum_{j=0}^3left(
2sum_{ell=0}^{c}E(3^{a+2j+1}5^ell)
+E(3^{a+2j+1}5^{c+1})ight)pmod8.}
]
Thus (C(a,c)equiv0pmod4) is equivalent to vanishing of the displayed excess combination modulo eight. At (c=0) this specializes to Agent 133's earlier (2E(3^b)+E(5cdot3^b)) formula; the extension is uniform in every (c).

## 3. Mod-eight recurrence and constant-residue consequence

For fixed (a), set (F_c(a)=sum_{j=0}^3E(3^{a+2j+1}5^c)). The strip equation becomes
[
2sum_{ell=0}^{c}F_ell(a)+F_{c+1}(a)equiv0pmod8.
]
Subtracting the equations at (c) and (c+1) gives
[
oxed{F_{c+1}(a)+F_{c+2}(a)equiv0pmod8.}
]
Every (E(t)) is even: for genus rank one its summand is (u_m-1) with (u_m) odd, and for higher genus rank it has a factor two. Hence (F_c(a)) is even.

There is an important overlap with prior work: A136's existing mod-two strip already forces
[
sum_{j=0}^3G(3^{a+2j+1}5^c)equiv0pmod2
]
on the eventual grid. Since (I(t)/tequiv0pmod8), the exact excess identity gives (E(t)equiv-2G(t)pmod8), and therefore (F_c(a)equiv0pmod4) there. So the weaker conclusion that (F_c(a)) is constant modulo four is **not new**; it is already contained in A136's parity theorem.

Combining this known divisibility by four with the new adjacent mod-eight recurrence upgrades it to
[
oxed{F_{c+1}(a)equiv F_{c+2}(a)pmod8.}
]
Thus, for each sufficiently large fixed (a), Q1 forces (F_c(a)) to be eventually constant modulo eight in (c), with the only possible residues (0) and (4). This is the genuinely new mod-eight refinement. It remains a necessary condition, not a disproof.

There is a useful direct interpretation. Put
[
S_c(a)=sum_{j=0}^3G(3^{a+2j+1}5^c).
]
Since (E(t)=I(t)/t-2G(t)) and (I(t)/tequiv0pmod8), we have (F_c(a)equiv-2S_c(a)pmod8). A136 already proves (S_c(a)) is even on the eventual grid. Therefore (F_c(a)in{0,4}pmod8), and the new constancy of (F_c(a)pmod8) is equivalent to
[
oxed{S_{c+1}(a)equiv S_{c+2}(a)pmod4.}
]
This is the genuinely new strengthening: A136 gives evenness of (S_c(a)), while the all-field mod-eight lift forces its residue modulo four to stabilize in the fifth-power direction.


## 4. Which class groups can affect the recurrence?

Write (K_m=2^{s_m}u_m), with (u_m) odd. A summand of (E(t)) is (2^{omega(m)-1}(2^{s_m}u_m-1)). Its residues are:

| (omega(m)) | (s_m) | contribution modulo 8 | modulo 4 |
|---:|---:|---:|---:|
| 1 | 0 | (u_m-1) | (u_m-1) |
| 2 | 0 | (2(u_m-1)) | 0 |
| 2 | 1 | 2 | 2 |
| 2 | at least 2 | 6 | 2 |
| 3 | 0 | 0 | 0 |
| 3 | at least 1 | 4 | 0 |
| at least 4 | any | 0 | 0 |

The already-known mod-four shadow sees only genus-rank-one odd quotients and genus-rank-two fields with (s_mge1). The new mod-eight constant (F_c(a)in{0,4}) can also receive the (omega=3,s_mge1) contribution. Thus the outstanding task is to evaluate this low-genus weighted four-ray excess as the fifth-power exponent varies; the exact mod-eight lift is now available, but no noncancellation proof follows yet.

## 5. Formal and computational scope

[FullGridExcess36.lean](../sims/FullGridExcess36.lean) formalizes the 2-primary residue table, full-grid Deuring-sum divisibility, odd-quotient step, lower-ray aggregation, and adjacent-window implication. Strict Lean 4.36.0-rc2 checking with `--trust=0 --error=hasSorry -DwarningAsError=true` succeeds; printed axiom reports contain only `propext` and `Quot.sound`. The analytic Deuring/class-number identities and genus-theory interpretation remain inputs.

[Exact regression](../sims/test_full_grid_excess36.py) checks finite Deuring-grid valuations, all listed 2-primary residue cases, synthetic full-grid blocks, and adjacent even-residue pairs. It is an arithmetic regression, not evidence for unbounded class-group cancellation. No original-problem solution count changes; independent review and external novelty assessment remain pending.
