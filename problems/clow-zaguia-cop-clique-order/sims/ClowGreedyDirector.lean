import Std

namespace ClowGreedyDirector

def kernel (i j : Nat) : Rat :=
  (min i j : Rat) / (2 * (max i j : Rat)) + (if i = j then 1/2 else 0)

def row (w : List Rat) (i : Nat) : Rat :=
  ((List.range w.length).map fun j => w[j]! * kernel i (j+1)).sum

def energy (w : List Rat) : Rat :=
  ((List.range w.length).map fun i => w[i]! * row w (i+1)).sum

def w1 : List Rat := [699/1000,301/1000]
def w2 : List Rat := [579/1000,311/1000,110/1000]
def w3 : List Rat := [460/1000,278/1000,174/1000,88/1000]

def endpoints (a b q l u : Rat) : Prop :=
  0 < b ∧ 0 < l ∧ l ≤ u ∧ 0 < a-b*u ∧ 3*b*u ≤ 2*a ∧
  (7/8)*q < l*(a-b*l)^2 ∧ (7/8)*q < u*(a-b*u)^2

theorem cert1_energy : energy w1 = 1368803/2000000 := by decide +kernel
theorem cert2_energy : energy w2 = 3468799/6000000 := by decide +kernel
theorem cert3_energy : energy w3 = 60451/125000 := by decide +kernel

theorem cert1_rows : (List.range 3).all (fun n => decide (4293/4000 - (299/1000)*(n+1 : Rat) ≤ row w1 (n+1))) = true := by decide +kernel
theorem cert2_rows : (List.range 4).all (fun n => decide (10297/12000 - (183/1000)*(n+1 : Rat) ≤ row w2 (n+1))) = true := by decide +kernel
theorem cert3_rows : (List.range 6).all (fun n => decide (2657/4000 - (12/125)*(n+1 : Rat) ≤ row w3 (n+1))) = true := by decide +kernel

theorem cert1_cut : (4293/4000 : Rat) ≤ (299/1000)*4 := by decide +kernel
theorem cert2_cut : (10297/12000 : Rat) ≤ (183/1000)*5 := by decide +kernel
theorem cert3_cut : (2657/4000 : Rat) ≤ (12/125)*7 := by decide +kernel

theorem cert1_endpoints : endpoints (4293/4000) (299/1000) (energy w1) 1 (7/5) := by unfold endpoints; decide +kernel
theorem cert2_endpoints : endpoints (10297/12000) (183/1000) (energy w2) (7/5) (7/4) := by unfold endpoints; decide +kernel
theorem cert3_endpoints : endpoints (2657/4000) (12/125) (energy w3) (7/4) 3 := by unfold endpoints; decide +kernel

theorem weight_pos : (w1++w2++w3).all (fun x => decide (0 < x)) = true := by decide +kernel
theorem weight_sums : w1.sum = 1 ∧ w2.sum = 1 ∧ w3.sum = 1 := by decide +kernel

theorem tail_exp_left : (9 : Rat) < 1 + (16/7) + (16/7)^2/2 + (16/7)^3/6 + (16/7)^4/24 := by decide +kernel
theorem tail_exp_right : (15 : Rat) < 1 + (96/35) + (96/35)^2/2 + (96/35)^3/6 + (96/35)^4/24 + (96/35)^5/120 + (96/35)^6/720 := by decide +kernel

theorem chordIdentity (a b l u t : Rat) :
  let x := (1-t)*l + t*u
  x*(a-b*x)^2 - ((1-t)*(l*(a-b*l)^2)+t*(u*(a-b*u)^2)) =
  b*t*(1-t)*(u-l)^2*(2*a-b*(l+u+x)) := by
  dsimp
  grind

theorem chordLower (a b l u t q : Rat)
  (hb : 0 ≤ b) (hlu : l ≤ u) (ht : 0 ≤ t) (ht1 : t ≤ 1)
  (hc : 3*b*u ≤ 2*a) (hl : q ≤ l*(a-b*l)^2) (hu : q ≤ u*(a-b*u)^2) :
  let x := (1-t)*l+t*u
  q ≤ x*(a-b*x)^2 := by
  dsimp
  have ht0 : 0 ≤ 1-t := by grind
  have hxa := Rat.mul_le_mul_of_nonneg_left hlu ht0
  have hx : (1-t)*l+t*u ≤ u := by grind
  have hs : l+u+((1-t)*l+t*u) ≤ 3*u := by grind
  have hp := Rat.mul_le_mul_of_nonneg_left hs hb
  have hr : 0 ≤ 2*a-b*(l+u+((1-t)*l+t*u)) := by grind
  have hd : 0 ≤ u-l := by grind
  have hd2 : 0 ≤ (u-l)^2 := Rat.pow_nonneg hd
  have hnon := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hb ht) ht0) hd2) hr
  have hi := chordIdentity a b l u t
  dsimp at hi
  have h1 := Rat.mul_le_mul_of_nonneg_left hl ht0
  have h2 := Rat.mul_le_mul_of_nonneg_left hu ht
  grind

#print axioms cert1_energy
#print axioms cert2_energy
#print axioms cert3_energy
#print axioms cert1_rows
#print axioms cert2_rows
#print axioms cert3_rows
#print axioms cert1_cut
#print axioms cert2_cut
#print axioms cert3_cut
#print axioms cert1_endpoints
#print axioms cert2_endpoints
#print axioms cert3_endpoints
#print axioms weight_pos
#print axioms weight_sums
#print axioms tail_exp_left
#print axioms tail_exp_right
#print axioms chordIdentity
#print axioms chordLower
end ClowGreedyDirector
