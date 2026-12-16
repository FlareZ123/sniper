import Std

namespace EisensteinLimits33

-- Integers are used for lengths, since scaling clears denominators. The
-- doubled block formula avoids a division by two.
def twiceBlock : Nat → Int → Int → Int
  | 0, _, _ => 0
  | n+1, r, s => 2*(r+s) + twiceBlock n (r-s) s

theorem block_formula (n : Nat) (r s : Int) :
    twiceBlock n r s = 2*(n:Int)*r + (3*(n:Int)-(n:Int)*(n:Int))*s := by
  induction n generalizing r s with
  | zero => simp [twiceBlock]
  | succ n ih =>
    rw [twiceBlock, ih]
    push_cast
    grind

theorem block_remainder_formula (n : Nat) (r s t : Int)
    (h : r = (n:Int)*s+t) :
    twiceBlock n r s = 2*(n:Int)*t + ((n:Int)*(n:Int)+3*(n:Int))*s := by
  rw [block_formula, h]
  grind

-- Exact arithmetic in Z[sqrt(D)]; equality of pairs implies equality of
-- the corresponding real numbers after interpreting sqrt(D).
abbrev Surd := Int × Int

def add (u v : Surd) : Surd := (u.1+v.1,u.2+v.2)
def sub (u v : Surd) : Surd := (u.1-v.1,u.2-v.2)
def smul (n : Int) (u : Surd) : Surd := (n*u.1,n*u.2)
def mul (D : Int) (u v : Surd) : Surd :=
  (u.1*v.1+D*u.2*v.2,u.1*v.2+u.2*v.1)
def pos (D : Int) (u : Surd) : Bool :=
  if u.1 ≥ 0 then
    if u.2 ≥ 0 then u.1 > 0 || u.2 > 0
    else u.1*u.1 > D*u.2*u.2
  else if u.2 > 0 then D*u.2*u.2 > u.1*u.1 else false

def period (D : Int) : List Nat → Surd → Surd → Surd → Bool → Surd × Surd × Surd × Bool
  | [], r, s, acc, ok => (r,s,acc,ok)
  | a::as, r, s, acc, ok =>
      let t := sub r (smul (Int.ofNat a) s)
      let z := add (smul (Int.ofNat a) t) (smul (Int.ofNat (a*(a+3)/2)) s)
      period D as s t (add acc z) (ok && a>0 && pos D t && pos D (sub s t))

def check (D m : Int) (digits : List Nat) (lam sumNum : Surd) (sumDen : Int)
    (etaNum : Surd) (etaDen : Int) : Bool :=
  let one : Surd := (1,0)
  let zeta : Surd := (-m,1)
  let (r,s,T,ok) := period D digits one zeta (0,0) true
  let norm := add (add one zeta) (mul D zeta zeta)
  pos D zeta && pos D (sub one zeta) && ok && pos D lam && pos D (sub one lam) &&
  r == lam && s == mul D lam zeta && sumDen>0 && etaDen>0 &&
  smul sumDen T == mul D (sub one lam) sumNum &&
  smul (2*etaDen) (mul D sumNum sumNum) == smul (sumDen*sumDen) (mul D etaNum norm)

theorem sqrt2_value : check 2 1 [2] (-1,1) (4,3) 2 (75,53) 7 = true := by decide
theorem sqrt3_value : check 3 1 [1,2] (2,-1) (3,1) 1 (132,72) 13 = true := by decide
theorem sqrt5_value : check 5 2 [4] (-2,1) (7,1) 2 (321,137) 19 = true := by decide
theorem sqrt6_value : check 6 2 [2,4] (5,-2) (9,0) 2 (27,9) 2 = true := by decide
theorem sqrt7_value : check 7 2 [1,1,1,4] (8,-3) (35,-1) 7 (3100,856) 259 = true := by decide
theorem sqrt8_value : check 8 2 [1,4] (3,-1) (26,-1) 4 (1569,370) 98 = true := by decide

#print axioms block_formula
#print axioms block_remainder_formula
#print axioms sqrt2_value
#print axioms sqrt3_value
#print axioms sqrt5_value
#print axioms sqrt6_value
#print axioms sqrt7_value
#print axioms sqrt8_value
end EisensteinLimits33
