import Std

def altOr : List Bool → Bool → Int
  | [], b => if b then 1 else 0
  | x::xs, b => altOr xs b - altOr xs (b || x)

theorem altTrue (xs : List Bool) (h : xs ≠ []) : altOr xs true = 0 := by
  cases xs with
  | nil => contradiction
  | cons x xs => simp [altOr]

theorem altFalse (xs : List Bool) (h : xs ≠ []) :
    -altOr xs false = (if xs.all id then 1 else 0) := by
  induction xs with
  | nil => contradiction
  | cons x xs ih =>
    cases xs with
    | nil => cases x <;> decide
    | cons y ys =>
      have hn : y :: ys ≠ [] := by simp
      have ha := altTrue (y::ys) hn
      have hb := ih hn
      cases x <;> simp [altOr] at *
      exact hb

def nextCmp (e l x c : Bool) : Bool × Bool :=
  (e && (x == c), l || (e && !x && c))

theorem cmpStep (a b : Nat) (x c : Bool) :
    nextCmp (a == b) (decide (a < b)) x c =
      (2*a+x.toNat == 2*b+c.toNat, decide (2*a+x.toNat < 2*b+c.toNat)) := by
  cases x <;> cases c <;> simp [nextCmp, Bool.toNat]
  · apply Bool.eq_iff_iff.mpr
    simp; omega
  · constructor
    · omega
    · apply Bool.eq_iff_iff.mpr
      simp
      omega
  · constructor <;> omega
  · apply Bool.eq_iff_iff.mpr
    simp; omega

theorem orth3 : (List.range 3).all (fun a =>
    (List.range 3).foldl (fun n y => (n+27^(a*y%3))%757) 0 ==
      (if a==0 then 3 else 0)) = true := by decide

theorem orth5 : (List.range 5).all (fun a =>
    (List.range 5).foldl (fun n y => (n+5^(a*y%5))%781) 0 ==
      (if a==0 then 5 else 0)) = true := by decide

theorem lowOrders : (3^2 : Nat)%5=4 ∧ 5^8%17=16 := by decide

theorem capTwoVal : (1+2*3^4+6*3^6 : Nat)=13*349 ∧ (1+2*3^4+6*3^6 : Nat)%169=143 := by decide

theorem capOneVal : (1+6*3^4+20*3^6 : Nat)=13*19*61 := by decide

theorem lowLift : (2^2 : Nat)%9=4 ∧ 2^4%25=16 ∧ 2^8%289=256 := by decide

#print axioms altTrue
#print axioms altFalse
#print axioms cmpStep
#print axioms orth3
#print axioms orth5
#print axioms lowOrders
#print axioms capTwoVal
#print axioms capOneVal
#print axioms lowLift
