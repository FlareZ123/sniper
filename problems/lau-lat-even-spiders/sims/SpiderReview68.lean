import Std

namespace SpiderReview68
set_option linter.unusedSimpArgs false

-- A proof of the complete analytic weight arithmetic independent of Spider1.
def s (b k i : Int) := b*k+k+1-i
def p (b k i : Int) := b*k+2*i
def q (b k i : Int) := b*k+2*i-1

theorem mixed (E F V D M k i : Int) (h : E+F+V=2*M-D) :
    s E k i+s F k i+p V k i=(2*M+2-D)*k+2 ∧
    s F k i+s (E+D) k i+q V k i=(2*M+2)*k+1 := by
  have h' := congrArg (fun z : Int => z*k) h
  simp only [s,p,q,Int.add_mul,Int.sub_mul,Int.one_mul,Int.mul_assoc] at *
  omega

theorem terminal (E S D M k i : Int) (h : E+S=M-D) :
    s E k i+s S k i+p M k i=(2*M+2-D)*k+2 ∧
    p M k i+q M k (k+1-i)=(2*M+2)*k+1 := by
  have h' := congrArg (fun z : Int => z*k) h
  simp only [s,p,q,Int.add_mul,Int.sub_mul,Int.one_mul,Int.mul_assoc] at *
  omega

theorem odd_internal (n r k i : Int) :
    ((r-1)*k+i)+((n+r-1)*k+i)+((4*n-1-2*r)*k-2*i+1)=(5*n-3)*k+1 ∧
    ((n+r-1)*k+i)+(r*k+i)+((4*n-1-2*r)*k-2*i+2)=(5*n-2)*k+2 := by
  simp only [Int.add_mul,Int.sub_mul,Int.one_mul,Int.mul_assoc]
  omega

theorem odd_leaf (n k i : Int) :
    ((n-1)*k+i)+((4*n-2)*k+1-i)=(5*n-3)*k+1 := by
  simp only [Int.add_mul,Int.sub_mul,Int.one_mul,Int.mul_assoc]
  omega

theorem half_odd_1 (t r j : Int) :
    (7*t+4-r)+(3*t+1-r)+(10*t+8+2*r)=2*(10*t+6)+1 ∧
    (7*t+4-(3*t+2+j))+(8*t+5-j)+(8*t+6+2*j)=2*(10*t+6)+1 ∧
    (7*t+4-(4*t+3-1))+(7*t+5)=10*t+6+1 := by omega

theorem half_odd_2 (t r j : Int) :
    (3*t+1+r)+(7*t+2+r)+(10*t-2*r)=2*(10*t+2)-1 ∧
    (3*t+1+t+j)+j+(16*t+2-2*j)=2*(10*t+2)-1 ∧
    (3*t+1+(4*t+1-1))+(3*t)=10*t+2-1 := by omega

theorem four_weights (k i : Int) :
    (1+2*i)+(2*k+1+2*i)+(8*k-1-4*i)=10*k+1 ∧
    (2*k+1+2*i)+(2*k+2+2*i)+(8*k-2-4*i)=12*k+1 ∧
    (2*k+2+2*i)+(8*k-3-4*i)+(2+2*i)=10*k+1 ∧
    (8*k-3-4*i)+(4*k+4+4*i)=12*k+1 := by omega

theorem eight_weights (k i : Int) :
    (10*k+i)+(k+i)+(10*k-2*i+2)=21*k+2 ∧
    (k+i)+(11*k+i)+(10*k-2*i+1)=22*k+1 ∧
    (11*k+i)+(2*k+i)+(8*k-2*i+2)=21*k+2 ∧
    (2*k+i)+(4*k+i)+(16*k-2*i+1)=22*k+1 ∧
    (4*k+i)+(3*k+i)+(14*k-2*i+2)=21*k+2 ∧
    (3*k+i)+(5*k+i)+(14*k-2*i+1)=22*k+1 ∧
    (5*k+i)+(16*k-2*i+2)+i=21*k+2 ∧
    (16*k-2*i+2)+(6*k+2*i-1)=22*k+1 := by omega

-- The hub obstruction to an all-k upper theorem is purely arithmetic.
-- Multiplying an equality H=O by 2 yields k times an integer =2.
theorem hub_residue_obstruction (k : Int) (hk : 3 ≤ k) (B : Int) :
    k*B ≠ 2 := by
  intro h
  by_cases hb : B ≤ 0
  · have hh := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ k) hb
    omega
  · have hh := Int.mul_le_mul_of_nonneg_left (by omega : 1 ≤ B) (by omega : 0 ≤ k)
    simp at hh
    omega

theorem mixed_hub_proper (n E M D k H : Int) (hk : 3 ≤ k)
    (hH : 2*H = 8*n*k+2+2*E*k*k+k*(k+1)) :
    H ≠ (2*M+2-D)*k+2 := by
  intro h
  have hh : k*(8*n+2*E*k+(k+1)-2*(2*M+2-D))=2 := by
    rw [h] at hH
    simp only [Int.mul_add,Int.mul_sub,Int.add_mul,Int.sub_mul,Int.mul_assoc,Int.mul_comm,Int.mul_left_comm,Int.one_mul,Int.mul_one] at hH ⊢
    simp only [show (2 : Int)*2=4 by decide] at hH ⊢
    omega
  exact hub_residue_obstruction k hk _ hh

theorem mixed_hub_even_equivalence (n E M k H : Int) (hk : 0 < k)
    (hH : 2*H = 8*n*k+2+2*E*k*k+k*(k+1)) :
    H=(2*M+2)*k+1 ↔ (2*E+1)*k=4*M-8*n+3 := by
  have hh : 2*(H-((2*M+2)*k+1)) = k*((2*E+1)*k-(4*M-8*n+3)) := by
    simp only [Int.mul_add,Int.mul_sub,Int.add_mul,Int.sub_mul,Int.mul_assoc,Int.mul_comm,Int.mul_left_comm,Int.one_mul,Int.mul_one] at hH ⊢
    simp only [show (2 : Int)*2=4 by decide] at hH ⊢
    omega
  constructor
  · intro h
    rw [h,Int.sub_self,Int.mul_zero] at hh
    have hzero := Int.mul_eq_zero.mp hh.symm
    cases hzero with
    | inl h => omega
    | inr h => omega
  · intro h
    rw [h,Int.sub_self,Int.mul_zero] at hh
    omega

-- Alternate odd-leg template; the single intervals F,E,V,S are consecutive.
theorem odd_alternate (n r k i : Int) :
    s (2*n-2-r) k i + s (n-2-r) k i + q (2*n-1+2*r) k i=(5*n-3)*k+1 ∧
    s (n-2-r) k i+s (2*n-3-r) k i+p (2*n-1+2*r) k i=(5*n-4)*k+2 ∧
    s (n-1) k i+(4*n-3)*k+i=(5*n-3)*k+1 := by
  simp only [s,p,q,Int.mul_add,Int.mul_sub,Int.add_mul,Int.sub_mul,Int.mul_assoc,Int.one_mul]
  omega

theorem odd_alternate_hub (n k H : Int) (hn : 2 ≤ n) (hk : 3 ≤ k)
    (hH : 2*H=2*(4*n-2)*k+2+2*(2*n-2)*k*k+k*(k+1)) :
    (5*n-3)*k+1 < H ∧ (5*n-4)*k+2 < H := by
  have hB : 0 ≤ (2*n-2)*k-(n-1) := by
    have hh := Int.mul_nonneg (by omega : 0 ≤ n-1) (by omega : 0 ≤ 2*k-1)
    grind
  have hh : 0 ≤ 2*k*((2*n-2)*k-(n-1)) := Int.mul_nonneg (by omega) hB
  have hkk := Int.mul_le_mul_of_nonneg_left (by omega : 4 ≤ k+1) (by omega : 0 ≤ k)
  have hid : 2*(H-((5*n-3)*k+1))=2*k*((2*n-2)*k-(n-1))+k*(k+1) := by grind
  have hpos : 0 < 2*(H-((5*n-3)*k+1)) := by omega
  have hdiff : (5*n-3)*k+1 - ((5*n-4)*k+2) = k-1 := by grind
  omega

-- A sharper even-leg lower threshold, using ALL even nonhub vertices.
theorem even_all_threshold (n k H : Int) (hn : 2 ≤ n) (hk : 15*n-5 ≤ k)
    (hHub : (k+1)*(k+2) ≤ 2*H)
    (hEven : 2*n*H ≤ (3*n-1)*((5*n+1)*k+3)) : False := by
  have hp := Int.mul_le_mul_of_nonneg_left hHub (by omega : 0 ≤ n)
  have hb : 0 ≤ n*(k-15*n+5) := Int.mul_nonneg (by omega) (by omega)
  have hq : 0 ≤ k*(n*(k-15*n+5)) := Int.mul_nonneg (by omega) hb
  have hid : n*(k+1)*(k+2) - (3*n-1)*((5*n+1)*k+3) = k*(n*(k-15*n+5)+1) - (7*n-3) := by grind
  have hpos : 0 < n*(k+1)*(k+2) - (3*n-1)*((5*n+1)*k+3) := by
    rw [hid,Int.mul_add,Int.mul_one]
    omega
  have hp' : n*(k+1)*(k+2) ≤ 2*n*H := by
    calc
      _ = n*((k+1)*(k+2)) := by grind
      _ ≤ n*(2*H) := hp
      _ = 2*n*H := by grind
  omega

#print axioms odd_alternate
#print axioms odd_alternate_hub
#print axioms even_all_threshold

#print axioms mixed
#print axioms terminal
#print axioms odd_internal
#print axioms odd_leaf
#print axioms half_odd_1
#print axioms half_odd_2
#print axioms four_weights
#print axioms eight_weights
#print axioms hub_residue_obstruction
#print axioms mixed_hub_proper
#print axioms mixed_hub_even_equivalence
end SpiderReview68
