import Lean

/-!
The C_t masks are the three nonzero vectors in each of 2t independent
binary 2-planes. This formalizes the mask-separation and numerical
degree-gap sublemmas for the root-coordinate-frame theorem. It does not
formalize the graph-copy localization/shore argument in the research note.
-/

abbrev Plane (t : Nat) := Fin (2*t)
abbrev Mask (t : Nat) := Plane t × Fin 3

structure Row (t : Nat) where
  x : Plane t → Bool
  y : Plane t → Bool

def eval {t : Nat} (r : Row t) (m : Mask t) : Bool :=
  Fin.cases (r.x m.1)
    (fun j => Fin.cases (r.y m.1)
      (fun _ => Bool.xor (r.x m.1) (r.y m.1)) j)
    m.2

@[simp] theorem eval_zero {t : Nat} (r : Row t) (i : Plane t) :
    eval r (i, (0 : Fin 3)) = r.x i := rfl
@[simp] theorem eval_one {t : Nat} (r : Row t) (i : Plane t) :
    eval r (i, (1 : Fin 3)) = r.y i := rfl
@[simp] theorem eval_two {t : Nat} (r : Row t) (i : Plane t) :
    eval r (i, (2 : Fin 3)) = Bool.xor (r.x i) (r.y i) := rfl

theorem left_of_y_xor {a b c d : Bool} (hy : b = d)
    (hxy : Bool.xor a b = Bool.xor c d) : a = c := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [Bool.xor]

theorem right_of_x_xor {a b c d : Bool} (hx : a = c)
    (hxy : Bool.xor a b = Bool.xor c d) : b = d := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [Bool.xor]

/-- Agreement on every mask except one forces equality of the rows. -/
theorem rows_separated_except_one {t : Nat} (r s : Row t) (omitted : Mask t)
    (h : ∀ m, m ≠ omitted → eval r m = eval s m) : r = s := by
  cases r with
  | mk rx ry =>
    cases s with
    | mk sx sy =>
      have hx : rx = sx := by
        funext i
        by_cases h0 : (i, (0 : Fin 3)) = omitted
        · have h1 : (i, (1 : Fin 3)) ≠ omitted := by
            intro e
            have := congrArg Prod.snd e
            have := congrArg Fin.val this
            have h0v := congrArg (fun m : Mask t => m.2.val) h0
            simp at this h0v
            omega
          have h2 : (i, (2 : Fin 3)) ≠ omitted := by
            intro e
            have := congrArg Prod.snd e
            have := congrArg Fin.val this
            have h0v := congrArg (fun m : Mask t => m.2.val) h0
            simp at this h0v
            omega
          have hy := h (i, (1 : Fin 3)) h1
          have hxy := h (i, (2 : Fin 3)) h2
          exact left_of_y_xor (by simpa using hy) (by simpa using hxy)
        · by_cases h1 : (i, (1 : Fin 3)) = omitted
          · have h2 : (i, (2 : Fin 3)) ≠ omitted := by
              intro e
              have := congrArg Prod.snd e
              have := congrArg Fin.val this
              have h1v := congrArg (fun m : Mask t => m.2.val) h1
              simp at this h1v
              omega
            have hx0 := h (i, (0 : Fin 3)) h0
            have hxy := h (i, (2 : Fin 3)) h2
            have hx0' : rx i = sx i := by simpa using hx0
            have hxy' : Bool.xor (rx i) (ry i) = Bool.xor (sx i) (sy i) := by simpa using hxy
            exact hx0'
          · have hx0 := h (i, (0 : Fin 3)) h0
            simpa using hx0
      have hy : ry = sy := by
        funext i
        by_cases h0 : (i, (0 : Fin 3)) = omitted
        · have h1 : (i, (1 : Fin 3)) ≠ omitted := by
            intro e
            have := congrArg Prod.snd e
            have := congrArg Fin.val this
            have h0v := congrArg (fun m : Mask t => m.2.val) h0
            simp at this h0v
            omega
          simpa using h (i, (1 : Fin 3)) h1
        · by_cases h1 : (i, (1 : Fin 3)) = omitted
          · have h2 : (i, (2 : Fin 3)) ≠ omitted := by
              intro e
              have := congrArg Prod.snd e
              have := congrArg Fin.val this
              have h1v := congrArg (fun m : Mask t => m.2.val) h1
              simp at this h1v
              omega
            have hx0 := h (i, (0 : Fin 3)) h0
            have hxy := h (i, (2 : Fin 3)) h2
            have hx0' : rx i = sx i := by simpa using hx0
            have hxy' : Bool.xor (rx i) (ry i) = Bool.xor (sx i) (sy i) := by simpa using hxy
            exact right_of_x_xor (a := rx i) (b := ry i) (c := sx i) (d := sy i) hx0' hxy'
          · have hy0 := h (i, (1 : Fin 3)) h1
            simpa using hy0
      cases hx
      cases hy
      rfl

/-- In a complete binary plane, the three mask evaluations cannot all be 1. -/
theorem no_all_one_evaluation_plane (t : Nat) (r : Row t) (i : Plane t) :
    ¬ (eval r (i, (0 : Fin 3)) = true ∧
       eval r (i, (1 : Fin 3)) = true ∧
       eval r (i, (2 : Fin 3)) = true) := by
  intro h
  simp only [eval_zero, eval_one, eval_two] at h
  rcases h with ⟨h0, h1, h2⟩
  cases r.x i <;> cases r.y i <;> simp_all [Bool.xor]

/-- The root's global degree 2q-1 is below a column degree N/2 for t>=2. -/
theorem c_t_degree_gap (t : Nat) (h : 2 ≤ t) :
    12*t - 1 < 2^(4*t - 1) := by
  induction t with
  | zero => omega
  | succ t ih =>
    by_cases ht : t = 1
    · subst t
      decide
    · have ht2 : 2 ≤ t := by omega
      have ih' := ih ht2
      have hp : 2^(4*(t+1)-1) = 16 * 2^(4*t-1) := by
        rw [show 4*(t+1)-1 = (4*t-1)+4 by omega, Nat.pow_add]
        simp [Nat.mul_comm]
      calc
        12*(t+1)-1 < 16*(12*t-1) := by omega
        _ < 16 * 2^(4*t-1) := Nat.mul_lt_mul_of_pos_left ih' (by decide)
        _ = 2^(4*(t+1)-1) := hp.symm
