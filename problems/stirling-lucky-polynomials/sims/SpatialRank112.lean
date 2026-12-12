import Std
namespace SpatialRank112

def shift (k x : Nat) := if x < k then x else x+2

theorem shift_strict (k x y : Nat) (h : x<y) : shift k x < shift k y := by
  unfold shift
  split <;> split <;> omega

theorem shift_parity (k x : Nat) : shift k x % 2 = x%2 := by
  unfold shift
  split <;> omega

theorem shift_ge (k x : Nat) : x≤shift k x := by
  unfold shift
  split <;> omega

def applyShifts : List Nat → Nat → Nat
  | [], x => x
  | k::ks, x => applyShifts ks (shift k x)

theorem shifts_strict (ks : List Nat) (x y : Nat) (h : x<y) :
    applyShifts ks x < applyShifts ks y := by
  induction ks generalizing x y with
  | nil => exact h
  | cons k ks ih => exact ih _ _ (shift_strict k x y h)

theorem shifts_parity (ks : List Nat) (x : Nat) : applyShifts ks x %2=x%2 := by
  induction ks generalizing x with
  | nil => rfl
  | cons k ks ih => exact (ih (shift k x)).trans (shift_parity k x)

theorem shifts_ge (ks : List Nat) (x : Nat) : x≤applyShifts ks x := by
  induction ks generalizing x with
  | nil => exact Nat.le_refl x
  | cons k ks ih => exact Nat.le_trans (shift_ge k x) (ih (shift k x))

theorem shifts_injective (ks : List Nat) (x y : Nat)
    (h : applyShifts ks x=applyShifts ks y) : x=y := by
  by_cases hn : x=y
  · exact hn
  · have ht : x<y ∨ y<x := by omega
    cases ht with
    | inl hlt => have hh:=shifts_strict ks x y hlt; omega
    | inr hlt => have hh:=shifts_strict ks y x hlt; omega

def rounded (a : Nat) := a + a%2

theorem rounded_even (a : Nat) : rounded a%2=0 := by unfold rounded; omega

theorem rounded_options (a b : Nat) (h : rounded a=rounded b) :
    a=b ∨ a+1=b ∨ b+1=a := by unfold rounded at h; omega

theorem rounded_inverse (ks : List Nat) (j a b D : Nat)
    (ha : applyShifts ks (j+rounded a)=j+D)
    (hb : applyShifts ks (j+rounded b)=j+D) :
    a=b ∨ a+1=b ∨ b+1=a := by
  have he := shifts_injective ks _ _ (ha.trans hb.symm)
  exact rounded_options a b (by omega)

-- Given an even event at a fixed endpoint, the two positive-rank
-- possibilities have odd partner strictly below or strictly above it.
theorem orientation_values (ks : List Nat) (j x : Nat) (hx : x>0) :
    applyShifts ks (j+x-1) < applyShifts ks (j+x) ∧
    applyShifts ks (j+x) < applyShifts ks (j+x+1) := by
  exact ⟨shifts_strict ks _ _ (by omega),shifts_strict ks _ _ (by omega)⟩

-- B=2 pure scalar assembly.
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def orientation2 (required : Nat) :=
  if required=0 then 4 else if required=1 then 3 else if required=2 then 1 else 0

def largestProduct (K o q : Nat) :=
  (List.range (min K q)).foldl (fun best i =>
    let l:=i+1
    max best (orientation2 (l-o) * fac l ^ (K/l) * fac (K%l))) 0

def layout (t K : Nat) :=
  (if K=3 then 10 else min (fac (K+2)/6) (2*(K-1)*(fac (K+1)/6))) * fac (t-K)

def catalogue (t K : Nat) :=
  let M:=min (t-1) (K+2)
  let A:=2*M*min (t-1) (M+2)
  A * fac (t-K) * largestProduct K (t-K) (min (t/2+2) (t-K+2))

def checkSmall : Bool :=
  (List.range 11).all fun i =>
    let t:=i+14
    (List.range (t-2)).all fun j =>
      let K:=j+3
      min (layout t K) (catalogue t K) ≤ fac (t-2)

theorem small_scalar : checkSmall=true := by decide

theorem large_odd : 8*24*25*fac 14*fac 11 ≤ fac 23 := by decide

theorem large_even : 8*25*26*fac 15*fac 11 ≤ fac 24 := by decide

theorem ratio_half (t Q : Nat) (ht : t≥25) (hQ : Q=t/2+2) :
    Q+1≤t-1 ∧ 2*(t-Q+1)≤t := by omega

theorem ratio_poly (t : Nat) (ht : t≥25) : (t+1)*(t+2)≤2*t*(t-1) := by
  have h1 : 2*(t+1)≤3*(t-1) := by omega
  have h2 : 3*(t+2)≤4*t := by omega
  have hm : 6*((t+1)*(t+2))≤12*(t*(t-1)) := by
    calc
      _ = (2*(t+1))*(3*(t+2)) := by change (2*3)*_ = _; ac_rfl
      _ ≤ (3*(t-1))*(4*t) := Nat.mul_le_mul h1 h2
      _ = _ := by change _ = (3*4)*_; ac_rfl
  rw [Nat.mul_assoc]
  omega

theorem low_bases : (List.range 3).all (fun i =>
  let K:=i+4
  fac 23 / (fac (K-2)*fac (25-K)) ≥ (K-1)*K*(K+1)*(K+2)/6)=true := by decide

theorem K_seven_base : fac 12/(fac 5*fac 7) ≥ 6*7*8*9/6 := by decide

#print axioms shift_strict
#print axioms shift_parity
#print axioms shift_ge
#print axioms shifts_strict
#print axioms shifts_parity
#print axioms shifts_ge
#print axioms shifts_injective
#print axioms rounded_even
#print axioms rounded_options
#print axioms rounded_inverse
#print axioms orientation_values
#print axioms small_scalar
#print axioms large_odd
#print axioms large_even
#print axioms ratio_half
#print axioms ratio_poly
#print axioms low_bases
#print axioms K_seven_base
end SpatialRank112
