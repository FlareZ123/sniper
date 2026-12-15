import CodeBlock112

namespace CodeFourier112
open CodeBlock112

/-! Exact finite algebra used in the modular Fourier strengthening.
The real/complex analytic estimates and probabilistic union bounds in the
manuscript are not claimed to be formalized. -/

theorem neutral_imaginary : ∀ i : Fin 6,
    qAfter (fun _ => 1) (fun _ _ => 0) i.val = 1 := by decide

theorem neutral_imaginary_first :
    phaseChange (fun _ => 1) (fun _ _ => 0) = (0,0) := by decide

-- A neutral imaginary left block multiplies the cross-pair phase by -i.
-- The off-diagonal entry B is a bit; q(x+y)=q(x)+q(y)+2B(x,y).
theorem imaginary_cross_phase : ∀ b : Fin 2,
    (rePhase (1 + 2*b.val), imPhase (1 + 2*b.val)) =
      (0, -(rePhase (2*b.val))) := by decide

-- Equal radical restrictions have sum zero in F2. In particular neither
-- left-left nor right-right pairs are active when the radical character is nonzero.
def active {d : Nat} (lam l₁ l₂ : Fin d → Bool) : Prop :=
  ∀ j, Bool.xor (l₁ j) (l₂ j) = lam j

theorem no_same_restriction {d : Nat} (lam l : Fin d → Bool)
    (h : ∃ j, lam j = true) : ¬ active lam l l := by
  obtain ⟨j,hj⟩ := h
  intro a
  have ha := a j
  simp [hj] at ha

theorem opposite_restrictions_active {d : Nat} (lam : Fin d → Bool) :
    active lam lam (fun _ => false) := by
  intro j
  simp [Bool.xor]

-- The mixed difference is the exact Boolean bilinear coefficient.
theorem boolean_interpolation (f : Bool → Bool → Int) (a b : Bool) :
    f a b = f false false +
      (if a then f true false - f false false else 0) +
      (if b then f false true - f false false else 0) +
      (if a && b then f true true - f true false - f false true + f false false else 0) := by
  cases a <;> cases b <;> simp <;> omega

-- The modular distance triangle inequality used in the row-separation argument.
private theorem bmod_abs_small (z : Int) (p : Nat) (hp : 0 < p)
    (hl : -(p : Int) < z) (hu : z < p) :
    (z.bmod p).natAbs ≤ z.natAbs := by
  by_cases h₁ : z < -(p / 2 : Nat)
  · have hL : -(p / 2 : Nat) ≤ z + p := by omega
    have hU : z + p < ((p + 1) / 2 : Nat) := by omega
    have he : z.bmod p = z + p := by
      rw [← Int.add_bmod_right z p, Int.bmod_eq_of_le hL hU]
    rw [he]
    omega
  · by_cases h₂ : z < ((p + 1) / 2 : Nat)
    · rw [Int.bmod_eq_of_le (by omega) h₂]
      exact Nat.le_refl _
    · have hL : -(p / 2 : Nat) ≤ z - p := by omega
      have hU : z - p < ((p + 1) / 2 : Nat) := by omega
      have he : z.bmod p = z - p := by
        rw [← Int.sub_bmod_right z p, Int.bmod_eq_of_le hL hU]
      rw [he]
      omega

theorem modular_triangle (x y : Int) (p : Nat) (hp : 0 < p) :
    ((x-y).bmod p).natAbs ≤ (x.bmod p).natAbs + (y.bmod p).natAbs := by
  rw [Int.sub_bmod]
  have hxL := Int.le_bmod (x := x) hp
  have hxU := Int.bmod_lt (x := x) hp
  have hyL := Int.le_bmod (x := y) hp
  have hyU := Int.bmod_lt (x := y) hp
  exact Nat.le_trans (bmod_abs_small _ _ hp (by omega) (by omega)) (Int.natAbs_sub_le _ _)

-- If the modular row difference is far, at least one of two projections
-- must be farther than half the threshold. Count this implication across rows.
def bit (b : Bool) : Nat := if b then 1 else 0

def countD (rows : List (Bool × Bool × Bool)) : Nat := (rows.map (fun x => bit x.1)).sum
def countU (rows : List (Bool × Bool × Bool)) : Nat := (rows.map (fun x => bit x.2.1)).sum
def countV (rows : List (Bool × Bool × Bool)) : Nat := (rows.map (fun x => bit x.2.2)).sum

theorem far_count_le (rows : List (Bool × Bool × Bool))
    (h : ∀ r ∈ rows, r.1 = true → r.2.1 = true ∨ r.2.2 = true) :
    countD rows ≤ countU rows + countV rows := by
  induction rows with
  | nil => decide
  | cons r rs ih =>
    have ht := ih (fun q hq => h q (by simp [hq]))
    have hr := h r (by simp)
    have hh : bit r.1 ≤ bit r.2.1 + bit r.2.2 := by
      rcases r with ⟨a,b,c⟩
      cases a <;> cases b <;> cases c <;> simp_all [bit]
    simp [countD, countU, countV] at *
    omega

theorem incompatible_bad_rows (rows : List (Bool × Bool × Bool)) (g : Nat)
    (h : ∀ r ∈ rows, r.1 = true → r.2.1 = true ∨ r.2.2 = true)
    (hd : g ≤ countD rows) (hu : 4 * countU rows < g)
    (hv : 4 * countV rows < g) : False := by
  have := far_count_le rows h
  omega

-- For the actual modular row projections, take the three booleans from
-- distance of the difference, and twice the two individual distances.
def projectionRow (x y : Int) (p t : Nat) : Bool × Bool × Bool :=
  (decide (t < ((x-y).bmod p).natAbs),
   decide (t < 2*(x.bmod p).natAbs),
   decide (t < 2*(y.bmod p).natAbs))

theorem projection_row_implication (x y : Int) (p t : Nat) (hp : 0 < p) :
    (projectionRow x y p t).1 = true →
      (projectionRow x y p t).2.1 = true ∨ (projectionRow x y p t).2.2 = true := by
  simp [projectionRow]
  have h := modular_triangle x y p hp
  omega

-- Two-dimensional frequency shells in centered residues: the difference of
-- the squares of consecutive odd side lengths is precisely 8r.
theorem shell_size (r : Nat) (hr : 0 < r) : (2*r+1)^2 - (2*r-1)^2 = 8*r := by
  cases r with
  | zero => omega
  | succ r =>
    change (2*(r+1)+1)^2 - (2*(r+1)-1)^2 = 8*(r+1)
    have h : 2*(r+1)-1 = 2*r+1 := by omega
    rw [h]
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.add_mul, Nat.mul_add]
    omega

end CodeFourier112

#print axioms CodeFourier112.neutral_imaginary
#print axioms CodeFourier112.neutral_imaginary_first
#print axioms CodeFourier112.imaginary_cross_phase
#print axioms CodeFourier112.no_same_restriction
#print axioms CodeFourier112.opposite_restrictions_active
#print axioms CodeFourier112.boolean_interpolation
#print axioms CodeFourier112.modular_triangle
#print axioms CodeFourier112.far_count_le
#print axioms CodeFourier112.incompatible_bad_rows
#print axioms CodeFourier112.projection_row_implication
#print axioms CodeFourier112.shell_size
