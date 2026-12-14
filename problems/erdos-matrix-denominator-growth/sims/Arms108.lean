import Std

namespace Arms108

def Good (k r s t : Int) : Prop :=
  Int.gcd (k+r) (3*k+3) = 1 ∧ Int.gcd (k+s) (3*k+3) = 1 ∧
  Int.gcd (k+t) (3*k+3) = 1 ∧
  Int.gcd (2*(k+r)+1) (2*(k+s)+1) = 1 ∧
  Int.gcd (2*(k+r)+1) (2*(k+t)+1) = 1 ∧
  Int.gcd (2*(k+s)+1) (2*(k+t)+1) = 1

def Reduced (k r s t : Int) : Prop :=
  Int.gcd (k+r) (3-3*r) = 1 ∧ Int.gcd (k+s) (3-3*s) = 1 ∧
  Int.gcd (k+t) (3-3*t) = 1 ∧
  Int.gcd (2*(k+r)+1) (2*(s-r)) = 1 ∧
  Int.gcd (2*(k+r)+1) (2*(t-r)) = 1 ∧
  Int.gcd (2*(k+s)+1) (2*(t-s)) = 1

private theorem first (k r : Int) : Int.gcd (k+r) (3*k+3) = Int.gcd (k+r) (3-3*r) := by
  have h : 3*k+3 = (3-3*r) + 3*(k+r) := by omega
  rw [h, Int.gcd_add_mul_right_right]

private theorem second (k r s : Int) :
  Int.gcd (2*(k+r)+1) (2*(k+s)+1) = Int.gcd (2*(k+r)+1) (2*(s-r)) := by
  have h : 2*(k+s)+1 = 2*(s-r)+1*(2*(k+r)+1) := by omega
  rw [h, Int.gcd_add_mul_right_right]

theorem reduced_iff (k r s t : Int) : Good k r s t ↔ Reduced k r s t := by
  simp only [Good, Reduced, first, second]

private theorem gcdPeriod (k a b c M : Int) (h : c ∣ a*M) :
  Int.gcd (a*k+b) c = Int.gcd (a*(k%M)+b) c := by
  obtain ⟨q,hq⟩ := h
  have he : a*k+b = (a*(k%M)+b) + (q*(k/M))*c := by
    calc
      a*k+b = a*(k%M+M*(k/M))+b := by rw [Int.emod_add_mul_ediv]
      _ = (a*(k%M)+b)+(a*M)*(k/M) := by rw [Int.mul_add, Int.mul_assoc]; ac_rfl
      _ = _ := by rw [hq]; ac_rfl
  rw [he, Int.gcd_add_mul_right_left]

private theorem period (k r s t M : Int)
  (h1 : (3-3*r) ∣ M) (h2 : (3-3*s) ∣ M) (h3 : (3-3*t) ∣ M)
  (h4 : (2*(s-r)) ∣ 2*M) (h5 : (2*(t-r)) ∣ 2*M) (h6 : (2*(t-s)) ∣ 2*M) :
  Good k r s t ↔ Good (k%M) r s t := by
  rw [reduced_iff, reduced_iff]
  unfold Reduced
  have p1 := gcdPeriod k 1 r (3-3*r) M (by simpa using h1)
  have p2 := gcdPeriod k 1 s (3-3*s) M (by simpa using h2)
  have p3 := gcdPeriod k 1 t (3-3*t) M (by simpa using h3)
  have p4 := gcdPeriod k 2 (2*r+1) (2*(s-r)) M h4
  have p5 := gcdPeriod k 2 (2*r+1) (2*(t-r)) M h5
  have p6 := gcdPeriod k 2 (2*s+1) (2*(t-s)) M h6
  simp only [Int.one_mul] at p1 p2 p3
  simp only [Int.mul_add, Int.add_assoc] at *
  rw [p1,p2,p3,p4,p5,p6]

-- A finite certificate on reduced residues; checked by kernel reduction.
def Five (k : Int) : Prop :=
  Good k (-1) 0 3 ∨ Good k (-2) 0 4 ∨ Good k (-2) (-1) 5 ∨
  Good k (-4) 2 4 ∨ Good k (-5) 2 5

instance (k r s t : Int) : Decidable (Good k r s t) := inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))
instance (k : Int) : Decidable (Five k) := inferInstanceAs (Decidable (_ ∨ _ ∨ _ ∨ _ ∨ _))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem finiteFive : ∀ k : Fin 2520, (Int.ofNat k.val) % 2 = 0 → Five (Int.ofNat k.val) := by decide

theorem fiveCover (k : Int) (hk : k % 2 = 0) : Five k := by
  have h1 := period k (-1) 0 3 2520 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have h2 := period k (-2) 0 4 2520 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have h3 := period k (-2) (-1) 5 2520 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have h4 := period k (-4) 2 4 2520 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have h5 := period k (-5) 2 5 2520 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  unfold Five
  rw [h1,h2,h3,h4,h5]
  have hn := Int.emod_nonneg k (by decide : (2520:Int) ≠ 0)
  have hl := Int.emod_lt_of_pos k (by decide : (2520:Int)>0)
  let i : Fin 2520 := ⟨(k%2520).toNat, by omega⟩
  have hc : Int.ofNat i.val = k%2520 := Int.toNat_of_nonneg hn
  have hf := finiteFive i
  rw [hc] at hf
  exact hf (by omega)

#print axioms reduced_iff
#print axioms fiveCover
end Arms108
