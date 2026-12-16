import Std

namespace Ouyang60

-- A duplicate-free list of integers represents a finite set. The Boolean
-- relation is true for forbidden pairs (only its restriction to A x B matters).
def degree (A : List Int) (R : Int → Int → Bool) (b : Int) : Nat :=
  (A.filter (fun a => R a b)).length

def restricted (A B : List Int) (R : Int → Int → Bool) : List Int :=
  (B.flatMap (fun b => (A.filter (fun a => !(R a b))).map (fun a => a+b))).eraseDups

def Conjecture110 : Prop :=
  ∀ (Δ : Nat) (A B : List Int) (R : Int → Int → Bool),
    1 ≤ Δ → A.Nodup → B.Nodup → B.length ≤ A.length →
    (∀ a b, R a b = true → a ∈ A ∧ b ∈ B) →
    (∀ b ∈ B, degree A R b ≤ Δ) →
    (A.length : Int) + B.length - 1 - (5 * Δ / 2 : Nat) ≤ (restricted A B R).length

-- A literal independent representation: the two inner holes are visible as
-- absent values in the list, and a relation defined by a membership test.
def A : List Int := [0,2,3,4,5,6,7,10,11,12,13,14,15,17]
def B : List Int := [0,1,2,3,4,5,6,7,8,9,10,11,12,13]
def D : List Int := [0,1,2,3,8,9,21,22,27,28,29,30]
def R (a b : Int) : Bool := A.contains a && B.contains b && D.contains (a+b)

theorem R_contained : ∀ a b, R a b = true → a ∈ A ∧ b ∈ B := by
  intro a b h
  simp [R] at h
  exact ⟨h.1.1, h.1.2⟩

theorem degree_nodup (X : List Int) (F : Int → Int → Bool) (b : Int)
    (h : X.Nodup) : (X.filter (fun a => F a b)).Nodup :=
  (List.filter_sublist).nodup h

theorem mem_restricted (X Y : List Int) (F : Int → Int → Bool) (z : Int) :
    z ∈ restricted X Y F ↔ ∃ a ∈ X, ∃ b ∈ Y, F a b = false ∧ a+b=z := by
  simp [restricted, List.mem_flatMap, List.mem_map, List.mem_filter]
  constructor
  · rintro ⟨b,hb,a,⟨ha,hf⟩,hz⟩
    exact ⟨a,ha,b,hb,hf,hz⟩
  · rintro ⟨a,ha,b,hb,hf,hz⟩
    exact ⟨b,hb,a,⟨ha,hf⟩,hz⟩

theorem erase_nodup (xs : List Int) : xs.eraseDups.Nodup := by
  match xs with
  | [] => simp
  | a :: as =>
    rw [List.eraseDups_cons, List.nodup_cons]
    constructor
    · simp [List.mem_eraseDups, List.mem_filter]
    · exact erase_nodup (as.filter fun b => !b == a)
termination_by xs.length
decreasing_by
  simp only [List.length_cons]
  exact Nat.lt_succ_of_le (List.length_filter_le _ _)

theorem restricted_nodup (X Y : List Int) (F : Int → Int → Bool) :
    (restricted X Y F).Nodup := by
  exact erase_nodup _

theorem A_nodup : A.Nodup := by decide
theorem B_nodup : B.Nodup := by decide
theorem sizes : A.length = 14 ∧ B.length = 14 := by decide
theorem degree_vector : B.map (degree A R) = List.replicate 14 3 := by decide
theorem degrees : ∀ b ∈ B, degree A R b ≤ 3 := by
  intro b hb
  have h : degree A R b ∈ B.map (degree A R) := List.mem_map.mpr ⟨b,hb,rfl⟩
  rw [degree_vector] at h
  have eq : degree A R b = 3 := (List.mem_replicate.mp h).2
  omega

theorem sumset_size : (restricted A B R).length = 19 := by decide

theorem literal_negation : ¬ Conjecture110 := by
  intro h
  have hc := h 3 A B R (by decide) A_nodup B_nodup (by decide) R_contained degrees
  rw [sizes.1, sizes.2, sumset_size] at hc
  omega

#print axioms R_contained
#print axioms degree_nodup
#print axioms mem_restricted
#print axioms restricted_nodup
#print axioms A_nodup
#print axioms B_nodup
#print axioms sizes
#print axioms degree_vector
#print axioms degrees
#print axioms sumset_size
#print axioms literal_negation

end Ouyang60
