import Std
set_option warningAsError true
namespace CheegerAsymptotic57_26
def pairSums (a b c d : Int) : List Int := [a+b,a+c,a+d,b+c,b+d,c+d]
def insertInt (a : Int) : List Int → List Int
  | [] => [a]
  | b::bs => if a<=b then a::b::bs else b::insertInt a bs
def sortInt : List Int → List Int
  | [] => []
  | a::as => insertInt a (sortInt as)
def slotCost (a b c d h : Int) (k : Nat) : Int :=
  let slots := (pairSums a b c d).flatMap fun v => [12-4*h-2*v,12-4*h-2*v]
  let base := ([a,b,c,d].map fun x => 14*x-2*x*x).sum+32*h-4*h*h
  base + ((sortInt slots).take k).sum
def profiles : List (Int × Int × Int × Int) :=
  [(0,0,0,0),(4,0,0,0),(4,4,0,0),(4,4,4,0)]
def cornerCheck : Bool := profiles.all fun (a,b,c,d) =>
  [0,2].all fun h => (List.range 13).all fun k =>
    let n := a+b+c+d+h+(k:Int)
    if n<=15 then decide (slotCost a b c d h k >= 4*n ∧ slotCost a b c d h k >= 24*h) else true
theorem corner_check : cornerCheck = true := by decide
def partialProfiles : List (Int × Int × Int × Int) :=
  [1,2,3].flatMap fun x => [(x,0,0,0),(4,x,0,0),(4,4,x,0),(4,4,4,x)]
def partialCheck : Bool := partialProfiles.all fun (a,b,c,d) =>
  [0,2].all fun h =>
    let k := 15-h-a-b-c-d
    if 0<=k ∧ k<=12 then decide (slotCost a b c d h k.toNat >= 60) else true
theorem partial_check : partialCheck = true := by decide
def halfHub (a b c d : Int) (q : Nat) : Int :=
  let base := ([a,b,c,d].map fun x => 14*x-2*x*x).sum+28
  let costs := (pairSums a b c d).map fun v => 16-4*v
  base+((sortInt costs).take q).sum-60
theorem half_hub_profiles : halfHub 4 0 0 0 5=24 ∧
    halfHub 4 4 0 0 3=0 ∧ halfHub 4 4 4 0 1=24 := by decide
theorem hub_high_endpoint_difference (p sigma a B r j : Int)
    (hσ : ∃ t : Int, sigma=4*t) :
    ∃ z : Int, 2*(2*j+1)+(-14+8*p+2*sigma+4*a-4*(B+r))=4*z := by
  obtain ⟨t,ht⟩ := hσ
  refine ⟨j-3+2*p+2*t+a-B-r,?_⟩
  omega
theorem tight_half_other_endpoint (sigma : Int) :
    ((sigma=0 ∨ sigma=4) → 12-2*sigma>=4) ∧
    ((sigma=4 ∨ sigma=8) → -4+2*sigma>=4) := by omega
theorem half_hub_tight_counts (p q e : Int) (_hp : 0<=p ∧ p<=4)
    (hq : 0<=q ∧ q<=6) (_he : 0<=e) (hn : 2*p+q=7)
    (hc : 3*p+2*q-2*e=4) : p=2 ∧ q=3 ∧ e=4 := by omega
#print axioms corner_check
#print axioms partial_check
#print axioms half_hub_profiles
#print axioms hub_high_endpoint_difference
#print axioms tight_half_other_endpoint
#print axioms half_hub_tight_counts
end CheegerAsymptotic57_26
