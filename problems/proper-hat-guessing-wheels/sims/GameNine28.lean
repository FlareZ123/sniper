import Std
import FiniteCycle28

namespace GameNine28
set_option maxHeartbeats 0
set_option linter.unusedSimpArgs false
set_option maxRecDepth 10000
abbrev Pal := Fin 9
abbrev Mat := Pal → Pal → Bool

def b (v : Bool) : Nat := if v then 1 else 0
def s (f : Pal → Nat) : Nat := f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8

theorem idx (x : Pal) : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 ∨ x=6 ∨ x=7 ∨ x=8 := by
  have h : ∀ x : Pal, x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 ∨ x=6 ∨ x=7 ∨ x=8 := by decide
  exact h x

theorem b_le (v : Bool) : b v ≤ 1 := by cases v <;> decide
theorem b_not (v : Bool) : b (!v) + b v = 1 := by cases v <;> decide
theorem b_eq_zero (v : Bool) : b v = 0 ↔ v = false := by cases v <;> decide
theorem b_eq_one (v : Bool) : b v = 1 ↔ v = true := by cases v <;> decide
theorem b_and (v w : Bool) : b (v && w) = b v * b w := by cases v <;> cases w <;> decide

theorem s_mono (f g : Pal → Nat) (h : ∀ x, f x ≤ g x) : s f ≤ s g := by
  unfold s
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3; have h4 := h 4
  have h5 := h 5; have h6 := h 6; have h7 := h 7; have h8 := h 8
  omega

theorem s_add (f g : Pal → Nat) : s (fun x => f x + g x) = s f + s g := by unfold s; dsimp only; omega
theorem s_const (k : Nat) : s (fun _ => k) = 9*k := by unfold s; dsimp only; omega
theorem s_mul_l (k : Nat) (f : Pal → Nat) : s (fun x => k*f x) = k*s f := by unfold s; simp only [Nat.mul_add]
theorem s_mul_r (k : Nat) (f : Pal → Nat) : s (fun x => f x*k) = s f*k := by unfold s; simp only [Nat.add_mul]
theorem s_swap (f : Pal → Pal → Nat) : s (fun x => s (f x)) = s (fun y => s (fun x => f x y)) := by unfold s; dsimp only; omega

theorem s_eq_lb (f : Pal → Nat) (k : Nat) (h : ∀ x, k ≤ f x) (hS : s f ≤ 9*k) : ∀ x, f x = k := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3; have h4 := h 4
  have h5 := h 5; have h6 := h 6; have h7 := h 7; have h8 := h 8
  unfold s at hS
  intro x
  rcases idx x with hx|hx|hx|hx|hx|hx|hx|hx|hx <;> rw [hx] <;> omega

theorem s_eq_ub (f : Pal → Nat) (k : Nat) (h : ∀ x, f x ≤ k) (hS : 9*k ≤ s f) : ∀ x, f x = k := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3; have h4 := h 4
  have h5 := h 5; have h6 := h 6; have h7 := h 7; have h8 := h 8
  unfold s at hS
  intro x
  rcases idx x with hx|hx|hx|hx|hx|hx|hx|hx|hx <;> rw [hx] <;> omega

def row (A : Mat) (x : Pal) := s (fun y => b (A x y))
def col (A : Mat) (y : Pal) := s (fun x => b (A x y))
def mul (A B : Mat) (x z : Pal) := s (fun y => b (A x y) * b (B y z))
def zeroDiag (A : Mat) := ∀ x, A x x = false
def reg (A : Mat) (r : Nat) := (∀ x, row A x = r) ∧ (∀ y, col A y = r)
def compl (A : Mat) : Mat := fun x y => decide (x ≠ y) && !A x y

theorem total_eq (A : Mat) : s (row A) = s (col A) := s_swap _
theorem row_mul (A B : Mat) (x : Pal) : s (mul A B x) = s (fun y => b (A x y) * row B y) := by
  unfold mul row
  rw [s_swap (fun z y => b (A x y) * b (B y z))]
  apply congrArg s
  funext y
  exact s_mul_l _ _
theorem col_mul (A B : Mat) (z : Pal) : s (fun x => mul A B x z) = s (fun y => col A y * b (B y z)) := by
  unfold mul col
  rw [s_swap (fun x y => b (A x y) * b (B y z))]
  apply congrArg s
  funext y
  exact s_mul_r _ _

theorem s_diag (x : Pal) : s (fun y => b (decide (x = y))) = 1 := by
  have h : ∀ x : Pal, s (fun y => b (decide (x=y))) = 1 := by decide
  exact h x

theorem s_diag' (y : Pal) : s (fun x => b (decide (x = y))) = 1 := by
  have h : ∀ y : Pal, s (fun x => b (decide (x=y))) = 1 := by decide
  exact h y

theorem compl_bit (A : Mat) (h : zeroDiag A) (x y : Pal) : b (A x y) + b (compl A x y) + b (decide (x=y)) = 1 := by
  by_cases e : x=y
  · subst y; simp [compl, h x, b]
  · simp [compl, e]; have := b_not (A x y); simp [b] at *; omega

theorem row_compl (A : Mat) (h : zeroDiag A) (x : Pal) : row A x + row (compl A) x = 8 := by
  have eq : s (fun y => b (A x y) + b (compl A x y) + b (decide (x=y))) = s (fun _ => 1) := by
    apply congrArg s; funext y; exact compl_bit A h x y
  rw [s_add, s_add, s_const, s_diag] at eq
  unfold row; omega

theorem col_compl (A : Mat) (h : zeroDiag A) (y : Pal) : col A y + col (compl A) y = 8 := by
  have eq : s (fun x => b (A x y) + b (compl A x y) + b (decide (x=y))) = s (fun _ => 1) := by
    apply congrArg s; funext x; exact compl_bit A h x y
  rw [s_add, s_add, s_const, s_diag'] at eq
  unfold col; omega

theorem compl_reg (A : Mat) (h : zeroDiag A) (hr : reg A r) : reg (compl A) (8-r) := by
  constructor
  · intro x; have := row_compl A h x; have := hr.1 x; omega
  · intro y; have := col_compl A h y; have := hr.2 y; omega

structure Strategy where
  L : Pal → Pal → Bool
  M2 : Pal → Pal → Pal → Bool
  M3 : Pal → Pal → Pal → Bool
  M4 : Pal → Pal → Pal → Bool
  R : Pal → Pal → Bool

def valid (S : Strategy) : Prop :=
  (∀ y, s (fun x => b (S.L y x)) ≤ 1) ∧
  (∀ x z, s (fun y => b (S.M2 x z y)) ≤ 4) ∧
  (∀ x z, s (fun y => b (S.M3 x z y)) ≤ 2) ∧
  (∀ x z, s (fun y => b (S.M4 x z y)) ≤ 1) ∧
  (∀ x, s (fun y => b (S.R x y)) ≤ 4)

def wins (S : Strategy) : Prop := ∀ w x y z t : Pal,
  w≠x → x≠y → y≠z → z≠t →
  S.L x w = true ∨ S.M2 w y x = true ∨ S.M3 x z y = true ∨ S.M4 y t z = true ∨ S.R z t = true

def first (S : Strategy) : Mat := fun x y => decide (x≠y) && !S.L y x

def step (A : Mat) (M : Pal → Pal → Pal → Bool) : Mat := fun y z =>
  decide (y≠z) && decide (∃ x : Pal, A x y = true ∧ M x z y = false)

def A1 (S : Strategy) := first S
def A2 (S : Strategy) := step (A1 S) S.M2
def A3 (S : Strategy) := step (A2 S) S.M3
def A4 (S : Strategy) := step (A3 S) S.M4

theorem step_iff (A : Mat) (M : Pal → Pal → Pal → Bool) (y z : Pal) :
  step A M y z = true ↔ y≠z ∧ ∃ x : Pal, A x y = true ∧ M x z y = false := by simp [step]

theorem first_iff (S : Strategy) (x y : Pal) : first S x y = true ↔ x≠y ∧ S.L y x = false := by simp [first]

theorem first_diag (S : Strategy) : zeroDiag (first S) := by intro x; simp [first]
theorem step_diag (A : Mat) (M : Pal → Pal → Pal → Bool) : zeroDiag (step A M) := by intro x; simp [step]

theorem first_lb (S : Strategy) (hv : valid S) : ∀ y, 7 ≤ col (A1 S) y := by
  intro y
  have hpoint : ∀ x, 1 ≤ b (A1 S x y) + b (S.L y x) + b (decide (x=y)) := by
    intro x; by_cases h : x=y
    · subst x; simp [A1, first, b]
    · cases e : S.L y x <;> simp [A1, first, h, e, b]
  have hs := s_mono (fun _ => 1) (fun x => b (A1 S x y) + b (S.L y x) + b (decide (x=y))) hpoint
  rw [s_const, s_add, s_add, s_diag'] at hs
  have hl := hv.1 y
  unfold col; omega

theorem step_cap (A : Mat) (M : Pal → Pal → Pal → Bool) (k : Nat)
    (hv : ∀ x z, s (fun y => b (M x z y)) ≤ k) : ∀ x z, mul A (compl (step A M)) x z ≤ k := by
  intro x z
  apply Nat.le_trans _ (hv x z)
  apply s_mono
  intro y
  cases ha : A x y <;> cases hb : compl (step A M) y z
  all_goals try simp [ha,hb,b]
  have hb2 : y≠z ∧ step A M y z = false := by simpa [compl] using hb
  obtain ⟨hneq, hn⟩ := hb2
  cases hm : M x z y
  · have hh := (step_iff A M y z).2 ⟨hneq, x, ha, hm⟩
    rw [hn] at hh; contradiction
  · simp [hm,b]

theorem end_ub (S : Strategy) (hv : valid S) (hw : wins S) : ∀ x, row (A4 S) x ≤ 4 := by
  intro z
  apply Nat.le_trans _ (hv.2.2.2.2 z)
  apply s_mono
  intro t
  cases h : A4 S z t
  · simp [h,b]
  · obtain ⟨hzt,y,h3,h4m⟩ := (step_iff _ _ _ _).1 h
    obtain ⟨hyz,x,h2,h3m⟩ := (step_iff _ _ _ _).1 h3
    obtain ⟨hxy,w,h1,h2m⟩ := (step_iff _ _ _ _).1 h2
    obtain ⟨hwx,hLm⟩ := (first_iff _ _ _).1 h1
    have H := hw w x y z t hwx hxy hyz hzt
    simp [hLm,h2m,h3m,h4m] at H
    simp [h,H,b]


theorem col_prod_lower (A B : Mat) (r : Nat) (hc : ∀ y, r ≤ col A y) (z : Pal) :
  r * col B z ≤ s (fun x => mul A B x z) := by
  rw [col_mul]
  unfold col
  rw [← s_mul_l]
  apply s_mono
  intro y
  exact Nat.mul_le_mul_right _ (hc y)

theorem row_prod_exact (A B : Mat) (d : Nat) (hr : ∀ y, row B y = d) (x : Pal) :
  s (mul A B x) = row A x * d := by
  rw [row_mul]
  simp only [hr]
  unfold row
  exact s_mul_r _ _

theorem col_prod_exact (A B : Mat) (r : Nat) (hc : ∀ y, col A y = r) (z : Pal) :
  s (fun x => mul A B x z) = r * col B z := by
  rw [col_mul]
  simp only [hc]
  unfold col
  exact s_mul_l _ _

theorem cap_row (A B : Mat) (k : Nat) (h : ∀ x z, mul A B x z ≤ k) (x : Pal) : s (mul A B x) ≤ 9*k := by
  rw [← s_const]; exact s_mono _ _ (h x)
theorem cap_col (A B : Mat) (k : Nat) (h : ∀ x z, mul A B x z ≤ k) (z : Pal) : s (fun x => mul A B x z) ≤ 9*k := by
  rw [← s_const]; exact s_mono _ _ (fun x => h x z)

theorem forward (A B : Mat) (r t k : Nat) (hd : zeroDiag B)
    (hc : ∀ y, r ≤ col A y) (hcap : ∀ x z, mul A (compl B) x z ≤ k)
    (hnum : 9*k < r*(9-t)) : ∀ z, t ≤ col B z := by
  intro z
  have h1 := col_prod_lower A (compl B) r hc z
  have h2 := cap_col A (compl B) k hcap z
  have h3 := col_compl B hd z
  by_cases hn : t ≤ col B z
  · exact hn
  · have h4 : 9-t ≤ col (compl B) z := by omega
    have h5 := Nat.mul_le_mul_left r h4
    omega

theorem reg_of_bounds (A : Mat) (r : Nat) (hcl : ∀ y, r ≤ col A y) (hru : ∀ x, row A x ≤ r) : reg A r := by
  have hl := s_mono (fun _ => r) (col A) hcl
  rw [s_const, ← total_eq] at hl
  have hu := s_mono (row A) (fun _ => r) hru
  rw [s_const, total_eq] at hu
  exact ⟨s_eq_ub (row A) r hru hl, s_eq_lb (col A) r hcl hu⟩

theorem backward (A B : Mat) (r t k : Nat) (hd : zeroDiag B)
    (hc : ∀ y, r ≤ col A y) (hcap : ∀ x z, mul A (compl B) x z ≤ k)
    (hr : reg B t) (hnum : 9*k < (r+1)*(8-t)) : reg A r := by
  apply reg_of_bounds A r hc
  intro x
  have h1 := row_prod_exact A (compl B) (8-t) (compl_reg B hd hr).1 x
  have h2 := cap_row A (compl B) k hcap x
  by_cases hn : row A x ≤ r
  · exact hn
  · have h3 : r+1 ≤ row A x := by omega
    have h4 := Nat.mul_le_mul_right (8-t) h3
    omega

theorem four_regular (S : Strategy) (hv : valid S) (hw : wins S) :
    reg (A1 S) 7 ∧ reg (A2 S) 3 ∧ reg (A3 S) 2 ∧ reg (A4 S) 4 := by
  have d2 : zeroDiag (A2 S) := step_diag _ _
  have d3 : zeroDiag (A3 S) := step_diag _ _
  have d4 : zeroDiag (A4 S) := step_diag _ _
  have c2 : ∀ x z, mul (A1 S) (compl (A2 S)) x z ≤ 4 := step_cap _ _ 4 hv.2.1
  have c3 : ∀ x z, mul (A2 S) (compl (A3 S)) x z ≤ 2 := step_cap _ _ 2 hv.2.2.1
  have c4 : ∀ x z, mul (A3 S) (compl (A4 S)) x z ≤ 1 := step_cap _ _ 1 hv.2.2.2.1
  have l1 := first_lb S hv
  have l2 := forward (A1 S) (A2 S) 7 3 4 d2 l1 c2 (by decide)
  have l3 := forward (A2 S) (A3 S) 3 2 2 d3 l2 c3 (by decide)
  have l4 := forward (A3 S) (A4 S) 2 4 1 d4 l3 c4 (by decide)
  have r4 := reg_of_bounds (A4 S) 4 l4 (end_ub S hv hw)
  have r3 := backward (A3 S) (A4 S) 2 4 1 d4 l3 c4 r4 (by decide)
  have r2 := backward (A2 S) (A3 S) 3 2 2 d3 l2 c3 r3 (by decide)
  have r1 := backward (A1 S) (A2 S) 7 3 4 d2 l1 c2 r2 (by decide)
  exact ⟨r1,r2,r3,r4⟩

def neg (A : Mat) : Mat := fun x y => !A x y

theorem row_neg (A : Mat) (x : Pal) : row A x + row (neg A) x = 9 := by
  unfold row
  rw [← s_add, ← (show s (fun _ => 1) = 9 by decide)]
  apply congrArg s
  funext y
  exact Nat.add_comm _ _ |>.trans (b_not _)

theorem col_neg (A : Mat) (y : Pal) : col A y + col (neg A) y = 9 := by
  unfold col
  rw [← s_add, ← (show s (fun _ => 1) = 9 by decide)]
  apply congrArg s
  funext x
  exact Nat.add_comm _ _ |>.trans (b_not _)

theorem neg_reg (A : Mat) (r : Nat) (hr : reg A r) : reg (neg A) (9-r) := by
  constructor
  · intro x; have := row_neg A x; have := hr.1 x; omega
  · intro y; have := col_neg A y; have := hr.2 y; omega

theorem mul_neg_left (A B : Mat) (x z : Pal) : mul A B x z + mul (neg A) B x z = col B z := by
  unfold mul col
  rw [← s_add]
  apply congrArg s
  funext y
  unfold neg
  cases h : A x y <;> simp [h,b]

theorem mul_neg_right (A B : Mat) (x z : Pal) : mul A B x z + mul A (neg B) x z = row A x := by
  unfold mul row
  rw [← s_add]
  apply congrArg s
  funext y
  unfold neg
  cases h : B y z <;> simp [h,b]

def slack (U V : Mat) : Prop :=
  reg U 2 ∧ reg V 4 ∧ (∀ x z, mul U V x z ≤ 1)

def diagOne (A : Mat) := ∀ x, A x x = true

theorem neg_compl_diag (A : Mat) : diagOne (neg (compl A)) := by intro x; simp [neg,compl]

theorem neg_compl_off (A : Mat) (x y : Pal) (h : x≠y) : neg (compl A) x y = A x y := by simp [neg,compl,h]

/-- The literal game implies the three incidence identities and all regularities. -/
theorem literal_to_incidence (S : Strategy) (hv : valid S) (hw : wins S) :
    let D := neg (A1 S)
    let C := neg (compl (A2 S))
    let H := neg (compl (A3 S))
    slack D C ∧ diagOne C ∧ reg (A2 S) 3 ∧ zeroDiag (A2 S) ∧
    reg H 3 ∧ diagOne H ∧ (∀ x z, mul (A2 S) H x z = 1) ∧
    slack (A3 S) (compl (A4 S)) ∧ zeroDiag (A3 S) := by
  dsimp only
  obtain ⟨r1,r2,r3,r4⟩ := four_regular S hv hw
  have d2 : zeroDiag (A2 S) := step_diag _ _
  have d3 : zeroDiag (A3 S) := step_diag _ _
  have d4 : zeroDiag (A4 S) := step_diag _ _
  have c2 : ∀ x z, mul (A1 S) (compl (A2 S)) x z ≤ 4 := step_cap _ _ 4 hv.2.1
  have c3 : ∀ x z, mul (A2 S) (compl (A3 S)) x z ≤ 2 := step_cap _ _ 2 hv.2.2.1
  have c4 : ∀ x z, mul (A3 S) (compl (A4 S)) x z ≤ 1 := step_cap _ _ 1 hv.2.2.2.1
  have br2 := compl_reg (A2 S) d2 r2
  have br3 := compl_reg (A3 S) d3 r3
  have br4 := compl_reg (A4 S) d4 r4
  have dr := neg_reg (A1 S) 7 r1
  have cr := neg_reg (compl (A2 S)) 5 br2
  have hr := neg_reg (compl (A3 S)) 6 br3
  refine ⟨⟨dr,cr,?_⟩,neg_compl_diag _,r2,d2,hr,neg_compl_diag _,?_,⟨r3,br4,c4⟩,d3⟩
  · intro x z
    have e1 := mul_neg_left (A1 S) (compl (A2 S)) x z
    have e2 := mul_neg_right (neg (A1 S)) (compl (A2 S)) x z
    have e3 := br2.2 z
    have e4 := dr.1 x
    have e5 := c2 x z
    omega
  · intro x z
    have e1 := row_prod_exact (A2 S) (compl (A3 S)) 6 br3.1 x
    rw [r2.1 x] at e1
    have e2 := s_eq_ub (mul (A2 S) (compl (A3 S)) x) 2 (c3 x) (by omega) z
    have e3 := mul_neg_right (A2 S) (compl (A3 S)) x z
    have e4 := r2.1 x
    omega

#print axioms four_regular
#print axioms literal_to_incidence


/-- Cardinality lemmas for Boolean supports. -/
def count (f : Pal → Bool) : Nat := s (fun x => b (f x))

theorem exists_true (f : Pal → Bool) (h : 0 < count f) : ∃ x, f x = true := by
  by_cases e : ∃ x, f x = true
  · exact e
  · have he : ∀ x, f x = false := by intro x; cases hx : f x <;> simp [hx]; exact e ⟨x,hx⟩
    unfold count at h
    simp only [he,b,Bool.false_eq_true,ite_false,s_const] at h
    omega

theorem count_remove (f : Pal → Bool) (a : Pal) (ha : f a = true) :
    count (fun x => f x && decide (x≠a)) + 1 = count f := by
  have h : s (fun x => b (f x && decide (x≠a)) + b (decide (x=a))) = count f := by
    apply congrArg s
    funext x
    by_cases e : x=a
    · subst x; simp [ha,b]
    · simp [e,b]
  rw [s_add,s_diag'] at h
  exact h

theorem count_one (f : Pal → Bool) (h : count f = 1) : ∃ a, ∀ x, f x = true ↔ x=a := by
  obtain ⟨a,ha⟩ := exists_true f (by omega)
  have he := count_remove f a ha
  have h0 : count (fun x => f x && decide (x≠a)) = 0 := by omega
  have hh := s_eq_lb (fun x => b (f x && decide (x≠a))) 0 (fun _ => Nat.zero_le _) (by exact Nat.le_of_eq h0)
  refine ⟨a,fun x => ⟨?_,?_⟩⟩
  · intro hx
    by_cases e : x=a
    · exact e
    · have hhh := hh x; simp [hx,e,b] at hhh
  · intro e; subst x; exact ha

theorem count_two (f : Pal → Bool) (h : count f = 2) : ∃ a c, a≠c ∧ ∀ x, f x = true ↔ x=a ∨ x=c := by
  obtain ⟨a,ha⟩ := exists_true f (by omega)
  have he := count_remove f a ha
  obtain ⟨c,hc⟩ := count_one (fun x => f x && decide (x≠a)) (by omega)
  have hc' := (hc c).2 rfl
  have hca : c≠a := by simpa [ha] using (show c≠a from by
    have H : f c=true ∧ c≠a := by simpa using hc'
    exact H.2)
  refine ⟨a,c,Ne.symm hca,fun x => ?_⟩
  by_cases e : x=a
  · subst x; simp [ha]
  · simpa [e] using hc x

def defect (U V : Mat) : Mat := fun x z => decide (mul U V x z = 0)

theorem defect_bit (U V : Mat) (h : slack U V) (x z : Pal) :
    mul U V x z + b (defect U V x z) = 1 := by
  have hh := h.2.2 x z
  by_cases e : mul U V x z=0 <;> simp [defect,e,b] <;> omega

theorem defect_reg (U V : Mat) (h : slack U V) : reg (defect U V) 1 := by
  constructor
  · intro x
    have he := row_prod_exact U V 4 h.2.1.1 x
    rw [h.1.1 x] at he
    have hh : s (fun z => mul U V x z + b (defect U V x z)) = s (fun _ => 1) := by
      apply congrArg s; funext z; exact defect_bit U V h x z
    rw [s_add,s_const] at hh
    unfold row; omega
  · intro z
    have he := col_prod_exact U V 2 h.1.2 z
    rw [h.2.1.2 z] at he
    have hh : s (fun x => mul U V x z + b (defect U V x z)) = s (fun _ => 1) := by
      apply congrArg s; funext x; exact defect_bit U V h x z
    rw [s_add,s_const] at hh
    unfold col; omega

theorem slack_distinct_rows (U V : Mat) (h : slack U V) (x y : Pal) (he : ∀ z, U x z = U y z) : x=y := by
  obtain ⟨z,hz⟩ := count_one (defect U V x) ((defect_reg U V h).1 x)
  have h0 : defect U V x z = true := (hz z).2 rfl
  obtain ⟨w,hw⟩ := count_one (fun t => defect U V t z) ((defect_reg U V h).2 z)
  have h1 : mul U V x z = mul U V y z := by unfold mul; apply congrArg s; funext t; rw [he t]
  have h2 : defect U V y z = true := by simpa [defect,← h1] using h0
  exact ((hw x).1 h0).trans (((hw y).1 h2).symm)

/-- Each row gives one unordered pair of vertices. -/
def adj (U : Mat) (a c : Pal) : Prop := a≠c ∧ ∃ x, U x a = true ∧ U x c = true

theorem adj_symm {U : Mat} {a c : Pal} : adj U a c → adj U c a := by
  rintro ⟨hne,x,ha,hc⟩; exact ⟨Ne.symm hne,x,hc,ha⟩

theorem slack_two_neighbors (U V : Mat) (h : slack U V) (a : Pal) :
    ∃ c d, c≠d ∧ ∀ v, adj U a v ↔ v=c ∨ v=d := by
  obtain ⟨r,t,hrt,hr⟩ := count_two (fun x => U x a) (h.1.2 a)
  obtain ⟨p,q,hpq,hp⟩ := count_two (U r) (h.1.1 r)
  obtain ⟨m,n,hmn,hm⟩ := count_two (U t) (h.1.1 t)
  have hr' := (hp a).1 ((hr r).2 (Or.inl rfl))
  have ht' := (hm a).1 ((hr t).2 (Or.inr rfl))
  have pair_r : ∃ c, a≠c ∧ ∀ v, U r v=true ↔ v=a ∨ v=c := by
    rcases hr' with e|e
    · exact ⟨q,e ▸ hpq,fun v => by simpa [e] using hp v⟩
    · exact ⟨p,e ▸ Ne.symm hpq,fun v => by simpa [e,or_comm] using hp v⟩
  have pair_t : ∃ d, a≠d ∧ ∀ v, U t v=true ↔ v=a ∨ v=d := by
    rcases ht' with e|e
    · exact ⟨n,e ▸ hmn,fun v => by simpa [e] using hm v⟩
    · exact ⟨m,e ▸ Ne.symm hmn,fun v => by simpa [e,or_comm] using hm v⟩
  obtain ⟨c,hac,hc⟩ := pair_r
  obtain ⟨d,had,hd⟩ := pair_t
  have hcd : c≠d := by
    intro e
    subst d
    apply hrt
    apply slack_distinct_rows U V h
    intro z
    have ee : U r z = true ↔ U t z = true := (hc z).trans (hd z).symm
    cases e1 : U r z <;> cases e2 : U t z <;> simp_all
  refine ⟨c,d,hcd,fun v => ⟨?_,?_⟩⟩
  · rintro ⟨hav,x,hxa,hxv⟩
    rcases (hr x).1 hxa with e|e
    · subst x; rcases (hc v).1 hxv with e|e
      · exact False.elim (hav e.symm)
      · exact Or.inl e
    · subst x; rcases (hd v).1 hxv with e|e
      · exact False.elim (hav e.symm)
      · exact Or.inr e
  · rintro (e|e)
    · subst v; exact ⟨hac,r,(hc a).2 (Or.inl rfl),(hc c).2 (Or.inr rfl)⟩
    · subst v; exact ⟨had,t,(hd a).2 (Or.inl rfl),(hd d).2 (Or.inr rfl)⟩

#print axioms slack_two_neighbors


/-- Every row has a column whose unique zero is at that row. -/
theorem slack_unique_zero (U V : Mat) (h : slack U V) (r : Pal) :
    ∃ z, ∀ t, mul U V t z = if t=r then 0 else 1 := by
  obtain ⟨z,hz⟩ := count_one (defect U V r) ((defect_reg U V h).1 r)
  have hz0 := (hz z).2 rfl
  obtain ⟨w,hw⟩ := count_one (fun t => defect U V t z) ((defect_reg U V h).2 z)
  have erw := (hw r).1 hz0
  subst w
  refine ⟨z,fun t => ?_⟩
  have e := defect_bit U V h t z
  by_cases et : t=r
  · subst t
    have hh := (hw r).2 rfl
    simp [hh,b] at e ⊢
    omega
  · have hh : defect U V t z = false := by cases hd : defect U V t z <;> simp [hd]; exact et ((hw t).1 hd)
    simp [et,hh,b] at e ⊢
    omega

def inside (U : Mat) (W : Pal → Bool) (r : Pal) : Bool :=
  decide (∃ v : Pal, U r v=true ∧ W v=true)

def closed (U : Mat) (W : Pal → Bool) : Prop :=
  ∀ r v w, U r v=true → U r w=true → W v=W w

theorem inside_eq (U : Mat) (W : Pal → Bool) (hc : closed U W) (r v : Pal) (hv : U r v=true) :
    inside U W r = W v := by
  cases h : W v
  · have hh : ¬ (∃ w : Pal, U r w=true ∧ W w=true) := by
      rintro ⟨w,hw,hh⟩
      have he := hc r v w hv hw
      simp [h,hh] at he
    simp [inside,hh]
  · simp [inside]
    exact ⟨v,hv,h⟩

theorem weighted_col (U : Mat) (W : Pal → Bool) (h : reg U 2) (hc : closed U W) (v : Pal) :
    s (fun r => b (inside U W r) * b (U r v)) = b (W v) * 2 := by
  have he : (fun r => b (inside U W r) * b (U r v)) = (fun r => b (W v) * b (U r v)) := by
    funext r
    cases hv : U r v
    · simp [hv,b]
    · rw [inside_eq U W hc r v hv]
  rw [he,s_mul_l]
  exact congrArg (fun t => b (W v)*t) (h.2 v)

theorem weighted_prod (U V : Mat) (W : Pal → Bool) (h : reg U 2) (hc : closed U W) (z : Pal) :
    s (fun r => b (inside U W r) * mul U V r z) = 2*s (fun v => b (W v)*b (V v z)) := by
  calc
    _ = s (fun r => s (fun v => b (inside U W r) * b (U r v) * b (V v z))) := by
      apply congrArg s
      funext r
      unfold mul
      rw [← s_mul_l]
      apply congrArg s; funext v; exact (Nat.mul_assoc ..).symm
    _ = s (fun v => s (fun r => b (inside U W r) * b (U r v) * b (V v z))) := s_swap _
    _ = s (fun v => 2 * (b (W v) * b (V v z))) := by
      apply congrArg s; funext v
      rw [s_mul_r,weighted_col U W h hc]
      ac_rfl
    _ = _ := s_mul_l _ _

theorem single_weight (f : Pal → Nat) (r : Pal) :
    s (fun t => f t * b (decide (t=r))) = f r := by
  have he : (fun t => f t * b (decide (t=r))) = (fun t => f r * b (decide (t=r))) := by
    funext t; by_cases e : t=r <;> simp [e,b]
  rw [he,s_mul_l,s_diag']; omega

theorem weighted_zero (U V : Mat) (W : Pal → Bool) (r z : Pal)
    (hz : ∀ t, mul U V t z = if t=r then 0 else 1) :
    s (fun t => b (inside U W t) * mul U V t z) + b (inside U W r) = count (inside U W) := by
  rw [← single_weight (fun t => b (inside U W t)) r, ← s_add]
  apply congrArg s; funext t; rw [hz t]
  by_cases e : t=r <;> simp [e,b]

/-- The incidence constraint rules out every nontrivial closed vertex cut.
    The proof compares parity with the unique missing edge on each side. -/
theorem slack_no_cut (U V : Mat) (h : slack U V) (W : Pal → Bool)
    (hc : closed U W) (ha : ∃ v, W v=true) (hb : ∃ v, W v=false) : False := by
  obtain ⟨v,hv⟩ := ha
  obtain ⟨w,hw⟩ := hb
  obtain ⟨r,hr⟩ := exists_true (fun t => U t v) (by change 0<col U v; rw [h.1.2 v]; decide)
  obtain ⟨t,ht⟩ := exists_true (fun t => U t w) (by change 0<col U w; rw [h.1.2 w]; decide)
  have hri := (inside_eq U W hc r v hr).trans hv
  have hti := (inside_eq U W hc t w ht).trans hw
  obtain ⟨z,hz⟩ := slack_unique_zero U V h r
  obtain ⟨u,hu⟩ := slack_unique_zero U V h t
  have e1 := weighted_zero U V W r z hz
  have e2 := weighted_zero U V W t u hu
  rw [weighted_prod U V W h.1 hc, hri] at e1
  rw [weighted_prod U V W h.1 hc, hti] at e2
  simp [b] at e1 e2
  omega

#print axioms slack_no_cut


/-- The path lemma produces an actual cyclic labelling, not just connectivity. -/
def TwoNeighbors (U : Mat) : Prop := ∀ a, ∃ c d, c≠d ∧ ∀ v, adj U a v ↔ v=c ∨ v=d

theorem two_cover (U : Mat) (h : TwoNeighbors U) (a c d v : Pal)
    (hcd : c≠d) (hc : adj U a c) (hd : adj U a d) (hv : adj U a v) : v=c ∨ v=d := by
  obtain ⟨p,q,hpq,hp⟩ := h a
  rcases (hp c).1 hc with e|e
  · have ed : d=q := by rcases (hp d).1 hd with f|f; exact False.elim (hcd (e.trans f.symm)); exact f
    simpa [e,ed] using (hp v).1 hv
  · have ed : d=p := by rcases (hp d).1 hd with f|f; exact f; exact False.elim (hcd (e.trans f.symm))
    simpa [e,ed,or_comm] using (hp v).1 hv

def path (U : Mat) (l : List Pal) : Prop :=
  l.Nodup ∧ ∀ i (hi : i+1<l.length), adj U l[i] l[i+1]

theorem path_len_le (U : Mat) (l : List Pal) (hp : path U l) : l.length ≤ 9 := by
  have h := List.Nodup.length_le_of_subset hp.1 (l₂ := List.finRange 9) (fun x _ => List.mem_finRange x)
  simpa using h

theorem path_three (U : Mat) (h : TwoNeighbors U) : ∃ l : List Pal, path U l ∧ l.length = 3 := by
  obtain ⟨c,d,hcd,hp⟩ := h 0
  have hc : adj U 0 c := (hp c).2 (Or.inl rfl)
  have hd : adj U 0 d := (hp d).2 (Or.inr rfl)
  refine ⟨[c,0,d],⟨?_,?_⟩,rfl⟩
  · simp [List.nodup_cons, hcd, hc.1, Ne.symm hc.1, hd.1]
  · intro i hi
    have e : i=0 ∨ i=1 := by simp at hi; omega
    rcases e with e|e
    · subst i; exact adj_symm hc
    · subst i; exact hd

theorem bounded_max (P : Nat → Prop) (B : Nat) (hb : ∀ n, P n → n≤B) (he : ∃ n, P n) :
    ∃ n, P n ∧ ∀ m, P m → m≤n := by
  induction B with
  | zero =>
    obtain ⟨n,hn⟩ := he
    exact ⟨n,hn,fun m hm => by have h := hb m hm; omega⟩
  | succ B ih =>
    by_cases h : P (B+1)
    · exact ⟨B+1,h,hb⟩
    · apply ih
      intro n hn
      have h1 := hb n hn
      by_cases e : n=B+1
      · subst n; exact False.elim (h hn)
      · omega

theorem maximal_path (U : Mat) (h : TwoNeighbors U) :
    ∃ l, path U l ∧ 3≤l.length ∧ ∀ l', path U l' → l'.length≤l.length := by
  obtain ⟨p,hp,hp3⟩ := path_three U h
  let P := fun n => ∃ l, path U l ∧ l.length=n
  have hb : ∀ n, P n → n≤9 := by
    rintro n ⟨l,hl,e⟩; rw [← e]; exact path_len_le U l hl
  obtain ⟨n,⟨l,hl,el⟩,hn⟩ := bounded_max P 9 hb ⟨3,p,hp,hp3⟩
  have h3 := hn 3 ⟨p,hp,hp3⟩
  exact ⟨l,hl,by omega,fun l' hl' => by have ht := hn l'.length ⟨l',hl',rfl⟩; omega⟩

theorem path_append (U : Mat) (l : List Pal) (h : path U l) (hn : 0<l.length)
    (e : Pal) (he : e ∉ l) (ha : adj U l[l.length-1] e) : path U (l++[e]) := by
  refine ⟨?_,?_⟩
  · apply List.nodup_append.mpr
    refine ⟨h.1,by simp,?_⟩
    intro a ha b hb eq
    have eb : b=e := by simpa using hb
    subst b; subst a; exact he ha
  · intro i hi
    have hlen : (l++[e]).length = l.length+1 := by simp
    by_cases hlt : i+1<l.length
    · rw [List.getElem_append_left (by omega : i<l.length),List.getElem_append_left hlt]
      exact h.2 i hlt
    · have hlast : i=l.length-1 := by omega
      rw [List.getElem_append_left (by omega : i<l.length),List.getElem_append_right (by omega : l.length≤i+1)]
      have ez : i+1-l.length=0 := by omega
      simp only [ez,List.getElem_cons_zero]
      simpa [hlast] using ha

theorem path_closes (U : Mat) (h : TwoNeighbors U) (l : List Pal) (hp : path U l)
    (hn : 3≤l.length) (hm : ∀ l', path U l' → l'.length≤l.length) :
    adj U l[l.length-1] l[0] := by
  let a := l[l.length-1]
  let c := l[l.length-2]
  have hc : adj U a c := by
    apply adj_symm
    have he := hp.2 (l.length-2) (by omega)
    have ee : l.length-2+1=l.length-1 := by omega
    simpa [a,c,ee] using he
  obtain ⟨p,q,hpq,hpq'⟩ := h a
  have he : ∃ e, adj U a e ∧ e≠c := by
    rcases (hpq' c).1 hc with e|e
    · exact ⟨q,(hpq' q).2 (Or.inr rfl),by intro eq; exact hpq (e.symm.trans eq.symm)⟩
    · exact ⟨p,(hpq' p).2 (Or.inl rfl),by intro eq; exact hpq (eq.trans e)⟩
  obtain ⟨e,hae,hec⟩ := he
  have hem : e∈l := by
    by_cases hm' : e∈l
    · exact hm'
    · have hh := hm (l++[e]) (path_append U l hp (by omega) e hm' hae)
      simp at hh
      omega
  obtain ⟨j,hj,hje⟩ := List.mem_iff_getElem.mp hem
  have hnotlast : j≠l.length-1 := by
    intro eq
    have ee : e=a := by simpa [a,eq] using hje.symm
    exact hae.1 ee.symm
  have hnotprev : j≠l.length-2 := by
    intro eq
    have ee : e=c := by simpa [c,eq] using hje.symm
    exact hec ee
  have hj0 : j=0 := by
    by_cases h0 : j=0
    · exact h0
    · have hleft := hp.2 (j-1) (by omega)
      have er : j-1+1=j := by omega
      have haL : adj U e l[j-1] := by
        apply adj_symm
        simpa [er,hje] using hleft
      have haR : adj U e l[j+1] := by
        have hh := hp.2 j (by omega)
        simpa [hje] using hh
      have hLR : l[j-1]≠l[j+1] := by
        intro eq
        have e' := hp.1.getElem_inj.mp eq
        omega
      have hthird := two_cover U h e l[j-1] l[j+1] a hLR haL haR (adj_symm hae)
      rcases hthird with el|er'
      · have ee : l.length-1=j-1 := hp.1.getElem_inj.mp el
        omega
      · have ee : l.length-1=j+1 := hp.1.getElem_inj.mp er'
        omega
  subst j
  simpa [a,hje] using hae

theorem path_cycle_closed (U : Mat) (h : TwoNeighbors U) (l : List Pal) (hp : path U l)
    (hn : 3≤l.length) (hc : adj U l[l.length-1] l[0]) : closed U (fun x => decide (x∈l)) := by
  have hnext : ∀ a v, a∈l → adj U a v → v∈l := by
    intro a v ha hav
    obtain ⟨j,hj,hja⟩ := List.mem_iff_getElem.mp ha
    by_cases h0 : j=0
    · subst j
      have h1 : 1<l.length := by omega
      have e1 : adj U a l[1] := by simpa [hja] using hp.2 0 h1
      have e2 : adj U a l[l.length-1] := by simpa [hja] using adj_symm hc
      have hne : l[1]≠l[l.length-1] := by intro eq; have e := hp.1.getElem_inj.mp eq; omega
      rcases two_cover U h a l[1] l[l.length-1] v hne e1 e2 hav with e|e
      · rw [e]; exact List.getElem_mem _
      · rw [e]; exact List.getElem_mem _
    · by_cases hend : j=l.length-1
      · have e1 : adj U a l[j-1] := by
          apply adj_symm
          have hh := hp.2 (j-1) (by omega)
          have he : j-1+1=j := by omega
          simpa [he,hja] using hh
        have e2 : adj U a l[0] := by simpa [← hend,hja] using hc
        have hne : l[j-1]≠l[0] := by intro eq; have e := hp.1.getElem_inj.mp eq; omega
        rcases two_cover U h a l[j-1] l[0] v hne e1 e2 hav with e|e
        · rw [e]; exact List.getElem_mem _
        · rw [e]; exact List.getElem_mem _
      · have e1 : adj U a l[j-1] := by
          apply adj_symm
          have hh := hp.2 (j-1) (by omega)
          have he : j-1+1=j := by omega
          simpa [he,hja] using hh
        have e2 : adj U a l[j+1] := by simpa [hja] using hp.2 j (by omega)
        have hne : l[j-1]≠l[j+1] := by intro eq; have e := hp.1.getElem_inj.mp eq; omega
        rcases two_cover U h a l[j-1] l[j+1] v hne e1 e2 hav with e|e
        · rw [e]; exact List.getElem_mem _
        · rw [e]; exact List.getElem_mem _
  intro r a v hra hrv
  by_cases e : a=v
  · subst v; rfl
  · have ha : adj U a v := ⟨e,r,hra,hrv⟩
    have hiff : a∈l ↔ v∈l := ⟨fun hm => hnext a v hm ha,fun hm => hnext v a hm (adj_symm ha)⟩
    simp [hiff]

/-- An arbitrary slack pair has a length-nine cycle listing all palette labels. -/
theorem slack_cycle (U V : Mat) (h : slack U V) :
    ∃ l : List Pal, ∃ hlen : l.length=9, path U l ∧ (∀ x : Pal, x∈l) ∧
      adj U (l[8]'(by omega)) (l[0]'(by omega)) := by
  have ht : TwoNeighbors U := slack_two_neighbors U V h
  obtain ⟨l,hp,hn,hm⟩ := maximal_path U ht
  have hc := path_closes U ht l hp hn hm
  have hclosed := path_cycle_closed U ht l hp hn hc
  have hall : ∀ x : Pal, x∈l := by
    intro x
    by_cases e : x∈l
    · exact e
    · exact False.elim (slack_no_cut U V h (fun x => decide (x∈l)) hclosed
        ⟨l[0],by simp [List.getElem_mem]⟩ ⟨x,by simp [e]⟩)
  have hupper := path_len_le U l hp
  have hlower : 9≤l.length := by
    simpa using List.Nodup.length_le_of_subset (List.nodup_finRange 9) (l₂ := l) (fun x _ => hall x)
  have hlen : l.length=9 := by omega
  refine ⟨l,hlen,hp,hall,?_⟩
  have ee : l.length-1=8 := by omega
  simpa [ee] using hc

#print axioms slack_cycle


/-- Relabelling preserves the finite sum, proved using the unique preimage of
    each colour rather than assuming any matrix symmetries. -/
theorem s_bij (f : Pal → Pal) (hi : Function.Injective f) (hs : Function.Surjective f) (g : Pal → Nat) :
    s (fun x => g (f x)) = s g := by
  have hpre : ∀ y, s (fun x => b (decide (y=f x))) = 1 := by
    intro y
    obtain ⟨x,hx⟩ := hs y
    have he : (fun t => b (decide (y=f t))) = (fun t => b (decide (x=t))) := by
      funext t
      have heq : y=f t ↔ x=t := by
        rw [← hx]; exact ⟨fun h => hi h,fun h => congrArg f h⟩
      simp [heq]
    rw [he,s_diag]
  calc
    _ = s (fun x => s (fun y => g y * b (decide (y=f x)))) := by
      apply congrArg s; funext x; exact (single_weight g (f x)).symm
    _ = s (fun y => s (fun x => g y * b (decide (y=f x)))) := s_swap _
    _ = s g := by
      apply congrArg s; funext y
      rw [s_mul_l,hpre]; omega

def relabel (f : Pal → Pal) (A : Mat) : Mat := fun x y => A (f x) (f y)

theorem reg_relabel (f : Pal → Pal) (hi : Function.Injective f) (hs : Function.Surjective f)
    (A : Mat) (k : Nat) (h : reg A k) : reg (relabel f A) k := by
  constructor
  · intro x; unfold row relabel; rw [s_bij f hi hs (fun y => b (A (f x) y))]; exact h.1 _
  · intro z; unfold col relabel; rw [s_bij f hi hs (fun x => b (A x (f z)))]; exact h.2 _

theorem mul_relabel (f : Pal → Pal) (hi : Function.Injective f) (hs : Function.Surjective f)
    (A B : Mat) (x z : Pal) : mul (relabel f A) (relabel f B) x z = mul A B (f x) (f z) := by
  unfold mul relabel
  exact s_bij f hi hs (fun y => b (A (f x) y) * b (B y (f z)))

theorem slack_relabel (f : Pal → Pal) (hi : Function.Injective f) (hs : Function.Surjective f)
    (U V : Mat) (h : slack U V) : slack (relabel f U) (relabel f V) := by
  refine ⟨reg_relabel f hi hs U 2 h.1,reg_relabel f hi hs V 4 h.2.1,?_⟩
  intro x z; rw [mul_relabel f hi hs]; exact h.2.2 _ _

def next (x : Pal) : Pal := ⟨(x.val+1)%9,by omega⟩

theorem cycle_relabel (U V : Mat) (h : slack U V) :
    ∃ f : Pal → Pal, Function.Injective f ∧ Function.Surjective f ∧ ∀ x, adj U (f x) (f (next x)) := by
  obtain ⟨l,hlen,hp,hall,hc⟩ := slack_cycle U V h
  let f : Pal → Pal := fun i => l[i.val]'(by have := i.isLt; omega)
  have hi : Function.Injective f := by
    intro a c h
    apply Fin.ext
    exact hp.1.getElem_inj.mp h
  have hs : Function.Surjective f := by
    intro x
    obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp (hall x)
    exact ⟨⟨i,by omega⟩,he⟩
  refine ⟨f,hi,hs,?_⟩
  intro x
  have hx := x.isLt
  by_cases e : x.val=8
  · have en : (next x).val=0 := by unfold next; simp [e]
    simpa [f,e,en] using hc
  · have hlt : x.val+1<9 := by omega
    have en : (next x).val=x.val+1 := Nat.mod_eq_of_lt hlt
    simpa [f,en] using hp.2 x.val (by omega)

theorem two_sum_lower (g : Pal → Nat) (a c : Pal) (h : a≠c) (ha : 1≤g a) (hc : 1≤g c) : 2≤s g := by
  have hpoint : ∀ v, b (decide (v=a)) + b (decide (v=c)) ≤ g v := by
    intro v
    by_cases ea : v=a
    · subst v; simpa [h,b] using ha
    · by_cases ec : v=c
      · subst v; simpa [Ne.symm h,b] using hc
      · simp [ea,ec,b]
  have he := s_mono _ _ hpoint
  rw [s_add,s_diag',s_diag'] at he
  exact he

theorem slack_independent (U V : Mat) (h : slack U V) (a c z : Pal) (ha : adj U a c) :
    ¬ (V a z=true ∧ V c z=true) := by
  rintro ⟨h1,h2⟩
  obtain ⟨hne,r,hra,hrc⟩ := ha
  have he := two_sum_lower (fun y => b (U r y)*b (V y z)) a c hne (by simp [hra,h1,b]) (by simp [hrc,h2,b])
  have hc := h.2.2 r z
  change 2≤mul U V r z at he
  omega

#print axioms cycle_relabel


/-- Bitmask bridge: all nine bits correspond exactly to the literal palette. -/
def piece (v : Bool) (i : Nat) : Nat := if v then 2^i else 0

def pack (g : Pal → Bool) : Nat :=
  piece (g 0) 0 ||| piece (g 1) 1 ||| piece (g 2) 2 ||| piece (g 3) 3 |||
  piece (g 4) 4 ||| piece (g 5) 5 ||| piece (g 6) 6 ||| piece (g 7) 7 ||| piece (g 8) 8

theorem piece_bit (v : Bool) (i j : Nat) : (piece v i).testBit j = (v && decide (i=j)) := by
  cases v <;> simp [piece,Nat.testBit_two_pow]

theorem pack_bit (g : Pal → Bool) (i : Pal) : (pack g).testBit i.val = g i := by
  unfold pack
  simp only [Nat.testBit_or,piece_bit]
  rcases idx i with e|e|e|e|e|e|e|e|e
  · subst i
    change ((g 0 && true) || (g 1 && false) || (g 2 && false) || (g 3 && false) || (g 4 && false) || (g 5 && false) || (g 6 && false) || (g 7 && false) || (g 8 && false)) = g 0
    simp
  · subst i
    change ((g 0 && false) || (g 1 && true) || (g 2 && false) || (g 3 && false) || (g 4 && false) || (g 5 && false) || (g 6 && false) || (g 7 && false) || (g 8 && false)) = g 1
    simp
  · subst i
    change ((g 0 && false) || (g 1 && false) || (g 2 && true) || (g 3 && false) || (g 4 && false) || (g 5 && false) || (g 6 && false) || (g 7 && false) || (g 8 && false)) = g 2
    simp
  · subst i
    change ((g 0 && false) || (g 1 && false) || (g 2 && false) || (g 3 && true) || (g 4 && false) || (g 5 && false) || (g 6 && false) || (g 7 && false) || (g 8 && false)) = g 3
    simp
  · subst i
    change ((g 0 && false) || (g 1 && false) || (g 2 && false) || (g 3 && false) || (g 4 && true) || (g 5 && false) || (g 6 && false) || (g 7 && false) || (g 8 && false)) = g 4
    simp
  · subst i
    change ((g 0 && false) || (g 1 && false) || (g 2 && false) || (g 3 && false) || (g 4 && false) || (g 5 && true) || (g 6 && false) || (g 7 && false) || (g 8 && false)) = g 5
    simp
  · subst i
    change ((g 0 && false) || (g 1 && false) || (g 2 && false) || (g 3 && false) || (g 4 && false) || (g 5 && false) || (g 6 && true) || (g 7 && false) || (g 8 && false)) = g 6
    simp
  · subst i
    change ((g 0 && false) || (g 1 && false) || (g 2 && false) || (g 3 && false) || (g 4 && false) || (g 5 && false) || (g 6 && false) || (g 7 && true) || (g 8 && false)) = g 7
    simp
  · subst i
    change ((g 0 && false) || (g 1 && false) || (g 2 && false) || (g 3 && false) || (g 4 && false) || (g 5 && false) || (g 6 && false) || (g 7 && false) || (g 8 && true)) = g 8
    simp

theorem piece_lt (v : Bool) (i : Nat) (hi : i<9) : piece v i < 2^9 := by
  cases v
  · simp [piece]
  · exact Nat.pow_lt_pow_right (by decide) hi

theorem pack_lt (g : Pal → Bool) : pack g < 512 := by
  change pack g < 2^9
  unfold pack
  repeat' apply Nat.or_lt_two_pow
  all_goals exact piece_lt _ _ (by decide)

theorem mask_count (m : Nat) : FiniteCycle28.count9 m = count (fun x => m.testBit x.val) := rfl

theorem pack_count (g : Pal → Bool) : FiniteCycle28.count9 (pack g) = count g := by
  rw [mask_count]
  have he : (fun x : Pal => (pack g).testBit x.val)=g := by funext x; exact pack_bit g x
  rw [he]

theorem finite_independent : ∀ m : Fin 512,
    FiniteCycle28.count9 m.val=4 →
    (∀ x : Pal, ¬ (m.val.testBit x.val=true ∧ m.val.testBit (next x).val=true)) →
    ∃ t : Pal, m.val=FiniteCycle28.independentMask t.val := by decide +kernel

theorem independent_four (g : Pal → Bool) (hc : count g=4)
    (hi : ∀ x : Pal, ¬ (g x=true ∧ g (next x)=true)) :
    ∃ t : Pal, ∀ x, g x=(FiniteCycle28.independentMask t.val).testBit x.val := by
  have hh : FiniteCycle28.count9 (pack g)=4 := (pack_count g).trans hc
  have hi' : ∀ x : Pal, ¬ ((pack g).testBit x.val=true ∧ (pack g).testBit (next x).val=true) := by
    intro x; simpa only [pack_bit] using hi x
  obtain ⟨t,ht⟩ := finite_independent ⟨pack g,pack_lt g⟩ hh hi'
  refine ⟨t,fun x => ?_⟩
  change pack g = _ at ht
  rw [← pack_bit g x,ht]

#print axioms independent_four


def cycBit (t x : Pal) : Bool := (FiniteCycle28.independentMask t.val).testBit x.val
def mult (p : Pal → Pal) (t : Pal) : Nat := count (fun z => decide (t=p z))

theorem row_multiplicities (C : Mat) (p : Pal → Pal) (hp : ∀ x z, C x z=cycBit (p z) x) (x : Pal) :
    row C x = s (fun t => b (cycBit t x) * mult p t) := by
  calc
    _ = s (fun z => b (cycBit (p z) x)) := by unfold row; simp only [hp]
    _ = s (fun z => s (fun t => b (cycBit t x) * b (decide (t=p z)))) := by
      apply congrArg s; funext z; exact (single_weight (fun t => b (cycBit t x)) (p z)).symm
    _ = s (fun t => s (fun z => b (cycBit t x) * b (decide (t=p z)))) := s_swap _
    _ = _ := by apply congrArg s; funext t; rw [s_mul_l]; rfl

/-- The row sums of the cyclic independent-set matrix uniquely determine
    all nine multiplicities. -/
theorem multiplicities_one (C : Mat) (p : Pal → Pal)
    (hp : ∀ x z, C x z=cycBit (p z) x) (hr : ∀ x, row C x=4) : ∀ t, mult p t=1 := by
  have h0 := (row_multiplicities C p hp 0).symm.trans (hr 0)
  change 1 * mult p 0 + 0 * mult p 1 + 0 * mult p 2 + 1 * mult p 3 + 0 * mult p 4 + 1 * mult p 5 + 0 * mult p 6 + 1 * mult p 7 + 0 * mult p 8 = 4 at h0
  simp only [Nat.zero_mul,Nat.one_mul,Nat.zero_add,Nat.add_zero] at h0
  have h1 := (row_multiplicities C p hp 1).symm.trans (hr 1)
  change 0 * mult p 0 + 1 * mult p 1 + 0 * mult p 2 + 0 * mult p 3 + 1 * mult p 4 + 0 * mult p 5 + 1 * mult p 6 + 0 * mult p 7 + 1 * mult p 8 = 4 at h1
  simp only [Nat.zero_mul,Nat.one_mul,Nat.zero_add,Nat.add_zero] at h1
  have h2 := (row_multiplicities C p hp 2).symm.trans (hr 2)
  change 1 * mult p 0 + 0 * mult p 1 + 1 * mult p 2 + 0 * mult p 3 + 0 * mult p 4 + 1 * mult p 5 + 0 * mult p 6 + 1 * mult p 7 + 0 * mult p 8 = 4 at h2
  simp only [Nat.zero_mul,Nat.one_mul,Nat.zero_add,Nat.add_zero] at h2
  have h3 := (row_multiplicities C p hp 3).symm.trans (hr 3)
  change 0 * mult p 0 + 1 * mult p 1 + 0 * mult p 2 + 1 * mult p 3 + 0 * mult p 4 + 0 * mult p 5 + 1 * mult p 6 + 0 * mult p 7 + 1 * mult p 8 = 4 at h3
  simp only [Nat.zero_mul,Nat.one_mul,Nat.zero_add,Nat.add_zero] at h3
  have h4 := (row_multiplicities C p hp 4).symm.trans (hr 4)
  change 1 * mult p 0 + 0 * mult p 1 + 1 * mult p 2 + 0 * mult p 3 + 1 * mult p 4 + 0 * mult p 5 + 0 * mult p 6 + 1 * mult p 7 + 0 * mult p 8 = 4 at h4
  simp only [Nat.zero_mul,Nat.one_mul,Nat.zero_add,Nat.add_zero] at h4
  have h5 := (row_multiplicities C p hp 5).symm.trans (hr 5)
  change 0 * mult p 0 + 1 * mult p 1 + 0 * mult p 2 + 1 * mult p 3 + 0 * mult p 4 + 1 * mult p 5 + 0 * mult p 6 + 0 * mult p 7 + 1 * mult p 8 = 4 at h5
  simp only [Nat.zero_mul,Nat.one_mul,Nat.zero_add,Nat.add_zero] at h5
  have h6 := (row_multiplicities C p hp 6).symm.trans (hr 6)
  change 1 * mult p 0 + 0 * mult p 1 + 1 * mult p 2 + 0 * mult p 3 + 1 * mult p 4 + 0 * mult p 5 + 1 * mult p 6 + 0 * mult p 7 + 0 * mult p 8 = 4 at h6
  simp only [Nat.zero_mul,Nat.one_mul,Nat.zero_add,Nat.add_zero] at h6
  have h7 := (row_multiplicities C p hp 7).symm.trans (hr 7)
  change 0 * mult p 0 + 1 * mult p 1 + 0 * mult p 2 + 1 * mult p 3 + 0 * mult p 4 + 1 * mult p 5 + 0 * mult p 6 + 1 * mult p 7 + 0 * mult p 8 = 4 at h7
  simp only [Nat.zero_mul,Nat.one_mul,Nat.zero_add,Nat.add_zero] at h7
  have h8 := (row_multiplicities C p hp 8).symm.trans (hr 8)
  change 0 * mult p 0 + 0 * mult p 1 + 1 * mult p 2 + 0 * mult p 3 + 1 * mult p 4 + 0 * mult p 5 + 1 * mult p 6 + 0 * mult p 7 + 1 * mult p 8 = 4 at h8
  simp only [Nat.zero_mul,Nat.one_mul,Nat.zero_add,Nat.add_zero] at h8
  intro t
  rcases idx t with e|e|e|e|e|e|e|e|e <;> subst t <;> omega

theorem mult_injective (p : Pal → Pal) (h : ∀ t, mult p t=1) : Function.Injective p := by
  intro x y he
  obtain ⟨z,hz⟩ := count_one (fun w => decide (p x=p w)) (h (p x))
  have hx := (hz x).1 (by simp)
  have hy := (hz y).1 (by simp [he])
  exact hx.trans hy.symm

theorem normalized_C (U C : Mat) (h : slack U C) (hd : diagOne C) :
    ∃ f p : Pal → Pal, Function.Injective f ∧ Function.Surjective f ∧ Function.Injective p ∧
      (∀ x z, relabel f C x z=cycBit (p z) x) ∧ (∀ z, cycBit (p z) z=true) := by
  obtain ⟨f,hfi,hfs,hcyc⟩ := cycle_relabel U C h
  have hreg := reg_relabel f hfi hfs C 4 h.2.1
  have hp : ∀ z, ∃ t, ∀ x, relabel f C x z=cycBit t x := by
    intro z
    apply independent_four (fun x => relabel f C x z) (hreg.2 z)
    intro x
    exact slack_independent U C h (f x) (f (next x)) (f z) (hcyc x)
  classical
  let p : Pal → Pal := fun z => Classical.choose (hp z)
  have hstart : ∀ x z, relabel f C x z=cycBit (p z) x := by intro x z; exact Classical.choose_spec (hp z) x
  have hm := multiplicities_one (relabel f C) p hstart hreg.1
  refine ⟨f,p,hfi,hfs,mult_injective p hm,hstart,?_⟩
  intro z
  rw [← hstart z z]
  exact hd (f z)

#print axioms normalized_C


/-- The normalized start map is represented by the certificate's list of Nats. -/
def startList (p : Pal → Pal) : List Nat := List.ofFn (fun z : Pal => (p z).val)
theorem startList_length (p : Pal → Pal) : (startList p).length=9 := by simp [startList]
theorem startList_get (p : Pal → Pal) (z : Pal) :
    (startList p)[z.val]?.getD 0=(p z).val := by
  have h : z.val < (startList p).length := by rw [startList_length]; exact z.isLt
  rw [List.getElem?_eq_getElem h]
  simp only [Option.getD_some,startList,List.getElem_ofFn]

theorem startList_nodup (p : Pal → Pal) (hi : Function.Injective p) : (startList p).Nodup := by
  apply List.pairwise_iff_getElem.mpr
  intro i j hI hJ hij e
  have hlen := startList_length p
  have hei : (startList p)[i]'hI = (p ⟨i,by omega⟩).val := by exact List.getElem_ofFn _
  have hej : (startList p)[j]'hJ = (p ⟨j,by omega⟩).val := by exact List.getElem_ofFn _
  have hh : (p ⟨i,by omega⟩).val = (p ⟨j,by omega⟩).val := hei.symm.trans (e.trans hej)
  have ee := hi (Fin.ext hh)
  have hh' : i=j := congrArg Fin.val ee
  omega

theorem startList_obstruction (p : Pal → Pal) (hi : Function.Injective p) (hd : ∀ z, cycBit (p z) z=true) :
    FiniteCycle28.obstruction (startList p)=true := by
  apply FiniteCycle28.normalized_obstruction (startList p) (startList_length p) (startList_nodup p hi)
  intro i hI
  have hi' : i<9 := by simpa [startList_length] using hI
  let z : Pal := ⟨i,hi'⟩
  have he : (startList p)[i]'hI = (p z).val := by exact List.getElem_ofFn _
  rw [he]
  exact ⟨(p z).isLt,hd z⟩

/-- A fold of OR-insertions sets exactly the indicated bits. -/
theorem fold_mask_bit (l : List Nat) (f : Nat → Bool) (m i : Nat) :
    (l.foldl (fun u z => if f z then u ||| (1 <<< z) else u) m).testBit i =
      (m.testBit i || l.any (fun z => f z && decide (z=i))) := by
  induction l generalizing m with
  | nil => simp
  | cons z l ih =>
    simp only [List.foldl_cons,ih,List.any_cons]
    cases hf : f z <;> simp [hf,Nat.testBit_or,Nat.one_shiftLeft,Nat.testBit_two_pow,Bool.or_assoc]

theorem any_range_bit (f : Nat → Bool) (i : Nat) (hi : i<9) :
    (List.range 9).any (fun z => f z && decide (z=i)) = f i := by
  apply Bool.eq_iff_iff.mpr
  rw [List.any_eq_true]
  constructor
  · rintro ⟨z,hz,hf⟩
    have he : f z=true ∧ z=i := by simpa using hf
    simpa [he.2] using he.1
  · intro h; exact ⟨i,List.mem_range.mpr hi,by simp [h]⟩

theorem rowMask_bit (p : Pal → Pal) (x y : Pal) :
    (FiniteCycle28.rowMask (startList p) x.val).testBit y.val =
      (decide (x≠y) && cycBit (p y) x) := by
  unfold FiniteCycle28.rowMask FiniteCycle28.palette
  rw [fold_mask_bit]
  simp only [Nat.zero_testBit,Bool.false_or]
  rw [any_range_bit _ _ y.isLt,startList_get p y]
  have he : (x.val != y.val) = decide (x≠y) := by
    apply Bool.eq_iff_iff.mpr
    simp only [bne_iff_ne,decide_eq_true_eq]
    exact ⟨fun h e => h (congrArg Fin.val e),fun h e => h (Fin.ext e)⟩
  rw [he]
  rfl

theorem rowMask_A2 (C A : Mat) (p : Pal → Pal)
    (hc : ∀ x z, C x z=cycBit (p z) x)
    (hd : zeroDiag A) (ho : ∀ x y, x≠y → C x y=A x y) (x y : Pal) :
    (FiniteCycle28.rowMask (startList p) x.val).testBit y.val=A x y := by
  rw [rowMask_bit,← hc x y]
  by_cases e : x=y
  · subst y; simp [hd x]
  · simp [e,ho x y e]

#print axioms rowMask_A2


def columnMask (H : Mat) (z : Pal) : Nat := pack (fun x => H x z)

theorem columnMask_bit (H : Mat) (z x : Pal) : (columnMask H z).testBit x.val=H x z := pack_bit _ _

theorem column_transversal (C A H : Mat) (p : Pal → Pal)
    (hc : ∀ x z, C x z=cycBit (p z) x)
    (hd : zeroDiag A) (ho : ∀ x y, x≠y → C x y=A x y)
    (hh : ∀ z, col H z=3) (hm : ∀ x z, mul A H x z=1) (z : Pal) :
    columnMask H z ∈ FiniteCycle28.exactTransversals (startList p) := by
  unfold FiniteCycle28.exactTransversals
  apply List.mem_filter.mpr
  constructor
  · rw [FiniteCycle28.triples_eq]
    apply List.mem_filter.mpr
    refine ⟨List.mem_range.mpr (pack_lt _),?_⟩
    have he : FiniteCycle28.count9 (columnMask H z)=3 := (pack_count _).trans (hh z)
    simp [he]
  · apply List.all_eq_true.mpr
    intro r hr
    obtain ⟨i,hi,he⟩ := List.mem_map.mp hr
    have hlt : i<9 := List.mem_range.mp hi
    let x : Pal := ⟨i,hlt⟩
    have hcount : FiniteCycle28.count9 (r &&& columnMask H z)=mul A H x z := by
      rw [← he,mask_count]
      unfold count mul
      apply congrArg s
      funext y
      dsimp only
      rw [Nat.testBit_and]
      change b ((FiniteCycle28.rowMask (startList p) x.val).testBit y.val && (columnMask H z).testBit y.val) = _
      rw [rowMask_A2 C A p hc hd ho x y,columnMask_bit,b_and]
    simp [hcount,hm x z]

theorem transversals_covered (p : Pal → Pal) (H : Mat)
    (hm : ∀ z, columnMask H z ∈ FiniteCycle28.exactTransversals (startList p)) (hd : diagOne H) :
    FiniteCycle28.covered (FiniteCycle28.exactTransversals (startList p))=true := by
  unfold FiniteCycle28.covered
  apply List.all_eq_true.mpr
  intro i hi
  let z : Pal := ⟨i,List.mem_range.mp hi⟩
  apply List.any_eq_true.mpr
  refine ⟨columnMask H z,hm z,?_⟩
  change (columnMask H z).testBit z.val=true
  rw [columnMask_bit,hd z]

theorem isolated_of_obstruction (p : Pal → Pal) (hp : Function.Injective p)
    (hdiag : ∀ z, cycBit (p z) z=true)
    (hcov : FiniteCycle28.covered (FiniteCycle28.exactTransversals (startList p))=true) :
    ∃ m, m ∈ FiniteCycle28.exactTransversals (startList p) ∧
      ∀ n, n ∈ FiniteCycle28.exactTransversals (startList p) → n=m ∨ (m &&& n)=0 := by
  have h := startList_obstruction p hp hdiag
  unfold FiniteCycle28.obstruction at h
  simp [hcov] at h
  unfold FiniteCycle28.isolated at h
  obtain ⟨m,hm,hi⟩ := List.any_eq_true.mp h
  refine ⟨m,hm,?_⟩
  intro n hn
  have he := List.all_eq_true.mp hi n hn
  rcases Bool.or_eq_true_iff.mp he with h|h
  · exact Or.inl (beq_iff_eq.mp h)
  · exact Or.inr (beq_iff_eq.mp h)

theorem transversal_count (p : Pal → Pal) (m : Nat)
    (hm : m ∈ FiniteCycle28.exactTransversals (startList p)) : FiniteCycle28.count9 m=3 := by
  unfold FiniteCycle28.exactTransversals at hm
  have hh := (List.mem_filter.mp hm).1
  rw [FiniteCycle28.triples_eq] at hh
  exact beq_iff_eq.mp (List.mem_filter.mp hh).2

theorem and_zero_bits (m n : Nat) (h : m &&& n=0) (i : Nat) :
    ¬ (m.testBit i=true ∧ n.testBit i=true) := by
  intro ⟨hm,hn⟩
  have he := congrArg (fun a : Nat => a.testBit i) h
  simp [Nat.testBit_and,hm,hn] at he

/-- The isolated triple from the normalized certificate creates a nontrivial
    closed cut of the second incidence graph, contradicting slack_no_cut. -/
theorem isolated_cut (p : Pal → Pal) (H K V : Mat) (hsl : slack K V)
    (hsub : ∀ x z, K x z=true → H x z=true) (hd : diagOne H)
    (hmem : ∀ z, columnMask H z ∈ FiniteCycle28.exactTransversals (startList p))
    (m : Nat) (hm : m ∈ FiniteCycle28.exactTransversals (startList p))
    (hiso : ∀ n, n ∈ FiniteCycle28.exactTransversals (startList p) → n=m ∨ (m &&& n)=0) : False := by
  let W : Pal → Bool := fun x => m.testBit x.val
  have hcnt : count W=3 := (mask_count m).symm.trans (transversal_count p m hm)
  have hnonempty := exists_true W (by omega)
  have hproper : ∃ x, W x=false := by
    by_cases h : ∃ x, W x=false
    · exact h
    · have h1 : ∀ x, W x=true := by intro x; cases e : W x <;> simp [e]; exact False.elim (h ⟨x,e⟩)
      unfold count at hcnt
      simp [h1,b,s_const] at hcnt
  have hcolumn : ∀ z, W z=true → columnMask H z=m := by
    intro z hz
    rcases hiso (columnMask H z) (hmem z) with he|he
    · exact he
    · have hc : (columnMask H z).testBit z.val=true := (columnMask_bit H z z).trans (hd z)
      exact False.elim (and_zero_bits m (columnMask H z) he z.val ⟨hz,hc⟩)
  have hside : ∀ x z, H x z=true → W x=W z := by
    intro x z hx
    cases hz : W z
    · rcases hiso (columnMask H z) (hmem z) with he|he
      · have ht := (columnMask_bit H z z).trans (hd z)
        rw [he] at ht
        change W z=true at ht
        simp [hz] at ht
      · have hc : (columnMask H z).testBit x.val=true := (columnMask_bit H z x).trans hx
        cases hW : W x
        · rfl
        · exact False.elim (and_zero_bits m (columnMask H z) he x.val ⟨hW,hc⟩)
    · have he := hcolumn z hz
      have hc : (columnMask H z).testBit x.val=true := (columnMask_bit H z x).trans hx
      rw [he] at hc
      exact hc
  have hclosed : closed K W := by
    intro r x y hrx hry
    exact (hside r x (hsub r x hrx)).symm.trans (hside r y (hsub r y hry))
  exact slack_no_cut K V hsl W hclosed hnonempty hproper

/-- No normalized matrices can realize the middle and final constraints. -/
theorem normalized_impossible (C A H K V : Mat) (p : Pal → Pal)
    (hp : Function.Injective p) (hdiag : ∀ z, cycBit (p z) z=true)
    (hc : ∀ x z, C x z=cycBit (p z) x)
    (hd : zeroDiag A) (ho : ∀ x y, x≠y → C x y=A x y)
    (hh : ∀ z, col H z=3) (hhdiag : diagOne H) (hm : ∀ x z, mul A H x z=1)
    (hsl : slack K V) (hsub : ∀ x z, K x z=true → H x z=true) : False := by
  have hmem := column_transversal C A H p hc hd ho hh hm
  have hcov := transversals_covered p H hmem hhdiag
  obtain ⟨m,hm',hiso⟩ := isolated_of_obstruction p hp hdiag hcov
  exact isolated_cut p H K V hsl hsub hhdiag hmem m hm' hiso

/-- The counterexample in its original, unrestricted local-game formulation.
    `valid` allows arbitrary guess subsets for each observed ordered neighbour
    tuple, including equal nonadjacent neighbours; `wins` quantifies every
    proper nine-colour path labelling. -/
theorem no_winning_nine (S : Strategy) : valid S → ¬ wins S := by
  intro hv hw
  obtain ⟨hsl,hCd,hrA2,hdA2,hHr,hHd,hmid,hsl2,hdA3⟩ := literal_to_incidence S hv hw
  let D := neg (A1 S)
  let C := neg (compl (A2 S))
  let H := neg (compl (A3 S))
  let V := compl (A4 S)
  obtain ⟨f,p,hfi,hfs,hpi,hC,hdiag⟩ := normalized_C D C hsl hCd
  apply normalized_impossible (relabel f C) (relabel f (A2 S)) (relabel f H)
    (relabel f (A3 S)) (relabel f V) p hpi hdiag hC
  · intro x; exact hdA2 (f x)
  · intro x y he
    exact neg_compl_off (A2 S) (f x) (f y) (fun h => he (hfi h))
  · exact (reg_relabel f hfi hfs H 3 hHr).2
  · intro z; exact hHd (f z)
  · intro x z; rw [mul_relabel f hfi hfs]; exact hmid (f x) (f z)
  · exact slack_relabel f hfi hfs (A3 S) V hsl2
  · intro x z h
    change A3 S (f x) (f z)=true at h
    have he : f x≠f z := by intro he; rw [he,hdA3] at h; contradiction
    change neg (compl (A3 S)) (f x) (f z)=true
    rw [neg_compl_off (A3 S) (f x) (f z) he]
    exact h

#print axioms normalized_impossible
#print axioms no_winning_nine


/-- The scalar test passes for the counterexample. -/
def advance (q r a : Nat) : Nat := if r=0 then 0 else q-1-min (q-1) (q*a/r)
def cap (q a b : Nat) : Nat := if q-1-a=0 then q-1 else min (q-1) (q*b/(q-1-a))

theorem counterexample_widths :
  9-1-1=7 ∧ advance 9 7 4=3 ∧ advance 9 3 2=2 ∧ advance 9 2 1=4 := by decide

theorem advance_le (q r a d : Nat) : advance q r a≤d ↔ r*(q-1-d)≤q*a := by
  by_cases h : r=0
  · simp [advance,h]
  · have hr : 0<r := by omega
    unfold advance
    rw [ite_eq_right h]
    have aux (t u d : Nat) : t-min t u≤d ↔ t-d≤u := by
      by_cases hh : t≤u
      · rw [Nat.min_eq_left hh]; omega
      · have hh' : u≤t := by omega
        rw [Nat.min_eq_right hh']; omega
    rw [aux,Nat.le_div_iff_mul_le hr,Nat.mul_comm (q-1-d) r]

theorem advance_first (q a b : Nat) : advance q (q-1-a) b=q-1-cap q a b := by
  unfold advance cap
  split <;> simp [*]

theorem cap_bound (q a b : Nat) : cap q a b≤q-1 := by
  unfold cap; split <;> simp [Nat.min_le_left]

theorem cap_feasible (q a b r : Nat) (hr : r≤q-1) : r≤cap q a b ↔ r*(q-1-a)≤q*b := by
  by_cases he : q-1-a=0
  · simp [cap,he,hr]
  · have hp : 0<q-1-a := by omega
    unfold cap
    rw [ite_eq_right he,Nat.le_min,Nat.le_div_iff_mul_le hp]
    simp [hr]

/-- These arithmetic identities identify the scalar test with the known
    exact P2/P3/P4 conditions. In particular P5 is the first failing length. -/
theorem scalar_P2 (q a b : Nat) : q-1-a≤b ↔ q-1≤a+b := by omega

theorem scalar_P3 (q a b c : Nat) : advance q (q-1-a) b≤c ↔ (q-1-a)*(q-1-c)≤q*b := advance_le ..

theorem scalar_P4 (q a b c d : Nat) :
    advance q (advance q (q-1-a) b) c≤d ↔ q-1≤cap q a b+cap q d c := by
  rw [advance_le,advance_first,← cap_feasible q d c (q-1-cap q a b) (Nat.sub_le ..)]
  omega

#print axioms counterexample_widths
#print axioms scalar_P4
end GameNine28
