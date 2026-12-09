import Std.Tactic

set_option maxRecDepth 10000
set_option maxHeartbeats 0

private def q (s : Nat) (negative : Bool) : Int :=
  (if negative then -(3 : Int)^s else (3 : Int)^s) - 1

private def nplus (d : Int) : Int := d*d - 12*d + 88
private def nminus (d : Int) : Int := -d*d - 12*d - 16
private def t (n : Int) : Int := (n-32)*(n+24)

-- All reduced exceptional cases in the coefficient neighborhood theorem.
theorem neighborhood_finite :
    ∀ s : Fin 6, ∀ negative : Bool, ∀ d : Fin 31,
      (d.val : Int) - 15 ≠ 0 →
      t (nplus ((d.val : Int)-15)) % q (s.val+6) negative ≠ 0 ∧
      t (nminus ((d.val : Int)-15)) % q (s.val+6) negative ≠ 0 := by decide

theorem neighborhood_bound :
    ∀ d : Fin 31,
      (t (nplus ((d.val : Int)-15))).natAbs ≤ 238337 ∧
      (t (nminus ((d.val : Int)-15))).natAbs ≤ 238337 ∧
      t (nplus ((d.val : Int)-15)) ≠ 0 ∧
      t (nminus ((d.val : Int)-15)) ≠ 0 := by decide

private def signedA (s : Nat) (negative : Bool) : Int :=
  if negative then -(3 : Int)^s else (3 : Int)^s

-- Only the positive A=243 branch survives the first-order divisibility check.
theorem first_order_exception :
    ∀ s : Fin 9, ∀ negative : Bool,
      (132860 : Int) % (1+3*signedA (s.val+3) negative) = 0 →
      signedA (s.val+3) negative = 243 := by decide

theorem first_order_exception_rejected :
    (List.range 12).foldl (fun (v : Int) i => v+(243 : Int)^i) 0 %
      (730*(243*730-1)) ≠ 0 := by decide

theorem second_order_constant_cases :
    ∀ s : Fin 2, ∀ negative : Bool,
      (98 : Int) % q (s.val+3) negative ≠ 0 ∧
      (6 : Int) % q (s.val+3) negative ≠ 0 := by decide

#print axioms neighborhood_finite
#print axioms neighborhood_bound
#print axioms first_order_exception
#print axioms first_order_exception_rejected
#print axioms second_order_constant_cases
