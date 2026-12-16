import Std

namespace MedialSixHigh37

def choose2 (n : Nat) := n * (n - 1) / 2

def layerPenalty (k : Nat) : Int := Int.ofNat (choose2 (k+1)) - 2 * Int.ofNat k + 1

theorem layer_penalty_nonnegative (k : Fin 6) : 0 ≤ layerPenalty k.val := by decide +kernel +revert

theorem heavy_tangent (e : Fin 10) : 77 ≤ choose2 (13-e.val) + 11*e.val := by decide +kernel +revert

def ins (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y::ys => if x ≤ y then x::y::ys else y::ins x ys

def sort : List Nat → List Nat
  | [] => []
  | x::xs => ins x (sort xs)

def diag : List Nat := sort ((List.range 6).flatMap fun _ => List.range 13)
def edges : List Nat := sort ((List.range 6).flatMap fun _ => (List.range 13).flatMap fun i =>
  ((List.range 13).filter fun j => i < j).map fun j => i+j)

theorem diagonal_cost : (diag.take 13).sum = 8 := by decide +kernel
theorem offdiagonal_cost : (edges.take 78).sum = 342 := by decide +kernel
theorem split_cap : 9 * choose2 13 - 8 - 342 = 352 := by decide

theorem mass_cap (E P Q : Nat) (h : Q + 18 = 2*E + P) (hq : Q ≤ 45) : E ≤ 31 := by omega

theorem penalty_cap (E P Q L : Nat) (h : Q + 18 = 2*E+P) (hq : Q ≤ 45) (hl : L ≤ E) : 2*L+P ≤ 63 := by omega

theorem small_mass (M E : Nat) (h : 462 ≤ M+11*E) (hm : M ≤ 352) : 10 ≤ E := by omega

theorem low_mass_with_regret (M E : Nat) (h : 462 ≤ M+11*E) (hm : M ≤ 352) (hs : 3 ≤ 2*(352-M)) : 11 ≤ E := by omega

def maximum : List Nat → Nat
  | [] => 0
  | x::xs => max x (maximum xs)

theorem member_le_maximum (x : Nat) (xs : List Nat) (h : x ∈ xs) : x ≤ maximum xs := by
  induction xs with
  | nil => simp at h
  | cons y ys ih =>
    simp only [List.mem_cons] at h
    simp only [maximum]
    rcases h with he | he
    · subst y; exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih he) (Nat.le_max_right _ _)

inductive Choices : List (List Nat) → List Nat → Prop
  | nil : Choices [] []
  | cons {c cs w ws} : (w = 0 ∨ w ∈ c) → Choices cs ws → Choices (c::cs) (w::ws)

theorem weighted_class_bound (cs : List (List Nat)) (ws : List Nat)
    (h : Choices cs ws) : ws.sum ≤ (cs.map maximum).sum := by
  induction h with
  | nil => simp
  | @cons c cs w ws hw _ ih =>
    have hb : w ≤ maximum c := by
      rcases hw with he | he
      · simp [he]
      · exact member_le_maximum w c he
    simp only [List.sum_cons, List.map_cons]
    omega

-- Two rows with at least six star cells have nonstar coordinate maxima at
-- most three. The lower bound on their pair overlap uses a literal union cap.
theorem high_star_conflict (s t u v : Nat) (hs : 6 ≤ s) (ht : 6 ≤ t)
    (hs9 : s ≤ 9) (ht9 : t ≤ 9) (hu : u ≤ 15)
    (h : s + t + u + v = 38) : 9 < min s t + v := by omega

#print axioms layer_penalty_nonnegative
#print axioms heavy_tangent
#print axioms diagonal_cost
#print axioms offdiagonal_cost
#print axioms split_cap
#print axioms mass_cap
#print axioms penalty_cap
#print axioms small_mass
#print axioms low_mass_with_regret
#print axioms member_le_maximum
#print axioms weighted_class_bound
#print axioms high_star_conflict
end MedialSixHigh37
