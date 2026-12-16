import Std

-- The integer binomial rectangle, defined by Pascal recursion.
def rectChoose : Nat -> Nat -> Nat
  | 0, _ => 1
  | _, 0 => 1
  | u+1, v+1 => rectChoose u (v+1) + rectChoose (u+1) v
termination_by u v => u+v

@[simp] theorem rect_zero_left (v : Nat) : rectChoose 0 v = 1 := by rw [rectChoose] <;> omega
@[simp] theorem rect_zero_right (u : Nat) : rectChoose u 0 = 1 := by cases u <;> rw [rectChoose] <;> omega
@[simp] theorem rect_pascal (u v : Nat) : rectChoose (u+1) (v+1) = rectChoose u (v+1) + rectChoose (u+1) v := by rw [rectChoose] <;> omega

theorem rect_symm (u v : Nat) : rectChoose u v = rectChoose v u := by
  cases u with
  | zero => simp
  | succ u =>
    cases v with
    | zero => simp
    | succ v =>
      rw [rect_pascal, rect_pascal, rect_symm u (v+1), rect_symm (u+1) v]
      omega
termination_by u+v

theorem rect_step (u v : Nat) : (v+1)*rectChoose u (v+1) = (u+v+1)*rectChoose u v := by
  cases u with
  | zero => simp
  | succ u =>
    have h1 := rect_step u v
    have h2 := rect_step v u
    rw [rect_symm v (u+1), rect_symm v u] at h2
    rw [rect_pascal, Nat.mul_add, h1]
    grind
termination_by u+v

def rising (t : Int) : Nat -> Int
  | 0 => 1
  | v+1 => rising t v * (t + (v+1 : Nat))

def shifted (t : Int) (u : Nat) : Nat -> Int
  | 0 => 1
  | v+1 => shifted t u v * (t + (u+v+1 : Nat))

def excess (t : Int) (u : Nat) : Nat -> Int
  | 0 => 0
  | v+1 => (rectChoose u (v+1) : Int) * t * rising t v + (t + (u+v+2 : Nat)) * excess t u v

theorem merge_excess (t : Int) (u v : Nat) :
  (rectChoose (u+1) v : Int)*rising t v - shifted t (u+1) v = excess t u v := by
  induction v with
  | zero => simp [rising, shifted, excess]
  | succ v ih =>
    have hs := rect_step (u+1) v
    have hs' : ((v+1 : Nat) : Int) * (rectChoose (u+1) (v+1) : Int) = (((u+1)+v+1 : Nat) : Int) * (rectChoose (u+1) v : Int) := by exact_mod_cast hs
    have hp : (rectChoose (u+1) (v+1) : Int) = (rectChoose u (v+1) : Int) + (rectChoose (u+1) v : Int) := by exact_mod_cast rect_pascal u v
    simp only [rising, shifted, excess]
    grind

#print axioms rect_symm
#print axioms rect_step
#print axioms merge_excess

abbrev ShiftWord := Nat × List Nat

def evalWord (t : Int) : List Nat -> Int
  | [] => 1
  | s::w => (t + (s : Int)) * evalWord t w

def evalWords (t : Int) : List ShiftWord -> Int
  | [] => 0
  | (m,w)::ws => (m : Int) * evalWord t w + evalWords t ws

def riseShifts : Nat -> List Nat
  | 0 => []
  | n+1 => (n+1)::riseShifts n

def prependAll (s : Nat) (ws : List ShiftWord) : List ShiftWord :=
  ws.map (fun z => (z.1, s::z.2))

def exWords (u : Nat) : Nat -> List ShiftWord
  | 0 => []
  | v+1 => (rectChoose u (v+1), 0::riseShifts v)::prependAll (u+v+2) (exWords u v)

@[simp] theorem rise_length (v : Nat) : (riseShifts v).length = v := by
  induction v <;> simp [riseShifts, *]

theorem rise_bound (v : Nat) (s : Nat) (hs : s ∈ riseShifts v) : s ≤ v := by
  induction v with
  | zero => simp [riseShifts] at hs
  | succ v ih =>
    simp [riseShifts] at hs
    rcases hs with h|h
    · omega
    · have h' := ih h; omega

@[simp] theorem eval_rise (t : Int) (v : Nat) : evalWord t (riseShifts v) = rising t v := by
  induction v with
  | zero => rfl
  | succ v ih => simp only [riseShifts, evalWord, rising, ih]; grind

@[simp] theorem eval_prepend (t : Int) (s : Nat) (ws : List ShiftWord) :
  evalWords t (prependAll s ws) = (t + (s : Int)) * evalWords t ws := by
  induction ws with
  | nil => simp [prependAll, evalWords]
  | cons z ws ih =>
    rcases z with ⟨m,w⟩
    simp only [prependAll, List.map_cons, evalWords, evalWord] at *
    grind

theorem eval_exWords (t : Int) (u v : Nat) : evalWords t (exWords u v) = excess t u v := by
  induction v with
  | zero => rfl
  | succ v ih =>
    simp only [exWords, evalWords, evalWord, eval_rise, eval_prepend, ih, excess]
    grind

theorem exWords_valid (u v : Nat) (z : ShiftWord) (hz : z ∈ exWords u v) :
    z.2.length = v ∧ ∀ s ∈ z.2, s ≤ u+v+1 := by
  induction v generalizing z with
  | zero => simp [exWords] at hz
  | succ v ih =>
    simp only [exWords, List.mem_cons] at hz
    rcases hz with h|h
    · subst z
      constructor
      · simp
      · intro s hs
        simp only [List.mem_cons] at hs
        rcases hs with h0|hs
        · omega
        · have hb := rise_bound v s hs; omega
    · simp only [prependAll, List.mem_map] at h
      obtain ⟨zz,hzz,heq⟩ := h
      subst z
      have hh := ih zz hzz
      constructor
      · simp [hh.1]
      · intro s hs
        simp only [List.mem_cons] at hs
        rcases hs with h0|hs
        · omega
        · have hb := hh.2 s hs; omega

theorem merge_certificate (u v : Nat) :
    ∃ ws : List ShiftWord,
      (∀ z ∈ ws, z.2.length = v ∧ ∀ s ∈ z.2, s ≤ u+v+1) ∧
      (∀ t : Int, (rectChoose (u+1) v : Int)*rising t v - shifted t (u+1) v = evalWords t ws) := by
  exact ⟨exWords u v, exWords_valid u v, fun t => (merge_excess t u v).trans (eval_exWords t u v).symm⟩

theorem four_partition (t W X1 X2 X3 Y Z : Int) :
    (1-t)*(2-t)*(3-t)*W + t*(1-t)*(2-t)*(X1+X3) + t*(1-t)^2*X2 + t^2*(1-t)*Y + t^3*Z =
    (t+1)*(t+2)*(t+3)*W + t*(2*X1+X2+2*X3-22*W) + t^2*(Y-3*X1-2*X2-3*X3) + t^3*(Z-Y+X1+X2+X3-2*W) := by grind

#print axioms eval_exWords
#print axioms exWords_valid
#print axioms merge_certificate
#print axioms four_partition

theorem rising_split (t : Int) (u v : Nat) : rising t (u+v) = rising t u * shifted t u v := by
  induction v with
  | zero => simp [shifted]
  | succ v ih =>
    rw [Nat.add_succ, rising, ih, shifted]
    grind

theorem eval_append (t : Int) (a b : List Nat) : evalWord t (a++b) = evalWord t a * evalWord t b := by
  induction a with
  | nil => simp [evalWord]
  | cons s a ih => simp only [List.cons_append, evalWord, ih]; grind

def appendAll (a : List Nat) (ws : List ShiftWord) : List ShiftWord := ws.map (fun z => (z.1, a++z.2))

theorem eval_appendAll (t : Int) (a : List Nat) (ws : List ShiftWord) :
  evalWords t (appendAll a ws) = evalWord t a * evalWords t ws := by
  induction ws with
  | nil => simp [appendAll, evalWords]
  | cons z ws ih =>
    rcases z with ⟨m,w⟩
    simp only [appendAll, List.map_cons, evalWords, eval_append] at *
    grind

theorem full_merge_certificate (u v : Nat) :
    ∃ ws : List ShiftWord,
      (∀ z ∈ ws, z.2.length = u+v ∧ ∀ s ∈ z.2, s ≤ u+v) ∧
      (∀ t : Int, (rectChoose u v : Int)*rising t u*rising t v - rising t (u+v) = evalWords t ws) := by
  cases u with
  | zero => exact ⟨[], by simp, fun t => by simp [rising, evalWords]⟩
  | succ u =>
    obtain ⟨ws,hvalid,heval⟩ := merge_certificate u v
    refine ⟨appendAll (riseShifts (u+1)) ws, ?_, ?_⟩
    · intro z hz
      simp only [appendAll,List.mem_map] at hz
      obtain ⟨zz,hzz,heq⟩ := hz
      subst z
      have hh := hvalid zz hzz
      constructor
      · simp [hh.1]
      · intro s hs
        simp only [List.mem_append] at hs
        rcases hs with h|h
        · have hb := rise_bound (u+1) s h; omega
        · have hb := hh.2 s h; omega
    · intro t
      rw [eval_appendAll,eval_rise,← heval t, rising_split t (u+1) v]
      grind

#print axioms full_merge_certificate
