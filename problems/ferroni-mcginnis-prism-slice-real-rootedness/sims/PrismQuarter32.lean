import Std.Tactic

namespace PrismQuarter32

def p1 : List Int := [199687500000,-1120772500000,1531075660625,422441691000,-305087441942,70795756080,-33712264800]
def p2 : List Int := [268000000,854660000,-445530825,183254400,-23135868]
def choose (n k : Nat) : Nat :=
  match n,k with
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n k+choose n (k+1)
def powNum (p : List Int) (d N i j : Nat) : Int := (List.range (d+1-j)).foldl
  (fun s off => let k := j+off; s+p[k]!*(choose k j : Int)*(i:Int)^(k-j)*(N:Int)^(d-k)) 0
def bernNum (p : List Int) (d N den i l : Nat) : Int := (List.range (l+1)).foldl
  (fun s j => s+powNum p d N i j*(choose l j : Int)*(den/choose d j : Nat)) 0

theorem common_denominator6 : (List.range 7).all (fun j => 60 % choose 6 j == 0) = true := by decide
theorem common_denominator4 : (List.range 5).all (fun j => 12 % choose 4 j == 0) = true := by decide
theorem unit_case_bernstein : (List.range 4).all (fun i => (List.range 7).all (fun l => decide (bernNum p1 6 4 60 i l > 0))) = true := by decide
theorem no_unit_case_bernstein : (List.range 5).all (fun l => decide (bernNum p2 4 1 12 0 l > 0)) = true := by decide

-- Cross-multiplied rational inequalities used in the three cases.
theorem unit_global_radius : (299:Int)^2*887808 > 390625*501*400 := by decide
theorem no_unit_global_radius : (299:Int)^2*1323 > 625*301*400 := by decide
theorem unit_first_term : (141:Int)^2 < 8*50^2 := by decide
theorem unit_first_term_monotone : (21:Int)^2*200^2*3 < 4*177^2*20^2*2 := by decide
theorem unit_negative_c : (390625:Int)*1681 < 887808*800 := by decide
theorem no_unit_first_term : (16:Int)*10*400 < 25*9*299 := by decide
theorem no_unit_negative_c : (625:Int)*19 < 1323*9 := by decide
theorem both_negative_quadratics : 4*(390625:Int)<2*887808 ∧ 4*(625:Int)<2*1323 := by decide
theorem small_r_first_term : (101:Int)*29^2*2 < 400*21^2 := by decide
theorem small_r_second_term : (299:Int)^2*27*400*4 > 16*293*800^2 := by decide
theorem small_r_negative_c : (37:Int)*5 < 27*4*2 := by decide

#print axioms common_denominator6
#print axioms common_denominator4
#print axioms unit_case_bernstein
#print axioms no_unit_case_bernstein
#print axioms unit_global_radius
#print axioms no_unit_global_radius
#print axioms unit_first_term
#print axioms unit_first_term_monotone
#print axioms unit_negative_c
#print axioms no_unit_first_term
#print axioms no_unit_negative_c
#print axioms both_negative_quadratics
#print axioms small_r_first_term
#print axioms small_r_second_term
#print axioms small_r_negative_c
end PrismQuarter32
