import Std
open Lean.Grind
set_option warningAsError true
namespace BalancedRank111

variable {F I J : Type} [CommRing F]

def lc (is : List I) (a v : I → F) : F :=
  match is with
  | [] => 0
  | i :: rest => a i * v i + lc rest a v

theorem lc_zero (is : List I) (a : I → F) : lc is a (fun _ => 0) = 0 := by
  induction is with
  | nil => rfl
  | cons i rest ih => simp [lc, ih]; grind

theorem lc_add (is : List I) (a v w : I → F) :
    lc is a (fun i => v i + w i) = lc is a v + lc is a w := by
  induction is with
  | nil => simp [lc]; grind
  | cons i rest ih => simp [lc, ih]; grind

theorem lc_scale (is : List I) (a v : I → F) (s : F) :
    lc is a (fun i => s * v i) = s * lc is a v := by
  induction is with
  | nil => simp [lc]; grind
  | cons i rest ih => simp [lc, ih]; grind

theorem lc_all_zero (is : List I) (a v : I → F)
    (h : ∀ i ∈ is, v i = 0) : lc is a v = 0 := by
  induction is with
  | nil => rfl
  | cons i rest ih =>
    have hi := h i (by simp)
    have hr : ∀ j ∈ rest, v j = 0 := by
      intro j hj
      exact h j (by simp [hj])
    simp [lc, hi, ih hr]; grind

theorem lc_commute (is : List I) (js : List J) (a : I → F) (b : J → F)
    (M : I → J → F) :
    lc is a (fun i => lc js b (M i)) = lc js b (fun j => lc is a (fun i => M i j)) := by
  induction js with
  | nil => simp [lc, lc_zero]
  | cons j rest ih =>
    simp only [lc]
    rw [lc_add, lc_scale, ih]

theorem separation_witness (is : List I) (js : List J) (a : I → F)
    (M : I → J → F) (j : J)
    (h0 : ∀ l ∈ js, lc is a (fun i => M i l) = 0)
    (h1 : lc is a (fun i => M i j) ≠ 0) :
    ¬ ∃ b : J → F, ∀ i, M i j = lc js b (M i) := by
  rintro ⟨b,hb⟩
  apply h1
  have he : (fun i => M i j) = (fun i => lc js b (M i)) := funext hb
  rw [he, lc_commute]
  exact lc_all_zero js b _ h0

-- A two-axis plane in which the sum axis is present but neither individual
-- coordinate axis is present intersects the row space in exactly one line.
-- P is the membership predicate; subtraction and scalar closure are the
-- ordinary linear subspace axioms. Field cancellations are proved here.
theorem pair_plane_line {K H : Type} [Field K]
    (P : (H → K) → Prop) (x y : H → K) (a b : K)
    (hs : P (fun i => x i+y i)) (hx : ¬ P x)
    (hsub : ∀ {u v : H → K}, P u → P v → P (fun i => u i-v i))
    (hsmul : ∀ (c : K) {v : H → K}, P v → P (fun i => c*v i))
    (hp : P (fun i => a*x i+b*y i)) : a = b := by
  classical
  by_cases hab : a = b
  · exact hab
  · have hid : (fun i => (a*x i+b*y i)-b*(x i+y i)) =
        (fun i => (a-b)*x i) := by
      funext i; grind
    have h := hsub hp (hsmul b hs)
    rw [hid] at h
    have hne : a-b ≠ 0 := by grind
    have hc : (a-b)⁻¹*(a-b)=1 := Field.inv_mul_cancel hne
    have hinv : (fun i => (a-b)⁻¹*((a-b)*x i)) = x := by
      funext i; grind
    have h' := hsmul ((a-b)⁻¹) h
    rw [hinv] at h'
    exact False.elim (hx h')

-- If the row-only path skips a target, one crossing row is reserved;
-- the two repaired ranks together cost at most one more than row count.
theorem repaired_row_count (a b m t z k : Nat)
    (hz : z ≤ t) (hab : a+b+1 ≤ m)
    (hred : k ≤ a+1+z) (hblue : k ≤ b+1+(t-z)) :
    k ≤ (m+t+1)/2 := by omega

theorem direct_row_count (a b m t z k : Nat)
    (hz : z ≤ t) (hab : a+b ≤ m)
    (hred : k ≤ a+z) (hblue : k ≤ b+(t-z)) :
    k ≤ (m+t)/2 := by omega

theorem repeated_odd_direction (r : Nat) (h : r%2=1) :
    (r-1)/2+1 = (r+1)/2 ∧
    ((r-1)/2)+((r-1)/2)+1 = r := by omega

#print axioms lc_zero
#print axioms lc_add
#print axioms lc_scale
#print axioms lc_all_zero
#print axioms lc_commute
#print axioms separation_witness
#print axioms pair_plane_line
#print axioms repaired_row_count
#print axioms direct_row_count
#print axioms repeated_odd_direction
end BalancedRank111
