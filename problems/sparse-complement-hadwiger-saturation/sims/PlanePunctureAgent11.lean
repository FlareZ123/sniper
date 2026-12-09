import Std

namespace PlanePuncture

-- The integer counting obligations for clique-minor branch sets.
theorem pureLineBound (q m k z t A : Int) (hq : 2 ≤ q)
    (ht : t ≤ z-k) (hl : m-3*z+2*k+4*t ≤ 2*A)
    (hu : 2*A ≤ 2*t+q*t+1) :
    z*(q+1) ≥ m-1+k*q := by
  have h := Int.mul_le_mul_of_nonneg_left ht (show 0 ≤ q-2 by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h
  rw [Int.mul_comm q z, Int.mul_comm q k] at h
  rw [Int.mul_add, Int.mul_one]
  omega

theorem purePointBound (q m k z t A : Int) (hq : 2 ≤ q)
    (ht : t ≤ z-2*k) (hl : m-3*z+6*k+4*t ≤ 2*A)
    (hu : 2*A ≤ 2*t+q*(t+k)+1) :
    z*(q+1) ≥ m-1+(q+2)*k := by
  have h := Int.mul_le_mul_of_nonneg_left ht (show 0 ≤ q-2 by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h
  rw [Int.mul_comm q z] at h
  rw [show q*(2*k) = 2*(q*k) by rw [← Int.mul_assoc, Int.mul_comm q 2, Int.mul_assoc]] at h
  simp only [Int.mul_add, Int.add_mul, Int.mul_one] at hu ⊢
  omega

-- The number q^2+q+1 of points is odd.
theorem planeOdd (q : Int) : (q*q+q+1)%2 = 1 := by
  have h : q%2 = 0 ∨ q%2 = 1 := by omega
  calc
    (q*q+q+1)%2 = (((q%2)*(q%2))%2+q%2+1)%2 := by
      rw [Int.add_emod (q*q+q) 1 2, Int.add_emod (q*q) q 2, Int.mul_emod q q 2]
      omega
    _ = 1 := by rcases h with h | h <;> simp [h]

theorem roundBound (q k z : Int) (hq : 2 ≤ q) (hk : k ≤ q+1)
    (hz : z%2 = 1) (h : z*(q+1) ≥ q*(q+1)+k*q) : q+k ≤ z := by
  by_cases hn : q+k ≤ z
  · exact hn
  ·
    have hle : z ≤ q+k-1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_right hle (show 0 ≤ q+1 by omega)
    simp only [Int.sub_mul, Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one] at hm h
    have he : k = q+1 := by omega
    have hz' : z ≤ q+k-2 := by omega
    have hm' := Int.mul_le_mul_of_nonneg_right hz' (show 0 ≤ q+1 by omega)
    simp only [Int.sub_mul, Int.add_mul, Int.mul_add, Int.mul_one] at hm'
    omega

theorem pureLineUpper (q m k b s t A : Int) (hq : 2 ≤ q)
    (hk : k ≤ q+1) (hm : m=q*q+q+1) (hs : s=m-t)
    (hcount : 2*b ≤ 2*m-k+s) (hsize : 3*b-(2*m-k)-2*s ≤ A)
    (hcap : 2*A ≤ 2*t+q*t+1) : 2*b ≤ 3*m-q-k := by
  let z := 3*m-2*b
  have hz : z%2=1 := by have ho := planeOdd q; omega
  have hp := pureLineBound q m k z t A hq (by omega) (by omega) hcap
  have h' : z*(q+1) ≥ q*(q+1)+k*q := by
    simp only [Int.mul_add, Int.mul_one] at hp ⊢
    omega
  have := roundBound q k z hq hk hz h'
  omega

theorem purePointUpper (q m k b s t A : Int) (hq : 2 ≤ q)
    (hk0 : 0 ≤ k) (hk : k ≤ q+1) (hm : m=q*q+q+1) (hs : s=m-k-t)
    (hcount : 2*b ≤ 2*m-k+s) (hsize : 3*b-(2*m-k)-2*s ≤ A)
    (hcap : 2*A ≤ 2*t+q*(t+k)+1) : 2*b ≤ 3*m-q-k := by
  let z := 3*m-2*b
  have hz : z%2=1 := by have ho := planeOdd q; omega
  have hp := purePointBound q m k z t A hq (by omega) (by omega) hcap
  have h' : z*(q+1) ≥ q*(q+1)+k*q := by
    simp only [Int.mul_add, Int.add_mul, Int.mul_one] at hp ⊢
    rw [Int.mul_comm q k] at hp
    omega
  have := roundBound q k z hq hk hz h'
  omega

theorem mixedUpper (q m k b s : Int) (hs : s ≤ m-q)
    (hcount : 2*b ≤ 2*m-k+s) : 2*b ≤ 3*m-q-k := by omega

-- A list of chosen numbers fits capacities with prescribed parity.
inductive Fits : List Nat → List Nat → Prop where
  | nil : Fits [] []
  | cons {x y : Nat} {xs ys : List Nat} :
      y ≤ x → y%2 = x%2 → Fits xs ys → Fits (x::xs) (y::ys)

def oddSum (xs : List Nat) : Nat := (xs.map (· % 2)).sum

theorem oddSum_parity (xs : List Nat) : oddSum xs % 2 = xs.sum % 2 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [oddSum, List.map_cons, List.sum_cons] at ih ⊢
    omega

theorem oddSum_length (xs : List Nat) : oddSum xs ≤ xs.length := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    simp only [oddSum, List.map_cons, List.sum_cons, List.length_cons] at ih ⊢
    omega

-- Exact parity-constrained allocation into a finite list of capacities.
theorem allocate (xs : List Nat) (t : Nat) (hlo : oddSum xs ≤ t)
    (hhi : t ≤ xs.sum) (hp : t%2=xs.sum%2) :
    ∃ ys : List Nat, Fits xs ys ∧ ys.sum=t := by
  induction xs generalizing t with
  | nil =>
    simp only [List.sum_nil] at hhi
    exact ⟨[], Fits.nil, by simp; omega⟩
  | cons x xs ih =>
    have he : oddSum (x::xs) = x%2+oddSum xs := by rfl
    have hs : (x::xs).sum = x+xs.sum := by rfl
    have ho := oddSum_parity xs
    let w := min (x/2) ((t-(x%2+oddSum xs))/2)
    let y := x%2+2*w
    have hw1 : w ≤ x/2 := Nat.min_le_left ..
    have hw2 : w ≤ (t-(x%2+oddSum xs))/2 := Nat.min_le_right ..
    have hy : y ≤ x := by omega
    have hyp : y%2=x%2 := by omega
    have hl : oddSum xs ≤ t-y := by omega
    have hyt : y ≤ t := by omega
    have hpar : (t-y)%2=xs.sum%2 := by omega
    have hh : t-y ≤ xs.sum := by
      by_cases hc : x/2 ≤ (t-(x%2+oddSum xs))/2
      · have : w=x/2 := Nat.min_eq_left hc
        omega
      · have : w=(t-(x%2+oddSum xs))/2 := Nat.min_eq_right (by omega)
        have hox : oddSum xs ≤ xs.sum := by
          clear ih hhi hp hpar ho hlo he hs hw1 hw2 hy hyp hl hyt hc this
          induction xs with
          | nil => decide
          | cons a as hi => simp only [oddSum, List.map_cons, List.sum_cons] at hi ⊢; omega
        omega
    obtain ⟨ys, hf, hsum⟩ := ih (t-y) hl hh hpar
    exact ⟨y::ys, Fits.cons hy hyp hf, by simp only [List.sum_cons]; omega⟩

end PlanePuncture
#print axioms PlanePuncture.pureLineBound
#print axioms PlanePuncture.purePointBound
#print axioms PlanePuncture.planeOdd
#print axioms PlanePuncture.roundBound
#print axioms PlanePuncture.pureLineUpper
#print axioms PlanePuncture.purePointUpper
#print axioms PlanePuncture.mixedUpper
#print axioms PlanePuncture.allocate
