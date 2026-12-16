import Std

namespace RankHigh25

def F (m : Nat) : Nat := 1 + (m+1)^2/4

theorem threshold (m : Nat) : (m+1)^2 < 4*F m := by
  unfold F
  omega

theorem origin_square (a h : Nat) (hc : 2*a+2 <= h) (hf : F a < h) :
    8*a+a^2 <= 6*h := by
  have t := threshold a
  by_cases ha : a >= 10
  · have hm : 10*a <= a*a := Nat.mul_le_mul_right a ha
    rw [Nat.pow_two, Nat.add_mul, Nat.mul_add] at t
    simp only [Nat.one_mul, Nat.mul_one] at t
    rw [Nat.pow_two]
    omega
  · have a_cases : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 ∨ a = 6 ∨ a = 7 ∨ a = 8 ∨ a = 9 := by omega
    rcases a_cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp [F] at * <;> omega

-- All numbers are integral, so the half-square estimate is cleared of denominators.
theorem origin_mass (a h c u : Nat) (hc : 2*a+2 <= h) (hf : F a < h)
    (hc4 : 4 <= c) (hu : u <= a+c) :
    u^2 <= 2*h + c^2 + h*c := by
  have t := origin_square a h hc hf
  have q : (a+c)^2 <= 2*h + c^2 + h*c := by
    have g : 4*(h-2*a) <= c*(h-2*a) := Nat.mul_le_mul_right _ hc4
    have he : h-2*a+2*a=h := by omega
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add] at t ⊢
    have ee : c * (h - 2*a) + 2 * (c*a) = h*c := by
      calc
        c*(h-2*a)+2*(c*a) = c*(h-2*a)+c*(2*a) := by simp [Nat.mul_left_comm]
        _ = c*h := by rw [← Nat.mul_add, he]
        _ = h*c := Nat.mul_comm _ _
    have ee2 : a*c=c*a := Nat.mul_comm _ _
    omega
  have hu2 : u^2 <= (a+c)^2 := by
    rw [Nat.pow_two, Nat.pow_two]
    exact Nat.mul_le_mul hu hu
  exact Nat.le_trans hu2 q


theorem residual_positive (u a m : Nat) (hu : 2*F m <= u^2) (ha : 2*F a < F m) :
    a+1 < u := by
  have t := threshold a
  by_cases hh : u <= a+1
  · exfalso
    have hs : u^2 <= (a+1)^2 := by
      simp only [Nat.pow_two]
      exact Nat.mul_le_mul hh hh
    omega
  · omega

theorem residual_four (u a m : Nat) (hu : 2*F m <= u^2)
    (ha : 3*F a < F m) (hm : 27 <= m) : a+4 <= u := by
  have t := threshold a
  have tm := threshold m
  by_cases hu3 : u <= a+3
  · exfalso
    have hs : u^2 <= (a+3)^2 := by
      simp only [Nat.pow_two]
      exact Nat.mul_le_mul hu3 hu3
    have u_big : 11 <= u := by
      by_cases hb : u <= 10
      · have hs2 : u^2 <= 100 := by
          simp only [Nat.pow_two]
          exact Nat.mul_le_mul hb hb
        have hb2 : 28 <= m+1 := by omega
        have hs3 : 784 <= (m+1)^2 := by
          simp only [Nat.pow_two]
          exact Nat.mul_le_mul hb2 hb2
        omega
      · omega
    have a8 : 8 <= a := by omega
    have a_square : 8*a <= a*a := Nat.mul_le_mul_right a a8
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add] at t hs hu
    simp only [Nat.one_mul, Nat.mul_one] at t
    omega
  · omega

theorem cardinality_gate (m : Nat) (hd : 7*(m+1) < F m) : 27 <= m := by
  unfold F at hd
  by_cases h1 : m+1 <= 27
  · have hm := Nat.mul_le_mul_right (m+1) h1
    rw [Nat.pow_two] at hd
    omega
  · omega

theorem floor_layer (n : Nat) : n^2+2*n <= 4*(F n-1) := by
  have h : n%2=0 ∨ n%2=1 := by omega
  let k := n/2
  rcases h with h|h
  · have hn : n=2*k := by dsimp [k]; omega
    rw [hn]
    unfold F
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    have he : (2*k)*(2*k)=4*(k*k) := by rw [Nat.mul_mul_mul_comm]
    rw [he]
    omega
  · have hn : n=2*k+1 := by dsimp [k]; omega
    rw [hn]
    unfold F
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    have he : (2*k)*(2*k)=4*(k*k) := by rw [Nat.mul_mul_mul_comm]
    rw [he]
    omega

theorem tail_budget (m : Nat) (hm : 200 <= m) :
    2*F m <= (m-2*m/7)^2 := by
  let u := m-2*m/7
  have hu : 5*m <= 7*u := by dsimp [u]; omega
  have h1 : (5*m)*(5*m) <= (7*u)*(7*u) := Nat.mul_le_mul hu hu
  have h2 : (5*m)*(5*m)=25*(m*m) := by rw [Nat.mul_mul_mul_comm]
  have h3 : (7*u)*(7*u)=49*(u*u) := by rw [Nat.mul_mul_mul_comm]
  have h4 : 200*m <= m*m := Nat.mul_le_mul_right m hm
  have hF : 4*F m <= (m+1)^2+4 := by unfold F; omega
  rw [h2,h3] at h1
  simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at hF
  change 2*F m <= u^2
  rw [Nat.pow_two]
  omega

theorem tail_seed (m : Nat) (hm : 200 <= m) : m <= 2*F (m/10) := by
  let n := m/10
  have h1 : m <= 10*(n+1) := by dsimp [n]; omega
  have h2 : m*m <= (10*(n+1))*(10*(n+1)) := Nat.mul_le_mul h1 h1
  have he : (10*(n+1))*(10*(n+1))=100*((n+1)*(n+1)) := by rw [Nat.mul_mul_mul_comm]
  rw [he] at h2
  have h3 : 200*m <= m*m := Nat.mul_le_mul_right m hm
  have hf := threshold n
  rw [Nat.pow_two] at hf
  change m <= 2*F n
  omega

theorem tail_step_counts (m : Nat) (hm : 200 <= m) :
    9*m <= 50*(2*m/7-m/10) ∧ 8*m <= 5*(2*m-2*m/7-m/10+5) := by
  omega

-- The scaled bound z >= m/2 + 9 m^2/250 beats (m+1)^2/28.
theorem tail_margin (m z : Nat) (hm : 200 <= m)
    (hz : 250*z >= 125*m+9*m^2) : F m-1 < 7*z := by
  have hf : 4*(F m-1) <= (m+1)^2 := by unfold F; omega
  simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at hf hz
  omega

def budget (m : Nat) : Nat := m/4 + (if m=27 ∨ m=31 then 1 else 0)

def advance (x z : Nat) : Nat :=
  z + max (min ((z+2)/2) ((x+5)/4)) ((z*(x+1-z)+x-1)/x)

-- Iterate x = m,m-1,...,m-budget+1. This fold records the order explicitly.
def runGreedy (m b : Nat) : Nat := (List.range b).foldl (fun z i => advance (m-i) z) 1

def finiteCheck (m : Nat) : Bool :=
  let b := budget m
  decide (b < m ∧ 2*F m <= (m-b)^2 ∧ F m-1 < 7*runGreedy m b)

#eval (List.range 173).all (fun i => finiteCheck (i+27))

set_option maxRecDepth 50000 in
set_option maxHeartbeats 0 in
theorem finite_gate : (List.range 173).all (fun i => finiteCheck (i+27)) = true := by decide

#print axioms threshold
#print axioms origin_square
#print axioms origin_mass
#print axioms residual_positive
#print axioms residual_four
#print axioms cardinality_gate
#print axioms floor_layer
#print axioms tail_budget
#print axioms tail_seed
#print axioms tail_step_counts
#print axioms tail_margin
#print axioms finite_gate

end RankHigh25
