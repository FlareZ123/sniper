import Std

set_option warningAsError true
namespace AutomatonPhase100

-- Literal deterministic reading. The alphabet true/false is a/b.
def read {Q : Type} (step : Q → Bool → Q) (r : Q) (w : List Bool) : Q :=
  w.foldl step r

theorem read_append {Q : Type} (step : Q → Bool → Q) (r : Q) (x y : List Bool) :
    read step r (x ++ y) = read step (read step r x) y := by
  simp [read, List.foldl_append]

theorem read_cons {Q : Type} (step : Q → Bool → Q) (r : Q) (a : Bool) (x : List Bool) :
    read step r (a :: x) = read step (step r a) x := rfl

theorem loops_concat {Q : Type} (step : Q → Bool → Q) (r : Q)
    (ws : List (List Bool)) (h : ∀ w ∈ ws, read step r w = r) :
    read step r ws.flatten = r := by
  induction ws with
  | nil => rfl
  | cons w ws ih =>
    simp only [List.flatten_cons, read_append]
    rw [h w (by simp)]
    exact ih (fun v hv => h v (by simp [hv]))

theorem a_preserves {Q : Type} (step : Q → Bool → Q) (H : Q → Prop)
    (ha : ∀ x, H (step x true) ↔ H x) (x : Q) (n : Nat) :
    H (read step x (List.replicate n true)) ↔ H x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [List.replicate_succ, read_cons, ih, ha]

theorem outside_gap_cannot_have_boundary {Q : Type} (step : Q → Bool → Q)
    (H : Q → Prop) (r : Q) (ha : ∀ x, H (step x true) ↔ H x) (hr : H r)
    (ws : List (List Bool)) (hloops : ∀ w ∈ ws, read step r w = r)
    (pre : List Bool) (g : Nat) (hout : ¬ H (read step r pre))
    (heq : ws.flatten = pre ++ List.replicate g true) : False := by
  have hroot := loops_concat step r ws hloops
  rw [heq, read_append] at hroot
  have hh : H (read step (read step r pre) (List.replicate g true)) := by rw [hroot]; exact hr
  have h := (a_preserves step H ha (read step r pre) g).mp hh
  exact hout h

theorem one_b_no_loop {Q : Type} (step : Q → Bool → Q) (H : Q → Prop) (r : Q)
    (ha : ∀ x, H (step x true) ↔ H x) (hb : ∀ x, H x → ¬ H (step x false))
    (hr : H r) (i j : Nat) :
    read step r (List.replicate i true ++ [false] ++ List.replicate j true) ≠ r := by
  intro heq
  simp only [List.append_assoc, List.cons_append, List.nil_append, read_append, read_cons] at heq
  have hinside := (a_preserves step H ha r i).mpr hr
  have houtside := hb _ hinside
  apply houtside
  apply (a_preserves step H ha _ j).mp
  rw [heq]
  exact hr

#print axioms read_append
#print axioms loops_concat
#print axioms a_preserves
#print axioms outside_gap_cannot_have_boundary
#print axioms one_b_no_loop
end AutomatonPhase100
