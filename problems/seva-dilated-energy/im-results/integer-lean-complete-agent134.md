# Complete kernel verification of the exact integer extremum (A134)

2026-12-14. This is a companion to Seva MO 512663, **not** an additional solution of the original positive-density question. It upgrades the arithmetic-only certificate in the initial [exact integer proof](integer-exact-agent134.md) to a full formal proof on arbitrary finite integer sets, including attainment. Mathematical independent review of the new companion and external priority remain separate.

## Literal statement

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only. In SevaCombinatorial134:

```lean
def orderedCount (xs ys zs ws : List Int) (k shift : Int) : Nat :=
  (xs.map (fun x => (ys.map (fun y => (zs.map (fun z =>
    ws.countP (fun w => decide (x-y = k*(z-w)+shift)))).sum)).sum)).sum
```

The terminal theorem in namespace SevaSharp134 is

```lean
theorem integer_extremal_theorem (n : Nat) :
    (∀ A : List Int, A.Nodup → A.length=n →
      12*orderedCount A A A A 2 0≤5*n^3+4*n+3*n*(n%2)) ∧
    (∃ A : List Int, A.Nodup ∧ A.length=n ∧
      12*orderedCount A A A A 2 0=5*n^3+4*n+3*n*(n%2))
```

The separate literal_progression_energy declaration proves equality for **every** nonzero-step arithmetic progression. Nodup and length are exactly the finite-set semantics; nested counting counts ordered tuples, permits repetitions of entries across different slots, and imposes the original integer equation. There is no assumption concerning the energy, parity split, diameter, or density.

## Source and replay

| Module (gzip-compressed UTF-8 Lean source) | Git blob | Decoded source Git blob |
|---|---|---|
| [SevaInteger134](../sims/SevaInteger134.lean.gz) | 8d7f4b418b9e89184b50adbf8120e1ac4142d9c4 | 891d665640497b27be71fd5b51c02b2e8e7731af |
| [SevaCombinatorial134](../sims/SevaCombinatorial134.lean.gz) | 566c3d245b6294d30d89eab3a0fe8d6acaed247c | 578a4f892c85fccc8ad3b9075d0d376bc3d1a654 |
| [SevaDiscrete134](../sims/SevaDiscrete134.lean.gz) | e6b38231723b5786772c31e2d8ee102a5c1912d8 | 51cac6c429998d5771b7f1bc571ddac4543702b4 |
| [SevaExact134](../sims/SevaExact134.lean.gz) | dd4c155898a186c1d3be815224d0ed1a00e57cb2 | 73ee0e945dfd11669c781064773d36544c4b521f |
| [SevaSharp134](../sims/SevaSharp134.lean.gz) | f23fa484d95c0d464ffac63455691ae965ac295f | 560fec8f2d8a4f526d35cb0df45da38418e977a4 |

Put the pinned Lean executable on PATH and run `bash sims/replay_seva_exact134.sh` from the problem directory. The script decodes into a fresh temporary directory, compiles in dependency order, reports the checked axioms and fails on errors or sorryAx. A clean replay completed at 04:51:54 UTC: all five modules compiled; 34 printed theorem dependency checks show only propext, Classical.choice, Quot.sound. No custom axioms, sorry, native_decide, mathlib, or prebuilt oleans.

## Proof map and simplifications

1. **Combinatorial:** sort nodup lists; partition the addition grid into disjoint strictly increasing chains. A pair of chains shares at most the shorter length in matched values. Summing yields the four-list shifted equation bound D directly, avoiding an abstract rearrangement theorem. Literal first- and second-level parity splitting identities and bounds are derived from the ordered count.
2. **Discrete:** exact cross-energy Fd and mixed D formulas. Replace continuous midpoint/lattice arguments by a finite telescope. For e>=o, a+b<=e, q=(a+b+o-e)_+, t=min(a,b), the exact row deficit is floor(q/2)*(floor(q/2)-1)_+ for even q and floor(q/2)^2 for odd q. The total deficit obeys totalDef(q,t+1)=rowDef(q)+totalDef((q-2)_+,t), and D+totalDef=oab. Kernel-checked cubic identity:
   24 D + q^3 = 24 o a b + (q-2t)_+^3 + corr(q,t),
   where corr=8 min(t,q/2) for even q and min(t,(q+1)/2)+min(t,q/2) for odd q. No integrals or numerical estimates are assumed. The mixed rational cubic budget from SevaInteger134 is linked to these exact natural-number counts. The balanced and exceptional (3,1) splits are handled explicitly.
3. **Exact:** affine invariance, parity quotient permutation identities, and well-founded induction (length plus sum of nonnegative coordinates). Same-parity divisions are covered by the decreasing measure, not an informal normalization. A translation handles arbitrary signed integers.
4. **Sharp:** for intervals the difference grids partition into centered nested shells, so the shorter-chain bound is attained. Parity and interval arithmetic give exact equality, then affine invariance extends to every progression.

The theorem is fully kernel-checked on integers. The independently reviewed sparse-prime-field transfer uses BSG and rectification and remains a written proof; the second-extremal refinement remains a written proof with separately checked arithmetic. The already internally verified original positive-density counterexample is unchanged. No extra original-problem count.
