import Std
namespace Gulati55

-- The rational polynomial certificate of the m=3 relaxation minorant.
def den (a : Rat) := 2*a^3*(a+1)^2
def qnum (a x : Rat) :=
  a^2*(2*a^3+4*a^2+6*a+3)-(4*a^3+3*a^2+2*a+1)*x+(2*a+1)*x^2
def pospoly (a s : Rat) := 2*a^3+4*a^2*(s+1)+2*a*(s+1)^2+s*(s+1)

theorem minorantIdentity (a s : Rat) :
    den a-s*qnum a (s^2) = (s-a)^2*(1-s)*pospoly a s := by
  unfold den qnum pospoly
  grind

theorem squareNonneg (x : Rat) : 0 ≤ x^2 := by
  by_cases h : 0 ≤ x
  · exact Rat.pow_nonneg h
  · have hh : 0 ≤ -x := by grind
    have hs : 0 ≤ (-x)^2 := Rat.pow_nonneg hh
    grind

theorem pospolyPos (a s : Rat) (ha : 0<a) (hs : 0≤s) :
    0 < pospoly a s := by
  have ha0 := Rat.le_of_lt ha
  have hsp : 0 ≤ s+1 := by grind
  have ha2 : 0 < a*a := Rat.mul_pos ha ha
  have ha3 : 0 < (a*a)*a := Rat.mul_pos ha2 ha
  have h1 : 0 ≤ a^2*(s+1) := Rat.mul_nonneg (Rat.pow_nonneg ha0) hsp
  have h2 : 0 ≤ a*(s+1)^2 := Rat.mul_nonneg ha0 (Rat.pow_nonneg hsp)
  have h3 : 0 ≤ s*(s+1) := Rat.mul_nonneg hs hsp
  unfold pospoly
  grind

theorem minorant (a s : Rat) (ha : 0<a) (hs : 0≤s) (hs1 : s≤1) :
    s*qnum a (s^2) ≤ den a := by
  have hi := minorantIdentity a s
  have hp := pospolyPos a s ha hs
  have h1 := Rat.mul_nonneg (squareNonneg (s-a)) (show 0≤1-s by grind)
  have h2 := Rat.mul_nonneg h1 (Rat.le_of_lt hp)
  grind

theorem minorantStrict (a s : Rat) (ha : 0<a) (hs : 0≤s) (hs1 : s<1)
    (hne : s≠a) : s*qnum a (s^2) < den a := by
  have hi := minorantIdentity a s
  have hp := pospolyPos a s ha hs
  have hsq : 0 < (s-a)^2 := by
    by_cases h : a<s
    · have hp : 0<s-a := by grind
      have := Rat.mul_pos hp hp
      grind
    · have hp : 0<a-s := by grind
      have := Rat.mul_pos hp hp
      grind
  have h1 := Rat.mul_pos hsq (show 0<1-s by grind)
  have h2 := Rat.mul_pos h1 hp
  grind

theorem minorantTouch (a : Rat) : a*qnum a (a^2)=den a ∧ qnum a 1=den a := by
  unfold den qnum
  grind

theorem radauWeights (mu nu u p : Rat)
    (h : p*(1-u)=1-mu) (hv : nu=mu-(1-mu)*u) :
    p*u+(1-p)=mu ∧ p*u^2+(1-p)=nu := by
  grind

theorem radauWeightsPositive (mu u p : Rat)
    (_hu : 0<u) (hum : u≤mu) (hm : mu<1) (h : p*(1-u)=1-mu) :
    0<p ∧ p≤1 := by
  have hp : 0<1-u := by grind
  constructor
  · by_cases hnp : 0<p
    · exact hnp
    have hh := Rat.mul_nonneg (show 0≤-p by grind) (Rat.le_of_lt hp)
    grind
  · by_cases hp1 : p≤1
    · exact hp1
    have hh := Rat.mul_pos (show 0<p-1 by grind) hp
    grind

-- Weighted Cauchy--Schwarz by an exact positive centered-square sum.
def wMom (xs : List (Rat × Rat)) (k : Nat) : Rat :=
  (xs.map (fun p => p.1*p.2^k)).sum

def centered (xs : List (Rat × Rat)) (a : Rat) : Rat :=
  (xs.map (fun p => p.1*(p.2-a)^2)).sum

theorem centeredNonneg (xs : List (Rat × Rat)) (a : Rat)
    (hw : ∀ p ∈ xs, 0≤p.1) : 0≤centered xs a := by
  induction xs with
  | nil => simp [centered]
  | cons p xs ih =>
    have hp := hw p (by simp)
    have hh := Rat.mul_nonneg hp (squareNonneg (p.2-a))
    have ht := ih (by intro x hx; exact hw x (by simp [hx]))
    change 0 ≤ p.1*(p.2-a)^2+centered xs a
    grind

theorem centeredIdentity (xs : List (Rat × Rat)) (a : Rat) :
    centered xs a = wMom xs 2-2*a*wMom xs 1+a^2*wMom xs 0 := by
  induction xs with
  | nil => simp [centered,wMom] <;> grind
  | cons p xs ih =>
    simp only [centered, wMom, List.map_cons, List.sum_cons] at ih ⊢
    simp [Rat.pow_succ] at ih ⊢
    grind

theorem weightedCS (xs : List (Rat × Rat)) (hw : ∀ p ∈ xs, 0≤p.1) :
    (wMom xs 1)^2 ≤ wMom xs 0*wMom xs 2 := by
  induction xs with
  | nil => simp [wMom] <;> decide
  | cons p xs ih =>
    have ht : ∀ x ∈ xs, 0≤x.1 := by intro x hx; exact hw x (by simp [hx])
    have hh := ih ht
    have hc := centeredNonneg xs p.2 ht
    have hci := centeredIdentity xs p.2
    have hp := Rat.mul_nonneg (hw p (by simp)) hc
    rw [hci] at hp
    change (p.1*p.2^1+wMom xs 1)^2 ≤ (p.1*p.2^0+wMom xs 0)*(p.1*p.2^2+wMom xs 2)
    simp [Rat.pow_succ]
    grind

def sm (xs : List Rat) (k : Nat) : Rat := (xs.map (fun s => s^k)).sum

theorem ratPowAdd (s : Rat) (i j : Nat) : s^(i+j) = s^i*s^j := by
  induction j with
  | zero => simp
  | succ j ih => rw [Nat.add_succ, Rat.pow_succ, ih, Rat.pow_succ, Rat.mul_assoc]

theorem powersWeight (xs : List Rat) (i j : Nat) :
    wMom (xs.map fun s => (s^i,s)) j = sm xs (i+j) := by
  induction xs with
  | nil => rfl
  | cons s xs ih =>
    change s^i*s^j+wMom (xs.map fun s => (s^i,s)) j = s^(i+j)+sm xs (i+j)
    rw [ih, ratPowAdd]

theorem smNonneg (xs : List Rat) (k : Nat) (hs : ∀ s ∈ xs, 0≤s) : 0≤sm xs k := by
  induction xs with
  | nil => simp [sm]
  | cons s xs ih =>
    have ha : 0≤s^k := Rat.pow_nonneg (hs s (by simp))
    have hb := ih (by intro t ht; exact hs t (by simp [ht]))
    change 0≤s^k+sm xs k
    grind

theorem momentCS (xs : List Rat) (k : Nat) (hs : ∀ s ∈ xs, 0≤s) :
    (sm xs (k+1))^2 ≤ sm xs k*sm xs (k+2) := by
  have hw : ∀ p ∈ xs.map (fun s => (s^k,s)), 0≤p.1 := by
    intro p hp
    obtain ⟨s,hm,he⟩ := List.mem_map.mp hp
    rw [← he]
    exact Rat.pow_nonneg (hs s hm)
  have hh := weightedCS (xs.map fun s => (s^k,s)) hw
  rw [powersWeight, powersWeight, powersWeight] at hh
  simpa using hh

-- Exact Holder-type lower bound, with no sqrt or analytic assumptions.
theorem dustCost (xs : List Rat) (hs : ∀ s ∈ xs, 0≤s) :
    (sm xs 2)^3 ≤ (sm xs 1)^2*sm xs 4 := by
  let a := sm xs 1
  let b := sm xs 2
  let c := sm xs 3
  let d := sm xs 4
  have ha : 0≤a := smNonneg xs 1 hs
  have hb : 0≤b := smNonneg xs 2 hs
  have hc : 0≤c := smNonneg xs 3 hs
  have hd : 0≤d := smNonneg xs 4 hs
  have h1 : b^2≤a*c := momentCS xs 1 hs
  have h2 : c^2≤b*d := momentCS xs 2 hs
  have hp1 := Rat.mul_le_mul_of_nonneg_right h1 (squareNonneg b)
  have hp2 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.mul_nonneg ha hc)
  have h4 : b^4≤a^2*c^2 := by grind
  have hp3 := Rat.mul_le_mul_of_nonneg_left h2 (squareNonneg a)
  have hh : b^4≤a^2*b*d := by grind
  change b^3≤a^2*d
  by_cases hzero : b=0
  · have := Rat.mul_nonneg (squareNonneg a) hd
    grind
  · have hpos : 0<b := by grind
    by_cases h : b^3≤a^2*d
    · exact h
    have hcontra := Rat.mul_lt_mul_of_pos_left (show a^2*d<b^3 by grind) hpos
    grind

theorem dustLength (xs : List Rat) (hs : ∀ s ∈ xs, 0≤s) :
    (sm xs 1)^2 ≤ sm xs 0*sm xs 2 := momentCS xs 0 hs

theorem smBoundByMax (xs : List Rat) (b : Rat) (k : Nat)
    (h : ∀ x ∈ xs, 0≤x ∧ x≤b) : sm xs (k+1) ≤ b*sm xs k := by
  induction xs with
  | nil => simp [sm]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hp := Rat.mul_le_mul_of_nonneg_left hx.2 (Rat.pow_nonneg (n:=k) hx.1)
    have ht := ih (by intro y hy; exact h y (by simp [hy]))
    change x^(k+1)+sm xs (k+1)≤b*(x^k+sm xs k)
    rw [Rat.pow_succ]
    grind

theorem dustResidual (a b delta z2 z3 eps : Rat)
    (hb : b=a-delta) (h2 : b^2+z2=a^2) (h3 : b^3+z3=a^3-eps) :
    z2=2*a*delta-delta^2 ∧ eps=3*a^2*delta-3*a*delta^2+delta^3-z3 := by
  grind

theorem largestBound (a b eps : Rat) (h : a^3-eps≤b*a^2) :
    a^2*(a-b)≤eps := by grind

theorem uniformDust (a b D q eps : Rat)
    (h2 : b^2+q*(D+a-b)^2=a^2)
    (h3 : b^3+q^2*(D+a-b)^3=a^3-eps) :
    (a+b)*(a-b)=q*(D+a-b)^2 ∧
    eps=(a-b)*(a^2+a*b+b^2)-q^2*(D+a-b)^3 := by
  grind

-- Sign-change budget for integer cumulative counts. Each upward unit
-- is paid by a reference entry, whereas candidate downward jumps are free.
def posInc (a b : Int) : Int := max 0 (b-a)
def negFlag (a : Int) : Int := if a<0 then 1 else 0

def altPath : Int → List Int → Prop
  | _, [] => True
  | a, b::xs => ((a<0 ∧ 0<b) ∨ (0<a ∧ b<0)) ∧ altPath b xs

def upPath : Int → List Int → Int
  | _, [] => 0
  | a, b::xs => posInc a b+upPath b xs

def pathLast : Int → List Int → Int
  | a, [] => a
  | _, b::xs => pathLast b xs

theorem oneSignChange (a b : Int)
    (h : (a<0 ∧ 0<b) ∨ (0<a ∧ b<0)) :
    1 ≤ posInc a b+negFlag b-negFlag a := by
  rcases h with h | h <;> simp [posInc,negFlag,h.1,h.2] <;> omega

theorem alternatingBudget (a : Int) (xs : List Int) (h : altPath a xs) :
    (xs.length : Int) ≤ upPath a xs+negFlag (pathLast a xs)-negFlag a := by
  induction xs generalizing a with
  | nil => simp [upPath,pathLast]
  | cons b xs ih =>
    change ((a<0 ∧ 0<b) ∨ (0<a ∧ b<0)) ∧ altPath b xs at h
    have h1 := oneSignChange a b h.1
    have h2 := ih b h.2
    simp only [List.length_cons,Int.natCast_succ,upPath,pathLast]
    omega

theorem endNegativeBudget (a : Int) : negFlag a ≤ posInc a 0 := by
  unfold negFlag posInc
  split <;> omega

theorem upAppendZero (a : Int) (xs : List Int) :
    upPath a (xs++[0]) = upPath a xs+posInc (pathLast a xs) 0 := by
  induction xs generalizing a with
  | nil => simp [upPath,pathLast]
  | cons b xs ih => simp only [List.cons_append,upPath,pathLast,ih]; omega

theorem integerSignBudget (a : Int) (xs : List Int) (h : altPath a xs) :
    (xs.length : Int) ≤ upPath a (xs++[0]) := by
  have h1 := alternatingBudget a xs h
  have h2 := endNegativeBudget (pathLast a xs)
  have h3 : 0≤negFlag a := by unfold negFlag; split <;> omega
  rw [upAppendZero]
  omega

theorem posIncTriangle (a b c : Int) : posInc a c ≤ posInc a b+posInc b c := by
  unfold posInc
  omega

theorem referenceJumpBound (a ref drop : Int) (hr : 0≤ref) (hd : 0≤drop) :
    posInc a (a+ref-drop)≤ref := by unfold posInc; omega

#print axioms minorantIdentity
#print axioms squareNonneg
#print axioms pospolyPos
#print axioms minorant
#print axioms minorantStrict
#print axioms minorantTouch
#print axioms radauWeights
#print axioms radauWeightsPositive
#print axioms centeredNonneg
#print axioms centeredIdentity
#print axioms weightedCS
#print axioms ratPowAdd
#print axioms powersWeight
#print axioms smNonneg
#print axioms momentCS
#print axioms dustCost
#print axioms dustLength
#print axioms smBoundByMax
#print axioms dustResidual
#print axioms largestBound
#print axioms uniformDust
#print axioms oneSignChange
#print axioms alternatingBudget
#print axioms endNegativeBudget
#print axioms upAppendZero
#print axioms integerSignBudget
#print axioms posIncTriangle
#print axioms referenceJumpBound
end Gulati55
