import Std

namespace TriangleFree4_66
abbrev Poly := List Int

def peval : Poly -> Rat -> Rat
  | [], _ => 0
  | c :: cs, z => (c : Rat) + z * peval cs z

def padd : Poly -> Poly -> Poly
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a+b) :: padd p q

def scale (a : Int) (p : Poly) : Poly := p.map (fun x => a * x)

def pmul : Poly -> Poly -> Poly
  | [], _ => []
  | a :: p, q => padd (scale a q) (0 :: pmul p q)

@[simp] theorem eval_add (p q : Poly) (z : Rat) :
  peval (padd p q) z = peval p z + peval q z := by
  induction p generalizing q with
  | nil => simp [padd, peval, Rat.zero_add]
  | cons a p ih =>
    cases q with
    | nil => simp [padd, peval, Rat.add_zero]
    | cons b q =>
      simp only [padd, peval, ih, Rat.intCast_add]
      grind

@[simp] theorem eval_scale (a : Int) (p : Poly) (z : Rat) :
  peval (scale a p) z = (a : Rat) * peval p z := by
  induction p with
  | nil => simp [scale, peval, Rat.mul_zero]
  | cons b p ih =>
    simp only [scale, List.map_cons, peval, Rat.intCast_mul] at *
    grind

@[simp] theorem eval_mul (p q : Poly) (z : Rat) :
  peval (pmul p q) z = peval p z * peval q z := by
  induction p with
  | nil => simp [pmul, peval, Rat.mul_zero]
  | cons a p ih =>
    simp only [pmul, eval_add, eval_scale, peval, ih, Rat.intCast_zero]
    grind

def allNonneg (p : Poly) : Bool := p.all (fun c => c >= 0)

theorem eval_nonneg (p : Poly) (z : Rat) (hz : 0 <= z)
    (hc : allNonneg p = true) : 0 <= peval p z := by
  induction p with
  | nil => simp [peval]
  | cons c cs ih =>
    simp only [allNonneg, List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at hc
    exact Rat.add_nonneg (Rat.intCast_nonneg.mpr hc.1)
      (Rat.mul_nonneg hz (ih hc.2))

local infixl:65 " +p " => padd
local infixl:70 " *p " => pmul

def K : Poly := [1,10,15]
def R : Poly := [1,77,2715,58126,844739,8825571,68479442,401962453,
  1801074048,6170092739,16075796494,31448742465,45163984287,
  45879695442,30963050199,12335014611,2167970913]
def P : Poly := [1,2] *p [1,4] *p [1,7,9] *p [1,9,17] *p [1,11,27] *p
  [1,13,39] *p [1,18,101,192,81]
def F : Poly := [1,5,-3] *p R +p scale 5 ([0,0,1] *p P *p K)
def positiveTail : Poly := [82,3102,71840,1139794,13134888,113734215,
  755057570,3886674552,15584333890,48624519320,117277372158,
  215867574995,296975377512,295601742378,202143365370,86841552006,
  19522006182,1325984661]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exactCoefficients : F = 1 :: positiveTail := by decide +kernel

theorem tailNonneg : allNonneg positiveTail = true := by decide +kernel

theorem strictScalar (z : Rat) (hz : 0 <= z) : 0 < peval F z := by
  rw [exactCoefficients]
  have h := eval_nonneg positiveTail z hz tailNonneg
  simp only [peval, Rat.intCast_one]
  have hh : 0 <= z * peval positiveTail z := Rat.mul_nonneg hz h
  grind

-- The extremal pentagon counting factor, checked over all possible k.
theorem pentagonFactor : (List.range 5).all (fun k => (4-k)*k <= 4) = true := by decide

#print axioms eval_add
#print axioms eval_scale
#print axioms eval_mul
#print axioms eval_nonneg
#print axioms exactCoefficients
#print axioms tailNonneg
#print axioms strictScalar
#print axioms pentagonFactor
end TriangleFree4_66
