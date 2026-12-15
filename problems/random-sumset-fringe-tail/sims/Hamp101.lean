import Lean
import Std

namespace Hamp101
set_option maxRecDepth 8192
set_option maxHeartbeats 0

-- Literal anchored sumset membership and the predictable mark.
def Present (A B : Nat → Prop) (s : Nat) : Prop :=
  ∃ x y, x + y = s ∧ A x ∧ B y

def shifted (l : Nat) (D : Nat → Prop) (x : Nat) : Prop :=
  x = 0 ∨ ∃ d, x = l + d ∧ D d

theorem initial_missing (D B : Nat → Prop) (l s : Nat) (h : s < l) :
    ¬ Present (shifted l D) B s ↔ ¬ B s := by
  constructor
  · intro hm hb
    apply hm
    exact ⟨0, s, by omega, Or.inl rfl, hb⟩
  · intro hb hp
    obtain ⟨x, y, hxy, hx, hy⟩ := hp
    rcases hx with hx | ⟨d, hx, _⟩
    · have he : y = s := by omega
      exact hb (he ▸ hy)
    · omega

theorem later_missing (D B : Nat → Prop) (l t : Nat) :
    ¬ Present (shifted l D) B (l + t) ↔
    ¬ B (l + t) ∧ ¬ Present D B t := by
  constructor
  · intro h
    constructor
    · intro hb
      exact h ⟨0, l+t, by omega, Or.inl rfl, hb⟩
    · intro hp
      obtain ⟨x,y,hxy,hx,hy⟩ := hp
      exact h ⟨l+x,y,by omega,Or.inr ⟨x,rfl,hx⟩,hy⟩
  · intro ⟨hb,hm⟩ hp
    obtain ⟨x,y,hxy,hx,hy⟩ := hp
    rcases hx with hx | ⟨d,hx,hd⟩
    · have he : y = l+t := by omega
      exact hb (he ▸ hy)
    · exact hm ⟨d,y,by omega,hd,hy⟩

theorem predictable (D B R : Nat → Prop) (l t : Nat) (hl : 0 < l)
    (h : ∀ i, i < l+t → (B i ↔ R i)) :
    Present D B t ↔ Present D R t := by
  constructor <;> intro hp <;> obtain ⟨x,y,hxy,hx,hy⟩ := hp
  · exact ⟨x,y,hxy,hx,(h y (by omega)).mp hy⟩
  · exact ⟨x,y,hxy,hx,(h y (by omega)).mpr hy⟩

theorem missing_antitone (D B R : Nat → Prop) (t : Nat)
    (h : ∀ i, R i → B i) : ¬ Present D B t → ¬ Present D R t := by
  intro hm hp
  obtain ⟨x,y,hxy,hx,hy⟩ := hp
  exact hm ⟨x,y,hxy,hx,h y hy⟩

-- Finite predictable tilt as an identity on every binary decision tree.
-- False branch is the absent bit, true branch the present bit.
inductive Tree where
  | leaf : Tree
  | node (mark : Bool) (absent present : Tree) : Tree

def norm (b z : Rat) : Rat := b + (1-b)*z

def original (b z : Rat) : Tree → Rat
  | .leaf => 1
  | .node m f t => (1-b)*(if m then z else 1)*original b z f + b*original b z t

def tilted (b z : Rat) : Tree → Rat
  | .leaf => 1
  | .node m f t =>
    if m then
      let c := norm b z
      let p := b/c
      c*((1-p)*tilted b z f + p*tilted b z t)
    else (1-b)*tilted b z f + b*tilted b z t

theorem tilt_weights (b z : Rat) (h : norm b z ≠ 0) :
    norm b z * (1-b/norm b z) = (1-b)*z ∧
    norm b z * (b/norm b z) = b := by
  have hh : b / norm b z * norm b z = b := Rat.div_mul_cancel h
  unfold norm at *
  grind

theorem tree_tilt (b z : Rat) (h : norm b z ≠ 0) (T : Tree) :
    original b z T = tilted b z T := by
  induction T with
  | leaf => rfl
  | node m f t ihf iht =>
    cases m
    · simp [original, tilted, ihf, iht]
    · simp only [original, tilted, ite_true, ihf, iht]
      obtain ⟨h0,h1⟩ := tilt_weights b z h
      grind

-- Exact arithmetic reconstruction of the twenty-step moment majorant.
structure State where
  a : Rat
  b : Rat
  z : Rat
  q : Rat

def start : State := ⟨1/2,1/2,2,1⟩

def valid (s : State) : Prop :=
  0 < s.a ∧ s.a < 1 ∧ 0 < s.b ∧ s.b < 1 ∧ 1 ≤ s.z ∧
    0 < 1-(1-s.a)*norm s.b s.z

instance (s : State) : Decidable (valid s) := by unfold valid; infer_instance

def step (s : State) : State :=
  let c := norm s.b s.z
  let p := s.b/c
  let q := s.q*s.a/(1-(1-s.a)*c)
  if p < s.a then ⟨p,s.a,c,q⟩ else ⟨s.a,p,c,q⟩

def states : Nat → State
  | 0 => start
  | n+1 => step (states n)

def terminal (s : State) : Rat :=
  s.q * (1 + (s.z-1)*(1-s.a)*(1-s.b)/(s.a*s.b*(1-s.z*(1-s.a*s.b))))

theorem checked_twenty_steps : (List.range 20).all (fun n => decide (valid (states n))) = true := by decide +kernel

theorem checked_final_tuple :
    (states 20).a = 230553625567232/786913667555123 ∧
    (states 20).b = 163028646368000/556360041987891 ∧
    (states 20).z = 786913667555123/786662791239782 := by decide +kernel

theorem checked_final_bound :
    (states 20).z*(1-(states 20).a*(states 20).b) < 1 ∧
    terminal (states 20) < 12 := by decide +kernel

-- A second, smaller exact certificate suffices using source bounds through 20.
theorem checked_nine_steps :
    (states 9).z*(1-(states 9).a*(states 9).b) < 1 ∧
    terminal (states 9) < 23 ∧
    terminal (states 9) < 2048*(1115/100000) := by decide +kernel

-- Renewal recurrence on arbitrary nonnegative rational weights.
def W (w : Nat → Rat) : Nat → Rat
  | 0 => w 0
  | n+1 => W w n + w (n+1)

def U (w : Nat → Rat) : Nat → Rat
  | 0 => w 0
  | n+1 => U w n + W w (n+1)

-- Literal geometric convolution numerator, with weights k+1-j.
def conv (w : Nat → Rat) : Nat → Rat
  | 0 => w 0
  | k+1 => ((k+2 : Nat) : Rat)*w 0 + conv (fun j => w (j+1)) k

theorem W_shift (w : Nat → Rat) (k : Nat) :
    W w (k+1) = w 0 + W (fun j => w (j+1)) k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change W w (k+1) + w (k+2) = w 0 + (W (fun j => w (j+1)) k + w (k+2))
    rw [ih]
    grind

theorem conv_step (w : Nat → Rat) (k : Nat) :
    conv w (k+1) = conv w k + W w (k+1) := by
  induction k generalizing w with
  | zero => simp [conv,W]; grind
  | succ k ih =>
    change ((k+1+2 : Nat) : Rat)*w 0 + conv (fun j => w (j+1)) (k+1) =
      (((k+2 : Nat) : Rat)*w 0 + conv (fun j => w (j+1)) k) + W w (k+1+1)
    rw [ih (fun j => w (j+1)), W_shift w (k+1)]
    have he : ((k+1+2 : Nat) : Rat) = ((k+2 : Nat) : Rat)+1 := by
      grind
    rw [he]
    grind

theorem conv_eq_U (w : Nat → Rat) (k : Nat) : conv w k = U w k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [conv_step,U,ih]

theorem W_nonneg (w : Nat → Rat) (hw : ∀ j, 0 ≤ w j) (n : Nat) : 0 ≤ W w n := by
  induction n with
  | zero => exact hw 0
  | succ n ih =>
    rw [W]
    have h := hw (n+1)
    grind

theorem U_step_mono (w : Nat → Rat) (hw : ∀ j, 0 ≤ w j) (n : Nat) : U w n ≤ U w (n+1) := by
  rw [U]
  have h := W_nonneg w hw (n+1)
  grind

theorem U_mono_add (w : Nat → Rat) (hw : ∀ j, 0 ≤ w j) (k n : Nat) : U w k ≤ U w (k+n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h := U_step_mono w hw (k+n)
    exact Rat.le_trans ih h

theorem tail_gap_scaled (w : Nat → Rat) (hw : ∀ j, 0 ≤ w j)
    (B : Rat) (hW : ∀ j, W w j ≤ B) (k n : Nat) (hU : B < U w k) :
    0 < 2*U w (k+n)-U w (k+n+1) := by
  rw [U]
  have h1 := U_mono_add w hw k n
  have h2 := hW (k+n+1)
  grind

theorem source_initial_order :
    (18713 : Rat)/100000 > 18614/100000 ∧
    (18434 : Rat)/100000 > 16019/100000 ∧
    (15728 : Rat)/100000 > 12255/100000 ∧
    (12165 : Rat)/100000 > 12119/100000 ∧
    (11801 : Rat)/100000 > 8523/100000 ∧
    (8188 : Rat)/100000 > 5700/100000 ∧
    (256 : Rat)*(5355/100000) > 12 := by decide +kernel

#print axioms initial_missing
#print axioms later_missing
#print axioms predictable
#print axioms missing_antitone
#print axioms tilt_weights
#print axioms tree_tilt
#print axioms checked_twenty_steps
#print axioms checked_final_tuple
#print axioms checked_final_bound
#print axioms checked_nine_steps
#print axioms W_shift
#print axioms conv_step
#print axioms conv_eq_U
#print axioms W_nonneg
#print axioms U_step_mono
#print axioms U_mono_add
#print axioms tail_gap_scaled
#print axioms source_initial_order
end Hamp101
