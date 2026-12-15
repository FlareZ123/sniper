import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace Hamp59

-- The exact twenty-step recurrence from the frozen proof.
structure State where
  a : Rat
  b : Rat
  z : Rat
  q : Rat
  deriving DecidableEq

def start : State := ⟨1/2, 1/2, 2, 1⟩
def c (b z : Rat) : Rat := b + (1-b)*z
def den (s : State) : Rat := 1-(1-s.a)*c s.b s.z
def swaps (s : State) : Bool := decide (s.b / c s.b s.z < s.a)
def step (s : State) : State :=
  let t := c s.b s.z
  let b' := s.b/t
  let q' := s.q*s.a/den s
  if b' < s.a then ⟨b',s.a,t,q'⟩ else ⟨s.a,b',t,q'⟩
def orbit : Nat → State
  | 0 => start
  | n+1 => step (orbit n)
def valid (s : State) : Bool := decide (0 < s.a ∧ s.a < 1 ∧ 0 < s.b ∧ s.b < 1 ∧ 1 ≤ s.z ∧ 0 < s.q ∧ 0 < den s)
def terminal (s : State) : Rat := s.q*(1+(s.z-1)*(1-s.a)*(1-s.b)/(s.a*s.b*(1-s.z*(1-s.a*s.b))))
theorem all_steps_valid : (List.range 20).all (fun n => valid (orbit n)) = true := by decide +kernel
theorem swap_steps : ((List.range 20).filter (fun n => swaps (orbit n))).map (·+1) = [1,4,5,6,8,10,11,12,13,14,16,18,19,20] := by decide +kernel
theorem final_params : (orbit 20).a = 230553625567232/786913667555123 ∧ (orbit 20).b = 163028646368000/556360041987891 ∧ (orbit 20).z = 786913667555123/786662791239782 := by decide +kernel
theorem final_positive : valid (orbit 20) = true ∧ (orbit 20).z*(1-(orbit 20).a*(orbit 20).b) < 1 := by decide +kernel
theorem multiplier_bound : (orbit 20).q < 1167/100 := by decide +kernel
theorem moment_bound : terminal (orbit 20) < 12 := by decide +kernel
-- Alternative shorter chain uses the source's comparisons through 18.
theorem nine_step_terminal : valid (orbit 9) = true ∧ (orbit 9).z*(1-(orbit 9).a*(orbit 9).b) < 1 ∧ terminal (orbit 9) < 45/2 := by decide +kernel

-- Independent arithmetic reconstruction from published Table 1, m=23.
def counts : List Nat := [8592305829704,4442759682300,2367846591103,1174068145740,559669653171,256031157923,114186380080,49736070308,21123843993,8778930083,3543398884,1378772067,508048560,174732658,54900922,15344643,3692910,737437,116855,13885,1134,55,1]
def mass (j : Nat) : Rat := (counts[j]?.getD 0 : Rat) / (2:Rat)^44
def wt (k j : Nat) : Rat := ((k-j+1 : Nat) : Rat)/(2:Rat)^(k-j+2)
def est (k : Nat) : Rat := ((List.range (k+1)).map (fun j => wt k j * mass j)).sum
def err (k : Nat) : Rat := ((List.range (k+1)).map (wt k)).sum * (16/9*(3/4:Rat)^24)
def lo (k : Nat) := est k - err k
def hi (k : Nat) := est k + err k
theorem counts_total : counts.sum = 2^44 := by decide +kernel
theorem initial_order : hi 1 < lo 2 ∧ hi 3 < lo 1 ∧ hi 0 < lo 3 ∧ hi 4 < lo 0 ∧ hi 5 < lo 4 ∧ hi 6 < lo 5 := by decide +kernel
theorem source_seed : 12 < (2:Rat)^8*lo 6 := by decide +kernel
theorem longer_initial : hi 7 < lo 6 ∧ hi 8 < lo 7 ∧ hi 9 < lo 8 ∧ hi 10 < lo 9 := by decide +kernel
theorem shorter_seed : 45/2 < (2:Rat)^11*lo 9 := by decide +kernel

-- Exact adaptive binary-tree tilt identity. The marking rule may depend
-- arbitrarily on the history: each branch carries its own mark.
inductive Tree where
  | leaf
  | branch (marked : Bool) (absent present : Tree)

def raw (b z : Rat) : Tree → Rat
  | .leaf => 1
  | .branch m l r => (if m then (1-b)*z else 1-b)*raw b z l + b*raw b z r

def tilted (b z : Rat) : Tree → Rat
  | .leaf => 1
  | .branch m l r =>
    if m then c b z * ((1-b/c b z)*tilted b z l + (b/c b z)*tilted b z r)
    else (1-b)*tilted b z l + b*tilted b z r

theorem marked_present (b z : Rat) (h : c b z ≠ 0) : c b z*(b/c b z) = b := by
  rw [Rat.mul_comm, Rat.div_mul_cancel h]
theorem marked_absent (b z : Rat) (h : c b z ≠ 0) : c b z*(1-b/c b z) = (1-b)*z := by
  rw [Rat.sub_eq_add_neg, Rat.mul_add, Rat.mul_one, Rat.mul_neg, marked_present b z h, ← Rat.sub_eq_add_neg]
  unfold c
  rw [Rat.add_comm b, Rat.add_sub_cancel]
theorem adaptive_tilt (b z : Rat) (h : c b z ≠ 0) (t : Tree) : raw b z t = tilted b z t := by
  induction t with
  | leaf => rfl
  | branch m l r ihl ihr =>
    cases m
    · simp [raw, tilted, ihl, ihr]
    · simp only [raw, tilted, ite_true, ihl, ihr]
      rw [Rat.mul_add, ← Rat.mul_assoc, ← Rat.mul_assoc, marked_absent b z h, marked_present b z h]

-- Universal exact scaled-renewal tail comparison (rational algebra only).
def psum (w : Nat → Rat) : Nat → Rat
  | 0 => w 0
  | n+1 => psum w n + w (n+1)
def U (w : Nat → Rat) : Nat → Rat
  | 0 => w 0
  | n+1 => U w n + psum w (n+1)
def prob (w : Nat → Rat) (n : Nat) : Rat := U w n * (1/2:Rat)^(n+2)
theorem psum_nonneg (w : Nat → Rat) (hw : ∀ n, 0 ≤ w n) (n : Nat) : 0 ≤ psum w n := by
  induction n with
  | zero => exact hw 0
  | succ n ih => exact Rat.add_nonneg ih (hw (n+1))
theorem U_step (w : Nat → Rat) (hw : ∀ n, 0 ≤ w n) (n : Nat) : U w n ≤ U w (n+1) := by
  change U w n ≤ U w n + psum w (n+1)
  have hh : U w n + 0 ≤ U w n + psum w (n+1) := Rat.add_le_add_left.mpr (psum_nonneg w hw (n+1))
  simpa only [Rat.add_zero] using hh
theorem U_mono (w : Nat → Rat) (hw : ∀ n, 0 ≤ w n) (n k : Nat) (h : n ≤ k) : U w n ≤ U w k := by
  induction k with
  | zero =>
    have heq : n=0 := by omega
    subst n
    exact Rat.le_refl
  | succ k ih =>
    by_cases hn : n ≤ k
    · exact Rat.le_trans (ih hn) (U_step w hw k)
    · have heq : n=k+1 := by omega
      subst n
      exact Rat.le_refl

theorem tail_comparison (w : Nat → Rat) (hw : ∀ n, 0 ≤ w n) (M : Rat) (hM : ∀ n, psum w n ≤ M) (k0 k : Nat) (h0 : M < U w k0) (hk : k0 ≤ k) : prob w (k+1) < prob w k := by
  have h : psum w (k+1) < U w k := by
    apply Rat.not_le.mp
    intro hbad
    exact (Rat.not_le.mpr h0) (Rat.le_trans (U_mono w hw k0 k hk) (Rat.le_trans hbad (hM (k+1))))
  have hs : U w k + psum w (k+1) < U w k + U w k := Rat.add_lt_add_left.mpr h
  have hh := Rat.mul_lt_mul_of_pos_right hs (by decide +kernel : (0:Rat)<1/2)
  have he : (U w k+U w k)*(1/2:Rat) = U w k := by
    rw [Rat.add_mul, ←Rat.mul_add]
    have ht : (1/2:Rat)+1/2=1 := by decide +kernel
    rw [ht, Rat.mul_one]
  rw [he] at hh
  unfold prob
  rw [show k+1+2=(k+2)+1 by omega, Rat.pow_succ]
  change (U w k + psum w (k+1))*((1/2:Rat)^(k+2)*(1/2:Rat)) < U w k*(1/2:Rat)^(k+2)
  rw [Rat.mul_comm ((1/2:Rat)^(k+2)) (1/2:Rat), ←Rat.mul_assoc]
  exact Rat.mul_lt_mul_of_pos_right hh (Rat.pow_pos (by decide +kernel : (0:Rat)<1/2))

#print axioms all_steps_valid
#print axioms swap_steps
#print axioms final_params
#print axioms final_positive
#print axioms multiplier_bound
#print axioms moment_bound
#print axioms nine_step_terminal
#print axioms counts_total
#print axioms initial_order
#print axioms source_seed
#print axioms longer_initial
#print axioms shorter_seed
#print axioms marked_present
#print axioms marked_absent
#print axioms adaptive_tilt
#print axioms psum_nonneg
#print axioms U_step
#print axioms U_mono
#print axioms tail_comparison
end Hamp59
