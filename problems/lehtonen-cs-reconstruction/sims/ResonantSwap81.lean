import Std

namespace ResonantSwap81

def left (a b i j l : Int) : Int := i + a*j + b*l
def right (a b i j l : Int) : Int := a*i + j + b*l

theorem residue_formula (a b i j l : Int) :
    right a b i j l - a * left a b i j l =
      -(a*a-1)*j - (a-1)*b*l := by
  simp [left, right, Int.mul_add, Int.sub_mul]
  grind

theorem common_endpoint (a b i j l : Int) :
    right a b (i-1) (j+a) l = right a b i j l ∧
    left a b (i-1) (j+a) l = left a b i j l + (a*a-1) := by
  simp [right, left, Int.mul_add, Int.mul_sub]
  omega

theorem literal_even_move {D : Type} (F G : Int → D)
    (a b i j l : Int)
    (h₁ : F (left a b i j l) = G (right a b i j l))
    (h₂ : F (left a b (i-1) (j+a) l) = G (right a b (i-1) (j+a) l)) :
    F (left a b i j l) = F (left a b i j l + (a*a-1)) := by
  obtain ⟨hr, hl⟩ := common_endpoint a b i j l
  rw [hr,hl] at h₂
  exact h₁.trans h₂.symm

theorem literal_odd_move (a b i j l : Int) :
    left a b j i l = right a b i j l ∧
    right a b j i l = left a b i j l := by
  simp [left,right,Int.add_comm]

theorem shifted_pair (a b N : Int) (hN : a*N-N = (a*a-1)*b) :
    a*(N+1) - (N+a) = (a*a-1)*b ∧
    a*(N+a) - (N+1) = (a*a-1)*(b+1) := by
  simp [Int.mul_add]
  grind

theorem row_cover (a s J x : Nat) (ha : 1 ≤ a) (hs : a ≤ s+1)
    (hx : x ≤ a*J+s) :
    ∃ i j : Nat, i ≤ s ∧ j ≤ J ∧ x = i+a*j := by
  induction J with
  | zero =>
    exact ⟨x,0,by simpa using hx, by omega, by simp⟩
  | succ J ih =>
    by_cases h : x ≤ a*J+s
    · obtain ⟨i,j,hi,hj,he⟩ := ih h
      exact ⟨i,j,hi,by omega,he⟩
    · have h₀ : a*(J+1) ≤ x := by rw [Nat.mul_add,Nat.mul_one]; omega
      exact ⟨x-a*(J+1),J+1,by omega,by omega,by omega⟩

theorem positive_row_cover (a s J x : Nat) (ha : 1 ≤ a) (hs : a ≤ s)
    (hx : 1 ≤ x) (hmax : x ≤ a*J+s) :
    ∃ i j : Nat, 1 ≤ i ∧ i ≤ s ∧ j ≤ J ∧ x = i+a*j := by
  obtain ⟨i,j,hi,hj,he⟩ := row_cover a (s-1) J (x-1) ha (by omega) (by omega)
  exact ⟨i+1,j,by omega,by omega,hj,by omega⟩

theorem overlap_upper (a q r s : Nat) (ha : 2 ≤ a) (hr : r ≤ a)
    (hs : a-1+q ≤ s) :
    (a-1)*a + ((a+1)*q+r) ≤ (a+1)*s+1 := by
  have h := Nat.mul_le_mul_left (a+1) hs
  rw [Nat.mul_add, Nat.mul_comm (a+1) (a-1), Nat.mul_add] at h
  omega

theorem overlap_lower (a q r s : Nat) (ha : 2 ≤ a) (hr : 1 ≤ r)
    (hs : s < a-1+q) :
    (a+1)*s+1+(a+1) ≤ (a+1)*(a-1)+((a+1)*q+r) := by
  have h := Nat.mul_le_mul_left (a+1) (show s+1 ≤ a-1+q by omega)
  simp only [Nat.mul_add,Nat.mul_one] at h
  omega

theorem small_count (a b s : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b)
    (hs : s ≤ a-2) :
    (s+1)*(s+2) < (a+1)*s+b+1 := by
  have h := Nat.mul_le_mul_left s (show s+2 ≤ a by omega)
  simp only [Nat.mul_add, Nat.mul_comm  (s+1) s, Nat.add_mul, Nat.one_mul] at *
  grind

#print axioms residue_formula
#print axioms common_endpoint
#print axioms literal_even_move
#print axioms literal_odd_move
#print axioms shifted_pair
#print axioms row_cover
#print axioms positive_row_cover
#print axioms overlap_upper
#print axioms overlap_lower
#print axioms small_count

end ResonantSwap81
