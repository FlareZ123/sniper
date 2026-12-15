/-- GF(4) = F2[w]/(w^2+w+1), represented by coefficient pairs. -/
abbrev F4 := Bool × Bool
def zz : F4 := (false,false)
def oo : F4 := (true,false)
def ww : F4 := (false,true)
def bit (b : Bool) : F4 := (b,false)
def add4 (x y : F4) : F4 := (x.1 ^^ y.1, x.2 ^^ y.2)
def mul4 (x y : F4) : F4 :=
  ((x.1 && y.1) ^^ (x.2 && y.2),
   (x.1 && y.2) ^^ (x.2 && y.1) ^^ (x.2 && y.2))
def bar4 (x : F4) : F4 := (x.1 ^^ x.2,x.2)
def norm4 (x : F4) : F4 := mul4 x (bar4 x)

def updateDet (a b d : Bool) (z : F4) : F4 :=
  add4 (mul4 (add4 oo (mul4 z (bit b))) (add4 oo (mul4 (bar4 z) (bit b))))
       (mul4 (norm4 z) (bit (a && d)))

theorem nonzeroNorm : ∀ a b : Bool, (a || b) = true → norm4 (a,b) = oo := by decide

theorem unitPhase : ∀ a b d : Bool,
    updateDet a b d oo = bit (!(b ^^ (a && d))) := by decide

theorem omegaPhase : ∀ a b d : Bool,
    updateDet a b d ww = bit (!(a && d)) := by decide

theorem conjugatePhase : ∀ a b d : Bool,
    updateDet a b d (bar4 ww) = bit (!(a && d)) := by decide

/-- The diagonal-one three-path has determinant 1 for arbitrary nonzero edge phases. -/
theorem pathThreeDet : ∀ a b c d : Bool,
    (a || b) = true → (c || d) = true →
    add4 oo (add4 (norm4 (a,b)) (norm4 (c,d))) = oo := by decide

/-- The edge block is singular for every nonzero phase. -/
theorem pathTwoDet : ∀ a b : Bool,
    (a || b) = true → add4 oo (norm4 (a,b)) = zz := by decide

#print axioms nonzeroNorm
#print axioms unitPhase
#print axioms omegaPhase
#print axioms conjugatePhase
#print axioms pathThreeDet
#print axioms pathTwoDet
