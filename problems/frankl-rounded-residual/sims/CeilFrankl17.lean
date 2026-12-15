import Std

namespace CeilFrankl17
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- A mask describes a subset of {0,...,7}; bit 2*i and 2*i+1 form pair i.
def state (a i : Nat) : Nat := (a / 4^i) % 4
def base (a : Nat) : Bool := (List.range 4).all fun i => state a i != 3
def extra (a : Nat) : Bool := (List.range 4).any fun i =>
  state a i == 3 && state a ((i+1)%4) != 3 &&
  state a ((i+2)%4) == 1 && state a ((i+3)%4) == 2
def complementFamily : List Nat := (List.range 256).filter fun a => base a || extra a
def F : List Nat := complementFamily.map (Nat.xor 255)
def deg (x : Nat) : Nat := F.countP fun a => a.testBit x
def rdeg (x y : Nat) : Nat := F.countP fun a => !a.testBit x && a.testBit y
def delta : Nat := (List.range 8).foldl (fun d x => max d (deg x)) 0

-- All certificates use kernel reduction, not native_decide.
theorem closure_check : F.all (fun a => F.all (fun b => F.contains (a ||| b))) = true := by decide

theorem union_closed : ∀ a ∈ F, ∀ b ∈ F, a ||| b ∈ F := by
  intro a ha b hb
  have h := List.all_eq_true.mp closure_check a ha
  have h2 := List.all_eq_true.mp h b hb
  simpa using h2

theorem valid_check : F.all (fun a => decide (0 < a ∧ a < 256)) = true := by decide

theorem valid_masks : ∀ a ∈ F, 0 < a ∧ a < 256 := by
  intro a ha
  simpa using List.all_eq_true.mp valid_check a ha

theorem no_duplicates : F.Nodup := by decide
theorem cardinality : F.length = 93 := by decide
theorem delta_value : delta = 59 := by decide

theorem degrees_check : (List.range 8).all (fun x => deg x == 59) = true := by decide
theorem degrees (x : Nat) (hx : x < 8) : deg x = 59 := by
  simpa using List.all_eq_true.mp degrees_check x (List.mem_range.mpr hx)

theorem residual_check : (List.range 8).all (fun x => rdeg x (x ^^^ 1) == 31 && decide ((x ^^^ 1) < 8)) = true := by decide

theorem refutes_ceil (x : Nat) (hx : x < 8) :
    ∃ y : Nat, y < 8 ∧ (delta+1)/2 < rdeg x y := by
  have h : rdeg x (x ^^^ 1) = 31 ∧ (x ^^^ 1) < 8 := by
    simpa using List.all_eq_true.mp residual_check x (List.mem_range.mpr hx)
  exact ⟨x ^^^ 1, h.2, by rw [delta_value, h.1]; decide⟩

-- This is the negation of the ceiling-rounded assertion for this explicit family.
theorem not_rounded_bound : ¬ ∃ x : Nat, x < 8 ∧
    ∀ y : Nat, y < 8 → rdeg x y ≤ (delta+1)/2 := by
  rintro ⟨x, hx, h⟩
  obtain ⟨y, hy, hv⟩ := refutes_ceil x hx
  exact Nat.not_lt_of_ge (h y hy) hv

#print axioms union_closed
#print axioms valid_masks
#print axioms no_duplicates
#print axioms cardinality
#print axioms delta_value
#print axioms degrees
#print axioms not_rounded_bound

end CeilFrankl17
