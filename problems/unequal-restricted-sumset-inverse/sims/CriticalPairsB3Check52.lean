import CriticalPairsB3Data52

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option warningAsError true

namespace CriticalPairsB352

def varU : Scaled := ⟨[[],[1]],0,0⟩
def aVar : Scaled := con [0,1]
def am (k : Int) : Scaled := con [k,1]
def c (n : Int) : Scaled := con [n]
def sq (x : Scaled) : Scaled := mul x x

def prod (xs : List Scaled) : Scaled := xs.foldl mul one

def entry (j s : Nat) (z : Nat) : Scaled :=
  if z == 2 then am (Int.ofNat j-4-2*Int.ofNat s)
  else weightLookup weights j s j z

def det2 (j s t x y : Nat) : Scaled :=
  sub (mul (entry j s x) (entry j t y)) (mul (entry j s y) (entry j t x))

def det3 : Scaled := add (sub (mul (entry 3 0 0) (det2 3 1 2 1 2))
  (mul (entry 3 0 1) (det2 3 1 2 0 2))) (mul (entry 3 0 2) (det2 3 1 2 0 1))

theorem weightFormula : weights.all wValid = true := by decide

theorem weightCoverage : weights.map Prod.fst =
  ((List.range 5).flatMap (fun j0 => let j := j0+1; (rows j).flatMap (fun s =>
    (List.range j).flatMap (fun k => let l := k+1;
      (if s+1 ≤ l then [(j,s,l,0)] else []) ++
      (if j-s ≤ l then [(j,s,l,1)] else []))))) := by decide

theorem rank1 : eq (entry 1 0 2) (am (-3)) = true := by decide

theorem rank2 : eq (mul (c 12) (det2 2 0 1 1 2))
  (prod [aVar,am 1,con eBase]) = true := by decide

theorem rank2Alt : eq (mul (am (-1)) (det2 2 0 1 0 2))
  (con [-4,4,-2]) = true := by decide

theorem rank3 : eq (mul (c 10) det3)
  (prod [c 3,aVar,am (-3),sq (am (-1)),am 1]) = true := by decide

theorem rank4 : eq (det2 4 1 2 0 2) (mul (c (-4)) (am (-2))) = true := by decide

theorem rank5 : eq (det2 5 2 3 0 2) (mul (c (-5)) (am (-3))) = true := by decide

def initial (C : Coeffs) : Bool := eq (coeff C 0 1) zero && eq (coeff C 1 1) one && eq (coeff C 2 0) one

def bounded (C : Coeffs) : Bool := C.all (fun cs => (List.range cs.length).all (fun j =>
  let x := cs[j]?.getD zero
  (x.num.drop (j/2+1)).all uz))

theorem weightBounds : bounded coeffsG && bounded coeffsJ &&
  (coeffsJ.all (fun cs => cs.all (fun x => x.e == 0))) = true := by decide

theorem generalInitial : (initial coeffsG && eq (coeff coeffsG 0 2) varU) = true := by decide

theorem generalJ1 : rowsEq weights coeffsG 1 zero eq = true := by decide

theorem generalJ2 : rowsEq weights coeffsG 2 zero eq = true := by decide

theorem generalJ3 : rowsEq weights coeffsG 3 zero eq = true := by decide

theorem generalJ4 : rowsEq weights coeffsG 4 r4 eq = true := by decide

def P : Scaled := sub (prod [c 54,sq (am (-3)),varU]) (prod [aVar,am (-1),am 1])
def Q : Scaled := sub (prod [c 54,am (-1),sq (am (-3)),varU]) (mul aVar (con [81,47,-29,5]))

theorem residual4 : eq (prod [r4,c 81,aVar,sq (sq (am (-3))),am (-1),am 1,sq (con eBase)])
  (prod [c (-2),am (-4),am (-2),am 2,P,Q]) = true := by decide

theorem spurFormula : eq (prod [spur,c 54,am (-1),sq (am (-3))])
  (mul aVar (con [81,47,-29,5])) = true := by decide

def subst (x : Scaled) (t : Scaled) : Scaled :=
  let p := x.num.foldr (fun q r => add (con q) (mul t r)) zero
  ⟨p.num,p.d+x.d,p.e+x.e⟩

theorem spurLinkA : (List.range 5).all (fun j => eq (subst (coeff coeffsG 0 j) spur) (coeff coeffsH 0 j)) = true := by decide

theorem spurLinkB : (List.range 4).all (fun j => eq (subst (coeff coeffsG 1 j) spur) (coeff coeffsH 1 j)) = true := by decide

theorem spurLinkF : (List.range 5).all (fun j => eq (subst (coeff coeffsG 2 j) spur) (coeff coeffsH 2 j)) = true := by decide

theorem spurJ5 : rowsEq weights coeffsH 5 r5 eq = true := by decide

theorem residual5 : eq (prod [r5,c 567,sq (sq (am (-3))),sq (am (-1)),am (-1)])
  (prod [c (-128),aVar,am (-5),am (-2),am 1,am 2,am 3]) = true := by decide

theorem singularInitial : (initial coeffsJ &&
  eq (prod [c 54,sq (am (-3)),coeff coeffsJ 0 2]) (prod [aVar,am (-1),am 1]) &&
  eq (prod [c 27,sq (am (-3)),sub (coeff coeffsJ 1 2) varU]) (sub (c 12) (prod [c 9,sq (am (-3))]))) = true := by decide

theorem singularJ1 : rowsEq weights coeffsJ 1 zero eqE = true := by decide

theorem singularJ2 : rowsEq weights coeffsJ 2 zero eqE = true := by decide

theorem singularJ3 : rowsEq weights coeffsJ 3 zero eqE = true := by decide

theorem singularJ4 : rowsEq weights coeffsJ 4 t4 eqE = true := by decide

theorem singularJ5 : rowsEq weights coeffsJ 5 t5 eqE = true := by decide

def Pz : Scaled := con [-10575,1605]
def Qz : Scaled := con [-1120,-192]
def Rz : Scaled := con [-417450,5805]
def Sz : Scaled := con [128320,-44288]

theorem singularResidual4 : eq (mul (c 675) t4) (neg (mul varU (add Qz (mul Pz varU)))) = true := by decide

theorem singularResidual5 : eq (mul (c 14175) t5) (neg (mul varU (add Sz (mul Rz varU)))) = true := by decide

-- Norm in Z[a]/(a^2-8a+20): norm(c+d*a) = c^2+8*c*d+20*d^2.
def norm (z : Int × Int) : Int := z.1*z.1+8*z.1*z.2+20*z.2*z.2

theorem normP : norm (remE [-10575,1605]) = 27568125 := by decide

theorem normDet : norm (remE (ua (um [-10575,1605] [128320,-44288]) (uneg (um [-1120,-192] [-417450,5805])))) = 75096590400000000 := by decide

theorem normFactors : (27568125 : Int) = 3^2*5^4*13^2*29 ∧ (75096590400000000 : Int) = 2^12*3^4*5^8*13*29^2*53 := by decide

-- Exact residue checks of the exceptional (a,p) pairs and both homogeneous
-- residual equations, with v arbitrary, z nonzero excluded.
def sizes (p : Nat) : List Nat := (List.range p).filter (fun a =>
  6 ≤ a && a+4 ≤ p && ((Int.ofNat a)^2-8*Int.ofNat a+20) % Int.ofNat p == 0)

def special (a p : Nat) : Bool :=
  let A := Int.ofNat a
  let P := Int.ofNat p
  (List.range p).all (fun v => (List.range p).all (fun z =>
    let V := Int.ofNat v; let Z := Int.ofNat z
    let r := Z*((-192*A-1120)*V^2+(1605*A-10575)*Z)
    let s := V*Z*((-44288*A+128320)*V^2+(5805*A-417450)*Z)
    r % P != 0 || s % P != 0 || z == 0))

theorem specialSizes : sizes 13 = [7] ∧ sizes 29 = [9] ∧ sizes 53 = [11] := by decide

theorem special13 : special 7 13 = true := by decide

theorem special29 : special 9 29 = true := by decide

theorem special53 : special 11 53 = true := by decide

#print axioms weightFormula
#print axioms weightCoverage
#print axioms rank1
#print axioms rank2
#print axioms rank2Alt
#print axioms rank3
#print axioms rank4
#print axioms rank5
#print axioms weightBounds
#print axioms generalInitial
#print axioms generalJ1
#print axioms generalJ2
#print axioms generalJ3
#print axioms generalJ4
#print axioms residual4
#print axioms spurFormula
#print axioms spurLinkA
#print axioms spurLinkB
#print axioms spurLinkF
#print axioms spurJ5
#print axioms residual5
#print axioms singularInitial
#print axioms singularJ1
#print axioms singularJ2
#print axioms singularJ3
#print axioms singularJ4
#print axioms singularJ5
#print axioms singularResidual4
#print axioms singularResidual5
#print axioms normP
#print axioms normDet
#print axioms normFactors
#print axioms specialSizes
#print axioms special13
#print axioms special29
#print axioms special53

end CriticalPairsB352
