import Std

namespace CoreQuotient131

-- The qcore normalization in general_core_agent131.cpp removes the two
-- disjoint three-coordinate indicator blocks {6,7,8} and {9,10,11}.
-- This file proves that the resulting 12 -> 10 map is exactly their quotient.

abbrev V12 := Fin 12 -> Bool
abbrev V10 := Fin 10 -> Bool

def q (w : V12) : V10 := fun i =>
  if h : i.val < 6 then w ⟨i.val, by omega⟩
  else if h : i.val < 8 then w ⟨i.val, by omega⟩ ^^ w ⟨8, by omega⟩
  else w ⟨i.val + 1, by omega⟩ ^^ w ⟨11, by omega⟩

def groupB : V12 := fun i => decide (6 <= i.val ∧ i.val <= 8)
def groupC : V12 := fun i => decide (9 <= i.val ∧ i.val <= 11)
def zero10 : V10 := fun _ => false
def zero12 : V12 := fun _ => false

def block (α β : Bool) : V12 := fun i => (α && groupB i) ^^ (β && groupC i)
def lift (v : V10) : V12 := fun i =>
  if h0 : i.val < 6 then v ⟨i.val, by omega⟩
  else if h1 : i.val < 8 then v ⟨i.val, by omega⟩
  else if h2 : i.val < 9 then false
  else if h3 : i.val < 11 then v ⟨i.val - 1, by omega⟩
  else false
def encode (w : V12) : V10 × Bool × Bool :=
  (q w, w ⟨8, by omega⟩, w ⟨11, by omega⟩)

theorem q_xor (x y : V12) :
    q (fun i => x i ^^ y i) = fun i => q x i ^^ q y i := by
  funext i
  by_cases h0 : i.val < 6
  · simp [q, h0]
  · by_cases h1 : i.val < 8
    · simp [q, h0, h1, Bool.xor_comm, Bool.xor_left_comm]
    · simp [q, h0, h1, Bool.xor_comm, Bool.xor_left_comm]

theorem q_lift (v : V10) : q (lift v) = v := by
  funext i
  by_cases h0 : i.val < 6
  · simp [q, lift, h0]
  · by_cases h1 : i.val < 8
    · simp [q, lift, h0, h1]
    · by_cases h2 : i.val < 9
      · have hi : i.val = 8 := by omega
        have hEq : (⟨8, by omega⟩ : Fin 10) = i := by
          apply Fin.ext
          exact hi.symm
        simp [q, lift, hi, hEq]
      · have hi : i.val = 9 := by omega
        have hEq : (⟨9, by omega⟩ : Fin 10) = i := by
          apply Fin.ext
          exact hi.symm
        simp [q, lift, hi, hEq]

theorem q_groupB : q groupB = zero10 := by
  funext i
  by_cases h0 : i.val < 6
  · simp [q, groupB, zero10, h0] <;> omega
  · by_cases h1 : i.val < 8
    · simp [q, groupB, zero10, h0, h1] <;> omega
    · simp [q, groupB, zero10, h0, h1] <;> omega

theorem q_groupC : q groupC = zero10 := by
  funext i
  by_cases h0 : i.val < 6
  · simp [q, groupC, zero10, h0] <;> omega
  · by_cases h1 : i.val < 8
    · simp [q, groupC, zero10, h0, h1] <;> omega
    · simp [q, groupC, zero10, h0, h1] <;> omega

theorem q_add_groups (w : V12) (α β : Bool) :
    q (fun i => w i ^^ (α && groupB i) ^^ (β && groupC i)) = q w := by
  cases α <;> cases β
  case false.false => simp
  case false.true =>
    simp only [Bool.false_and, Bool.true_and, Bool.xor_false]
    calc
      q (fun i => w i ^^ groupC i) = fun j => q w j ^^ q groupC j := q_xor w groupC
      _ = q w := by rw [q_groupC]; funext j; simp [zero10]
  case true.false =>
    simp only [Bool.false_and, Bool.true_and, Bool.xor_false]
    calc
      q (fun i => w i ^^ groupB i) = fun j => q w j ^^ q groupB j := q_xor w groupB
      _ = q w := by rw [q_groupB]; funext j; simp [zero10]
  case true.true =>
    simp only [Bool.true_and]
    calc
      q (fun i => w i ^^ groupB i ^^ groupC i) =
          fun j => q (fun i => w i ^^ groupB i) j ^^ q groupC j :=
        q_xor (fun i => w i ^^ groupB i) groupC
      _ = q w := by
        rw [q_xor, q_groupB, q_groupC]
        funext j
        simp [zero10]

theorem encode_injective : Function.Injective encode := by
  intro x y h
  have hq : q x = q y := congrArg Prod.fst h
  have hB : x ⟨8, by omega⟩ = y ⟨8, by omega⟩ := congrArg (fun z : V10 × Bool × Bool => z.2.1) h
  have hC : x ⟨11, by omega⟩ = y ⟨11, by omega⟩ := congrArg (fun z : V10 × Bool × Bool => z.2.2) h
  funext i
  by_cases h0 : i.val < 6
  · have hi := congrFun hq ⟨i.val, by omega⟩
    simp [q, h0] at hi
    exact hi
  · by_cases h1 : i.val < 8
    · have hi := congrFun hq ⟨i.val, by omega⟩
      simp [q, h0, h1] at hi
      cases hx : x ⟨8, by omega⟩ <;> cases hy : y ⟨8, by omega⟩ <;> simp_all
    · by_cases h2 : i.val = 8
      · have hEq : (⟨8, by omega⟩ : Fin 12) = i := by
          apply Fin.ext
          exact h2.symm
        simpa [hEq] using hB
      · by_cases h3 : i.val < 11
        · have hi := congrFun hq ⟨i.val - 1, by omega⟩
          have hj0 : ¬ (i.val - 1 < 6) := by omega
          have hj1 : ¬ (i.val - 1 < 8) := by omega
          simp [q, hj0, hj1] at hi
          cases hx : x ⟨11, by omega⟩ <;> cases hy : y ⟨11, by omega⟩ <;> simp_all
        · have hi : i.val = 11 := by omega
          have hEq : (⟨11, by omega⟩ : Fin 12) = i := by
            apply Fin.ext
            exact hi.symm
          simpa [hEq] using hC

theorem q_kernel_exact (w : V12) : q w = zero10 ↔
    ∃ α β : Bool, w = block α β := by
  constructor
  · intro h
    let α := w ⟨8, by omega⟩
    let β := w ⟨11, by omega⟩
    have hz : q zero12 = zero10 := by
      funext j
      simp [q, zero12, zero10]
    have hb : q (block α β) = zero10 := by
      calc
        q (block α β) = q zero12 := by
          change q (fun i => (α && groupB i) ^^ (β && groupC i)) = q zero12
          simpa [zero12] using q_add_groups zero12 α β
        _ = zero10 := hz
    have he : encode w = encode (block α β) := by
      apply Prod.ext
      · calc
          q w = zero10 := h
          _ = q (block α β) := hb.symm
      · apply Prod.ext
        · simp [encode, block, α, β, groupB, groupC]
        · simp [encode, block, α, β, groupB, groupC]
    have hw := encode_injective he
    exact ⟨α, β, hw⟩
  · rintro ⟨α, β, rfl⟩
    have hz : q zero12 = zero10 := by
      funext j
      simp [q, zero12, zero10]
    calc
      q (block α β) = q zero12 := by
        change q (fun i => (α && groupB i) ^^ (β && groupC i)) = q zero12
        simpa [zero12] using q_add_groups zero12 α β
      _ = zero10 := hz

#print axioms q_xor
#print axioms q_lift
#print axioms q_add_groups
#print axioms encode_injective
#print axioms q_kernel_exact

end CoreQuotient131
