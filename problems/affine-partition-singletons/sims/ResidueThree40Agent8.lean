import Std

/- Scalar/finite checks for the residue extension, not formalizations of the
   underlying finite affine geometry or the inherited profile classifications. -/

theorem residueOneDirtyCost (n a b d e C : Nat)
    (hcount : n+a+b+d=18) (hd : 11≤d) (he : e≤d) (hb : b≤2)
    (hcost : 8*a+36*b+15*d+6*e=136+17*(C+1))
    (hradial : 18≤2*n+3*a+10*b) : 4≤C := by
  by_cases h : 4 ≤ C
  · exact h
  have hb' : b=0 ∨ b=1 ∨ b=2 := by omega
  rcases hb' with h0 | h1 | h2
  · have hd' : d=11 := by omega
    have ha' : a=4 := by omega
    have hC' : C=3 := by omega
    omega
  · have hd' : d=11 := by omega
    have ha' : a=0 := by omega
    have he' : e=0 := by omega
    omega
  · omega

theorem distinctPairMissing (n a b c C : Nat)
    (hcount : n+a+b+c=18) (hb : b≤2) (hc : c≤1) (hn : n≤2*c)
    (hcost : 8*a+36*b+21*c=136+17*C) : False := by
  have hb' : b=0 ∨ b=1 ∨ b=2 := by omega
  have hc' : c=0 ∨ c=1 := by omega
  rcases hb' with h0 | h1 | h2 <;> rcases hc' with c0 | c1 <;> omega

theorem cleanDegreeEight (n a b C : Nat)
    (hcount : n+a+b=18) (hb : b≤2)
    (hcost : 8*a+36*b=136+17*C) :
    C=0 ∧ ((n=1 ∧ a=17 ∧ b=0) ∨ (n=8 ∧ a=8 ∧ b=2)) := by
  have hb' : b=0 ∨ b=1 ∨ b=2 := by omega
  have hC : C≤3 := by omega
  have hmod : C%4=0 := by omega
  have hz : C=0 := by omega
  rcases hb' with h0 | h1 | h2 <;> omega

theorem coincidentPairMissing (n a b c C : Nat)
    (hcount : n+a+b+c=18) (hb : b≤2) (hc : 9≤c)
    (hn : n+17≤2*c) (hcost : 8*a+36*b+21*c=136+17*(C+3)) : 4≤C := by omega

theorem coincidentPairLineMass (b lights dirty C : Nat)
    (hb : b=9 ∨ b=10) (hl : 2*b≤lights+10) (hd : dirty≤lights)
    (hC : C≤20) (hbudget : 17+lights+3*dirty≤C+b) :
    13≤17-b+lights-dirty := by omega

theorem degreeTenBudget : 11*136+17*(20+11)<12*171 := by decide

theorem degreeNineBudget (b : Nat) (hb : b=9 ∨ b=10) : 20<4*b := by omega

-- All literal capped rows, after centering the shared degree-eight coefficient.
def lift (r x : Nat) : Int := if 17-r ≤ x then (x:Int)-17 else x

def row (r c l a : Nat) : List Int :=
  (List.range 17).map (fun x => lift r ((c+l*x+a*(x^8%17))%17))

def valid (r mass : Nat) (xs : List Int) : Bool :=
  xs.all (fun x => decide (x ≤ 12)) &&
  decide (xs.sum = (mass:Int)) &&
  decide ((xs.map (fun x => max (-x) 0)).sum ≤ (r:Int))

def cost (xs : List Int) : Int := (xs.map (fun x => x*(x-1)/2)).sum

def rows (r mass a free : Nat) : List (List Int) :=
  ((List.range (if free=1 then 17 else 1)).flatMap fun l =>
    (List.range 17).map (fun c => row r c l a)).filter (valid r mass)

def costs (r mass a free : Nat) : List Int :=
  ((rows r mass a free).map cost).eraseDups

def allPositive (xs : List Int) : Bool := xs.all (fun x => decide (0 < x))

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem heavy34ResidueTwo :
    costs 2 34 0 1 = [17] ∧ costs 2 34 9 1 = [53] ∧ costs 2 34 13 1 = [] ∧
    (rows 2 34 0 1 ++ rows 2 34 9 1).all allPositive = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem heavy51ResidueOne :
    costs 1 51 0 0 = [51] ∧ costs 1 51 9 0 = [87] ∧ costs 1 51 13 0 = [] ∧
    (rows 1 51 0 0 ++ rows 1 51 9 0).all (fun xs => xs.all (fun x => decide (2≤x))) = true := by decide

-- If a repeated point of weight 2 or 3 is in h of the 17 centre lines,
-- the extremal incidences in eleven chosen lines cannot both equal w or w+1.
theorem equalityEleven (h w : Nat) (hh : h≤17) (hw : 2≤w ∧ w≤3)
    (hlo : w≤h-6) (hhi : min h 11≤w+1) : False := by omega

#print axioms residueOneDirtyCost
#print axioms distinctPairMissing
#print axioms cleanDegreeEight
#print axioms coincidentPairMissing
#print axioms coincidentPairLineMass
#print axioms degreeTenBudget
#print axioms degreeNineBudget
#print axioms heavy34ResidueTwo
#print axioms heavy51ResidueOne
#print axioms equalityEleven
