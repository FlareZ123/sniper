import Std

/-! Finite certificate for the eight-cell Ferrers board (4,2,1,1).
All computations are decidable by Lean's kernel, with no external solver.
The definition of a rank-one certificate here is the standard sufficient
condition: for every vertex, an effective linearly equivalent divisor
with a chip at that vertex is obtained by a single subset firing.
-/
namespace HookSquare

def cell (v : Fin 8) : Nat × Nat :=
  match v.val with
  | 0 => (1,1)
  | 1 => (2,1)
  | 2 => (3,1)
  | 3 => (4,1)
  | 4 => (1,2)
  | 5 => (1,3)
  | 6 => (1,4)
  | _ => (2,2)

def adj (v w : Fin 8) : Bool :=
  (v != w) && ((cell v).1 == (cell w).1 || (cell v).2 == (cell w).2)

def divisor (v : Fin 8) : Int :=
  if v.val == 0 then 3 else if v.val == 7 then 1 else 0

def firingSet (s : Fin 3) (v : Fin 8) : Bool :=
  if s.val == 0 then false
  else if s.val == 1 then (cell v).1 == 1 || v.val == 7
  else (cell v).2 == 1 || v.val == 7

def fired (s : Fin 3) (v : Fin 8) : Int :=
  divisor v - (List.ofFn (fun w : Fin 8 =>
    if adj v w then (if firingSet s v then (1 : Int) else 0) -
      (if firingSet s w then 1 else 0) else 0)).sum

def degree (D : Fin 8 → Int) : Int := (List.ofFn D).sum

theorem divisor_degree : degree divisor = 4 := by decide

theorem effective_certificate : ∀ s : Fin 3, ∀ v : Fin 8, 0 ≤ fired s v := by decide

theorem rank_one_certificate : ∀ v : Fin 8, ∃ s : Fin 3, 1 ≤ fired s v := by decide

theorem fired_degree : ∀ s : Fin 3, degree (fired s) = 4 := by decide

def board : List (Nat × Nat) := List.ofFn cell

def Dxy (x y : Nat) : Nat := (board.filter fun c => c.1 != x && c.2 != y).length

theorem absent_test_cells : (2,3) ∉ board ∧ (3,2) ∉ board := by decide

theorem finite_min : ∀ x y : Fin 5,
    x.val > 1 → y.val > 1 → (x.val, y.val) ∉ board → 5 ≤ Dxy x.val y.val := by decide

theorem attainment : (3,2) ∉ board ∧ Dxy 3 2 = 5 := by decide

-- The coordinate 5 represents every coordinate beyond the board.
def clamp (x : Nat) : Fin 6 := ⟨min x 5, by omega⟩

theorem finite_min_clamped : ∀ x y : Fin 6,
    x.val > 1 → y.val > 1 → (x.val, y.val) ∉ board → 5 ≤ Dxy x.val y.val := by decide

theorem cell_clamp_x (v : Fin 8) (x : Nat) :
    ((cell v).1 == x) = ((cell v).1 == (clamp x).val) := by
  have h : (cell v).1 ≤ 4 := by
    have H : ∀ w : Fin 8, (cell w).1 ≤ 4 := by decide
    exact H v
  by_cases hx : x ≤ 5
  · simp [clamp, Nat.min_eq_left hx]
  · have h5 : 5 ≤ x := by omega
    have hn : (cell v).1 ≠ x := by omega
    have hm : (cell v).1 ≠ 5 := by omega
    simp only [clamp, Nat.min_eq_right h5]
    rw [beq_eq_false_iff_ne.mpr hn, beq_eq_false_iff_ne.mpr hm]

theorem cell_clamp_y (v : Fin 8) (y : Nat) :
    ((cell v).2 == y) = ((cell v).2 == (clamp y).val) := by
  have h : (cell v).2 ≤ 4 := by
    have H : ∀ w : Fin 8, (cell w).2 ≤ 4 := by decide
    exact H v
  by_cases hy : y ≤ 5
  · simp [clamp, Nat.min_eq_left hy]
  · have h5 : 5 ≤ y := by omega
    have hn : (cell v).2 ≠ y := by omega
    have hm : (cell v).2 ≠ 5 := by omega
    simp only [clamp, Nat.min_eq_right h5]
    rw [beq_eq_false_iff_ne.mpr hn, beq_eq_false_iff_ne.mpr hm]

theorem Dxy_clamp (x y : Nat) : Dxy x y = Dxy (clamp x).val (clamp y).val := by
  unfold Dxy
  congr 1
  apply List.filter_congr
  intro c hc
  obtain ⟨v, rfl⟩ := List.mem_ofFn.mp hc
  simp only [bne, cell_clamp_x v x, cell_clamp_y v y]

theorem predicted_min (x y : Nat) (hx : x > 1) (hy : y > 1)
    (hab : (x,y) ∉ board) : 5 ≤ Dxy x y := by
  have hcx : (clamp x).val > 1 := by
    change min x 5 > 1
    omega
  have hcy : (clamp y).val > 1 := by
    change min y 5 > 1
    omega
  have hcab : ((clamp x).val,(clamp y).val) ∉ board := by
    intro h
    obtain ⟨v,hv⟩ := List.mem_ofFn.mp h
    have ex : (cell v).1 = (clamp x).val := congrArg Prod.fst hv
    have ey : (cell v).2 = (clamp y).val := congrArg Prod.snd hv
    have ex' : (cell v).1 = x := beq_iff_eq.mp ((cell_clamp_x v x).trans (beq_iff_eq.mpr ex))
    have ey' : (cell v).2 = y := beq_iff_eq.mp ((cell_clamp_y v y).trans (beq_iff_eq.mpr ey))
    apply hab
    exact List.mem_ofFn.mpr ⟨v, Prod.ext ex' ey'⟩
  rw [Dxy_clamp]
  exact finite_min_clamped (clamp x) (clamp y) hcx hcy hcab

#print axioms predicted_min
#print axioms divisor_degree
#print axioms effective_certificate
#print axioms rank_one_certificate
#print axioms finite_min_clamped
#print axioms cell_clamp_x

end HookSquare
