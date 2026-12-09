import Std

namespace ResidualPhaseAgent29

abbrev Word := List Bool

def bRun (n : Nat) : Word := List.replicate n false
def one (i j : Nat) : Word := bRun i ++ [true] ++ bRun j
def rightImage (i j : Nat) : Word := one i j ++ [true, true, false]
def leftImage (i j : Nat) : Word := [false, true, true] ++ one i j

def starts (w : Word) : Nat := (w.takeWhile (· == false)).length

theorem starts_one (i j : Nat) : starts (one i j) = i := by
  induction i with
  | zero => simp [starts, one, bRun]
  | succ i ih => simp [starts, one, bRun, List.replicate_succ]

theorem one_injective {i j k l : Nat} (h : one i j = one k l) : i = k ∧ j = l := by
  have hi := congrArg starts h
  simp only [starts_one] at hi
  have hl := congrArg List.length h
  simp [one, bRun] at hl
  omega

theorem right_injective {i j k l : Nat} (h : rightImage i j = rightImage k l) : i = k ∧ j = l := by
  apply one_injective
  exact List.append_cancel_right h

theorem left_injective {i j k l : Nat} (h : leftImage i j = leftImage k l) : i = k ∧ j = l := by
  apply one_injective
  exact List.append_cancel_left h

-- After deleting leading b's, a right image has a b immediately after its
-- first a (j>0), whereas a left image has a second a immediately after it.
def stripped (w : Word) : Word := w.dropWhile (· == false)

theorem strip_right (i j : Nat) (hj : 0 < j) :
    (stripped (rightImage i j)).take 2 = [true, false] := by
  cases j with
  | zero => omega
  | succ j =>
    induction i with
    | zero => simp [stripped, rightImage, one, bRun, List.replicate_succ]
    | succ i ih => simp [stripped, rightImage, one, bRun, List.replicate_succ]

theorem strip_left (i j : Nat) :
    (stripped (leftImage i j)).take 2 = [true, true] := by
  simp [stripped, leftImage]

theorem images_disjoint {i j k l : Nat} (hj : 0 < j) :
    rightImage i j ≠ leftImage k l := by
  intro h
  have q := congrArg (fun w => (stripped w).take 2) h
  rw [strip_right i j hj, strip_left k l] at q
  contradiction

def flatten (ws : List Word) : Word := ws.flatten

def Factors (C : Word → Prop) (ws : List Word) : Prop := ∀ w ∈ ws, C w

def UD (C : Word → Prop) : Prop := ∀ u v, Factors C u → Factors C v → flatten u = flatten v → u = v

def Residual (C : Word → Prop) (r : Word) : Prop :=
  ∃ x y u v, x ≠ y ∧ Factors C (x :: u) ∧ Factors C (y :: v) ∧
    flatten (x :: u) ++ r = flatten (y :: v)

-- A residual cannot be extended by a factor string to form a codeword.
theorem residual_extension_forbidden {C : Word → Prop} {r : Word} {z : List Word}
    (hud : UD C) (hr : Residual C r) (hz : Factors C z) :
    ¬ C (r ++ flatten z) := by
  intro hword
  obtain ⟨x, y, u, v, hxy, hu, hv, heq⟩ := hr
  have hu' : Factors C ((x :: u) ++ [r ++ flatten z]) := by
    intro w hw
    simp only [List.mem_append, List.mem_singleton] at hw
    rcases hw with hw | rfl
    · exact hu w hw
    · exact hword
  have hv' : Factors C ((y :: v) ++ z) := by
    intro w hw
    rcases List.mem_append.mp hw with hw | hw
    · exact hv w hw
    · exact hz w hw
  have hh : flatten ((x :: u) ++ [r ++ flatten z]) = flatten ((y :: v) ++ z) := by
    simp only [flatten, List.flatten_append, List.flatten_cons, List.flatten_nil, List.append_nil] at *
    rw [← List.append_assoc, heq]
  have he := hud _ _ hu' hv' hh
  exact hxy (List.cons.inj he).1

-- Removing a leading singleton-b from a residual preserves it.
theorem strip_b_residual {C : Word → Prop} {r : Word} (hb : C [false])
    (hr : Residual C ([false] ++ r)) : Residual C r := by
  obtain ⟨x,y,u,v,hxy,hu,hv,heq⟩ := hr
  refine ⟨x,y,u ++ [[false]],v,hxy,?_,hv,?_⟩
  · intro w hw
    simp only [List.mem_cons, List.mem_append, List.mem_nil_iff, or_false] at hw
    rcases hw with rfl | hw | rfl
    · exact hu _ (by simp)
    · exact hu _ (by simp [hw])
    · exact hb
  · simpa [flatten, List.flatten_append, List.append_assoc] using heq

theorem strip_many_b_residual {C : Word → Prop} (hb : C [false]) (n : Nat) (r : Word)
    (hr : Residual C (bRun n ++ r)) : Residual C r := by
  induction n with
  | zero => simpa [bRun] using hr
  | succ n ih =>
    apply ih
    apply strip_b_residual hb
    simpa [bRun, List.replicate_succ] using hr

-- Right/left residual comparison core for the two image obstructions.
theorem bRun_add (n m : Nat) : bRun n ++ bRun m = bRun (n+m) := by
  induction n with
  | zero => simp [bRun]
  | succ n ih => simp [bRun, List.replicate_succ, Nat.succ_add] at *

theorem right_rescue_forbidden {C : Word → Prop} {i j k : Nat}
    (hud : UD C) (hb : C [false]) (haa : C [true,true])
    (hr : Residual C (one i j)) (hk : k ≤ i) : ¬ C (rightImage k j) := by
  have he : bRun (i-k) ++ one k j = one i j := by
    have h : i-k+k=i := by omega
    simp only [one, ← List.append_assoc]
    rw [bRun_add, h]
  have hr' : Residual C (one k j) := strip_many_b_residual hb (i-k) (one k j) (by rwa [he])
  have hz : Factors C [[true,true], [false]] := by
    intro w hw
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hw
    rcases hw with rfl | rfl <;> assumption
  exact residual_extension_forbidden hud hr' hz

-- The scalar compensation coefficient is positive even with full two-a rows.
-- K1full + z*K3 = 1 + (z^3 + z^(t+1))/(1-3z).
-- We verify the polynomial numerator identity over arbitrary integers.
theorem kernel_numerator (z m : Int) :
    (1-z)*(1-3*z) - z*z + z*m + z*(1-z)*(1-z) =
      (1-3*z) + z*z*z + z*m := by
  grind

#print axioms starts_one
#print axioms images_disjoint
#print axioms residual_extension_forbidden
#print axioms strip_many_b_residual
#print axioms right_rescue_forbidden
#print axioms kernel_numerator
end ResidualPhaseAgent29
