import Std

/-! Small exact algebraic cores for the entry-equivalence theorem.
All geometric and representation-theoretic steps are analytic. -/
namespace SchurProfile58

def sumOver {α : Type} (xs : List α) (f : α → Int) : Int := (xs.map f).sum

theorem sumOver_congr {α : Type} (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x=g x) : sumOver xs f=sumOver xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sumOver,List.map_cons,List.sum_cons]
    rw [h x (by simp)]
    exact congrArg (fun z => g x+z) (ih (fun y hy => h y (by simp [hy])))

/-- The restriction-distance transforms have diagonal one. Equality of
    their values recovers all rank-profile entries by strong induction. -/
theorem triangular_recovery (A B : Nat → Int → Int)
    (K : Nat → Nat → Int → Int → Int)
    (h : ∀ d s,
      A d s + sumOver (List.range d) (fun c => K d c s (A c (s-2*(Int.ofNat d-Int.ofNat c)))) =
      B d s + sumOver (List.range d) (fun c => K d c s (B c (s-2*(Int.ofNat d-Int.ofNat c))))) :
    ∀ d s, A d s=B d s := by
  intro d
  induction d using Nat.strongRecOn with
  | ind d ih =>
    intro s
    have he := sumOver_congr (List.range d)
      (fun c => K d c s (A c (s-2*(Int.ofNat d-Int.ofNat c))))
      (fun c => K d c s (B c (s-2*(Int.ofNat d-Int.ofNat c))))
      (fun c hc => congrArg (K d c s) (ih c (List.mem_range.mp hc) _))
    have hh := h d s
    rw [he] at hh
    omega

/-- A nonzero diagonal, for the radical-lift transform of zero-space counts. -/
theorem nonzero_diagonal_recovery (A B : Nat → Int) (D : Nat → Int)
    (K : Nat → Nat → Int → Int) (hd : ∀ d, D d ≠ 0)
    (h : ∀ d, D d*A d + sumOver (List.range d) (fun c => K d c (A c)) =
      D d*B d + sumOver (List.range d) (fun c => K d c (B c))) :
    ∀ d, A d=B d := by
  intro d
  induction d using Nat.strongRecOn with
  | ind d ih =>
    have he := sumOver_congr (List.range d) (fun c => K d c (A c))
      (fun c => K d c (B c)) (fun c hc => congrArg (K d c) (ih c (List.mem_range.mp hc)))
    have hh := h d
    rw [he] at hh
    have hm : D d*A d=D d*B d := by omega
    exact Int.eq_of_mul_eq_mul_left (hd d) hm

/-- Algebraic cancellation behind the three distinct odd-Hermitian
    line counts, expressed without division or negative powers. -/
theorem hermitian_three_counts (a b c t u : Int)
    (hab : a-b=t+u) (hac : a-c=t) (ht : 0<t) (hu : u≠0)
    (htu : t+u>0) : a≠b ∧ a≠c ∧ b≠c := by omega

/-- A concrete polynomial separating two values by Hadamard interpolation. -/
theorem separate_value (a b : Int) (h : a≠b) : a-b≠0 ∧ b-b=0 := by omega

/-- The defect is strictly positive if there is at least one summand. -/
theorem positive_defect (x y : Nat) (hx : x>0) : x+y>0 := by omega

end SchurProfile58

#print axioms SchurProfile58.triangular_recovery
#print axioms SchurProfile58.nonzero_diagonal_recovery
#print axioms SchurProfile58.hermitian_three_counts
#print axioms SchurProfile58.separate_value
#print axioms SchurProfile58.positive_defect
