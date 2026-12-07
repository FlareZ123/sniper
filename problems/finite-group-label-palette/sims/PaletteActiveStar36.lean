import Std.Tactic

namespace PaletteActiveStar36

-- h is minimum distinct active degree. a,b count free vertices of
-- the two shores in Z, c is the center indicator, p the pinned
-- neighbors in Z. k counts equal-B neighbors of the center.
def H (h : Nat) : Nat := max 4 (2*((h+1)/2))
def D (h a b c p : Nat) : Nat :=
  c*(h-p)+(p+b)*(h-a-c)+a*(h-p-b)
def m (h k z p : Nat) : Nat := min p (if z=0 then k else h-k)
def score (h k z a b c p : Nat) : Int :=
  (max 2 ((D h a b c p+1)/2) : Nat) + ((H h-2)*(a+b) : Nat) -
  4*(m h k z p + z*c : Nat) + 2*(z*c*m h k z p : Nat)
def fullScore (h k z : Nat) : Int :=
  ((H h-2)*(h-1) : Nat) - 4*(m h k z h+z : Nat) + 2*(z*m h k z h : Nat)

def chosen (h k : Nat) : Nat := if k <= (h+1)/2 then 0 else 1
-- h=5,k=3 needs the supported sector even though both cost three.
def smallSector (h k : Nat) : Nat :=
  if h=5 && k=3 then 1 else if h=3 && k=2 then 1 else chosen h k

def allProf (h k z : Nat) (test : Nat → Nat → Nat → Nat → Bool) : Bool :=
  (List.range 15).all fun a => (List.range 15).all fun b =>
    (List.range 2).all fun c => (List.range (h+1)).all fun p =>
      if a+b+c+p=0 then true else test a b c p

def pass (h k z : Nat) : Bool :=
  fullScore h k z > -4 && allProf h k z (fun a b c p => score h k z a b c p > -4)

theorem small_five : (List.range 6).all (fun k => pass 5 k (smallSector 5 k)) = true := by decide

theorem small_six : (List.range 7).all (fun k => pass 6 k (smallSector 6 k)) = true := by decide

theorem small_four : (List.range 5).all (fun k => if k=2 then true else pass 4 k (smallSector 4 k)) = true := by decide

theorem small_three : (List.range 4).all (fun k => if k=2 then true else pass 3 k (smallSector 3 k)) = true := by decide

theorem cubic_residual : fullScore 3 2 1 > -4 ∧
  allProf 3 2 1 (fun a b c p => if score 3 2 1 a b c p <= -4 then a=0 && b=0 && c=1 && p=1 else true) = true := by decide

theorem quartic_zero_residual : fullScore 4 2 0 > -4 ∧
  allProf 4 2 0 (fun a b c p => if score 4 2 0 a b c p <= -4 then a=0 && b=0 && p=2 else true) = true := by decide

theorem quartic_one_residual : fullScore 4 2 1 > -4 ∧
  allProf 4 2 1 (fun a b c p => if score 4 2 1 a b c p <= -4 then a=0 && b=0 && p=2 else true) = true := by decide

-- Large free counts cannot be adverse in the small-degree proof.
theorem free_cap (h f : Nat) (hh : h <= 6) (hf : f >= 15) :
  2*f >= 4*(h+1) := by omega

theorem one_credit (negative sideA sideB aux : Bool) (h : sideA != sideB ↔ negative=true) :
    (if negative then (if aux=sideA then 1 else 0)+(if aux=sideB then 1 else 0) else if sideA=sideB then 1 else 0 : Nat) = 1 := by
  cases negative <;> cases sideA <;> cases sideB <;> cases aux <;> simp_all

#print axioms small_five
#print axioms small_six
#print axioms small_four
#print axioms small_three
#print axioms cubic_residual
#print axioms quartic_zero_residual
#print axioms quartic_one_residual
#print axioms free_cap
#print axioms one_credit
end PaletteActiveStar36
