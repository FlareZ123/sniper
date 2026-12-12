import Lean

namespace SectorAnchor

local instance : Std.Associative (fun a b : Rat => a * b) := ⟨Rat.mul_assoc⟩
local instance : Std.Commutative (fun a b : Rat => a * b) := ⟨Rat.mul_comm⟩

def leftProd (l : List (Rat × Rat)) : Rat := (l.map Prod.fst).prod
def rightProd (l : List (Rat × Rat)) : Rat := (l.map Prod.snd).prod

def slices (c : Rat) : List (Rat × Rat) → List Rat
  | [] => []
  | (a,b)::tail => (c * a * rightProd tail) :: slices (c * b) tail

-- A factor at the anchor is nonzero whenever the anchor entry is nonzero.
theorem right_nonzero (l : List (Rat × Rat)) (h : rightProd l ≠ 0) :
    ∀ x ∈ l, x.2 ≠ 0 := by
  induction l with
  | nil => simp
  | cons p tail ih =>
    change p.2 * rightProd tail ≠ 0 at h
    have hb : p.2 ≠ 0 := by intro e; exact h (by simp [e])
    have ht : rightProd tail ≠ 0 := by intro e; exact h (by simp [e])
    intro x hx
    rcases List.mem_cons.mp hx with e | e
    · simpa [e] using hb
    · exact ih ht x e

-- Cancel only nonzero anchor factors, never a possibly zero target factor.
theorem normalized_slice (c a b d : Rat) (hb : b ≠ 0) (hd : c * b * d ≠ 0) :
    (c * a * d) / (c * b * d) = a / b := by
  have h : (a / b) * (c * b * d) = c * a * d := by
    calc
      (a / b) * (c * b * d) = c * ((a / b) * b) * d := by
        ac_rfl
      _ = c * a * d := by rw [Rat.div_mul_cancel hb]
  rw [← h, Rat.mul_div_cancel hd]

theorem slice_ratios (l : List (Rat × Rat)) (c : Rat)
    (h : c * rightProd l ≠ 0) :
    (slices c l).map (fun x => x / (c * rightProd l)) =
      l.map (fun p => p.1 / p.2) := by
  induction l generalizing c with
  | nil => rfl
  | cons p tail ih =>
    rcases p with ⟨a,b⟩
    have he : c * rightProd ((a,b)::tail) = c*b*rightProd tail := by
      change c * (b * rightProd tail) = c*b*rightProd tail
      exact (Rat.mul_assoc _ _ _).symm
    rw [he] at h
    have hb : b ≠ 0 := by intro e; exact h (by simp [e])
    rw [he]
    change ((c*a*rightProd tail)/(c*b*rightProd tail)) ::
      (slices (c*b) tail).map (fun x => x/(c*b*rightProd tail)) =
      a/b :: tail.map (fun p => p.1/p.2)
    rw [normalized_slice _ _ _ _ hb h, ih (c*b) h]

theorem ratio_product (l : List (Rat × Rat)) (h : rightProd l ≠ 0) :
    rightProd l * (l.map (fun p => p.1/p.2)).prod = leftProd l := by
  induction l with
  | nil => change (1 : Rat) * 1 = 1; exact Rat.mul_one _
  | cons p tail ih =>
    rcases p with ⟨a,b⟩
    change b * rightProd tail ≠ 0 at h
    have hb : b ≠ 0 := by intro e; exact h (by simp [e])
    have ht : rightProd tail ≠ 0 := by intro e; exact h (by simp [e])
    change (b * rightProd tail) * ((a/b)*(tail.map (fun p => p.1/p.2)).prod) = a * leftProd tail
    calc
      _ = ((a/b)*b) * (rightProd tail * (tail.map (fun p => p.1/p.2)).prod) := by ac_rfl
      _ = a * leftProd tail := by rw [Rat.div_mul_cancel hb, ih ht]

-- If the finite box has a rank-one tensor decomposition and a nonzero
-- anchor, the global candidate factors are its coordinate slices divided
-- by the anchor. The target factors themselves may vanish.
theorem anchor_reconstruct (l : List (Rat × Rat)) (c : Rat)
    (h : c * rightProd l ≠ 0) :
    (c * rightProd l) *
      ((slices c l).map (fun x => x/(c*rightProd l))).prod = c * leftProd l := by
  have ht : rightProd l ≠ 0 := by intro e; exact h (by simp [e])
  rw [slice_ratios l c h, Rat.mul_assoc, ratio_product l ht]

#print axioms right_nonzero
#print axioms normalized_slice
#print axioms slice_ratios
#print axioms ratio_product
#print axioms anchor_reconstruct

end SectorAnchor
