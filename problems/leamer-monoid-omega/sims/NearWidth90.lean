import Std

namespace NearWidth

theorem offsetNoCarry (Q s r m : Nat) (hq : Q≥2) (hrs : Q*r≤s)
    (hm : Q*s+(Q-1)*r<m) : (Q+3)*r<m := by
  have h2 : 2*r≤s := Nat.le_trans (Nat.mul_le_mul_right r hq) hrs
  have h4 : 4*r≤Q*s := by
    have h := Nat.mul_le_mul_left 2 h2
    have h' := Nat.mul_le_mul_right s hq
    have h'' : 2*(2*r)=4*r := by rw [← Nat.mul_assoc]
    omega
  have he : Q*r=(Q-1)*r+r := by
    conv => lhs; rw [show Q=(Q-1)+1 by omega,Nat.add_mul,Nat.one_mul]
  rw [Nat.add_mul]
  omega

theorem carriedMaxBound (R0 rm r : Nat) (h : rm≤R0) (hR : R0≤r) :
    R0+rm-1≤2*r := by omega

theorem chooseOffsets (N r T rm : Nat) (hT : T≤(N+1)*r)
    (hrm : rm≤N*r) (ht : rm≤T) :
    ∃ B R : Nat, B+R=T ∧ rm≤B ∧ B≤N*r ∧ R≤r := by
  refine ⟨min T (N*r), T-min T (N*r), ?_⟩
  rw [Nat.add_mul,Nat.one_mul] at hT
  omega

theorem bridgeHeightBound (h Q alpha l : Nat) (ha : alpha≤Q+1)
    (hh : h≥Q+3) (hl : h-Q-1≤l) :
    h-Q≤min (h-alpha+1) (1+l) := by omega

theorem gapBound (h Q V : Nat) (hV : h-Q≤V) : h-V≤Q := by omega

theorem firstFiniteHeight (q Q r s B : Nat) (hq : q≤Q) (hrs : Q*r≤s)
    (hs : s>0) (hex : r*q<s ∨ B>0) :
    ((s+r)*q-B)/s≤q := by
  have hrq : r*q≤s := by
    have hh := Nat.mul_le_mul_right r hq
    rw [Nat.mul_comm r q]
    exact Nat.le_trans hh hrs
  have hp : (s+r)*q-B<s*(q+1) := by
    rw [Nat.add_mul,Nat.mul_add,Nat.mul_one]
    by_cases h : s*q=0
    · simp [h] at *
      omega
    · omega
  exact Nat.lt_succ_iff.mp ((Nat.div_lt_iff_lt_mul hs).2 (by simpa [Nat.mul_comm] using hp))

end NearWidth

#print axioms NearWidth.offsetNoCarry
#print axioms NearWidth.carriedMaxBound
#print axioms NearWidth.chooseOffsets
#print axioms NearWidth.bridgeHeightBound
#print axioms NearWidth.gapBound
#print axioms NearWidth.firstFiniteHeight
