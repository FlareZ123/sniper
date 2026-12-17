import Std

namespace MatrixBridge
variable {A : Type} [DecidableEq A]

def BEntry (a b c w : A) : Nat := if w = a ∨ w = b ∨ w = c then 1 else 0

theorem sumSingle (l : List A) (nd : l.Nodup) (a : A) (f : A → Nat) :
    (l.map (fun w => if w = a then f w else 0)).sum =
      if a ∈ l then f a else 0 := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have h := List.nodup_cons.mp nd
    simp only [List.map_cons, List.sum_cons, List.mem_cons]
    rw [ih h.2]
    by_cases he : x = a
    · subst x; simp [h.1]
    · have ha : a ≠ x := Ne.symm he
      simp [he, ha]

omit [DecidableEq A] in
theorem sumAdd3 (l : List A) (f g h : A → Nat) :
    (l.map (fun w => f w + g w + h w)).sum =
      (l.map f).sum + (l.map g).sum + (l.map h).sum := by
  induction l with
  | nil => simp
  | cons x l ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem full_product_eq (l : List A) (nd : l.Nodup) (a b c : A)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (ha : a ∈ l) (hb : b ∈ l) (hc : c ∈ l) (f : A → Nat) :
    (l.map (fun w => BEntry a b c w * f w)).sum = f a + f b + f c := by
  have hpoint (w : A) : BEntry a b c w * f w =
      (if w = a then f w else 0) + (if w = b then f w else 0) +
        (if w = c then f w else 0) := by
    by_cases h1 : w = a
    · subst w; simp [BEntry, hab, hac]
    · by_cases h2 : w = b
      · subst w; simp [BEntry, h1, hbc]
      · by_cases h3 : w = c <;> simp [BEntry, h1, h2, h3, Ne.symm hac, Ne.symm hbc]
  simp only [hpoint]
  rw [sumAdd3, sumSingle l nd a f, sumSingle l nd b f, sumSingle l nd c f]
  simp [ha,hb,hc]

#print axioms full_product_eq
end MatrixBridge
