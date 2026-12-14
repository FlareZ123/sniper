import Std

namespace PairLift

def signed (b : Bool) (x : Int) : Int := if b then x else -x

theorem signed_neg (b : Bool) (x : Int) : signed b (-x) = - signed b x := by
  cases b <;> simp [signed]

theorem signed_pair_cancel (b : Bool) (x : Int) :
    signed b x + signed b (-x) = 0 := by
  cases b
  · simp [signed]
    simpa [Int.add_comm] using Int.add_neg_cancel_left x 0
  · simp [signed]
    simpa using Int.add_neg_cancel_left x 0

def boolWords : Nat → List (List Bool)
  | 0 => [[]]
  | n + 1 => (boolWords n).map (fun w => false :: w) ++
      (boolWords n).map (fun w => true :: w)

theorem nodup_map_injective {α β : Type} (f : α → β)
    (hf : Function.Injective f) : ∀ l : List α, l.Nodup → (l.map f).Nodup := by
  intro l hl
  induction l with
  | nil => simp
  | cons a l ih =>
      rw [List.nodup_cons] at hl
      rw [List.map_cons, List.nodup_cons]
      constructor
      · intro hmem
        obtain ⟨b, hb, hEq⟩ := List.mem_map.mp hmem
        have hba : b = a := hf hEq
        subst b
        exact hl.1 hb
      · exact ih hl.2

theorem boolWords_nodup (n : Nat) : (boolWords n).Nodup := by
  induction n with
  | zero => simp [boolWords]
  | succ n ih =>
      rw [boolWords, List.nodup_append]
      constructor
      · exact nodup_map_injective _ (by intro a b h; exact List.cons.inj h |>.2) _ ih
      · constructor
        · exact nodup_map_injective _ (by intro a b h; exact List.cons.inj h |>.2) _ ih
        · intro x hx y hy hxy
          obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hx
          obtain ⟨b, hb, hEq⟩ := List.mem_map.mp hy
          have h : false :: a = true :: b := hxy.trans hEq.symm
          injection h with hhead
          cases hhead

theorem boolWords_length (n : Nat) : (boolWords n).length = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [boolWords, List.length_append, List.length_map, List.length_map,
        ih, Nat.pow_succ, Nat.mul_two]

end PairLift
