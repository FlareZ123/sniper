import Std

-- On an even selected shore, complementing a middle bit changes the low
-- residue by 2(1-2c); the quarter-offset therefore changes by -s+k.
theorem orientationOffset (j s k c c' : Int)
    (h : j = 2*s) (h' : 4*c' = 4*c - 2*(j-2*k)) :
    c' - c = k-s := by omega

theorem orientationPhase (s k u c c' : Int)
    (h : c'-c=k-s) : (c'-c+u)%2 = (s+k+u)%2 := by omega

theorem threeSupportCount (a b : Bool) :
    a.toNat + b.toNat + (!(a ^^ b)).toNat = 1 + 2*(a && b).toNat := by
  cases a <;> cases b <;> decide

theorem threeLargeImpossible (a b c n : Nat)
    (hn : 0 < n) (hs : a+b+c=n)
    (ha : 3*n <= 8*a) (hb : 3*n <= 8*b) (hc : 3*n <= 8*c) : False := by omega

theorem rankTwoNormalForm (x y a b c : Bool) :
    ((x && y) ^^ (a && x) ^^ (b && y) ^^ c) =
    (((x ^^ b) && (y ^^ a)) ^^ (c ^^ (a && b))) := by
  cases x <;> cases y <;> cases a <;> cases b <;> cases c <;> decide

theorem targetOnFlat (a b : Bool) :
    (a && b) = (a && (!(a ^^ b))) := by
  cases a <;> cases b <;> decide

theorem targetOnThirdFlat (a b : Bool) :
    (a && b) = (b && (!(a ^^ b))) := by
  cases a <;> cases b <;> decide

#print axioms orientationOffset
#print axioms orientationPhase
#print axioms threeSupportCount
#print axioms threeLargeImpossible
#print axioms rankTwoNormalForm
#print axioms targetOnFlat
#print axioms targetOnThirdFlat
