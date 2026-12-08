import Std
import Lean

namespace MedialLiftBias6

def dot (a v : Fin 8) : Bool :=
  ((a.val % 2 * (v.val % 2) +
    (a.val / 2 % 2) * (v.val / 2 % 2) +
    (a.val / 4) * (v.val / 4)) % 2) == 1

def score (a b v : Fin 8) : Nat :=
  (if dot a v then 1 else 0) + (if dot b v then 1 else 0)

def bothCount (a b : Fin 8) : Nat :=
  ((List.finRange 8).filter (fun v => dot a v && dot b v)).length

-- Distinct linear forms on the three-dimensional kernel cannot be
-- simultaneously one at more than two of its seven nonzero points.
theorem at_most_two :
    ∀ a b : Fin 8, a ≠ b → bothCount a b ≤ 2 := by decide +kernel

-- For dimensions 1, 2, 3: if a form is nonzero on the kernel, every
-- maximizing nonzero coordinate has bit one at that endpoint.
theorem maximizing_active :
    ∀ (j : Fin 3) (a b v : Fin 8),
      0 < v.val → v.val < 2^(j.val+1) →
      (∃ w : Fin 8, 0 < w.val ∧ w.val < 2^(j.val+1) ∧ dot a w = true) →
      (∀ w : Fin 8, 0 < w.val → w.val < 2^(j.val+1) →
        score a b w ≤ score a b v) → dot a v = true := by decide +kernel

theorem overlap_seven (H L r : Nat) (h : L ≤ H) (hr : r ≤ 2) :
    r*H+(7-r)*L ≤ 2*H+5*L := by
  have ht : r ≤ 7 := by omega
  have he : (7-r)+r=7 := by omega
  have h2 : (2-r)+r=2 := by omega
  have h5 : (2-r)+5=7-r := by omega
  rw [← h5, Nat.add_mul]
  have hm := Nat.mul_le_mul_left (2-r) h
  have hs : r*H+(2-r)*H=2*H := by rw [← Nat.add_mul, Nat.add_comm, h2]
  omega

theorem small_kernel (H L : Nat) (h : H ≤ 5*L) :
    3*H ≤ 2*H+5*L := by omega

def p1 : Rat := 7/12
def p2 : Rat := 3/8
def p3 : Rat := 1/24
def active : Rat := p1/2+p2*(3/4)+p3*(7/8)
def hi : Rat := 2*active
def lo : Rat := 2*(1-active)

theorem kernel_frequencies :
    p1+p2+p3=1 ∧ p1+3*p2+7*p3=2 ∧ 6*p2+42*p3=4 := by decide +kernel

theorem active_fraction : active = 39/64 := by decide +kernel
theorem weights : hi=39/32 ∧ lo=25/32 := by decide +kernel
theorem improved_AA : 4*(2*hi+5*lo)=203/8 := by decide +kernel
theorem AB_private : 4*hi+28=263/8 := by decide +kernel

def theta : Rat := 493/5000
def privateRate : Rat := 23/100
def aaLead : Rat := (203/8)*theta+2*privateRate^2
def abLead : Rat := (263/8-28*privateRate)*theta
def bbLead : Rat := 2+8*(1-privateRate)*theta
def upperLead : Rat := 104311/40000

theorem lead_values :
    aaLead=upperLead ∧ abLead=2606491/1000000 ∧ bbLead=162961/62500 := by decide +kernel
theorem lead_envelope :
    aaLead≤upperLead ∧ abLead≤upperLead ∧ bbLead≤upperLead := by decide +kernel
theorem cube_exact :
    upperLead^3/(8*theta)^2=1134985535032231/39821148160000 := by decide +kernel
theorem strict_upper :
    upperLead^3/(8*theta)^2<(153/50)^3 := by decide +kernel
theorem improves_old :
    upperLead^3/(8*theta)^2<4508479808/135140625 := by decide +kernel

#print axioms at_most_two
#print axioms maximizing_active
#print axioms overlap_seven
#print axioms small_kernel
#print axioms kernel_frequencies
#print axioms active_fraction
#print axioms weights
#print axioms improved_AA
#print axioms AB_private
#print axioms lead_values
#print axioms lead_envelope
#print axioms cube_exact
#print axioms strict_upper
#print axioms improves_old
end MedialLiftBias6
