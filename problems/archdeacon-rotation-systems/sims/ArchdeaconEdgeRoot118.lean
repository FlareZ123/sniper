import Std

namespace ArchdeaconEdgeRoot118

def bits : List Int := [0,1]
def signs : List Int := [-1,1]
def masks : List (Int × Int × Int × Int) :=
  bits.flatMap fun a => bits.flatMap fun b => bits.flatMap fun c => bits.map fun d => (a,b,c,d)
def signpairs : List (Int × Int) := signs.flatMap fun a => signs.map fun b => (a,b)

def delta (a b c d w z : Int) : Int := 2*(w*(a-b)-z*(c-d))

theorem residue_odd : masks.all (fun (a,b,c,d) => signpairs.all (fun (w,z) =>
  delta a b c d w z % 4 == 2*((a+b+c+d)%2))) = true := by decide

theorem all_four_cancel : signpairs.all (fun (w,z) => delta 1 1 1 1 w z == 0) = true := by decide

theorem central_two_cancel : signpairs.all (fun (w,z) => delta 1 1 0 0 w z == 0) = true := by decide

theorem split_two_unbiased : masks.all (fun (a,b,c,d) =>
  if a+b==1 && c+d==1 then
    (signpairs.filter (fun (w,z) => (delta a b c d w z / 4)%2 == 1)).length == 2
  else true) = true := by decide

theorem odd_negation_complements : masks.all (fun (a,b,c,d) =>
  if (a+b+c+d)%2 == 1 then signpairs.all (fun (w,z) =>
    (delta a b c d w z - delta a b c d (-w) (-z))%8 == 4)
  else true) = true := by decide

theorem local_k_bound (o k ell : Int)
  (h : (o=0 ∧ k=0 ∧ ell=0) ∨
    (o=2 ∧ 0≤k ∧ k≤3 ∧ (ell = -1 ∨ (ell=1 ∧ k≤2))) ∨
    (o=4 ∧ k=0 ∧ ell≤6)) : 4*k+2*ell≤5*o := by
  rcases h with h | h | h <;> omega

theorem asymptotic_ratio :
  (25*119*7*8 - 300*7*8 + 30*3*119) * 7 * 8 * 4947 =
  4586 * (119*7*8) * 485 * 3 := by decide

theorem coefficient_improvement : (4586:Nat)*19635 > 18191*4947 := by decide

#print axioms residue_odd
#print axioms all_four_cancel
#print axioms central_two_cancel
#print axioms split_two_unbiased
#print axioms odd_negation_complements
#print axioms local_k_bound
#print axioms asymptotic_ratio
#print axioms coefficient_improvement

end ArchdeaconEdgeRoot118
