import Bounds34
import Recurrence34

namespace AntiRamseyAsymmetric34
open AntiRamsey34 AntiRamseyRecurrence34

-- The row-mask colour function always yields an actual three-colouring of unordered pairs.
theorem rowColour_lt (a0 a1 : Array Nat) (a b : Nat) : rowColour a0 a1 a b < 3 := by
  unfold rowColour
  dsimp
  split <;> (try omega)
  split <;> omega

def rowFin (a0 a1 : Array Nat) : Colouring := fun a b =>
  ⟨rowColour a0 a1 a b, rowColour_lt a0 a1 a b⟩

theorem rowFin_sym (a0 a1 : Array Nat) : Symmetric (rowFin a0 a1) := by
  intro a b
  apply Fin.ext
  simp [rowFin,rowColour,Nat.min_comm a b,Nat.max_comm a b]

theorem strict_of_le_nodup (S : List Nat) (hle : S.Pairwise (· ≤ ·))
    (hn : S.Nodup) : S.Pairwise (· < ·) := by
  induction S with
  | nil => exact List.Pairwise.nil
  | cons x xs ih =>
    rw [List.pairwise_cons] at hle ⊢
    rw [List.nodup_cons] at hn
    refine ⟨?_,ih hle.2 hn.2⟩
    intro y hy
    have h := hle.1 y hy
    have hne : x ≠ y := by
      intro e; subst y; exact hn.1 hy
    omega

def missing (f : Colouring) (c : Col) (a b : Nat) : Bool := decide (f a b ≠ c)

theorem pairCombine (f : Colouring) (c : Col) (T : List Nat)
    (hlt : T.Pairwise (· < ·)) (hmiss : T.Pairwise (fun a b => f a b ≠ c)) :
    T.Pairwise (fun a b => a < b ∧ missing f c a b = true) := by
  induction T with
  | nil => exact List.Pairwise.nil
  | cons x xs ih =>
    rw [List.pairwise_cons] at hlt hmiss ⊢
    exact ⟨fun y hy => ⟨hlt.1 y hy, by simp [missing,hmiss.1 y hy]⟩, ih hlt.2 hmiss.2⟩

theorem asymmetricChecks (n : Nat) (f : Colouring) (t : Threshold)
    (hs : Symmetric f)
    (h : ∀ c : Col, hasClique (missing f c) (t c) (List.range n) = false) :
    validOn f (List.range n) t := by
  intro c S hn hm hl hp
  let T := S.mergeSort (fun a b => decide (a ≤ b))
  have p : T.Perm S := List.mergeSort_perm S _
  have hle : T.Pairwise (· ≤ ·) := by
    have hsort := List.pairwise_mergeSort (le := fun (a b : Nat) => decide (a ≤ b))
      (by intro a b c hab hbc; simp at hab hbc ⊢; omega)
      (by intro a b; simp; omega) S
    simpa [T] using hsort
  have hlt : T.Pairwise (· < ·) := strict_of_le_nodup T hle (p.nodup_iff.mpr hn)
  have hmiss : T.Pairwise (fun a b => f a b ≠ c) :=
    (p.pairwise_iff (fun {x y} hxy => by simpa [hs y x] using hxy)).mpr hp
  have hcomb := pairCombine f c T hlt hmiss
  have hh := hasClique_complete (missing f c) T (List.range n)
    (fun x hx => hm x (p.mem_iff.mp hx)) hcomb
  rw [p.length_eq,hl,h c] at hh
  contradiction

def witness14 : Colouring := rowFin
  #[8226, 8225, 1888, 6400, 672, 23, 7172, 12816, 1036, 8340, 324, 12360, 2248, 2691]
  #[840, 4116, 12290, 9233, 5130, 2240, 545, 2336, 2689, 321, 8216, 416, 22, 1036]

theorem witness14_sym : Symmetric witness14 := rowFin_sym _ _

theorem witness14_valid : validOn witness14 (List.range 14) (triple 5 5 4) := by
  apply asymmetricChecks 14 witness14 _ witness14_sym
  intro c
  rcases col_cases c with h | h | h <;> subst c <;> decide

theorem lower554 : ∃ f : Colouring, Symmetric f ∧ validOn f (List.range 14) (triple 5 5 4) :=
  ⟨witness14,witness14_sym,witness14_valid⟩

#print axioms lower554
#print axioms asymmetricChecks
end AntiRamseyAsymmetric34
