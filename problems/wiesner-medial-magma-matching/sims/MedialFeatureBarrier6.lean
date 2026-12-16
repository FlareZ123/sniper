import Std
import Lean

namespace MedialFeatureBarrier6

def d0 : Rat := 7/32
def c : Rat := 7/96

-- The transversal's maximal selected endpoint mass at high states.
theorem active_bound_identity (a : Rat) :
    (7/12)*(1/2)+(3/8)*((1/3)*(3/4+a/4)+(2/3)*(3/4))+
      (1/24)*(7/8+a/8) = 39/64+7*a/192 := by grind

theorem imbalance_identity (a : Rat) :
    2*(39/64+7*a/192)-1 = d0+c*a := by
  unfold d0 c
  grind

theorem root_linear (a s : Rat) (ha0 : 0 ≤ a) (ha1 : a ≤ 1)
    (hs : 0 ≤ s) (hsq : s*s ≤ 1-a) :
    2*s ≤ 2-a := by
  by_cases hh : 2*s ≤ 2-a
  · exact hh
  · have hh2 := Rat.not_le.mp hh
    have ht : 0 < 2*s-(2-a) := by grind
    have ht2 : 0 < 2*s+(2-a) := by grind
    have hp := Rat.mul_pos ht ht2
    have hn := Rat.mul_nonneg ha0 ha0
    grind

theorem feature_scalar (D a s : Rat) (hD : 0 ≤ D)
    (ha0 : 0 ≤ a) (ha1 : a ≤ 1) (hs : 0 ≤ s)
    (hsq : s*s ≤ 1-a) (hd : D ≤ d0+c*a) :
    D*(1+2*s) ≤ 21/32 := by
  have hroot := root_linear a s ha0 ha1 hs hsq
  have h1 : 0 ≤ 1+2*s := by grind
  have h2 : 0 ≤ d0+c*a := by unfold d0 c; grind
  have h3 : 1+2*s ≤ 3-a := by grind
  calc
    D*(1+2*s) ≤ (d0+c*a)*(1+2*s) := Rat.mul_le_mul_of_nonneg_right hd h1
    _ ≤ (d0+c*a)*(3-a) := Rat.mul_le_mul_of_nonneg_left h3 h2
    _ = 21/32-(7/96)*a*a := by unfold d0 c; grind
    _ ≤ 21/32 := by
      have hh := Rat.mul_nonneg (show (0:Rat) ≤ 7/96 by decide +kernel) ha0
      have hp := Rat.mul_nonneg hh ha0
      grind

theorem barrier (D a s B M : Rat) (hD : 0 ≤ D)
    (ha0 : 0 ≤ a) (ha1 : a ≤ 1) (hs : 0 ≤ s)
    (hsq : s*s ≤ 1-a) (hd : D ≤ d0+c*a)
    (hb : B ≤ 2*D*s) (hm : 7-D-B ≤ M) :
    203/32 ≤ M := by
  have h := feature_scalar D a s hD ha0 ha1 hs hsq hd
  grind

def cutoff : Rat := 609/200

def coeffA : List Rat :=
  [8365427,0,-7912128,7912128,2494464,-4988928,2232320,
    786432,-786432,262144]
def coeffB : List Rat := [139,64,-278,-128,139,64,0,0,0,0]
def coeff (i : Nat) : Rat :=
  coeffA.getD i 0 - 2048*cutoff^3*coeffB.getD i 0

def factorial : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*factorial n

def choose (n k : Nat) : Nat :=
  if k > n then 0 else factorial n / (factorial k * factorial (n-k))

-- Coefficient of t^j after replacing p by (i+t)/16.
def shifted (i j : Nat) : Rat :=
  (List.range (10-j)).foldl (fun s r =>
    s+coeff (j+r)*(choose (j+r) j : Rat)*((i : Rat)/16)^r*(1/16:Rat)^j) 0

-- Conversion from power basis to degree-nine Bernstein basis.
def bernstein (i k : Nat) : Rat :=
  (List.range (k+1)).foldl (fun s j =>
    s+shifted i j*(choose k j : Rat)/(choose 9 j : Rat)) 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bernstein_positive : ∀ i : Fin 16, ∀ k : Fin 10,
    0 < bernstein i.val k.val := by decide +kernel

theorem bernstein_min_entry : bernstein 2 5 = 16684469716589/10752000000 := by decide +kernel

theorem cutoff_order : (3:Rat) < cutoff ∧ cutoff < 153/50 := by decide +kernel

#print axioms active_bound_identity
#print axioms imbalance_identity
#print axioms root_linear
#print axioms feature_scalar
#print axioms barrier
#print axioms bernstein_positive
#print axioms bernstein_min_entry
#print axioms cutoff_order
end MedialFeatureBarrier6
