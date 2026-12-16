import Std

/-! Exact binary cone gate, conditional graph cardinality and
    two-attachment projective isolation. The identification with D8
    reduced lift fibers and the height induction are analytic. -/
namespace BinaryProjective64

abbrev Plane := Bool × Bool

def zero : Plane := (false,false)
def e : Plane := (true,false)
def f : Plane := (false,true)
def plus (v w : Plane) : Plane := (v.1 ^^ w.1,v.2 ^^ w.2)
def scale (x : Bool) (v : Plane) : Plane := if x then v else zero
def allowed (v : Plane) : Bool := !(v.1 && v.2)

/-- The three allowed translation constraints at the cone 0,e,f. -/
def pulse (v : Plane) (x : Bool) : Bool :=
  allowed (plus v (scale x e)) && allowed v &&
    allowed (plus v (scale x (plus e f)))

theorem pulse_exact (v : Plane) (x : Bool) :
    pulse v x = true ↔ (x = false ∧ allowed v = true) ∨ (x = true ∧ v = e) := by
  rcases v with ⟨a,b⟩
  cases a <;> cases b <;> cases x <;> decide

/-- At the active anchor e, this gate forbids both bits active:
    the four corner values are e,0,f,e+f. -/
def pairGate (v : Plane) (x y : Bool) : Bool :=
  allowed (plus (plus v (scale x e)) (scale y (plus e f)))

theorem pair_gate_at_anchor (x y : Bool) :
    pairGate e x y = true ↔ ¬ (x = true ∧ y = true) := by
  cases x <;> cases y <;> decide

theorem pair_gate_at_zero_bits (v : Plane) : pairGate v false false = allowed v := by
  rcases v with ⟨a,b⟩
  cases a <;> cases b <;> decide

/-- D8's reduced lift condition, specialized to a fixed nonzero row L:
    a dependent second row is either zero or L. When L has minimum
    support height 1, the mixed line is forbidden. -/
def d8choice (h j : Nat) (active : Bool) : Bool :=
  if active then decide (2 ≤ h ∧ j ≤ h) else true

theorem d8_height_one_only_zero (j : Nat) (active : Bool) :
    d8choice 1 j active = true ↔ active = false := by
  cases active <;> simp [d8choice]

theorem d8_high_choices (h j : Nat) (hh : 2 ≤ h) (active : Bool) :
    d8choice h j active = true ↔ active = false ∨ j ≤ h := by
  cases active <;> simp [d8choice,hh]

/-- Number of available vertices on a given support line. -/
def available (h : Nat) : List Nat → Nat
  | [] => 0
  | j::js => (if j ≤ h then 1 else 0) + available h js

def conditionalCount (h : Nat) : List Nat → Nat
  | [] => 1
  | j::js => (if 2 ≤ h ∧ j ≤ h then 2 else 1) * conditionalCount h js

theorem conditional_height_one (js : List Nat) : conditionalCount 1 js = 1 := by
  induction js with
  | nil => rfl
  | cons j js ih => simp [conditionalCount, ih]

theorem conditional_high (h : Nat) (hh : 2 ≤ h) (js : List Nat) :
    conditionalCount h js = 2 ^ available h js := by
  induction js with
  | nil => rfl
  | cons j js ih =>
    by_cases hj : j ≤ h
    · simp [conditionalCount, available, hh, hj, ih, Nat.pow_add]
    · simp [conditionalCount, available, hh, hj, ih]

theorem conditional_cyclic_normalization (M h : Nat) (hh : 2 ≤ h) (js : List Nat)
    (cyc : (2 ^ available h js) % M = 1 % M) :
    conditionalCount h js % M = 1 % M := by
  rw [conditional_high h hh js,cyc]

/-- If all attached forms vanish, the old graph is unchanged. If any
    is nonzero its normalized weight is one. Hence simultaneous-zero
    conditions cost no new nonunit factors. -/
def indicator (b : Bool) : Int := if b then 1 else 0

/-- For a rank<=1 map and a selected kernel hyperplane, containing the
    hyperplane means either the selected point or the zero map. -/
theorem two_attachment_selector (containsHyperplane zeroMap selected : Bool)
    (zeroImplies : zeroMap = true → containsHyperplane = true)
    (selectedIff : selected = true ↔ containsHyperplane = true ∧ zeroMap = false) :
    indicator containsHyperplane - indicator zeroMap = indicator selected := by
  cases containsHyperplane <;> cases zeroMap <;> cases selected <;>
    first
    | decide
    | have h := selectedIff.mp rfl; simp at h
    | have h := zeroImplies rfl; contradiction
    | have h := selectedIff.mpr ⟨rfl,rfl⟩; contradiction

/-- Product of finite block choices: either all zero, or exactly one
    active index. Counts are 1+b for a selected binary anchor. -/
def atMostOne : List Bool → Bool
  | [] => true
  | false::xs => atMostOne xs
  | true::xs => xs.all (! ·)

def bits : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (bits n).map (false :: ·) ++ (bits n).map (true :: ·)

theorem bits_all_false_count (n : Nat) : ((bits n).filter (fun xs => xs.all (! ·))).length = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [bits,List.filter_append,List.filter_map,Function.comp_def,ih]

theorem at_most_one_count (n : Nat) : ((bits n).filter atMostOne).length = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [bits,List.filter_append,List.filter_map,Function.comp_def,atMostOne,ih,
      bits_all_false_count]

end BinaryProjective64

#print axioms BinaryProjective64.pulse_exact
#print axioms BinaryProjective64.pair_gate_at_anchor
#print axioms BinaryProjective64.pair_gate_at_zero_bits
#print axioms BinaryProjective64.d8_height_one_only_zero
#print axioms BinaryProjective64.d8_high_choices
#print axioms BinaryProjective64.conditional_height_one
#print axioms BinaryProjective64.conditional_high
#print axioms BinaryProjective64.conditional_cyclic_normalization
#print axioms BinaryProjective64.two_attachment_selector
#print axioms BinaryProjective64.at_most_one_count
