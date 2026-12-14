# Agent 34: arbitrary weighted-continuant word injection

14 December 2026. **Status: complete and kernel checked.** `WeightedContinuantWord34.lean` proves terminal-pair injectivity for arbitrary equal-length digit words with a fixed coefficient sequence, all coefficients in `[1,4]`, and all digits at least 10. It imports only `Std` and leaves the existing frozen modules unchanged.

## Literal recurrence correspondence

The public function is `terminalPair coeffs digits : Int × Int`. Its equal-length hypotheses ensure every digit is paired with its prescribed coefficient. The following forward identities are checked:

```lean
terminalPair [] [] = (1,0)
terminalPair [b] [w] = ((w : Int),1)

terminalPair (coeffs ++ [b]) (digits ++ [w]) =
  ((w : Int) * (terminalPair coeffs digits).1
     - (b : Int) * (terminalPair coeffs digits).2,
   (terminalPair coeffs digits).1)
```

The append theorem assumes `digits.length=coeffs.length`. Thus the components are exactly `(P_i,P_{i−1})` for the left-to-right recurrence

\[
P_0=1,\quad P_1=w_1,\quad
P_i=w_iP_{i-1}-b_iP_{i-2}\quad(i\ge2).
\]

The implementation starts at `(P_0,P_{-1})=(1,0)`. Its first coefficient is a fixed dummy, which may be chosen as 1: the singleton theorem shows that it multiplies zero and cannot change `P_1`. For the mathematical coefficient sequence `b_2,...,b_m`, use `coeffs=[1,b_2,...,b_m]`. The remaining coefficients are used in their exact forward order. The internal reverse-list representation is justified by the proved forward append identity.

## Generic growth and recovery

The file proves, for every admissible full word,

\[
0\le P_{i-1},\qquad4P_{i-1}<P_i.
\]

For a step from `(p,q)`, the induction uses `w≥10`, `b≤4`, `q≥0`, and `4q<p` to bound `bq<p` and `wp−bq>4p`. The empty state is included. This is an arbitrary-list induction, not a check of finitely many lengths.

If two resulting terminal pairs agree, their previous components agree. The two remainders `bq` and `br` both lie in `[0,p)`, so the equation

`w*p−b*q = z*p−b*r`

forces `w=z`. Equality of the fixed coefficients then gives `bq=br`; since `b≥1`, integer cancellation gives `q=r`. The argument repeats on the tail, recovering the entire word.

The checked main statement is:

```lean
theorem terminalPair_injective (coeffs xs ys : List Nat)
    (hxlen : xs.length = coeffs.length)
    (hylen : ys.length = coeffs.length)
    (hb : ∀ b ∈ coeffs, 1 ≤ b ∧ b ≤ 4)
    (hx : ∀ w ∈ xs, 10 ≤ w)
    (hy : ∀ w ∈ ys, 10 ≤ w)
    (he : terminalPair coeffs xs = terminalPair coeffs ys) :
    xs = ys
```

Both length equalities are part of the final proposition, so list zipping cannot silently omit a digit or coefficient. The coefficient sequence is fixed in the theorem; no claim is made that terminal pairs determine varying coefficient sequences.

## Application and formal boundary

For the three-copy counting companion, the fixed weights are `b_i=s_{i−1}s_i`, all between 1 and 4, and every digit is at least 10 for sufficiently large construction size. The graph and mode review establishes those hypotheses. The new theorem supplies the previously missing arbitrary-length weighted injection from the recovered pair `(P_m,P_{m−1})` to the complete word. It complements the weighted elimination and endpoint identities; it does not merely repeat a scalar ceiling-recovery lemma.

No coprimality theorem is asserted: general weighted successive continuants need not be coprime. The counting application uses actual-entry divisibility and the divisor-pair multiplicity bound instead. Graph realization, endpoint extraction, and the analytic divisor bound remain separate proof components.

## Validation

Lean 4.36.0-rc2 accepted the final source with exit status **0**, produced an `.olean`, and printed the full main theorem. Compilation took **3.373980 seconds**. The growth and injection theorems use only standard `propext`, `Classical.choice`, and `Quot.sound`; the forward append and singleton identities use only `propext`. There is no `sorry`, `native_decide`, or custom axiom.

Source blob: `39d7786c45aafe9e1d9356a2894c2194f4c704b3`.
Source SHA256: `061f512f69c86dd960a2ef4c45f27e61f4c276cc7193297478660258e171e13b`.
Compile log: `weighted-continuant-word34.log`.
Exact file metadata: `weighted-continuant-word34-manifest.json`.

This is formal reinforcement of the same counting result, not a separate original-problem count or additional persistent reviewer vote.
