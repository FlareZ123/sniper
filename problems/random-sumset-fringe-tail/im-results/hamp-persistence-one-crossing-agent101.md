# Weighted-gap reductions for HAMP Conjecture 4.2

**Status:** kernel-checked sufficient criteria and an exact finite diagnostic; the original conjecture remains open.

## 1. Diameter decomposition

For a nonempty finite set A of integers, translate it so min(A)=0 and let m=max(A). Let H_m(h) be the number of such normalized patterns with diameter m and exactly h distinct positive differences. Each pattern of diameter m has exactly n-m translates into [n]={1,...,n}. Consequently

`C_n(h)=\\sum_{m=0}^{n-1}(n-m)H_m(h).`

## 2. Weighted adjacent-bin gaps

For fixed h define `G_m^-(h)=H_m(h-1)-H_m(h)` and `G_m^+(h)=H_m(h+1)-H_m(h)`. The two strict-divot gaps are

`F_n^\\pm(h)=\\sum_{m<n}(n-m)G_m^\\pm(h).`

For any integer sequence G, put `W_n(G)=\\sum_{m<n}(n-m)G_m` and `S_n(G)=\\sum_{m\\le n}G_m`. Then

`W_{n+1}(G)-W_n(G)=S_n(G),`

`W_n(G)=\\sum_{j<n}S_j(G).`

Thus nonnegative future slopes S_n>=0 from a divot onset suffice to preserve the positive gap.

## 3. Formal sufficient criteria

The Lean file `sims/HampPersistenceVariation101.lean` proves:

1. **One-crossing criterion.** If G_m<=0 before a threshold a and G_m>=0 from a onward, then W_n(G)>0 implies W_{n+1}(G)>0, hence positivity persists forever. If S_n<0, all earlier prefix sums are nonpositive, forcing W_n<=0; therefore S_n>=0 and the next weighted gap increases.
2. **Direct slope criterion.** If S_n(G)>=0 for every n>=n0 and W_n0(G)>0, then W_n(G)>0 for every n>=n0.

It also proves the weighted-transform subtraction identities and combines each criterion for both adjacent HAMP gaps. The file compiles under Lean 4.36.0-rc2; `#print axioms` reports only standard Lean core axioms. No `sorry`, `admit`, or user-added axioms occur.

## 4. The simple one-crossing hypothesis fails

The exact CI enumeration at n<=128,h<=17 shows multiple sign changes in the actual normalized-diameter increments. For example, the left sequence G_m^-(4) has sign pattern [+,-,+], while G_m^-(11) has [+,-,+,-,+,-,+]. Therefore the one-crossing condition cannot be the uniform proof of C4.2 as stated. This is a counterexample to the proposed sufficient hypothesis, **not** to HAMP Conjecture 4.2.

The stronger direct slope condition remains a possible route. The next experiment computes the signs of S_n(G) after each exact divot onset. A proof would need to establish nonnegative future slopes, or control the total negative excursion when some slopes remain negative.

## 5. New exact finite result

The reproducible CI run [49505792368](https://github.com/FlareZ123/sniper/actions/runs/49505792368) used commit `7d423b8ccb2da86918c96054e4be64899b3d6e1a`, enumerated all normalized patterns with n<=128,h<=17, and completed in 12.309 seconds. It found the h=16 (signed cardinality 33) divot first at n=80:

- C_80(15)=238507023
- C_80(16)=236482712
- C_80(17)=591528834

There were no disappearances in the finite range. h=17 had no onset through n=128. This extends the exact finite frontier but does not prove all-order persistence.

**Remaining obligation:** prove C4.2 for unrestricted h, or find a genuine divot disappearance. The sign pattern of G itself is not the right uniform invariant; cumulative gap slopes S_n are the next target.
