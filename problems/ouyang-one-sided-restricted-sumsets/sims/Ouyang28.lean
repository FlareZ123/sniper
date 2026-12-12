import Std

namespace Ouyang28

def oneSidedDegree (A : List Int) (R : Int → Int → Bool) (b : Int) : Nat :=
  (A.filter (fun a => R a b)).length

def restrictedSum (A B : List Int) (R : Int → Int → Bool) : List Int :=
  (B.flatMap (fun b => (A.filter (fun a => !(R a b))).map (fun a => a+b))).eraseDups

-- Explicit bridge to the mathematical set-builder definition.
theorem mem_restricted (A B : List Int) (R : Int → Int → Bool) (t : Int) :
    t ∈ restrictedSum A B R ↔
    ∃ b ∈ B, ∃ a ∈ A, R a b = false ∧ a+b=t := by
  simp [restrictedSum, List.mem_flatMap, List.mem_map, List.mem_filter, and_assoc]

theorem nodup_eraseDups_int (l : List Int) : l.eraseDups.Nodup := by
  cases l with
  | nil => simp
  | cons a as =>
    rw [List.eraseDups_cons, List.nodup_cons]
    constructor
    · simp
    · exact nodup_eraseDups_int (as.filter (fun b => !(b == a)))
termination_by l.length
decreasing_by
  simp_wf
  have := List.length_filter_le (fun b : Int => !(b == a)) as
  omega

theorem restricted_nodup (A B : List Int) (R : Int → Int → Bool) :
    (restrictedSum A B R).Nodup := nodup_eraseDups_int _

theorem degree_nodup (A : List Int) (R : Int → Int → Bool) (b : Int) (h : A.Nodup) :
    (A.filter (fun a => R a b)).Nodup := h.filter _

def originalConjecture : Prop :=
  ∀ (A B : List Int) (R : Int → Int → Bool) (D : Nat),
    A.Nodup → B.Nodup → A ≠ [] → B ≠ [] → B.length ≤ A.length → 1 ≤ D →
    (∀ b ∈ B, oneSidedDegree A R b ≤ D) →
    (A.length : Int) + (B.length : Int) - 1 - ((5*(D : Int))/2) ≤ (restrictedSum A B R).length

def A : List Int := [0,2,3,4,5,6,7,10,11,12,13,14,15,17]
def B : List Int := [0,1,2,3,4,5,6,7,8,9,10,11,12,13]
def bad : List Int := [0,1,2,3,8,9,21,22,27,28,29,30]
def R (a b : Int) : Bool := A.contains a && B.contains b && bad.contains (a+b)

theorem exact_A : A.Nodup ∧ A.length = 14 := by decide
theorem exact_B : B.Nodup ∧ B.length = 14 := by decide
theorem exact_restricted : (restrictedSum A B R).length = 19 := by decide
theorem exact_degrees : B.map (oneSidedDegree A R) = List.replicate 14 3 := by decide

theorem degree_bound : ∀ b ∈ B, oneSidedDegree A R b ≤ 3 := by
  have h : B.all (fun b => decide (oneSidedDegree A R b ≤ 3)) = true := by decide
  intro b hb
  exact of_decide_eq_true (List.all_eq_true.mp h b hb)

theorem relation_inside (a b : Int) : R a b = true → a ∈ A ∧ b ∈ B := by
  intro h
  simp [R] at h
  exact ⟨h.1.1, h.1.2⟩

theorem original_counterexample : ¬ originalConjecture := by
  intro h
  have hh := h A B R 3 exact_A.1 exact_B.1 (by decide) (by decide) (by decide) (by decide) degree_bound
  have hn : ¬ ((A.length : Int) + (B.length : Int) - 1 - ((5*(3 : Int))/2) ≤ (restrictedSum A B R).length) := by decide
  exact hn hh

#print axioms mem_restricted
#print axioms restricted_nodup
#print axioms degree_nodup
#print axioms exact_A
#print axioms exact_B
#print axioms exact_restricted
#print axioms exact_degrees
#print axioms degree_bound
#print axioms relation_inside
#print axioms original_counterexample
end Ouyang28
