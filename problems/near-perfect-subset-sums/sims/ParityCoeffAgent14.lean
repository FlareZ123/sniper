import Std

namespace Sniper.Agent14.Parity

-- Elementary symmetric coefficient, indexed by positions, not distinct values.
def coeff : List Int -> Nat -> Int
  | _,0 => 1
  | [],_+1 => 0
  | a::xs,k+1 => coeff xs (k+1)+a*coeff xs k

@[simp] theorem coeff_zero (xs : List Int) : coeff xs 0=1 := by cases xs <;> rfl
@[simp] theorem coeff_nil (k : Nat) : coeff [] (k+1)=0 := rfl
@[simp] theorem coeff_cons (a : Int) (xs : List Int) (k : Nat) :
    coeff (a::xs) (k+1)=coeff xs (k+1)+a*coeff xs k := rfl

theorem coeff_one (xs : List Int) : coeff xs 1=xs.sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [ih,Int.add_comm]

-- The exact binary Krawtchouk recurrence, proved directly by list induction.
theorem recurrence (xs : List Int) (hx : forall a, a∈xs -> a*a=1) (k : Nat) :
    ((k:Int)+2)*coeff xs (k+2)=xs.sum*coeff xs (k+1)-((xs.length:Int)-(k:Int))*coeff xs k := by
  induction xs generalizing k with
  | nil => cases k <;> simp
  | cons a xs ih =>
    have ha := hx a (by simp)
    have hxs : forall b, b∈xs -> b*b=1 := fun b hb => hx b (by simp [hb])
    cases k with
    | zero =>
      have h := ih hxs 0
      change 2*coeff xs 2=xs.sum*coeff xs 1-(xs.length:Int)*coeff xs 0 at h
      rw [coeff_zero,Int.mul_one,coeff_one] at h
      change 2*(coeff xs 2+a*coeff xs 1)=(a+xs.sum)*(coeff xs 1+a*coeff xs 0)-((xs.length:Int)+1)*1
      rw [coeff_zero,coeff_one]
      clear ih hxs hx
      grind only
    | succ k =>
      have h := ih hxs (k+1)
      have g := ih hxs k
      change ((k:Int)+1+2)*coeff xs (k+3)=xs.sum*coeff xs (k+2)-((xs.length:Int)-((k:Int)+1))*coeff xs (k+1) at h
      change ((k:Int)+2)*coeff xs (k+2)=xs.sum*coeff xs (k+1)-((xs.length:Int)-(k:Int))*coeff xs k at g
      change ((k:Int)+1+2)*(coeff xs (k+3)+a*coeff xs (k+2))=(a+xs.sum)*(coeff xs (k+2)+a*coeff xs (k+1))-((xs.length:Int)+1-((k:Int)+1))*(coeff xs (k+1)+a*coeff xs k)
      clear ih hx hxs
      grind only

-- Factorial-scaled coefficient; independent of the arrangement of signs.
def normCoeff (m x : Int) : Nat -> Int
  | 0 => 1
  | 1 => x
  | k+2 => x*normCoeff m x (k+1)-((k:Int)+1)*(m-(k:Int))*normCoeff m x k

def factI : Nat -> Int
  | 0 => 1
  | n+1 => ((n:Int)+1)*factI n

theorem normCoeff_eq_pair (xs : List Int) (hx : forall a, a∈xs -> a*a=1) (k : Nat) :
    normCoeff xs.length xs.sum k=factI k*coeff xs k ∧
    normCoeff xs.length xs.sum (k+1)=factI (k+1)*coeff xs (k+1) := by
  induction k with
  | zero => simp [normCoeff,factI,coeff_one]
  | succ k ih =>
    refine ⟨ih.2,?_⟩
    have h := recurrence xs hx k
    change normCoeff xs.length xs.sum (k+2)=factI (k+2)*coeff xs (k+2)
    rw [normCoeff,ih.1,ih.2]
    simp only [factI,Int.natCast_succ]
    clear hx ih
    grind only

theorem normCoeff_eq (xs : List Int) (hx : forall a, a∈xs -> a*a=1) (k : Nat) :
    normCoeff xs.length xs.sum k=factI k*coeff xs k := (normCoeff_eq_pair xs hx k).1

-- For an odd number of signs the signed sum is odd, with absolute value <= m.
theorem sum_range_parity (xs : List Int) (hx : forall a, a∈xs -> a=1 ∨ a= -1) :
    -(xs.length:Int)<=xs.sum ∧ xs.sum<=xs.length ∧ (xs.sum-(xs.length:Int))%2=0 := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    have h := ih (fun b hb => hx b (by simp [hb]))
    have ha := hx a (by simp)
    simp only [List.sum_cons,List.length_cons,Int.natCast_succ]
    rcases ha with ha|ha <;> omega

-- Explicit 246-value certificate, normalized by exact factorial recurrence.
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem residual_scan : (List.range 246).all (fun i => normCoeff 245 (2*(i:Int)-245) 7 != 0)=true := by decide

theorem residual_coeff_nonzero (xs : List Int) (hlen : xs.length=245)
    (hx : forall a, a∈xs -> a=1 ∨ a= -1) : coeff xs 7≠0 := by
  have h := sum_range_parity xs hx
  rw [hlen] at h
  have hi : ∃ i : Nat, i<246 ∧ xs.sum=2*(i:Int)-245 := by
    refine ⟨((xs.sum+245)/2).toNat,?_,?_⟩ <;> omega
  obtain ⟨i,hi,he⟩ := hi
  have htest := List.all_eq_true.mp residual_scan i (List.mem_range.mpr hi)
  have hnorm := normCoeff_eq xs (fun a ha => by rcases hx a ha with h|h <;> simp [h]) 7
  rw [hlen,he] at hnorm
  intro hz
  rw [hz,Int.mul_zero] at hnorm
  have hne : normCoeff 245 (2*(i:Int)-245) 7≠0 := by simpa using htest
  exact hne hnorm

#print axioms recurrence
#print axioms normCoeff_eq
#print axioms residual_scan
#print axioms residual_coeff_nonzero
end Sniper.Agent14.Parity
