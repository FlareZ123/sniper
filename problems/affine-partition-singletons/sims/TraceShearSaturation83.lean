import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TraceShearSaturation83

-- The arithmetic Radon inversion after cancellation of the common trace-fibre size.
theorem incidenceCancel (p m R h r N n a z : Int)
    (_hp : p > 0) (hm : m > 0) (hR : R = p*r)
    (hr : 2*(h+r) = m*(p+1))
    (hcount : m*(R-N)+m*p*n = (m*p-2)*r + m*(a+1) + m*(z+1) - 2*h) :
    p*n-N = a+z-(p-1) := by
  have he : m*(p*n-N-(a+z-(p-1))) = 0 := by grind
  have hz : p*n-N-(a+z-(p-1)) = 0 := by
    exact (Int.mul_eq_zero.mp he).resolve_left (by omega)
  omega

-- Cyclic digit wrap in the exact incidence inverse.
theorem digitWrap (p a j : Int) (_hp : p > 1) (ha : 0 ≤ a ∧ a < p)
    (hj : 0 ≤ j ∧ j < p) :
    a + ((j-1-a) % p) - (p-1) = if a < j then j-p else j := by
  by_cases h : a < j
  · rw [if_pos h, Int.emod_eq_of_lt] <;> omega
  · rw [if_neg h]
    have he : (j-1-a) % p = j-1-a+p := by
      have hh : 0 ≤ j-1-a+p ∧ j-1-a+p < p := by omega
      calc
        (j-1-a)%p = ((j-1-a)+p)%p := by simp
        _ = j-1-a+p := Int.emod_eq_of_lt hh.1 hh.2
    rw [he]; omega

-- Pairwise root budget in the minimal regime, when projected polynomials are distinct.
-- D = sum_b choose(N_b,2); 3D=R(p-2) and 2R=q(p-1).
theorem saturatedPairBudget (q p R D : Int)
    (hR : 2*R=q*(p-1)) (hD : 3*D=R*(p-2)) :
    2*(R*(R-1)-D)=(q-2)*R*(p-1)+4*D := by grind

theorem endpointBudget (q p R n u v : Int)
    (hR : 2*R=q*(p-1))
    (hs : (q-2)*(p-1)+(p-u-1)+(p-v-1)=2*(R-1)-(n-1)) :
    u+v=n+1 := by grind

-- In characteristic 3 the saturated endpoint constraints force exactly three types.
def endpointType (r a u v : Nat) : Bool :=
  let j := (4-r)%3
  j != 0 && j <= a && a < 3 && 1 <= u && u <= a &&
  1 <= v && v <= (3-(a+r)%3)%3 && u+v == 4-j

def expectedType (r a u v : Nat) : Bool :=
  (r==0 && a==1 && u==1 && v==2) ||
  (r==0 && a==2 && u==2 && v==1) ||
  (r==2 && a==2 && u==1 && v==1)

def checkTypes : Bool := (List.range 3).all fun r => (List.range 3).all fun a =>
  (List.range 3).all fun u => (List.range 3).all fun v => endpointType r a u v == expectedType r a u v

theorem exactTypes : checkTypes = true := by decide

def labelMatches : Bool := (List.range 3).all fun r => (List.range 3).all fun a =>
  (List.range 3).all fun u => (List.range 3).all fun v =>
  !expectedType r a u v || (v+3-u+r)%3 == a

theorem derivativeTrace : labelMatches = true := by decide

-- Every double contributes twice its lost roots to the single-curve deficit.
theorem duplicateDichotomy (q d δ : Int) (hd : 0 < d)
    (hq : q % 2 = 1) (hδ : δ = q+2-4*d) (hn : 0 ≤ δ)
    (hbudget : 2*d*δ ≤ 2*d) : q % 4 = 3 ∧ 4*d=q+1 ∧ δ=1 := by
  have hle : δ ≤ 1 := by
    by_cases h : δ ≤ 1
    · exact h
    · have h2 : δ ≥ 2 := by omega
      have ht : 2*d*2 ≤ 2*d*δ := Int.mul_le_mul_of_nonneg_left h2 (by omega)
      omega
  omega

#print axioms duplicateDichotomy
#print axioms incidenceCancel
#print axioms digitWrap
#print axioms saturatedPairBudget
#print axioms endpointBudget
#print axioms exactTypes
#print axioms derivativeTrace
end TraceShearSaturation83
