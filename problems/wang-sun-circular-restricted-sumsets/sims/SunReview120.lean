import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option synthInstance.maxSize 512
set_option synthInstance.maxHeartbeats 0

namespace SunReview120

-- Rational characteristic-zero counterexample. Every admissible input is
-- represented by one of the four injective labels 0,1,2,3.
def wt (a b c : Fin 4) : Nat := a.val + b.val + 2*c.val
def distinct (a b c : Fin 4) : Prop := a ≠ b ∧ a ≠ c ∧ b ≠ c
instance (a b c : Fin 4) : Decidable (distinct a b c) := by
  unfold distinct
  infer_instance

def weighted (s : Nat) : Prop := ∃ a b c : Fin 4, distinct a b c ∧ wt a b c = s
instance (s : Nat) : Decidable (weighted s) := by
  unfold weighted
  infer_instance

theorem weighted_range (s : Nat) (h : weighted s) : s < 10 := by
  obtain ⟨a,b,c,hd,hs⟩ := h
  have ha := a.isLt
  have hb := b.isLt
  have hc := c.isLt
  unfold wt at hs
  have hh : ∀ a b c : Fin 4, distinct a b c → wt a b c < 10 := by decide
  exact hs ▸ hh a b c hd

def target (s : Nat) : Prop := s = 3 ∨ s = 4 ∨ s = 5 ∨ s = 7 ∨ s = 8 ∨ s = 9

instance (s : Nat) : Decidable (target s) := by unfold target; infer_instance

theorem weighted_exact : ∀ s : Nat, weighted s ↔ target s := by
  intro s
  by_cases h : s < 10
  · have H : ∀ i : Fin 10, weighted i.val ↔ target i.val := by decide
    exact H ⟨s,h⟩
  · constructor
    · intro hw
      exact False.elim (h (weighted_range s hw))
    · intro ht
      unfold target at ht
      omega

def weightedCount : Nat := ((List.range 10).filter fun s => decide (weighted s)).length
theorem weighted_count : weightedCount = 6 := by decide
theorem weighted_source_bound :
    weightedCount < (1+1+2)*(4-3)+(3+1-2)*(2-1)+1 := by decide

-- Circular candidate. Use Fin 7 arithmetic itself rather than a separate
-- Nat-residue model. Each list's membership is executable and exact.
def l1 : List (Fin 7) := [0,1]
def l2 : List (Fin 7) := [0,1,3,4]
def l3 : List (Fin 7) := [3,4,6]
def l4 : List (Fin 7) := [0,1,3,4,6]

def cyclic (s : Fin 7) : Prop :=
  ∃ x y z w : Fin 7, x ∈ l1 ∧ y ∈ l2 ∧ z ∈ l3 ∧ w ∈ l4 ∧
  x ≠ y ∧ y ≠ z ∧ z ≠ w ∧ w ≠ x ∧ x+y+z+w = s
instance (s : Fin 7) : Decidable (cyclic s) := by
  unfold cyclic l1 l2 l3 l4
  infer_instance

theorem cyclic_exact : ∀ s : Fin 7, cyclic s ↔ s ≠ 2 := by decide
def cyclicCount : Nat := ((List.finRange 7).filter fun s => decide (cyclic s)).length
theorem cyclic_count : cyclicCount = 6 := by decide
theorem list_nodup : l1.Nodup ∧ l2.Nodup ∧ l3.Nodup ∧ l4.Nodup := by decide
theorem cyclic_source_bound :
    cyclicCount < min 7 (l1.length+l2.length+l3.length+l4.length-2*4+1) := by decide

-- Arbitrary-size omit/double arithmetic; the combinatorial choice of
-- unique omitted d and doubled b is handled in the accompanying proof.
theorem omit_double (T b d U : Int) (h : T = U + b + d) :
    U + 2*b = T + b - d := by omega

-- Every positive offset through n is a difference of two distinct
-- elements of [0,n]. Negative offsets follow by reversing the pair.
theorem integer_differences (n : Nat) (s : Int) :
    (∃ b d : Nat, b ≤ n ∧ d ≤ n ∧ b ≠ d ∧ s = (b : Int)-(d : Int))
    ↔ (-(n : Int) ≤ s ∧ s ≤ n ∧ s ≠ 0) := by
  constructor
  · rintro ⟨b,d,hb,hd,hne,hs⟩
    omega
  · rintro ⟨hl,hu,hn⟩
    by_cases h : 0 ≤ s
    · exact ⟨s.toNat,0,by omega,by omega,by omega,by omega⟩
    · exact ⟨0,(-s).toNat,by omega,by omega,by omega,by omega⟩

#print axioms weighted_range
#print axioms weighted_exact
#print axioms weighted_count
#print axioms weighted_source_bound
#print axioms cyclic_exact
#print axioms cyclic_count
#print axioms list_nodup
#print axioms cyclic_source_bound
#print axioms omit_double
#print axioms integer_differences
end SunReview120
