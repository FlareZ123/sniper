import Std
namespace PeakCSP47

def bit (b : Bool) : Int := if b then 1 else 0
def peak (b c : Bool) : Int := if b && !c then 1 else 0
def valley (b c : Bool) : Int := if !b && c then 1 else 0

theorem peak_valley_difference (b c : Bool) :
    peak b c - valley b c = bit b - bit c := by cases b <;> cases c <;> decide

def lastBit (b : Bool) : List Bool → Bool
  | [] => b
  | c::cs => lastBit c cs
def bitSum : List Bool → Int
  | [] => 0
  | b::bs => bit b + bitSum bs
def weightedDiff (i : Int) (b : Bool) : List Bool → Int
  | [] => 0
  | c::cs => i*(peak b c-valley b c)+weightedDiff (i+1) c cs

theorem weighted_telescoping (i : Int) (b : Bool) (xs : List Bool) :
    weightedDiff i b xs = i*(bit b-bit (lastBit b xs)) + bitSum xs
      - (xs.length : Int)*bit (lastBit b xs) := by
  induction xs generalizing i b with
  | nil => simp [weightedDiff,lastBit,bitSum]
  | cons c cs ih =>
    simp only [weightedDiff,peak_valley_difference,lastBit,bitSum,List.length_cons]
    rw [ih]
    grind

theorem cyclic_reflection_exponent (b : Bool) (xs : List Bool) (n : Nat)
    (hc : lastBit b xs = b) (hlen : xs.length = 2*n)
    (hs : bitSum xs = n) :
    weightedDiff 0 b xs = (n : Int) - 2*n*bit b := by
  rw [weighted_telescoping,hc,hlen,hs]
  grind

/-- The area-to-binary-block correspondence, including both strip walls. -/
theorem block_geometry (w a b : Nat) (ha : a < w) (hb : b < w) (hab : b ≤ a+1) :
    let x := a+1-b
    let h := w-1-a
    h+x = w-b ∧ 0 < h+x ∧ h+x ≤ w ∧
      h+x-1 = w-1-b ∧ (0<x ↔ b≤a) := by omega

/-- Polynomial identity factoring the spectral diagonal difference. -/
theorem spectral_factor (y yi s si : Int)
    (hy : y*yi=1) (hs : s*si=1) :
    (y+yi-s-si)*s=-(y-s)*(yi-s) := by grind

/-- The two row-vector recurrences after the shift y -> y/q coincide. -/
theorem shifted_row_factor (y yi y' yi' s q : Int)
    (hy : y=q*y') (hi : yi'=q*yi) :
    (yi-s)*(y-q*s)=(y'-s)*(yi'-q*s) := by grind

/-- If a map selects diagonal or cyclic-shift entries in a determinant
    and is injective, then a cyclic shift choice forces its successor. -/
def select (d : Nat) (c : Nat → Bool) (i : Nat) : Nat :=
  if c i then (i+1)%d else i

theorem forward_choice (d : Nat) (c : Nat → Bool) (hd : 1<d)
    (hinj : ∀ i j, i<d → j<d → select d c i = select d c j → i=j)
    (i : Nat) (hi : i<d) (hc : c i=true) : c ((i+1)%d)=true := by
  have hpos : 0<d := by omega
  have hj : (i+1)%d<d := Nat.mod_lt _ hpos
  have hne : i ≠ (i+1)%d := by
    by_cases h : i+1<d
    · rw [Nat.mod_eq_of_lt h]; omega
    · have he : i+1=d := by omega
      rw [he,Nat.mod_self]; omega
  cases h : c ((i+1)%d) with
  | true => rfl
  | false =>
    exfalso
    apply hne
    apply hinj i ((i+1)%d) hi hj
    simp [select,hc,h]

theorem cyclic_choices_constant (d : Nat) (c : Nat → Bool) (hd : 1<d)
    (hinj : ∀ i j, i<d → j<d → select d c i = select d c j → i=j) :
    ∀ i, i<d → c i=c 0 := by
  have hf : ∀ i, i<d → c i=true → c ((i+1)%d)=true := forward_choice d c hd hinj
  have hlin : ∀ i j, i≤j → j<d → c i=true → c j=true := by
    intro i j hij hj hi
    induction j with
    | zero =>
      have he : i=0 := by omega
      simpa [he] using hi
    | succ j ih =>
      by_cases he : i=j+1
      · simpa [he] using hi
      · have hj' : j<d := by omega
        have hij' : i≤j := by omega
        have ht := hf j hj' (ih hij' hj')
        simpa [Nat.mod_eq_of_lt hj] using ht
  intro i hi
  cases h0 : c 0 with
  | true => exact hlin 0 i (by omega) hi h0
  | false =>
    cases h : c i with
    | false => rfl
    | true =>
      exfalso
      have hl := hlin i (d-1) (by omega) (by omega) h
      have hr := hf (d-1) (by omega) hl
      have he : d-1+1=d := by omega
      simp [he,h0] at hr

#print axioms peak_valley_difference
#print axioms weighted_telescoping
#print axioms cyclic_reflection_exponent
#print axioms block_geometry
#print axioms spectral_factor
#print axioms shifted_row_factor
#print axioms forward_choice
#print axioms cyclic_choices_constant
end PeakCSP47
