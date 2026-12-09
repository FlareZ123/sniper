import Std

namespace RankSevenAgent1

/-- Coefficient of left^a right^b in the complete diagonal of total degree t. -/
def diag (t a b : Nat) : Int := if a+b=t then 1 else 0

def L (f : Nat → Nat → Int) (a b : Nat) : Int :=
  match a with | 0 => 0 | a+1 => f a b

def R (f : Nat → Nat → Int) (a b : Nat) : Int :=
  match b with | 0 => 0 | b+1 => f a b

/-- Multiplication by the two commuting formal endpoint insertions. -/
theorem LR_commute (f : Nat → Nat → Int) (a b : Nat) :
    L (R f) a b = R (L f) a b := by cases a <;> cases b <;> rfl

/-- Every diagonal entry is generated once: interior entries are double
counted by the two shifts and subtracted once by their overlap. -/
theorem diagonal_recurrence (t a b : Nat) :
    diag (t+2) a b = L (diag (t+1)) a b + R (diag (t+1)) a b - L (R (diag t)) a b := by
  cases a <;> cases b <;> simp [diag, L, R] <;> split <;> split <;> omega

/-- Initial diagonal obeys the corresponding one-step relation. -/
theorem diagonal_first (a b : Nat) :
    diag 1 a b = L (diag 0) a b + R (diag 0) a b := by
  cases a <;> cases b <;> simp [diag, L, R] <;> (try split) <;> omega

/-- Coefficient of the core C_j in the closed expansion of D_n. -/
def coreCoeff (n j a b : Nat) : Int := if j ≤ n then diag (n-j) a b else 0

/-- The actual inhomogeneous recurrence for each independent core. -/
theorem core_recurrence (n j a b : Nat) :
    coreCoeff (n+2) j a b =
      L (coreCoeff (n+1) j) a b + R (coreCoeff (n+1) j) a b -
      L (R (coreCoeff n j)) a b + (if j=n+2 ∧ a=0 ∧ b=0 then 1 else 0) := by
  by_cases hjn : j ≤ n
  · have h1 : j ≤ n+1 := by omega
    have h2 : j ≤ n+2 := by omega
    have hneq : j ≠ n+2 := by omega
    have hsub1 : n+1-j = n-j+1 := by omega
    have hsub2 : n+2-j = n-j+2 := by omega
    have e1 : coreCoeff (n+1) j = diag (n-j+1) := by funext a b; simp [coreCoeff,h1,hsub1]
    have e0 : coreCoeff n j = diag (n-j) := by funext a b; simp [coreCoeff,hjn]
    rw [e1,e0]
    simp [coreCoeff,h2,hsub2,hneq,diagonal_recurrence]
  · by_cases h1 : j=n+1
    · subst j
      have e1 : coreCoeff (n+1) (n+1) = diag 0 := by funext a b; simp [coreCoeff]
      have e0 : coreCoeff n (n+1) = fun _ _ => 0 := by funext a b; simp [coreCoeff,show ¬n+1 ≤ n by omega]
      rw [e1,e0]
      have hsub : n+2-(n+1)=1 := by omega
      simp [coreCoeff,hsub]
      cases a <;> cases b <;> simp [L,R,diag] <;> (try split) <;> omega
    · by_cases h2 : j=n+2
      · subst j
        cases a <;> cases b <;> simp [coreCoeff,L,R,diag,show ¬n+2 ≤ n by omega,show ¬n+2 ≤ n+1 by omega]
      · have ht : n+2 < j := by omega
        cases a <;> cases b <;> simp [coreCoeff,L,R,show ¬j ≤ n+2 by omega,show ¬j ≤ n+1 by omega,show ¬j ≤ n by omega,h2]

/-- The D1 coefficient is the complete diagonal of degree n-1 (no forcing). -/
theorem base_one_recurrence (n a b : Nat) :
    coreCoeff (n+2) 1 a b =
      L (coreCoeff (n+1) 1) a b + R (coreCoeff (n+1) 1) a b -
      L (R (coreCoeff n 1)) a b := by
  have h := core_recurrence n 1 a b
  have hn : 1 ≠ n+2 := by omega
  simpa [hn] using h

/-- The D0 correction is negative on the interior of the diagonal n. -/
def baseZeroCoeff (n a b : Nat) : Int :=
  if n=0 then diag 0 a b else if 2 ≤ n then - L (R (diag (n-2))) a b else 0

theorem base_zero_recurrence (n a b : Nat) :
    baseZeroCoeff (n+2) a b =
      L (baseZeroCoeff (n+1)) a b + R (baseZeroCoeff (n+1)) a b -
      L (R (baseZeroCoeff n)) a b := by
  cases n with
  | zero => cases a <;> cases b <;> simp [baseZeroCoeff,L,R,diag]
  | succ n =>
    cases n with
    | zero => cases a <;> cases b <;> simp [baseZeroCoeff,L,R,diag] <;> (repeat' split) <;> omega
    | succ n =>
      cases a <;> cases b <;> simp [baseZeroCoeff,L,R,diag] <;>
        (repeat' split) <;> omega

/-- Only the last three cores can contribute a nonzero exterior summand:
repeating either padding vector makes that summand vanish. -/
theorem surviving_core_index (n j a b : Nat) (_hj : 2 ≤ j)
    (h : a+b+j=n) (ha : a ≤ 1) (hb : b ≤ 1) :
    j=n ∨ j+1=n ∨ j+2=n := by omega

/-- The homogeneous D1 and D0 terms have repeated padding at length >=4. -/
theorem base_one_repeats (n a b : Nat) (hn : 4 ≤ n) (h : a+b+1=n) :
    2 ≤ a ∨ 2 ≤ b := by omega

theorem base_zero_repeats (n a b : Nat) (hn : 3 ≤ n) (h : a+b+2=n) :
    2 ≤ a+1 ∨ 2 ≤ b+1 := by omega

/-- The independent rank bounds leave only tail (3,3), (3,4), or (4,3). -/
theorem bad_tail (w1 w2 w3 w4 w5 w6 w7 : Nat)
    (h1 : 7 ≤ w1) (h2 : 4 ≤ w2) (h3 : 4 ≤ w3) (h4 : 4 ≤ w4)
    (h5 : 3 ≤ w5) (h6 : 3 ≤ w6) (h7 : 1 ≤ w7)
    (hs : w1+w2+w3+w4+w5+w6+w7 ≤ 27) :
    w2 ≤ 5 ∧ w5 ≤ 4 ∧ w6 ≤ 4 ∧
      ((w5=3 ∧ w6=3) ∨ (w5=3 ∧ w6=4) ∨ (w5=4 ∧ w6=3)) := by omega

/-- The penultimate-overlap lemma removes the last case. -/
theorem only_rank_three_tail (w1 w2 w3 w4 w5 w6 w7 : Nat)
    (h1 : 7 ≤ w1) (h2 : 4 ≤ w2) (h3 : 4 ≤ w3) (h4 : 4 ≤ w4)
    (h5 : 3 ≤ w5) (h6 : 3 ≤ w6) (h7 : 1 ≤ w7)
    (hpen : w6=3 → 5 ≤ w2)
    (hs : w1+w2+w3+w4+w5+w6+w7 ≤ 27) : w5=3 := by
  by_cases h : w6=3
  · have := hpen h; omega
  · omega

/-- Abstract kernel/image arithmetic in the three core cases. -/
theorem penultimate_cases (w2 image kernel j : Nat)
    (hj : j=7 ∨ j=6 ∨ j=5)
    (hd : image+kernel ≤ w2)
    (h7 : j=7 → 4 ≤ image ∧ 1 ≤ kernel)
    (h6 : j=6 → 3 ≤ image ∧ 2 ≤ kernel)
    (h5 : j=5 → 2 ≤ image ∧ 3 ≤ kernel) : 5 ≤ w2 := by
  rcases hj with h|h|h
  · have := h7 h; omega
  · have := h6 h; omega
  · have := h5 h; omega

/-- Two-slot peeling gives the stronger 29 bound in the compression case. -/
theorem two_slot_peel (w1 w2 w3 w4 w5 w6 w7 v1 v2 v3 v4 v5 : Nat)
    (hv : 15 ≤ v1+v2+v3+v4+v5)
    (h1 : v1+2 ≤ w1) (h2 : v2+2 ≤ w2) (h3 : v3+2 ≤ w3)
    (h4 : v4+2 ≤ w4) (h5 : v5+2 ≤ w5) (h6 : 3 ≤ w6) (h7 : 1 ≤ w7) :
    29 ≤ w1+w2+w3+w4+w5+w6+w7 := by omega

#print axioms LR_commute
#print axioms diagonal_recurrence
#print axioms diagonal_first
#print axioms core_recurrence
#print axioms base_one_recurrence
#print axioms base_zero_recurrence
#print axioms surviving_core_index
#print axioms base_one_repeats
#print axioms base_zero_repeats
#print axioms bad_tail
#print axioms only_rank_three_tail
#print axioms penultimate_cases
#print axioms two_slot_peel

end RankSevenAgent1
