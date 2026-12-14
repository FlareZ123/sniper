import Init
set_option exponentiation.threshold 4096
set_option maxRecDepth 8192
set_option autoImplicit false

/-!
Direct exact arithmetic for two small *non-source-block* prime sets.
They are counterexamples to naive structural heuristics, NOT counterexamples
to the triangular consecutive-prime source conjecture MO 518397.
Uses literal source divisibility s | 2^(r-1)-1, not abstract order assumptions.
-/

private def triple : List Nat := [1021,2381,2857]
private def entry (r s : Nat) : Nat := if s ∣ (2:Nat)^(r-1)-1 then 1 else 0
example : triple.map (fun r => triple.map (entry r)) =
    [[1,0,1],[1,1,0],[0,1,1]] := by decide
example : ((1:Int)*(1*1-0*1)-0*(1*1-0*0)+1*(1*1-1*0)) = 2 := by decide

private def cancellationTriple : List Nat := [29,43,337]
example : cancellationTriple.map (fun r => cancellationTriple.map (entry r)) =
    [[1,1,0],[0,1,1],[1,1,1]] := by decide
example : ((1:Int)*(1*1-1*1)-1*(0*1-1*1)+0*(0*1-1*1)) = 1 := by decide
