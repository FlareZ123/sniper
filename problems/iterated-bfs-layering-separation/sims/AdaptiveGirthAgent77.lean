import Std

/-! The finite incidence-budget core of the adaptive high-girth descent.
The graph-specific hypotheses (nested losses and the two-predecessor lemma)
are supplied by the analytic proof; this file checks their counting consequence.
No external libraries or native decision procedures. -/
namespace AdaptiveGirthAgent77

def fsum : (n : Nat) -> (Fin n -> Nat) -> Nat
  | 0, _ => 0
  | n+1, f => f 0 + fsum n (fun i => f i.succ)

theorem fsum_zero (n : Nat) : fsum n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [fsum, ih]

theorem fsum_const (n c : Nat) : fsum n (fun _ => c) = n*c := by
  induction n with
  | zero => simp [fsum]
  | succ n ih => simp [fsum, ih, Nat.succ_mul, Nat.add_comm]

theorem fsum_add {n : Nat} (f g : Fin n -> Nat) :
    fsum n (fun i => f i + g i) = fsum n f + fsum n g := by
  induction n with
  | zero => simp [fsum]
  | succ n ih =>
    simp only [fsum]
    rw [ih]
    omega

theorem fsum_mono {n : Nat} (f g : Fin n -> Nat) (h : ∀ i, f i ≤ g i) :
    fsum n f ≤ fsum n g := by
  induction n with
  | zero => simp [fsum]
  | succ n ih =>
    simp only [fsum]
    exact Nat.add_le_add (h 0) (ih _ _ (fun i => h i.succ))

theorem fsum_swap (m n : Nat) (f : Fin m -> Fin n -> Nat) :
    fsum m (fun i => fsum n (f i)) = fsum n (fun j => fsum m (fun i => f i j)) := by
  induction m with
  | zero => simp [fsum, fsum_zero]
  | succ m ih =>
    simp only [fsum]
    rw [ih (fun i => f i.succ)]
    rw [fsum_add]

def indicator (b : Bool) : Nat := if b then 1 else 0

theorem point_charge (good exceptional : Bool) (loss : Nat)
    (h : 1 + indicator (good && !exceptional) ≤ loss) :
    1 + indicator good ≤ loss + indicator (good && exceptional) := by
  cases good <;> cases exceptional <;> simp [indicator] at * <;> omega

/-- If every individual survives all t steps and starts with degree at most a,
then the double-predecessor condition forces many exceptional incidences.
The good-step count is global, not chosen separately for each survivor. -/
theorem adaptive_incidence {a t n q l : Nat}
    (good : Fin t -> Bool)
    (exceptional : Fin t -> Fin n -> Bool)
    (lost : Fin t -> Fin n -> Nat)
    (step : ∀ i j, 1 + indicator (good i && !exceptional i j) ≤ lost i j)
    (degree : ∀ j, fsum t (fun i => lost i j) ≤ a)
    (row : ∀ i, fsum n (fun j => indicator (good i && exceptional i j)) ≤ l)
    (many : a+q ≤ t + fsum t (fun i => indicator (good i))) :
    n*q ≤ t*l := by
  have perSurvivor (j : Fin n) :
      q ≤ fsum t (fun i => indicator (good i && exceptional i j)) := by
    have H := fsum_mono (fun i => 1 + indicator (good i))
      (fun i => lost i j + indicator (good i && exceptional i j))
      (fun i => point_charge (good i) (exceptional i j) (lost i j) (step i j))
    rw [fsum_add, fsum_add, fsum_const] at H
    have D := degree j
    omega
  have lower := fsum_mono (fun _ : Fin n => q)
      (fun j => fsum t (fun i => indicator (good i && exceptional i j))) perSurvivor
  have upper := fsum_mono
      (fun i => fsum n (fun j => indicator (good i && exceptional i j)))
      (fun _ : Fin t => l) row
  rw [fsum_const] at lower upper
  rw [fsum_swap t n (fun i j => indicator (good i && exceptional i j))] at upper
  exact Nat.le_trans lower upper

/-- The selected chain can spend fewer than a/16 large-loss steps;
there are at least floor(a/4) forced exceptions per final survivor. -/
theorem floor_budget (a g : Nat) (ha : 16 ≤ a)
    (hg : 3*a/4 ≤ g + a/16) :
    a + a/4 ≤ 3*a/4 + g := by omega

theorem survivor_depth (a : Nat) (ha : 16 ≤ a) :
    a/16 ≤ a/8 ∧ a/8 ≤ a - (3*a/4 + a/8) := by omega

theorem concrete_incidence {a n l : Nat} (ha : 16 ≤ a)
    (good : Fin (3*a/4) -> Bool)
    (exceptional : Fin (3*a/4) -> Fin n -> Bool)
    (lost : Fin (3*a/4) -> Fin n -> Nat)
    (step : ∀ i j, 1 + indicator (good i && !exceptional i j) ≤ lost i j)
    (degree : ∀ j, fsum (3*a/4) (fun i => lost i j) ≤ a)
    (row : ∀ i, fsum n (fun j => indicator (good i && exceptional i j)) ≤ l)
    (many : 3*a/4 ≤ fsum (3*a/4) (fun i => indicator (good i)) + a/16) :
    n*(a/4) ≤ (3*a/4)*l := by
  exact adaptive_incidence good exceptional lost step degree row (floor_budget a _ ha many)

#print axioms fsum_swap
#print axioms adaptive_incidence
#print axioms floor_budget
#print axioms survivor_depth
#print axioms concrete_incidence
end AdaptiveGirthAgent77
