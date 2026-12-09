import Std

/-! Exact integer kernel for the self-similar seven-shell construction.
The real analytic dual and integration are proved separately in the manuscript. -/
namespace ShellMoments40

def p (r i : Nat) : Nat := if i ≤ r+1 then i+r else i-r-1

theorem p_range (r i : Nat) (hi : 1 ≤ i ∧ i ≤ 2*r+1) :
    1 ≤ p r i ∧ p r i ≤ 2*r+1 := by
  unfold p
  split <;> omega

theorem p_inj (r i j : Nat) (hi : 1 ≤ i ∧ i ≤ 2*r+1)
    (hj : 1 ≤ j ∧ j ≤ 2*r+1) (h : p r i = p r j) : i=j := by
  unfold p at h
  split at h <;> split at h <;> omega

theorem p_onto (r y : Nat) (hy : 1 ≤ y ∧ y ≤ 2*r+1) :
    ∃ i : Nat, (1 ≤ i ∧ i ≤ 2*r+1) ∧ p r i = y := by
  by_cases h : y ≤ r
  · refine ⟨y+r+1, ?_, ?_⟩
    · omega
    · unfold p; split <;> omega
  · refine ⟨y-r, ?_, ?_⟩
    · omega
    · unfold p; split <;> omega

theorem sum_range (r i : Nat) (hi : 1 ≤ i ∧ i ≤ 2*r+1) :
    r+2 ≤ i+p r i ∧ i+p r i ≤ 3*r+2 := by
  unfold p; split <;> omega

theorem sum_inj (r i j : Nat) (hi : 1 ≤ i ∧ i ≤ 2*r+1)
    (hj : 1 ≤ j ∧ j ≤ 2*r+1) (h : i+p r i=j+p r j) : i=j := by
  unfold p at h
  split at h <;> split at h <;> omega

theorem sum_onto (r y : Nat) (hy : r+2 ≤ y ∧ y ≤ 3*r+2) :
    ∃ i : Nat, (1 ≤ i ∧ i ≤ 2*r+1) ∧ i+p r i=y := by
  by_cases h : (y-r)%2=0
  · refine ⟨(y-r)/2, ?_, ?_⟩
    · omega
    · unfold p; split <;> omega
  · refine ⟨(y+r+1)/2, ?_, ?_⟩
    · omega
    · unfold p; split <;> omega

def a (r i : Nat) : Nat := r+i
def b (r i : Nat) : Nat := 3*r+1+p r i
def c (r i : Nat) : Nat := a r i+b r i

theorem band_ranges (r i : Nat) (hi : 1 ≤ i ∧ i ≤ 2*r+1) :
    (r+1 ≤ a r i ∧ a r i ≤ 3*r+1) ∧
    (3*r+2 ≤ b r i ∧ b r i ≤ 5*r+2) ∧
    (5*r+3 ≤ c r i ∧ c r i ≤ 7*r+3) := by
  have hp := p_range r i hi
  have hs := sum_range r i hi
  unfold c a b
  omega

theorem band_inj (r i j : Nat) (hi : 1 ≤ i ∧ i ≤ 2*r+1)
    (hj : 1 ≤ j ∧ j ≤ 2*r+1) :
    (a r i=a r j → i=j) ∧ (b r i=b r j → i=j) ∧ (c r i=c r j → i=j) := by
  constructor
  · unfold a; omega
  constructor
  · intro h; apply p_inj r i j hi hj; unfold b at h; omega
  · intro h; apply sum_inj r i j hi hj; unfold c a b at h; omega

theorem band_onto (r y : Nat) (hy : r+1 ≤ y ∧ y ≤ 7*r+3) :
    ∃ i : Nat, (1 ≤ i ∧ i ≤ 2*r+1) ∧
      (y=a r i ∨ y=b r i ∨ y=c r i) := by
  by_cases ha : y ≤ 3*r+1
  · refine ⟨y-r, ?_, Or.inl ?_⟩
    · omega
    · unfold a; omega
  by_cases hb : y ≤ 5*r+2
  · obtain ⟨i,hi,h⟩ := p_onto r (y-(3*r+1)) (by omega)
    exact ⟨i,hi,Or.inr (Or.inl (by unfold b; omega))⟩
  · obtain ⟨i,hi,h⟩ := sum_onto r (y-(4*r+1)) (by omega)
    exact ⟨i,hi,Or.inr (Or.inr (by unfold c a b; omega))⟩

def row (r i : Nat) : Int × Int × Int := (Int.ofNat (a r i),Int.ofNat (b r i),-Int.ofNat (c r i))

def rot (v : Int × Int × Int) : Int × Int × Int := (v.2.1,v.2.2,v.1)
def neg (v : Int × Int × Int) : Int × Int × Int := (-v.1,-v.2.1,-v.2.2)
def total (v : Int × Int × Int) := v.1+v.2.1+v.2.2

theorem row_zero (r i : Nat) : total (row r i)=0 := by
  simp [row,total,c]; omega

theorem rotate_zero (v : Int × Int × Int) (h : total v=0) :
    total (rot v)=0 ∧ total (neg v)=0 := by
  simp [rot,neg,total] at *; omega

-- All six rows for a positive triple project onto its six signed magnitudes.
def six (r i : Nat) : List (Int × Int × Int) :=
  let t:=row r i
  [t,rot t,rot (rot t),neg t,neg (rot t),neg (rot (rot t))]

def mags (r i : Nat) : List Int :=
  [Int.ofNat (a r i),Int.ofNat (b r i),-Int.ofNat (c r i),
   -Int.ofNat (a r i),-Int.ofNat (b r i),Int.ofNat (c r i)]

theorem projection0 (r i : Nat) : (six r i).map Prod.fst = mags r i := by
  simp [six,row,rot,neg,mags]

theorem projection1 (r i : Nat) : ((six r i).map (fun v => v.2.1)).Perm (mags r i) := by
  simp only [six,row,rot,neg,mags,List.map_cons,List.map_nil]
  -- swap/reorder six explicit entries
  apply List.Perm.trans (List.Perm.cons _ (List.Perm.swap _ _ _)) ?_
  grind

theorem projection2 (r i : Nat) : ((six r i).map (fun v => v.2.2)).Perm (mags r i) := by
  simp only [six,row,rot,neg,mags,List.map_cons,List.map_nil]
  grind

-- Cleared-denominator identities for continuity of the analytic dual.
-- u = 7^{-p}, v = (5/7)^p; M=positive slope magnitude, B=intercept.
-- M(7-u)=7v(1+2u)-21u and 21B=10M-7v.
-- At x=1/7, -M/7+B=u*(-1+M-2B).
theorem continuity_identity (u v M B : Int)
    (hM : M*(7-u)=7*v*(1+2*u)-21*u)
    (hB : 21*B=10*M-7*v) :
    -3*M+21*B=21*u*(-1+M-2*B) := by
  grind

-- The strict comparison constants in the proof, with denominators cleared.
theorem constants : (122*5*49 : Nat)>12*125*7 ∧
    (6*125 : Nat)<7*(125-8) ∧ (10 : Nat)<21 := by decide

#print axioms p_range
#print axioms p_inj
#print axioms p_onto
#print axioms sum_range
#print axioms sum_inj
#print axioms sum_onto
#print axioms band_ranges
#print axioms band_inj
#print axioms band_onto
#print axioms row_zero
#print axioms rotate_zero
#print axioms projection0
#print axioms projection1
#print axioms projection2
#print axioms continuity_identity
#print axioms constants
end ShellMoments40
