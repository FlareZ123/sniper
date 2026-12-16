import Std
namespace WeightedPrefixAgent48
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Exact obstruction: at depth five there are 1,3,3,1 coins of weights 2,4,8,16.
theorem residual4 (r1 r2 r3 r4 : Nat)
    (h1 : r1 ≤ 1) (h2 : r2 ≤ 3) (h3 : r3 ≤ 3) (h4 : r4 ≤ 1)
    (hm : 2*r1 + 4*r2 + 8*r3 + 16*r4 = 4) :
    r1 = 0 ∧ r2 = 1 ∧ r3 = 0 ∧ r4 = 0 := by omega

theorem residual8 (r2 r3 : Nat) (h2 : r2 ≤ 1) (_h3 : r3 ≤ 1)
    (hm : 4*r2 + 8*r3 = 8) : r2 = 0 ∧ r3 = 1 := by omega

theorem depth7_impossible (r3 r4 : Nat) : 8*r3+16*r4 ≠ 4 := by omega

def S (q : Rat) : Rat := (1-q) + q^2 + (1-q)*q^4 + 6*(1-q)^3*q^2 + (1-q)^2*q^4 + (1-q)^2*q^5

theorem biased_identity (q : Rat) :
    1-S q = (1-q)*q*((1-2*q)^3+q^5) := by
  unfold S
  grind

theorem bracket_nonneg (q : Rat) (h0 : 0 ≤ q) (h1 : q ≤ 1) :
    0 ≤ (1-2*q)^3 + q^5 := by
  by_cases h : 0 ≤ 1-2*q
  · exact Rat.add_nonneg (Rat.pow_nonneg h) (Rat.pow_nonneg h0)
  · have hq : 0 ≤ 2*q-1 := by grind
    have hs : 0 ≤ (1-q)*(1-q) := Rat.mul_nonneg (by grind) (by grind)
    have hb : 2*q-1 ≤ q*q := by grind
    have hsq : (2*q-1)*(2*q-1) ≤ (q*q)*(q*q) := by
      exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hb hq)
        (Rat.mul_le_mul_of_nonneg_left hb (Rat.mul_nonneg h0 h0))
    have hc : (2*q-1)*(2*q-1)*(2*q-1) ≤ (q*q)*(q*q)*(q*q) := by
      exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hsq hq)
        (Rat.mul_le_mul_of_nonneg_left hb (Rat.mul_nonneg (Rat.mul_nonneg h0 h0) (Rat.mul_nonneg h0 h0)))
    have h6 : q^6 ≤ q^5 := by
      have hh := Rat.mul_le_mul_of_nonneg_left h1 (Rat.pow_nonneg (n:=5) h0)
      grind
    grind

theorem all_biased_kraft (q : Rat) (h0 : 0 ≤ q) (h1 : q ≤ 1) : S q ≤ 1 := by
  have hb := bracket_nonneg q h0 h1
  have h := Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ 1-q by grind) h0) hb
  rw [← biased_identity] at h
  grind

def pairs : List (Nat × Nat) := [(0,0),(0,1),(0,7),(0,13),(0,14),(3,0),(3,2),(3,4),(3,6),(8,0),(8,2),(8,4),(8,6),(11,0),(11,1),(11,2)]
def F (j : Nat) : Nat := (pairs.filter (fun x => x.1+x.2 == j)).length

def conv (f g : Nat → Nat) (j : Nat) : Nat := ((List.range (j+1)).map (fun i => f i * g (j-i))).sum
def F2 := conv F F
def F3 := conv F2 F
def cumulative (f : Nat → Nat) (j : Nat) : Nat := ((List.range (j+1)).map f).sum

theorem shor_square_capacity : (List.range 29).all (fun j => cumulative F2 j ≤ (j+2)*(j+1)/2) = true := by decide

theorem shor_cube_capacity : (List.range 43).all (fun j => cumulative F3 j ≤ (j+3)*(j+2)*(j+1)/6) = true := by decide

#print axioms residual4
#print axioms residual8
#print axioms depth7_impossible
#print axioms biased_identity
#print axioms bracket_nonneg
#print axioms all_biased_kraft
#print axioms shor_square_capacity
#print axioms shor_cube_capacity
end WeightedPrefixAgent48
