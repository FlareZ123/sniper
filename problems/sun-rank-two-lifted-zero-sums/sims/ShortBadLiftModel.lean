import Std

namespace ShortBadLiftModel
abbrev V := Int × Int
def zmod (d : Int) (v : V) : Prop := d ∣ v.1 ∧ d ∣ v.2
def scale (d : Int) (v : V) : V := (d * v.1, d * v.2)
def lift (p : Int) (v b : V) : V := (v.1 + p * b.1, v.2 + p * b.2)
def vsub (u v : V) : V := (u.1 - v.1, u.2 - v.2)

theorem zmod_scale_iff {d t : Int} (hd : d ≠ 0) (v : V) :
    zmod (d*t) (scale d v) ↔ zmod t v := by
  unfold zmod scale
  simp only [Int.mul_dvd_mul_iff_left hd]

/-- Swapping two occurrences forces their carry difference to vanish modulo p. -/
theorem swap_carries_equal {p : Int} (hp : p ≠ 0) (b₁ b₂ : V)
    (h : zmod (p*p) (scale p (vsub b₁ b₂))) :
    zmod p (vsub b₁ b₂) := by
  exact (zmod_scale_iff hp (vsub b₁ b₂)).mp h

/-- A class of p identical lifts of a nonzero residue is p-good. -/
theorem p_class_equal_lifts_not_bad {p : Int} (hp : p ≠ 0) (v b : V)
    (hv : ¬ zmod p v) :
    ¬ zmod (p*p) (scale p (lift p v b)) := by
  intro h
  have h' : zmod (p*p) (scale p v) := by
    rcases v with ⟨x,y⟩
    rcases b with ⟨u,w⟩
    change p*p ∣ p*(x+p*u) ∧ p*p ∣ p*(y+p*w) at h
    rcases h with ⟨hx,hy⟩
    constructor
    · rcases hx with ⟨k,hk⟩
      refine ⟨k-u, ?_⟩
      calc
        p*x = p*x + p*(p*u) - p*(p*u) := by omega
        _ = p*(x+p*u) - p*(p*u) := by rw [Int.mul_add]
        _ = p*p*k - p*(p*u) := by rw [hk]
        _ = p*p*(k-u) := by
          rw [Int.mul_sub]
          simp [Int.mul_comm, Int.mul_left_comm]
    · rcases hy with ⟨k,hk⟩
      refine ⟨k-w, ?_⟩
      calc
        p*y = p*y + p*(p*w) - p*(p*w) := by omega
        _ = p*(y+p*w) - p*(p*w) := by rw [Int.mul_add]
        _ = p*p*k - p*(p*w) := by rw [hk]
        _ = p*p*(k-w) := by
          rw [Int.mul_sub]
          simp [Int.mul_comm, Int.mul_left_comm]
  exact hv ((zmod_scale_iff hp v).mp h')

#print axioms swap_carries_equal
#print axioms p_class_equal_lifts_not_bad
end ShortBadLiftModel
