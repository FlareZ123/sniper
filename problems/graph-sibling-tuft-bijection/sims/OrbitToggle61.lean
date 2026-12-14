import Std

/-! Signed-cube identities used in the orbit-local matching lemma.
The invariant-subspace / graph reconstruction / alternating-path argument is
proved in the accompanying manuscript, not formalized by these scalar lemmas. -/
namespace OrbitToggle61

abbrev Word := Nat → Bool

def flip (w : Word) (i : Nat) : Word := fun j => if j = i then !w j else w j

def bs (b : Bool) : Int := if b then -1 else 1

def phase (w : Word) : Nat → Int
  | 0 => 1
  | j+1 => phase w j * bs (w j)

theorem bs_sq (b : Bool) : bs b * bs b = 1 := by cases b <;> decide

theorem bs_not (b : Bool) : bs (!b) = -bs b := by cases b <;> decide

theorem phase_sq (w : Word) (j : Nat) : phase w j * phase w j = 1 := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [phase]
    calc
      (phase w j * bs (w j)) * (phase w j * bs (w j)) =
        (phase w j * phase w j) * (bs (w j) * bs (w j)) := by
          ac_rfl
      _ = 1 := by rw [ih, bs_sq]; decide

theorem flip_twice (w : Word) (i : Nat) : flip (flip w i) i = w := by
  funext j
  by_cases h : j=i
  · subst j; simp [flip]
  · simp [flip,h]

theorem flip_commute (w : Word) (i j : Nat) : flip (flip w i) j = flip (flip w j) i := by
  funext k
  by_cases h1 : k=i
  · by_cases h2 : k=j
    · have h : i=j := h1.symm.trans h2
      rw [h]
    · have h : i≠j := by omega
      simp [flip,h1,h]
  · by_cases h2 : k=j
    · have h : j≠i := by omega
      simp [flip,h2,h]
    · simp [flip,h1,h2]

theorem phase_flip (w : Word) (i j : Nat) :
    phase (flip w i) j = if i < j then -phase w j else phase w j := by
  induction j with
  | zero => simp [phase]
  | succ j ih =>
    rw [phase, phase, ih]
    by_cases h : i<j
    · have h' : i<j+1 := by omega
      have hne : j≠i := by omega
      simp [h,h',flip,hne,Int.neg_mul]
    · by_cases he : j=i
      · subst j; simp [flip,bs_not,Int.mul_neg]
      · have h' : ¬ i<j+1 := by omega
        simp [h,h',flip,he]

def op (i : Nat) (f : Word → Int) : Word → Int :=
  fun w => phase w i * f (flip w i)

theorem op_sq (i : Nat) (f : Word → Int) : op i (op i f) = f := by
  funext w
  simp only [op,phase_flip, Nat.lt_irrefl, ite_false,flip_twice]
  rw [← Int.mul_assoc,phase_sq,Int.one_mul]

theorem op_anti (i j : Nat) (h : i≠j) (f : Word → Int) :
    op i (op j f) = fun w => -op j (op i f) w := by
  funext w
  simp only [op,phase_flip]
  rw [flip_commute w i j]
  by_cases hij : i<j
  · have hji : ¬ j<i := by omega
    simp only [hij,hji,ite_true,ite_false,Int.neg_mul,Int.mul_neg]
    congr 1
    ac_rfl
  · have hji : j<i := by omega
    simp only [hij,hji,ite_true,ite_false,Int.neg_mul,Int.mul_neg,Int.neg_neg]
    ac_rfl

/-- Sum of the first r toggle operators. -/
def cube (r : Nat) (f : Word → Int) : Word → Int :=
  match r with
  | 0 => fun _ => 0
  | r+1 => fun w => cube r f w + op r f w

theorem op_add (i : Nat) (f g : Word → Int) :
    op i (fun w => f w + g w) = fun w => op i f w + op i g w := by
  funext w; simp [op,Int.mul_add]

theorem cube_add (r : Nat) (f g : Word → Int) :
    cube r (fun w => f w + g w) = fun w => cube r f w + cube r g w := by
  induction r with
  | zero => rfl
  | succ r ih =>
    funext w
    simp only [cube,ih,op_add]
    ac_rfl

theorem cube_op_anti (r i : Nat) (h : r ≤ i) (f : Word → Int) :
    cube r (op i f) = fun w => -op i (cube r f) w := by
  induction r with
  | zero => funext w; simp [cube,op]
  | succ r ih =>
    have hr : r≤i := by omega
    have hne : r≠i := by omega
    funext w
    simp only [cube,ih hr,op_anti r i hne,op_add,Int.neg_add]

theorem cube_sq (r : Nat) (f : Word → Int) :
    cube r (cube r f) = fun w => (r : Int) * f w := by
  induction r with
  | zero => funext w; simp [cube]
  | succ r ih =>
    funext w
    change cube r (fun v => cube r f v + op r f v) w +
      op r (fun v => cube r f v + op r f v) w = (Int.ofNat (r+1))*f w
    rw [cube_add, op_add, ih, cube_op_anti r r (Nat.le_refl r), op_sq]
    have hcast : Int.ofNat (r+1) = (r : Int) + 1 := by rfl
    rw [hcast,Int.add_mul,Int.one_mul]
    dsimp only
    omega

#print axioms phase_flip
#print axioms op_sq
#print axioms op_anti
#print axioms cube_sq

end OrbitToggle61
